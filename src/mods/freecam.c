/* The free camera: a hook on the look-at camera update (main+0x628828; x19 the controller, x20 the camera) drives the
   gameplay camera (the one upstream's head-look hook publishes, g_vr_cam + 8) while it flies; the controller comes from
   the game's own reads (on_pad): the camera gets it, the game a pad at rest, and buttons held as it lets go stay away
   until released. Key 0, the touchpad click (when bound to nothing and not the settings button) and the command
   "freecam" toggle it (the touchpad as the loader's tap: a hold opens the Homebrew panel). Its whole state lives in the
   loader's kept memory, so a reload keeps it flying; unloaded, it lands first (hb_stop). Live values: the start speed,
   the boost while B is held, the look speed. Sub-mods: the minimap follows the camera (main+0x91a954), the world
   streams in around it (the call at main+0x722324). */
#include "../hb.h"
#include "lib/layout.h"

#include <math.h>
#include <os/lock.h>
#include <stdatomic.h>
#include <time.h>

enum {
    FC_A = 1,
    FC_B = 2,
    FC_X = 4,
    FC_LSTICK = 16,
    FC_L = 64,
    FC_R = 128,
    FC_ZL = 256,
    FC_ZR = 512,
    FC_PLUS = 1024,
    FC_DLEFT = 1 << 12,
    FC_DUP = 1 << 13,
    FC_DRIGHT = 1 << 14,
    FC_DDOWN = 1 << 15,
};

/* The whole state, in the loader's kept memory ("freecam.1"): its layout stays as it is, or a reload would read
   another one's (a new layout needs a new key). */
typedef struct {
    os_unfair_lock lock;
    _Atomic int want;
    int active, restoring, reported, touch_was;
    unsigned calls;
    double pos[3], vel[3], yaw, pitch, yaw_rate, pitch_rate, speed, fine_held;
    float fov, game_fov, written_fov;
    uint64_t last, restore_until, since, trig_owner_at;
    const void *trig_owner;
    _Atomic int32_t lx, ly, rx, ry;
    _Atomic uint64_t held, pressed, input_at, trig_at;
    _Atomic uint32_t trig_l, trig_r;
    _Atomic int npad_was[5];
    _Atomic uint64_t npad_mask[5];
    uint32_t flying, map_on, world_on;
    float where[3];
    uint64_t world_save[2]; /* read by the minimap and world veneers */
} FC;

typedef struct {
    double lx, ly, rx, ry;
    uint64_t held, pressed;
} Input;

static FC *fc;
static const HBHost *host;
static const _Atomic uint64_t *game_cam;
static uint32_t *on, *on_map, *on_world;
static int installed;
static int (*settings_button)(void);
static const double *v_speed, *v_boost, *v_look;

static uint64_t now_ns(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return ((uint64_t)t.tv_sec * 1000000000ULL) + (uint64_t)t.tv_nsec;
}

/* ---- switching it on and off: key 0, the touchpad's tap, the command; the controller while it flies ---- */
static void set(int want) {
    if (!want || (installed && *on)) {
        atomic_store(&fc->want, want);
    }
}

static void toggle(void) {
    set(!atomic_load(&fc->want));
}

static void pad(int style, int n, HBNpad *o) {
    /* nothing, or a style not connected */
    if (n <= 0 || !o || style > 4 || !(o[0].attributes & 1)) {
        return;
    }
    if (atomic_load(&fc->want)) {
        atomic_store(&fc->lx, o[0].lx);
        atomic_store(&fc->ly, o[0].ly);
        atomic_store(&fc->rx, o[0].rx);
        atomic_store(&fc->ry, o[0].ry);
        atomic_fetch_or(&fc->pressed, o[0].buttons & ~atomic_exchange(&fc->held, o[0].buttons));
        atomic_store(&fc->input_at, now_ns());
        for (int k = 0; k < n; k++) {
            o[k].buttons = 0;
            o[k].lx = o[k].ly = o[k].rx = o[k].ry = 0;
        }
        atomic_store(&fc->npad_was[style], 1);
        /* buttons held as it lets go stay away from the game until released */
    } else {
        if (atomic_exchange(&fc->npad_was[style], 0)) {
            atomic_store(&fc->npad_mask[style], o[0].buttons);
        }
        const uint64_t mask = atomic_fetch_and(&fc->npad_mask[style], o[0].buttons) & o[0].buttons;
        for (int k = 0; mask && k < n; k++) {
            o[k].buttons &= ~mask;
        }
    }
}

