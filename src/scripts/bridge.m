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

/* ---- the nodes the scripts started (Execute, Hold): they end with the scripts ---- */
enum {
    STARTED = 64,
};

typedef struct {
    int n;
    int id[STARTED];
} Started;

static Started *started; /* kept memory: a generation's ids, stopped by the next at its first frame (or at an unload) */
static int stop_queued;

void started_install(void) {
    started = zn_host->keep("scripts.started", sizeof *started);
    stop_queued = 0;
}

/* on the game's main thread: one more started (the oldest stopped when the list is full) */
static void started_add(int id) {
    if (!started || id <= 0) {
        return;
    }
    if (started->n == STARTED) {
        (void)sdk->node_stop(started->id[0]);
        memmove(started->id, started->id + 1, sizeof started->id - sizeof started->id[0]);
        started->n--;
    }
    started->id[started->n++] = id;
}

/* on the game's main thread: every node the scripts started stopped (one done already: nothing) */
void started_stop_all(void) {
    for (int i = 0; started && i < started->n; i++) {
        (void)sdk->node_stop(started->id[i]);
    }
    if (started) {
        started->n = 0;
    }
}

static void stop_job(void *arg) {
    (void)arg;
    started_stop_all();
}

/* at an unload (the command thread): 1 once none is left, else their stop queued for the game's thread */
int started_stopped(void) {
    if (!started || !started->n) {
        return 1;
    }
    if (!stop_queued) {
        stop_queued = zn_host->on_game_thread(stop_job, NULL);
    }
    return 0;
}

/* a node's name as scripts write it: game.query.X for a call, the class's own name otherwise */
static NSString *shown(NSString *name) {
    return [name containsString:@"."] ? [@"game." stringByAppendingString:name] : name;
}

/* ---- nodes: the surface "nodes" (sdk.h's ZNNodes), each value in its own type (the schema's) ---- */
enum {
    NODE_PARAMS = 32,
    NODE_STRING = 128,
};

typedef struct {
    const ZNNodeParam *p;
    int text; /* given as text: an enum member's name, or a type not known */
    int i;
    float f;
    float v[3];
    uint64_t ptr;
    char s[NODE_STRING];
} NodeValue;

/* a node's parameters (the schema's, from the SDK: any thread), nil for no such node */
static NSData *node_schema(NSString *name) {
    static NSCache<NSString *, NSData *> *known;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        known = [NSCache new];
    });
    NSData *d = [known objectForKey:name];
    if (!d && nodes_api) {
        ZNNodeParam ps[NODE_PARAMS];
        const int n = nodes_api->params(name.UTF8String, ps, NODE_PARAMS);
        d = n >= 0 ? [NSData dataWithBytes:ps length:(NSUInteger)n * sizeof *ps] : nil;
        if (d) {
            [known setObject:d forKey:name];
        }
    }
    return d;
}

static NSString *copy_text(JSValue *v, NodeValue *o) {
    const char *u = [v toString].UTF8String;
    if (!u || strlen(u) >= sizeof o->s) {
        return @"takes 127 bytes at most";
    }
    snprintf(o->s, sizeof o->s, "%s", u);
    return nil;
}

static NSString *vec3_in(JSValue *v, NodeValue *o) {
    if (!v.isArray || [v[@"length"] toInt32] != 3) {
        return @"takes [x, y, z]";
    }
    for (NSUInteger k = 0; k < 3; k++) {
        o->v[k] = (float)[[v valueAtIndex:k] toDouble];
    }
    return nil;
}

static NSString *int_in(const ZNNodeParam *p, JSValue *v, NodeValue *o) {
    if (p->en[0] && v.isString) { /* an enum's member by name */
        o->text = 1;
        return copy_text(v, o);
    }
    o->i = [v toInt32];
    if (v.isNumber) {
        return nil;
    }
    return p->en[0] ? @"takes a member's name or a number" : @"takes a number";
}

