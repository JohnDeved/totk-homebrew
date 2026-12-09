/* Game data fields answered by the SDK instead of the game. The SDK replaces the game data getters once (int, int2,
   bool, bool2, float, enum, the item name and string2 getters, a struct's field), each optional: a getter asks the
   fields table first, and the game's own getter answers the rest. A field there is a library's (the "gdfields" surface:
   its fn answers) or a fake's (gd.fake: a value kept here; no library's or script's code on the getters' hot path).
   Matched by the entry's record (0: any), its index (-1: any) and the field's hash. The table is kept across the SDK's
   reloads; the getters read it without a lock (a slot is marked used last), changes take the lock. */
#include "sdk_int.h"

#include <os/lock.h>
#include <stdlib.h>
#include <string.h>

enum {
    FIELDS = 32,
    GETTERS = 9,
};

typedef struct {
    _Atomic int used;
    int kind;
    uint64_t record;
    int32_t index;
    uint32_t hash;
    GDAnswerFn fn;       /* a library's; NULL: a fake's value */
    uint32_t bits;       /* the value: an int's, a bool's, an enum member's hash, a float's bits */
    char text[SDK_NAME]; /* a string's (its pointer handed to the game) */
} Field;

typedef struct {
    os_unfair_lock lock;
    _Atomic int count[GD_FIELD_KINDS];
    Field f[FIELDS];
} Fields;

static Fields *fields;
static GDGetFn original[GETTERS]; /* the game's getters (or the next library's), by the replacements below */

/* ---- answering ---- */
static int put_value(const Field *f, void *out) {
    switch (f->kind) {
        case GD_FIELD_BOOL:
            *(uint8_t *)out = f->bits != 0;
            return 1;
        case GD_FIELD_STRING: {
            const char *text = f->text;
            memcpy(out, (const void *)&text, sizeof text);
            return 1;
        }
        case GD_FIELD_STRUCT:
            return 0;
        default: /* an int, a float's bits, an enum member's hash: four bytes */
            memcpy(out, &f->bits, 4);
            return 1;
    }
}

static int matches(const Field *f, int kind, const GDEntry *e, uint32_t hash) {
    return f->kind == kind && f->hash == hash && (!f->record || f->record == e->record)
        && (f->index < 0 || (uint32_t)f->index == e->index);
}

/* a field of this kind answered from the table into out: 1, or 0 for the game's own */
static int answered(int kind, const GDEntry *e, uint32_t hash, void *out) {
    if (!fields || !e || !atomic_load_explicit(&fields->count[kind], memory_order_relaxed)) {
        return 0;
    }
    for (int i = 0; i < FIELDS; i++) {
        const Field *f = &fields->f[i];
        if (atomic_load_explicit(&f->used, memory_order_acquire) && matches(f, kind, e, hash)
            && (f->fn ? f->fn(e, hash, out) : put_value(f, out))) {
            return 1;
        }
    }
    return 0;
}

#define REPLACED(name, kind, slot)                                                    \
    static uint64_t name(void *data, void *out, const GDEntry *e, uint32_t hash) {    \
        return answered(kind, e, hash, out) ? 1 : original[slot](data, out, e, hash); \
    }

REPLACED(my_int, GD_FIELD_INT, 0)
REPLACED(my_int2, GD_FIELD_INT, 1)
REPLACED(my_bool, GD_FIELD_BOOL, 2)
REPLACED(my_bool2, GD_FIELD_BOOL, 3)
REPLACED(my_float, GD_FIELD_FLOAT, 4)
REPLACED(my_enum, GD_FIELD_ENUM, 5)
REPLACED(my_name, GD_FIELD_STRING, 6)
REPLACED(my_string2, GD_FIELD_STRING, 7)
REPLACED(my_struct, GD_FIELD_STRUCT, 8)
#undef REPLACED

/* ---- the table ---- */
static Field *find_locked(uint64_t record, int index, uint32_t hash, int kind) {
    for (int i = 0; i < FIELDS; i++) {
        Field *f = &fields->f[i];
        if (atomic_load(&f->used) && f->kind == kind && f->record == record && f->index == index && f->hash == hash) {
            return f;
        }
    }
    return NULL;
}

static Field *free_locked(void) {
    for (int i = 0; i < FIELDS; i++) {
        if (!atomic_load(&fields->f[i].used)) {
            return &fields->f[i];
        }
    }
    return NULL;
}

/* f's slot set to with (the getters pass it by meanwhile), the lock held */
static void set_locked(Field *f, const Field *with) {
    atomic_store(&f->used, 0);
    f->kind = with->kind;
    f->record = with->record;
    f->index = with->index;
    f->hash = with->hash;
    f->fn = with->fn;
    f->bits = with->bits;
    snprintf(f->text, sizeof f->text, "%s", with->text);
    atomic_store_explicit(&f->used, 1, memory_order_release);
}

/* a field put in the table (the same one replaced): 1, or 0 when it is full */
static int put(const Field *with) {
    Fields *t = fields;
    if (!t || with->kind < 0 || with->kind >= GD_FIELD_KINDS) {
        return 0;
    }
    os_unfair_lock_lock(&t->lock);
    Field *same = find_locked(with->record, with->index, with->hash, with->kind);
    Field *f = same ? same : free_locked();
    if (f) {
        set_locked(f, with);
    }
    if (f && !same) {
        atomic_fetch_add(&t->count[with->kind], 1);
    }
    os_unfair_lock_unlock(&t->lock);
    return f != NULL;
}

