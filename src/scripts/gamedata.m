/* game.data: game data as properties (game.data.Pouch.Bow.Content[0].Life, game.data.DemonStatue_MeetCount = 2), from
   the schema <data>/zonai/gamedata.txt (tools/gen/gdschema.py: "<kind> <path> [size]", zn.py install copies it). Each
   path is classed once, as the SDK's gd natives reach it (src/sdk/gamedata.c):
     a struct                      an object of its fields; one under another struct with a size: an array of items
                                   (a root struct is never indexed: Pouch's 2 and DeadHorseList's 10 are not reachable)
     a top-level value             its own kind (Int, Bool, ...); a top-level IntArray: an array of ints
     a struct's field              its kind without "Array" when its size is its items' (one value per item, as
                                   Pouch.Bow.Content.Life's IntArray 28: 14 bows, Pouch's 2), else "-": an array within
                                   a struct, which the natives cannot index (CaptionData.IsOpenCannon)
   The proxy (JavaScript, below) reads and writes through game.gd.get_<kind> and set_<kind> at the item's path. */
#include "scripts/scripts_int.h"

typedef NSDictionary<NSString *, NSString *> Kinds;
typedef NSDictionary<NSString *, NSNumber *> Sizes;

static Kinds *kinds;                                               /* path -> its kind as read */
static Sizes *sizes;                                               /* path -> an array's size (a struct's items) */
static NSDictionary<NSString *, NSArray<NSString *> *> *fields_of; /* a struct's path ("": the top) -> its names */

/* the sizes of a path's sized structs, multiplied: how many values one of its fields holds per item */
static long items_above(NSString *path, Kinds *raw, Sizes *raw_size) {
    long items = 1;
    for (NSRange r = [path rangeOfString:@"." options:NSBackwardsSearch]; r.location != NSNotFound;
         r = [path rangeOfString:@"." options:NSBackwardsSearch]) {
        path = [path substringToIndex:r.location];
        if ([raw[path] isEqualToString:@"Struct"] && raw_size[path].longValue > 0) {
            items *= raw_size[path].longValue;
        }
    }
    return items;
}

/* a struct's field's kind as game.data reads it: one value per item (its kind without "Array"), or "-" */
static NSString *field_kind(NSString *path, NSString *kind, long size, Kinds *raw, Sizes *raw_size) {
    if (![kind hasSuffix:@"Array"]) {
        return kind;
    }
    const long items = items_above(path, raw, raw_size);
    return size > 0 && size % items == 0 && size / items <= 2 ? [kind substringToIndex:kind.length - 5] : @"-";
}

static NSString *schema_text(void) {
    char file[1100];
    NSString *text = nil;
    if (zn_host->path(ZN_DIR_ZONAI, "gamedata.txt", file, sizeof file)) {
        NSString *where = [NSString stringWithUTF8String:file];
        text = where ? [NSString stringWithContentsOfFile:where encoding:NSUTF8StringEncoding error:nil] : nil;
    }
    return text ? text : @"";
}

/* the schema's lines: each path's kind and size, as the list has them */
static void
read_schema(NSMutableDictionary<NSString *, NSString *> *raw, NSMutableDictionary<NSString *, NSNumber *> *size) {
    for (NSString *line in [schema_text() componentsSeparatedByString:@"\n"]) {
        NSArray<NSString *> *f = [line componentsSeparatedByString:@" "];
        if (f.count >= 2) {
            raw[f[1]] = f[0];
            size[f[1]] = @(f.count > 2 ? f[2].longLongValue : 0);
        }
    }
}

/* a path's struct, "" for the top (a dotted top-level name too) */
static NSString *struct_of(NSString *path, Kinds *raw) {
    const NSRange dot = [path rangeOfString:@"." options:NSBackwardsSearch];
    NSString *parent = dot.location == NSNotFound ? @"" : [path substringToIndex:dot.location];
    return [raw[parent] isEqualToString:@"Struct"] ? parent : @"";
}

static void load(void) {
    NSMutableDictionary<NSString *, NSString *> *raw = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSString *, NSNumber *> *raw_size = [NSMutableDictionary dictionary];
    read_schema(raw, raw_size);
    NSMutableDictionary<NSString *, NSString *> *out = [NSMutableDictionary dictionaryWithCapacity:raw.count];
    NSMutableDictionary<NSString *, NSNumber *> *out_size = [NSMutableDictionary dictionaryWithCapacity:raw.count];
    NSMutableDictionary<NSString *, NSMutableArray<NSString *> *> *names = [NSMutableDictionary dictionary];
    for (NSString *path in raw) {
        NSString *parent = struct_of(path, raw);
        NSString *kind = raw[path];
        const long size = raw_size[path].longValue;
        const BOOL top = parent.length == 0;
        const BOOL a_struct = [kind isEqualToString:@"Struct"];
        out[path] = top || a_struct ? kind : field_kind(path, kind, size, raw, raw_size);
        out_size[path] = @(a_struct != top ? size : 0); /* a sized struct under another: items; a root: never */
        if (!names[parent]) {
            names[parent] = [NSMutableArray array];
        }
        [names[parent] addObject:top ? path : [path substringFromIndex:parent.length + 1]];
    }
    for (NSMutableArray<NSString *> *list in names.allValues) {
        [list sortUsingSelector:@selector(compare:)];
    }
    kinds = out;
    sizes = out_size;
    fields_of = names;
}