/* a JavaScript value as an input of its parameter's type: nil, or why not */
static NSString *node_in(const ZNNodeParam *p, JSValue *v, NodeValue *o) {
    o->p = p;
    switch (p->type) {
        case ZN_NODE_BOOL:
            o->i = [v toBool];
            return v.isBoolean || v.isNumber ? nil : @"takes true or false";
        case ZN_NODE_INT:
            return int_in(p, v, o);
        case ZN_NODE_FLOAT:
            o->f = (float)[v toDouble];
            return v.isNumber ? nil : @"takes a number";
        case ZN_NODE_STRING:
            return v.isString ? copy_text(v, o) : @"takes a string";
        case ZN_NODE_VEC3:
            return vec3_in(v, o);
        case ZN_NODE_PTR:
            o->ptr = (uint64_t)[v toDouble];
            return v.isNumber ? nil : @"takes an address";
        default:
            o->text = 1;
            return copy_text(v, o);
    }
}

/* on the game's thread: an input set by its type */
static int node_set(ZNNode *k, const NodeValue *a) {
    const char *name = a->p->name;
    switch (a->text ? ZN_NODE_UNKNOWN : a->p->type) {
        case ZN_NODE_BOOL:
            return nodes_api->set_bool(k, name, a->i);
        case ZN_NODE_INT:
            return nodes_api->set_int(k, name, a->i);
        case ZN_NODE_FLOAT:
            return nodes_api->set_float(k, name, a->f);
        case ZN_NODE_STRING:
            return nodes_api->set_string(k, name, a->s);
        case ZN_NODE_VEC3:
            return nodes_api->set_vec3(k, name, a->v);
        case ZN_NODE_PTR:
            return nodes_api->set_ptr(k, name, a->ptr);
        default:
            return nodes_api->set_text(k, name, a->s);
    }
}

/* on the game's thread: an output read by its type */
static int node_get(const ZNNode *k, NodeValue *o) {
    const char *name = o->p->name;
    switch (o->p->type) {
        case ZN_NODE_BOOL:
            return nodes_api->get_bool(k, name, &o->i);
        case ZN_NODE_INT:
            return nodes_api->get_int(k, name, &o->i);
        case ZN_NODE_FLOAT:
            return nodes_api->get_float(k, name, &o->f);
        case ZN_NODE_STRING:
            return nodes_api->get_string(k, name, o->s);
        case ZN_NODE_VEC3:
            return nodes_api->get_vec3(k, name, o->v);
        case ZN_NODE_PTR:
            return nodes_api->get_ptr(k, name, &o->ptr);
        default:
            return 0;
    }
}

static JSValue *node_out(const NodeValue *o, JSContext *cx) {
    switch (o->p->type) {
        case ZN_NODE_BOOL:
            return [JSValue valueWithBool:o->i != 0 inContext:cx];
        case ZN_NODE_INT:
            return [JSValue valueWithInt32:o->i inContext:cx];
        case ZN_NODE_FLOAT:
            return [JSValue valueWithDouble:(double)o->f inContext:cx];
        case ZN_NODE_STRING:
            return [JSValue valueWithObject:@(o->s) inContext:cx]; /* the SDK's text: UTF-8 */
        case ZN_NODE_VEC3:
            return [JSValue valueWithObject:@[ @(o->v[0]), @(o->v[1]), @(o->v[2]) ] inContext:cx];
        case ZN_NODE_PTR:
            return [JSValue valueWithDouble:(double)o->ptr inContext:cx];
        default:
            return [JSValue valueWithUndefinedInContext:cx];
    }
}

/* the inputs given ({Param: value}) by the schema's types: how many (-1: why says why not) */
static int node_inputs(NSString *name, NSData *schema, JSValue *params, NodeValue *in, NSString **why) {
    const ZNNodeParam *ps = schema.bytes;
    const NSUInteger np = schema.length / sizeof *ps;
    int n = 0;
    NSArray *keys = @[];
    if (params.isObject) {
        keys = [[params.context[@"Object"] invokeMethod:@"keys" withArguments:@[ params ]] toArray];
    }
    for (NSString *key in keys) {
        const ZNNodeParam *p = NULL;
        for (NSUInteger i = 0; i < np && !p; i++) {
            p = ps[i].dir != ZN_NODE_OUT && strcmp(ps[i].name, key.UTF8String) == 0 ? &ps[i] : NULL;
        }
        NSString *bad = p ? nil : @"is not one of its inputs";
        if (!bad && n < NODE_PARAMS) {
            bad = node_in(p, params[key], &in[n++]);
        }
        if (bad) {
            *why = [NSString stringWithFormat:@"%@: %@ %@", shown(name), key, bad];
            return -1;
        }
    }
    return n;
}

