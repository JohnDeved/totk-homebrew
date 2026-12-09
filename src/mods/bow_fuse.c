/* Bow fuse: a material fused to one bow in the pouch, the way swords and shields are fused. Every arrow that bow draws
   gets the material, as if picked in the arrow-fuse menu, and none is taken for it. Fusing: aim with the bow, pick
   the material in the menu as usual, then HB_BUTTON_ZL while it is on the arrow: bow_fuse.cost of it are taken from the
   pouch. The pouch shows it like a fused shield: the bow's icon with the material on it (a captured icon, made here),
   the fused name ("Diamond Lizal Bow"), "Lizal Bow + Diamond", and "Destroy fused material" in its menu, which unfuses
   it. The fuse is the bow's (its place in the pouch, followed as the pouch changes) and is saved with the game, in the
   SDK's per-save store (sdk.dylib: "fuse.<place>" values, written with the slot, read back when it loads; a slot's
   old <data>/homebrew/bow_fuse/slot_NN.txt is taken into the store when it loads, kept as slot_NN.txt.migrated). The
   pouch is read through the SDK's game data paths. The pouch needs at least one of the material (the game's pick
   names the item); none is used. While sdk.dylib is out, fuses are not saved or loaded.

   The game (1.4.3):
   - The pick: the menu's pick is pouch_use(mgr, index, category 5) (main+0x20afab4); while aiming it asks the player's
     EquipmentUser ([[player+0x228]+0x230]) to attach the material, which attaches itself to the nocked arrow; the
     arrow's code checks the pouch (bl pouch_can_remove_by_name, main+0x1d1fdf8) and takes one (bl
     pouch_remove_by_name, main+0x1d1fa58). It gives an unshot arrow's material back when another is picked (bl
     pouch_add, main+0x1d1ffd4) and when the draw ends unused (bl pouch_add, main+0x1c95a2c). equipment_arrow_attachment
     (main+0x4daa94, x0 the user) is hooked to follow the player's nocked arrow (main+0x4dae80 its handle).
   - The pouch is game data: Pouch.Bow.Content[i] has Name, Effect, Life only; a sword's and a shield's also have an
     attachment struct (field 0x42a18401: Name, Life, 0xe1754905 its icon captured, 0x559d3210 the icon's number,
     icon/<Category>_%03d.png in <profile>/cache/0/icon). Here the struct getter (main+0x16fac0) answers that field
     for a fused bow with a stand-in entry ({descriptor, index, 1}, its descriptor zeroed so every other getter finds
     no field), and the string, int and bool getters answer the stand-in's fields. The pause menu then takes bows
     through its fused paths: the bows' item pass (main+0x2093e7c) sets the cell's fused fields at its cell setup
     call (main+0x2093fc4: info +0x29, +0x2c index, +0x30 category), the details pane and the title let category 1
     through their weapon-or-shield checks (main+0x2114184, main+0x2177088), the item menu's actions take a fused
     bow's to the weapons' case (main+0x217830c, br x10 to main+0x2178310: "Destroy fused material", action 25), and
     destroying (pouch_destroy_attachment, main+0x20ab6c8) a bow's unfuses it. A bow has no "<actor>_BaseName" for
     the fused name's item word (a shield's is "Shield"): its "_Name" is looked up instead (main+0x20d4e40,
     main+0xce22c0). */
#include "../sdk/game.h"
#include "../sdk/sdk.h"

#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <ImageIO/ImageIO.h>
#include <math.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

/* the game's places bow_fuse uses, by name (tools/names.txt: each one's word is checked when the loader reads it) */
enum {
    ARROW_ATTACHMENT, /* (user): hooked */
    NOCKED,           /* (user): the nocked arrow's handle */
    CHECK,            /* bl pouch_can_remove_by_name(mgr, &name, 1, 0, 1): hooked */
    TAKE,             /* bl pouch_remove_by_name(mgr, &name, 1, 1, 11, 0): hooked */
    GIVE_BACK,        /* bl pouch_add: an unshot arrow's material back (another picked): hooked */
    RETURN,           /* bl pouch_add: an attachment let go unused goes back: hooked */
    USE,              /* (mgr, index, category): the menu's pick */
    CAN_REMOVE,
    REMOVE,
    COUNT,        /* (mgr, &name, 0): from the game's threads (the SDK's pouch.count is the main thread's) */
    CATEGORY_KEY, /* (mgr, category): the category's game-data entry */
    ITEM_AT,      /* (game data, entry out, key, "Content", index): bit 0 when there is one */
    POUCH_MGR,    /* **(main+this) */
    GAME_DATA,    /* **(main+this) */
    GD_STRUCT, /* the game data's getters, (data, out, entry, field hash), bit 0 when found, replaced: a struct field's
                  entry */
    GD_NAME,   /* a string */
    GD_NAME2,  /* a string (the pause menu's) */
    GD_INT,
    GD_INT2, /* the item cell's */
    GD_BOOL, /* the item cell's */
    GD_BOOL2,
    BOW_PASS,       /* the pause menu's bows' item pass (x2 the index): hooked */
    BOW_CELL,       /* its bl to the cell setup (x2 the info): hooked */
    PANE_CHECK,     /* cbnz w21 (the category; w22 the index): hooked */
    TITLE_CHECK,    /* cbnz w8 (the category; [x29-0x10] the index): hooked */
    ACTIONS_SWITCH, /* br x10 (x8 the category, w21 the index): hooked */
    ACTIONS_WEAPON, /* the weapons' and shields' case */
    DESTROY,        /* (mgr, category, index): replaced */
    BASE_NAME,      /* bl msg(out, file, label "<actor>_BaseName"): hooked */
    BASE_NAME2,     /* the same in the other tag expander: hooked */
    DETAIL,         /* the item details' update (x0 the pause menu): hooked, called after an unfuse */
    MENU_EVENTS,    /* the pause menu's event handler (hundreds a second): hooked (the details redrawn) */
    PLACES,
};

