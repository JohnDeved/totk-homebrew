/* The bridge to the game: the SDK's natives (by natives.def's signatures), its nodes, and patches on named
   places, as JavaScript functions. */

#include "scripts/scripts_int.h"

/* the SDK's natives as natives.def lists them */
static const Native NATIVES[] = {
#define NATIVE(area, name, ret, params, sig, doc) {#area, #name, #params, sig, doc},
#include <zonai/natives.def>
#undef NATIVE
};

/* ---- natives ---- */
typedef uint64_t (*XCall)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, float, float, float, float);

typedef union {
    int i;
    float f[3];
    char s[SDK_TEXT];
} Out;

/* a JS value as an integer argument (s: a C string kept in strings; p: "player" or a number) */
static uint64_t int_arg(char letter, JSValue *v, NSMutableArray *strings) {
    if (letter == 's') {
        NSData *d = [[v toString] dataUsingEncoding:NSUTF8StringEncoding];
        NSMutableData *z = [NSMutableData dataWithData:d ? d : [NSData data]];
        [z appendBytes:"" length:1];
        [strings addObject:z];
        return (uint64_t)(uintptr_t)z.bytes;
    }
    if (letter == 'p' && v.isString) {
        return [[v toString] isEqualToString:@"player"] ? sdk->player_actor() : 0;
    }
    return letter == 'p' ? (uint64_t)[v toDouble] : (uint64_t)(int64_t)[v toInt32];
}

static JSValue *out_value(char kind, const Out *o, JSContext *cx) {
    switch (kind) {
        case 'I':
            return [JSValue valueWithInt32:o->i inContext:cx];
        case 'F':
            return [JSValue valueWithDouble:(double)o->f[0] inContext:cx];
        case 'V':
            return [JSValue valueWithObject:@[ @(o->f[0]), @(o->f[1]), @(o->f[2]) ] inContext:cx];
        default:
            return [JSValue valueWithObject:@(o->s) inContext:cx];
    }
}

typedef struct {
    uint64_t x[ARGS];
    float f[FARGS];
    float vec[3]; /* a v in: [x, y, z] */
    int nx, nf, nouts;
    char outs[OUTS];     /* the outs' letters */
    int out_param[OUTS]; /* each out's place among the native's parameters */
} Call;

/* an enum argument ({Type} at *p, *p moved to its "}"): a number, or a member's name: nil, or why not */
static NSString *enum_arg(const char **p, JSValue *a, Call *k) {
    const char *end = strchr(*p, '}');
    NSString *type = [[NSString alloc] initWithBytes:*p + 1
                                              length:(NSUInteger)(end ? end - *p - 1 : 0)
                                            encoding:NSUTF8StringEncoding];
    *p = end ? end : *p + strlen(*p) - 1;
    int v = 0;
    if (a.isString && !sdk->enums_value(type.UTF8String, [a toString].UTF8String, &v)) {
        return [NSString stringWithFormat:@"%@ is not a %@ (game.enum.%@)", [a toString], type, type];
    }
    k->x[k->nx++] = a.isString ? (uint64_t)(int64_t)v : (uint64_t)(int64_t)[a toInt32];
    return nil;
}

/* a vec3 argument ([x, y, z]) */
static void vec_arg(JSValue *a, Call *k) {
    for (NSUInteger c = 0; c < 3; c++) {
        k->vec[c] = (float)[a[c] toDouble];
    }
    k->x[k->nx++] = (uint64_t)(uintptr_t)k->vec;
}

/* an out: its place in o, its letter noted */
static void out_arg(char letter, int param, Call *k, Out *o) {
    k->outs[k->nouts] = letter;
    k->out_param[k->nouts] = param;
    k->x[k->nx++] = (uint64_t)(uintptr_t)&o[k->nouts++];
}

