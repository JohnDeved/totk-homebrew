/* The scripts' input and what they keep: game.pad (the controller taken, read with its analog triggers, buttons held
   back), game.input.free, game.buttons and game.keys (zonai.h's, made into zonai_inputs.inc), game.keep (an object
   kept across the scripts' installs, as JSON in the loader's kept memory, written at ZN_STOP), and the key, tick and
   command events (handed to the game's main thread as the SDK's are). */
#include "scripts/scripts_int.h"

enum {
    KEEP_TEXT = 64 * 1024, /* game.keep's JSON, all scripts */
};

static const struct {
    const char *name;
    uint64_t value;
} BUTTONS[] = {

#define BUTTON(n) {#n, ZN_BUTTON_##n},
#define KEY(n)
#include "zonai_inputs.inc"
#undef BUTTON
#undef KEY
};

static const struct {
    const char *name;
    int value;
} KEYS[] = {

#define BUTTON(n)
#define KEY(n) {#n, ZN_KEY_##n},
#include "zonai_inputs.inc"
#undef BUTTON
#undef KEY
};

_Atomic int wants_tick;           /* a script takes "tick" (120 a second: only then handed on) */
static char *keep_text;           /* the loader's kept memory: {"<script>.<key>": value, ...} */
static NSDictionary *kept_before; /* what the last install kept (the scripts' thread's, as the rest) */
static NSMutableDictionary<NSString *, JSValue *> *kept_now; /* game.keep's objects this install */

/* ---- the events ---- */
static void key_in(int code) {
    event_in("key", &code, sizeof code);
}

static void command_in(const char *line) {
    event_in("command", line, strlen(line) + 1);
}

/* the tick's controllers as JSON: [{touchpad, lt, rt}, ...] (touchpad: 1 on a tap's tick, -1 for none) */
static void tick_in(const ZNPad *pads, int n) {
    char json[512] = "[";
    if (!atomic_load(&wants_tick)) {
        return;
    }
    for (int i = 0; i < n && i < 8; i++) {
        const size_t at = strlen(json);
        snprintf(
            json + at,
            sizeof json - at,
            "%s{\"touchpad\": %d, \"lt\": %.3f, \"rt\": %.3f}",
            i ? ", " : "",
            pads[i].touchpad,
            (double)pads[i].left,
            (double)pads[i].right
        );
    }
    strlcat(json, "]", sizeof json);
    event_in("tick", json, strlen(json) + 1);
}

void input_install(const ZNHost *h) {
    atomic_store(&wants_tick, 0);
    h->on_key(key_in);
    h->on_command(command_in);
    h->on_tick(tick_in);
    keep_text = h->keep("scripts.keep", KEEP_TEXT);
    NSData *json = keep_text && keep_text[0] ? [NSData dataWithBytes:keep_text length:strlen(keep_text)] : nil;
    NSObject *before = json ? [NSJSONSerialization JSONObjectWithData:json options:0 error:nil] : nil;
    kept_before = [before isKindOfClass:NSDictionary.class] ? (NSDictionary *)before : @{};
    kept_now = [NSMutableDictionary dictionary];
}

/* game.keep's objects into the loader's kept memory (the scripts' thread; at ZN_STOP) */
void keep_save(void) {
    NSMutableDictionary *out = [NSMutableDictionary dictionary];
    for (NSString *key in kept_now) {
        id value = [kept_now[key] toObject];
        if (value && [NSJSONSerialization isValidJSONObject:@[ value ]]) {
            out[key] = value;
        }
    }
    NSData *json = [NSJSONSerialization dataWithJSONObject:out options:0 error:nil];
    if (!keep_text || !json || json.length >= KEEP_TEXT) {
        ZN_LOG("game.keep: %lu bytes, more than the %d kept", (unsigned long)json.length, KEEP_TEXT - 1);
        return;
    }
    memcpy(keep_text, json.bytes, json.length);
    keep_text[json.length] = 0;
}

/* ---- the game object's parts ---- */
static JSValue *pad_read(JSContext *cx) {
    ZNPadNow now;
    const int taken = zn_host->pad_now("scripts", &now, sizeof now);
    return [JSValue valueWithObject:@{
        @"taken" : taken ? @YES : @NO,
        @"held" : @((double)now.held),
        @"pressed" : @((double)now.pressed),
        @"lx" : @(now.lx / 32767.0),
        @"ly" : @(now.ly / 32767.0),
        @"rx" : @(now.rx / 32767.0),
        @"ry" : @(now.ry / 32767.0),
        @"lt" : @(now.lt),
        @"rt" : @(now.rt),
        @"at" : @((double)now.at / 1e6),
    }
                          inContext:cx];
}

static void add_pad(JSValue *game) {
    JSValue *pad = [JSValue valueWithNewObjectInContext:game.context];
    pad[@"take"] = ^(BOOL take) {
        (void)zn_host->take_pad("scripts", take);
    };
    pad[@"read"] = ^JSValue * {
        return pad_read([JSContext currentContext]);
    };
    pad[@"holdBack"] = ^(double buttons) {
        zn_host->hold_back((uint64_t)buttons);
    };
    game[@"pad"] = pad;
    game[@"input"] = @{};
    game[@"input"][@"free"] = ^BOOL(NSString *input) {
        if ([input isEqualToString:@"key0"]) {
            return zn_host->input_free(ZN_INPUT_KEY0) != 0;
        }
        return [input isEqualToString:@"touchpad"] && zn_host->input_free(ZN_INPUT_TOUCHPAD);
    };
    JSValue *buttons = [JSValue valueWithNewObjectInContext:game.context];
    for (size_t i = 0; i < sizeof BUTTONS / sizeof BUTTONS[0]; i++) {
        buttons[@(BUTTONS[i].name)] = @((double)BUTTONS[i].value);
    }
    JSValue *keys = [JSValue valueWithNewObjectInContext:game.context];
    for (size_t i = 0; i < sizeof KEYS / sizeof KEYS[0]; i++) {
        keys[@(KEYS[i].name)] = @(KEYS[i].value);
    }
    game[@"buttons"] = buttons;
    game[@"keys"] = keys;
}

void add_input(JSValue *game, NSString *stem) {
    add_pad(game);
    game[@"keep"] = ^JSValue *(NSString *key, JSValue *init) {
        JSContext *cx = [JSContext currentContext];
        NSString *full = [NSString stringWithFormat:@"%@.%@", stem, key];
        if (!kept_now[full]) {
            id before = kept_before[full];
            kept_now[full] = before ? [JSValue valueWithObject:before inContext:cx] : init;
        }
        return kept_now[full];
    };
}
