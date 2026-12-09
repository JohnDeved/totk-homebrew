/* The scripts' patches: game.patch.hook / prefix / postfix / after (a trampoline each, 32 for all scripts, handing the
   call to the scripts' thread), word and nop (a word of main's code). Each patch has one ctx object, made with it,
   whose functions read the registers of the call running now (patch_c: the scripts' thread's), and a handle:
   enabled (off: the trampoline returns before any JavaScript), calls (the JavaScript calls made), left (left out for
   being called more than its rate a second: 2000, or {rate} up to 20000). */
#include "scripts/scripts_int.h"

enum {
    RATE_MOST = 20000,
    NOP = 0xd503201f,
};

NSMutableArray<JSValue *> *patch_fns;
static NSMutableArray<JSValue *> *patch_ctx;
static ZNContext *patch_c[PATCHES]; /* each patch's call running now (the scripts' thread's) */
static _Atomic unsigned patch_count[PATCHES], patch_rate[PATCHES];
static _Atomic uint64_t patch_second[PATCHES], patch_total[PATCHES];
static _Atomic int patch_off[PATCHES], patch_enabled[PATCHES];

void patches_install(void) {
    patch_fns = [NSMutableArray array];
    patch_ctx = [NSMutableArray array];
}

/* ---- the context: one object a patch, reading the call running now ---- */
/* a register's number in 0..n-1, else -1 */
static int reg(int i, int n) {
    return i >= 0 && i < n ? i : -1;
}

static void add_registers(JSValue *ctx, int p) {
    ctx[@"x"] = ^double(int i) {
        return reg(i, 31) < 0 ? 0 : (double)(int64_t)patch_c[p]->x[i];
    };
    ctx[@"w"] = ^double(int i) {
        return reg(i, 31) < 0 ? 0 : (double)(uint32_t)patch_c[p]->x[i];
    };
    ctx[@"setX"] = ^(int i, double v) {
        if (reg(i, 31) >= 0) {
            patch_c[p]->x[i] = (uint64_t)(int64_t)v;
        }
    };
    ctx[@"s"] = ^double(int i) {
        return reg(i, 32) < 0 ? 0 : (double)zn_q_f(patch_c[p], i);
    };
    ctx[@"setS"] = ^(int i, double v) {
        if (reg(i, 32) >= 0) {
            zn_set_q_f(patch_c[p], i, (float)v);
        }
    };
    ctx[@"d"] = ^double(int i) {
        return reg(i, 32) < 0 ? 0 : zn_q_d(patch_c[p], i);
    };
    ctx[@"setD"] = ^(int i, double v) {
        if (reg(i, 32) >= 0) {
            zn_set_q_d(patch_c[p], i, v);
        }
    };
}

static JSValue *new_ctx(int p, JSContext *cx) {
    JSValue *ctx = [JSValue valueWithNewObjectInContext:cx];
    add_registers(ctx, p);
    ctx[@"ret"] = ^(double v) {
        patch_c[p]->x[0] = (uint64_t)(int64_t)v;
        patch_c[p]->skip = ZN_RETURN;
    };
    ctx[@"skip"] = ^{
        patch_c[p]->skip = ZN_SKIP;
    };
    ctx[@"arg"] = ^double(int i) {
        const ZNArgs *a = (const ZNArgs *)(uintptr_t)patch_c[p]->args;
        return a && reg(i, 8) >= 0 ? (double)(int64_t)a->x[i] : 0;
    };
    ctx[@"sp"] = ^double {
        return (double)patch_c[p]->sp;
    };
    ctx[@"flags"] = ^double {
        return (double)(patch_c[p]->nzcv >> 28 & 0xf);
    };
    ctx[@"setFlags"] = ^(double v) {
        const uint64_t nzcv = (uint64_t)v & 0xf;
        patch_c[p]->nzcv = (patch_c[p]->nzcv & ~(0xfULL << 28)) | nzcv << 28;
    };
    return ctx;
}

/* ---- the trampolines ---- */
static void run_patch(int i, ZNContext *c) {
    const uint64_t second = (uint64_t)time(NULL);
    if (!atomic_load(&patch_enabled[i]) || atomic_load(&patch_off[i]) || !scripts_live()) {
        return; /* no JavaScript at all */
    }
    if (atomic_exchange(&patch_second[i], second) != second) {
        atomic_store(&patch_count[i], 0);
    }
    if (atomic_fetch_add(&patch_count[i], 1) > atomic_load(&patch_rate[i])) {
        atomic_store(&patch_off[i], 1);
        ZN_LOG("patch %d called over %u times a second: left out", i, atomic_load(&patch_rate[i]));
        zn_host->note("A script's patch is called too often: left out", 1);
        return;
    }
    atomic_fetch_add(&patch_total[i], 1);
    scripts_run( /* the function taken there: its JSValue only ever touched on the scripts' thread */
        ^{
            @autoreleasepool {
                ZNContext *was = patch_c[i]; /* the same patch hit again inside its own game call */
                patch_c[i] = c;
                [patch_fns[(NSUInteger)i] callWithArguments:@[ patch_ctx[(NSUInteger)i] ]];
                patch_c[i] = was;
            }
        },
        GAME_CALLS_GAME
    );
}

#define TRAMP(i)                          \
    static void tramp_##i(ZNContext *c) { \
        run_patch(i, c);                  \
    }

TRAMP(0) TRAMP(1) TRAMP(2) TRAMP(3) TRAMP(4) TRAMP(5) TRAMP(6) TRAMP(7) TRAMP(8) TRAMP(9) TRAMP(10) TRAMP(11) TRAMP(12)
TRAMP(13) TRAMP(14) TRAMP(15) TRAMP(16) TRAMP(17) TRAMP(18) TRAMP(19) TRAMP(20) TRAMP(21) TRAMP(22) TRAMP(23) TRAMP(24)
TRAMP(25) TRAMP(26) TRAMP(27) TRAMP(28) TRAMP(29) TRAMP(30) TRAMP(31)
#undef TRAMP