static const char *const PLACE_NAMES[PLACES] = {
    "equipment_arrow_attachment",
    "equipment_nocked_arrow",
    "arrow_material_check",
    "arrow_material_take",
    "arrow_material_give_back_call",
    "attachment_return_call",
    "pouch_use",
    "pouch_can_remove_by_name",
    "pouch_remove_by_name",
    "pouch_count_by_name",
    "pouch_category_key",
    "game_data_item_at",
    "g_pouch_mgr",
    "g_game_data",
    "game_data_struct_field",
    "game_data_item_name",
    "game_data_string2",
    "game_data_int",
    "game_data_int2",
    "game_data_bool",
    "game_data_bool2",
    "pause_bow_item_pass",
    "pause_bow_cell_setup_call",
    "pause_details_category_test",
    "pause_title_category_test",
    "pause_actions_switch",
    "pause_actions_weapon_case",
    "pouch_destroy_attachment",
    "fused_name_base_lookup",
    "fused_name_base_lookup2",
    "pause_item_details",
    "pause_menu_events",
};

static uint64_t places[PLACES]; /* main+ of each, from h->sym */

enum {
    BOWS = GD_SIZE_POUCH_BOW_CONTENT, /* the pouch's bows at most */
    NAME = 64,
    ICONS = 1000, /* icon numbers: Bow_000 .. Bow_999 */
    ICON_PX = 144,
    SEEN_NS = 200000000,       /* an arrow with a material seen this recently: HB_BUTTON_ZL fuses it */
    FOLLOW_NS = 4000000,       /* the nocked arrow looked at every 4 ms */
    SETTLE_NS = 400000000,     /* the bow's material picked this long after the arrow is nocked */
    FUSE_WAIT_NS = 1000000000, /* HB_BUTTON_ZL's fuse waits this long for a material picked in the menu */
    SYNC_NS = 250000000,       /* the pouch's bows looked at this often */
    LOAD_WAIT_NS = 2000000000, /* a loaded slot's fuses applied once its bows are in, or after this */
    RECHECK_NS = 1000000000,   /* a user's owner looked at again after this long */
    USERS = 8,
};

typedef struct {
    char name[NAME];
    int life, value;
    uint32_t type;
} Bow; /* a pouch bow: what tells it apart */

typedef struct {
    Bow bow;
    char material[NAME]; /* "" for none */
    int icon;            /* its captured icon's number, -1 for none */
} Fuse;

typedef struct {
    Fuse at[BOWS];      /* by place in the pouch */
    Bow seen[BOWS];     /* the pouch's bows as last seen */
    int nseen, equip;   /* how many, the equipped one's place (-1 none) */
    int icon_next;      /* the next icon number tried */
    char untaken[NAME]; /* the material on the arrow the pouch did not give (a fused bow's): not given back */
    uint64_t bow_desc;  /* Pouch.Bow.Content's descriptor (a bow's entry's first word) */
    uint64_t synth[4];  /* the stand-in attachment's descriptor: zeroed, so other getters find no field */
} Kept;                 /* across reloads */

typedef uint64_t (*StructFn)(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*NameFn)(void *data, const char **out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*IntFn)(void *data, int *out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*BoolFn)(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash);
typedef void (*DestroyFn)(void *mgr, uint32_t category, int index);
typedef int (*CanRemoveFn)(void *mgr, const char **name, int n, int, int);
typedef void (*RemoveFn)(void *mgr, const char **name, int n, int, int reason, int);
typedef int (*CountFn)(void *mgr, const char **name, int);
typedef uint64_t (*UseFn)(void *mgr, int index, int category);
typedef uint64_t (*KeyFn)(void *mgr, int category);
typedef uint64_t (*ItemAtFn)(void *data, uint64_t *entry, uint64_t key, uint32_t hash, int index);
typedef uint64_t (*NockedFn)(uint64_t user);

static const HBHost *host;
static const SDK *sdk;
static uint32_t *on;
static const double *cost;
static Kept *kept;
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER; /* kept's fuses: the game's threads and the loader's */
static char slot_dir[1100], icon_src[1100], icon_dir[1100];

/* the game's originals */
static StructFn gd_struct;
static NameFn gd_name, gd_name2;
static IntFn gd_int, gd_int2;
static BoolFn gd_bool, gd_bool2;
static DestroyFn destroy;

/* the game's thread */
static uint64_t player_user, player_checked_ns;
static uint64_t other_user[USERS], other_ns[USERS];
static uint64_t nocked_arrow, nocked_ns, requested_arrow, last_follow;
static char material[NAME]; /* the equipped bow's material, "" for none (read by the pouch hooks) */
static char attached[NAME]; /* the nocked arrow's material, "" for none */
static char noted_none[NAME];
static unsigned picks;
static int pass_index;     /* the bows' item pass: its bow */
static uint64_t menu;      /* the pause menu (the item details' update's x0) */
static _Atomic int redraw; /* the details to redraw on the next frame (a bow unfused) */
static _Atomic uint64_t attached_ns, fuse_until, synced_ns, load_ns;
static _Atomic int status_pending, zl_was, zl_masked, syncing, load_slot = -1;
static _Atomic int imported = -1; /* the slot whose old file the store took, till the game saves it */

/* ---- reading the game ---- */
static uint64_t now_ns(void) {
    struct timespec ts;
    (void)clock_gettime(CLOCK_MONOTONIC, &ts);
    return ((uint64_t)ts.tv_sec * 1000000000ULL) + (uint64_t)ts.tv_nsec;
}

static uint64_t read64(uint64_t a) {
    return game_u64(host, a);
}

static uint32_t read32(uint64_t a) {
    return game_u32(host, a);
}

static int owned_by_player(uint64_t user) {
    char name[NAME];
    game_actor_name(host, read64(user + EQUIP_USER_OWNER), name, NAME);
    return strcmp(name, "Player") == 0;
}

static uint64_t bow_of(uint64_t user) {
    return game_equipped(host, user, DYNAMIC_EQUIPMENT_SLOT_BOW);
}

/* the material on an arrow, while it is on the arrow; "" for none */
static void arrow_material(uint64_t arrow, char out[NAME]) {
    const uint64_t components = read64(arrow + ACTOR_COMPONENTS);
    const uint64_t actor = game_link_actor(host, read64(read64(components + COMPONENTS_ARROW) + ARROW_MATERIAL_LINK));
    out[0] = 0;
    if (actor
        && read32(read64(read64(actor + ACTOR_COMPONENTS) + COMPONENTS_ATTACHMENT) + ATTACHMENT_STATE)
               == ATTACHMENT_ON_ARROW) {
        game_actor_name(host, actor, out, NAME);
    }
}

