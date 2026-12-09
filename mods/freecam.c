/* The free camera: a hook on the look-at camera update (lookat_camera_update_site; x19 the controller, x20 the camera)
   drives the gameplay camera (the one upstream's head-look hook publishes, g_vr_cam + 8) while it flies; the controller
   comes from the game's own reads (on_pad): the camera gets it, the game a pad at rest, and buttons held as it lets go
   stay away until released. Key 0, the touchpad click (when bound to nothing and not the settings button) and the
   command "freecam" toggle it (the touchpad as the loader's tap: a hold opens the Zonai Hook panel). Its whole state
   lives in the loader's kept memory, so a reload keeps it flying; unloaded, it lands first (zn_stop). Live values: the
   start speed, the boost while B is held, the look speed. Sub-mods: the minimap follows the camera (a prefix on
   minimap_follow_site that returns the camera's place), the world streams in around it (hooks around the call
   world_stream_call). */
#include <zonai/game.h>

#include <math.h>
#include <os/lock.h>
#include <stdatomic.h>

/* The whole state, in the loader's kept memory ("freecam.3"): its layout stays as it is, or a reload would read
   another one's (a new layout needs a new key). The controller is the loader's while it flies (take_pad). */
typedef struct {
    os_unfair_lock lock;
    _Atomic int want;
    int active, restoring, reported;
    int touch_was[4]; /* each controller's touchpad at the last tick */
    unsigned calls;
    double pos[3], vel[3], yaw, pitch, yaw_rate, pitch_rate, speed, fine_held;
    float fov, game_fov, written_fov;
    uint64_t last, restore_until, since, trig_owner_at;
    const void *trig_owner;
    _Atomic uint64_t trig_at;
    _Atomic uint32_t trig_l, trig_r;
    uint32_t map_on, world_on;
    _Atomic uint32_t where_seq; /* odd while where is written: its readers (other threads) try again */
    float where[3];             /* the camera's place, for the minimap and the world streaming */
} FC;

typedef struct {
    double lx, ly, rx, ry;
    uint64_t held, pressed;
} Input;

static FC *fc;

/* the camera's place, published whole (one writer: the camera's hook) */
static void where_set(const double pos[3]) {
    atomic_fetch_add_explicit(&fc->where_seq, 1, memory_order_acq_rel);
    for (int i = 0; i < 3; i++) {
        __atomic_store_n((uint32_t *)(void *)&fc->where[i], zn_f32_bits((float)pos[i]), __ATOMIC_RELAXED);
    }
    atomic_fetch_add_explicit(&fc->where_seq, 1, memory_order_release);
}

/* the camera's place as one write left it (not half of two) */
static void where_get(float out[3]) {
    for (;;) {
        const uint32_t seq = atomic_load_explicit(&fc->where_seq, memory_order_acquire);
        for (int i = 0; i < 3; i++) {
            out[i] = zn_bits_f32(__atomic_load_n((uint32_t *)(void *)&fc->where[i], __ATOMIC_RELAXED));
        }
        atomic_thread_fence(memory_order_acquire);
        if (!(seq & 1) && atomic_load_explicit(&fc->where_seq, memory_order_relaxed) == seq) {
            return;
        }
    }
}

static const _Atomic uint64_t *game_cam;
static uint32_t *on, *on_map, *on_world;
static int installed;
static const double *v_speed, *v_boost, *v_look;

/* ---- switching it on and off: key 0, the touchpad's tap, the command; the controller while it flies ---- */
/* flying or not: the controller the camera's while it flies (the loader takes it from the game) */
static void fly(int want) {
    atomic_store(&fc->want, want);
    (void)zn_host->take_pad(ZN_LIB, want);
}

static void set(int want) {
    if (!want || (installed && *on)) {
        fly(want);
    }
}

static void toggle(void) {
    set(!atomic_load(&fc->want));
}

static void key(int code) {
    if (code == ZN_KEY_DIGIT_0 && zn_host->input_free(ZN_INPUT_KEY0)) {
        toggle();
    }
}