static int take_out(uint64_t record, int index, uint32_t hash, int kind) {
    if (!fields || kind < 0 || kind >= GD_FIELD_KINDS) {
        return 0;
    }
    os_unfair_lock_lock(&fields->lock);
    Field *f = find_locked(record, index, hash, kind);
    if (f) {
        atomic_store(&f->used, 0); /* its text stays as it was: the game may still hold the pointer */
        atomic_fetch_sub(&fields->count[kind], 1);
    }
    os_unfair_lock_unlock(&fields->lock);
    return f != NULL;
}

/* ---- the surface ---- */
static int add_field(uint64_t record, int index, uint32_t hash, int kind, GDAnswerFn fn) {
    const Field f = {0, kind, record, index < 0 ? -1 : index, hash, fn, 0, ""};
    return fn && put(&f);
}

static const GDFields TABLE = {add_field, take_out};

/* ---- gd.fake ---- */
/* a fake's value from text, for its kind: 1, or 0 when the text is not one of that kind */
static int parse_value(const char *value, Field *f) {
    char *end = NULL;
    char member[SDK_NAME];
    switch (f->kind) {
        case GD_FIELD_FLOAT: {
            const float v = strtof(value, &end);
            memcpy(&f->bits, &v, 4);
            return end != value && !*end;
        }
        case GD_FIELD_BOOL:
            f->bits = strcmp(value, "true") == 0 || strtol(value, NULL, 10) != 0;
            return 1;
        case GD_FIELD_ENUM:
            f->bits = sdk_murmur3(value);
            return gd_enum_member(0, f->bits, member, sizeof member);
        case GD_FIELD_STRING:
            snprintf(f->text, sizeof f->text, "%s", value);
            return strlen(value) < sizeof f->text;
        default:
            f->bits = (uint32_t)(int32_t)strtol(value, &end, 10);
            return end != value && !*end;
    }
}

/* a struct field's kind, asked of the game's own getters (int, float, bool, enum, string), and its value from text into
   f: 1, or 0 when none of them has the field or the text is not of its kind */
static int fake_value(void *data, const GDEntry *e, uint32_t hash, const char *value, Field *f) {
    uint64_t any = 0;
    const int kinds[] = {GD_FIELD_INT, GD_FIELD_FLOAT, GD_FIELD_BOOL, GD_FIELD_ENUM, GD_FIELD_STRING};
    const int slots[] = {0, 4, 2, 5, 6};
    for (size_t k = 0; k < sizeof kinds / sizeof kinds[0]; k++) {
        if (original[slots[k]] && (original[slots[k]](data, &any, e, hash) & 1)) {
            f->kind = kinds[k];
            return parse_value(value, f);
        }
    }
    return 0;
}

int sdk_gd_fake(const char *path, const char *value) {
    void *data = NULL;
    Field f = {0, 0, 0, 0, 0, NULL, 0, ""};
    GDEntry e;
    uint32_t hash = 0;
    if (!value || !gd_field(path, &data, &e, &hash) || !fake_value(data, &e, hash, value, &f)) {
        return 0;
    }
    f.record = e.record;
    f.index = (int32_t)e.index;
    f.hash = hash;
    return put(&f);
}

int sdk_gd_unfake(const char *path) {
    void *data = NULL;
    GDEntry e;
    uint32_t hash = 0;
    if (!gd_field(path, &data, &e, &hash)) {
        return 0;
    }
    for (int kind = 0; kind < GD_FIELD_KINDS; kind++) {
        if (take_out(e.record, (int)e.index, hash, kind)) {
            return 1;
        }
    }
    return 0;
}

/* ---- the replacements (each optional: a missing getter leaves its kind to the game) ---- */
static const ZNSite SITES[] = {
    ZN_REPLACE("game_data_int", my_int, &original[0], ZN_OPTIONAL),
    ZN_REPLACE("game_data_int2", my_int2, &original[1], ZN_OPTIONAL),
    ZN_REPLACE("game_data_bool", my_bool, &original[2], ZN_OPTIONAL),
    ZN_REPLACE("game_data_bool2", my_bool2, &original[3], ZN_OPTIONAL),
    ZN_REPLACE("game_data_float", my_float, &original[4], ZN_OPTIONAL),
    ZN_REPLACE("game_data_enum", my_enum, &original[5], ZN_OPTIONAL),
    ZN_REPLACE("game_data_item_name", my_name, &original[6], ZN_OPTIONAL),
    ZN_REPLACE("game_data_string2", my_string2, &original[7], ZN_OPTIONAL),
    ZN_REPLACE("game_data_struct_field", my_struct, &original[8], ZN_OPTIONAL),
};

/* tools/zn fields: the table */
static int answer_fields(const char *line, char *out, size_t n) {
    (void)line;
    size_t used = (size_t)snprintf(out, n, "game data fields answered\n");
    for (int i = 0; i < FIELDS && used < n; i++) {
        const Field *f = &fields->f[i];
        if (atomic_load(&f->used)) {
            used += (size_t)snprintf(
                out + used,
                n - used,
                "kind %d record %#llx index %d hash %#x: %s\n",
                f->kind,
                (unsigned long long)f->record,
                f->index,
                f->hash,
                f->fn ? "a library's" : "a fake"
            );
        }
    }
    return 1;
}

int fields_init(const ZNHost *h) {
    fields = h->keep("sdk.fields", sizeof *fields);
    h->on_request("fields", answer_fields);
    return fields && ZN_SITES(SITES) && h->provide("gdfields", GDFIELDS_VERSION, &TABLE, sizeof TABLE);
}
