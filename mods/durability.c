/* Durability in the inventory, as if the game had it: each weapon's, bow's and shield's hits left in its cell as the
   stamina wheel (the game's own ring on its dark track, in the UI's cream; orange when low, red when nearly
   broken), and "left/most" in its details beside its attack, under
   the game's Durability Up icon. The panes are the layouts' own: tools/gen/durability_ui.py adds them to the game's
   UI archive as a RomFS mod (a cell's Pa_DurWheel_00, the details' Pa_WeaponParam_02); this shows and fills them as
   the game sets up a cell (after each tab's item pass) and the details (pause_item_details), on the game's thread.
   The wheel fills as the game fills the stamina wheel: its shader (CircleGaugeThreshold_00) draws the ring to the
   pane's own __CUS_Vec2_0 (its extended user data, a copy per pane). Its place and size in a cell are live values
   (durability.x, .y, .size: the panel's Values).
   Hits left: Life and ExtraLife (a fused weapon's 25, used before its own). Most: the item's new durability
   (<data>/zonai/durability.txt, its LifeParameters' MaxLife), 25 more while it has extra hits, a DurabilityUp
   bonus's value more. "23/40" is the game's own message LayoutMsg/RecipeCard_00 RecipeCompleteRate
   ({SimpleIntForMessage}/{SimpleIntForMessage2}), as the cells write their attack. Without the RomFS part the panes
   are not found and nothing is changed. */
#include <zonai/game.h>
#include <zonai/sdk.h>

#include <math.h>
#include <stdlib.h>

#define PLACES(X, F)                                                                        \
    X(g_game_data)                                                                          \
    F(msg_init, void, (void *msg))                                                          \
    F(msg_get, void, (void *msg, const char *const *file, const char *const *label, int n)) \
    F(game_data_set_int_top, void, (void *data, int value, uint32_t hash))                  \
    F(ui_text_set, void, (void *layout, const char *pane, void *msg, int one, void *zero))
ZN_PLACES(game, PLACES)

enum {
    ITEMS = 256,         /* durability.txt's items */
    CELLS = 64,          /* cells whose panes are kept */
    USER_DATA_MOST = 16, /* a pane's extended user data entries looked at */
    USER_DATA_NAME = 32,
    FUSE_EXTRA = 25,  /* a fused weapon's extra hits */
    WALK_MOST = 4096, /* panes looked at in one search */
    DEPTH = 16,
    MSG = 0x18, /* a message (msg_init) */
};

static const SDK *sdk;
static const uint32_t *on;
static const double *gauge_x, *gauge_y, *gauge_size; /* the gauge's place and size in a cell (the panel's values) */
static uint32_t num1, num2;                          /* SimpleIntForMessage's and ...2's hashes */

static struct {
    char name[SDK_NAME];
    int most;
} items[ITEMS];

static int nitems;

static struct {
    uint64_t layout, root, gauge, fill, value; /* value: the fill's __CUS_Vec2_0.x (its ring's end, 0..1) */
} cells[CELLS];

/* the fill's colours (RGBA, as a material's colour in memory): the UI's cream, orange when low, red */
static const uint32_t COLOURS[] = {0xffc6fcffU, 0xff40b0ffU, 0xff0922ffU};
static const uint32_t CLEAR = 0x00ffffffU; /* a colour's alpha cleared (the material's black: the ring's edge) */

static int ncells;

static uint64_t details_root, details_box; /* the inventory screen's root, its Pa_WeaponParam_02 */
static int shown_left = -1, shown_most = -1;

/* ---- the panes ---- */
static int named(uint64_t pane, const char *name) {
    char got[PANE_NAME_LEN + 1] = "";
    return pane && zn_host->read(pane + PANE_NAME, got, PANE_NAME_LEN) && strncmp(got, name, PANE_NAME_LEN) == 0;
}

/* a pane by its name under another (itself included), its parts' panes too: 0 for none (read fault-safe) */
static uint64_t find(uint64_t pane, const char *name, int depth, int *budget) {
    if (!pane || --*budget < 0) {
        return 0;
    }
    if (named(pane, name)) {
        return pane;
    }
    const uint64_t head = pane + PANE_CHILDREN;
    uint64_t link = depth < DEPTH ? game_u64(head + 8) : 0;
    while (link && link != head && *budget > 0) {
        const uint64_t hit = find(link - PANE_LINK, name, depth + 1, budget);
        if (hit) {
            return hit;
        }
        link = game_u64(link + 8);
    }
    return 0;
}

