/* Input: the game thread's pad (ui_pad), the main thread's keys and tick, and the command file's panel commands. */

#include "loader/ui/ui_int.h"

/* ---- input: the game thread's pad (ui_pad), the main thread's keys and tick ---- */
static _Atomic uint64_t pad_buttons;

static _Atomic int32_t pad_lx, pad_ly;

static PadHold panel_hold;

/* the panel takes the controller while it is open (pad_hold: buttons held as it closes stay away from the game) */
void ui_pad(int style, int n, ZNNpad *o) {
    if (n <= 0 || !o || style < 0 || style > 4 || !(o[0].attributes & 1)) {
        return;
    }
    const int open = atomic_load(&panel_open);
    if (open) {
        atomic_store(&pad_buttons, o[0].buttons);
        atomic_store(&pad_lx, o[0].lx);
        atomic_store(&pad_ly, o[0].ly);
    }
    pad_hold(&panel_hold, style, n, o, open);
}

/* An input named in one of the player's layout files: controls.txt (a physical input driving a button) or
   keyboard.txt (a key listed for an action). */
static int bound(const char *file, const char *input) {
    const char *c = zn_env("TOTK_CONTROLS");
    char path[1200];
    if (!c || !*c) {
        return 0;
    }
    snprintf(path, sizeof path, "%s", c);
    char *slash = strrchr(path, '/');
    if (slash) {
        snprintf(slash + 1, sizeof path - (size_t)(slash + 1 - path), "%s", file);
    }
    NSString *t = [NSString stringWithContentsOfFile:zn_string(path) encoding:NSUTF8StringEncoding error:nil];
    NSCharacterSet *space = NSCharacterSet.whitespaceCharacterSet;
    const BOOL pad = strcmp(file, "controls.txt") == 0;
    for (NSString *line in [t componentsSeparatedByString:@"\n"]) {
        NSArray<NSString *> *kv = [[line componentsSeparatedByString:@"#"][0] componentsSeparatedByString:@"="];
        if (kv.count != 2) {
            continue;
        }
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:space];
        NSString *v = [kv[1] stringByTrimmingCharactersInSet:space];
        if (pad) {
            if ([k caseInsensitiveCompare:zn_string(input)] == NSOrderedSame
                && ![[v componentsSeparatedByString:@" "][0] isEqual:@"none"]) {
                return 1;
            }
            continue;
        }
        for (NSString *w in [v componentsSeparatedByCharactersInSet:space]) {
            if ([w caseInsensitiveCompare:zn_string(input)] == NSOrderedSame) {
                return 1;
            }
        }
    }
    return 0;
}

int settings_touchpad(void) {
    static int (*settings_button)(void);
    if (!settings_button) {
        settings_button = dlsym(RTLD_DEFAULT, "runtime_gamepad_settings_button");
    }
    return settings_button && settings_button() == ZN_SETTINGS_TOUCHPAD;
}

/* the touchpad's hold is ours unless it is the settings button or drives a game button */
static int hold_opens(void) {
    return zn_game_input() && !settings_touchpad() && !layout_bound(1);
}

static void panel_key(unsigned short code, BOOL shift) {
    switch (code) {
        case 126:
            [panel move:-1];
            break;
        case 125:
            [panel move:1];
            break;
        case 123:
            [panel change:-1];
            break;
        case 124:
            [panel change:1];
            break;
        case 36: /* Return */
        case 76: /* Enter */
        case 49: /* Space */
            [panel press];
            break;
        case 48:
            [panel turn:shift ? -1 : 1];
            break; /* Tab */
        case 53:   /* Escape */
        case 25:   /* 9 */
            panel_show(0);
            break;
        default:
            break;
    }
}

/* The panel's controller: the game's own state (A 1, B 2, L 1 << 6, R 1 << 7, the d-pad 1 << 12..15, the stick). */

/* B closes, A chooses, L / R turn the pages */
static void pad_buttons_pressed(uint64_t edge) {
    if (edge & 2) {
        panel_show(0);
        return;
    }
    if (edge & 1) {
        [panel press];
    }
    if (edge & (1U << 6)) {
        [panel turn:-1];
    }
    if (edge & (1U << 7)) {
        [panel turn:1];
    }
}

/* Direction d held: 1 at once, then again after 0.4 s every 0.09 s. */
static int direction_due(int d, int held, double now) {
    static double since[4];
    static double last[4];
    if (!held) {
        since[d] = 0;
        return 0;
    }
    if (since[d] == 0) {
        since[d] = last[d] = now;
        return 1;
    }
    if (now - since[d] > 0.4 && now - last[d] > 0.09) {
        last[d] = now;
        return 1;
    }
    return 0;
}

/* up, down: the selection; left, right: its value */
static void panel_direction(int d) {
    if (d < 2) {
        [panel move:d ? 1 : -1];
    } else {
        [panel change:d == 2 ? -1 : 1];
    }
}

/* moving: at once, then repeating */
static void pad_directions(uint64_t b, int32_t lx, int32_t ly, double now) {
    const int dir[4] = {
        (b & (1U << 13)) || ly > 16000,
        (b & (1U << 15)) || ly < -16000,
        (b & (1U << 12)) || lx < -16000,
        (b & (1U << 14)) || lx > 16000,
    };
    for (int d = 0; d < 4 && panel; d++) {
        if (direction_due(d, dir[d], now)) {
            panel_direction(d);
        }
    }
}

