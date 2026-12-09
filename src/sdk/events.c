/* The SDK's events from the game:
     "pouch_changed"  a pouch item's count (StockNum) set or added to, on the writing thread: JSON {"category":
                      "Material", "index": 0, "item": "Item_Enemy_18", "old": 13, "new": 12}
     (pouch.c: pouch_item and pouch_tag, read the frame after these hooks see a pouch item's Life, Name or EquipIndex
     written)
     "menu_open", "menu_close"   the pause menu's item pages shown (their cells drawn: pause_item_overlay_frame runs
                      for each, each frame), or not for a few frames; on the game's main thread
   Hooks on the game data setters (every int write, filtered by the field's hash) and the item cells' frame. */
#include "sdk_int.h"

#include <stdatomic.h>
#include <stdio.h>
#include <string.h>

enum {
    CATEGORIES = 12,
    CLOSED_FRAMES = 6, /* frames without the menu's handler: closed */
    JSON = 256,
};

/* the game's getters a pouch_changed reads the old count and the item with (missing: no pouch_changed) */
#define PLACES(X, F)                                                                     \
    F(game_data_int, uint64_t, (void *data, void *out, const GDEntry *e, uint32_t hash)) \
    F(game_data_item_name, uint64_t, (void *data, void *out, const GDEntry *e, uint32_t hash))
ZN_PLACES(gd, PLACES)

static uint32_t stock_hash;
static _Atomic uint64_t records[CATEGORIES]; /* each category's Content record (learned from the first item) */
static _Atomic uint64_t tried[CATEGORIES];   /* when an unknown one was last looked up: once per 100 ms at most */
static _Atomic unsigned menu_calls;
static unsigned menu_seen;
static int menu_open, menu_quiet;

/* the category whose Content record this is (-1: not the pouch's) */
static int category_of(uint64_t record) {
    for (int c = 0; c < CATEGORIES; c++) {
        uint64_t r = atomic_load_explicit(&records[c], memory_order_relaxed);
        if (!r && zn_every(&tried[c], ZN_MS(100))) { /* a hot hook: not a lookup on every write */
            char path[96];
            char cat[SDK_NAME];
            if (!sdk_category_name(c, cat)) {
                continue;
            }
            snprintf(path, sizeof path, "Pouch.%s.Content[0].Name", cat);
            r = gd_record(path);
            atomic_store_explicit(&records[c], r, memory_order_relaxed);
        }
        if (r && r == record) {
            return c;
        }
    }
    return -1;
}

static int known_categories(void) {
    int n = 0;
    for (int c = 0; c < CATEGORIES; c++) {
        n += atomic_load_explicit(&records[c], memory_order_relaxed) != 0;
    }
    return n;
}

/* a pouch item's field about to be written (Life, Name; EquipIndex: its category's struct, any of the three with
   lives): pouch.c reads its category at the next frame */
static void pouch_touched(const GDEntry *e, uint32_t hash) {
    if (hash == GD_HASH_EQUIP_INDEX) {
        pouch_dirty(POUCH_CATEGORY_WEAPON);
        pouch_dirty(POUCH_CATEGORY_BOW);
        pouch_dirty(POUCH_CATEGORY_SHIELD);
    } else if ((hash == GD_HASH_LIFE || hash == GD_HASH_NAME) && e) {
        pouch_dirty(category_of(e->record));
    }
}

/* an int write about to happen (x0 data, the new value, its entry, the field's hash): a pouch count's event */
static void count_changed(ZNContext *c, int add) {
    const GDEntry *e = (const GDEntry *)(uintptr_t)c->x[2]; /* (data, value or delta, entry, hash) */
    if ((uint32_t)c->x[3] != stock_hash) {
        pouch_touched(e, (uint32_t)c->x[3]);
        return;
    }
    if (!e || !gd.game_data_int || !gd.game_data_item_name) {
        return;
    }
    void *data = (void *)(uintptr_t)c->x[0];
    const int category = category_of(e->record);
    int old = 0;
    const char *item = NULL;
    char cat[SDK_NAME];
    char json[JSON];
    if (category < 0 || !sdk_category_name(category, cat) || !(gd.game_data_int(data, &old, e, stock_hash) & 1)) {
        return;
    }
    (void)(gd.game_data_item_name(data, (void *)&item, e, GD_HASH_NAME) & 1);
    const int now = add ? old + (int)(int32_t)c->x[1] : (int)(int32_t)c->x[1];
    if (now == old) {
        return;
    }
    const int n = snprintf(
        json,
        sizeof json,
        "{\"category\": \"%s\", \"index\": %u, \"item\": \"%s\", \"old\": %d, \"new\": %d}",
        cat,
        e->index,
        item ? item : "",
        old,
        now
    );
    zn_host->emit("pouch_changed", json, (size_t)n + 1);
}

static void at_set_int(ZNContext *c) {
    count_changed(c, 0);
}

static void at_add_int(ZNContext *c) {
    count_changed(c, 1);
}

/* a string write about to happen (data, the string, its entry, the field's hash): a pouch item's Name */
static void at_set_string(ZNContext *c) {
    pouch_touched((const GDEntry *)(uintptr_t)c->x[2], (uint32_t)c->x[3]);
}

static void at_menu(ZNContext *c) {
    (void)c;
    atomic_fetch_add_explicit(&menu_calls, 1, memory_order_relaxed);
}

/* once a frame: the pause menu's handler ran since the last one (open), or not for a few frames (closed) */
static void menu_frame(void) {
    const unsigned calls = atomic_load_explicit(&menu_calls, memory_order_relaxed);
    if (calls != menu_seen) {
        menu_seen = calls;
        menu_quiet = 0;
        if (!menu_open) {
            menu_open = 1;
            zn_host->emit("menu_open", "", 1);
        }
    } else if (menu_open && ++menu_quiet >= CLOSED_FRAMES) {
        menu_open = 0;
        menu_closed(); /* menu.c lets go of its object */
        zn_host->emit("menu_close", "", 1);
    }
}

/* tools/zn events: the events' state */
static int answer_events(const char *line, char *out, size_t n) {
    (void)line;
    snprintf(
        out,
        n,
        "pause menu: %s (its item cells drawn %u times)\npouch: %d of %d categories' items known\n",
        menu_open ? "open" : "closed",
        atomic_load(&menu_calls),
        known_categories(),
        CATEGORIES
    );
    return 1;
}

/* each one optional: a missing one leaves its event out (logged) */
static const ZNSite SITES[] = {
    ZN_PREFIX("game_data_set_int", at_set_int, ZN_OPTIONAL),
    ZN_PREFIX("game_data_set_int_b", at_set_int, ZN_OPTIONAL),
    ZN_PREFIX("game_data_add_int", at_add_int, ZN_OPTIONAL),
    ZN_PREFIX("game_data_set_string", at_set_string, ZN_OPTIONAL),
    ZN_PREFIX("pause_item_overlay_frame", at_menu, ZN_OPTIONAL),
};

void events_init(const ZNHost *h) {
    stock_hash = sdk_murmur3("StockNum");
    menu_open = 0;
    menu_quiet = 0;
    (void)gd_resolve();
    (void)ZN_SITES(SITES);
    h->on_frame(menu_frame);
    h->on_request("events", answer_events);
}
