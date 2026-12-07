/* The free camera (HB_FREECAM), its minimap (HB_FREECAM_MAP) and world streaming (HB_FREECAM_WORLD): the fork's
   (MacNativeGames games/totk/runtime/freecam.h, with the findings), now from outside.
   - The camera: main+0x628828 (an adrp in the look-at camera update; x19 the camera controller, x20 the camera) goes to a
     veneer that calls hb_fc_hook, which while the free camera is engaged hands the frame's eye / target / up (the saved
     vector registers) to hb_fc_camera. The gameplay camera is the one upstream's head-look hook publishes as view 0's
     (g_vr_cam.cam, exported); without it the free camera is not available.
   - The controller: main imports nn::hid::GetNpadStates for its five pad styles through slots at main+0x398b590 ..
     +0x398b5b0, which upstream fills with its own input functions. Those slots get wrappers: while the free camera has
     the controller they take what the game would have read (sticks, buttons) and hand the game a controller at rest;
     after it lets go the buttons still held stay away from the game until released (Plus must not open the menu).
   - The minimap (main+0x91a954, where the map asks where the player is) and the world streaming's centre (the call at
     main+0x722324) get the camera's eye while it flies and their switch is on. */
#include "a64.h"
#include "hb.h"
#include <math.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

enum { FC_A = 1 << 0, FC_B = 1 << 1, FC_X = 1 << 2, FC_LSTICK = 1 << 4, FC_L = 1 << 6, FC_R = 1 << 7, FC_ZL = 1 << 8, FC_ZR = 1 << 9,
       FC_PLUS = 1 << 10, FC_DLEFT = 1 << 12, FC_DUP = 1 << 13, FC_DRIGHT = 1 << 14, FC_DDOWN = 1 << 15 };

/* Read by hb_fc_hook and the veneers. */
uint64_t g_hb_fc_back = 0;
uint32_t g_hb_fc_engaged = 0;
uint32_t g_hb_fc_flying = 0, g_hb_fc_map_on = 0, g_hb_fc_world_on = 0;
float g_hb_fc_where[3];
static int fc_installed;
static _Atomic int fc_want;
static _Atomic int32_t fc_lx, fc_ly, fc_rx, fc_ry;
static _Atomic uint64_t fc_held, fc_pressed, fc_input_at;
static _Atomic uint32_t fc_trig_l, fc_trig_r;
static _Atomic uint64_t fc_trig_at;
static const _Atomic uint64_t *fc_game_cam;   /* upstream's g_vr_cam.cam: the gameplay camera */

static uint64_t fc_now(void) { struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts); return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec; }
int hb_freecam_on(void) { return atomic_load(&fc_want); }
void hb_freecam_set(int on) {
    if (on && !fc_installed) { fprintf(stderr, "[freecam] not available in this session (see the [freecam] line at start)\n"); return; }
    if (on && !__atomic_load_n(&g_hb_on[HB_FREECAM], __ATOMIC_SEQ_CST)) { fprintf(stderr, "[freecam] switched off in the Homebrew menu\n"); return; }
    atomic_store(&fc_want, on);
    if (on) __atomic_store_n(&g_hb_fc_engaged, 1, __ATOMIC_SEQ_CST);   /* off: the camera side lets go (it restores the FOV first) */
}
void hb_freecam_toggle(void) { hb_freecam_set(!atomic_load(&fc_want)); }
void hb_freecam_triggers(const void *controller, float left, float right) {   /* the controller pressing a trigger keeps the say */
    static const void *owner; static uint64_t owner_at;
    const uint64_t now = fc_now();
    if (!(left > 0.02f || right > 0.02f || controller == owner || now - owner_at > 100000000ull)) return;
    owner = controller; owner_at = now;
    uint32_t l, r; memcpy(&l, &left, 4); memcpy(&r, &right, 4);
    atomic_store(&fc_trig_l, l); atomic_store(&fc_trig_r, r); atomic_store(&fc_trig_at, now);
}
static void fc_input(int32_t lx, int32_t ly, int32_t rx, int32_t ry, uint64_t buttons) {
    atomic_store(&fc_lx, lx); atomic_store(&fc_ly, ly); atomic_store(&fc_rx, rx); atomic_store(&fc_ry, ry);
    const uint64_t before = atomic_exchange(&fc_held, buttons); atomic_fetch_or(&fc_pressed, buttons & ~before);
    atomic_store(&fc_input_at, fc_now());
}

