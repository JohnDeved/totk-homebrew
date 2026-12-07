/* The DualSense bowstring: upstream's slope-feedback call as Link starts drawing comes in over 0.48 s (12 steps of 40 ms,
   a smoothstep from 2 % to all of it) instead of at full strength with R2 already deep; an off call on that trigger
   (the draw ended) stops the build-up. */
#include "../hb.h"
#include <dispatch/dispatch.h>
#include <pthread.h>
static uint32_t *on; static void *bowTrigger; static unsigned bowRamp;   /* main queue */
static void step(void *r2, float s, float e, float lo, float hi, HBSlope original, unsigned ramp, int i) {
    if (ramp != bowRamp || r2 != bowTrigger) return;
    const float x = (float)(i + 1) / 12, f = *on ? x * x * (3 - 2 * x) : 1;
    original(r2, s, e, lo * f, hi * f);
    if (f < 1) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 40 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{ step(r2, s, e, lo, hi, original, ramp, i + 1); });
}
static int slope(void *trigger, float s, float e, float lo, float hi, HBSlope original) {
    if (!*on) return 0;
    const unsigned ramp = ++bowRamp; bowTrigger = trigger;
    if (pthread_main_np()) step(trigger, s, e, lo, hi, original, ramp, 0);
    else dispatch_async(dispatch_get_main_queue(), ^{ step(trigger, s, e, lo, hi, original, ramp, 0); });
    return 1;
}
static void off(void *trigger) { if (trigger == bowTrigger) { ++bowRamp; bowTrigger = NULL; } }
MOD(bow_trigger, 50, "bow_trigger", "R2's bowstring builds up as Link draws (no kick)", "DualSense (Input › DualSense bow trigger on)", NULL) {
    on = h->sw("bow_trigger"); h->on_slope(slope); h->on_trigger_off(off);
    return 1;
}
