/* Game data by path, through the game's own getters and setters (tools/names.txt game_data_*):
     "Name"                       a top-level value       "Name[3]"   a top-level array's
     "Pouch.Bow.EquipIndex"       a struct's field        "Pouch.Bow.Content[2].Life"   an array of structs' item's
   The root is the shortest prefix that is a top-level struct (game_data_struct_by_hash); each further part is a field
   (game_data_struct_field) or an array item (game_data_item_at); the last part the value's name. A path with no struct
   root is a top-level value's full name. Each part is murmur3-hashed as the game's names are. Reads go through the
   game's own readers (a write is queued, readers see it at once): any thread. */
#include "sdk_int.h"

#include <stdlib.h>
#include <string.h>

enum {
    PARTS = 16,
    PATH = 256,
    ARRAY_SIZE = 0x18, /* a struct record's: its array's size (1: not an array) */
};

typedef struct {
    uint64_t record;
    uint32_t index;
    uint8_t in_array, pad[3];
} Entry; /* the game's: {record *, index, in an array} */

typedef struct {
    int top;       /* 1: a top-level value (hash, index); 0: the field hash of the entry e */
    uint32_t hash; /* the value's hash */
    int index;     /* a top-level array's item, or -1 */
    Entry e;
} Place;

typedef uint64_t (*StructByHash)(void *data, Entry *out, uint32_t hash);
typedef uint64_t (*FieldFn)(void *data, Entry *out, const Entry *in, uint32_t hash);
typedef uint64_t (*ItemFn)(void *data, Entry *out, const Entry *in, uint32_t hash, int index);
typedef uint64_t (*GetFn)(void *data, void *out, const Entry *e, uint32_t hash);
typedef uint64_t (*GetTopFn)(void *data, void *out, uint32_t hash);
typedef uint64_t (*GetTopAtFn)(void *data, void *out, uint32_t hash, int index);
typedef void (*SetIntFn)(void *data, int32_t v, const Entry *e, uint32_t hash);
typedef void (*SetFloatFn)(void *data, const Entry *e, uint32_t hash, float v);
typedef void (*SetPtrFn)(void *data, const void *v, const Entry *e, uint32_t hash);
typedef void (*SetIntTopFn)(void *data, int32_t v, uint32_t hash);
typedef void (*SetIntTopAtFn)(void *data, int32_t v, uint32_t hash, int index);
typedef void (*SetFloatTopFn)(void *data, uint32_t hash, float v);
typedef void (*SetPtrTopFn)(void *data, const void *v, uint32_t hash);

/* the game's places, main+ of each (0: unknown, or the game's word there changed) */
static struct {
    uint64_t data, root, field, item, get_int, get_bool, get_float, get_enum, get_string, top_int, top_int_at, top_bool,
        top_float, top_enum, top_string, top_vec3, set_int, set_bool, set_float, set_enum, set_string, set_top_int,
        set_top_int_at, set_top_bool, set_top_float, set_top_enum, set_top_string;
} at;

void gamedata_init(const HBHost *h) {
    at.data = h->sym("g_game_data");
    at.root = h->sym("game_data_struct_by_hash");
    at.field = h->sym("game_data_struct_field");
    at.item = h->sym("game_data_item_at");
    at.get_int = h->sym("game_data_int");
    at.get_bool = h->sym("game_data_bool");
    at.get_float = h->sym("game_data_float");
    at.get_enum = h->sym("game_data_enum");
    at.get_string = h->sym("game_data_item_name");
    at.top_int = h->sym("game_data_int_top");
    at.top_int_at = h->sym("game_data_int_top_at");
    at.top_bool = h->sym("game_data_bool_top");
    at.top_float = h->sym("game_data_float_top");
    at.top_enum = h->sym("game_data_enum_top");
    at.top_string = h->sym("game_data_string_top");
    at.top_vec3 = h->sym("game_data_vec3_top");
    at.set_int = h->sym("game_data_set_int");
    at.set_bool = h->sym("game_data_set_bool");
    at.set_float = h->sym("game_data_set_float");
    at.set_enum = h->sym("game_data_set_enum");
    at.set_string = h->sym("game_data_set_string");
    at.set_top_int = h->sym("game_data_set_int_top");
    at.set_top_int_at = h->sym("game_data_set_int_top_at");
    at.set_top_bool = h->sym("game_data_set_bool_top");
    at.set_top_float = h->sym("game_data_set_float_top");
    at.set_top_enum = h->sym("game_data_set_enum_top");
    at.set_top_string = h->sym("game_data_set_string_top");
}

