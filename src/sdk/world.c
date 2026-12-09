/* The natives on the game's own functions (tools/names.txt): the pouch's items (game data paths, gamedata.c) and its
   calls, the player's equipment, an actor's position, spawning actors, localized text. */
#include "sdk_int.h"

#include <string.h>

enum {
    CREATE_ARG = 0x98,   /* actor_request_create's argument block */
    CREATE_ROT = 0xc,    /* Matrix33f, row-major */
    CREATE_SCALE = 0x30, /* float[3] */
    CREATE_LABEL = 0x40, /* const char * */
    CREATE_FLAG = 0x48,  /* u8 (callers: 1) */
    CREATE_FLAGS = 0x4c, /* u8[4] (callers: 1) */
    CREATE_VALID = 0x90, /* which of position, rotation, scale it has */
    CREATE_HAS_ALL = 7,  /* 1 position, 2 rotation, 4 scale */
    PRIORITY = 1,        /* the queue most callers use */
    TAG = 0x0e,          /* a message's tag: TAG, group, type, size, size bytes */
    TAG_END = 0x0f,      /* a tag's end: TAG_END, group, type */
    TAG_UNITS = 4,
    TAG_END_UNITS = 3,
    MSG_UNITS = 2048, /* a message's UTF-16 units read at most */
    PATH = 128,
};

typedef uint64_t (*CursorFn)(void *mgr, int *category, int *index);
typedef uint64_t (*UseFn)(void *mgr, int index, int category);
typedef int (*CanRemoveFn)(void *mgr, const char **name, int n, int, int);
typedef void (*RemoveFn)(void *mgr, const char **name, int n, int, int reason, int);
typedef void (*DestroyFn)(void *mgr, uint32_t category, int index);
typedef uint64_t (*MsgFn)(void *out, const char **file, const char **label);
/* AAPCS64's stack arguments are 8-byte slots: every argument as 64 bits */
typedef uint64_t (*CreateFn)(
    uint64_t creator,
    const char **name,
    void *arg,
    void **handle,
    uint64_t priority,
    uint64_t res,
    uint64_t info,
    uint64_t x7,
    uint64_t flag,
    uint32_t *err,
    void **res_out
);

typedef struct {
    uint64_t text; /* const char16_t * into the loaded message file */
    uint32_t len;  /* its units (the game's own "not found" texts: with their NUL) */
    uint32_t pad;
    int64_t attr;
} MsgText;

static struct {
    uint64_t pouch_mgr, cursor, use, can_remove, remove, destroy, msg, creator, create;
} at;

void world_init(const HBHost *h) {
    at.pouch_mgr = h->sym("g_pouch_mgr");
    at.cursor = h->sym("pouch_cursor_item");
    at.use = h->sym("pouch_use");
    at.can_remove = h->sym("pouch_can_remove_by_name");
    at.remove = h->sym("pouch_remove_by_name");
    at.destroy = h->sym("pouch_destroy_attachment");
    at.msg = h->sym("msg_get");
    at.creator = h->sym("g_actor_creator");
    at.create = h->sym("actor_request_create");
}

static uintptr_t fn(uint64_t off) {
    return off ? (uintptr_t)AT(host, off) : 0;
}

static void *pouch_mgr(void) {
    return at.pouch_mgr ? (void *)(uintptr_t)game_u64(host, game_u64(host, AT(host, at.pouch_mgr))) : NULL;
}

/* "Pouch.<Category>.Content" (out PATH bytes): 1, or 0 for a category the enums do not name */
static int content_path(int category, char *out) {
    char cat[SDK_NAME];
    if (!sdk_enums_name("PouchCategory", category, cat)) {
        return 0;
    }
    snprintf(out, PATH, "Pouch.%s.Content", cat);
    return 1;
}