/* ---- the controller: the game's GetNpadStates slots ---- */
typedef struct { int64_t sampling; uint64_t buttons; int32_t lx, ly, rx, ry; uint32_t attributes, pad; } NpadState;
typedef int (*npad_fn)(NpadState *, int, const uint32_t *);
enum { NPAD_SLOTS = 5 };
static const uint64_t npad_slot[NPAD_SLOTS] = {0x398b590, 0x398b598, 0x398b5a0, 0x398b5a8, 0x398b5b0};
static npad_fn npad_orig[NPAD_SLOTS];
static _Atomic int npad_was[NPAD_SLOTS]; static _Atomic uint64_t npad_mask[NPAD_SLOTS];
static int npad_filter(int i, int n, NpadState *out) {
    if (n <= 0 || !out || !(out[0].attributes & 1)) return n;   /* nothing, or a style not connected */
    if (atomic_load(&fc_want)) {
        fc_input(out[0].lx, out[0].ly, out[0].rx, out[0].ry, out[0].buttons);
        for (int k = 0; k < n; k++) { out[k].buttons = 0; out[k].lx = out[k].ly = out[k].rx = out[k].ry = 0; }
        atomic_store(&npad_was[i], 1);
    } else {
        if (atomic_exchange(&npad_was[i], 0)) atomic_store(&npad_mask[i], out[0].buttons);
        const uint64_t mask = atomic_fetch_and(&npad_mask[i], out[0].buttons) & out[0].buttons;
        if (mask) for (int k = 0; k < n; k++) out[k].buttons &= ~mask;
    }
    return n;
}
#define NPAD_WRAP(i) static int npad_wrap##i(NpadState *out, int max, const uint32_t *id) { return npad_filter(i, npad_orig[i](out, max, id), out); }
NPAD_WRAP(0) NPAD_WRAP(1) NPAD_WRAP(2) NPAD_WRAP(3) NPAD_WRAP(4)
static const npad_fn npad_wrap[NPAD_SLOTS] = {npad_wrap0, npad_wrap1, npad_wrap2, npad_wrap3, npad_wrap4};

