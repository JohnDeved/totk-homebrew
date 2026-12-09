/* A save's load followed to the point where it is applied and the player is in the world: "game_loaded" (the slot, an
   int), once per load. The load starts when the game reads a slot's progress.sav (store.c: the store read,
   store_loaded). Measured on 1.4.3 (a load from the title screen): the player's actor is there already; the pouch reads
   empty on that frame and holds the slot's items on the next; the player stands at (0, -0.15, 0) through the loading
   screen and is put at the save's place about 4.6 s later, the game running on at full speed. So the load is done once,
   after its last read, the pouch has read the same for ten frames in a row and the player has been in its place for
   ten (in its place: off the origin, after it was at the origin or moved from where it stood at the read); after
   PLACE_NS the pouch alone (a pouch with nothing in it: after EMPTY_NS). Until then pouch.c reads and moves nothing and
   tag_set refuses; then the slot's tags are put back and game_loaded tells the mods. */
#include "sdk_int.h"

#include <math.h>
#include <stdatomic.h>
#include <stdio.h>
#include <string.h>

enum {
    STEADY_FRAMES = 10, /* frames in a row with the pouch the same */
    MATERIALS = GD_SIZE_POUCH_MATERIAL_CONTENT,
};

static const uint64_t PLACE_NS =
    ZN_S(20);                             /* the player not seen put in its place: done on the pouch alone after this */
static const uint64_t EMPTY_NS = ZN_S(5); /* an empty pouch taken as the slot's after this */

static _Atomic int loading = -1;        /* the slot being loaded, -1 none */
static _Atomic int restarted;           /* a read since the frame last looked */
static uint64_t started_ns, last_print; /* the main thread's, as the rest */
static int steady, placed, left;        /* frames with the pouch the same, with the player in its place; left: it
                                           was at the origin or moved since the read */
static float read_at[3];                /* where the player stood at the read */

void loads_started(int slot) {
    pouch_load_started();
    atomic_store(&loading, slot);
    atomic_store(&restarted, 1);
}

int sdk_loading(void) {
    return atomic_load(&loading) >= 0;
}

static uint64_t fnv(uint64_t h, const void *data, size_t n) {
    const uint8_t *p = data;
    for (size_t i = 0; i < n; i++) {
        h = (h ^ p[i]) * 0x100000001b3ULL;
    }
    return h;
}

/* the pouch in a number: its bows (names and lives), the equipped one, how many materials; *items how many in all */
static uint64_t pouch_print(int *items) {
    uint64_t h = 0xcbf29ce484222325ULL;
    char name[SDK_NAME];
    char effect[SDK_NAME];
    int life = 0;
    int value = 0;
    int bows = 0;
    while (bows < GD_SIZE_POUCH_BOW_CONTENT && sdk_pouch_item(POUCH_CATEGORY_BOW, bows, name, &life, effect, &value)) {
        h = fnv(fnv(h, name, strlen(name)), &life, sizeof life);
        bows++;
    }
    int materials = 0;
    char path[SDK_PATH];
    for (; materials < MATERIALS; materials++) {
        snprintf(path, sizeof path, "Pouch.Material.Content[%d].Name", materials);
        if (!sdk_gd_get_string(path, name) || !name[0]) {
            break;
        }
    }
    const int equip = sdk_pouch_equipped(POUCH_CATEGORY_BOW);
    h = fnv(fnv(h, &equip, sizeof equip), &materials, sizeof materials);
    *items = bows + materials;
    return h;
}

/* the player's place now: 1 when it is known (out: x, y, z) */
static int player_at(float *out) {
    return sdk_player_now() && sdk_player_pos(out);
}

/* the player put in its place this frame: off the origin, after the origin or a move since the read */
static int in_place(void) {
    float at[3];
    if (!player_at(at)) {
        return 0;
    }
    const int origin = fabsf(at[0]) + fabsf(at[2]) < 1.0F;
    const int moved = fabsf(at[0] - read_at[0]) + fabsf(at[2] - read_at[2]) > 1.0F;
    left |= origin || moved;
    return left && !origin;
}

static void restart(uint64_t now) {
    started_ns = now;
    last_print = 0;
    steady = placed = left = 0;
    if (!player_at(read_at)) {
        read_at[0] = read_at[1] = read_at[2] = 0;
        left = 1; /* no player yet: wherever it is put is its place */
    }
}

/* this frame's look: 1 when the load is done (the pouch the same and the player in its place, ten frames each); *items
   the pouch's bows and materials */
static int loaded_now(uint64_t since, int *items) {
    const uint64_t print = sdk_player_now() && sdk_gd_size("Pouch.Bow.Content") > 0 ? pouch_print(items) : 0;
    steady = print && print == last_print ? steady + 1 : 0;
    last_print = print;
    placed = in_place() ? placed + 1 : 0;
    return steady >= STEADY_FRAMES && (placed >= STEADY_FRAMES || since > PLACE_NS) && (*items || since > EMPTY_NS);
}

void loads_frame(void) {
    const int slot = atomic_load(&loading);
    if (slot < 0) {
        return;
    }
    const uint64_t now = zn_now_ns();
    if (atomic_exchange(&restarted, 0)) {
        restart(now);
    }
    int items = 0;
    const int done = loaded_now(now - started_ns, &items);
    int expected = slot;
    if (!done || atomic_load(&restarted) || !atomic_compare_exchange_strong(&loading, &expected, -1)) {
        return; /* not yet, or another load started meanwhile */
    }
    pouch_loaded();
    ZN_LOG(
        "slot %02d loaded: %d bows and materials, the player %s: game_loaded",
        slot,
        items,
        placed >= STEADY_FRAMES ? "in its place" : "not seen put in its place"
    );
    zn_host->emit("game_loaded", &slot, sizeof slot);
}