static void *pouch_mgr(void) {
    return (void *)(uintptr_t)read64(read64(AT(host, places[POUCH_MGR])));
}

static void *game_data(void) {
    return (void *)(uintptr_t)read64(read64(AT(host, places[GAME_DATA])));
}

static int pouch_count(const char *what) {
    void *mgr = pouch_mgr();
    return mgr ? ((CountFn)(uintptr_t)AT(host, places[COUNT]))(mgr, &what, 0) : 0;
}

/* a pouch item's entry (category, index); 0 when there is none */
static int item_entry(int category, int index, uint64_t entry[2]) {
    void *mgr = pouch_mgr();
    void *data = game_data();
    entry[0] = entry[1] = 0;
    if (!mgr || !data) {
        return 0;
    }
    const uint64_t key = ((KeyFn)(uintptr_t)AT(host, places[CATEGORY_KEY]))(mgr, category);
    return (int)(((ItemAtFn)(uintptr_t)AT(host, places[ITEM_AT]))(data, entry, key, GD_HASH_CONTENT, index) & 1);
}

/* a material's index in the pouch, as the menu's pick names it, or -1 for none of it */
static int material_index(const char *what) {
    const int size = sdk->gd_size("Pouch.Material.Content");
    for (int i = 0; i < size; i++) {
        char path[96];
        char name[NAME];
        snprintf(path, sizeof path, "Pouch.Material.Content[%d].Name", i);
        if (!sdk->gd_get_string(path, name) || !name[0]) {
            return -1;
        }
        if (strcmp(name, what) == 0) {
            return i;
        }
    }
    return -1;
}

/* a bow's field (Pouch.Bow.Content[i].<field>) as an int */
static int bow_int(int i, const char *field) {
    char path[96];
    int v = 0;
    snprintf(path, sizeof path, "Pouch.Bow.Content[%d].%s", i, field);
    return sdk->gd_get_int(path, &v) ? v : 0;
}

/* the pouch's bows (their count; -1 while the game data cannot be read) and the equipped one's place */
static int read_bows(Bow out[BOWS], int *equip) {
    int n = 0;
    *equip = -1;
    if (sdk->gd_size("Pouch.Bow.Content") <= 0) {
        return -1;
    }
    for (; n < BOWS; n++) {
        char path[96];
        char type[SDK_NAME];
        Bow *b = &out[n];
        memset(b, 0, sizeof *b);
        snprintf(path, sizeof path, "Pouch.Bow.Content[%d].Name", n);
        if (!sdk->gd_get_string(path, b->name) || !b->name[0]) {
            memset(b, 0, sizeof *b);
            break;
        }
        b->life = bow_int(n, "Life");
        b->value = bow_int(n, "Effect.Value");
        snprintf(path, sizeof path, "Pouch.Bow.Content[%d].Effect.Type", n);
        b->type = sdk->gd_get_enum(path, type) ? (uint32_t)sdk->gd_hash(type) : 0; /* the member's hash, its value */
    }
    if (!sdk->gd_get_int("Pouch.Bow.EquipIndex", equip) || *equip < 0 || *equip >= n) {
        *equip = -1;
    }
    return n;
}

/* ---- the captured icons: the bow's icon with the material's over its corner ---- */
static CGImageRef create_png_image(const char *actor) { /* +1 ("Create": the caller releases it) */
    char path[1200];
    snprintf(path, sizeof path, "%s/%s.png", icon_src, actor);
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), 0);
    CGImageSourceRef src = url ? CGImageSourceCreateWithURL(url, NULL) : NULL;
    CGImageRef img = src ? CGImageSourceCreateImageAtIndex(src, 0, NULL) : NULL;
    if (src) {
        CFRelease(src);
    }
    if (url) {
        CFRelease(url);
    }
    return img;
}

static void icon_path(int number, char *out, size_t size) {
    snprintf(out, size, "%s/Bow_%03d.png", icon_dir, number);
}

static int write_png(CGImageRef img, int number) {
    char path[1200];
    icon_path(number, path, sizeof path);
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), 0);
    CGImageDestinationRef dst = url ? CGImageDestinationCreateWithURL(url, CFSTR("public.png"), 1, NULL) : NULL;
    int ok = 0;
    if (dst) {
        CGImageDestinationAddImage(dst, img, NULL);
        ok = CGImageDestinationFinalize(dst);
        CFRelease(dst);
    }
    if (url) {
        CFRelease(url);
    }
    return ok;
}

/* the icon composed and written as Bow_<number>.png; 1 when done */
static int make_icon(const char *bow, const char *what, int number) {
    CGImageRef b = create_png_image(bow);
    CGImageRef m = create_png_image(what);
    CGColorSpaceRef rgb = CGColorSpaceCreateDeviceRGB();
    CGContextRef cx = CGBitmapContextCreate(
        NULL,
        ICON_PX,
        ICON_PX,
        8,
        (size_t)ICON_PX * 4,
        rgb,
        (uint32_t)kCGImageAlphaPremultipliedLast
    );
    int ok = 0;
    if (b && m && cx) {
        const CGFloat full = ICON_PX;
        const CGFloat part = full * 0.55;
        CGContextSetInterpolationQuality(cx, kCGInterpolationHigh);
        CGContextDrawImage(cx, CGRectMake(0, 0, full, full), b);
        CGContextDrawImage(cx, CGRectMake(full - part, 0, part, part), m); /* the lower right corner */
        CGImageRef out = CGBitmapContextCreateImage(cx);
        ok = out && write_png(out, number);
        if (out) {
            CGImageRelease(out);
        }
    }
    if (cx) {
        CGContextRelease(cx);
    }
    CGColorSpaceRelease(rgb);
    if (b) {
        CGImageRelease(b);
    }
    if (m) {
        CGImageRelease(m);
    }
    return ok;
}