static void (*const TRAMPS[PATCHES])(ZNContext *) = {
    tramp_0,  tramp_1,  tramp_2,  tramp_3,  tramp_4,  tramp_5,  tramp_6,  tramp_7,  tramp_8,  tramp_9,  tramp_10,
    tramp_11, tramp_12, tramp_13, tramp_14, tramp_15, tramp_16, tramp_17, tramp_18, tramp_19, tramp_20, tramp_21,
    tramp_22, tramp_23, tramp_24, tramp_25, tramp_26, tramp_27, tramp_28, tramp_29, tramp_30, tramp_31,
};

/* ---- the handle ---- */
static NSString *const HANDLE =
    @"(function (i, get, set) {\n"
     "  return Object.defineProperties({}, {\n"
     "    enabled: { get: () => get(i, 0) === 1, set: (v) => set(i, v), enumerable: true },\n"
     "    calls: { get: () => get(i, 1), enumerable: true },\n"
     "    left: { get: () => get(i, 2) === 1, enumerable: true },\n"
     "  });\n"
     "})";

/* a handle's read: 0 enabled, 1 calls, 2 left out */
static double handle_get(int p, int what) {
    if (p < 0 || p >= PATCHES) {
        return 0;
    }
    if (what == 1) {
        return (double)atomic_load(&patch_total[p]);
    }
    return atomic_load(what ? &patch_off[p] : &patch_enabled[p]) ? 1 : 0;
}

static void handle_set(int p, BOOL on) {
    if (p >= 0 && p < PATCHES) {
        atomic_store(&patch_enabled[p], on ? 1 : 0);
    }
}

static JSValue *patch_handle(int i, JSContext *cx) {
    double (^get)(int, int) = ^double(int p, int what) {
        return handle_get(p, what);
    };
    void (^set)(int, BOOL) = ^(int p, BOOL on) {
        handle_set(p, on);
    };
    return [[cx evaluateScript:HANDLE] callWithArguments:@[ @(i), get, set ]];
}

/* ---- game.patch ---- */
/* why a patch cannot be made now, or nil */
static NSString *patch_refusal(JSValue *fn, int i) {
    if (!installing_scripts) {
        return @"at a script's top level";
    }
    if (!fn.isObject) {
        return @"with a function";
    }
    return i == PATCHES ? @"32 patches for all scripts, all made" : nil;
}

/* a place by name: its main+ offset, or 0 (why into cx) */
static uint64_t place_of(NSString *name, NSString *what, JSContext *cx) {
    const uint64_t at = zn_host->sym(name.UTF8String);
    if (!at) {
        (void)fail(cx, [NSString stringWithFormat:@"%@: no place %@ (data/names.txt), or not this game's", what, name]);
    }
    return at;
}

/* kind: 0 hook, 1 prefix, 2 postfix, 3 after; options: {rate} */
static JSValue *add_patch(int kind, NSString *name, JSValue *fn, JSValue *options, JSContext *cx) {
    const int i = (int)patch_fns.count;
    NSString *why = patch_refusal(fn, i);
    if (why) {
        return fail(cx, [@"game.patch: " stringByAppendingString:why]);
    }
    const uint64_t at = place_of(name, @"game.patch", cx);
    int (*const add[])(uint64_t, void (*)(ZNContext *)) = {
        zn_host->hook,
        zn_host->prefix,
        zn_host->postfix,
        zn_host->after,
    };
    if (!at) {
        return [JSValue valueWithUndefinedInContext:cx];
    }
    if (!add[kind](at, TRAMPS[i])) {
        return fail(cx, [NSString stringWithFormat:@"game.patch: %@ refused by the loader (its log says why)", name]);
    }
    const double rate = options.isObject && [options[@"rate"] isNumber] ? [options[@"rate"] toDouble] : (double)RATE;
    atomic_store(&patch_rate[i], (unsigned)fmin(fmax(rate, 1), RATE_MOST));
    atomic_store(&patch_enabled[i], 1);
    atomic_store(&patch_off[i], 0);
    atomic_store(&patch_total[i], 0);
    [patch_fns addObject:fn];
    [patch_ctx addObject:new_ctx(i, cx)];
    return patch_handle(i, cx);
}

/* a word of main's code at a place (at the commit, taken back with the scripts) */
static JSValue *add_word(NSString *name, uint32_t word, JSContext *cx) {
    if (!installing_scripts) {
        return fail(cx, @"game.patch.word: at a script's top level");
    }
    const uint64_t at = place_of(name, @"game.patch.word", cx);
    if (at) {
        zn_host->patch(at, &word, sizeof word);
    }
    return [JSValue valueWithBool:at != 0 inContext:cx];
}

void add_patches(JSValue *game) {
    JSValue *patch = [JSValue valueWithNewObjectInContext:game.context];
    NSArray *kinds = @[ @"hook", @"prefix", @"postfix", @"after" ];
    for (int k = 0; k < 4; k++) {
        patch[kinds[(NSUInteger)k]] = ^JSValue *(NSString *name, JSValue *fn, JSValue *options) {
            return add_patch(k, name, fn, options, [JSContext currentContext]);
        };
    }
    patch[@"word"] = ^JSValue *(NSString *name, double word) {
        return add_word(name, (uint32_t)(int64_t)word, [JSContext currentContext]);
    };
    patch[@"nop"] = ^JSValue *(NSString *name) {
        return add_word(name, NOP, [JSContext currentContext]);
    };
    game[@"patch"] = patch;
}
