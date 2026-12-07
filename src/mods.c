/* The game patches (1.4.3's own code changed through veneers near main) and the free camera. The findings behind each
   address: the fork archive (JohnDeved/MacNativeGames main: games/totk/runtime/homebrew_mods.h, freecam.h) and this
   repository's history. A site whose word is not 1.4.3's own (someone else's patch) leaves its mod out. */
#include "hb.h"
#include <math.h>
#include <pthread.h>
#include <stdatomic.h>
#include <time.h>

/* A64 encodings with absolute addresses (the veneer space is within reach of every site) */
#define M(off) ((uint64_t)(uintptr_t)hb_main + (off))
static uint32_t b_(uint64_t at, uint64_t to) { return 0x14000000u | ((uint32_t)((int64_t)(to - at) >> 2) & 0x3ffffffu); }
static uint32_t o19(uint64_t at, uint64_t to) { return ((uint32_t)((int64_t)(to - at) >> 2) & 0x7ffffu) << 5; }
static uint32_t ldr_lit(uint64_t at, uint64_t lit, unsigned x) { return 0x58000000u | o19(at, lit) | x; }
static uint32_t cbz(uint64_t at, uint64_t to, unsigned w) { return 0x34000000u | o19(at, to) | w; }
static uint32_t bcond(uint64_t at, uint64_t to, unsigned c) { return 0x54000000u | o19(at, to) | c; }
static uint32_t tbz(uint64_t at, uint64_t to, unsigned bit, unsigned w, int nz) { return (nz ? 0x37000000u : 0x36000000u) | bit << 19 | ((uint32_t)((int64_t)(to - at) >> 2) & 0x3fffu) << 5 | w; }
static uint32_t adrp(unsigned rd, uint64_t at, uint64_t to) { const uint32_t i = (uint32_t)((int64_t)(to >> 12) - (int64_t)(at >> 12)) & 0x1fffffu; return 0x90000000u | (i & 3) << 29 | (i >> 2) << 5 | rd; }
static void lit(uint32_t *w, unsigned word, const void *p) { const uint64_t a = (uint64_t)(uintptr_t)p; memcpy(&w[word], &a, 8); }
static void jump(uint64_t site, uint64_t to) { const uint32_t w = b_(M(site), to); hb_main_later(site, &w, 4); }
static int expect(uint64_t off, uint32_t want) {
    if (hb_word(off) != want) fprintf(stderr, "[homebrew] main+%#llx is %08x, not 1.4.3's %08x: its mod is out\n", (unsigned long long)off, hb_word(off), want);
    return hb_word(off) == want;
}

/* No shield wear surfing on a cart: the surf wear ratio (+0x6f4) is 0 for a shield fused (+0x50c) with something slippery
   (bit 8 of +0x240), at the wear accumulator (main+0x2b5050) and a surf hit's factor (main+0x301958). */
static void cart_surf(void) {
    uint64_t v, v2;
    if (!expect(0x2b5050, 0xbd46f400u) || !expect(0x301958, 0xbd46f520u) || !(v = hb_veneer(112))) return;
    v2 = v + 48;
    uint32_t w[12] = {0xbd46f400u, ldr_lit(v + 4, v + 40, 8), 0xb9400108u, cbz(v + 12, v + 36, 8), 0x39543008u, cbz(v + 20, v + 36, 8),
                      0xb9424008u, tbz(v + 28, v + 36, 8, 8, 0), 0x1e2703e0u, b_(v + 36, M(0x2b5054))};
    uint32_t w2[14] = {0xbd46f520u, 0xf81f0feau, ldr_lit(v2 + 8, v2 + 48, 10), 0xb940014au, cbz(v2 + 16, v2 + 40, 10), 0x3954312au,
                       cbz(v2 + 24, v2 + 40, 10), 0xb942412au, tbz(v2 + 32, v2 + 40, 8, 10, 0), 0x1e2703e0u, 0xf84107eau, b_(v2 + 44, M(0x30195c))};
    lit(w, 10, &g_hb_on[HB_CART_SURF]); lit(w2, 12, &g_hb_on[HB_CART_SURF]);
    hb_veneer_put(v, w, sizeof w); hb_veneer_put(v2, w2, sizeof w2); jump(0x2b5050, v); jump(0x301958, v2);
    hb_installed(HB_CART_SURF);
}