static int icon_in_use(int number) {
    for (int i = 0; i < BOWS; i++) {
        if (kept->at[i].material[0] && kept->at[i].icon == number) {
            return 1;
        }
    }
    return 0;
}

/* a fuse's icon made (a free number); its number, -1 when it could not be made */
static int new_icon(const char *bow, const char *what) {
    for (int tries = 0; tries < ICONS; tries++) {
        const int number = kept->icon_next;
        kept->icon_next = (kept->icon_next + 1) % ICONS;
        if (!icon_in_use(number)) {
            return make_icon(bow, what, number) ? number : -1;
        }
    }
    return -1;
}

static void drop_icon(int number) {
    char path[1200];
    if (number >= 0) {
        icon_path(number, path, sizeof path);
        (void)unlink(path);
    }
}

/* ---- the fuses, by place in the pouch (the lock held) ---- */
static int same_kind(const Bow *a, const Bow *b) {
    return strcmp(a->name, b->name) == 0 && a->type == b->type && a->value == b->value;
}

/* where a fused bow went: the same bow (same life), else the equipped one if it was (its life used), else the only
   one of its kind with no more life; -1 when it is gone */
static int follow(const Bow *was, int was_equipped, const Bow *now, int n, int equip, const int taken[BOWS]) {
    int only = -1;
    int count = 0;
    for (int j = 0; j < n; j++) {
        if (!taken[j] && same_kind(was, &now[j]) && was->life == now[j].life) {
            return j;
        }
    }
    if (was_equipped && equip >= 0 && !taken[equip] && same_kind(was, &now[equip]) && now[equip].life <= was->life) {
        return equip;
    }
    for (int j = 0; j < n; j++) {
        if (!taken[j] && same_kind(was, &now[j]) && now[j].life <= was->life) {
            only = j;
            count++;
        }
    }
    return count == 1 ? only : -1;
}

/* the fuses moved with their bows (the pouch sorted, a bow gone or added) */
static void remap(const Bow *now, int n, int equip) {
    Fuse next[BOWS];
    int taken[BOWS] = {0};
    for (int j = 0; j < BOWS; j++) {
        memset(&next[j], 0, sizeof next[j]);
        next[j].icon = -1;
    }
    for (int i = 0; i < BOWS; i++) {
        const Fuse *f = &kept->at[i];
        if (!f->material[0]) {
            continue;
        }
        const int j = follow(&f->bow, i == kept->equip, now, n, equip, taken);
        if (j < 0) {
            host->log("bow_fuse: %s (fused with %s) gone from the pouch", f->bow.name, f->material);
            drop_icon(f->icon);
            continue;
        }
        next[j] = *f;
        next[j].bow = now[j];
        taken[j] = 1;
    }
    memcpy(kept->at, next, sizeof next);
}

/* the fuses into the store ("fuse.<place>": "<life> <type> <value> <bow> <material> <icon>", "" none), written with the
   game's next save of the slot; not while a loaded slot's fuses wait for its bows (the store has them: kept) */
static void store_fuses(void) {
    if (atomic_load(&load_slot) >= 0) {
        return;
    }
    for (int i = 0; i < BOWS; i++) {
        char key[16];
        char line[SDK_LINE] = "";
        const Fuse *x = &kept->at[i];
        snprintf(key, sizeof key, "fuse.%d", i);
        if (x->material[0]) {
            snprintf(
                line,
                sizeof line,
                "%d %u %d %s %s %d",
                x->bow.life,
                x->bow.type,
                x->bow.value,
                x->bow.name,
                x->material,
                x->icon
            );
        }
        (void)sdk->store_set("bow_fuse", key, line);
    }
}

/* a fuse's words (life type value bow material icon) after its place's: 1, or 0 when they are not all there */
static int parse_fuse(char *words, Fuse *x) {
    char *save = NULL;
    char *t[6];
    for (int k = 0; k < 6; k++) {
        t[k] = strtok_r(k ? NULL : words, " \n", &save);
        if (!t[k]) {
            return 0;
        }
    }
    memset(x, 0, sizeof *x);
    x->bow.life = (int)strtol(t[0], NULL, 10);
    x->bow.type = (uint32_t)strtoul(t[1], NULL, 10);
    x->bow.value = (int)strtol(t[2], NULL, 10);
    snprintf(x->bow.name, NAME, "%s", t[3]);
    snprintf(x->material, NAME, "%s", t[4]);
    x->icon = (int)strtol(t[5], NULL, 10);
    return 1;
}

/* a loaded slot's fuses (the store's) onto the pouch's bows (those still the same bow) */
static void load_fuses(int slot, const Bow *now, int n) {
    for (int i = 0; i < BOWS; i++) {
        char key[16];
        char line[SDK_LINE];
        Fuse x;
        drop_icon(kept->at[i].material[0] ? kept->at[i].icon : -1);
        memset(&kept->at[i], 0, sizeof kept->at[i]);
        kept->at[i].icon = -1;
        snprintf(key, sizeof key, "fuse.%d", i);
        if (sdk->store_get("bow_fuse", key, line) && parse_fuse(line, &x) && i < n && same_kind(&x.bow, &now[i])) {
            x.bow = now[i];
            x.icon = new_icon(x.bow.name, x.material);
            kept->at[i] = x;
        }
    }
    host->log("bow_fuse: slot %02d loaded", slot);
}

/* whether the store has any of the slot's fuses */
static int store_has_fuses(void) {
    for (int i = 0; i < BOWS; i++) {
        char key[16];
        char line[SDK_LINE];
        snprintf(key, sizeof key, "fuse.%d", i);
        if (sdk->store_get("bow_fuse", key, line)) {
            return 1;
        }
    }
    return 0;
}

/* one old line ("<place> <life> <type> <value> <bow> <material> <icon>") into the store: 1 when it went */
static int migrate_line(char *line) {
    char *rest = NULL;
    char key[16];
    const long place = strtol(line, &rest, 10);
    if (rest == line || place < 0 || place >= BOWS) {
        return 0;
    }
    snprintf(key, sizeof key, "fuse.%ld", place);
    char *nl = strchr(rest, '\n');
    if (nl) {
        *nl = 0;
    }
    return sdk->store_set("bow_fuse", key, rest + strspn(rest, " "));
}