/* the arguments from JS values by the native's signature (outs point at o[]): nil, or why not */
static NSString *marshal(const Native *n, NSArray<JSValue *> *args, Call *k, Out *o, NSMutableArray *strings) {
    NSUInteger ai = 0;
    int param = 0;
    for (const char *p = strchr(n->sig, ':') + 1; *p && k->nx < ARGS; p++, param++) {
        JSValue *a = ai < args.count ? args[ai] : nil;
        if (*p == '{') {
            ai++;
            NSString *why = enum_arg(&p, a, k);
            if (why) {
                return why;
            }
        } else if (*p == 'v') {
            ai++;
            vec_arg(a, k);
        } else if (*p == 'f' && k->nf < FARGS) {
            ai++;
            k->f[k->nf++] = (float)[a toDouble];
        } else if (strchr("isp", *p)) {
            ai++;
            k->x[k->nx++] = int_arg(*p, a, strings);
        } else if (k->nouts < OUTS) {
            out_arg(*p, param, k, o);
        }
    }
    return nil;
}

/* the name of a native's parameter (its place among them: "(int category, char *name)" 1 -> "name") */
static NSString *param_name(const Native *n, int place) {
    NSString *all =
        [@(n->params) stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"()"]];
    NSArray<NSString *> *parts = [all componentsSeparatedByString:@","];
    if (place < 0 || (NSUInteger)place >= parts.count) {
        return [NSString stringWithFormat:@"out%d", place];
    }
    NSCharacterSet *other = [NSCharacterSet.alphanumericCharacterSet invertedSet];
    NSArray<NSString *> *words = [parts[(NSUInteger)place] componentsSeparatedByCharactersInSet:other];
    NSString *last = [[words filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"length > 0"]] lastObject];
    return last ? last : [NSString stringWithFormat:@"out%d", place];
}

/* the native's result: its out, or its outs as an object by their names (undefined when it returned 0), else what it
   returned */
static JSValue *result(const Native *n, uint64_t r, const Call *k, const Out *o, JSContext *cx) {
    if (k->nouts && !(int)r) {
        return [JSValue valueWithUndefinedInContext:cx];
    }
    if (k->nouts == 1) {
        return out_value(k->outs[0], o, cx);
    }
    if (k->nouts > 1) {
        JSValue *all = [JSValue valueWithNewObjectInContext:cx];
        for (int i = 0; i < k->nouts; i++) {
            all[param_name(n, k->out_param[i])] = out_value(k->outs[i], &o[i], cx);
        }
        return all;
    }
    if (n->sig[0] == 'p') {
        return [JSValue valueWithDouble:(double)r inContext:cx];
    }
    return [JSValue valueWithInt32:(int32_t)r inContext:cx];
}

static JSValue *call_native(size_t index, NSArray<JSValue *> *args, JSContext *cx) {
    const Native *n = &NATIVES[index];
    if (!on_game && !strstr(n->doc, "(any thread)")) {
        return fail(
            cx,
            [NSString stringWithFormat:@"game.%@.%@: on the game's thread only (in a handler)", @(n->area), @(n->name)]
        );
    }
    Call k = {{0}, {0}, {0}, 0, 0, 0, {0}, {0}};
    Out *o = calloc(OUTS, sizeof *o);
    NSMutableArray *strings = [NSMutableArray array];
    if (!o) {
        return fail(cx, @"no memory");
    }
    NSString *why = marshal(n, args, &k, o, strings);
    if (why) {
        free(o);
        return fail(cx, [NSString stringWithFormat:@"game.%@.%@: %@", @(n->area), @(n->name), why]);
    }
    void *const *table = (void *const *)(const void *)sdk;
    const uint64_t r =
        ((XCall)table[index])(k.x[0], k.x[1], k.x[2], k.x[3], k.x[4], k.x[5], k.f[0], k.f[1], k.f[2], k.f[3]);
    JSValue *v = result(n, r, &k, o, cx);
    free(o);
    return v;
}

void add_natives(JSValue *game) {
    for (size_t i = 0; i < sizeof NATIVES / sizeof NATIVES[0]; i++) {
        NSString *area = @(NATIVES[i].area);
        if ([game[area] isUndefined]) {
            game[area] = @{};
        }
        game[area][@(NATIVES[i].name)] = ^JSValue * {
            return call_native(i, [JSContext currentArguments], [JSContext currentContext]);
        };
    }
}

