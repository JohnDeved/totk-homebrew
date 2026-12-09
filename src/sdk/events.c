/* The SDK's events from the game:
     "pouch_changed"  a pouch item's count (StockNum) set or added to, on the writing thread: JSON {"category":
                      "Material", "index": 0, "item": "Item_Enemy_18", "old": 13, "new": 12}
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

typedef struct {
    uint64_t record;
    uint32_t index;
    uint8_t in_array, pad[3];
} Entry;

typedef uint64_t (*GetIntFn)(void *data, int *out, const Entry *e, uint32_t hash);
typedef uint64_t (*GetStringFn)(void *data, const char **out, const Entry *e, uint32_t hash);

static uint32_t stock_hash, name_hash_v;
static uint64_t get_int, get_string;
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
            if (!sdk_enums_name("PouchCategory", c, cat)) {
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

/* an int write about to happen (x0 data, the new value, its entry, the field's hash): a pouch count's event */
static void count_changed(ZNContext *c, int add) {
    const Entry *e = (const Entry *)(uintptr_t)c->x[2]; /* (data, value or delta, entry, hash) */
    if ((uint32_t)c->x[3] != stock_hash || !e || !get_int || !get_string) {
        return;
    }
    void *data = (void *)(uintptr_t)c->x[0];
    const int category = category_of(e->record);
    int old = 0;
    const char *item = NULL;
    char cat[SDK_NAME];
    char json[JSON];
    if (category < 0 || !sdk_enums_name("PouchCategory", category, cat)
        || !(((GetIntFn)(uintptr_t)AT(zn_host, get_int))(data, &old, e, stock_hash) & 1)) {
        return;
    }
    (void)(((GetStringFn)(uintptr_t)AT(zn_host, get_string))(data, &item, e, name_hash_v) & 1);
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

void events_init(const ZNHost *h) {
    stock_hash = sdk_murmur3("StockNum");
    name_hash_v = GD_HASH_NAME;
    get_int = h->sym("game_data_int");
    get_string = h->sym("game_data_item_name");
    menu_open = 0;
    menu_quiet = 0;
    const uint64_t set_int = h->sym("game_data_set_int");
    const uint64_t set_int_b = h->sym("game_data_set_int_b");
    const uint64_t add_int = h->sym("game_data_add_int");
    const uint64_t menu = h->sym("pause_item_overlay_frame");
    if (set_int) {
        (void)h->prefix(set_int, at_set_int);
    }
    if (set_int_b) {
        (void)h->prefix(set_int_b, at_set_int);
    }
    if (add_int) {
        (void)h->prefix(add_int, at_add_int);
    }
    if (menu) {
        (void)h->prefix(menu, at_menu);
        h->on_frame(menu_frame);
    }
    h->on_request("events", answer_events);
}