/* a slot's old file (<slot_dir>/slot_NN.txt) into the store when the store has none of the slot's fuses (each time the
   slot loads: the game reads it twice, the store read again each time); the file is kept till the game saves the
   slot (the store's file has them then), then as .migrated */
static void migrate(int slot) {
    char file[1200];
    char line[SDK_LINE];
    int moved = 0;
    if (store_has_fuses()) {
        return;
    }
    snprintf(file, sizeof file, "%s/slot_%02d.txt", slot_dir, slot);
    FILE *f = fopen(file, "re");
    if (!f) {
        return;
    }
    while (fgets(line, sizeof line, f)) {
        moved += migrate_line(line);
    }
    (void)fclose(f);
    atomic_store(&imported, slot);
    host->log("bow_fuse: slot %02d's %d fuses taken into the store from %s", slot, moved, file);
}

/* the game saved a slot (its store written): an imported old file of that slot kept as .migrated */
static void saved(const char *name, const void *data, size_t n) {
    char path[160];
    char file[1200];
    char done[1300];
    (void)name;
    snprintf(path, sizeof path, "%.*s", (int)(n < sizeof path ? n : sizeof path - 1), (const char *)data);
    const char *slot = strstr(path, "slot_");
    const int number = slot && strstr(path, "progress.sav") ? (int)strtol(slot + 5, NULL, 10) : -1;
    int expected = number;
    if (number < 0 || !atomic_compare_exchange_strong(&imported, &expected, -1)) {
        return;
    }
    snprintf(file, sizeof file, "%s/slot_%02d.txt", slot_dir, number);
    snprintf(done, sizeof done, "%s.migrated", file);
    if (rename(file, done) == 0) {
        host->log("bow_fuse: slot %02d saved with its fuses in the store: %s kept as .migrated", number, file);
    }
}

/* the SDK's store read for a slot (on the game's file thread): its fuses onto the bows once they are in */
static void store_loaded(const char *name, const void *data, size_t n) {
    int slot = -1;
    (void)name;
    if (n >= sizeof slot) {
        memcpy(&slot, data, sizeof slot);
    }
    if (slot < 0) {
        return;
    }
    migrate(slot);
    atomic_store(&load_ns, now_ns());
    atomic_store(&load_slot, slot);
}

/* the pouch's bows looked at (a few times a second, on the game's threads): the fuses follow them */
static void sync_bows(int now_too) {
    const uint64_t t = now_ns();
    int expected = 0;
    if ((!now_too && t - atomic_load(&synced_ns) < SYNC_NS)
        || !atomic_compare_exchange_strong(&syncing, &expected, 1)) {
        return;
    }
    atomic_store(&synced_ns, t);
    Bow now[BOWS];
    int equip = -1;
    const int n = read_bows(now, &equip);
    if (n >= 0) {
        pthread_mutex_lock(&lock);
        const int changed =
            n != kept->nseen || equip != kept->equip || memcmp(now, kept->seen, sizeof(Bow) * (size_t)n) != 0;
        const int slot = atomic_load(&load_slot);
        if (slot >= 0 && (changed || t - atomic_load(&load_ns) > LOAD_WAIT_NS)) {
            load_fuses(slot, now, n);
            atomic_store(&load_slot, -1);
            store_fuses();
        } else if (changed && slot < 0) {
            remap(now, n, equip);
            store_fuses();
        }
        memcpy(kept->seen, now, sizeof now);
        kept->nseen = n;
        kept->equip = equip;
        pthread_mutex_unlock(&lock);
    }
    atomic_store(&syncing, 0);
}

/* a bow's fuse, copied ("" for none) */
static void fuse_at(int index, char out[NAME]) {
    out[0] = 0;
    if (index >= 0 && index < BOWS) {
        pthread_mutex_lock(&lock);
        snprintf(out, NAME, "%s", kept->at[index].material);
        pthread_mutex_unlock(&lock);
    }
}

static int fused_at(int index) {
    char m[NAME];
    fuse_at(index, m);
    return m[0] != 0;
}

/* ---- on the game's thread: fusing, the arrow ---- */
/* the player's EquipmentUser: its owner looked at once a second, a new one found again; others looked at once a
   second each, as many call */
static int is_player_user(uint64_t user) {
    const uint64_t t = now_ns();
    const size_t slot = (size_t)(user >> 4) % USERS;
    if (user == player_user ? t - player_checked_ns < RECHECK_NS
                            : other_user[slot] == user && t - other_ns[slot] < RECHECK_NS) {
        return user == player_user;
    }
    if (owned_by_player(user)) {
        player_user = user;
        player_checked_ns = t;
        return 1;
    }
    if (user == player_user) {
        player_user = 0;
    }
    other_user[slot] = user;
    other_ns[slot] = t;
    return 0;
}

static void note(const char *text, int bad) {
    host->note(text, bad);
    host->log("bow_fuse: %s", text);
}

/* the equipped bow's place, when the bow in hand is the pouch's equipped one; -1 otherwise */
static int equipped_place(uint64_t user) {
    char bow[NAME];
    int place = -1;
    game_actor_name(host, bow_of(user), bow, NAME);
    pthread_mutex_lock(&lock);
    if (bow[0] && kept->equip >= 0 && strcmp(kept->seen[kept->equip].name, bow) == 0) {
        place = kept->equip;
    }
    pthread_mutex_unlock(&lock);
    return place;
}

/* the cost: n of the material from the pouch (the one on the arrow stays that arrow's, as the menu picked it: a
   save puts it back in the pouch); 1 when paid */
static int pay(const char *what) {
    char text[200];
    const char *name = what;
    const int n = (int)lround(*cost);
    if (!((CanRemoveFn)(uintptr_t)AT(host, places[CAN_REMOVE]))(pouch_mgr(), &name, n, 0, 1)) {
        snprintf(text, sizeof text, "Bow fuse needs %d of this material (you have %d)", n, pouch_count(what));
        note(text, 1);
        return 0;
    }
    ((RemoveFn)(uintptr_t)AT(host, places[REMOVE]))(pouch_mgr(), &name, n, 1, POUCH_REASON_SCRA_BUILD, 0);
    return 1;
}

