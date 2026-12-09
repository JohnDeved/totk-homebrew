/* The scripts' reach past the natives: the game's memory as more types (game.mem's i8..i64, cstr, vec3, read, write),
   places and upstream's exports by name (game.sym, game.upstream), any game function by a natives.def-style signature
   (game.call: where game calls are allowed, on that thread), and talk between scripts and libraries (game.shared: one
   object a name for every script; game.emit: an event to every library and script, h->emit). */
#include "scripts/scripts_int.h"
#include <zonai/game.h>

enum {
    MEM_MOST = 64 * 1024, /* game.mem.read / write: bytes at most */
    CSTR_MOST = 4096,
    EVENT_NAME = 32,
};

static NSMutableDictionary<NSString *, JSValue *> *shared; /* game.shared's objects (the scripts' thread's) */
static NSMutableSet<NSString *> *taken_events; /* the events game.on took from the libraries (h->on_event) */

void reach_install(void) {
    shared = [NSMutableDictionary dictionary];
    taken_events = [NSMutableSet set];
}

/* ---- game.mem's other types ---- */
static JSValue *signed_at(double address, size_t n, JSContext *cx) {
    int64_t v = 0;
    uint8_t b[8] = {0};
    if (!zn_host->read((uint64_t)address, b, n)) {
        return [JSValue valueWithUndefinedInContext:cx];
    }
    memcpy(&v, b, 8);
    const unsigned shift = (unsigned)(64 - (8 * n));
    return [JSValue valueWithDouble:(double)((int64_t)((uint64_t)v << shift) >> shift) inContext:cx];
}

static void add_mem_types(JSValue *mem) {
    NSArray *names = @[ @"i8", @"i16", @"i32", @"i64" ];
    for (NSUInteger k = 0; k < names.count; k++) {
        const size_t n = (size_t)1 << k;
        mem[names[k]] = ^JSValue *(double address) {
            return signed_at(address, n, [JSContext currentContext]);
        };
    }
    mem[@"cstr"] = ^JSValue *(double ptr_at, JSValue *most) {
        const size_t n = most.isNumber ? (size_t)fmin(fmax([most toDouble], 1), CSTR_MOST) : 256;
        char *text = calloc(1, n + 1);
        JSContext *cx = [JSContext currentContext];
        JSValue *v = text && game_cstr((uint64_t)ptr_at, text, n + 1) ? [JSValue valueWithObject:@(text) inContext:cx]
                                                                      : [JSValue valueWithUndefinedInContext:cx];
        free(text);
        return v;
    };
    mem[@"vec3"] = ^JSValue *(double address) {
        float f[3];
        JSContext *cx = [JSContext currentContext];
        return zn_host->read((uint64_t)address, f, sizeof f)
                 ? [JSValue valueWithObject:@[ @(f[0]), @(f[1]), @(f[2]) ] inContext:cx]
                 : [JSValue valueWithUndefinedInContext:cx];
    };
    mem[@"set_vec3"] = ^BOOL(double address, JSValue *v) {
        const float f[3] = {(float)[v[0] toDouble], (float)[v[1] toDouble], (float)[v[2] toDouble]};
        return game_write((uint64_t)address, f, sizeof f) != 0;
    };
}

/* bytes: read into an array (game.mem.read makes it a Uint8Array), written from an array-like */
static void add_mem_bytes(JSValue *mem) {
    mem[@"__read"] = ^JSValue *(double address, double count) {
        JSContext *cx = [JSContext currentContext];
        const size_t n = (size_t)fmin(fmax(count, 0), MEM_MOST);
        NSMutableData *d = [NSMutableData dataWithLength:n];
        if (!n || !zn_host->read((uint64_t)address, d.mutableBytes, n)) {
            return [JSValue valueWithUndefinedInContext:cx];
        }
        NSMutableArray *out = [NSMutableArray arrayWithCapacity:n];
        const uint8_t *b = d.bytes;
        for (size_t i = 0; i < n; i++) {
            [out addObject:@(b[i])];
        }
        return [JSValue valueWithObject:out inContext:cx];
    };
    mem[@"write"] = ^BOOL(double address, JSValue *bytes) {
        const size_t n = (size_t)fmin(fmax([bytes[@"length"] toDouble], 0), MEM_MOST);
        NSMutableData *d = [NSMutableData dataWithLength:n];
        uint8_t *b = d.mutableBytes;
        for (size_t i = 0; i < n; i++) {
            b[i] = (uint8_t)[bytes[(NSUInteger)i] toUInt32];
        }
        return n && game_write((uint64_t)address, b, n);
    };
}

