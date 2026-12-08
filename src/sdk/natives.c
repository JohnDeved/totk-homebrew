/* The natives (natives.def), most of them the game's own nodes run through the invoker (nodes.c): the pouch, game data
   by full name, the player. */
#include "sdk_int.h"

#include <limits.h>
#include <string.h>

enum {
    ACTOR_NAME = 0x18,  /* an actor's name (a const char *) */
    INDEX = 0x38,       /* the actor manager's name index (a tree) */
    INDEX_HASH = 0x18,  /* an index node's name hash */
    INDEX_ACTOR = 0x20, /* its actor */
    INDEX_DEPTH = 64,
    BOOL_A = 2, /* a bool output's presets: the game writes 0 or 1 over them */
    BOOL_B = 3,
};

static uint64_t actor_mgr;                       /* main+ of **this */
static uint32_t (*name_hash)(const char *, int); /* the game's string hash */

void natives_init(const HBHost *h) {
    actor_mgr = h->sym("g_actor_mgr");
    const uint64_t hash = h->sym("name_hash");
    name_hash = hash ? (uint32_t (*)(const char *, int))(uintptr_t)AT(h, hash) : NULL;
}

static uint64_t read64(uint64_t a) {
    uint64_t v = 0;
    return a && host->read(a, &v, 8) ? v : 0;
}

static uint32_t read32(uint64_t a) {
    uint32_t v = 0;
    return a && host->read(a, &v, 4) ? v : 0;
}

static Call *started(const char *node, const char *param, const char *value) {
    Call *k = call_begin(node);
    if (k && param && !call_set_string(k, param, value ? value : "")) {
        call_end(k);
        return NULL;
    }
    return k;
}

int sdk_node_run(const char *name, const char *args, uint64_t owner, char *out) {
    return node_run_text(name, args, owner, out, SDK_TEXT, 0);
}

int sdk_pouch_count(const char *item) {
    Call *k = started("QueryGetPouchContentNumByActorName", "ActorName", item);
    int n = 0;
    if (!k || !call_run(k, 0) || !call_get_int(k, "Num", &n)) {
        n = 0;
    }
    call_end(k);
    return n;
}

int sdk_pouch_add(const char *item, int n) {
    Call *k = started("OneShotAddOrRemovePouchContent", "Actor", item);
    const int ok = k && call_set_int(k, "Num", n) && call_set_string(k, "Reason", "Script") && call_run(k, 0);
    call_end(k);
    return ok;
}

/* QueryGetNonStructGameData<type> run with its Value preset (the game writes it only for a name it has): NULL when it
   did not run */
static Call *gd_query(const char *type, const char *name, int preset_int, float preset_float) {
    char node[64];
    snprintf(node, sizeof node, "QueryGetNonStructGameData%s", type);
    Call *k = started(node, "GameDataFullName", name);
    const int preset =
        strcmp(type, "Float") == 0 ? call_set_float(k, "Value", preset_float) : call_set_int(k, "Value", preset_int);
    if (k && (!preset || !call_run(k, 0))) {
        call_end(k);
        return NULL;
    }
    return k;
}

/* an int or bool game data value: the same from two runs with different presets (else the name is not the game's) */
static int gd_get_whole(const char *type, const char *name, int a, int b, int *value) {
    Call *x = gd_query(type, name, a, 0);
    Call *y = gd_query(type, name, b, 0);
    int va = 0;
    int vb = 0;
    const int ok = x && y && call_get_int(x, "Value", &va) && call_get_int(y, "Value", &vb) && va == vb;
    call_end(x);
    call_end(y);
    if (ok) {
        *value = va;
    }
    return ok;
}

/* OneShotSetNonStructGameData<type> with its Value set by `set` */
static Call *gd_setter(const char *type, const char *name) {
    char node[64];
    snprintf(node, sizeof node, "OneShotSetNonStructGameData%s", type);
    return started(node, "GameDataFullName", name);
}

int sdk_gd_get_int(const char *name, int *value) {
    return gd_get_whole("Int", name, INT_MIN, INT_MAX, value);
}

int sdk_gd_set_int(const char *name, int value) {
    Call *k = gd_setter("Int", name);
    const int ok = k && call_set_int(k, "Value", value) && call_run(k, 0);
    call_end(k);
    return ok;
}

int sdk_gd_get_bool(const char *name, int *value) {
    return gd_get_whole("Bool", name, BOOL_A, BOOL_B, value);
}

int sdk_gd_set_bool(const char *name, int value) {
    Call *k = gd_setter("Bool", name);
    const int ok = k && call_set_int(k, "Value", value != 0) && call_run(k, 0);
    call_end(k);
    return ok;
}

int sdk_gd_get_float(const char *name, float *value) {
    Call *x = gd_query("Float", name, 0, -1e30F);
    Call *y = gd_query("Float", name, 0, 1e30F);
    float va = 0;
    float vb = 0;
    const int ok = x && y && call_get_float(x, "Value", &va) && call_get_float(y, "Value", &vb)
                && va == vb; /* the presets are far from each other */
    call_end(x);
    call_end(y);
    if (ok) {
        *value = va;
    }
    return ok;
}

int sdk_gd_set_float(const char *name, float value) {
    Call *k = gd_setter("Float", name);
    const int ok = k && call_set_float(k, "Value", value) && call_run(k, 0);
    call_end(k);
    return ok;
}

uint64_t sdk_player_actor(void) {
    return sdk_actor_find("Player");
}

int sdk_player_pos(float *xyz) {
    Call *k = started("QueryGetResidentPlayerPos", NULL, NULL);
    int valid = 0;
    const int ok = k && call_run(k, 0) && call_get_int(k, "IsValid", &valid) && valid && call_get_vec3(k, "Pos", xyz);
    call_end(k);
    return ok;
}

int sdk_actor_name(uint64_t actor, char *out) {
    uint64_t at = 0;
    out[0] = 0;
    if (!actor || !host->read(actor + ACTOR_NAME, &at, 8) || !at || !host->read(at, out, SDK_NAME - 1)) {
        out[0] = 0;
        return 0;
    }
    out[SDK_NAME - 1] = 0;
    return out[0] != 0;
}

/* the actor manager's name index walked (read only, fault-safe: an actor made meanwhile on another thread is missed at
   worst); the actor found is checked by its name */
uint64_t sdk_actor_find(const char *name) {
    const uint64_t mgr = actor_mgr ? read64(read64(AT(host, actor_mgr))) : 0;
    if (!mgr || !name_hash || !name) {
        return 0;
    }
    const uint32_t want = name_hash(name, 0);
    uint64_t node = read64(mgr + INDEX);
    for (int depth = 0; node && depth < INDEX_DEPTH; depth++) {
        const uint32_t h = read32(node + INDEX_HASH);
        if (h == want) {
            const uint64_t actor = read64(node + INDEX_ACTOR);
            char got[SDK_NAME];
            return sdk_actor_name(actor, got) && strcmp(got, name) == 0 ? actor : 0;
        }
        node = read64(node + (h < want ? 8 : 0));
    }
    return 0;
}