/* HB_BUTTON_ZL with a material on the arrow: the equipped bow fused with it */
static void fuse_now(uint64_t user) {
    char text[200];
    char had[NAME];
    sync_bows(1);
    const int place = equipped_place(user);
    fuse_at(place, had);
    if (place < 0 || !attached[0]) {
        return;
    }
    if (strcmp(had, attached) == 0) {
        note("The bow is fused with this material already", 0);
        return;
    }
    if (!pay(attached)) {
        return;
    }
    pthread_mutex_lock(&lock);
    Fuse *f = &kept->at[place];
    drop_icon(f->material[0] ? f->icon : -1);
    f->bow = kept->seen[place];
    snprintf(f->material, NAME, "%s", attached);
    f->icon = new_icon(f->bow.name, f->material);
    store_fuses();
    pthread_mutex_unlock(&lock);
    snprintf(material, sizeof material, "%s", attached);
    noted_none[0] = 0;
    snprintf(text, sizeof text, "Bow fused (%d used)", (int)lround(*cost));
    note(text, 0);
    host->log("bow_fuse: %s (place %d) fused with %s, icon %d", f->bow.name, place, attached, f->icon);
}

/* the menu's pick of the bow's material; a note (once) when the pouch has none to name */
static void pick_bows_material(void) {
    const int index = material_index(material);
    if (index >= 0) {
        ((UseFn)(uintptr_t)AT(host, places[USE]))(pouch_mgr(), index, POUCH_CATEGORY_MATERIAL);
        picks++;
    } else if (strcmp(noted_none, material) != 0) {
        note("Bow fuse: none of its material left to show (one is needed, none is used)", 1);
        snprintf(noted_none, sizeof noted_none, "%s", material);
    }
}

/* the nocked arrow: its material noted (for HB_BUTTON_ZL); without one, the bow's picked (once per arrow, once settled)
 */
static void follow_arrow(uint64_t user) {
    char now[NAME];
    sync_bows(0);
    fuse_at(*on ? equipped_place(user) : -1, now);
    if (strcmp(now, material) != 0) { /* written only when it changes: the pouch hooks read it */
        snprintf(material, sizeof material, "%s", now);
    }
    const uint64_t arrow = game_link_actor(host, ((NockedFn)(uintptr_t)AT(host, places[NOCKED]))(user));
    if (arrow != nocked_arrow) {
        nocked_arrow = arrow;
        nocked_ns = now_ns();
    }
    attached[0] = 0;
    if (!arrow) {
        return;
    }
    arrow_material(arrow, attached);
    if (attached[0]) {
        atomic_store(&attached_ns, now_ns());
        return;
    }
    if (material[0] && arrow != requested_arrow && now_ns() - nocked_ns >= SETTLE_NS) {
        requested_arrow = arrow;
        pick_bows_material();
    }
}

static void log_status(void) {
    host->log(
        "bow_fuse: player %s (its user %#llx), bow's material %s (%d in the pouch), on the arrow %s (%d), %u picked",
        player_user ? "found" : "not found yet",
        (unsigned long long)player_user,
        material[0] ? material : "-",
        material[0] ? pouch_count(material) : 0,
        attached[0] ? attached : "-",
        attached[0] ? pouch_count(attached) : 0,
        picks
    );
    pthread_mutex_lock(&lock);
    for (int i = 0; i < kept->nseen; i++) {
        const Fuse *f = &kept->at[i];
        host->log(
            "bow_fuse: place %d %s life %d%s%s%s (icon %d)",
            i,
            kept->seen[i].name,
            kept->seen[i].life,
            i == kept->equip ? " equipped" : "",
            f->material[0] ? ", fused with " : "",
            f->material,
            f->material[0] ? f->icon : -1
        );
    }
    pthread_mutex_unlock(&lock);
}

static void at_arrow_attachment(HBContext *c) {
    const uint64_t user = c->x[0];
    if (!is_player_user(user)) {
        return;
    }
    const uint64_t until = atomic_load(&fuse_until);
    if (until && (attached[0] || now_ns() > until)) { /* a material picked in the menu may still be on its way */
        atomic_store(&fuse_until, 0);
        if (attached[0] && *on) {
            fuse_now(user);
        }
    }
    const uint64_t t = now_ns();
    if (t - last_follow >= FOLLOW_NS) { /* many calls a frame: every few milliseconds is enough */
        last_follow = t;
        follow_arrow(user);
    }
    if (atomic_exchange(&status_pending, 0)) {
        log_status();
    }
}

/* the material named by a pouch call's x1 (&name); "" when it cannot be read */
static void call_material(const HBContext *c, char out[NAME]) {
    const uint64_t at = read64(c->x[1]);
    out[0] = 0;
    if (!at || !host->read(at, out, NAME - 1)) {
        out[0] = 0;
    }
    out[NAME - 1] = 0;
}

/* the arrow code's pouch check and take: the fused bow's material passes and is not taken */
static void at_check(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (*on && material[0] && strcmp(name, material) == 0) {
        c->x[0] = 1;
        c->skip = HB_SKIP;
    }
}

static void at_take(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (*on && material[0] && strcmp(name, material) == 0) {
        c->skip = HB_SKIP;
        snprintf(kept->untaken, NAME, "%s", name);
    } else if (strcmp(name, kept->untaken) == 0) { /* taken now: the untaken one was shot */
        kept->untaken[0] = 0;
    }
}

/* an unshot arrow's material goes back: one the pouch did not give is not given back */
static void at_give_back(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (name[0] && strcmp(name, kept->untaken) == 0) {
        c->skip = HB_SKIP;
        kept->untaken[0] = 0;
    }
}

/* ---- the stand-in attachment: the game data's getters ---- */
static int is_synth(const uint64_t *entry) {
    return entry && entry[0] == (uint64_t)(uintptr_t)kept->synth;
}

static int synth_place(const uint64_t *entry) {
    return (int)(uint32_t)entry[1];
}

static uint64_t my_struct(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash) {
    if (hash == GD_HASH_COMBINED && *on && entry && entry[0] && entry[0] == kept->bow_desc) {
        const int place = (int)(uint32_t)entry[1];
        if (fused_at(place)) {
            const uint64_t desc = (uint64_t)(uintptr_t)kept->synth;
            memcpy(out, &desc, 8);
            memcpy(out + 8, &place, 4);
            out[12] = 1;
            return 1;
        }
    }
    return gd_struct(data, out, entry, hash);
}