/* ---- the camera ---- */
static struct {
    int active, restoring;
    double pos[3], vel[3], yaw, pitch, yaw_rate, pitch_rate, speed;
    float fov, game_fov, written_fov;
    uint64_t last, restore_until, since;
    unsigned calls, reported;
    double fine_held;
    int analog;
} fc = {.speed = 12};
static double fc_axis(int32_t v) { double a = v / 32767.0, d = 0.08; if (fabs(a) < d) return 0; return (a > 0 ? a - d : a + d) / (1 - d); }
static double fc_get_d(const uint8_t *q, int reg) { double v; memcpy(&v, q + 16 * reg, 8); return v; }
static void fc_put_d(uint8_t *q, int reg, double v) { memcpy(q + 16 * reg, &v, 8); }
static void fc_put_s(uint8_t *q, int reg, float v) { memcpy(q + 16 * reg, &v, 4); }
static void fc_camera_locked(uint64_t controller, uint64_t camera, uint8_t *q);
static pthread_mutex_t fc_lock = PTHREAD_MUTEX_INITIALIZER;
__attribute__((used)) void hb_fc_camera(uint64_t controller, uint64_t camera, uint8_t *q) {
    pthread_mutex_lock(&fc_lock); fc_camera_locked(controller, camera, q); pthread_mutex_unlock(&fc_lock);
}
static void fc_camera_locked(uint64_t controller, uint64_t camera, uint8_t *q) {
    if (!camera || camera != atomic_load_explicit(fc_game_cam, memory_order_relaxed)) return;   /* only the gameplay camera */
    uint8_t *fovp = (uint8_t *)(uintptr_t)(controller + 0x13c);
    const uint64_t now = fc_now();
    if (!atomic_load(&fc_want)) {
        if (fc.active) {
            fc.active = 0; fc.restoring = 1; fc.restore_until = now + 500000000ull;
            __atomic_store_n(&g_hb_fc_flying, 0, __ATOMIC_SEQ_CST);
            __atomic_store_n(&g_hb_fc_map_on, 0, __ATOMIC_SEQ_CST); __atomic_store_n(&g_hb_fc_world_on, 0, __ATOMIC_SEQ_CST);
            fprintf(stderr, "[freecam] off at %.1f %.1f %.1f\n", fc.pos[0], fc.pos[1], fc.pos[2]);
        }
        if (fc.restoring && now < fc.restore_until) {
            float f; memcpy(&f, fovp, 4);
            if (f == fc.written_fov) memcpy(fovp, &fc.game_fov, 4);
            return;
        }
        fc.restoring = 0;
        __atomic_store_n(&g_hb_fc_engaged, 0, __ATOMIC_SEQ_CST);
        if (atomic_load(&fc_want)) __atomic_store_n(&g_hb_fc_engaged, 1, __ATOMIC_SEQ_CST);
        return;
    }
    const double eye[3] = {fc_get_d(q, 1), fc_get_d(q, 2), fc_get_d(q, 0)}, at[3] = {fc_get_d(q, 3), fc_get_d(q, 4), fc_get_d(q, 5)};
    if (!fc.active) {
        double f[3] = {at[0] - eye[0], at[1] - eye[1], at[2] - eye[2]}, l = sqrt(f[0] * f[0] + f[1] * f[1] + f[2] * f[2]);
        if (!(l > 1e-6) || !isfinite(l)) return;
        for (int i = 0; i < 3; i++) { f[i] /= l; fc.pos[i] = eye[i]; fc.vel[i] = 0; }
        fc.yaw = atan2(f[0], f[2]); fc.pitch = asin(f[1] > 1 ? 1 : f[1] < -1 ? -1 : f[1]); fc.yaw_rate = fc.pitch_rate = 0;
        float f_now; memcpy(&f_now, fovp, 4);
        if (!(fc.restoring && f_now == fc.written_fov)) fc.game_fov = f_now;
        if (!(fc.game_fov > 0.05f && fc.game_fov < 3.0f)) fc.game_fov = 0.872665f;
        fc.fov = fc.game_fov; fc.restoring = 0;
        fc.last = fc.since = now; fc.calls = fc.reported = 0; fc.fine_held = 0;
        atomic_store(&fc_pressed, 0);
        fc.active = 1;
        fprintf(stderr, "[freecam] on at %.1f %.1f %.1f, heading %.0f, pitch %.0f degrees, FOV %.1f degrees, base speed %.1f m/s\n",
                fc.pos[0], fc.pos[1], fc.pos[2], fc.yaw * 57.29578, fc.pitch * 57.29578, fc.game_fov * 57.29578f, fc.speed);
    }
    fc.calls++;
    if (!fc.reported && now - fc.since > 1000000000ull) {
        fc.reported = 1;
        fprintf(stderr, "[freecam] driving the gameplay camera %#llx, %u updates in the first second\n", (unsigned long long)camera, fc.calls);
    }
    double dt = (double)(int64_t)(now - fc.last) * 1e-9; fc.last = now;
    if (dt < 0) dt = 0;
    if (dt > 0.1) dt = 0.1;
    const int fresh = now - atomic_load(&fc_input_at) < 250000000ull;
    const double lx = fresh ? fc_axis(atomic_load(&fc_lx)) : 0, ly = fresh ? fc_axis(atomic_load(&fc_ly)) : 0;
    const double rx = fresh ? fc_axis(atomic_load(&fc_rx)) : 0, ry = fresh ? fc_axis(atomic_load(&fc_ry)) : 0;
    const uint64_t held = fresh ? atomic_load(&fc_held) : 0, pressed = atomic_exchange(&fc_pressed, 0);
    if (pressed & FC_PLUS) { atomic_store(&fc_want, 0); fprintf(stderr, "[freecam] Plus: leaving\n"); }
    if (pressed & FC_DUP) { fc.speed = fmin(fc.speed * 1.5, 600); fprintf(stderr, "[freecam] base speed %.1f m/s\n", fc.speed); }
    if (pressed & FC_DDOWN) { fc.speed = fmax(fc.speed / 1.5, 0.25); fprintf(stderr, "[freecam] base speed %.1f m/s\n", fc.speed); }
    /* Fine speed: an analog trigger as fast as it is pressed in (squared: all the way x4 a second); a digital one 10 % a
       press, held past a quarter second x1.6 a second. */
    float tl, tr; { uint32_t l = atomic_load(&fc_trig_l), r = atomic_load(&fc_trig_r); memcpy(&tl, &l, 4); memcpy(&tr, &r, 4); }
    const int analog = now - atomic_load(&fc_trig_at) < 250000000ull && (tl > 0.05f || tr > 0.05f);
    if (analog) {
        const double v = (tr > 0.05f ? tr : 0) - (tl > 0.05f ? tl : 0);
        fc.speed = fmax(0.25, fmin(600, fc.speed * exp((v < 0 ? -1 : 1) * v * v * 1.3863 * dt)));
        fc.analog = 1; fc.fine_held = 0;
    } else if (fc.analog) {
        fc.analog = 0; fprintf(stderr, "[freecam] base speed %.1f m/s\n", fc.speed);
    }
    const int fine = analog ? 0 : ((held & FC_ZR) ? 1 : 0) - ((held & FC_ZL) ? 1 : 0);
    if (!analog && (pressed & (FC_ZR | FC_ZL))) {
        fc.speed = fmax(0.25, fmin(600, fc.speed * ((pressed & FC_ZR) ? 1.1 : 1 / 1.1)));
        fprintf(stderr, "[freecam] base speed %.1f m/s\n", fc.speed);
    }
    if (fine) {
        fc.fine_held += dt;
        if (fc.fine_held > 0.25) fc.speed = fmax(0.25, fmin(600, fc.speed * exp(fine * 0.47 * dt)));
    } else if (fc.fine_held > 0) {
        if (fc.fine_held > 0.25) fprintf(stderr, "[freecam] base speed %.1f m/s\n", fc.speed);
        fc.fine_held = 0;
    }
    if (pressed & FC_A) { fc.fov = fc.game_fov; fc.speed = 12; fprintf(stderr, "[freecam] the game's FOV, base speed 12 m/s\n"); }
    const float zoom = (float)(((held & FC_DLEFT) ? 1 : 0) - ((held & FC_DRIGHT) ? 1 : 0));
    if (zoom != 0) {
        fc.fov *= expf(zoom * 0.9f * (float)dt);
        if (fc.fov < 0.0873f) fc.fov = 0.0873f;
        if (fc.fov > 2.0944f) fc.fov = 2.0944f;
    }
    const double look = 1.92 * (fc.fov / fc.game_fov), ease = 1 - exp(-dt * 14);
    fc.yaw_rate += (-rx * look - fc.yaw_rate) * ease; fc.pitch_rate += (ry * look - fc.pitch_rate) * ease;
    fc.yaw = remainder(fc.yaw + fc.yaw_rate * dt, 2 * M_PI); fc.pitch += fc.pitch_rate * dt;
    if (fc.pitch > 1.553) fc.pitch = 1.553;
    if (fc.pitch < -1.553) fc.pitch = -1.553;
    const double cp = cos(fc.pitch), fwd[3] = {cp * sin(fc.yaw), sin(fc.pitch), cp * cos(fc.yaw)};
    const double right[3] = {-cos(fc.yaw), 0, sin(fc.yaw)};
    const double sp = fc.speed * ((held & FC_B) ? 5 : 1);
    const double rise = ((held & (FC_R | FC_X)) ? 1 : 0) - ((held & (FC_L | FC_LSTICK)) ? 1 : 0), glide = 1 - exp(-dt * 8);
    for (int i = 0; i < 3; i++) {
        const double want = (fwd[i] * ly + right[i] * lx + (i == 1 ? rise : 0)) * sp;
        fc.vel[i] += (want - fc.vel[i]) * glide;
        fc.pos[i] += fc.vel[i] * dt;
    }
    const double tgt[3] = {fc.pos[0] + fwd[0], fc.pos[1] + fwd[1], fc.pos[2] + fwd[2]};
    fc_put_d(q, 1, fc.pos[0]); fc_put_d(q, 2, fc.pos[1]); fc_put_d(q, 0, fc.pos[2]);
    fc_put_d(q, 3, tgt[0]); fc_put_d(q, 4, tgt[1]); fc_put_d(q, 5, tgt[2]);
    fc_put_s(q, 7, 0); fc_put_s(q, 16, 1); fc_put_s(q, 17, 0);
    uint8_t *cam = (uint8_t *)(uintptr_t)camera;
    const double dv[6] = {fc.pos[0], fc.pos[1], fc.pos[2], tgt[0], tgt[1], tgt[2]};
    const float fv[6] = {(float)dv[0], (float)dv[1], (float)dv[2], (float)dv[3], (float)dv[4], (float)dv[5]}, up[3] = {0, 1, 0};
    memcpy(cam + 0x60, dv, sizeof dv); memcpy(cam + 0x38, fv, sizeof fv); memcpy(cam + 0x50, up, sizeof up);
    memcpy(fovp, &fc.fov, 4); fc.written_fov = fc.fov;
    for (int i = 0; i < 3; i++) { float v = (float)fc.pos[i]; uint32_t u; memcpy(&u, &v, 4); __atomic_store_n((uint32_t *)(void *)&g_hb_fc_where[i], u, __ATOMIC_RELAXED); }
    __atomic_store_n(&g_hb_fc_flying, 1, __ATOMIC_RELEASE);
    __atomic_store_n(&g_hb_fc_map_on, __atomic_load_n(&g_hb_on[HB_FREECAM_MAP], __ATOMIC_RELAXED), __ATOMIC_RELEASE);
    __atomic_store_n(&g_hb_fc_world_on, __atomic_load_n(&g_hb_on[HB_FREECAM_WORLD], __ATOMIC_RELAXED), __ATOMIC_RELEASE);
}

