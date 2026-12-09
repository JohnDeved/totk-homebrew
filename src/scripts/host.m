/* scripts.dylib: JavaScript mods. Each <data>/homebrew/scripts/<name>.js runs in a JavaScriptCore context of its own,
   evaluated while this library installs, so what a script registers at its top level (patches, values, handlers) is
   staged like a C mod's. A script changed, added or taken out has the library installed again ("again scripts").
   Game calls (natives, nodes) run on the game's main thread only: in "frame" and event handlers and game.later
   callbacks (natives whose doc says "any thread" anywhere). hb.py install writes game.d.ts and jsconfig.json beside
   the scripts (tools/docs.py --dts): an editor completes and checks them. The API:
     game.<area>.<name>(...)
         the SDK's natives (src/sdk/natives.def); one with an out returns it, one with several an object by their
         names (game.pouch.item("Bow", 0) -> {name, count, effect, value}; undefined when the native returns 0):
         game.pouch.count("Item_Enemy_18"), game.player.pos() -> [x, y, z]; a {Type} argument takes its member's
         name: game.pouch.list("Bow")
     game.node(name, {Param: value, ...}, owner)
         a Query or OneShot node run: its outputs as an object (throws why not); an enum input by its member's name
     game.node.start(name, {...}, owner)
         an Execute node over frames: {id, state, done, outputs, stop(), then(fn)}
     game.enum.<Type>.<Member>, game.enum.name(Type, value)
         the game's enums (tools/hb enums): game.enum.PouchCategory.Bow -> 1
     game.pouch.items(category)
         the pouch's items: [{index, name, count, effect?, value?}]
     game.on(event, fn)
         at the top level: "frame" (each frame), "save_write", "save_read" (the file's path), "store_loaded" (the
         slot), "pouch_changed" ({category, index, item, old, new}), "menu_open", "menu_close"
     game.later(fn)
         fn on the game's main thread at its next frame
     game.value(key, title, lo, hi, fallback)
         a live value in the panel (as <script>.<key>): a function reading it
     game.patch.prefix(name, fn), .postfix(name, fn), .hook(name, fn)
         at the top level, on a named place (tools/names.txt): fn(ctx) on the game's thread there, 2000 calls a
         second at most (then it is left out); ctx.x(i), ctx.setX(i, v), ctx.ret(v) (a prefix: return v), ctx.arg(i)
         (a postfix: the arguments it was called with)
     game.note(text, bad), console.log(...)
   An error is a red note "<file>:<line>: <message>" and a log line. */
#include <homebrew/sdk.h>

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

static const Native NATIVES[] = {
#define NATIVE(area, name, ret, params, sig, doc) {#area, #name, #params, sig, doc},
#include <homebrew/natives.def>
#undef NATIVE
};

static const HBHost *host;
static const SDK *sdk;
static JSVirtualMachine *vm;
static NSMutableArray<JSContext *> *contexts;
static NSMutableDictionary<NSString *, NSMutableArray<JSValue *> *> *handlers; /* event -> functions */
static NSMutableArray<JSValue *> *patch_fns;
static _Atomic unsigned patch_calls[PATCHES];
static _Atomic uint64_t patch_second[PATCHES];
static _Atomic int patch_off[PATCHES];
static int installing_scripts; /* game.on and game.patch: only while the scripts are evaluated */
static __thread int on_game;   /* this thread is the game's main thread, in a frame */
static char signature[SIGNATURE];
static int frame_count, asked_again;

/* ---- errors ---- */
static void report(JSContext *cx, JSValue *e) {
    NSString *file = [cx[@"__file"] toString];
    NSString *text = [NSString stringWithFormat:@"%@:%@: %@", file, [e[@"line"] toString], [e toString]];
    host->log("scripts: %s", text.UTF8String);
    host->note(text.UTF8String, 1);
}

static JSValue *fail(JSContext *cx, NSString *why) {
    cx.exception = [JSValue valueWithNewErrorFromMessage:why inContext:cx];
    return [JSValue valueWithUndefinedInContext:cx];
}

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