static uint64_t synth_name(const uint64_t *entry, const char **out, uint32_t hash) {
    const int place = synth_place(entry);
    if (hash != GD_HASH_NAME || place < 0 || place >= BOWS) {
        return 0;
    }
    *out = kept->at[place].material; /* stable storage; "" once unfused */
    return 1;
}

static uint64_t my_name(void *data, const char **out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_name(entry, out, hash) : gd_name(data, out, entry, hash);
}

static uint64_t my_name2(void *data, const char **out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_name(entry, out, hash) : gd_name2(data, out, entry, hash);
}

static uint64_t synth_int(const uint64_t *entry, int *out, uint32_t hash) {
    const int place = synth_place(entry);
    if (hash != GD_HASH_SERIAL_NUMBER || place < 0 || place >= BOWS || kept->at[place].icon < 0) {
        return 0;
    }
    *out = kept->at[place].icon;
    return 1;
}

static uint64_t my_int(void *data, int *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_int(entry, out, hash) : gd_int(data, out, entry, hash);
}

static uint64_t my_int2(void *data, int *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_int(entry, out, hash) : gd_int2(data, out, entry, hash);
}

static uint64_t synth_bool(const uint64_t *entry, uint8_t *out, uint32_t hash) {
    const int place = synth_place(entry);
    if (hash != GD_HASH_IS_VALID || place < 0 || place >= BOWS) {
        return 0;
    }
    *out = kept->at[place].icon >= 0;
    return 1;
}

static uint64_t my_bool(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_bool(entry, out, hash) : gd_bool(data, out, entry, hash);
}

static uint64_t my_bool2(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_bool(entry, out, hash) : gd_bool2(data, out, entry, hash);
}

/* "Destroy fused material" on a bow: unfused */
static void my_destroy(void *mgr, uint32_t category, int index) {
    if (category != POUCH_CATEGORY_BOW) {
        destroy(mgr, category, index);
        return;
    }
    pthread_mutex_lock(&lock);
    if (index >= 0 && index < BOWS && kept->at[index].material[0]) {
        host->log("bow_fuse: %s (place %d) unfused from %s", kept->at[index].bow.name, index, kept->at[index].material);
        drop_icon(kept->at[index].icon);
        memset(&kept->at[index], 0, sizeof kept->at[index]);
        kept->at[index].icon = -1;
        store_fuses();
    }
    pthread_mutex_unlock(&lock);
    atomic_store(&redraw, 1); /* the title unfused too, as a sword's is, once the item menu is closed */
}

static void at_menu_events(HBContext *c) {
    (void)c;
    if (menu && atomic_exchange(&redraw, 0)) {
        *(volatile uint8_t *)(uintptr_t)(menu + PAUSE_DETAIL_CACHED) =
            0; /* the shown item forgotten: all of it redrawn */
        ((void (*)(uint64_t))(uintptr_t)AT(host, places[DETAIL]))(menu);
    }
}

static void at_detail(HBContext *c) {
    menu = c->x[0];
}

/* ---- the pause menu's checks ---- */
/* the bows' item pass: the pouch looked at first; the bow's descriptor learned (the stand-in's key) */
static void at_bow_pass(HBContext *c) {
    uint64_t entry[2];
    pass_index = (int)c->x[2];
    sync_bows(0);
    if (item_entry(POUCH_CATEGORY_BOW, 0, entry)) {
        kept->bow_desc = entry[0];
    }
}

static void at_bow_cell(HBContext *c) {
    if (!*on || !fused_at(pass_index)) {
        return;
    }
    uint8_t *info = (uint8_t *)(uintptr_t)c->x[2];
    const uint32_t index = (uint32_t)pass_index;
    const uint32_t category = POUCH_CATEGORY_BOW;
    info[CELL_FUSED] = 1;
    memcpy(info + CELL_INDEX, &index, 4);
    memcpy(info + CELL_CATEGORY, &category, 4);
}

static void at_pane_check(HBContext *c) {
    if (*on && (uint32_t)c->x[21] == POUCH_CATEGORY_BOW && fused_at((int)c->x[22])) {
        c->skip = HB_SKIP; /* on to the attachment's part */
    }
}

static void at_title_check(HBContext *c) {
    if (*on && (uint32_t)c->x[8] == POUCH_CATEGORY_BOW && fused_at((int)read32(c->x[29] - 0x10))) {
        c->skip = HB_SKIP;
    }
}

static void at_actions_switch(HBContext *c) {
    if (*on && (uint32_t)c->x[8] == POUCH_CATEGORY_BOW && fused_at((int)c->x[21])) {
        c->x[10] = AT(host, places[ACTIONS_WEAPON]);
    }
}

/* a bow's fused name: its "_Name" for the "_BaseName" it lacks */
static void at_base_name(HBContext *c) {
    char *label = (char *)(uintptr_t)read64(c->x[2]);
    const size_t n = label ? strnlen(label, NAME) : 0;
    if (n > 9 && strncmp(label, "Weapon_Bow_", 11) == 0 && strcmp(label + n - 9, "_BaseName") == 0) {
        memcpy(label + n - 9, "_Name", 6);
    }
}

/* ---- HB_BUTTON_ZL while an arrow with a material is drawn: the fuse (that HB_BUTTON_ZL kept from the game until let
 * go) ---- */
static void pad(int style, int n, HBNpad *o) {
    (void)style;
    if (n < 1 || !*on) {
        return;
    }
    const int held = (o[0].buttons & HB_BUTTON_ZL) != 0;
    const int drawn = now_ns() - atomic_load(&attached_ns) < SEEN_NS;
    if (held && !atomic_load(&zl_was) && drawn) {
        atomic_store(&fuse_until, now_ns() + FUSE_WAIT_NS);
        atomic_store(&zl_masked, 1);
    }
    atomic_store(&zl_was, held);
    if (!held) {
        atomic_store(&zl_masked, 0);
    }
    for (int k = 0; k < n && atomic_load(&zl_masked); k++) {
        o[k].buttons &= ~(uint64_t)HB_BUTTON_ZL;
    }
}