/* Not engaged: one load and back. Engaged: every register saved, hb_fc_camera(x19, x20, the saved q0..q31), restored. */
extern void hb_fc_hook(void);
__asm__(".text\n.p2align 4\n.globl _hb_fc_hook\n_hb_fc_hook:\n"
        "  adrp x16, _g_hb_fc_engaged@PAGE\n  ldr w16, [x16, _g_hb_fc_engaged@PAGEOFF]\n  cbz w16, 9f\n"
        "  sub sp, sp, #688\n"
        "  stp x0, x1, [sp, #0]\n  stp x2, x3, [sp, #16]\n  stp x4, x5, [sp, #32]\n  stp x6, x7, [sp, #48]\n"
        "  stp x8, x9, [sp, #64]\n  stp x10, x11, [sp, #80]\n  stp x12, x13, [sp, #96]\n  stp x14, x15, [sp, #112]\n"
        "  stp x16, x17, [sp, #128]\n  stp x18, x30, [sp, #144]\n  mrs x16, nzcv\n  str x16, [sp, #160]\n"
        "  stp q0, q1, [sp, #176]\n  stp q2, q3, [sp, #208]\n  stp q4, q5, [sp, #240]\n  stp q6, q7, [sp, #272]\n"
        "  stp q8, q9, [sp, #304]\n  stp q10, q11, [sp, #336]\n  stp q12, q13, [sp, #368]\n  stp q14, q15, [sp, #400]\n"
        "  stp q16, q17, [sp, #432]\n  stp q18, q19, [sp, #464]\n  stp q20, q21, [sp, #496]\n  stp q22, q23, [sp, #528]\n"
        "  stp q24, q25, [sp, #560]\n  stp q26, q27, [sp, #592]\n  stp q28, q29, [sp, #624]\n  stp q30, q31, [sp, #656]\n"
        "  mov x0, x19\n  mov x1, x20\n  add x2, sp, #176\n"
        "  bl _hb_fc_camera\n"
        "  ldp q0, q1, [sp, #176]\n  ldp q2, q3, [sp, #208]\n  ldp q4, q5, [sp, #240]\n  ldp q6, q7, [sp, #272]\n"
        "  ldp q8, q9, [sp, #304]\n  ldp q10, q11, [sp, #336]\n  ldp q12, q13, [sp, #368]\n  ldp q14, q15, [sp, #400]\n"
        "  ldp q16, q17, [sp, #432]\n  ldp q18, q19, [sp, #464]\n  ldp q20, q21, [sp, #496]\n  ldp q22, q23, [sp, #528]\n"
        "  ldp q24, q25, [sp, #560]\n  ldp q26, q27, [sp, #592]\n  ldp q28, q29, [sp, #624]\n  ldp q30, q31, [sp, #656]\n"
        "  ldr x16, [sp, #160]\n  msr nzcv, x16\n  ldp x18, x30, [sp, #144]\n"
        "  ldp x0, x1, [sp, #0]\n  ldp x2, x3, [sp, #16]\n  ldp x4, x5, [sp, #32]\n  ldp x6, x7, [sp, #48]\n"
        "  ldp x8, x9, [sp, #64]\n  ldp x10, x11, [sp, #80]\n  ldp x12, x13, [sp, #96]\n  ldp x14, x15, [sp, #112]\n"
        "  add sp, sp, #688\n"
        "9:\n  adrp x16, _g_hb_fc_back@PAGE\n  ldr x16, [x16, _g_hb_fc_back@PAGEOFF]\n  br x16\n");

