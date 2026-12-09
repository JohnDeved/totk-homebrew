/* Pad: Switch buttons and sticks held for the game, whatever the keyboard or controller layout. */

#include "loader/dev/dev_int.h"

/* ---- pad: Switch buttons and sticks held for the game, whatever the keyboard or controller layout ---- */
enum {
    STEPS = 32,
};

typedef struct {
    uint64_t buttons, until; /* until: the end, in zn_now_ns() */
    int32_t stick[4];        /* lx, ly, rx, ry */
    int sticks;              /* 1: the sticks are set */
    float trigger[2];        /* lt, rt: the analog triggers pad_now gives while the step holds */
    int triggers;            /* 1: they are set */
} Step;

typedef struct {
    Step step[STEPS];
    int n;
} Plan;

static Plan plans[2]; /* the game reads plans[active]; a new plan is written into the other, then made active */

static _Atomic int active;
static _Atomic int playing; /* a plan given and not yet over: pad_done (an event for "await") when it is */

static _Atomic unsigned pad_reads[5], pad_states[5], pad_applied[5]; /* per style: reads, states read, changed */

/* the stick directions as the system reports them as buttons (bits 16..23: left stick l u r d, then right) */
static uint64_t stick_bits(const Step *p) {
    uint64_t b = 0;
    for (int s = 0; s < 2; s++) {
        const int32_t x = p->stick[(size_t)2 * (size_t)s];
        const int32_t y = p->stick[((size_t)2 * (size_t)s) + 1];
        const int base = 16 + (4 * s);
        b |= (uint64_t)(x < -16384) << base | (uint64_t)(y > 16384) << (base + 1);
        b |= (uint64_t)(x > 16384) << (base + 2) | (uint64_t)(y < -16384) << (base + 3);
    }
    return b;
}

/* the step held now, or NULL */
static const Step *step_now(void) {
    const Plan *p = &plans[atomic_load(&active)];
    const uint64_t now = zn_now_ns();
    for (int i = 0; i < p->n; i++) {
        if (now < p->step[i].until) {
            return &p->step[i];
        }
    }
    return NULL;
}

void dev_pad(int style, int n, ZNNpad *o) {
    const int s = style >= 0 && style < 5 ? style : 0;
    atomic_fetch_add(&pad_reads[s], 1);
    atomic_fetch_add(&pad_states[s], (unsigned)(n > 0 ? n : 0));
    const Step *p = step_now();
    if (!p) {
        if (atomic_exchange(&playing, 0)) {
            dev_event("pad_done", "", 1);
        }
        return;
    }
    atomic_fetch_add(&pad_applied[s], n > 0);
    const uint64_t b = p->buttons | (p->sticks ? stick_bits(p) : 0);
    for (int k = 0; k < n; k++) {
        o[k].buttons |= b;
        if (p->sticks) {
            o[k].lx = p->stick[0];
            o[k].ly = p->stick[1];
            o[k].rx = p->stick[2];
            o[k].ry = p->stick[3];
        }
    }
}

static const char *const BUTTON_NAMES[16] =
    {"a", "b", "x", "y", "lstick", "rstick", "l", "r", "zl", "zr", "plus", "minus", "left", "up", "right", "down"};

/* "a+zr+up" as button bits; 0 and *bad for an unknown name */
static uint64_t button_bits(const char *spec, int *bad) {
    char copy[128];
    uint64_t b = 0;
    snprintf(copy, sizeof copy, "%s", spec);
    char *save = NULL;
    for (char *w = strtok_r(copy, "+", &save); w; w = strtok_r(NULL, "+", &save)) {
        int found = strcmp(w, "none") == 0;
        for (int i = 0; i < 16 && !found; i++) {
            if (strcmp(w, BUTTON_NAMES[i]) == 0) {
                b |= 1ULL << i;
                found = 1;
            }
        }
        *bad |= !found;
    }
    return b;
}

/* one "lt=" / "rt=" word (0..1) into the step's analog triggers: 1, or 0 when it is neither */
static int trigger_arg(const char *w, Step *p) {
    const int lt = strncmp(w, "lt=", 3) == 0;
    if (!lt && strncmp(w, "rt=", 3) != 0) {
        return 0;
    }
    const int which = lt ? 0 : 1;
    p->trigger[which] = fminf(fmaxf(strtof(w + 3, NULL), 0), 1);
    p->triggers = 1;
    return 1;
}

int inputs_dev_triggers(float *lt, float *rt) {
    const Step *p = step_now();
    if (!p || !p->triggers) {
        return 0;
    }
    *lt = p->trigger[0];
    *rt = p->trigger[1];
    return 1;
}

/* one "lx=" / "ly=" / "rx=" / "ry=" word into the step's stick: 1, or 0 when it is none of them */
static int stick_arg(const char *w, Step *p) {
    static const char *const axes = "lx=ly=rx=ry=";
    for (int i = 0; i < 4; i++) {
        if (strncmp(w, axes + ((size_t)3 * (size_t)i), 3) == 0) {
            const long v = strtol(w + 3, NULL, 10);
            p->stick[i] = (int32_t)(v < -32767 ? -32767 : v);
            if (v > 32767) {
                p->stick[i] = 32767;
            }
            p->sticks = 1;
            return 1;
        }
    }
    return 0;
}

