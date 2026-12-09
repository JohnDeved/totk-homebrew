/* The bridge to the game: the SDK's natives (by natives.def's signatures), its nodes, and patches on named
   places, as JavaScript functions. */

#include "lib/natives_call.h"
#include "scripts/scripts_int.h"

/* the SDK's natives as natives.def lists them */
static const Native NATIVES[] = {
#define NATIVE(area, name, ret, params, sig, doc) {#area, #name, #params, sig, doc},
#include <zonai/natives.def>
#undef NATIVE
};

/* ---- natives ---- */

typedef union {
    int i;
    uint64_t u; /* a U out */
    double d;   /* a D out */
    float f[3];
    char s[SDK_TEXT];
} Out;

/* a JS value as an integer argument (s: a C string kept in strings; p: "player" or a number) */
/* the player's actor ("player" for an actor): game code, so on the game's main thread in a handler */
static uint64_t player_actor(void) {
    __block uint64_t a = 0;
    if (game_calls) {
        scripts_game_call(^{
            a = sdk->player_actor();
        });
    } else {
        a = sdk->player_actor();
    }
    return a;
}

static uint64_t int_arg(char letter, JSValue *v, NSMutableArray *strings) {
    if (letter == 's') {
        NSData *d = [[v toString] dataUsingEncoding:NSUTF8StringEncoding];
        NSMutableData *z = [NSMutableData dataWithData:d ? d : [NSData data]];
        [z appendBytes:"" length:1];
        [strings addObject:z];
        return (uint64_t)(uintptr_t)z.bytes;
    }
    if (letter == 'p' && v.isString) {
        return [[v toString] isEqualToString:@"player"] ? player_actor() : 0;
    }
    if (letter == 'u') { /* a number up to 2^53 exactly; a negative one as two's complement */
        return (uint64_t)(int64_t)[v toDouble];
    }
    return letter == 'p' ? (uint64_t)[v toDouble] : (uint64_t)(int64_t)[v toInt32];
}

static JSValue *out_value(char kind, const Out *o, JSContext *cx) {
    switch (kind) {
        case 'I':
            return [JSValue valueWithInt32:o->i inContext:cx];
        case 'U':
            return [JSValue valueWithDouble:(double)o->u inContext:cx];
        case 'D':
            return [JSValue valueWithDouble:o->d inContext:cx];
        case 'F':
            return [JSValue valueWithDouble:(double)o->f[0] inContext:cx];
        case 'V':
            return [JSValue valueWithObject:@[ @(o->f[0]), @(o->f[1]), @(o->f[2]) ] inContext:cx];
        default:
            return [JSValue valueWithObject:@(o->s) inContext:cx];
    }
}

typedef struct {
    ZNCallFrame frame;
    float vec[3]; /* a v in: [x, y, z] */
    int nouts;
    char outs[OUTS];     /* the outs' letters */
    int out_param[OUTS]; /* each out's place among the native's parameters */
} Call;

static NSString *const TOO_MANY = @"more arguments than a native call takes (6 integers and outs, 4 floats)";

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
    const uint64_t value = a.isString ? (uint64_t)(int64_t)v : (uint64_t)(int64_t)[a toInt32];
    return zn_call_int(&k->frame, value) ? nil : TOO_MANY;
}

/* a vec3 argument ([x, y, z]): 1, or 0 when there is no room */
static int vec_arg(JSValue *a, Call *k) {
    for (NSUInteger c = 0; c < 3; c++) {
        k->vec[c] = (float)[a[c] toDouble];
    }
    return zn_call_int(&k->frame, (uint64_t)(uintptr_t)k->vec);
}

/* an out: its place in o, its letter noted; 1, or 0 when there is no room */
static int out_arg(char letter, int param, Call *k, Out *o) {
    if (k->nouts == OUTS) {
        return 0;
    }
    k->outs[k->nouts] = letter;
    k->out_param[k->nouts] = param;
    memset(&o[k->nouts], 0, sizeof(double) * 2); /* every kind's start (a number, a vec3, a text's first bytes) */
    return zn_call_int(&k->frame, (uint64_t)(uintptr_t)&o[k->nouts++]);
}

/* a float, double, integer, string or pointer argument (f, d, i, s, p, u): 1, or 0 when there is no room */
static int number_arg(char letter, JSValue *a, Call *k, NSMutableArray *strings) {
    if (letter == 'f') {
        return zn_call_float(&k->frame, (float)[a toDouble]);
    }
    if (letter == 'd') {
        return zn_call_double(&k->frame, [a toDouble]);
    }
    return zn_call_int(&k->frame, int_arg(letter, a, strings));
}