/* Every Korok on the map, the found ones checked: the found-flag tests (main+0x20fc7fc seed, +0x20fc858 pair) both pass
   and write the icon's frame to the entry's spare byte +0x1e (-1 / 0 seed found / missing, 1 / 2 pair missing / found),
   which both icon loops load (+0x734670, +0x91cfd0) and refresh on a shown icon (+0x734574, +0x91cad0). The minimap too:
   its icon mask (+0xb9ff8c) gets the Korok kind, its zoom test (+0x20fc720) lets them through while both switches are on. */
static void korok_map(void) {
    enum { SEED, PAIR, LIVE, OPEN, KEEP, KEEP_MINI, SITES };
    static const uint64_t site[SITES] = {0x20fc7fc, 0x20fc858, 0x734670, 0x91cfd0, 0x734574, 0x91cad0},
                          back[SITES] = {0x20fc85c, 0x20fc85c, 0x734674, 0x91cfd4, 0x734578, 0x91cad4}, fresh[2] = {0x734638, 0x91cec4};
    static const uint32_t want[SITES] = {0x35000308u, 0x54fff661u, 0x3d407500u, 0x3d4076c0u, 0xb4000635u, 0xb4001fb5u};
    const uint64_t shown = M(0x20fc85c), hidden = M(0x20fc724); uint64_t base, z;
    for (int i = 0; i < SITES; i++) if (!expect(site[i], want[i])) return;
    if (!expect(0x734678, 0x7e21d800u) || !expect(0x91cfdc, 0x7e21d800u) || !(base = hb_veneer(256))) return;
    const uint64_t v[SITES] = {base, base + 64, base + 128, base + 144, base + 160, base + 208}, s = v[SEED], p = v[PAIR];
    uint32_t seed[14] = {ldr_lit(s, s + 48, 9), 0xb9400129u, cbz(s + 8, s + 28, 9), 0x7100011fu, 0x5a9f03e8u, 0x39007a88u, b_(s + 24, shown),
                         cbz(s + 28, s + 40, 8), 0x39007a9fu, b_(s + 36, shown), b_(s + 40, hidden)};
    uint32_t pair[14] = {ldr_lit(p, p + 48, 9), 0xb9400129u, cbz(p + 8, p + 28, 9), 0x1a9f17e8u, 0x11000508u, 0x39007a88u, b_(p + 24, shown),
                         bcond(p + 28, p + 44, 1), 0x52800028u, 0x39007a88u, b_(p + 40, shown), b_(p + 44, hidden)};
    const uint32_t live[3] = {0x39c07908u, 0x1e220100u, b_(v[LIVE] + 8, M(back[LIVE]))}, open[3] = {0x39c07ac8u, 0x1e220100u, b_(v[OPEN] + 8, M(back[OPEN]))};
    lit(seed, 12, &g_hb_on[HB_KOROK_MAP]); lit(pair, 12, &g_hb_on[HB_KOROK_MAP]);
    hb_veneer_put(s, seed, sizeof seed); hb_veneer_put(p, pair, sizeof pair); hb_veneer_put(v[LIVE], live, sizeof live); hb_veneer_put(v[OPEN], open, sizeof open);
    for (int i = 0; i < 2; i++) {   /* a shown icon whose frame differs from the entry's: the setter ([x21+0x40] vtable +0xd0) */
        const uint64_t k = v[KEEP + i];
        const uint32_t keep[12] = {0xb5000000u | o19(k, k + 8) | 21, b_(k + 4, M(fresh[i])), 0xf94022a0u, 0x39c07ac8u, 0x1e220100u, 0xbd402001u,
                                   0x1e212000u, bcond(k + 28, k + 44, 0), 0xf9400008u, 0xf9406908u, 0xd63f0100u, b_(k + 44, M(back[KEEP + i]))};
        hb_veneer_put(k, keep, sizeof keep);
    }
    const uint32_t nop = 0xd503201fu, mask = 0xf2bffee8u;
    for (int i = 0; i < SITES; i++) jump(site[i], v[i]);
    hb_main_later(0x734678, &nop, 4); hb_main_later(0x91cfdc, &nop, 4); hb_installed(HB_KOROK_MAP);
    if (!expect(0xb9ff8c, 0xf2bfdee8u) || !expect(0x20fc720, 0x34000128u) || !(z = hb_veneer(48))) return;
    uint32_t mini[10] = {cbz(z, z + 28, 8), ldr_lit(z + 4, z + 32, 8), 0xb9400108u, cbz(z + 12, z + 24, 8), 0x39414668u,
                         tbz(z + 20, z + 28, 0, 8, 1), b_(z + 24, M(0x20fc724)), b_(z + 28, M(0x20fc744))};
    lit(mini, 8, &g_hb_korok_minimap); hb_veneer_put(z, mini, sizeof mini);
    hb_main_later(0xb9ff8c, &mask, 4); jump(0x20fc720, z); hb_installed(HB_KOROK_MINIMAP);
}