/* the game's function at main+off (0 when unknown) */
static uintptr_t fn(uint64_t off) {
    return off ? (uintptr_t)AT(host, off) : 0;
}

static void *game_data(void) {
    return at.data ? (void *)(uintptr_t)game_u64(host, game_u64(host, AT(host, at.data))) : NULL;
}

/* a part "Name" or "Name[3]": its name into out, its index (-1 for none) */
static int part_index(const char *part, char *out, size_t n) {
    const char *open = strchr(part, '[');
    snprintf(out, n, "%.*s", (int)(open ? open - part : (long)strlen(part)), part);
    return open ? (int)strtol(open + 1, NULL, 10) : -1;
}

/* from the root's entry through parts[from..n-2], the last part's hash into p */
static int walk(void *data, char *const *parts, int from, int n, Place *p) {
    char name[PATH];
    const ItemFn item = (ItemFn)fn(at.item);
    const FieldFn field = (FieldFn)fn(at.field);
    for (int i = from; i < n - 1; i++) {
        Entry next = {0};
        const int index = part_index(parts[i], name, sizeof name);
        if (!item || !field) {
            return 0;
        }
        const uint64_t ok = index >= 0 ? item(data, &next, &p->e, sdk_murmur3(name), index)
                                       : field(data, &next, &p->e, sdk_murmur3(name));
        if (!(ok & 1)) {
            return 0;
        }
        p->e = next;
    }
    if (part_index(parts[n - 1], name, sizeof name) >= 0) {
        return 0; /* an array's item is a part of its own (a struct field holds the array) */
    }
    p->hash = sdk_murmur3(name);
    return 1;
}

/* a path's place: its struct root and parts, or a top-level value */
static int resolve(const char *path, Place *p, void **data) {
    char copy[PATH];
    char prefix[PATH] = "";
    char *parts[PARTS];
    int n = 0;
    const StructByHash root = (StructByHash)fn(at.root);
    *data = game_data();
    memset(p, 0, sizeof *p);
    if (!*data || !path || !root || strlen(path) >= sizeof copy) {
        return 0;
    }
    snprintf(copy, sizeof copy, "%s", path);
    for (char *save = NULL, *w = strtok_r(copy, ".", &save); w && n < PARTS; w = strtok_r(NULL, ".", &save)) {
        parts[n++] = w;
    }
    for (int k = 0; k < n - 1 && !strchr(parts[k], '['); k++) {
        const size_t used = strlen(prefix);
        snprintf(prefix + used, sizeof prefix - used, "%s%s", k ? "." : "", parts[k]);
        if (root(*data, &p->e, sdk_murmur3(prefix)) & 1) {
            return walk(*data, parts, k + 1, n, p);
        }
    }
    char name[PATH];
    p->top = 1;
    p->index = part_index(path, name, sizeof name);
    p->hash = sdk_murmur3(name);
    return 1;
}

/* a value read: the entry getter g (a struct path), or the top-level one (top, top_at: an array's item) */
static int get(const char *path, uint64_t g, uint64_t top, uint64_t top_at, void *out) {
    Place p;
    void *data = NULL;
    if (!resolve(path, &p, &data)) {
        return 0;
    }
    const GetFn entry_get = (GetFn)fn(g);
    const GetTopAtFn at_get = (GetTopAtFn)fn(top_at);
    const GetTopFn top_get = (GetTopFn)fn(top);
    if (!p.top) {
        return entry_get && (entry_get(data, out, &p.e, p.hash) & 1);
    }
    if (p.index >= 0) {
        return at_get && (at_get(data, out, p.hash, p.index) & 1);
    }
    return top_get && (top_get(data, out, p.hash) & 1);
}

int sdk_gd_get_int(const char *path, int *value) {
    return get(path, at.get_int, at.top_int, at.top_int_at, value);
}

int sdk_gd_get_bool(const char *path, int *value) {
    uint8_t b = 0;
    const int ok = get(path, at.get_bool, at.top_bool, 0, &b);
    *value = ok ? b != 0 : 0;
    return ok;
}