static void fc_camera_install(void) {
    if (hb_env_off(HB_FREECAM)) { fprintf(stderr, "[freecam] off (TOTK_FREECAM=0)\n"); return; }
    uint8_t *vr = hb_upstream("g_vr_cam"); void **headlook = hb_upstream("g_vr_headlook");
    if (!vr || !headlook || !*headlook) {
        fprintf(stderr, "[freecam] not available: it finds the gameplay camera through upstream's head-look hook (g_vr_cam), which %s\n",
                vr && headlook ? "is off (TOTK_VR_HEADLOOK=0)" : "this upstream does not export");
        hb_unavailable(HB_FREECAM, "upstream's head-look hook is off or missing"); return;
    }
    fc_game_cam = (const _Atomic uint64_t *)(void *)(vr + 8);
    const uint64_t site = 0x628828, page = 0x396f000;
    if (!hb_expect(HB_FREECAM, "free camera", site, 0xf0019a29u)) return;
    for (int i = 0; i < NPAD_SLOTS; i++) {
        uint64_t p; memcpy(&p, hb_main + npad_slot[i], 8);
        if (!p) { fprintf(stderr, "[freecam] not available: main's controller import %d is empty\n", i); hb_unavailable(HB_FREECAM, "the game's controller imports are not set"); return; }
        npad_orig[i] = (npad_fn)(uintptr_t)p;
    }
    const uint64_t v = hb_veneer(32, "free camera");
    if (!v) { hb_unavailable(HB_FREECAM, "no room for its code"); return; }
    uint32_t w[8] = {0xa9bf47f0u /* stp x16, x17, [sp, #-16]! */, 0x580000b0u /* ldr x16, #20 */, 0xd61f0200u /* br x16 */,
                     0xa8c147f0u /* ldp x16, x17, [sp], #16 */, a64_adrp(9, v + 16, M(page)), a64_b(v + 20, M(site + 4)), 0, 0};
    a64_lit(w, 6, (const void *)hb_fc_hook);
    const uint32_t jump = a64_b(M(site), v);
    if (!w[4] || !w[5] || !jump) { hb_unavailable(HB_FREECAM, "out of a branch's reach"); return; }
    hb_veneer_put(v, w, sizeof w);
    g_hb_fc_back = v + 12;
    hb_main_later(site, &jump, 4);
    for (int i = 0; i < NPAD_SLOTS; i++) { const uint64_t p = (uint64_t)(uintptr_t)npad_wrap[i]; hb_main_later(npad_slot[i], &p, 8); }
    fc_installed = 1; hb_installed(HB_FREECAM);
    fprintf(stderr, "[freecam] ready: camera hook at main+%#llx, the controller through main's GetNpadStates imports (key 0, the touchpad click)\n",
            (unsigned long long)site);
}

