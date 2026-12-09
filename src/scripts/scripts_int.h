/* The scripts' library, shared between its files (README.md: which does what). */

#pragma once

#include <zonai/sdk.h>

#import <Foundation/Foundation.h>

#import <JavaScriptCore/JavaScriptCore.h>
#include <stdatomic.h>
#include <sys/stat.h>

enum {
    PATCHES = 32,
    RATE = 2000,           /* a patch's calls a second, at most */
    WATCH_FRAMES = 60,     /* the scripts' folder looked at this often */
    OUTS = 4,              /* its outs */
    SIGNATURE = 8192,      /* the scripts' names and times */
    JS_STACK = 256 * 1024, /* the stack JavaScriptCore is given room for, at least */
    SWITCHES = 8,          /* game.switch: the loader's add_switch takes 8 a library */
};

typedef struct {
    const char *area, *name, *params, *sig, *doc;
} Native;

/* ---- shared state (defined in the file named) ---- */

/* context.m */
extern const uint32_t *scripts_on; /* the Scripts switch */
extern const uint32_t *sdk_on;     /* the SDK's: the scripts are its users */

/* the scripts run (handlers, patches, timers, the DualSense's) while Scripts and the SDK are both on */
static inline int scripts_live(void) {
    return *scripts_on && *sdk_on;
}

extern const SDK *sdk;
extern JSVirtualMachine *vm;
extern NSMutableArray<JSContext *> *contexts;
extern NSMutableDictionary<NSString *, NSMutableArray<JSValue *> *> *handlers;
extern NSMutableArray<JSValue *> *patch_fns;
extern _Atomic unsigned patch_calls[PATCHES];
extern _Atomic uint64_t patch_second[PATCHES];
extern _Atomic int patch_off[PATCHES];
extern int installing_scripts;
extern char signature[SIGNATURE];
extern int frame_count, asked_again;

/* ---- shared functions ---- */

/* context.m */
JSValue *fail(JSContext *cx, NSString *why);

/* bridge.m */
void add_natives(JSValue *game);
JSValue *run_node(NSString *name, JSValue *params, JSValue *owner, JSContext *cx);

/* context.m */
void call_handlers(NSString *event, NSArray *args);
void event_in(const char *name, const void *data, size_t n);

/* bridge.m */
JSValue *add_patch(int kind, NSString *name, JSValue *fn, JSContext *cx);

/* context.m */
JSContext *new_context(NSString *file);

/* typescript.m: code as JavaScript to run (TypeScript and modules compiled; plain JavaScript as it is), or nil and why
   ("file:line: message") */
NSString *scripts_compile(NSString *code, NSString *file, NSString **why);

/* files.m: a file's path (or file:// URL) inside the scripts' folder, from there; nil outside it */
NSString *scripts_relative(NSString *url);

/* context.m: the DualSense handlers (h->on_slope, h->on_trigger_off): the scripts' game.dualsense */
int scripts_slope(void *t, float s, float e, float lo, float hi, ZNSlope original);
void scripts_off(void *t);

/* thread.m: every line of JavaScript on the scripts' own thread. scripts_run: run there, this thread waiting (the
   game's main thread making its game calls meanwhile, if calls); scripts_game_call: on that thread, a game call
   (natives, nodes) made on the game's main thread; game_calls: the JavaScript running may make them (a handler);
   scripts_game_thread: the game's main thread is this one (frame) */
void scripts_run(void (^run)(void), int calls);
void scripts_game_call(void (^call)(void));
void scripts_game_thread(void);
extern int game_calls;

/* input.m: game.pad, game.input, game.buttons, game.keys, game.keep; the key, tick and command events */
void input_install(const ZNHost *h); /* the events' handlers, game.keep's last objects */
void add_input(JSValue *game, NSString *stem);
void keep_save(void);          /* game.keep's objects into the loader's kept memory (the scripts' thread) */
extern _Atomic int wants_tick; /* a script takes "tick" */

/* context.m: an error (a log line and a red note; one made while the scripts install is noted again once they are in:
   scripts_errors_again, each frame) */
void scripts_error(const char *text);
void scripts_errors_again(void);