static void key(int code) {
    if (code == 29 && host->game_input() && !layout_bound(0)) {
        toggle();
    }
}

static void tick(const HBPad *p, int n) {
    for (int i = 0; i < n; i++) {
        const uint64_t now = now_ns(); /* the pad pressing a trigger keeps the say over the fine speed */
        if (atomic_load(&fc->want)
            && (p[i].left > 0.02F || p[i].right > 0.02F || p[i].id == fc->trig_owner
                || now - fc->trig_owner_at > 100000000ULL)) {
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
        const int settings_touchpad = settings_button && settings_button() == 16;
        if (p[i].touchpad && !fc->touch_was && host->game_input() && !layout_bound(1) && !settings_touchpad) {
            toggle();
        }
        fc->touch_was = p[i].touchpad;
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

static double get_d(const uint8_t *q, size_t r) {
    double v = 0;
    memcpy(&v, q + (r * 16), 8);
    return v;
}

static void put_d(uint8_t *q, size_t r, double v) {
    memcpy(q + (r * 16), &v, 8);
}

static void put_f(uint8_t *q, size_t r, float v) {
    memcpy(q + (r * 16), &v, 4);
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
static void land(uint8_t *fovp, uint64_t now) {
    if (fc->active) {
        fc->active = 0;
        fc->restoring = 1;
        fc->restore_until = now + 500000000ULL;
        __atomic_store_n(&fc->flying, 0, __ATOMIC_SEQ_CST);
        __atomic_store_n(&fc->map_on, 0, __ATOMIC_SEQ_CST);
        __atomic_store_n(&fc->world_on, 0, __ATOMIC_SEQ_CST);
        host->log("freecam off at %.1f %.1f %.1f", fc->pos[0], fc->pos[1], fc->pos[2]);
    }
    if (fc->restoring && now < fc->restore_until) {
        float f = NAN;
        memcpy(&f, fovp, 4);
        if (f == fc->written_fov) {
            memcpy(fovp, &fc->game_fov, 4);
        }
    } else {
        fc->restoring = 0;
    }
}

/* Taking over from the game's camera as it is this frame. 0: no direction to start from (next frame). */
static int take_over(const uint8_t *q, const uint8_t *fovp, uint64_t now) {
    double f[3] = {get_d(q, 3) - get_d(q, 1), get_d(q, 4) - get_d(q, 2), get_d(q, 5) - get_d(q, 0)};
    const double l = sqrt((f[0] * f[0]) + (f[1] * f[1]) + (f[2] * f[2]));
    if (!(l > 1e-6) || !isfinite(l)) {
        return 0;
    }
    for (size_t i = 0; i < 3; i++) {
        f[i] /= l;
        fc->pos[i] = get_d(q, (i + 1) % 3);
        fc->vel[i] = 0;
    }
    fc->yaw = atan2(f[0], f[2]);
    fc->pitch = asin(clampd(f[1], -1, 1));
    fc->yaw_rate = fc->pitch_rate = 0;
    float f_now = NAN;
    memcpy(&f_now, fovp, 4);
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
    atomic_store(&fc->pressed, 0);
    fc->active = 1;
    host->log("freecam on at %.1f %.1f %.1f", fc->pos[0], fc->pos[1], fc->pos[2]);
    return 1;
}

/* The controller as the pad handler left it; stale after a quarter second (sticks and held buttons at rest). */
static Input read_input(uint64_t now) {
    const int fresh = now - atomic_load(&fc->input_at) < 250000000ULL;
    return (Input){
        .lx = fresh ? axis(atomic_load(&fc->lx)) : 0,
        .ly = fresh ? axis(atomic_load(&fc->ly)) : 0,
        .rx = fresh ? axis(atomic_load(&fc->rx)) : 0,
        .ry = fresh ? axis(atomic_load(&fc->ry)) : 0,
        .held = fresh ? atomic_load(&fc->held) : 0,
        .pressed = atomic_exchange(&fc->pressed, 0),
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
    const int analog = now - atomic_load(&fc->trig_at) < 250000000ULL && (tl > 0.05F || tr > 0.05F);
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
    if (in->pressed & (FC_ZR | FC_ZL)) {
        fc->speed = clampd(fc->speed * ((in->pressed & FC_ZR) ? 1.1 : 1 / 1.1), 0.25, 600);
    }
    const int fine = ((in->held & FC_ZR) ? 1 : 0) - ((in->held & FC_ZL) ? 1 : 0);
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
    if (in->pressed & FC_DUP) {
        fc->speed = fmin(fc->speed * 1.5, 600);
    }
    if (in->pressed & FC_DDOWN) {
        fc->speed = fmax(fc->speed / 1.5, 0.25);
    }
    if (!analog_speed(dt, now)) {
        digital_speed(in, dt);
    }
}

/* Zoom (d-pad left / right) and the view (right stick, eased; slower when zoomed in). Out: where it looks. */
static void steer(const Input *in, double dt, double fwd[3]) {
    const float zoom = (float)(((in->held & FC_DLEFT) ? 1 : 0) - ((in->held & FC_DRIGHT) ? 1 : 0));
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
    const double sp = fc->speed * ((in->held & FC_B) ? *v_boost : 1);
    const double glide = 1 - exp(-dt * 8);
    const double rise = ((in->held & (FC_R | FC_X)) ? 1 : 0) - ((in->held & (FC_L | FC_LSTICK)) ? 1 : 0);
    for (int i = 0; i < 3; i++) {
        fc->vel[i] += ((((fwd[i] * in->ly) + (right[i] * in->lx) + (i == 1 ? rise : 0)) * sp) - fc->vel[i]) * glide;
        fc->pos[i] += fc->vel[i] * dt;
    }
}

/* The eye and a target 1 m ahead into the hook's registers and the camera; the field of view; where it is (for the
   minimap and world veneers). */
static void write_camera(uint64_t camera, uint8_t *q, uint8_t *fovp, const double fwd[3]) {
    const double dv[6] =
        {fc->pos[0], fc->pos[1], fc->pos[2], fc->pos[0] + fwd[0], fc->pos[1] + fwd[1], fc->pos[2] + fwd[2]};
    const float fv[6] = {(float)dv[0], (float)dv[1], (float)dv[2], (float)dv[3], (float)dv[4], (float)dv[5]};
    const float up[3] = {0, 1, 0};
    put_d(q, 1, dv[0]);
    put_d(q, 2, dv[1]);
    put_d(q, 0, dv[2]);
    put_d(q, 3, dv[3]);
    put_d(q, 4, dv[4]);
    put_d(q, 5, dv[5]);
    put_f(q, 7, 0);
    put_f(q, 16, 1);
    put_f(q, 17, 0);
    memcpy((uint8_t *)(uintptr_t)camera + 0x60, dv, sizeof dv);
    memcpy((uint8_t *)(uintptr_t)camera + 0x38, fv, sizeof fv);
    memcpy((uint8_t *)(uintptr_t)camera + 0x50, up, sizeof up);
    memcpy(fovp, &fc->fov, 4);
    fc->written_fov = fc->fov;
    for (int i = 0; i < 3; i++) {
        float p = (float)fc->pos[i];
        __atomic_store(&fc->where[i], &p, __ATOMIC_RELAXED);
    }
    __atomic_store_n(&fc->flying, 1, __ATOMIC_RELEASE);
    __atomic_store_n(&fc->map_on, *on_map, __ATOMIC_RELEASE);
    __atomic_store_n(&fc->world_on, *on_world, __ATOMIC_RELEASE);
}

static void camera_locked(uint64_t controller, uint64_t camera, uint8_t *q) {
    uint8_t *fovp = (uint8_t *)(uintptr_t)(controller + 0x13c);
    const uint64_t now = now_ns();
    if (!atomic_load(&fc->want)) {
        land(fovp, now);
        return;
    }
    if (!fc->active && !take_over(q, fovp, now)) {
        return;
    }
    if (++fc->calls && !fc->reported && now - fc->since > 1000000000ULL) {
        fc->reported = 1;
        host->log("freecam driving the gameplay camera, %u updates in the first second", fc->calls);
    }
    const double dt = clampd((double)(int64_t)(now - fc->last) * 1e-9, 0, 0.1);
    const Input input = read_input(now);
    fc->last = now;
    if (input.pressed & FC_PLUS) {
        atomic_store(&fc->want, 0);
    }
    adjust_speed(&input, dt, now);
    if (input.pressed & FC_A) {
        fc->fov = fc->game_fov;
        fc->speed = *v_speed;
    }
    double fwd[3];
    steer(&input, dt, fwd);
    move(&input, dt, fwd);
    write_camera(camera, q, fovp, fwd);
}

/* only the gameplay camera, and only while it flies or lets go */
static void camera(HBContext *c) {
    /* switched off while it flies: back to Link */
    if (atomic_load(&fc->want) && !*on) {
        atomic_store(&fc->want, 0);
    }
    if (!c->x[20] || c->x[20] != atomic_load_explicit(game_cam, memory_order_relaxed)) {
        return;
    }
    if (!atomic_load(&fc->want) && !fc->active && !fc->restoring) {
        return;
    }
    os_unfair_lock_lock(&fc->lock);
    camera_locked(c->x[19], c->x[20], c->q[0]);
    os_unfair_lock_unlock(&fc->lock);
}

MOD(freecam, 10, "freecam", "Free camera (key 0 / touchpad)", "Free camera", NULL) {
    uint8_t *vr = h->upstream("g_vr_cam");
    void **headlook = (void **)h->upstream("g_vr_headlook");
    host = h;
    installed = 0;
    fc = h->keep("freecam.1", sizeof(FC));
    on = h->sw("freecam");
    on_map = h->sw("freecam_map");
    on_world = h->sw("freecam_world");
    v_speed = h->value("freecam.speed", "Start speed (m/s; A resets to it)", 1, 100, 12);
    v_boost = h->value("freecam.boost", "Boost while B is held (x)", 1, 20, 5);
    v_look = h->value("freecam.look", "Look speed", 0.5, 5, 1.92);
    if (!fc || !v_speed || !v_boost || !v_look) {
        return 0;
    }
    /* the gameplay camera: the head-look hook's */
    if (!vr || !headlook || !*headlook) {
        return 0;
    }
    /* adrp x9: the camera update's first look at its kind */
    if (!h->expect(0x628828, 0xf0019a29U)) {
        return 0;
    }
    if (fc->speed == 0) {
        fc->speed = *v_speed;
    }
    game_cam = (const _Atomic uint64_t *)(void *)(vr + 8);
    settings_button = h->upstream("runtime_gamepad_settings_button");
    if (!h->hook(0x628828, camera)) {
        return 0;
    }
    h->on_pad(pad);
    h->on_key(key);
    h->on_tick(tick);
    h->on_command(command);
    installed = 1;
    return 1;
}

/* before an unload: back to Link, the game's field of view back */
HB_STOP {
    if (!fc) {
        return 1;
    }
    atomic_store(&fc->want, 0);
    os_unfair_lock_lock(&fc->lock);
    const int landed = !fc->active && !fc->restoring;
    os_unfair_lock_unlock(&fc->lock);
    return landed;
}

/* Where the map asks for the player (its first instruction; out: x0): while it flies, the camera's place. */
MOD(freecam_map, 11, "freecam_map", "Minimap follows the camera", "Free camera", "freecam") {
    /* stp d11, d10, [sp, #-0x80]! */
    if (!installed || !h->expect(0x91a954, 0x6db82bebU)) {
        return 0;
    }
    const uint64_t m = h->space(72);
    if (!m) {
        return 0;
    }
    uint32_t w[18] = {
        0x580001d0U,                    /* ldr x16, =map_on */
        0xb9400211U,                    /* ldr w17, [x16] */
        0x34000131U,                    /* cbz w17, +0x24: not flying, the game's */
        0x580001b0U,                    /* ldr x16, =where */
        0xb9400211U,                    /* ldr w17, [x16] */
        0xb9000011U,                    /* str w17, [x0] */
        0xb9400611U,                    /* ldr w17, [x16, #0x4] */
        0xb9000411U,                    /* str w17, [x0, #0x4] */
        0xb9400a11U,                    /* ldr w17, [x16, #0x8] */
        0xb9000811U,                    /* str w17, [x0, #0x8] */
        0xd65f03c0U,                    /* ret */
        0x6db82bebU,                    /* stp d11, d10, [sp, #-0x80]!: the game's */
        a64_b(m + 48, AT(h, 0x91a958)), /* back */
    };
    a64_lit(w, 14, &fc->map_on);
    a64_lit(w, 16, fc->where);
    h->put(m, w, sizeof w);
    return h->jump(0x91a954, m);
}

/* The world streaming's centre (the call at main+0x722324, its snapshot at sp + 0x58): while it flies, the camera's
   place for the call, the game's own put back after it. */
MOD(freecam_world, 12, "freecam_world", "World loads around the camera", "Free camera", "freecam") {
    /* blr x8 */
    if (!installed || !h->expect(0x722324, 0xd63f0100U)) {
        return 0;
    }
    const uint64_t s = h->space(112);
    if (!s) {
        return 0;
    }
    uint32_t w[28] = {
        0x580002d0U,                    /* ldr x16, =world_on */
        0xb9400211U,                    /* ldr w17, [x16] */
        0x34000251U,                    /* cbz w17, +0x48: not flying, the game's call */
        0x580002b0U,                    /* ldr x16, =world_save */
        0xf9402ff1U,                    /* ldr x17, [sp, #0x58]: the game's x, y */
        0xf9000211U,                    /* str x17, [x16] */
        0xb94063f1U,                    /* ldr w17, [sp, #0x60]: z */
        0xb9000a11U,                    /* str w17, [x16, #0x8] */
        0x58000250U,                    /* ldr x16, =where */
        0xf9400211U,                    /* ldr x17, [x16] */
        0xf9002ff1U,                    /* str x17, [sp, #0x58] */
        0xb9400a11U,                    /* ldr w17, [x16, #0x8] */
        0xb90063f1U,                    /* str w17, [sp, #0x60] */
        0xd63f0100U,                    /* blr x8: the call, around the camera */
        0x58000150U,                    /* ldr x16, =world_save */
        0xf9400211U,                    /* ldr x17, [x16] */
        0xf9002ff1U,                    /* str x17, [sp, #0x58]: the game's back */
        0xb9400a11U,                    /* ldr w17, [x16, #0x8] */
        0xb90063f1U,                    /* str w17, [sp, #0x60] */
        a64_b(s + 76, AT(h, 0x722328)), /* back */
        0xd63f0100U,                    /* blr x8: the game's call */
        a64_b(s + 84, AT(h, 0x722328)), /* back */
    };
    a64_lit(w, 22, &fc->world_on);
    a64_lit(w, 24, fc->world_save);
    a64_lit(w, 26, fc->where);
    h->put(s, w, sizeof w);
    return h->jump(0x722324, s);
}