static uint64_t find_in(uint64_t root, const char *name) {
    int budget = WALK_MOST;
    return find(root, name, 0, &budget);
}

static void show(uint64_t pane, int visible) {
    if (pane) {
        GAME(uint8_t, pane + PANE_FLAGS) = (uint8_t)(visible ? GAME(uint8_t, pane + PANE_FLAGS) | PANE_VISIBLE
                                                             : GAME(uint8_t, pane + PANE_FLAGS) & ~PANE_VISIBLE);
    }
}

/* ---- an item's durability ---- */
static int most_of(const char *name) {
    for (int i = 0; i < nitems; i++) {
        if (strcmp(items[i].name, name) == 0) {
            return items[i].most;
        }
    }
    return 0;
}

/* the pouch's categories with durability, by their PouchCategory value, and their game data names */
static const struct {
    int category;
    const char *name;
} KINDS[] = {{POUCH_CATEGORY_WEAPON, "Weapon"}, {POUCH_CATEGORY_BOW, "Bow"}, {POUCH_CATEGORY_SHIELD, "Shield"}};

static const char *kind_name(int category) {
    for (size_t i = 0; i < sizeof KINDS / sizeof KINDS[0]; i++) {
        if (KINDS[i].category == category) {
            return KINDS[i].name;
        }
    }
    return NULL;
}

/* an int of the item's (a field of Pouch.<cat>.Content[i]): 0 when it has none */
static int field(const char *cat, int index, const char *name) {
    char path[96];
    int v = 0;
    snprintf(path, sizeof path, "Pouch.%s.Content[%d].%s", cat, index, name);
    return sdk->gd_get_int(path, &v) ? v : 0;
}

/* its DurabilityUp bonus's value, 0 for none */
static int bonus_of(const char *cat, int index) {
    char path[96];
    char bonus[SDK_NAME] = "";
    snprintf(path, sizeof path, "Pouch.%s.Content[%d].Effect.Type", cat, index);
    return sdk->gd_get_enum(path, bonus) && strncmp(bonus, "DurabilityUp", 12) == 0 ? field(cat, index, "Effect.Value")
                                                                                    : 0;
}

/* a weapon's, bow's or shield's hits left and most: 1, or 0 for none there (or one whose durability is unknown) */
static int durability(int category, int index, int *left, int *most) {
    const char *cat = kind_name(category);
    char path[96];
    char name[SDK_NAME] = "";
    if (index < 0 || !cat) {
        return 0;
    }
    snprintf(path, sizeof path, "Pouch.%s.Content[%d].Name", cat, index);
    const int base = sdk->gd_get_string(path, name) && name[0] ? most_of(name) : 0;
    if (!base) {
        return 0;
    }
    const int extra = field(cat, index, "ExtraLife"); /* bows have none */
    const int bonus = bonus_of(cat, index);
    *left = field(cat, index, "Life") + (extra > 0 ? extra : 0);
    *most = base + (extra > 0 ? FUSE_EXTRA : 0) + (bonus > 0 ? bonus : 0);
    *most = *left > *most ? *left : *most;
    return 1;
}

/* the selected item's category and place, from the SDK's "Weapon 3": 1, or 0 for none */
static int cursor(int *category, int *index) {
    char text[SDK_NAME];
    if (!sdk->pouch_cursor(text)) {
        return 0;
    }
    char *space = strchr(text, ' ');
    if (!space) {
        return 0;
    }
    *space = 0;
    for (size_t i = 0; i < sizeof KINDS / sizeof KINDS[0]; i++) {
        if (strcmp(KINDS[i].name, text) == 0) {
            *category = KINDS[i].category;
            *index = (int)strtol(space + 1, NULL, 10);
            return 1;
        }
    }
    return 0;
}

/* 0 cream, 1 orange (a quarter or less left), 2 red (a tenth or less, or 3 hits) */
static int fill_of(int left, int most) {
    if (left <= 3 || left * 10 <= most) {
        return 2;
    }
    return left * 4 <= most ? 1 : 0;
}

