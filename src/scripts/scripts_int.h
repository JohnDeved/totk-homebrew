/* The scripts' library, shared between its files (README.md: which does what). */

#pragma once

#include <zonai/sdk.h>

#import <Foundation/Foundation.h>

#import <JavaScriptCore/JavaScriptCore.h>
#include <stdatomic.h>
#include <sys/stat.h>

enum {
    PATCHES = 32,
    RATE = 2000,       /* a patch's calls a second, at most */
    WATCH_FRAMES = 60, /* the scripts' folder looked at this often */
    ARGS = 6,          /* a native's integer arguments, at most */
    FARGS = 4,         /* its float ones */
    OUTS = 4,          /* its outs */
    SIGNATURE = 8192,  /* the scripts' names and times */
};

typedef struct {
    const char *area, *name, *params, *sig, *doc;
} Native;

/* ---- shared state (defined in the file named) ---- */

/* context.m */
extern const ZNHost *host;
extern const SDK *sdk;
extern JSVirtualMachine *vm;
extern NSMutableArray<JSContext *> *contexts;
extern NSMutableDictionary<NSString *, NSMutableArray<JSValue *> *> *handlers;
extern NSMutableArray<JSValue *> *patch_fns;
extern _Atomic unsigned patch_calls[PATCHES];
extern _Atomic uint64_t patch_second[PATCHES];
extern _Atomic int patch_off[PATCHES];
extern int installing_scripts;
extern __thread int on_game;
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