static void tick(const ZNPad *p, int n) {
    for (int i = 0; i < n; i++) {
        const uint64_t now = zn_now_ns(); /* the pad pressing a trigger keeps the say over the fine speed */
        if (atomic_load(&fc->want)
            && (p[i].left > 0.02F || p[i].right > 0.02F || p[i].id == fc->trig_owner
                || now - fc->trig_owner_at > ZN_MS(100))) {
            uint32_t l = 0;
            uint32_t r = 0;
            memcpy(&l, &p[i].left, 4);
            memcpy(&r, &p[i].right, 4);
            fc->trig_owner = p[i].id;
            fc->trig_owner_at = now;
            atomic_store(&fc->trig_l, l);
            atomic_store(&fc->trig_r, r);
            atomic_store(&fc->trig_at, now);
        }
        if (p[i].touchpad < 0) {
            continue;
        }
        int *was = &fc->touch_was[i < 4 ? i : 3];
        if (p[i].touchpad && !*was && zn_host->input_free(ZN_INPUT_TOUCHPAD)) {
            toggle();
        }
        *was = p[i].touchpad;
    }
}

static void command(const char *line) {
    if (strcmp(line, "freecam") == 0) {
        toggle();
    }
}

/* ---- the camera: the hook's registers (q: the vector registers, d0-d5 the eye and its target) ---- */
/* A stick axis in -1..1, its dead zone (8 %) taken out. */
static double axis(int32_t v) {
    const double a = v / 32767.0;
    const double d = 0.08;
    if (fabs(a) < d) {
        return 0;
    }
    const double past = a > 0 ? a - d : a + d;
    return past / (1 - d);
}

static double clampd(double v, double lo, double hi) {
    if (v < lo) {
        return lo;
    }
    if (v > hi) {
        return hi;
    }
    return v;
}

/* Not flying: the moment it lets go, back to the game's camera; the game's field of view back for half a second. */
static void land(uint64_t fov_at, uint64_t now) {
    if (fc->active) {
        fc->active = 0;
        fc->restoring = 1;
        fc->restore_until = now + ZN_MS(500);
        __atomic_store_n(&fc->map_on, 0, __ATOMIC_SEQ_CST);
        __atomic_store_n(&fc->world_on, 0, __ATOMIC_SEQ_CST);
        ZN_LOG("off at %.1f %.1f %.1f", fc->pos[0], fc->pos[1], fc->pos[2]);
    }
    if (fc->restoring && now < fc->restore_until) {
        if (GAME(float, fov_at) == fc->written_fov) {
            GAME(float, fov_at) = fc->game_fov;
        }
    } else {
        fc->restoring = 0;
    }
}

/* Taking over from the game's camera as it is this frame. 0: no direction to start from (next frame). */
static int take_over(const ZNContext *c, uint64_t fov_at, uint64_t now) {
    double f[3] = {zn_q_d(c, 3) - zn_q_d(c, 1), zn_q_d(c, 4) - zn_q_d(c, 2), zn_q_d(c, 5) - zn_q_d(c, 0)};
    const double l = sqrt((f[0] * f[0]) + (f[1] * f[1]) + (f[2] * f[2]));
    if (!(l > 1e-6) || !isfinite(l)) {
        return 0;
    }
    for (size_t i = 0; i < 3; i++) {
        f[i] /= l;
        fc->pos[i] = zn_q_d(c, (int)(i + 1) % 3);
        fc->vel[i] = 0;
    }
    fc->yaw = atan2(f[0], f[2]);
    fc->pitch = asin(clampd(f[1], -1, 1));
    fc->yaw_rate = fc->pitch_rate = 0;
    const float f_now = GAME(float, fov_at);
    if (!(fc->restoring && f_now == fc->written_fov)) {
        fc->game_fov = f_now;
    }
    if (!(fc->game_fov > 0.05F && fc->game_fov < 3.0F)) {
        fc->game_fov = 0.872665F;
    }
    fc->fov = fc->game_fov;
    fc->restoring = 0;
    fc->last = fc->since = now;
    fc->calls = fc->reported = 0;
    fc->fine_held = 0;
    ZNPadIn before;
    (void)zn_host->pad_read(ZN_LIB, &before); /* presses before the flight left out */
    fc->active = 1;
    ZN_LOG("on at %.1f %.1f %.1f", fc->pos[0], fc->pos[1], fc->pos[2]);
    return 1;
}