int sdk_gd_get_float(const char *path, float *value) {
    return get(path, at.get_float, at.top_float, 0, value);
}

int sdk_gd_get_string(const char *path, char *out) {
    const char *s = NULL;
    out[0] = 0;
    if (!get(path, at.get_string, at.top_string, 0, (void *)&s) || !s) {
        return 0;
    }
    if (!host->read((uint64_t)(uintptr_t)s, out, SDK_NAME - 1)) {
        out[0] = 0;
        return 0;
    }
    out[SDK_NAME - 1] = 0;
    return 1;
}

int sdk_gd_get_enum(const char *path, char *out) {
    uint32_t v = 0;
    out[0] = 0;
    return get(path, at.get_enum, at.top_enum, 0, &v) && gd_enum_member(0, v, out, SDK_NAME);
}

int sdk_gd_get_vec3(const char *path, float *xyz) {
    return get(path, 0, at.top_vec3, 0, xyz);
}

int sdk_gd_size(const char *path) {
    void *data = game_data();
    const StructByHash root = (StructByHash)fn(at.root);
    Entry e = {0};
    uint32_t size = 0;
    if (!data || !path || !root || !(root(data, &e, sdk_murmur3(path)) & 1)
        || !host->read(e.record + ARRAY_SIZE, &size, 4)) {
        return 0;
    }
    return (int)size;
}

/* a value written: the entry setter, or the top-level one; 1 when there was one to call */
static int set_int_like(const char *path, int32_t v, uint64_t s, uint64_t top, uint64_t top_at) {
    Place p;
    void *data = NULL;
    if (!resolve(path, &p, &data)) {
        return 0;
    }
    const SetIntFn entry_set = (SetIntFn)fn(s);
    const SetIntTopAtFn at_set = (SetIntTopAtFn)fn(top_at);
    const SetIntTopFn top_set = (SetIntTopFn)fn(top);
    if (!p.top && entry_set) {
        entry_set(data, v, &p.e, p.hash);
    } else if (p.top && p.index >= 0 && at_set) {
        at_set(data, v, p.hash, p.index);
    } else if (p.top && p.index < 0 && top_set) {
        top_set(data, v, p.hash);
    } else {
        return 0;
    }
    return 1;
}

int sdk_gd_set_int(const char *path, int value) {
    return set_int_like(path, value, at.set_int, at.set_top_int, at.set_top_int_at);
}

int sdk_gd_set_bool(const char *path, int value) {
    return set_int_like(path, value != 0, at.set_bool, at.set_top_bool, 0);
}

int sdk_gd_set_enum(const char *path, const char *member) {
    char check[SDK_NAME];
    const uint32_t h = member ? sdk_murmur3(member) : 0;
    return h && gd_enum_member(0, h, check, sizeof check)
        && set_int_like(path, (int32_t)h, at.set_enum, at.set_top_enum, 0);
}

int sdk_gd_set_float(const char *path, float value) {
    Place p;
    void *data = NULL;
    if (!resolve(path, &p, &data) || (p.top && p.index >= 0)) {
        return 0;
    }
    const SetFloatFn entry_set = (SetFloatFn)fn(at.set_float);
    const SetFloatTopFn top_set = (SetFloatTopFn)fn(at.set_top_float);
    if (!p.top && entry_set) {
        entry_set(data, &p.e, p.hash, value);
    } else if (p.top && top_set) {
        top_set(data, p.hash, value);
    } else {
        return 0;
    }
    return 1;
}

int sdk_gd_set_string(const char *path, const char *value) {
    Place p;
    void *data = NULL;
    const char *v = value ? value : "";
    if (strlen(v) >= SDK_NAME || !resolve(path, &p, &data) || (p.top && p.index >= 0)) {
        return 0;
    }
    const SetPtrFn entry_set = (SetPtrFn)fn(at.set_string);
    const SetPtrTopFn top_set = (SetPtrTopFn)fn(at.set_top_string);
    if (!p.top && entry_set) {
        entry_set(data, (const void *)&v, &p.e, p.hash);
    } else if (p.top && top_set) {
        top_set(data, (const void *)&v, p.hash);
    } else {
        return 0;
    }
    return 1;
}

uint64_t gd_record(const char *path) {
    Place p;
    void *data = NULL;
    return resolve(path, &p, &data) && !p.top ? p.e.record : 0;
}