static void pad_input(double now) {
    static uint64_t prev;
    const uint64_t b = atomic_load(&pad_buttons);
    /* a button held as it opens is no press */
    if (atomic_exchange(&fresh_open, 0)) {
        prev = b;
        return;
    }
    const uint64_t edge = b & ~prev;
    prev = b;
    pad_buttons_pressed(edge);
    if (panel) {
        pad_directions(b, atomic_load(&pad_lx), atomic_load(&pad_ly), now);
    }
}

/* The touchpad of a controller: a hold of a second opens (or closes) the panel, a shorter press is a tap. */
typedef struct {
    const void *id;
    int down, used;
    double at;
} Touch;

static int touch_tap(Touch *t, const void *id, int raw, double now) {
    /* another controller in this slot: a press already down is no tap */
    if (t->id != id) {
        t->id = id;
        t->down = raw;
        t->used = 1;
    }
    if (raw && !t->down) {
        t->down = 1;
        t->at = now;
        t->used = 0;
    }
    if (raw && !t->used && now - t->at >= 1.0) {
        t->used = 1;
        if (panel || hold_opens()) {
            panel_show(!panel);
        }
    }
    if (raw || !t->down) {
        return 0;
    }
    t->down = 0;
    if (t->used) {
        return 0;
    }
    if (!panel) {
        return 1;
    }
    panel_show(0); /* a tap with the panel open closes it */
    return 0;
}

static GCControllerButtonInput *touchpad_of(GCExtendedGamepad *p) {
    if ([p isKindOfClass:GCDualSenseGamepad.class]) {
        return ((GCDualSenseGamepad *)p).touchpadButton;
    }
    if ([p isKindOfClass:GCDualShockGamepad.class]) {
        return ((GCDualShockGamepad *)p).touchpadButton;
    }
    return nil;
}

/* 120 Hz: the controllers to the mods (their taps), or to the panel */
static void tick(void) {
    static Touch touch[8];
    ZNPad pads[8];
    int n = 0;
    const double now = CFAbsoluteTimeGetCurrent();
    /* upstream's settings panel came up */
    if (panel && !zn_game_input()) {
        panel_show(0);
    }
    for (GCController *c in GCController.controllers) {
        GCExtendedGamepad *p = c.extendedGamepad;
        if (!p || n == 8) {
            continue;
        }
        GCControllerButtonInput *tb = touchpad_of(p);
        const int tap = touch_tap(&touch[n], (__bridge const void *)c, tb ? (int)tb.isPressed : 0, now);
        pads[n] = (ZNPad){(__bridge const void *)c, tb ? tap : -1, p.leftTrigger.value, p.rightTrigger.value};
        n++;
    }
    if (panel) {
        pad_input(now);
    } else {
        zn_tick(pads, n);
    }
}

/* the panel's keys while it is open; key 9 opens it; the mods' keys */
static NSEvent *key_down(NSEvent *ev) {
    if ([NSApp.keyWindow.firstResponder isKindOfClass:NSText.class]
        || (ev.modifierFlags & NSEventModifierFlagCommand)) {
        return ev;
    }
    if (panel) {
        panel_key(ev.keyCode, (ev.modifierFlags & NSEventModifierFlagShift) != 0);
        return nil;
    }
    if (ev.keyCode == 25 && !ev.ARepeat && zn_game_input() && !bound("keyboard.txt", "9")) {
        panel_show(1);
        return nil;
    }
    if (!ev.ARepeat) {
        zn_key(ev.keyCode);
    }
    return ev;
}

void ui_start(void) {
    menu_build();
    const char *ignore = zn_env("TOTK_IGNORE_USER_INPUT");
    /* scripted sessions: the command file ("panel ...") */
    if (ignore && strtol(ignore, NULL, 10) != 0) {
        return;
    }
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown
                                          handler:^NSEvent *(NSEvent *ev) {
                                              return key_down(ev);
                                          }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120
                                    repeats:YES
                                      block:^(NSTimer *t) {
                                          (void)t;
                                          tick();
                                      }];
}

/* ---- the command file's panel commands (tests) ---- */

/* panel open | close | up | down | left | right | press | page <n> */
static void panel_command(NSArray<NSString *> *w) {
    NSString *verb = w.count > 1 ? w[1] : @"";
    if ([verb isEqual:@"open"] || [verb isEqual:@"close"]) {
        panel_show((int)[verb isEqual:@"open"]);
        return;
    }
    if (!panel) {
        zn_say("panel: closed");
        return;
    }
    if ([verb isEqual:@"up"] || [verb isEqual:@"down"]) {
        [panel move:[verb isEqual:@"up"] ? -1 : 1];
    }
    if ([verb isEqual:@"left"] || [verb isEqual:@"right"]) {
        [panel change:[verb isEqual:@"left"] ? -1 : 1];
    }
    if ([verb isEqual:@"press"]) {
        [panel press];
    }
    if ([verb isEqual:@"page"] && w.count > 2) {
        panel.page = [w[2] intValue] % 3;
        panel.sel = 0;
        panel.top = 0;
        [panel refresh];
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 200 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
        panel_log();
    });
}

void ui_command(const char *line) {
    NSString *l = @(line);
    dispatch_async(dispatch_get_main_queue(), ^{
        panel_command([l componentsSeparatedByString:@" "]);
    });
}