/* "bowfuse": the state in the log (while aiming); "bowfuse clear": every bow unfused; "bowfuse migrate <slot>": that
   slot's old fuse file into the store now (as its load does), its fuses onto the bows */
static void command(const char *line) {
    if (strncmp(line, "bowfuse migrate ", 16) == 0) {
        const int slot = (int)strtol(line + 16, NULL, 10);
        store_loaded("store_loaded", &slot, sizeof slot);
    } else if (strcmp(line, "bowfuse") == 0) {
        atomic_store(&status_pending, 1);
    } else if (strcmp(line, "bowfuse clear") == 0) {
        pthread_mutex_lock(&lock);
        for (int i = 0; i < BOWS; i++) {
            drop_icon(kept->at[i].material[0] ? kept->at[i].icon : -1);
            memset(&kept->at[i], 0, sizeof kept->at[i]);
            kept->at[i].icon = -1;
        }
        store_fuses();
        pthread_mutex_unlock(&lock);
        host->log("bow_fuse: every bow unfused");
    }
}

/* the data folder (<home>/Library/Application Support/MacNativeGames/TOTK) */
static void data_dir(char *out, size_t size) {
    const char *home = getenv("HOME"); /* NOLINT(concurrency-mt-unsafe): set before the game starts, read only */
    snprintf(out, size, "%s/Library/Application Support/MacNativeGames/TOTK", home ? home : "");
}

/* the folders: the slots' old fuse files in controls.txt's folder's homebrew/ (the data's), the source icons in the
   data's, the captured ones in the profile's (TOTK_PROFILE_DIR or <data>/profile) */
static void find_paths(void) {
    const char *c = getenv("TOTK_CONTROLS");       /* NOLINT(concurrency-mt-unsafe): the same */
    const char *prof = getenv("TOTK_PROFILE_DIR"); /* NOLINT(concurrency-mt-unsafe): the same */
    char data[1000];
    char settings[1000];
    data_dir(data, sizeof data);
    snprintf(settings, sizeof settings, "%s", data);
    if (c && *c) {
        snprintf(settings, sizeof settings, "%s", c);
        *strrchr(settings, '/') = 0; /* NOLINT(clang-analyzer-core.NullDereference): a path to a file */
    }
    snprintf(slot_dir, sizeof slot_dir, "%s/homebrew/bow_fuse", settings);
    snprintf(icon_src, sizeof icon_src, "%s/homebrew/bow_fuse/icons", data);
    snprintf(icon_dir, sizeof icon_dir, "%s/cache/0/icon", prof && *prof ? prof : data);
    if (!(prof && *prof)) {
        snprintf(icon_dir, sizeof icon_dir, "%s/profile/cache/0/icon", data);
    }
}

/* every place by name, its word as the mapping has it: 1 when all are this game's */
static int game_as_known(const HBHost *h) {
    for (int i = 0; i < PLACES; i++) {
        places[i] = h->sym(PLACE_NAMES[i]);
        if (!places[i]) {
            return 0;
        }
    }
    return 1;
}

/* the getters replaced (their originals kept); 1 when all are */
static int replace_getters(const HBHost *h) {
    gd_struct = (StructFn)h->replace(places[GD_STRUCT], (const void *)my_struct);
    gd_name = (NameFn)h->replace(places[GD_NAME], (const void *)my_name);
    gd_name2 = (NameFn)h->replace(places[GD_NAME2], (const void *)my_name2);
    gd_int = (IntFn)h->replace(places[GD_INT], (const void *)my_int);
    gd_int2 = (IntFn)h->replace(places[GD_INT2], (const void *)my_int2);
    gd_bool = (BoolFn)h->replace(places[GD_BOOL], (const void *)my_bool);
    gd_bool2 = (BoolFn)h->replace(places[GD_BOOL2], (const void *)my_bool2);
    destroy = (DestroyFn)h->replace(places[DESTROY], (const void *)my_destroy);
    return gd_struct && gd_name && gd_name2 && gd_int && gd_int2 && gd_bool && gd_bool2 && destroy;
}

static int hook_all(const HBHost *h) {
    static const struct {
        int site;
        void (*fn)(HBContext *);
    } hooks[] = {
        {ARROW_ATTACHMENT, at_arrow_attachment},
        {CHECK, at_check},
        {TAKE, at_take},
        {GIVE_BACK, at_give_back},
        {RETURN, at_give_back},
        {BOW_PASS, at_bow_pass},
        {BOW_CELL, at_bow_cell},
        {PANE_CHECK, at_pane_check},
        {TITLE_CHECK, at_title_check},
        {ACTIONS_SWITCH, at_actions_switch},
        {BASE_NAME, at_base_name},
        {BASE_NAME2, at_base_name},
        {DETAIL, at_detail},
        {MENU_EVENTS, at_menu_events},
    };

    for (size_t i = 0; i < sizeof hooks / sizeof hooks[0]; i++) {
        if (!h->hook(places[hooks[i].site], hooks[i].fn)) {
            return 0;
        }
    }
    return 1;
}

MOD(bow_fuse, 60, "bow_fuse", "Fuse a material to a bow: its arrows get it free", "Bow fuse", NULL) {
    host = h;
    on = h->sw("bow_fuse");
    cost = h->value("bow_fuse.cost", "Bow fuse cost (materials)", 1, 41, 5); /* 1 to 41: the panel steps by 1 */
    kept = h->keep("bow_fuse.kept3", sizeof(Kept));
    if (!cost || !kept || h->size <= offsetof(HBHost, note) || !game_as_known(h)) {
        return 0;
    }
    if (!kept->nseen && !kept->icon_next) {
        for (int i = 0; i < BOWS; i++) {
            kept->at[i].icon = -1;
        }
        kept->equip = -1;
    }
    find_paths();
    sdk = sdk_use(h);
    if (!sdk) {
        return 0;
    }
    h->on_event("store_loaded", store_loaded);
    h->on_event("save_write", saved);
    h->on_pad(pad);
    h->on_command(command);
    return replace_getters(h) && hook_all(h);
}