/* why a node cannot be called from here: nil when it can (its schema in *schema) */
static NSString *node_refusal(NSString *name, NSData **schema) {
    if (game_calls != GAME_CALLS_MAIN) {
        return @"on the game's thread only (in a handler)";
    }
    *schema = node_schema(name);
    if (*schema) {
        return nil;
    }
    return nodes_api ? @"no such node (docs/reference/nodes)" : @"the SDK is not in";
}

static uint64_t node_owner(JSValue *owner) {
    if (owner.isString) {
        return [[owner toString] isEqualToString:@"player"] ? player_actor() : 0;
    }
    return owner.isNumber ? (uint64_t)[owner toDouble] : 0;
}

typedef struct {
    const char *name;
    const NodeValue *in;
    NodeValue *out;
    int nin, nout, start;
    uint64_t owner;
    char why[192];
} NodeCall;

/* after a node's call: why it was refused, a started one the scripts' (the call the runner's), the rest ended */
static void node_done(NodeCall *c, ZNNode *k, int status) {
    if (!status) {
        const char *w = nodes_api->why();
        snprintf(c->why, sizeof c->why, "%s", w ? w : "the SDK is not in");
    }
    if (status > 0 && c->start) {
        started_add(status);
    }
    if (k) {
        nodes_api->end(k);
    }
}

/* on the game's thread: built, its inputs set, run (its outputs read) or started; 1 / -1 (a failure) / an id, 0 why */
static int node_made(NodeCall *c) {
    ZNNode *k = nodes_api->begin(c->name);
    int status = k != NULL;
    for (int i = 0; status && i < c->nin; i++) {
        status = node_set(k, &c->in[i]);
    }
    if (status && c->start) {
        status = nodes_api->start(k, c->owner);
        k = NULL; /* the runner's from here, started or refused (start ends a refused one itself) */
    } else if (status) {
        status = nodes_api->run(k, c->owner);
        for (int i = 0; status && i < c->nout; i++) {
            (void)node_get(k, &c->out[i]);
        }
    }
    node_done(c, k, status);
    return status;
}

/* a node by name: run, its outputs and ok (ok: false when the node reported a failure); start, an Execute node's id
   over frames. Throws why not: no such node, an input it does not take, refused (docs/reference/nodes says why). */
JSValue *call_node(NSString *name, JSValue *params, JSValue *owner, BOOL start, JSContext *cx) {
    NSData *schema = nil;
    NSString *bad = node_refusal(name, &schema);
    NSMutableData *values = [NSMutableData dataWithLength:(NSUInteger)NODE_PARAMS * 2 * sizeof(NodeValue)];
    NodeCall c = {.name = name.UTF8String, .in = values.mutableBytes, .start = start};
    c.out = (NodeValue *)values.mutableBytes + NODE_PARAMS;
    c.nin = bad ? -1 : node_inputs(name, schema, params, values.mutableBytes, &bad);
    if (bad || c.nin < 0) {
        return fail(cx, [bad hasPrefix:shown(name)] ? bad : [NSString stringWithFormat:@"%@: %@", shown(name), bad]);
    }
    const ZNNodeParam *ps = schema.bytes;
    for (NSUInteger i = 0; i < schema.length / sizeof *ps && c.nout < NODE_PARAMS; i++) {
        if (ps[i].dir == ZN_NODE_OUT) {
            c.out[c.nout++].p = &ps[i];
        }
    }
    c.owner = node_owner(owner);
    __block int status = 0;
    NodeCall *made = &c;
    scripts_game_call(^{
        status = node_made(made);
    });
    if (!status || start) {
        return status ? [JSValue valueWithInt32:status inContext:cx] : fail(cx, @(c.why));
    }
    JSValue *o = [JSValue valueWithNewObjectInContext:cx];
    for (int i = 0; i < c.nout; i++) {
        o[@(c.out[i].p->name)] = node_out(&c.out[i], cx);
    }
    o[@"ok"] = [JSValue valueWithBool:status > 0 inContext:cx];
    return o;
}