/* one item's line: "index name count [effect value]" (count: StockNum, or Life): its length, 0 for an empty place */
static size_t item_line(const char *content, int i, char *out, size_t n) {
    char path[PATH * 2];
    char name[SDK_NAME];
    char effect[SDK_NAME];
    int count = 0;
    int value = 0;
    snprintf(path, sizeof path, "%s[%d].Name", content, i);
    if (!sdk_gd_get_string(path, name) || !name[0]) {
        return 0;
    }
    snprintf(path, sizeof path, "%s[%d].StockNum", content, i);
    if (!sdk_gd_get_int(path, &count)) {
        snprintf(path, sizeof path, "%s[%d].Life", content, i);
        (void)sdk_gd_get_int(path, &count);
    }
    snprintf(path, sizeof path, "%s[%d].Effect.Type", content, i);
    const int has_effect = sdk_gd_get_enum(path, effect) && strcmp(effect, "None") != 0;
    snprintf(path, sizeof path, "%s[%d].Effect.Value", content, i);
    if (has_effect && sdk_gd_get_int(path, &value)) {
        return (size_t)snprintf(out, n, "%d %s %d %s %d\n", i, name, count, effect, value);
    }
    return (size_t)snprintf(out, n, "%d %s %d\n", i, name, count);
}

int sdk_pouch_list(int category, char *out) {
    char content[PATH];
    out[0] = 0;
    if (!content_path(category, content)) {
        return 0;
    }
    const int size = sdk_gd_size(content);
    size_t used = 0;
    int count = 0;
    for (int i = 0; i < size && used < SDK_TEXT; i++) {
        const size_t len = item_line(content, i, out + used, SDK_TEXT - used);
        used += len;
        count += len > 0;
    }
    return count;
}

int sdk_pouch_equipped(int category) {
    char cat[SDK_NAME];
    char path[PATH];
    int index = -1;
    if (!sdk_enums_name("PouchCategory", category, cat)) {
        return -1;
    }
    snprintf(path, sizeof path, "Pouch.%s.EquipIndex", cat);
    return sdk_gd_get_int(path, &index) ? index : -1;
}

int sdk_pouch_use(int category, int index) {
    void *mgr = pouch_mgr();
    const UseFn use = (UseFn)fn(at.use);
    if (!mgr || !use || index < 0) {
        return 0;
    }
    (void)use(mgr, index, category);
    return 1;
}

int sdk_pouch_remove(const char *item, int n, int reason) {
    void *mgr = pouch_mgr();
    const CanRemoveFn can = (CanRemoveFn)fn(at.can_remove);
    const RemoveFn remove = (RemoveFn)fn(at.remove);
    if (!mgr || !can || !remove || !item || n <= 0 || !can(mgr, &item, n, 0, 1)) {
        return 0;
    }
    remove(mgr, &item, n, 1, reason, 0);
    return 1;
}

int sdk_pouch_destroy_attachment(int category, int index) {
    void *mgr = pouch_mgr();
    const DestroyFn destroy = (DestroyFn)fn(at.destroy);
    if (!mgr || !destroy || index < 0) {
        return 0;
    }
    destroy(mgr, (uint32_t)category, index);
    return 1;
}

int sdk_pouch_cursor(char *out) {
    void *mgr = pouch_mgr();
    const CursorFn cursor = (CursorFn)fn(at.cursor);
    int category = -1;
    int index = -1;
    char cat[SDK_NAME];
    out[0] = 0;
    if (!mgr || !cursor) {
        return 0;
    }
    (void)cursor(mgr, &category, &index);
    if (index < 0 || !sdk_enums_name("PouchCategory", category, cat)) {
        return 0;
    }
    snprintf(out, SDK_NAME, "%s %d", cat, index);
    return 1;
}

uint64_t sdk_player_equipped(int slot) {
    const uint64_t player = sdk_player_actor();
    return player ? game_equipped(host, game_equip_user(host, player), (enum DynamicEquipmentSlot)slot) : 0;
}

int sdk_actor_pos(uint64_t actor, float *xyz) {
    Call *k = actor ? call_begin("QueryActorGetPosition") : NULL;
    const int ok = k && call_run(k, actor) && call_get_vec3(k, "Position", xyz);
    call_end(k);
    return ok;
}