/* The taken controller; stale after a quarter second (sticks and held buttons at rest). */
static Input read_input(uint64_t now) {
    ZNPadIn in;
    (void)zn_host->pad_read(ZN_LIB, &in);
    const int fresh = now - in.at < ZN_MS(250);
    return (Input){
        .lx = fresh ? axis(in.lx) : 0,
        .ly = fresh ? axis(in.ly) : 0,
        .rx = fresh ? axis(in.rx) : 0,
        .ry = fresh ? axis(in.ry) : 0,
        .held = fresh ? in.held : 0,
        .pressed = in.pressed,
    };
}

/* A trigger's position, kept as its float's bits. */
static float trigger_value(_Atomic uint32_t *bits) {
    const uint32_t b = atomic_load(bits);
    float f = 0;
    memcpy(&f, &b, 4);
    return f;
}

/* a trigger's value, 0 within its dead zone */
static double pressed(float t) {
    return t > 0.05F ? (double)t : 0;
}

/* Fine speed with an analog trigger: as fast as it is pressed in (squared, all the way x4 a second). 0: none pressed
   in the last quarter second. */
static int analog_speed(double dt, uint64_t now) {
    const float tl = trigger_value(&fc->trig_l);
    const float tr = trigger_value(&fc->trig_r);
    const int analog = now - atomic_load(&fc->trig_at) < ZN_MS(250) && (tl > 0.05F || tr > 0.05F);
    if (!analog) {
        return 0;
    }
    const double v = pressed(tr) - pressed(tl);
    fc->speed = clampd(fc->speed * exp((v < 0 ? -1 : 1) * v * v * 1.3863 * dt), 0.25, 600);
    fc->fine_held = 0;
    return 1;
}

/* Fine speed with digital triggers (ZR / ZL): 10 % a press, held past a quarter second x1.6 a second. */
static void digital_speed(const Input *in, double dt) {
    if (in->pressed & (ZN_BUTTON_ZR | ZN_BUTTON_ZL)) {
        fc->speed = clampd(fc->speed * ((in->pressed & ZN_BUTTON_ZR) ? 1.1 : 1 / 1.1), 0.25, 600);
    }
    const int fine = ((in->held & ZN_BUTTON_ZR) ? 1 : 0) - ((in->held & ZN_BUTTON_ZL) ? 1 : 0);
    if (!fine) {
        fc->fine_held = 0;
        return;
    }
    fc->fine_held += dt;
    if (fc->fine_held > 0.25) {
        fc->speed = clampd(fc->speed * exp(fine * 0.47 * dt), 0.25, 600);
    }
}

/* Speed: d-pad up / down x1.5, then the fine speed (an analog trigger, else the digital ones). */
static void adjust_speed(const Input *in, double dt, uint64_t now) {
    if (in->pressed & ZN_BUTTON_UP) {
        fc->speed = fmin(fc->speed * 1.5, 600);
    }
    if (in->pressed & ZN_BUTTON_DOWN) {
        fc->speed = fmax(fc->speed / 1.5, 0.25);
    }
    if (!analog_speed(dt, now)) {
        digital_speed(in, dt);
    }
}

/* Zoom (d-pad left / right) and the view (right stick, eased; slower when zoomed in). Out: where it looks. */
static void steer(const Input *in, double dt, double fwd[3]) {
    const float zoom = (float)(((in->held & ZN_BUTTON_LEFT) ? 1 : 0) - ((in->held & ZN_BUTTON_RIGHT) ? 1 : 0));
    if (zoom != 0) {
        fc->fov = fminf(fmaxf(fc->fov * expf(zoom * 0.9F * (float)dt), 0.0873F), 2.0944F);
    }
    const double look = *v_look * (double)(fc->fov / fc->game_fov);
    const double ease = 1 - exp(-dt * 14);
    fc->yaw_rate += ((-in->rx * look) - fc->yaw_rate) * ease;
    fc->pitch_rate += ((in->ry * look) - fc->pitch_rate) * ease;
    fc->yaw = remainder(fc->yaw + (fc->yaw_rate * dt), 2 * M_PI);
    fc->pitch = clampd(fc->pitch + (fc->pitch_rate * dt), -1.553, 1.553);
    const double cp = cos(fc->pitch);
    fwd[0] = cp * sin(fc->yaw);
    fwd[1] = sin(fc->pitch);
    fwd[2] = cp * cos(fc->yaw);
}

