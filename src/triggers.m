/* The DualSense's bowstring builds up as Link draws (HB_BOW_TRIGGER). Upstream makes R2 resist like a bowstring while
   the game says Link draws (Settings > Input > DualSense bow trigger): one slope-feedback call when the draw starts, off
   when it ends. The game only says so once R2 is held, so that resistance arrived at full strength with the trigger
   already deep and shoved the finger back. This takes the call where it lands -- Apple's
   -[GCDualSenseAdaptiveTrigger setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:], swizzled
   -- and brings the same slope in over 0.48 s (12 steps of 40 ms, a smoothstep from 2 % to all of it). Any other mode
   upstream sets on that trigger (off: the draw ended) stops the build-up. Upstream's own code is not touched. */
#import <GameController/GameController.h>
#import <objc/runtime.h>
#include "hb.h"

enum { BOW_STEPS = 12, BOW_STEP_MS = 40 };
typedef void (*slope_imp)(id, SEL, float, float, float, float);
typedef void (*off_imp)(id, SEL);
static slope_imp slope_original; static off_imp off_original;
static SEL slope_sel;
static __weak GCDualSenseAdaptiveTrigger *bowTrigger;   /* main queue: the trigger being built up */
static unsigned bowRamp;                                /* main queue: a newer build-up, or a mode set, stops the older steps */

static float bow_share(int i) { const float x = (float)(i + 1) / BOW_STEPS; return x * x * (3 - 2 * x); }
static void bow_step(GCDualSenseAdaptiveTrigger *r2, float start, float end, float lo, float hi, unsigned ramp, int i) {
    if (ramp != bowRamp || r2 != bowTrigger) return;
    const float f = hb_state(HB_BOW_TRIGGER) > 0 ? bow_share(i) : 1;
    slope_original(r2, slope_sel, start, end, lo * f, hi * f);
    if (f >= 1) { if (i && getenv("TOTK_TRIGGER_LOG")) fprintf(stderr, "[triggers] R2 bowstring at full strength after %d steps (homebrew)\n", i + 1); return; }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)BOW_STEP_MS * NSEC_PER_MSEC), dispatch_get_main_queue(),
                   ^{ bow_step(r2, start, end, lo, hi, ramp, i + 1); });
}
static void slope_hook(GCDualSenseAdaptiveTrigger *self, SEL cmd, float start, float end, float lo, float hi) {
    (void)cmd;
    const unsigned ramp = ++bowRamp;
    if (hb_state(HB_BOW_TRIGGER) <= 0) { bowTrigger = nil; slope_original(self, slope_sel, start, end, lo, hi); return; }
    bowTrigger = self;
    if (getenv("TOTK_TRIGGER_LOG")) fprintf(stderr, "[triggers] R2 bowstring builds up over %.2f s (homebrew)\n", BOW_STEPS * BOW_STEP_MS / 1000.0);
    if ([NSThread isMainThread]) bow_step(self, start, end, lo, hi, ramp, 0);
    else dispatch_async(dispatch_get_main_queue(), ^{ bow_step(self, start, end, lo, hi, ramp, 0); });
}
static void off_hook(GCDualSenseAdaptiveTrigger *self, SEL cmd) {
    static int seen;
    if (!seen++ && getenv("TOTK_TRIGGER_LOG")) fprintf(stderr, "[triggers] homebrew sees the triggers' mode calls (setModeOff)\n");
    if (self == bowTrigger) { ++bowRamp; bowTrigger = nil; }
    off_original(self, cmd);
}

/* At the library's start, before upstream attaches a DualSense; until the switches are read (hb_state -1) the calls
   pass as they are. */
static int bow_swizzled;
void hb_triggers_swizzle(void) {
    Class c = NSClassFromString(@"GCDualSenseAdaptiveTrigger");
    slope_sel = @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:);
    Method slope = c ? class_getInstanceMethod(c, slope_sel) : NULL, off = c ? class_getInstanceMethod(c, @selector(setModeOff)) : NULL;
    if (!slope || !off) return;
    slope_original = (slope_imp)method_setImplementation(slope, (IMP)slope_hook);
    off_original = (off_imp)method_setImplementation(off, (IMP)off_hook);
    bow_swizzled = 1;
}
void hb_triggers_install(void) {
    if (hb_env_off(HB_BOW_TRIGGER)) { fprintf(stderr, "[homebrew] bow trigger: off (TOTK_BOW_TRIGGER=0)\n"); return; }
    if (!bow_swizzled) { hb_unavailable(HB_BOW_TRIGGER, "this macOS has no DualSense slope feedback"); return; }
    hb_installed(HB_BOW_TRIGGER);
    fprintf(stderr, "[homebrew] bow trigger: the DualSense's R2 bowstring builds up as Link draws (GameController's slope feedback, swizzled)\n");
}