/* ---- the cells ---- */
/* a pane's extended user data's floats by their name (the pane's own copy, which its shader reads): 0 for none */
static uint64_t user_floats(uint64_t pane, const char *name) {
    const uint64_t list = pane ? game_u64(pane + PANE_EXT_USER_DATA) : 0;
    uint16_t count = 0;
    if (!list || !zn_host->read(list + USER_DATA_COUNT, &count, sizeof count)) {
        return 0;
    }
    for (int i = 0; i < count && i < USER_DATA_MOST; i++) {
        const uint64_t entry = list + USER_DATA_ENTRIES + (uint64_t)(USER_DATA_ENTRY * i);
        uint32_t at[2] = {0};
        uint8_t kind = 0;
        char got[USER_DATA_NAME] = "";
        if (!zn_host->read(entry, at, sizeof at) || !zn_host->read(entry + USER_DATA_KIND, &kind, 1)
            || !zn_host->read(entry + at[0], got, sizeof got - 1)) {
            return 0;
        }
        if (kind == USER_DATA_FLOAT && strcmp(got, name) == 0) {
            return entry + at[1];
        }
    }
    return 0;
}

/* a cell's wheel at a ratio (0 empty, 1 full) and colour */
static void wheel_to(int i, float ratio, uint32_t rgba) {
    const uint64_t material = game_u64(cells[i].fill + PICTURE_MATERIAL);
    GAME(float, cells[i].value) = fminf(fmaxf(ratio, 0), 1);
    if (material) {
        GAME(uint32_t, material + MATERIAL_BLACK) = rgba & CLEAR;
        GAME(uint32_t, material + MATERIAL_WHITE) = rgba;
    }
}

/* a cell's panes, kept by its layout and root pane (the inventory built anew, from the title screen, has others) */
static int cell_panes(uint64_t layout) {
    const uint64_t root = game_u64(layout + LAYOUT_ROOT);
    int slot = -1; /* its old entry, when the layout was built anew where one was */
    for (int i = 0; i < ncells; i++) {
        if (cells[i].layout != layout) {
            continue;
        }
        if (cells[i].root == root && named(cells[i].gauge, "Pa_DurWheel_00")) {
            return i;
        }
        slot = i;
    }
    const uint64_t gauge = find_in(root, "Pa_DurWheel_00");
    const uint64_t fill = gauge ? find_in(gauge, "P_DwFill_00") : 0;
    const uint64_t value = user_floats(fill, "__CUS_Vec2_0");
    if (!value) {
        return -1;
    }
    int i = slot;
    if (i < 0) {
        i = ncells < CELLS ? ncells++ : (int)(layout / 8 % CELLS);
    }
    cells[i].layout = layout;
    cells[i].root = root;
    cells[i].gauge = gauge;
    cells[i].fill = fill;
    cells[i].value = value;
    return i;
}

/* a cell's gauge as an item's durability (hidden for none) */
static void gauge(uint64_t cell, int category, int index) {
    const uint64_t layout = cell ? game_u64(cell + PAUSE_CELL_LAYOUT) : 0;
    const int i = layout ? cell_panes(layout) : -1;
    int left = 0;
    int most = 0;
    if (i < 0) {
        return;
    }
    const int has = category >= 0 && *on && durability(category, index, &left, &most);
    show(cells[i].gauge, has);
    if (!has) {
        return;
    }
    GAME(float, cells[i].gauge + PANE_TRANSLATE) = (float)*gauge_x;
    GAME(float, cells[i].gauge + PANE_TRANSLATE + 4) = (float)*gauge_y;
    GAME(float, cells[i].gauge + PANE_SCALE) = (float)*gauge_size;
    GAME(float, cells[i].gauge + PANE_SCALE + 4) = (float)*gauge_size;
    wheel_to(i, (float)left / (float)most, COLOURS[fill_of(left, most)]);
}

static const ZNArgs *args_of(const ZNContext *c) {
    return (const ZNArgs *)(uintptr_t)c->args;
}

/* any cell set up (x1 the cell): no gauge, till its tab's pass (below) gives it one; the cells serve every tab */
static void at_cell(ZNContext *c) {
    gauge(args_of(c)->x[1], -1, -1);
}

/* the weapons', bows' and shields' passes (x1 the cell, w2 the item's place), each after its cell's setup */
static void at_weapon(ZNContext *c) {
    gauge(args_of(c)->x[1], POUCH_CATEGORY_WEAPON, (int)args_of(c)->x[2]);
}