static void loaded(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        load();
    });
}

/* the proxy: struct objects, arrays of items, values read and written by their kinds through game.gd */
static NSString *const GAMEDATA_JS =
    @"(function (game, kind, names) {\n"
     "  const get = { Int: 'get_int', UInt: 'get_int', Bool: 'get_bool', BoolExp: 'get_bool', Float: 'get_float',\n"
     "    String16: 'get_string', String64: 'get_string', Enum: 'get_enum', Vector3: 'get_vec3' };\n"
     "  const put = { Int: 'set_int', UInt: 'set_int', Bool: 'set_bool', Float: 'set_float', String16: 'set_string',\n"
     "    String64: 'set_string', Enum: 'set_enum' };\n"
     "  const read = (at, k) => {\n"
     "    const v = get[k] ? game.gd[get[k]](at) : undefined;\n"
     "    return (k === 'Bool' || k === 'BoolExp') && v !== undefined ? v !== 0 : v;\n"
     "  };\n"
     "  const write = (at, k, v) => {\n"
     "    if (!put[k]) throw new TypeError(`game.data.${at}: a ${k} is not written`);\n"
     "    if (!game.gd[put[k]](at, typeof v === 'boolean' ? Number(v) : v)) throw new Error(`game.data.${at}: not "
     "written`);\n"
     "    return true;\n"
     "  };\n"
     "  const index = (key, n) => typeof key === 'string' && /^\\d+$/.test(key) && Number(key) < n;\n"
     "  const list = (n, item, set) => new Proxy([], {\n"
     "    get: (t, key) => key === 'length' ? n : index(key, n) ? item(Number(key)) : Reflect.get(t, key),\n"
     "    set: (t, key, v) => (index(key, n) && set ? set(Number(key), v) : false),\n"
     "    has: (t, key) => key === 'length' || index(key, n),\n"
     "    ownKeys: () => [...Array.from({ length: n }, (_, i) => String(i)), 'length'],\n"
     "    getOwnPropertyDescriptor: (t, key) => key === 'length' ? { value: n, writable: true, enumerable: false,\n"
     "      configurable: false } : index(key, n) ? { value: item(Number(key)), writable: !!set, enumerable: true,\n"
     "      configurable: true } : undefined,\n"
     "  });\n"
     "  const field = (at, path, name) => [at ? at + '.' + name : name, path ? path + '.' + name : name];\n"
     "  const value = (at, path) => {\n"
     "    const [k, n] = kind(path) || [];\n"
     "    if (k === 'Struct') return n ? list(n, (i) => struct(`${at}[${i}]`, path)) : struct(at, path);\n"
     "    if (k === 'IntArray') return list(n, (i) => read(`${at}[${i}]`, 'Int'), (i, v) => write(`${at}[${i}]`, "
     "'Int', v));\n"
     "    return k ? read(at, k) : undefined;\n"
     "  };\n"
     "  const struct = (at, path) => new Proxy({}, {\n"
     "    get: (t, name) => typeof name === 'string' ? value(...field(at, path, name)) : undefined,\n"
     "    set: (t, name, v) => {\n"
     "      const [a, p] = field(at, path, String(name)), [k] = kind(p) || [];\n"
     "      if (!k || k === 'Struct' || k.endsWith('Array')) throw new TypeError(`game.data.${a}: not a value to "
     "write`);\n"
     "      return write(a, k, v);\n"
     "    },\n"
     "    has: (t, name) => typeof name === 'string' && kind(field(at, path, name)[1]) !== undefined,\n"
     "    ownKeys: () => names(path) || [],\n"
     "    getOwnPropertyDescriptor: (t, name) => typeof name === 'string' && kind(field(at, path, name)[1])\n"
     "      ? { value: value(...field(at, path, name)), writable: true, enumerable: true, configurable: true }\n"
     "      : undefined,\n"
     "  });\n"
     "  game.data = struct('', '');\n"
     "})";

void add_gamedata(JSContext *cx, JSValue *game) {
    JSValue *kind = [JSValue
        valueWithObject:^JSValue *(NSString *path) {
            loaded();
            NSString *k = kinds[path];
            JSContext *now = [JSContext currentContext];
            NSNumber *n = sizes[path];
            return k ? [JSValue valueWithObject:@[ k, n ? n : @0 ] inContext:now]
                     : [JSValue valueWithUndefinedInContext:now];
        }
              inContext:cx];
    JSValue *names = [JSValue
        valueWithObject:^JSValue *(NSString *path) {
            loaded();
            NSArray *list = fields_of[path];
            return list ? [JSValue valueWithObject:list inContext:[JSContext currentContext]]
                        : [JSValue valueWithUndefinedInContext:[JSContext currentContext]];
        }
              inContext:cx];
    [[cx evaluateScript:GAMEDATA_JS] callWithArguments:@[ game, kind, names ]];
}