/* The free camera: the look-at camera update (main+0x628828; x19 the controller, x20 the camera) calls hb_fc_hook, which
   hands the gameplay camera's eye / target / up to hb_fc_camera while it flies (the gameplay camera: the one upstream's
   head-look hook publishes, g_vr_cam + 8). The controller comes through main's GetNpadStates imports: the camera gets it,
   the game a pad at rest; buttons held as it lets go stay away until released (Plus must not open the menu). */
enum { FC_A = 1, FC_B = 2, FC_X = 4, FC_LSTICK = 16, FC_L = 64, FC_R = 128, FC_ZL = 256, FC_ZR = 512, FC_PLUS = 1024,
       FC_DLEFT = 1 << 12, FC_DUP = 1 << 13, FC_DRIGHT = 1 << 14, FC_DDOWN = 1 << 15 };
uint64_t g_hb_fc_back; uint32_t g_hb_fc_engaged, g_hb_fc_flying, g_hb_fc_map_on, g_hb_fc_world_on; float g_hb_fc_where[3];
static int fc_installed; static _Atomic int fc_want; static _Atomic int32_t fc_lx, fc_ly, fc_rx, fc_ry;
static _Atomic uint64_t fc_held, fc_pressed, fc_input_at, fc_trig_at; static _Atomic uint32_t fc_trig_l, fc_trig_r;
static const _Atomic uint64_t *fc_game_cam;
static uint64_t fc_now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (uint64_t)t.tv_sec * 1000000000ull + (uint64_t)t.tv_nsec; }
int hb_freecam_on(void) { return atomic_load(&fc_want); }
void hb_freecam_set(int on) {   /* off: the camera side lets go, the game's FOV restored first */
    if (on && (!fc_installed || !__atomic_load_n(&g_hb_on[HB_FREECAM], __ATOMIC_SEQ_CST))) return;
    atomic_store(&fc_want, on);
    if (on) __atomic_store_n(&g_hb_fc_engaged, 1, __ATOMIC_SEQ_CST);
}
void hb_freecam_toggle(void) { hb_freecam_set(!atomic_load(&fc_want)); }
void hb_freecam_triggers(const void *pad, float left, float right) {   /* the pad pressing a trigger keeps the say */
    static const void *owner; static uint64_t owner_at; const uint64_t now = fc_now(); uint32_t l, r;
    if (!(left > 0.02f || right > 0.02f || pad == owner || now - owner_at > 100000000ull)) return;
    owner = pad; owner_at = now; memcpy(&l, &left, 4); memcpy(&r, &right, 4);
    atomic_store(&fc_trig_l, l); atomic_store(&fc_trig_r, r); atomic_store(&fc_trig_at, now);
}
typedef struct { int64_t sampling; uint64_t buttons; int32_t lx, ly, rx, ry; uint32_t attributes, pad; } NpadState;
typedef int (*npad_fn)(NpadState *, int, const uint32_t *);
static npad_fn npad_orig[5]; static _Atomic int npad_was[5]; static _Atomic uint64_t npad_mask[5];
static int npad_filter(int i, int n, NpadState *o) {
    if (n <= 0 || !o || !(o[0].attributes & 1)) return n;   /* nothing, or a style not connected */
    if (atomic_load(&fc_want)) {
        atomic_store(&fc_lx, o[0].lx); atomic_store(&fc_ly, o[0].ly); atomic_store(&fc_rx, o[0].rx); atomic_store(&fc_ry, o[0].ry);
        atomic_fetch_or(&fc_pressed, o[0].buttons & ~atomic_exchange(&fc_held, o[0].buttons)); atomic_store(&fc_input_at, fc_now());
        for (int k = 0; k < n; k++) { o[k].buttons = 0; o[k].lx = o[k].ly = o[k].rx = o[k].ry = 0; }
        atomic_store(&npad_was[i], 1);
    } else {
        if (atomic_exchange(&npad_was[i], 0)) atomic_store(&npad_mask[i], o[0].buttons);
        const uint64_t mask = atomic_fetch_and(&npad_mask[i], o[0].buttons) & o[0].buttons;
        for (int k = 0; mask && k < n; k++) o[k].buttons &= ~mask;
    }
    return n;
}
#define NPAD_WRAP(i) static int npad_wrap##i(NpadState *o, int max, const uint32_t *id) { return npad_filter(i, npad_orig[i](o, max, id), o); }
NPAD_WRAP(0) NPAD_WRAP(1) NPAD_WRAP(2) NPAD_WRAP(3) NPAD_WRAP(4)
static const npad_fn npad_wrap[5] = {npad_wrap0, npad_wrap1, npad_wrap2, npad_wrap3, npad_wrap4};