/* the arguments from JS values by the native's signature (outs point at o[]): nil, or why not */
static NSString *marshal(const Native *n, NSArray<JSValue *> *args, Call *k, Out *o, NSMutableArray *strings) {
    NSUInteger ai = 0;
    int param = 0;
    for (const char *p = strchr(n->sig, ':') + 1; *p; p++, param++) {
        JSValue *a = ai < args.count ? args[ai] : nil;
        int room = 1;
        if (*p == '{') {
            ai++;
            NSString *why = enum_arg(&p, a, k);
            if (why) {
                return why;
            }
        } else if (*p == 'v') {
            ai++;
            room = vec_arg(a, k);
        } else if (zn_sig_in(*p)) {
            ai++;
            room = number_arg(*p, a, k, strings);
        } else if (zn_sig_out(*p)) {
            room = out_arg(*p, param, k, o);
        }
        if (!room) {
            return TOO_MANY;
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
    if (n->sig[0] == 'p' || n->sig[0] == 'u') {
        return [JSValue valueWithDouble:(double)r inContext:cx];
    }
    if (n->sig[0] == 'v') {
        return [JSValue valueWithUndefinedInContext:cx];
    }
    return [JSValue valueWithInt32:(int32_t)r inContext:cx];
}

/* ---- outs: a few buffers, one per call in progress (the scripts' thread's; a patch inside a native's game call makes
   a second) ---- */
enum {
    OUT_DEPTH = 4,
};

static Out out_buffers[OUT_DEPTH][OUTS];
static int out_depth;

/* a call's outs, NULL when OUT_DEPTH calls are in progress already */
static Out *outs_take(void) {
    if (out_depth == OUT_DEPTH) {
        return NULL;
    }
    return out_buffers[out_depth++]; /* each out cleared as the call places it (out_arg) */
}

static void outs_give(void) {
    out_depth--;
}

/* where a native may run: its doc's "(any thread)", "(the game's threads)", else the game's main thread */
static uint8_t reach_of(const char *doc) {
    if (strstr(doc, "(any thread)")) {
        return REACH_ANY;
    }
    return strstr(doc, "(the game's threads)") ? REACH_GAME : REACH_MAIN;
}

static int may_call(uint8_t reach) {
    return reach == REACH_ANY || game_calls == GAME_CALLS_MAIN
        || (game_calls == GAME_CALLS_GAME && reach == REACH_GAME);
}

static NSString *refusal(uint8_t reach) {
    return reach == REACH_GAME ? @"on the game's threads only (a handler, a patch)"
                               : @"on the game's thread only (in a handler)";
}

JSValue *call_with(const Native *n, uintptr_t fn, uint8_t reach, NSArray<JSValue *> *args, JSContext *cx) {
    NSString *who = [NSString stringWithFormat:@"game.%@.%@", @(n->area), @(n->name)];
    if (!may_call(reach)) {
        return fail(cx, [NSString stringWithFormat:@"%@: %@", who, refusal(reach)]);
    }
    Call k = {0};
    Out *o = outs_take();
    NSMutableArray *strings = [NSMutableArray array];
    JSValue *v = nil;
    NSString *why = o ? marshal(n, args, &k, o, strings) : @"native calls nested four deep already";
    if (why) {
        v = fail(cx, [NSString stringWithFormat:@"%@: %@", who, why]);
    } else {
        __block uint64_t r = 0;
        void (^invoke)(void) = ^{
            r = zn_call_invoke(fn, &k.frame);
        };
        if (reach == REACH_ANY) {
            invoke();
        } else {
            scripts_game_call(invoke); /* the game's code: on the thread waiting for this JavaScript */
        }
        v = result(n, r, &k, o, cx);
    }
    if (o) {
        outs_give();
    }
    return v;
}

void add_natives(JSValue *game) {
    static uint8_t reach[sizeof NATIVES / sizeof NATIVES[0]];
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        for (size_t i = 0; i < sizeof NATIVES / sizeof NATIVES[0]; i++) {
            reach[i] = reach_of(NATIVES[i].doc);
        }
    });
    void *const *table = (void *const *)(const void *)sdk;
    for (size_t i = 0; i < sizeof NATIVES / sizeof NATIVES[0]; i++) {
        NSString *area = @(NATIVES[i].area);
        if ([game[area] isUndefined]) {
            game[area] = @{};
        }
        game[area][@(NATIVES[i].name)] = ^JSValue * {
            return call_with(
                &NATIVES[i],
                (uintptr_t)table[i],
                reach[i],
                [JSContext currentArguments],
                [JSContext currentContext]
            );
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
    if (game_calls != GAME_CALLS_MAIN) {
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
        actor = [[owner toString] isEqualToString:@"player"] ? player_actor() : 0;
    } else if (owner.isNumber) {
        actor = (uint64_t)[owner toDouble];
    }
    char *out = calloc(1, SDK_TEXT);
    __block int ok = 0;
    const char *text = name.UTF8String;
    const char *with = args.UTF8String;
    scripts_game_call(^{
        ok = sdk->node_run(text, with, actor, out);
    });
    JSValue *v = ok ? node_outputs(out, cx) : fail(cx, @(out));
    free(out);
    return v;
}
