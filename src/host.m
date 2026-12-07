/* The host side: the free camera's key 0, touchpad click and analog triggers; the player's layouts (controls.txt,
   keyboard.txt) read with upstream's rules; PlayStation prompts as the icon mod draws them (a hook on upstream's
   runtime_prompt_draw); the DualSense bowstring built up (Apple's slope-feedback call swizzled). */
#import <AppKit/AppKit.h>
#import <GameController/GameController.h>
#import <objc/runtime.h>
#include "hb.h"
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

/* ---- the layouts as upstream reads them (controller_map_parse: any bad line, the default layout), again on a change ---- */
static const char *const PHYS[22] = {"south", "east", "west", "north", "l3", "r3", "l1", "r1", "l2", "r2", "menu", "view", "left", "up",
                                     "right", "down", "touchpad", "mouse_left", "mouse_right", "mouse_middle", "mouse4", "mouse5"};
static const char *const SWITCH[16] = {"a", "b", "x", "y", "lstick", "rstick", "l", "r", "zl", "zr", "plus", "minus", "left", "up", "right", "down"};
static pthread_mutex_t layout_lock = PTHREAD_MUTEX_INITIALIZER;
typedef struct { long long size, sec, nsec, ino; } Stamp;   /* a file's state: re-read when it changes */
static uint16_t pad[22]; static int key0_bound; static Stamp seen[2] = {{-2, 0, 0, 0}, {-2, 0, 0, 0}};
static int is(const char *s, const char *e, const char *w) { return s && (size_t)(e - s) == strlen(w) && !strncasecmp(s, w, (size_t)(e - s)); }
static int name_of(const char *const *names, int n, const char *s, const char *e) { for (int i = 0; i < n; i++) if (is(s, e, names[i])) return i; return -1; }
static const char *word(const char *p, const char *stop, const char **end) {   /* the next word in [p, stop), or NULL */
    while (p < stop && (*p == ' ' || *p == '\t')) p++;
    for (*end = p; *end < stop && **end != ' ' && **end != '\t'; ++*end) {}
    return p < stop ? p : NULL;
}
static void pad_default(uint16_t m[22]) { for (int i = 0; i < 22; i++) m[i] = i < 16 ? (uint16_t)(1u << i) : 0; m[0] = 2; m[1] = 1; m[2] = 8; m[3] = 4; }
static int parse_pad(const char *p, uint16_t m[22]) {   /* 1 and the layout, or 0 (a bad line) */
    for (; p && *p; p = strchr(p, '\n') ? strchr(p, '\n') + 1 : NULL) {
        const char *stop = strchr(p, '\n') ? strchr(p, '\n') : p + strlen(p), *hash = memchr(p, '#', (size_t)(stop - p)), *eq, *ke, *ve = NULL, *me = NULL, *fe = NULL, *x;
        if (hash) stop = hash;
        while (p < stop && strchr(" \t\r", *p)) p++;
        while (stop > p && strchr(" \t\r", stop[-1])) stop--;
        if (p == stop) continue;
        if (!(eq = memchr(p, '=', (size_t)(stop - p)))) return 0;
        for (ke = eq; ke > p && (ke[-1] == ' ' || ke[-1] == '\t'); ke--) {}
        const char *value = word(eq + 1, stop, &ve), *mode = value ? word(ve, stop, &me) : NULL, *fire = mode ? word(me, stop, &fe) : NULL;
        const int physical = name_of(PHYS, 22, p, ke), none = is(value, ve, "none"), target = !value ? -1 : none ? 16 : name_of(SWITCH, 16, value, ve);
        const int aim = is(mode, me, "aim"), hold = is(mode, me, "hold");
        if (physical < 0 || target < 0 || (mode && !aim && !hold && !is(mode, me, "tap") && !is(mode, me, "toggle")) || (none && mode && !hold)) return 0;
        if (aim && (!fire || name_of(PHYS, 22, fire, fe) < 0 || name_of(PHYS, 22, fire, fe) == physical)) return 0;
        if (word(aim ? fe : mode ? me : ve, stop, &x)) return 0;   /* too many words */
        m[physical] = target == 16 ? 0 : (uint16_t)(1u << target);
    }
    return 1;
}
static char *read_text(const char *path) {   /* the whole file (up to 16 KB, as upstream), or NULL */
    FILE *f = fopen(path, "rb"); char *t = f ? calloc(1, 16384) : NULL; size_t n = t ? fread(t, 1, 16383, f) : 0;
    if (f && !feof(f)) { free(t); t = NULL; }
    if (f) fclose(f);
    return t && n < 16384 ? t : NULL;
}
static void layout_refresh_locked(void) {
    const char *c = getenv("TOTK_CONTROLS"); char path[2][1100] = {"", ""}, *s; struct stat st; Stamp now[2];
    if (c && *c) { snprintf(path[0], 1100, "%s", c); snprintf(path[1], 1100, "%s", c); if ((s = strrchr(path[1], '/'))) strcpy(s + 1, "keyboard.txt"); }
    for (int i = 0; i < 2; i++)
        now[i] = !*path[i] || stat(path[i], &st) ? (Stamp){-1, 0, 0, 0} : (Stamp){st.st_size, st.st_mtimespec.tv_sec, st.st_mtimespec.tv_nsec, (long long)st.st_ino};
    if (!memcmp(now, seen, sizeof now)) return;
    memcpy(seen, now, sizeof now);
    char *t = read_text(path[0]); uint16_t m[22];
    pad_default(pad); pad_default(m);
    if (t && parse_pad(t, m)) memcpy(pad, m, sizeof m);
    free(t); key0_bound = 0;   /* key 0 (no default binding) is bound when a keyboard.txt line lists it */
    if ((t = read_text(path[1])))
        for (const char *p = t, *e, *w, *stop, *eq; p && *p; p = strchr(p, '\n') ? strchr(p, '\n') + 1 : NULL) {
            stop = strchr(p, '\n') ? strchr(p, '\n') : p + strlen(p);
            if (memchr(p, '#', (size_t)(stop - p))) stop = memchr(p, '#', (size_t)(stop - p));
            if ((eq = memchr(p, '=', (size_t)(stop - p)))) for (w = word(eq + 1, stop, &e); w; w = word(e, stop, &e)) key0_bound |= e - w == 1 && *w == '0';
        }
    free(t);
}
static int glyph_default(unsigned cp) {   /* a PlayStation glyph names the same pad buttons as with the default layout */
    static const uint16_t single[16] = {0xe040, 0xe041, 0xe042, 0xe043, 0xe056, 0xe057, 0xe044, 0xe045, 0xe046, 0xe047, 0xe04b, 0xe04c,
                                        0xe062, 0xe060, 0xe063, 0xe061};   /* by Switch button */
    int b[4] = {-1, -1, -1, -1}, same = 1; uint16_t def[22]; pad_default(def);
    for (int i = 0; i < 16; i++) if (single[i] == cp) b[0] = i;
    if (cp == 0xe049) { b[0] = 13; b[1] = 12; b[2] = 15; b[3] = 14; }   /* the d-pad cross, its pairs */
    if (cp == 0xe064 || cp == 0xe065) { b[0] = cp == 0xe064 ? 13 : 12; b[1] = cp == 0xe064 ? 15 : 14; }
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    for (int i = 0; i < 4 && b[i] >= 0; i++) {   /* the first pad button driving it, as upstream's prompt_action_input */
        int mine = -1, theirs = -1;
        for (int j = 16; j >= 0; j--) { if (pad[j] & (1u << b[i])) mine = j; if (def[j] & (1u << b[i])) theirs = j; }
        same &= mine == theirs;
    }
    pthread_mutex_unlock(&layout_lock);
    return same;
}
static int layout_bound(int touchpad) { pthread_mutex_lock(&layout_lock); layout_refresh_locked(); const int r = touchpad ? pad[16] != 0 : key0_bound; pthread_mutex_unlock(&layout_lock); return r; }