/* Moving (left stick; R / X rise, L / left stick sink; B held: the boost), gliding toward the wanted velocity. */
static void move(const Input *in, double dt, const double fwd[3]) {
    const double right[3] = {-cos(fc->yaw), 0, sin(fc->yaw)};
    const double sp = fc->speed * ((in->held & ZN_BUTTON_B) ? *v_boost : 1);
    const double glide = 1 - exp(-dt * 8);
    const double rise =
        ((in->held & (ZN_BUTTON_R | ZN_BUTTON_X)) ? 1 : 0) - ((in->held & (ZN_BUTTON_L | ZN_BUTTON_STICK_L)) ? 1 : 0);
    for (int i = 0; i < 3; i++) {
        fc->vel[i] += ((((fwd[i] * in->ly) + (right[i] * in->lx) + (i == 1 ? rise : 0)) * sp) - fc->vel[i]) * glide;
        fc->pos[i] += fc->vel[i] * dt;
    }
}

/* The eye and a target 1 m ahead into the hook's registers and the camera; the field of view; where it is (for the
   minimap and world veneers). */
static void write_camera(uint64_t camera, ZNContext *c, uint64_t fov_at, const double fwd[3]) {
    const double dv[6] =
        {fc->pos[0], fc->pos[1], fc->pos[2], fc->pos[0] + fwd[0], fc->pos[1] + fwd[1], fc->pos[2] + fwd[2]};
    const float fv[6] = {(float)dv[0], (float)dv[1], (float)dv[2], (float)dv[3], (float)dv[4], (float)dv[5]};
    const float up[3] = {0, 1, 0};
    zn_set_q_d(c, 1, dv[0]);
    zn_set_q_d(c, 2, dv[1]);
    zn_set_q_d(c, 0, dv[2]);
    zn_set_q_d(c, 3, dv[3]);
    zn_set_q_d(c, 4, dv[4]);
    zn_set_q_d(c, 5, dv[5]);
    zn_set_q_f(c, 7, 0);
    zn_set_q_f(c, 16, 1);
    zn_set_q_f(c, 17, 0);
    memcpy((uint8_t *)(uintptr_t)camera + CAMERA_EYE_AT_D, dv, sizeof dv);
    memcpy((uint8_t *)(uintptr_t)camera + CAMERA_EYE_AT, fv, sizeof fv);
    memcpy((uint8_t *)(uintptr_t)camera + CAMERA_UP, up, sizeof up);
    GAME(float, fov_at) = fc->fov;
    fc->written_fov = fc->fov;
    where_set(fc->pos);
    __atomic_store_n(&fc->map_on, *on_map, __ATOMIC_RELEASE);
    __atomic_store_n(&fc->world_on, *on_world, __ATOMIC_RELEASE);
}

static void camera_locked(uint64_t controller, uint64_t camera, ZNContext *c) {
    const uint64_t fov_at = controller + CONTROLLER_FOV;
    const uint64_t now = zn_now_ns();
    if (!atomic_load(&fc->want)) {
        land(fov_at, now);
        return;
    }
    if (!fc->active && !take_over(c, fov_at, now)) {
        return;
    }
    if (++fc->calls && !fc->reported && now - fc->since > ZN_S(1)) {
        fc->reported = 1;
        ZN_LOG("driving the gameplay camera, %u updates in the first second", fc->calls);
    }
    const double dt = clampd((double)(int64_t)(now - fc->last) * 1e-9, 0, 0.1);
    const Input input = read_input(now);
    fc->last = now;
    if (input.pressed & ZN_BUTTON_PLUS) {
        fly(0);
    }
    adjust_speed(&input, dt, now);
    if (input.pressed & ZN_BUTTON_A) {
        fc->fov = fc->game_fov;
        fc->speed = *v_speed;
    }
    double fwd[3];
    steer(&input, dt, fwd);
    move(&input, dt, fwd);
    write_camera(camera, c, fov_at, fwd);
}

/* only the gameplay camera, and only while it flies or lets go */
static void camera(ZNContext *c) {
    /* switched off while it flies: back to Link */
    if (atomic_load(&fc->want) && !*on) {
        fly(0);
    }
    if (!c->x[20] || c->x[20] != atomic_load_explicit(game_cam, memory_order_relaxed)) {
        return;
    }
    if (!atomic_load(&fc->want) && !fc->active && !fc->restoring) {
        return;
    }
    os_unfair_lock_lock(&fc->lock);
    camera_locked(c->x[19], c->x[20], c);
    os_unfair_lock_unlock(&fc->lock);
}