/* ---- nodes ---- */
static JSValue *node_outputs(const char *text, JSContext *cx) {
    JSValue *o = [JSValue valueWithNewObjectInContext:cx];
    for (NSString *line in [@(text) componentsSeparatedByString:@"\n"]) {
        NSArray *kv = [line componentsSeparatedByString:@" = "];
        if (kv.count == 2) {
            NSScanner *sc = [NSScanner scannerWithString:kv[1]];
            double d = 0;
            const BOOL number = [sc scanDouble:&d] && sc.isAtEnd;
            o[kv[0]] = number ? @(d) : kv[1];
        }
    }
    return o;
}

JSValue *run_node(NSString *name, JSValue *params, JSValue *owner, JSContext *cx) {
    if (!on_game) {
        return fail(cx, @"game.node: on the game's thread only (in a handler)");
    }
    NSMutableString *args = [NSMutableString string];
    if (params.isObject) {
        NSDictionary *d = [params toDictionary];
        for (NSString *k in d) {
            NSObject *v = d[k];
            NSString *t =
                [v isKindOfClass:NSArray.class] ? [(NSArray *)v componentsJoinedByString:@","] : v.description;
            [args appendFormat:@"%@%@=%@", args.length ? @" " : @"", k, t];
        }
    }
    uint64_t actor = 0;
    if (owner.isString) {
        actor = [[owner toString] isEqualToString:@"player"] ? sdk->player_actor() : 0;
    } else if (owner.isNumber) {
        actor = (uint64_t)[owner toDouble];
    }
    char *out = calloc(1, SDK_TEXT);
    const int ok = sdk->node_run(name.UTF8String, args.UTF8String, actor, out);
    JSValue *v = ok ? node_outputs(out, cx) : fail(cx, @(out));
    free(out);
    return v;
}

/* ---- patches ---- */
static JSValue *patch_context(ZNContext *c, JSContext *cx) {
    JSValue *ctx = [JSValue valueWithNewObjectInContext:cx];
    ctx[@"x"] = ^(int i) {
        return (double)(int64_t)(i >= 0 && i < 31 ? c->x[i] : 0);
    };
    ctx[@"setX"] = ^(int i, double v) {
        if (i >= 0 && i < 31) {
            c->x[i] = (uint64_t)(int64_t)v;
        }
    };
    ctx[@"ret"] = ^(double v) {
        c->x[0] = (uint64_t)(int64_t)v;
        c->skip = ZN_RETURN;
    };
    ctx[@"arg"] = ^(int i) {
        const ZNArgs *a = (const ZNArgs *)(uintptr_t)c->args;
        return (double)(int64_t)(a && i >= 0 && i < 8 ? a->x[i] : 0);
    };
    return ctx;
}

static void run_patch(int i, ZNContext *c) {
    const uint64_t second = (uint64_t)time(NULL);
    if (atomic_load(&patch_off[i])) {
        return;
    }
    if (atomic_exchange(&patch_second[i], second) != second) {
        atomic_store(&patch_calls[i], 0);
    }
    if (atomic_fetch_add(&patch_calls[i], 1) > RATE) {
        atomic_store(&patch_off[i], 1);
        host->log("scripts: patch %d called over %d times a second: left out", i, RATE);
        host->note("A script's patch is called too often: left out", 1);
        return;
    }
    JSValue *fn = patch_fns[(NSUInteger)i];
    @autoreleasepool {
        [fn callWithArguments:@[ patch_context(c, fn.context) ]];
    }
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

/* kind: 0 hook, 1 prefix, 2 postfix */
JSValue *add_patch(int kind, NSString *name, JSValue *fn, JSContext *cx) {
    const int i = (int)patch_fns.count;
    if (!installing_scripts || i == PATCHES || !fn.isObject) {
        return fail(cx, @"game.patch: at a script's top level, a function, 32 patches at most");
    }
    const uint64_t at = host->sym(name.UTF8String);
    int (*const add[])(uint64_t, void (*)(ZNContext *)) = {host->hook, host->prefix, host->postfix};
    if (!at || !add[kind](at, TRAMPS[i])) {
        return fail(cx, [NSString stringWithFormat:@"game.patch: %@ is not a place it can patch", name]);
    }
    [patch_fns addObject:fn];
    return [JSValue valueWithBool:YES inContext:cx];
}