/* ---- the free camera's key 0 and touchpad click (only while they drive nothing else, the touchpad not the settings
   button, and the game has the input); its analog triggers. Main thread. ---- */
void hb_host_start(void) {
    const char *ignore = getenv("TOTK_IGNORE_USER_INPUT");
    if (hb_state(HB_FREECAM) < 0 || (ignore && atoi(ignore))) return;   /* scripted sessions use the command file */
    static int (*game_input)(void), (*settings_button)(void); static BOOL touchWas;
    game_input = hb_upstream("runtime_gamepad_game_input"); settings_button = hb_upstream("runtime_gamepad_settings_button");
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown handler:^NSEvent *(NSEvent *e) {
        if (e.keyCode == 29 && !e.ARepeat && ![NSApp.keyWindow.firstResponder isKindOfClass:NSText.class] && (!game_input || game_input()) && !layout_bound(0))
            hb_freecam_toggle();
        return e;
    }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120 repeats:YES block:^(NSTimer *t) {
        for (GCController *c in GCController.controllers) {
            GCExtendedGamepad *p = c.extendedGamepad; (void)t;
            if (hb_freecam_on() && p) hb_freecam_triggers((__bridge const void *)c, p.leftTrigger.value, p.rightTrigger.value);
            GCControllerButtonInput *touch = [p isKindOfClass:GCDualSenseGamepad.class] ? ((GCDualSenseGamepad *)p).touchpadButton :
                                             [p isKindOfClass:GCDualShockGamepad.class] ? ((GCDualShockGamepad *)p).touchpadButton : nil;
            if (touch.isPressed && !touchWas && (!game_input || game_input()) && !layout_bound(1) && !(settings_button && settings_button() == 16))
                hb_freecam_toggle();
            if (touch) touchWas = touch.isPressed;
        }
    }];
}

/* ---- PlayStation prompts: on a PlayStation pad (the bindings' first field), a glyph naming the default layout's buttons
   keeps the font's own (the icon mod's) glyph -- 0, upstream's "nothing to draw"; the rest goes on to upstream as it came ---- */