static void fc_map_install(void) {
    if (!fc_installed) { hb_unavailable(HB_FREECAM_MAP, "needs the free camera"); return; }
    if (hb_env_off(HB_FREECAM_MAP)) { fprintf(stderr, "[freecam] the minimap stays on Link (TOTK_FREECAM_MAP=0)\n"); return; }
    const uint64_t site = 0x91a954;
    if (!hb_expect(HB_FREECAM_MAP, "the free camera's minimap", site, 0x6db82bebu)) return;
    const uint64_t v = hb_veneer(72, "the free camera's minimap");
    if (!v) { hb_unavailable(HB_FREECAM_MAP, "no room for its code"); return; }
    uint32_t w[18] = {
        0x58000000u | (14u << 5) | 16,   /* ldr x16, map_on (word 14) */
        0xb9400211u,                     /* ldr w17, [x16] */
        0x34000000u | (9u << 5) | 17,    /* cbz w17, the function (word 11) */
        0x58000000u | (13u << 5) | 16,   /* ldr x16, where (word 16) */
        0xb9400211u, 0xb9000011u, 0xb9400611u, 0xb9000411u, 0xb9400a11u, 0xb9000811u,   /* x, y, z into [x0] */
        0xd65f03c0u,                     /* ret */
        0x6db82bebu,                     /* the function: stp d11, d10, [sp, #-0x80]! (replaced) */
        a64_b(v + 48, M(site + 4)), 0,
        0, 0, 0, 0};
    a64_lit(w, 14, &g_hb_fc_map_on); a64_lit(w, 16, g_hb_fc_where);
    const uint32_t jump = a64_b(M(site), v);
    if (!w[12] || !jump) { hb_unavailable(HB_FREECAM_MAP, "out of a branch's reach"); return; }
    hb_veneer_put(v, w, sizeof w); hb_main_later(site, &jump, 4);
    hb_installed(HB_FREECAM_MAP);
    fprintf(stderr, "[freecam] the minimap follows the free camera (main+%#llx)\n", (unsigned long long)site);
}

