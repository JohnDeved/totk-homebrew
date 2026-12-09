/* The natives (natives.def), most of them the game's own nodes run through the invoker (nodes.c): the pouch, the
   player, actors. Game data: gamedata.c; enums: enums.c. */
#include "sdk_int.h"

#include <string.h>

enum {
    INDEX_DEPTH = 64,
};

static uint64_t actor_mgr;                       /* main+ of **this */
static uint32_t (*name_hash)(const char *, int); /* the game's string hash */

void natives_init(const HBHost *h) {
    actor_mgr = h->sym("g_actor_mgr");

    const uint64_t hash = h->sym("name_hash");
    name_hash = hash ? (uint32_t (*)(const char *, int))(uintptr_t)AT(h, hash) : NULL;
}

static uint64_t read64(uint64_t a) {
    return game_u64(host, a);
}

static uint32_t read32(uint64_t a) {
    return game_u32(host, a);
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

int sdk_node_start(const char *name, const char *args, uint64_t owner) {
    return node_start(name, args, owner, 0);
}

int sdk_node_state(int id, char *out) {
    return node_state(id, out, SDK_TEXT);
}

int sdk_node_stop(int id) {
    return node_stop(id);
}

/* the game's own node: it sees a change made this frame (pouch_count_by_name only once the game data commits it) */
int sdk_pouch_count(const char *item) {
    Call *k = started("QueryGetPouchContentNumByActorName", "ActorName", item);
    int n = 0;
    if (!k || !call_run(k, 0) || !call_get_int(k, "Num", &n)) {
        n = 0;
    }
    call_end(k);
    return n;
}

int sdk_gd_hash(const char *name) {
    return name ? (int)sdk_murmur3(name) : 0;
}

int sdk_pouch_add(const char *item, int n) {
    Call *k = started("OneShotAddOrRemovePouchContent", "Actor", item);
    const int ok = k && call_set_int(k, "Num", n) && call_set_string(k, "Reason", "Script") && call_run(k, 0);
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
    out[0] = 0;
    if (actor) {
        game_actor_name(host, actor, out, SDK_NAME);
    }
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
    uint64_t node = read64(mgr + ACTOR_MGR_INDEX);
    for (int depth = 0; node && depth < INDEX_DEPTH; depth++) {
        const uint32_t h = read32(node + INDEX_NODE_HASH);
        if (h == want) {
            const uint64_t actor = read64(node + INDEX_NODE_ACTOR);
            char got[SDK_NAME];
            return sdk_actor_name(actor, got) && strcmp(got, name) == 0 ? actor : 0;
        }
        node = read64(node + (h < want ? INDEX_NODE_RIGHT : INDEX_NODE_LEFT));
    }
    return 0;
}