typedef int (*draw_fn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static draw_fn draw_original;
static int draw_hook(const void *b, unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    int device = 0; if (b) memcpy(&device, b, sizeof device);
    if (device == 3 /* PROMPT_PLAYSTATION */ && hb_state(HB_PS_PROMPTS) > 0 && glyph_default(cp)) return 0;
    return draw_original(b, cp, px, w, h, stride);
}
static void prompts_install(void) {
    const char *mods = getenv("TOTK_ROMFS_MODS"); char font[4096]; uint8_t *target = hb_upstream("runtime_prompt_draw"); uint32_t head[4];
    mach_vm_address_t tramp = 0, page = (mach_vm_address_t)(uintptr_t)target & ~(mach_vm_address_t)(getpagesize() - 1);
    snprintf(font, sizeof font, "%s/Font/Font.Nin_NX_NVN.bfarc.zs", mods ? mods : "");
    if (!target || access(font, R_OK) || mach_vm_allocate(mach_task_self(), &tramp, 0x4000, VM_FLAGS_ANYWHERE)) return;   /* no icon mod */
    memcpy(head, target, sizeof head);
    for (int i = 0; i < 4; i++)   /* an instruction reading the pc cannot move to the trampoline */
        if ((head[i] & 0x7c000000u) == 0x14000000u || (head[i] & 0x1f000000u) == 0x10000000u || (head[i] & 0x3b000000u) == 0x18000000u ||
            (head[i] & 0x7e000000u) == 0x34000000u || (head[i] & 0x7e000000u) == 0x36000000u || (head[i] & 0xff000010u) == 0x54000000u) return;
    uint32_t t[8] = {head[0], head[1], head[2], head[3], 0x58000050u /* ldr x16, #8 */, 0xd61f0200u /* br x16 */}, j[4] = {0x58000050u, 0xd61f0200u};
    const uint64_t back = (uint64_t)(uintptr_t)(target + 16), to = (uint64_t)(uintptr_t)draw_hook;
    memcpy(&t[6], &back, 8); memcpy(&j[2], &to, 8); memcpy((void *)(uintptr_t)tramp, t, sizeof t);
    mach_vm_protect(mach_task_self(), tramp, 0x4000, FALSE, VM_PROT_READ | VM_PROT_EXECUTE); sys_icache_invalidate((void *)(uintptr_t)tramp, sizeof t);
    draw_original = (draw_fn)(uintptr_t)tramp;
    const mach_vm_size_t size = (mach_vm_size_t)(target + sizeof j - (uint8_t *)(uintptr_t)page);   /* a private copy of the page */
    if (mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY)) return;
    memcpy(target, j, sizeof j);
    mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_EXECUTE); sys_icache_invalidate(target, sizeof j);
    hb_installed(HB_PS_PROMPTS);
}

/* ---- the DualSense bowstring: upstream's slope-feedback call as the draw starts comes in over 0.48 s (12 steps of 40 ms,
   a smoothstep); an off call on that trigger stops the build-up. Swizzled at the start; calls pass until the switches are read ---- */
typedef void (*slope_fn)(id, SEL, float, float, float, float);
static slope_fn slope_original; static void (*off_original)(id, SEL);
static __weak GCDualSenseAdaptiveTrigger *bowTrigger; static unsigned bowRamp;   /* main queue */
static void bow_step(GCDualSenseAdaptiveTrigger *r2, SEL cmd, float s, float e, float lo, float hi, unsigned ramp, int i) {
    if (ramp != bowRamp || r2 != bowTrigger) return;
    const float x = (float)(i + 1) / 12, f = hb_state(HB_BOW_TRIGGER) > 0 ? x * x * (3 - 2 * x) : 1;
    slope_original(r2, cmd, s, e, lo * f, hi * f);
    if (f < 1) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 40 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{ bow_step(r2, cmd, s, e, lo, hi, ramp, i + 1); });
}
static void slope_hook(GCDualSenseAdaptiveTrigger *self, SEL cmd, float s, float e, float lo, float hi) {
    const unsigned ramp = ++bowRamp;
    if (hb_state(HB_BOW_TRIGGER) <= 0) { bowTrigger = nil; slope_original(self, cmd, s, e, lo, hi); return; }
    bowTrigger = self;
    dispatch_block_t go = ^{ bow_step(self, cmd, s, e, lo, hi, ramp, 0); };
    if ([NSThread isMainThread]) go(); else dispatch_async(dispatch_get_main_queue(), go);
}
static void off_hook(GCDualSenseAdaptiveTrigger *self, SEL cmd) { if (self == bowTrigger) { ++bowRamp; bowTrigger = nil; } off_original(self, cmd); }
void hb_host_swizzle(void) {
    Class c = NSClassFromString(@"GCDualSenseAdaptiveTrigger");
    Method slope = class_getInstanceMethod(c, @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:));
    Method off = class_getInstanceMethod(c, @selector(setModeOff));
    if (slope && off) { slope_original = (slope_fn)method_setImplementation(slope, (IMP)slope_hook); off_original = (void *)method_setImplementation(off, (IMP)off_hook); }
}
void hb_host_install(void) { prompts_install(); if (slope_original) hb_installed(HB_BOW_TRIGGER); }
