/* The free camera's own inputs, read where upstream does not need them: its key (0, or freecam-key.txt next to
   controls.txt naming one of keyboard.txt's keys or mouse buttons), the touchpad click of a DualSense / DualShock 4, and
   how far the analog triggers are pressed (the fine speed). The key toggles it only while the player's keyboard layout
   gives it no game action; the touchpad only while it drives no Switch button and is not the settings panel's button
   (upstream's bindings: runtime_prompt_snapshot, runtime_gamepad_settings_button). Nothing toggles it while upstream's
   settings panel or on-screen keyboard has the input (runtime_gamepad_game_input), or with TOTK_IGNORE_USER_INPUT=1
   (scripted sessions: the command file's "freecam" instead). Main thread. */
#import <AppKit/AppKit.h>
#import <GameController/GameController.h>
#include "hb.h"
#include "prompt_bindings.h"

enum { FC_KEY_DEFAULT = 29, FC_TOUCHPAD = 16 };
static int fcKey = FC_KEY_DEFAULT;
static int (*upstream_game_input)(void);
static uint64_t (*upstream_snapshot)(PromptBindings *);
static int (*upstream_settings_button)(void);

static int fc_game_has_input(void) { return !upstream_game_input || upstream_game_input(); }
static int fc_bindings(PromptBindings *b) { if (!upstream_snapshot) return 0; memset(b, 0, sizeof *b); upstream_snapshot(b); return 1; }
static void fc_key_load(void) {
    int (*word_of)(const char *, char *, size_t) = hb_upstream("runtime_setting_word");
    char word[64];
    if (!word_of || !word_of("freecam-key.txt", word, sizeof word)) return;
    const int input = keymap_input_parse(word, strlen(word));
    if (input < 0 || !keymap_bindable(input)) { fprintf(stderr, "[freecam] freecam-key.txt: \"%s\" is no key name of keyboard.txt; key 0\n", word); return; }
    fcKey = input; fprintf(stderr, "[freecam] free camera key: %s (freecam-key.txt)\n", word);
}
static void fc_key_pressed(int input) {
    if (input != fcKey || !fc_game_has_input()) return;
    PromptBindings b; int slot;
    if (fc_bindings(&b) && keymap_action_of(&b.keyboard, input, &slot) >= 0) {
        static int told;
        if (!told++) fprintf(stderr, "[freecam] its key drives %s in the keyboard layout; it does not toggle the free camera\n", keymap_action_name(keymap_action_of(&b.keyboard, input, &slot)));
        return;
    }
    hb_freecam_toggle();
}
static int fc_text_editing(void) {   /* a text field has the keys (the settings panel's, a save name) */
    NSResponder *r = NSApp.keyWindow.firstResponder;
    return [r isKindOfClass:NSText.class] || [r isKindOfClass:NSTextView.class];
}

static BOOL fcTouchpadWas;
static void fc_poll(void) {
    for (GCController *c in GCController.controllers) {
        GCExtendedGamepad *pad = c.extendedGamepad;
        if (!pad) continue;
        if (hb_freecam_on()) hb_freecam_triggers((__bridge const void *)c, pad.leftTrigger.value, pad.rightTrigger.value);
        GCControllerButtonInput *touch = [pad isKindOfClass:GCDualSenseGamepad.class] ? ((GCDualSenseGamepad *)pad).touchpadButton :
                                         [pad isKindOfClass:GCDualShockGamepad.class] ? ((GCDualShockGamepad *)pad).touchpadButton : nil;
        if (!touch) continue;
        const BOOL down = touch.isPressed;
        if (down && !fcTouchpadWas && fc_game_has_input()) {
            PromptBindings b;
            const int bound = fc_bindings(&b) && b.controller[FC_TOUCHPAD];
            const int settings = upstream_settings_button && upstream_settings_button() == FC_TOUCHPAD;
            if (!bound && !settings) hb_freecam_toggle();
        }
        fcTouchpadWas = down;
    }
}

void hb_freecam_input_start(void) {
    if (hb_state(HB_FREECAM) < 0) return;
    const char *ignore = getenv("TOTK_IGNORE_USER_INPUT");
    if (ignore && atoi(ignore)) { fprintf(stderr, "[freecam] TOTK_IGNORE_USER_INPUT: the key and controllers do not toggle it\n"); return; }
    upstream_game_input = hb_upstream("runtime_gamepad_game_input");
    upstream_snapshot = hb_upstream("runtime_prompt_snapshot");
    upstream_settings_button = hb_upstream("runtime_gamepad_settings_button");
    fc_key_load();
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown | NSEventMaskOtherMouseDown handler:^NSEvent *(NSEvent *e) {
        if (e.type == NSEventTypeKeyDown) { if (!e.ARepeat && e.keyCode < 128 && !fc_text_editing()) fc_key_pressed(e.keyCode); }
        else if (e.buttonNumber >= 2 && e.buttonNumber < 2 + KEYMAP_MOUSE_BUTTONS) fc_key_pressed(KEYMAP_MOUSE_FIRST + (int)e.buttonNumber);
        return e;
    }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120 repeats:YES block:^(NSTimer *t) { (void)t; fc_poll(); }];
}