/* ---- game.call ---- */
/* a signature natives.def's way: a return letter (i p u v), ':', the parameters' letters */
static int good_sig(NSString *sig) {
    NSRange colon = [sig rangeOfString:@":"];
    return colon.location == 1 && [@"ipuv" containsString:[sig substringToIndex:1]];
}

static JSValue *game_call(JSValue *place, NSString *sig, NSArray<JSValue *> *rest, JSContext *cx) {
    NSString *name = place.isString ? [place toString] : [NSString stringWithFormat:@"%.0f", [place toDouble]];
    uintptr_t fn = (uintptr_t)[place toDouble];
    if (place.isString) {
        const uint64_t off = zn_host->sym(name.UTF8String);
        fn = off ? (uintptr_t)AT(zn_host, off) : 0;
    }
    if (!fn) {
        return fail(cx, [NSString stringWithFormat:@"game.call: no place %@ (data/names.txt)", name]);
    }
    if (!sig.length || !good_sig(sig)) {
        return fail(cx, [NSString stringWithFormat:@"game.call: %@: a signature as natives.def's (\"i:si\")", name]);
    }
    const Native n = {"call", name.UTF8String, "()", sig.UTF8String, ""};
    return call_with(&n, fn, REACH_GAME, rest, cx);
}

/* ---- the game object's parts ---- */
void add_reach(JSValue *game) {
    add_mem_types(game[@"mem"]);
    add_mem_bytes(game[@"mem"]);
    game[@"sym"] = ^double(NSString *place) {
        const uint64_t off = zn_host->sym(place.UTF8String);
        return off ? (double)AT(zn_host, off) : 0;
    };
    game[@"upstream"] = ^double(NSString *name) {
        return (double)(uintptr_t)zn_host->upstream(name.UTF8String);
    };
    game[@"call"] = ^JSValue *(JSValue *place, NSString *sig) {
        NSArray<JSValue *> *args = [JSContext currentArguments];
        NSArray<JSValue *> *rest = args.count > 2 ? [args subarrayWithRange:NSMakeRange(2, args.count - 2)] : @[];
        return game_call(place, sig, rest, [JSContext currentContext]);
    };
    game[@"shared"] = ^JSValue *(NSString *name) {
        JSContext *cx = [JSContext currentContext];
        if (!shared[name]) {
            shared[name] = [JSValue valueWithNewObjectInContext:cx];
        }
        return shared[name];
    };
    game[@"emit"] = ^JSValue *(NSString *name, JSValue *data) {
        JSContext *cx = [JSContext currentContext];
        if (!name.length || name.length >= EVENT_NAME) {
            return fail(cx, @"game.emit: an event name of 1 to 31 characters");
        }
        NSString *text =
            data.isString ? [data toString] : [cx[@"JSON"][@"stringify"] callWithArguments:@[ data ]].toString;
        const char *bytes = text.UTF8String;
        zn_host->emit(name.UTF8String, bytes, strlen(bytes) + 1);
        return [JSValue valueWithBool:YES inContext:cx];
    };
}

/* game.on for an event that is not the scripts' own nor the SDK's: taken from the libraries (h->on_event, once a name;
   while the scripts install): 1, or 0 when the name cannot be one */
int take_event(NSString *name) {
    if (!name.length || name.length >= EVENT_NAME) {
        return 0;
    }
    if (![taken_events containsObject:name]) {
        [taken_events addObject:name];
        zn_host->on_event(name.UTF8String, event_in);
    }
    return 1;
}
