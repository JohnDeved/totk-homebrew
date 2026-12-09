/* The inputs the libraries share: toggles (on_toggle: key 0, a touchpad tap, a command line, each input only while it
   is free) and the analog triggers for pad_now (the Mac controllers' at the 120 Hz tick: the most pressed one's). */

#include "loader/internal.h"

enum {
    PADS = 8, /* the tick's controllers at most (ui/input.m) */
};

static _Atomic uint32_t trigger_l, trigger_r; /* floats' bits */
static _Atomic uint64_t triggers_at;
static int touch_was[PADS]; /* each controller's touchpad at the last tick (the Mac's main thread's) */

static uint32_t bits_of(float f) {
    uint32_t b = 0;
    memcpy(&b, &f, sizeof b);
    return b;
}

static float float_of(uint32_t b) {
    float f = 0;
    memcpy(&f, &b, sizeof f);
    return f;
}

/* ---- toggles ---- */
void h_on_toggle(int inputs, const char *command, void (*fn)(int input)) {
    const int had = staging ? staging->nhandlers : 0;
    on_named(H_TOGGLE, command, (void *)fn);
    if (staging && staging->nhandlers > had) { /* taken (while a mod installs) */
        staging->handlers[had].flags = inputs;
    }
}

/* each toggle on that input (when it is free) */
static void toggled(int input, int flag) {
    if (!h_input_free(input)) {
        return;
    }
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_TOGGLE]; k++) {
        if (h->flags[H_TOGGLE][k] & flag) {
            ((void (*)(int))h->fn[H_TOGGLE][k])(input);
        }
    }
}

void inputs_key(int code) {
    if (code == ZN_KEY_DIGIT_0) {
        toggled(ZN_INPUT_KEY0, ZN_TOGGLE_KEY0);
    }
}

int inputs_command(const char *line) {
    Handlers *h = hs();
    int took = 0;
    for (int k = 0; k < h->n[H_TOGGLE]; k++) {
        if (h->name[H_TOGGLE][k][0] && strcmp(h->name[H_TOGGLE][k], line) == 0) {
            ((void (*)(int))h->fn[H_TOGGLE][k])(0);
            took = 1;
        }
    }
    return took;
}

/* the tick: the most pressed triggers kept for pad_now; a tap (a touchpad's press) toggles */
void inputs_tick(const ZNPad *pads, int n) {
    float l = 0;
    float r = 0;
    for (int i = 0; i < n && i < PADS; i++) {
        l = fmaxf(l, pads[i].left);
        r = fmaxf(r, pads[i].right);
        if (pads[i].touchpad >= 0) {
            if (pads[i].touchpad && !touch_was[i]) {
                toggled(ZN_INPUT_TOUCHPAD, ZN_TOGGLE_TOUCHPAD);
            }
            touch_was[i] = pads[i].touchpad;
        }
    }
    if (n > 0) {
        atomic_store(&trigger_l, bits_of(l));
        atomic_store(&trigger_r, bits_of(r));
        atomic_store(&triggers_at, zn_now_ns());
    }
}

/* ---- pad_now: pad_read's, and the triggers (a developer's pad plan's stand-ins while it holds them) ---- */
int h_pad_now(const char *key, ZNPadNow *out, size_t n) {
    ZNPadIn in;
    ZNPadNow now = {0};
    const int taken = h_pad_read(key, &in);
    now.held = in.held;
    now.pressed = in.pressed;
    now.lx = in.lx;
    now.ly = in.ly;
    now.rx = in.rx;
    now.ry = in.ry;
    now.at = in.at;
    if (inputs_dev_triggers(&now.lt, &now.rt)) {
        now.triggers_at = zn_now_ns();
    } else {
        now.lt = float_of(atomic_load(&trigger_l));
        now.rt = float_of(atomic_load(&trigger_r));
        now.triggers_at = atomic_load(&triggers_at);
    }
    if (out) {
        memset(out, 0, n);
        memcpy(out, &now, n < sizeof now ? n : sizeof now);
    }
    return taken;
}