static void at_bow(ZNContext *c) {
    gauge(args_of(c)->x[1], POUCH_CATEGORY_BOW, (int)args_of(c)->x[2]);
}

static void at_shield(ZNContext *c) {
    gauge(args_of(c)->x[1], POUCH_CATEGORY_SHIELD, (int)args_of(c)->x[2]);
}

/* ---- the details ---- */
/* "left/most" into the box's number (its own layout's T_OldNum_00), as the game writes a cell's attack */
static void write_number(uint64_t box, int left, int most) {
    static const char *const file_name = "LayoutMsg/RecipeCard_00";
    static const char *const label = "RecipeCompleteRate";
    _Alignas(16) uint8_t msg[MSG] = {0};
    void *data = (void *)(uintptr_t)game_u64(game_global(game.at.g_game_data));
    void *layout = (void *)(uintptr_t)game_u64(box + PARTS_LAYOUT);
    if (!num1) { /* the SDK answers once the game runs (not yet at the install at its start) */
        num1 = (uint32_t)sdk->gd_hash("SimpleIntForMessage");
        num2 = (uint32_t)sdk->gd_hash("SimpleIntForMessage2");
    }
    if (!data || !layout || !num1 || !num2) {
        return;
    }
    game.msg_init(msg);
    game.game_data_set_int_top(data, left, num1);
    game.game_data_set_int_top(data, most, num2);
    game.msg_get(msg, &file_name, &label, 1);
    game.ui_text_set(layout, "T_OldNum_00", msg, 1, NULL);
}

/* the details drawn (x0 the menu): the box shown with the selected item's durability, or hidden */
static void at_details(ZNContext *c) {
    const uint64_t layout = game_u64(args_of(c)->x[0] + PAUSE_MENU_LAYOUT);
    const uint64_t root = layout ? game_u64(layout + LAYOUT_ROOT) : 0;
    if (!root) {
        return;
    }
    if (root != details_root || !named(details_box, "Pa_WeaponParam_02")) {
        details_root = root;
        details_box = find_in(root, "Pa_WeaponParam_02");
        shown_left = shown_most = -1;
    }
    int category = -1;
    int index = -1;
    int left = 0;
    int most = 0;
    const int has = details_box && *on && cursor(&category, &index) && durability(category, index, &left, &most);
    show(details_box, has);
    if (has && (left != shown_left || most != shown_most)) {
        shown_left = left;
        shown_most = most;
        write_number(details_box, left, most);
    }
}

/* ---- the catalog ---- */
static void read_items(void) {
    char path[1100];
    char line[128];
    nitems = 0;
    zn_host->data_path("durability.txt", path, sizeof path);
    FILE *f = fopen(path, "r");
    if (!f) {
        ZN_LOG("no %s: the durability of nothing is known", path);
        return;
    }
    while (nitems < ITEMS && fgets(line, sizeof line, f)) {
        char *space = strchr(line, ' ');
        const long most = space ? strtol(space + 1, NULL, 10) : 0;
        if (space && most > 0 && space - line < SDK_NAME) {
            *space = 0;
            snprintf(items[nitems].name, SDK_NAME, "%s", line);
            items[nitems++].most = (int)most;
        }
    }
    (void)fclose(f);
}

static const ZNSite SITES[] = {
    ZN_POSTFIX("pause_item_cell_setup", at_cell),
    ZN_POSTFIX("pause_weapon_item_pass", at_weapon),
    ZN_POSTFIX("pause_bow_item_pass", at_bow),
    ZN_POSTFIX("pause_shield_item_pass", at_shield),
    ZN_POSTFIX("pause_item_details", at_details),
};

ZN_MOD(durability, 70, "durability", "Durability in the inventory (a gauge, left/most)", "Durability", NULL) {
    on = h->sw("durability");
    gauge_x = h->value("durability.x", "Wheel: across in its cell", -74, 74, -50);
    gauge_y = h->value("durability.y", "Wheel: up in its cell", -74, 74, -50);
    gauge_size = h->value("durability.size", "Wheel: size", 0.5, 2, 1.1);
    sdk = sdk_use(h);
    if (!sdk || !game_resolve()) {
        return 0;
    }
    num1 = num2 = 0;
    ncells = 0;
    details_root = details_box = 0;
    read_items();
    ZN_LOG("%d items' durability", nitems);
    return ZN_SITES(SITES);
}