static struct { int active, restoring; double pos[3], vel[3], yaw, pitch, yaw_rate, pitch_rate, speed, fine_held; float fov, game_fov, written_fov;
                uint64_t last, restore_until, since; unsigned calls, reported; } fc = {.speed = 12};
static double axis(int32_t v) { double a = v / 32767.0, d = 0.08; return fabs(a) < d ? 0 : (a > 0 ? a - d : a + d) / (1 - d); }
static double get_d(const uint8_t *q, int r) { double v; memcpy(&v, q + 16 * r, 8); return v; }
static void put_d(uint8_t *q, int r, double v) { memcpy(q + 16 * r, &v, 8); }
static double clampd(double v, double lo, double hi) { return v < lo ? lo : v > hi ? hi : v; }
static void fc_camera_locked(uint64_t controller, uint64_t camera, uint8_t *q) {
    if (!camera || camera != atomic_load_explicit(fc_game_cam, memory_order_relaxed)) return;   /* only the gameplay camera */
    uint8_t *fovp = (uint8_t *)(uintptr_t)(controller + 0x13c); const uint64_t now = fc_now();
    if (!atomic_load(&fc_want)) {
        if (fc.active) {
            fc.active = 0; fc.restoring = 1; fc.restore_until = now + 500000000ull;
            __atomic_store_n(&g_hb_fc_flying, 0, __ATOMIC_SEQ_CST); __atomic_store_n(&g_hb_fc_map_on, 0, __ATOMIC_SEQ_CST); __atomic_store_n(&g_hb_fc_world_on, 0, __ATOMIC_SEQ_CST);
            fprintf(stderr, "[freecam] off at %.1f %.1f %.1f\n", fc.pos[0], fc.pos[1], fc.pos[2]);
        }
        if (fc.restoring && now < fc.restore_until) {   /* the game's FOV back for half a second, for every camera it drove */
            float f; memcpy(&f, fovp, 4); if (f == fc.written_fov) memcpy(fovp, &fc.game_fov, 4);
            return;
        }
        fc.restoring = 0; __atomic_store_n(&g_hb_fc_engaged, 0, __ATOMIC_SEQ_CST);
        if (atomic_load(&fc_want)) __atomic_store_n(&g_hb_fc_engaged, 1, __ATOMIC_SEQ_CST);
        return;
    }
    if (!fc.active) {   /* take over from the game's camera as it is this frame */
        double f[3] = {get_d(q, 3) - get_d(q, 1), get_d(q, 4) - get_d(q, 2), get_d(q, 5) - get_d(q, 0)}, l = sqrt(f[0] * f[0] + f[1] * f[1] + f[2] * f[2]);
        if (!(l > 1e-6) || !isfinite(l)) return;
        for (int i = 0; i < 3; i++) { f[i] /= l; fc.pos[i] = get_d(q, (i + 1) % 3); fc.vel[i] = 0; }
        fc.yaw = atan2(f[0], f[2]); fc.pitch = asin(clampd(f[1], -1, 1)); fc.yaw_rate = fc.pitch_rate = 0;
        float f_now; memcpy(&f_now, fovp, 4);
        if (!(fc.restoring && f_now == fc.written_fov)) fc.game_fov = f_now;
        if (!(fc.game_fov > 0.05f && fc.game_fov < 3.0f)) fc.game_fov = 0.872665f;
        fc.fov = fc.game_fov; fc.restoring = 0; fc.last = fc.since = now; fc.calls = fc.reported = 0; fc.fine_held = 0;
        atomic_store(&fc_pressed, 0); fc.active = 1;
        fprintf(stderr, "[freecam] on at %.1f %.1f %.1f\n", fc.pos[0], fc.pos[1], fc.pos[2]);
    }
    if (++fc.calls && !fc.reported && now - fc.since > 1000000000ull) { fc.reported = 1; fprintf(stderr, "[freecam] driving the gameplay camera, %u updates in the first second\n", fc.calls); }
    const double dt = clampd((double)(int64_t)(now - fc.last) * 1e-9, 0, 0.1); const int fresh = now - atomic_load(&fc_input_at) < 250000000ull; fc.last = now;
    const double lx = fresh ? axis(atomic_load(&fc_lx)) : 0, ly = fresh ? axis(atomic_load(&fc_ly)) : 0, rx = fresh ? axis(atomic_load(&fc_rx)) : 0, ry = fresh ? axis(atomic_load(&fc_ry)) : 0;
    const uint64_t held = fresh ? atomic_load(&fc_held) : 0, pressed = atomic_exchange(&fc_pressed, 0);
    if (pressed & FC_PLUS) atomic_store(&fc_want, 0);
    if (pressed & FC_DUP) fc.speed = fmin(fc.speed * 1.5, 600);
    if (pressed & FC_DDOWN) fc.speed = fmax(fc.speed / 1.5, 0.25);
    /* fine speed: an analog trigger as fast as it is pressed in (squared, all the way x4 a second); a digital one 10 % a
       press, held past a quarter second x1.6 a second */
    float tl, tr; { uint32_t l = atomic_load(&fc_trig_l), r = atomic_load(&fc_trig_r); memcpy(&tl, &l, 4); memcpy(&tr, &r, 4); }
    const int analog = now - atomic_load(&fc_trig_at) < 250000000ull && (tl > 0.05f || tr > 0.05f);
    const double v = (tr > 0.05f ? tr : 0) - (tl > 0.05f ? tl : 0);
    if (analog) { fc.speed = clampd(fc.speed * exp((v < 0 ? -1 : 1) * v * v * 1.3863 * dt), 0.25, 600); fc.fine_held = 0; }
    const int fine = analog ? 0 : ((held & FC_ZR) ? 1 : 0) - ((held & FC_ZL) ? 1 : 0);
    if (!analog && (pressed & (FC_ZR | FC_ZL))) fc.speed = clampd(fc.speed * ((pressed & FC_ZR) ? 1.1 : 1 / 1.1), 0.25, 600);
    if (fine) { fc.fine_held += dt; if (fc.fine_held > 0.25) fc.speed = clampd(fc.speed * exp(fine * 0.47 * dt), 0.25, 600); } else fc.fine_held = 0;
    if (pressed & FC_A) { fc.fov = fc.game_fov; fc.speed = 12; }
    const float zoom = (float)(((held & FC_DLEFT) ? 1 : 0) - ((held & FC_DRIGHT) ? 1 : 0));
    if (zoom != 0) fc.fov = (float)clampd(fc.fov * expf(zoom * 0.9f * (float)dt), 0.0873f, 2.0944f);
    const double look = 1.92 * (fc.fov / fc.game_fov), ease = 1 - exp(-dt * 14);
    fc.yaw_rate += (-rx * look - fc.yaw_rate) * ease; fc.pitch_rate += (ry * look - fc.pitch_rate) * ease;
    fc.yaw = remainder(fc.yaw + fc.yaw_rate * dt, 2 * M_PI); fc.pitch = clampd(fc.pitch + fc.pitch_rate * dt, -1.553, 1.553);
    const double cp = cos(fc.pitch), fwd[3] = {cp * sin(fc.yaw), sin(fc.pitch), cp * cos(fc.yaw)}, right[3] = {-cos(fc.yaw), 0, sin(fc.yaw)};
    const double sp = fc.speed * ((held & FC_B) ? 5 : 1), glide = 1 - exp(-dt * 8), rise = ((held & (FC_R | FC_X)) ? 1 : 0) - ((held & (FC_L | FC_LSTICK)) ? 1 : 0);
    for (int i = 0; i < 3; i++) { fc.vel[i] += ((fwd[i] * ly + right[i] * lx + (i == 1 ? rise : 0)) * sp - fc.vel[i]) * glide; fc.pos[i] += fc.vel[i] * dt; }
    const double dv[6] = {fc.pos[0], fc.pos[1], fc.pos[2], fc.pos[0] + fwd[0], fc.pos[1] + fwd[1], fc.pos[2] + fwd[2]};   /* eye, a target 1 m ahead */
    const float fv[6] = {(float)dv[0], (float)dv[1], (float)dv[2], (float)dv[3], (float)dv[4], (float)dv[5]}, up[3] = {0, 1, 0}, zero = 0, one = 1;
    put_d(q, 1, dv[0]); put_d(q, 2, dv[1]); put_d(q, 0, dv[2]); put_d(q, 3, dv[3]); put_d(q, 4, dv[4]); put_d(q, 5, dv[5]);
    memcpy(q + 16 * 7, &zero, 4); memcpy(q + 16 * 16, &one, 4); memcpy(q + 16 * 17, &zero, 4);
    memcpy((uint8_t *)(uintptr_t)camera + 0x60, dv, sizeof dv); memcpy((uint8_t *)(uintptr_t)camera + 0x38, fv, sizeof fv); memcpy((uint8_t *)(uintptr_t)camera + 0x50, up, sizeof up);
    memcpy(fovp, &fc.fov, 4); fc.written_fov = fc.fov;
    for (int i = 0; i < 3; i++) { float p = (float)fc.pos[i]; uint32_t u; memcpy(&u, &p, 4); __atomic_store_n((uint32_t *)(void *)&g_hb_fc_where[i], u, __ATOMIC_RELAXED); }
    __atomic_store_n(&g_hb_fc_flying, 1, __ATOMIC_RELEASE);
    __atomic_store_n(&g_hb_fc_map_on, __atomic_load_n(&g_hb_on[HB_FREECAM_MAP], __ATOMIC_RELAXED), __ATOMIC_RELEASE);
    __atomic_store_n(&g_hb_fc_world_on, __atomic_load_n(&g_hb_on[HB_FREECAM_WORLD], __ATOMIC_RELAXED), __ATOMIC_RELEASE);
}
static pthread_mutex_t fc_lock = PTHREAD_MUTEX_INITIALIZER;
__attribute__((used)) void hb_fc_camera(uint64_t controller, uint64_t camera, uint8_t *q) { pthread_mutex_lock(&fc_lock); fc_camera_locked(controller, camera, q); pthread_mutex_unlock(&fc_lock); }
/* Not engaged: one load and back. Engaged: every register saved, hb_fc_camera(x19, x20, the saved q0..q31), restored. */
extern void hb_fc_hook(void);
__asm__(".text\n.p2align 4\n.globl _hb_fc_hook\n_hb_fc_hook:\n"
        "  adrp x16, _g_hb_fc_engaged@PAGE\n  ldr w16, [x16, _g_hb_fc_engaged@PAGEOFF]\n  cbz w16, 9f\n  sub sp, sp, #688\n"
        "  stp x0, x1, [sp, #0]\n  stp x2, x3, [sp, #16]\n  stp x4, x5, [sp, #32]\n  stp x6, x7, [sp, #48]\n  stp x8, x9, [sp, #64]\n  stp x10, x11, [sp, #80]\n"
        "  stp x12, x13, [sp, #96]\n  stp x14, x15, [sp, #112]\n  stp x16, x17, [sp, #128]\n  stp x18, x30, [sp, #144]\n  mrs x16, nzcv\n  str x16, [sp, #160]\n"
        "  stp q0, q1, [sp, #176]\n  stp q2, q3, [sp, #208]\n  stp q4, q5, [sp, #240]\n  stp q6, q7, [sp, #272]\n  stp q8, q9, [sp, #304]\n  stp q10, q11, [sp, #336]\n"
        "  stp q12, q13, [sp, #368]\n  stp q14, q15, [sp, #400]\n  stp q16, q17, [sp, #432]\n  stp q18, q19, [sp, #464]\n  stp q20, q21, [sp, #496]\n"
        "  stp q22, q23, [sp, #528]\n  stp q24, q25, [sp, #560]\n  stp q26, q27, [sp, #592]\n  stp q28, q29, [sp, #624]\n  stp q30, q31, [sp, #656]\n"
        "  mov x0, x19\n  mov x1, x20\n  add x2, sp, #176\n  bl _hb_fc_camera\n"
        "  ldp q0, q1, [sp, #176]\n  ldp q2, q3, [sp, #208]\n  ldp q4, q5, [sp, #240]\n  ldp q6, q7, [sp, #272]\n  ldp q8, q9, [sp, #304]\n  ldp q10, q11, [sp, #336]\n"
        "  ldp q12, q13, [sp, #368]\n  ldp q14, q15, [sp, #400]\n  ldp q16, q17, [sp, #432]\n  ldp q18, q19, [sp, #464]\n  ldp q20, q21, [sp, #496]\n"
        "  ldp q22, q23, [sp, #528]\n  ldp q24, q25, [sp, #560]\n  ldp q26, q27, [sp, #592]\n  ldp q28, q29, [sp, #624]\n  ldp q30, q31, [sp, #656]\n"
        "  ldr x16, [sp, #160]\n  msr nzcv, x16\n  ldp x18, x30, [sp, #144]\n  ldp x0, x1, [sp, #0]\n  ldp x2, x3, [sp, #16]\n  ldp x4, x5, [sp, #32]\n"
        "  ldp x6, x7, [sp, #48]\n  ldp x8, x9, [sp, #64]\n  ldp x10, x11, [sp, #80]\n  ldp x12, x13, [sp, #96]\n  ldp x14, x15, [sp, #112]\n"
        "  add sp, sp, #688\n9:\n  adrp x16, _g_hb_fc_back@PAGE\n  ldr x16, [x16, _g_hb_fc_back@PAGEOFF]\n  br x16\n");

