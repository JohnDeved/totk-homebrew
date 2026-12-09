/* The DualSense bowstring: upstream's slope-feedback call as Link starts drawing comes in over the build-up time (a
   live value, 0.48 s: 12 steps, a smoothstep from 2 % to all of it) instead of at full strength with R2 already deep;
   an off call on that trigger (the draw ended) stops the build-up. Its steps are the loader's timers (delay, on the
   Mac's main thread): a reload or unload drops the ones still to come. */
#include <zonai/zonai.h>

#include <stdatomic.h>
#include <stdlib.h>

enum {
    STEPS = 12,
};

typedef struct {
    void *trigger;
    float start, end, lo, hi; /* upstream's call */
    ZNSlope original;
    unsigned id; /* this ramp; a newer one (or an off call) ends it */
    int step;    /* the next step */
} Ramp;

static uint32_t *on;
static const double *build_up;
static _Atomic(void *) bow_trigger; /* the trigger being ramped: set where the game sets it, read on the main queue */
static _Atomic unsigned bow_ramp;   /* the running ramp's number: a newer one, an off call or the landing ends it */

/* one step of a ramp (the Mac's main thread), the next one a twelfth of the build-up later */
static void step(void *arg) {
    Ramp *r = arg;
    if (r->id != atomic_load(&bow_ramp) || r->trigger != atomic_load(&bow_trigger)) {
        free(r);
        return;
    }
    const float x = (float)(r->step + 1) / (float)STEPS;
    const float f = *on ? x * x * (3 - (2 * x)) : 1;
    r->original(r->trigger, r->start, r->end, r->lo * f, r->hi * f);
    r->step++;
    if (f >= 1 || !zn_host->delay((uint64_t)(*build_up / (double)STEPS * 1e9), ZN_ON_MAC, step, r)) {
        free(r);
    }
}

static int slope(void *trigger, float s, float e, float lo, float hi, ZNSlope original) {
    Ramp *r = *on ? malloc(sizeof *r) : NULL;
    if (!r) {
        return 0;
    }
    atomic_store(&bow_trigger, trigger);
    *r = (Ramp){trigger, s, e, lo, hi, original, atomic_fetch_add(&bow_ramp, 1) + 1, 0};
    if (!zn_host->delay(0, ZN_ON_MAC, step, r)) { /* its first step at once, on the Mac's main thread */
        free(r);
        return 0;
    }
    return 1;
}

static void off(void *trigger) {
    void *ramped = trigger;
    if (atomic_compare_exchange_strong(&bow_trigger, &ramped, NULL)) {
        atomic_fetch_add(&bow_ramp, 1);
    }
}

/* before an unload or a reload: a ramp in progress ends (its steps are this library's) */
ZN_STOP {
    atomic_fetch_add(&bow_ramp, 1);
    atomic_store(&bow_trigger, NULL);
    return 1;
}

ZN_MOD(
    bow_trigger,
    50,
    "bow_trigger",
    "R2's bowstring builds up as Link draws (no kick)",
    "DualSense (Input › DualSense bow trigger on)",
    NULL
) {
    on = h->sw("bow_trigger");
    build_up = h->value("bow_trigger.time", "Build-up time (s)", 0.1, 2, 0.48);
    if (!build_up || !ZN_HAS(h, delay)) {
        return 0;
    }
    h->on_slope(slope);
    h->on_trigger_off(off);
    return 1;
}