int sdk_actor_spawn(const char *name, const float *xyz) {
    uint8_t arg[CREATE_ARG] = {0};
    const float rot[9] = {1, 0, 0, 0, 1, 0, 0, 0, 1};
    const float scale[3] = {1, 1, 1};
    const uint64_t label = (uint64_t)(uintptr_t)""; /* const char *: none */
    const uint32_t valid = CREATE_HAS_ALL;
    uint32_t err = 0;
    const CreateFn create = (CreateFn)fn(at.create);
    const uint64_t creator = at.creator ? game_u64(host, AT(host, at.creator)) : 0;
    if (!create || !creator || !name || !name[0] || !sdk_player_actor()) {
        return 0;
    }
    memcpy(arg, xyz, 12);
    memcpy(arg + CREATE_ROT, rot, sizeof rot);
    memcpy(arg + CREATE_SCALE, scale, sizeof scale);
    memcpy(arg + CREATE_LABEL, &label, 8);
    arg[CREATE_FLAG] = 1;
    memset(arg + CREATE_FLAGS, 1, 4);
    memcpy(arg + CREATE_VALID, &valid, 4);
    const uint64_t ok = create(creator, &name, arg, NULL, PRIORITY, 0, 0, 0, 0, &err, NULL);
    if (!(ok & 1)) {
        host->log("sdk: actor.spawn %s: the game said no (%u)", name, err);
    }
    return (int)(ok & 1);
}

/* a code point as UTF-8 into out (4 bytes free): its length */
static size_t put_utf8(uint32_t c, char *out) {
    if (c < 0x80) {
        out[0] = (char)c;
        return 1;
    }
    if (c < 0x800) {
        out[0] = (char)(0xc0 | (c >> 6));
        out[1] = (char)(0x80 | (c & 0x3f));
        return 2;
    }
    if (c < 0x10000) {
        out[0] = (char)(0xe0 | (c >> 12));
        out[1] = (char)(0x80 | ((c >> 6) & 0x3f));
        out[2] = (char)(0x80 | (c & 0x3f));
        return 3;
    }
    out[0] = (char)(0xf0 | (c >> 18));
    out[1] = (char)(0x80 | ((c >> 12) & 0x3f));
    out[2] = (char)(0x80 | ((c >> 6) & 0x3f));
    out[3] = (char)(0x80 | (c & 0x3f));
    return 4;
}

/* the units a tag at s[i] takes (0: not a tag) */
static size_t tag_units(const uint16_t *s, size_t i, size_t n) {
    if (s[i] == TAG) {
        return TAG_UNITS + (i + 3 < n ? (s[i + 3] + 1U) / 2U : 0);
    }
    return s[i] == TAG_END ? TAG_END_UNITS : 0;
}

/* UTF-16 (n units) into UTF-8 without the message's tags: its length */
static size_t utf8_untagged(const uint16_t *s, size_t n, char *out, size_t size) {
    size_t used = 0;
    for (size_t i = 0; i < n && s[i] && used + 4 < size;) {
        const size_t tag = tag_units(s, i, n);
        if (tag) {
            i += tag;
            continue;
        }
        uint32_t c = s[i++];
        const int pair = c >= 0xd800 && c < 0xdc00 && i < n && s[i] >= 0xdc00 && s[i] < 0xe000;
        if (pair) {
            c = 0x10000 + ((c - 0xd800) << 10) + (s[i++] - 0xdc00U);
        }
        used += put_utf8(c, out + used);
    }
    out[used] = 0;
    return used;
}

int sdk_msg_text(const char *file, const char *label, char *out) {
    static uint16_t units[MSG_UNITS];
    MsgText o = {0, 0, 0, -1};
    const MsgFn get = (MsgFn)fn(at.msg);
    out[0] = 0;
    if (!get || !file || !label || !(get(&o, &file, &label) & 1) || !o.text || o.len < 1) {
        return 0;
    }
    const size_t n = o.len < MSG_UNITS ? o.len : MSG_UNITS; /* its units (a NUL ends it too) */
    if (!host->read(o.text, units, n * 2)) {
        return 0;
    }
    (void)utf8_untagged(units, n, out, SDK_TEXT);
    return 1;
}