static uint64_t fc_world_save[2];
static void freecam(void) {
    static const uint64_t slot[5] = {0x398b590, 0x398b598, 0x398b5a0, 0x398b5a8, 0x398b5b0};   /* GetNpadStates: JoyDual FullKey JoyLeft JoyRight Handheld */
    uint8_t *vr = hb_upstream("g_vr_cam"); void **headlook = hb_upstream("g_vr_headlook"); uint64_t v, m, s;
    if (!vr || !headlook || !*headlook || !expect(0x628828, 0xf0019a29u)) return;
    for (int i = 0; i < 5; i++) { uint64_t p; memcpy(&p, hb_main + slot[i], 8); if (!p) return; npad_orig[i] = (npad_fn)(uintptr_t)p; }
    if (!(v = hb_veneer(32))) return;
    fc_game_cam = (const _Atomic uint64_t *)(void *)(vr + 8);   /* stp x16, x17 / ldr x16, hook / br x16 / (back) ldp x16, x17 / the adrp / b on */
    uint32_t w[8] = {0xa9bf47f0u, 0x580000b0u, 0xd61f0200u, 0xa8c147f0u, adrp(9, v + 16, M(0x396f000)), b_(v + 20, M(0x62882c))};
    lit(w, 6, (const void *)hb_fc_hook); hb_veneer_put(v, w, sizeof w); g_hb_fc_back = v + 12; jump(0x628828, v);
    for (int i = 0; i < 5; i++) { const uint64_t p = (uint64_t)(uintptr_t)npad_wrap[i]; hb_main_later(slot[i], &p, 8); }
    fc_installed = 1; hb_installed(HB_FREECAM);
    if (expect(0x91a954, 0x6db82bebu) && (m = hb_veneer(72))) {   /* where the map asks for the player (out: x0): the eye while it flies */
        uint32_t mw[18] = {0x580001d0u, 0xb9400211u, 0x34000131u, 0x580001b0u, 0xb9400211u, 0xb9000011u, 0xb9400611u, 0xb9000411u,
                           0xb9400a11u, 0xb9000811u, 0xd65f03c0u, 0x6db82bebu, b_(m + 48, M(0x91a958))};
        lit(mw, 14, &g_hb_fc_map_on); lit(mw, 16, g_hb_fc_where); hb_veneer_put(m, mw, sizeof mw); jump(0x91a954, m); hb_installed(HB_FREECAM_MAP);
    }
    if (expect(0x722324, 0xd63f0100u) && (s = hb_veneer(112))) {   /* the world streaming's centre (the call; x1 the snapshot): the eye for that call */
        uint32_t sw[28] = {0x580002d0u, 0xb9400211u, 0x34000251u, 0x580002b0u, 0xf9402ff1u, 0xf9000211u, 0xb94063f1u, 0xb9000a11u,
                           0x58000250u, 0xf9400211u, 0xf9002ff1u, 0xb9400a11u, 0xb90063f1u, 0xd63f0100u, 0x58000150u, 0xf9400211u,
                           0xf9002ff1u, 0xb9400a11u, 0xb90063f1u, b_(s + 76, M(0x722328)), 0xd63f0100u, b_(s + 84, M(0x722328))};
        lit(sw, 22, &g_hb_fc_world_on); lit(sw, 24, fc_world_save); lit(sw, 26, g_hb_fc_where);
        hb_veneer_put(s, sw, sizeof sw); jump(0x722324, s); hb_installed(HB_FREECAM_WORLD);
    }
}

void hb_mods_install(void) { freecam(); cart_surf(); korok_map(); }