/* One step from its words (buttons [seconds] [sticks]), ending at *t: 1, or 0 for a bad button name. */
static int parse_step(char **w, int n, uint64_t *t, Step *p) {
    int bad = 0;
    double seconds = 0.2;
    memset(p, 0, sizeof *p);
    p->buttons = button_bits(w[0], &bad);
    for (int k = 1; k < n; k++) {
        char *end = NULL;
        const double v = strtod(w[k], &end);
        if (!stick_arg(w[k], p) && !trigger_arg(w[k], p) && end != w[k] && !*end && v > 0) {
            seconds = v;
        }
    }
    *t += (uint64_t)(seconds * 1e9);
    p->until = *t;
    return !bad;
}

/* what the game's controller reads were, per style (full key, joy dual, joy left, joy right, handheld) */
static int pad_status(void) {
    for (int s = 0; s < 5; s++) {
        reply(
            "style %d: %u reads (at %p), %u states, %u changed\n",
            s,
            atomic_load(&pad_reads[s]),
            (void *)&pad_reads[s],
            atomic_load(&pad_states[s]),
            atomic_load(&pad_applied[s])
        );
    }
    return 1;
}

/* pad <buttons> [seconds] [sticks] [then <buttons> [seconds] [sticks]]...: held one after the other, no gap between */
int cmd_pad(char **a, int n) {
    if (n < 2) {
        return pad_status();
    }
    Plan *p = &plans[!atomic_load(&active)];
    uint64_t t = zn_now_ns();
    double total = 0;
    p->n = 0;
    for (int from = 1, k = 1; k <= n && p->n < STEPS; k++) {
        if (k < n && strcmp(a[k], "then") != 0) {
            continue;
        }
        if (k == from || !parse_step(a + from, k - from, &t, &p->step[p->n])) {
            return fail(
                "pad <buttons a+zr+up... | none> [seconds] [lx= ly= rx= ry=] [then ...]: a b x y lstick rstick l "
                "r zl zr plus minus left up right down"
            );
        }
        p->n++;
        from = k + 1;
    }
    atomic_store(&active, !atomic_load(&active));
    atomic_store(&playing, 1);
    total = (double)(t - zn_now_ns()) / 1e9;
    reply("pad: %d steps, %.2f s\n", p->n, total);
    return 1;
}

/* key <code>: a Mac key down as the libraries see it, on the Mac's main thread (a scripted session has no keyboard) */
int cmd_key(char **a, int n) {
    char *end = NULL;
    const long code = n == 2 ? strtol(a[1], &end, 10) : -1;
    if (!end || *end || code < 0 || code > 255) {
        return fail("key <code>: the Mac's virtual key code (29: the 0 key)");
    }
    dispatch_sync(dispatch_get_main_queue(), ^{
        zn_key((int)code);
    });
    reply("key %ld\n", code);
    return 1;
}

/* tick [tap] [lt=<0..1>] [rt=<0..1>]: one 120 Hz tick with a stand-in controller, on the Mac's main thread (a tap: its
   touchpad pressed on it and let go on the next) */
int cmd_tick(char **a, int n) {
    static const int stand_in = 0; /* its id */
    ZNPad pad = {&stand_in, 0, 0, 0};
    for (int k = 1; k < n; k++) {
        if (is(a[k], "tap")) {
            pad.touchpad = 1;
        } else if (strncmp(a[k], "lt=", 3) == 0 || strncmp(a[k], "rt=", 3) == 0) {
            *(a[k][0] == 'l' ? &pad.left : &pad.right) = fminf(fmaxf(strtof(a[k] + 3, NULL), 0), 1);
        } else {
            return fail("tick [tap] [lt=<0..1>] [rt=<0..1>]");
        }
    }
    dispatch_sync(dispatch_get_main_queue(), ^{
        ZNPad up = pad;
        up.touchpad = 0;
        zn_tick(&pad, 1);
        zn_tick(&up, 1);
    });
    reply("tick%s lt %.2f rt %.2f\n", pad.touchpad ? " tap" : "", (double)pad.left, (double)pad.right);
    return 1;
}

/* dualsense slope <start> <end> <lo> <hi> | off: the DualSense handlers on a stand-in trigger (dispatch.m) */
int cmd_dualsense(char **a, int n) {
    if (n == 2 && is(a[1], "off")) {
        zn_dualsense_simulate(0, 0, 0, 0, 0);
        reply("dualsense: off sent\n");
        return 1;
    }
    float v[4];
    for (int i = 0; i < 4; i++) {
        char *end = NULL;
        v[i] = n == 6 && is(a[1], "slope") ? strtof(a[i + 2], &end) : 0;
        if (!end || *end) {
            return fail("dualsense slope <start> <end> <lo> <hi> | off");
        }
    }
    zn_dualsense_simulate(1, v[0], v[1], v[2], v[3]);
    reply("dualsense: slope sent\n");
    return 1;
}