static uint64_t fc_world_save[2];
static void fc_world_install(void) {
    if (!fc_installed) { hb_unavailable(HB_FREECAM_WORLD, "needs the free camera"); return; }
    if (hb_env_off(HB_FREECAM_WORLD)) { fprintf(stderr, "[freecam] the world stays around Link (TOTK_FREECAM_WORLD=0)\n"); return; }
    const uint64_t site = 0x722324;
    if (!hb_expect(HB_FREECAM_WORLD, "the free camera's world streaming", site, 0xd63f0100u)) return;
    const uint64_t v = hb_veneer(112, "the free camera's world streaming");
    if (!v) { hb_unavailable(HB_FREECAM_WORLD, "no room for its code"); return; }
    uint32_t w[28] = {
        0x58000000u | (22u << 5) | 16,                     /* ldr x16, world_on (word 22) */
        0xb9400211u,
        0x34000000u | (18u << 5) | 17,                     /* cbz w17, plain (word 20) */
        0x58000000u | (21u << 5) | 16,                     /* ldr x16, save (word 24) */
        0xf9402ff1u, 0xf9000211u, 0xb94063f1u, 0xb9000a11u,   /* Link's x, y, z into save */
        0x58000000u | (18u << 5) | 16,                     /* ldr x16, where (word 26) */
        0xf9400211u, 0xf9002ff1u, 0xb9400a11u, 0xb90063f1u,   /* the eye into the snapshot */
        0xd63f0100u,                                       /* blr x8 (the call) */
        0x58000000u | (10u << 5) | 16,                     /* ldr x16, save (word 24) */
        0xf9400211u, 0xf9002ff1u, 0xb9400a11u, 0xb90063f1u,   /* Link's position back */
        a64_b(v + 76, M(site + 4)),
        0xd63f0100u, a64_b(v + 84, M(site + 4)),           /* plain: the call; back */
        0, 0, 0, 0, 0, 0};
    a64_lit(w, 22, &g_hb_fc_world_on); a64_lit(w, 24, fc_world_save); a64_lit(w, 26, g_hb_fc_where);
    const uint32_t jump = a64_b(M(site), v);
    if (!w[19] || !w[21] || !jump) { hb_unavailable(HB_FREECAM_WORLD, "out of a branch's reach"); return; }
    hb_veneer_put(v, w, sizeof w); hb_main_later(site, &jump, 4);
    hb_installed(HB_FREECAM_WORLD);
    fprintf(stderr, "[freecam] the world loads around the free camera while it flies (main+%#llx)\n", (unsigned long long)site);
}

void hb_freecam_install(void) {
    fc_camera_install();
    fc_map_install();
    fc_world_install();
}