static void add_natives(JSValue *game) {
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

static JSValue *run_node(NSString *name, JSValue *params, JSValue *owner, JSContext *cx) {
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

/* ---- handlers on the game's main thread ---- */
static void call_handlers(NSString *event, NSArray *args) {
    NSArray<JSValue *> *fns = [handlers[event] copy];
    on_game = 1;
    for (JSValue *fn in fns) {
        [fn callWithArguments:args];
    }
    on_game = 0;
}

typedef struct {
    char name[32];
    int slot;
    char text[200];
} Event;

static void event_on_game(void *arg) {
    Event *e = arg;
    NSString *text = @(e->text);
    NSString *name = @(e->name);
    NSArray *args = @[ text ? text : @"" ];
    if (strcmp(e->name, "store_loaded") == 0) {
        args = @[ @(e->slot) ];
    } else if (e->text[0] == '{') { /* JSON: an object */
        NSData *json = [text dataUsingEncoding:NSUTF8StringEncoding];
        id object = json ? [NSJSONSerialization JSONObjectWithData:json options:0 error:nil] : nil;
        args = object ? @[ object ] : args;
    }
    call_handlers(name ? name : @"", args);
    free(e);
}

/* an event from any thread: handed to the game's main thread */
static void event_in(const char *name, const void *data, size_t n) {
    Event *e = calloc(1, sizeof *e);
    if (!e) {
        return;
    }
    snprintf(e->name, sizeof e->name, "%s", name);
    if (strcmp(name, "store_loaded") == 0 && n >= sizeof(int)) {
        memcpy(&e->slot, data, sizeof(int));
    } else {
        snprintf(
            e->text,
            sizeof e->text,
            "%.*s",
            (int)(n < sizeof e->text ? n : sizeof e->text - 1),
            (const char *)data
        );
    }
    if (!host->on_game_thread(event_on_game, e)) {
        free(e);
    }
}

static void later_on_game(void *arg) {
    JSValue *fn = (__bridge_transfer JSValue *)arg;
    on_game = 1;
    [fn callWithArguments:@[]];
    on_game = 0;
}

/* ---- watching the scripts ---- */
static void scripts_dir(char *out, size_t n) {
    host->data_path("scripts", out, n);
}

/* the scripts' names and times as one text (a change: install again) */
static void scripts_signature(char *out, size_t n) {
    char dir[1200];
    scripts_dir(dir, sizeof dir);
    out[0] = 0;
    NSString *folder = @(dir);
    NSArray<NSString *> *files = [NSFileManager.defaultManager contentsOfDirectoryAtPath:folder ? folder : @""
                                                                                   error:nil];
    for (NSString *file in [files sortedArrayUsingSelector:@selector(compare:)]) {
        struct stat st;
        NSString *path = [folder stringByAppendingPathComponent:file];
        if ([file hasSuffix:@".js"] && stat(path.fileSystemRepresentation, &st) == 0) {
            const size_t at = strlen(out);
            snprintf(out + at, n - at, "%s:%ld:%lld;", file.UTF8String, (long)st.st_mtime, (long long)st.st_size);
        }
    }
}

static void frame(void) {
    call_handlers(@"frame", @[]);
    if (++frame_count % WATCH_FRAMES || asked_again) {
        return;
    }
    char now[SIGNATURE];
    scripts_signature(now, sizeof now);
    if (strcmp(now, signature) != 0) {
        asked_again = 1;
        host->log("scripts: changed, installed again");
        host->post("again scripts");
    }
}

/* ---- patches ---- */
static JSValue *patch_context(HBContext *c, JSContext *cx) {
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
        c->skip = HB_RETURN;
    };
    ctx[@"arg"] = ^(int i) {
        const HBArgs *a = (const HBArgs *)(uintptr_t)c->args;
        return (double)(int64_t)(a && i >= 0 && i < 8 ? a->x[i] : 0);
    };
    return ctx;
}

static void run_patch(int i, HBContext *c) {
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
    static void tramp_##i(HBContext *c) { \
        run_patch(i, c);                  \
    }
TRAMP(0) TRAMP(1) TRAMP(2) TRAMP(3) TRAMP(4) TRAMP(5) TRAMP(6) TRAMP(7) TRAMP(8) TRAMP(9) TRAMP(10) TRAMP(11) TRAMP(12)
TRAMP(13) TRAMP(14) TRAMP(15) TRAMP(16) TRAMP(17) TRAMP(18) TRAMP(19) TRAMP(20) TRAMP(21) TRAMP(22) TRAMP(23) TRAMP(24)
TRAMP(25) TRAMP(26) TRAMP(27) TRAMP(28) TRAMP(29) TRAMP(30) TRAMP(31)
#undef TRAMP

static void (*const TRAMPS[PATCHES])(HBContext *) = {
    tramp_0,  tramp_1,  tramp_2,  tramp_3,  tramp_4,  tramp_5,  tramp_6,  tramp_7,  tramp_8,  tramp_9,  tramp_10,
    tramp_11, tramp_12, tramp_13, tramp_14, tramp_15, tramp_16, tramp_17, tramp_18, tramp_19, tramp_20, tramp_21,
    tramp_22, tramp_23, tramp_24, tramp_25, tramp_26, tramp_27, tramp_28, tramp_29, tramp_30, tramp_31,
};

/* kind: 0 hook, 1 prefix, 2 postfix */
static JSValue *add_patch(int kind, NSString *name, JSValue *fn, JSContext *cx) {
    const int i = (int)patch_fns.count;
    if (!installing_scripts || i == PATCHES || !fn.isObject) {
        return fail(cx, @"game.patch: at a script's top level, a function, 32 patches at most");
    }
    const uint64_t at = host->sym(name.UTF8String);
    int (*const add[])(uint64_t, void (*)(HBContext *)) = {host->hook, host->prefix, host->postfix};
    if (!at || !add[kind](at, TRAMPS[i])) {
        return fail(cx, [NSString stringWithFormat:@"game.patch: %@ is not a place it can patch", name]);
    }
    [patch_fns addObject:fn];
    return [JSValue valueWithBool:YES inContext:cx];
}

/* ---- the game object ---- */
static void add_events(JSValue *game) {
    game[@"on"] = ^JSValue *(NSString *event, JSValue *fn) {
        JSContext *cx = [JSContext currentContext];
        if (!installing_scripts || !fn.isObject) {
            return fail(cx, @"game.on: at a script's top level, with a function");
        }
        if (!handlers[event]) {
            handlers[event] = [NSMutableArray array];
        }
        [handlers[event] addObject:fn];
        return [JSValue valueWithBool:YES inContext:cx];
    };
    game[@"later"] = ^(JSValue *fn) {
        if (!host->on_game_thread(later_on_game, (__bridge_retained void *)fn)) {
            host->log("scripts: game.later: the queue is full");
        }
    };
}

static void add_tools(JSValue *game, NSString *stem) {
    JSValue *natives = game[@"node"]; /* node.start, state, stop: kept on the function */
    game[@"node"] = ^JSValue *(NSString *name, JSValue *params, JSValue *owner) {
        return run_node(name, params, owner, [JSContext currentContext]);
    };
    for (NSString *key in @[ @"start", @"state", @"stop" ]) {
        game[@"node"][key] = natives[key];
    }
    game[@"note"] = ^(NSString *text, BOOL bad) {
        host->note(text.UTF8String, bad);
    };
    game[@"value"] = ^JSValue *(NSString *key, NSString *title, double lo, double hi, double fallback) {
        NSString *full = [NSString stringWithFormat:@"%@.%@", stem, key];
        const double *v = installing_scripts ? host->value(full.UTF8String, title.UTF8String, lo, hi, fallback) : NULL;
        JSContext *cx = [JSContext currentContext];
        if (!v) {
            return fail(cx, @"game.value: at a script's top level");
        }
        return [JSValue
            valueWithObject:^double {
                return *v;
            }
                  inContext:cx];
    };
    JSValue *patch = [JSValue valueWithNewObjectInContext:game.context];
    NSArray *kinds = @[ @"hook", @"prefix", @"postfix" ];
    for (int k = 0; k < 3; k++) {
        patch[kinds[(NSUInteger)k]] = ^JSValue *(NSString *name, JSValue *fn) {
            return add_patch(k, name, fn, [JSContext currentContext]);
        };
    }
    game[@"patch"] = patch;
}

/* JavaScript over the natives: game.enum (each enum made on its first use from game.enums.members), game.pouch.items */
static NSString *const PRELUDE =
    @"(function (game) {\n"
     "  const made = {};\n"
     "  game.enum = new Proxy({ name: (type, value) => game.enums.name(type, value) }, {\n"
     "    get(base, type) {\n"
     "      if (typeof type !== 'string' || type in base) return base[type];\n"
     "      if (!(type in made)) {\n"
     "        const text = game.enums.members(type), e = {};\n"
     "        for (const m of (text || '').matchAll(/^(\\w+) = (-?\\d+)$/gm)) e[m[1]] = Number(m[2]);\n"
     "        made[type] = text ? Object.freeze(e) : undefined;\n"
     "      }\n"
     "      return made[type];\n"
     "    },\n"
     "  });\n"
     "  const args = (params) => Object.entries(params || {})\n"
     "    .map(([k, v]) => k + '=' + (Array.isArray(v) ? v.join(',') : v)).join(' ');\n"
     "  const raw = { start: game.node.start, state: game.node.state, stop: game.node.stop }, waiting = [];\n"
     "  const state = (id) => {\n"
     "    const [head, ...rest] = (raw.state(id) || '').split('\\n');\n"
     "    const outputs = {};\n"
     "    for (const l of rest) { const m = /^(\\w+) = (.*)$/.exec(l); if (m) outputs[m[1]] = isNaN(m[2]) ? m[2] : "
     "Number(m[2]); }\n"
     "    const m = /: (\\w+)/.exec(head) || [];\n"
     "    return { state: m[1] || 'gone', done: !/: (busy|none) /.test(head), head, outputs };\n"
     "  };\n"
     "  game.node.start = (name, params, owner) => {\n"
     "    const id = raw.start(name, args(params), owner === 'player' ? game.player.actor() : owner || 0);\n"
     "    const first = raw.state(id) || 'no room: 16 nodes run already';\n"
     "    if (!id || first.startsWith('refused')) throw new Error(first.trim());\n"
     "    return {\n"
     "      id,\n"
     "      get state() { return state(id).state; },\n"
     "      get done() { return state(id).done; },\n"
     "      get outputs() { return state(id).outputs; },\n"
     "      stop: () => raw.stop(id),\n"
     "      then(fn) { waiting.push([id, fn]); },\n"
     "    };\n"
     "  };\n"
     "  game.on('frame', () => {\n"
     "    for (let i = waiting.length - 1; i >= 0; i--) {\n"
     "      const s = state(waiting[i][0]);\n"
     "      if (s.done) { const [, fn] = waiting.splice(i, 1)[0]; fn(s); }\n"
     "    }\n"
     "  });\n"
     "  game.pouch.items = (category) => (game.pouch.list(category) || '').split('\\n').filter(Boolean).map((l) => {\n"
     "    const [index, name, count, effect, value] = l.split(' ');\n"
     "    const item = { index: Number(index), name, count: Number(count) };\n"
     "    return effect ? { ...item, effect, value: Number(value) } : item;\n"
     "  });\n"
     "})";

static JSContext *new_context(NSString *file) {
    JSContext *cx = [[JSContext alloc] initWithVirtualMachine:vm];
    NSString *stem = file.stringByDeletingPathExtension;
    cx[@"__file"] = file;
    cx.exceptionHandler = ^(JSContext *c, JSValue *e) {
        report(c, e);
    };
    JSValue *game = [JSValue valueWithNewObjectInContext:cx];
    add_natives(game);
    add_events(game);
    add_tools(game, stem);
    [[cx evaluateScript:PRELUDE] callWithArguments:@[ game ]];
    cx[@"game"] = game;
    cx[@"console"] = @{};
    cx[@"console"][@"log"] = ^{
        NSArray *parts = [[JSContext currentArguments] valueForKey:@"toString"];
        host->log("script %s: %s", file.UTF8String, [parts componentsJoinedByString:@" "].UTF8String);
    };
    return cx;
}

/* every script evaluated (their top levels stage what they register): how many */
static int load_scripts(void) {
    char dir[1200];
    scripts_dir(dir, sizeof dir);
    NSString *folder = @(dir);
    NSArray *files = [[NSFileManager.defaultManager contentsOfDirectoryAtPath:folder error:nil]
        sortedArrayUsingSelector:@selector(compare:)];
    int n = 0;
    installing_scripts = 1;
    for (NSString *file in files) {
        if (![file hasSuffix:@".js"]) {
            continue;
        }
        NSString *code = [NSString stringWithContentsOfFile:[folder stringByAppendingPathComponent:file]
                                                   encoding:NSUTF8StringEncoding
                                                      error:nil];
        JSContext *cx = new_context(file);
        [contexts addObject:cx];
        [cx evaluateScript:code ? code : @"" withSourceURL:[NSURL fileURLWithPath:file]];
        n++;
    }
    installing_scripts = 0;
    scripts_signature(signature, sizeof signature);
    return n;
}

MOD(scripts, 2, "scripts", "JavaScript mods (<data>/homebrew/scripts/*.js)", "Scripts", NULL) {
    host = h;
    sdk = sdk_use(h);
    vm = [[JSVirtualMachine alloc] init];
    contexts = [NSMutableArray array];
    handlers = [NSMutableDictionary dictionary];
    patch_fns = [NSMutableArray array];
    asked_again = 0;
    if (!sdk || !vm) {
        return 0;
    }
    h->on_frame(frame);
    h->on_event("save_write", event_in);
    h->on_event("save_read", event_in);
    h->on_event("store_loaded", event_in);
    h->on_event("pouch_changed", event_in);
    h->on_event("menu_open", event_in);
    h->on_event("menu_close", event_in);
    const int n = load_scripts();
    h->log(
        "scripts: %d script%s, %d patch%s",
        n,
        n == 1 ? "" : "s",
        (int)patch_fns.count,
        patch_fns.count == 1 ? "" : "es"
    );
    return 1;
}