static const ZNSite SITES[] = {
    ZN_HOOK("lookat_camera_update_site", camera), /* adrp x9: the camera update's first look at its kind */
};

ZN_MOD(freecam, 10, "freecam", "Free camera (key 0 / touchpad)", "Free camera", NULL) {
    uint8_t *vr = h->upstream("g_vr_cam");
    void **headlook = (void **)h->upstream("g_vr_headlook");
    int fresh = 0;
    installed = 0;
    fc = h->keep_fresh("freecam.3", sizeof(FC), &fresh);
    on = h->sw("freecam");
    on_map = h->sw("freecam_map");
    on_world = h->sw("freecam_world");
    v_speed = h->value("freecam.speed", "Start speed (m/s; A resets to it)", 1, 100, 12);
    v_boost = h->value("freecam.boost", "Boost while B is held (x)", 1, 20, 5);
    v_look = h->value("freecam.look", "Look speed", 0.5, 5, 1.92);
    /* the gameplay camera: the head-look hook's */
    if (!fc || !v_speed || !v_boost || !v_look || !vr || !headlook || !*headlook || !ZN_SITES(SITES)) {
        return 0;
    }
    if (fresh) {
        fc->speed = *v_speed;
    }
    game_cam = (const _Atomic uint64_t *)(void *)(vr + 8);
    if (atomic_load(&fc->want)) {
        (void)h->take_pad(ZN_LIB, 1); /* a reload while it flies: this generation's take */
    }
    h->on_key(key);
    h->on_tick(tick);
    h->on_command(command);
    installed = 1;
    return 1;
}

/* before an unload: back to Link, the game's field of view back */
ZN_STOP {
    if (!fc) {
        return 1;
    }
    fly(0);
    os_unfair_lock_lock(&fc->lock);
    const int landed = !fc->active && !fc->restoring;
    os_unfair_lock_unlock(&fc->lock);
    return landed;
}

/* Where the minimap asks for the player (x0 its out: x, y, z): while it flies, the camera's place, the function not run
 */
static void map_follow(ZNContext *c) {
    if (__atomic_load_n(&fc->map_on, __ATOMIC_ACQUIRE) && c->x[0]) {
        float p[3];
        where_get(p);
        for (int i = 0; i < 3; i++) {
            GAME(float, c->x[0] + ((uint64_t)i * 4)) = p[i];
        }
        c->skip = ZN_RETURN;
    }
}

static const ZNSite MAP[] = {
    ZN_PREFIX("minimap_follow_site", map_follow), /* stp d11, d10, [sp, #-0x80]!: its start */
};

ZN_MOD(freecam_map, 11, "freecam_map", "Minimap follows the camera", "Free camera", "freecam") {
    return ZN_SITES(MAP); /* the loader leaves it out while freecam is out */
}

/* The world streaming's centre (its snapshot at sp + WORLD_STREAM_CENTRE for the call world_stream_call): while it
   flies, the camera's place for the call, the game's own back after it. */
static __thread int world_swapped;      /* this thread's call has the camera's place */
static __thread uint8_t world_save[12]; /* that call's own centre, given back after it */

static void world_before(ZNContext *c) {
    uint8_t *centre = (uint8_t *)(uintptr_t)(c->sp + WORLD_STREAM_CENTRE);
    if (!__atomic_load_n(&fc->world_on, __ATOMIC_ACQUIRE)) {
        return;
    }
    float p[3];
    memcpy(world_save, centre, sizeof world_save);
    where_get(p);
    memcpy(centre, p, sizeof p);
    world_swapped = 1;
}

static void world_after(ZNContext *c) {
    if (world_swapped) {
        memcpy((uint8_t *)(uintptr_t)(c->sp + WORLD_STREAM_CENTRE), world_save, sizeof world_save);
        world_swapped = 0;
    }
}

static const ZNSite WORLD[] = {
    ZN_HOOK("world_stream_call", world_before), /* blr x8 */
    ZN_AFTER("world_stream_call", world_after),
};

ZN_MOD(freecam_world, 12, "freecam_world", "World loads around the camera", "Free camera", "freecam") {
    return ZN_SITES(WORLD);
}
