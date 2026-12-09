/* Bow fuse: a material fused to one bow in the pouch, the way swords and shields are fused. Every arrow that bow draws
   gets the material, as if picked in the arrow-fuse menu, and none is taken for it. Fusing: aim with the bow, pick
   the material in the menu as usual, then ZN_BUTTON_ZL while it is on the arrow: bow_fuse.cost of it are taken from the
   pouch. The pouch shows it like a fused shield (a captured icon made here, the fused name, "Destroy fused material"
   unfusing it). A fuse is the SDK's pouch tag "bow_fuse" on the bow ("<material> <icon>"): the SDK follows it as the
   pouch changes and keeps it with the save. How the game does it, and how this mod steers it: mods/README.md. */
#include <zonai/game.h>
#include <zonai/sdk.h>

#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <ImageIO/ImageIO.h>
#include <math.h>
#include <os/lock.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

/* the game's places bow_fuse calls or reads (its hooks and replaced functions: SITES, below) */
#define PLACES(X, F)                                                                                           \
    X(pause_actions_weapon_case)                         /* the actions switch's weapons' and shields' case */ \
    F(equipment_nocked_arrow, uint64_t, (uint64_t user)) /* the nocked arrow's handle */                       \
    F(pause_item_details, void, (uint64_t menu))         /* the item details' update */
ZN_PLACES(game, PLACES)

enum {
    BOWS = GD_SIZE_POUCH_BOW_CONTENT, /* the pouch's bows at most */
    NAME = SDK_NAME,
    NAMES = 256,  /* materials' names the game was given (kept: it may hold them) */
    ICONS = 1000, /* icon numbers: Bow_000 .. Bow_999 */
    ICON_PX = 144,
};

static const uint64_t SEEN_NS = ZN_MS(200);   /* an arrow with a material seen this recently: ZL fuses it */
static const uint64_t FOLLOW_NS = ZN_MS(4);   /* the nocked arrow looked at every 4 ms */
static const uint64_t SETTLE_NS = ZN_MS(400); /* the bow's material picked this long after the arrow is nocked */
static const uint64_t FUSE_WAIT_NS = ZN_S(1); /* ZL's fuse waits this long for a material picked in the menu */

typedef struct {
    char material[NAME]; /* "" for none */
    int icon;            /* its captured icon's number, -1 for none */
} Fuse;                  /* a bow's tag, read */

typedef struct {
    int icon_next;           /* the next icon number tried */
    char untaken[NAME];      /* the material on the arrow the pouch did not give (a fused bow's): not given back */
    uint64_t bow_desc;       /* Pouch.Bow.Content's descriptor (a bow's entry's first word) */
    uint64_t synth[4];       /* the stand-in attachment's descriptor: zeroed, so other getters find no field */
    _Atomic int nnames;      /* names used */
    char names[NAMES][NAME]; /* the fused names given to the game: each written once, never changed */
} Kept;                      /* across reloads */

typedef uint64_t (*StructFn)(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*NameFn)(void *data, const char **out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*IntFn)(void *data, int *out, const uint64_t *entry, uint32_t hash);
typedef uint64_t (*BoolFn)(void *data, uint8_t *out, const uint64_t *entry, uint32_t hash);
typedef void (*DestroyFn)(void *mgr, uint32_t category, int index);

static const SDK *sdk;
static uint32_t *on;
static const double *cost;
static Kept *kept;
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER; /* a fuse made or taken off: its icon's number with it */
static os_unfair_lock names_lock = OS_UNFAIR_LOCK_INIT;  /* kept->names grown */
static char icon_src[1100], icon_dir[1100];

/* the game's originals */
static StructFn gd_struct;
static NameFn gd_name, gd_name2;
static IntFn gd_int, gd_int2;
static BoolFn gd_bool, gd_bool2;
static DestroyFn destroy;

/* the game's thread */
static uint64_t nocked_arrow, nocked_ns, requested_arrow;
static char material[NAME]; /* the equipped bow's material, "" for none (read by the pouch hooks: names) */
static char attached[NAME]; /* the nocked arrow's material, "" for none (names) */
static os_unfair_lock names =
    OS_UNFAIR_LOCK_INIT; /* material and attached: the pouch hooks read them on other threads */
static char noted_none[NAME];
static unsigned picks;
static int pass_index;        /* the bows' item pass: its bow */
static _Atomic uint64_t menu; /* the pause menu while it is open (the item details' update's x0), else 0 */
static _Atomic int redraw;    /* the details to redraw on the next frame (a bow unfused) */
static _Atomic uint64_t attached_ns, fuse_until, last_follow;
static _Atomic int status_pending, zl_was;

/* material and attached: written by the arrow's hook, read by the pouch hooks on the game's other threads */
static void name_set(char *name, const char *text) {
    os_unfair_lock_lock(&names);
    snprintf(name, NAME, "%s", text);
    os_unfair_lock_unlock(&names);
}

static void name_get(const char *name, char out[NAME]) {
    os_unfair_lock_lock(&names);
    snprintf(out, NAME, "%s", name);
    os_unfair_lock_unlock(&names);
}

/* ---- reading the game ---- */
static uint64_t bow_of(uint64_t user) {
    return game_equipped(user, DYNAMIC_EQUIPMENT_SLOT_BOW);
}

/* the material on an arrow, while it is on the arrow; "" for none */
static void arrow_material(uint64_t arrow, char out[NAME]) {
    const uint64_t components = game_u64(arrow + ACTOR_COMPONENTS);
    const uint64_t actor = game_link_actor(game_u64(game_u64(components + COMPONENTS_ARROW) + ARROW_MATERIAL_LINK));
    out[0] = 0;
    if (actor
        && game_u32(game_u64(game_u64(actor + ACTOR_COMPONENTS) + COMPONENTS_ATTACHMENT) + ATTACHMENT_STATE)
               == ATTACHMENT_ON_ARROW) {
        game_actor_name(actor, out, NAME);
    }
}

/* ---- the fuses: the bows' tags ---- */
/* a tag's text ("<material> <icon>", the icon -1 or left out for none) into f: 1, or 0 */
static int parse_fuse(const char *v, Fuse *f) {
    const char *space = strchr(v, ' ');
    const size_t len = space ? (size_t)(space - v) : strlen(v);
    char *end = NULL;
    f->material[0] = 0;
    f->icon = -1;
    if (!len || len >= NAME) {
        return 0;
    }
    memcpy(f->material, v, len);
    f->material[len] = 0;
    const long icon = space ? strtol(space + 1, &end, 10) : -1;
    f->icon = space && end != space + 1 ? (int)icon : -1;
    return 1;
}

/* a bow's fuse: 1 when it has one */
static int fuse_of(int place, Fuse *f) {
    char v[SDK_NAME] = "";
    if (place < 0 || place >= BOWS || !sdk->pouch_tag_get(POUCH_CATEGORY_BOW, place, "bow_fuse", v)) {
        v[0] = 0;
    }
    return parse_fuse(v, f);
}

static int fused_at(int place) {
    Fuse f;
    return fuse_of(place, &f);
}

/* a bow's fuse set ("" material: taken off): 1 when the SDK took it */
static int set_fuse(int place, const char *with, int icon) {
    char v[SDK_NAME] = "";
    if (with[0]) {
        snprintf(v, sizeof v, "%s %d", with, icon);
    }
    return sdk->pouch_tag_set(POUCH_CATEGORY_BOW, place, "bow_fuse", v);
}

/* a bow's name in the pouch ("" for none) */
static void bow_name(int place, char out[NAME]) {
    if (place < 0 || !sdk_gd_stringf(sdk, out, "Pouch.Bow.Content[%d].Name", place)) {
        out[0] = 0;
    }
}

/* a material's name where it never changes once written: the game reads a fused name through the pointer it is given
   ("" when the table is full) */
static const char *interned(const char *name) {
    const char *found = "";
    os_unfair_lock_lock(&names_lock);
    const int n = atomic_load(&kept->nnames);
    for (int i = 0; i < n && !found[0]; i++) {
        found = strcmp(kept->names[i], name) == 0 ? kept->names[i] : "";
    }
    if (!found[0] && n < NAMES && name[0]) {
        snprintf(kept->names[n], NAME, "%s", name);
        atomic_store(&kept->nnames, n + 1);
        found = kept->names[n];
    }
    os_unfair_lock_unlock(&names_lock);
    return found;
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
    Fuse f;
    for (int i = 0; i < BOWS; i++) {
        if (fuse_of(i, &f) && f.icon == number) {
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

/* a bow unfused, its icon dropped (the lock held): 1 when it was fused */
static int unfuse_locked(int place) {
    Fuse f;
    char bow[NAME];
    if (!fuse_of(place, &f)) {
        return 0;
    }
    bow_name(place, bow);
    drop_icon(f.icon);
    (void)set_fuse(place, "", -1);
    ZN_LOG("%s (place %d) unfused from %s", bow, place, f.material);
    return 1;
}

/* ---- on the game's thread: fusing, the arrow ---- */
/* the equipped bow's place, when the bow in hand is the pouch's equipped one; -1 otherwise */
static int equipped_place(uint64_t user) {
    char bow[NAME];
    char pouch[NAME];
    game_actor_name(bow_of(user), bow, NAME);
    const int place = sdk->pouch_equipped(POUCH_CATEGORY_BOW);
    bow_name(place, pouch);
    return bow[0] && strcmp(pouch, bow) == 0 ? place : -1;
}

/* the cost: n of the material from the pouch (the one on the arrow stays that arrow's, as the menu picked it: a
   save puts it back in the pouch); 1 when paid */
static int pay(const char *what, int n) {
    if (!sdk->pouch_remove(what, n, POUCH_REASON_SCRA_BUILD)) {
        ZN_NOTE(1, "Bow fuse needs %d of this material (you have %d)", n, sdk->pouch_count_now(what));
        return 0;
    }
    return 1;
}

/* ZN_BUTTON_ZL with a material on the arrow: the equipped bow fused with it */
static void fuse_now(uint64_t user) {
    Fuse had;
    char with[NAME];
    char bow[NAME];
    const int place = equipped_place(user);
    (void)fuse_of(place, &had);
    name_get(attached, with);
    if (place < 0 || !with[0]) {
        return;
    }
    if (strcmp(had.material, with) == 0) {
        zn_host->note("The bow is fused with this material already", 0);
        return;
    }
    const int n = (int)lround(*cost); /* read once: the note says what was taken */
    if (!pay(with, n)) {
        return;
    }
    bow_name(place, bow);
    ZN_LOCKED(&lock) {
        drop_icon(had.material[0] ? had.icon : -1);
        const int icon = new_icon(bow, with);
        if (set_fuse(place, with, icon)) {
            ZN_LOG("%s (place %d) fused with %s, icon %d", bow, place, with, icon);
        }
    }
    name_set(material, with);
    noted_none[0] = 0;
    ZN_NOTE(0, "Bow fused (%d used)", n);
}

/* the menu's pick of the bow's material; a note (once) when the pouch has none to name */
static void pick_bows_material(const char *bows) {
    const int index = sdk->pouch_index(POUCH_CATEGORY_MATERIAL, bows);
    if (index >= 0 && sdk->pouch_use(POUCH_CATEGORY_MATERIAL, index)) {
        picks++;
    } else if (index < 0 && strcmp(noted_none, bows) != 0) {
        zn_host->note("Bow fuse: none of its material left to show (one is needed, none is used)", 1);
        snprintf(noted_none, sizeof noted_none, "%s", bows);
    }
}

/* the nocked arrow: its material noted (for ZN_BUTTON_ZL); without one, the bow's picked (once per arrow, once settled)
 */
static void follow_arrow(uint64_t user) {
    char now[NAME];
    char was[NAME];
    char on_arrow[NAME] = "";
    Fuse f;
    (void)fuse_of(*on ? equipped_place(user) : -1, &f);
    snprintf(now, NAME, "%s", f.material);
    name_get(material, was);
    if (strcmp(now, was) != 0) { /* written only when it changes: the pouch hooks read it */
        name_set(material, now);
    }
    const uint64_t arrow = game_link_actor(game.equipment_nocked_arrow(user));
    if (arrow != nocked_arrow) {
        nocked_arrow = arrow;
        nocked_ns = zn_now_ns();
    }
    if (arrow) {
        arrow_material(arrow, on_arrow);
    }
    name_set(attached, on_arrow);
    if (!arrow) {
        return;
    }
    if (on_arrow[0]) {
        atomic_store(&attached_ns, zn_now_ns());
        return;
    }
    if (now[0] && arrow != requested_arrow && zn_now_ns() - nocked_ns >= SETTLE_NS) {
        requested_arrow = arrow;
        pick_bows_material(now);
    }
}

/* each bow's place, name, life and fuse */
static void log_places(void) {
    SDKItem bows[BOWS];
    const int n = sdk_pouch_items(sdk, POUCH_CATEGORY_BOW, bows, BOWS);
    const int equip = sdk->pouch_equipped(POUCH_CATEGORY_BOW);
    for (int i = 0; i < n; i++) {
        Fuse f;
        const int fused = fuse_of(i, &f);
        ZN_LOG(
            "place %d %s life %d%s%s%s (icon %d)",
            i,
            bows[i].name,
            bows[i].count,
            i == equip ? " equipped" : "",
            fused ? ", fused with " : "",
            f.material,
            f.icon
        );
    }
}

static void log_status(void) {
    const uint64_t user = sdk->player_equip_user();
    char bows[NAME];
    char on_arrow[NAME];
    name_get(material, bows);
    name_get(attached, on_arrow);
    ZN_LOG(
        "player %s (its user %#llx), bow's material %s (%d in the pouch), on the arrow %s (%d), %u picked",
        user ? "found" : "not found yet",
        (unsigned long long)user,
        bows[0] ? bows : "-",
        bows[0] ? sdk->pouch_count_now(bows) : 0,
        on_arrow[0] ? on_arrow : "-",
        on_arrow[0] ? sdk->pouch_count_now(on_arrow) : 0,
        picks
    );
    log_places();
}

static void at_arrow_attachment(ZNContext *c) {
    const uint64_t user = c->x[0];
    if (!user || user != sdk->player_equip_user()) {
        return;
    }
    const uint64_t until = atomic_load(&fuse_until);
    char on_arrow[NAME];
    name_get(attached, on_arrow);
    if (until && (on_arrow[0] || zn_now_ns() > until)) { /* a material picked in the menu may still be on its way */
        atomic_store(&fuse_until, 0);
        if (on_arrow[0] && *on) {
            fuse_now(user);
        }
    }
    if (zn_every(&last_follow, FOLLOW_NS)) { /* many calls a frame: every few milliseconds is enough */
        follow_arrow(user);
    }
    if (atomic_exchange(&status_pending, 0)) {
        log_status();
    }
}

/* the material named by a pouch call's x1 (&name); "" when it cannot be read */
static void call_material(const ZNContext *c, char out[NAME]) {
    (void)game_cstr(c->x[1], out, NAME);
}

/* the arrow code's pouch check and take: the fused bow's material passes and is not taken */
/* the call's material is the fused bow's */
static int is_bows_material(const char *name) {
    char bows[NAME];
    name_get(material, bows);
    return *on && bows[0] && strcmp(name, bows) == 0;
}

static void at_check(ZNContext *c) {
    char name[NAME];
    call_material(c, name);
    if (is_bows_material(name)) {
        c->x[0] = 1;
        c->skip = ZN_SKIP;
    }
}

static void at_take(ZNContext *c) {
    char name[NAME];
    call_material(c, name);
    if (is_bows_material(name)) {
        c->skip = ZN_SKIP;
        snprintf(kept->untaken, NAME, "%s", name);
    } else if (strcmp(name, kept->untaken) == 0) { /* taken now: the untaken one was shot */
        kept->untaken[0] = 0;
    }
}

/* an unshot arrow's material goes back: one the pouch did not give is not given back */
static void at_give_back(ZNContext *c) {
    char name[NAME];
    call_material(c, name);
    if (name[0] && strcmp(name, kept->untaken) == 0) {
        c->skip = ZN_SKIP;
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
    Fuse f;
    if (hash != GD_HASH_NAME) {
        return 0;
    }
    (void)fuse_of(synth_place(entry), &f);
    *out = interned(f.material); /* never changed once written: "" once unfused */
    return 1;
}

static uint64_t my_name(void *data, const char **out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_name(entry, out, hash) : gd_name(data, out, entry, hash);
}

static uint64_t my_name2(void *data, const char **out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_name(entry, out, hash) : gd_name2(data, out, entry, hash);
}

static uint64_t synth_int(const uint64_t *entry, int *out, uint32_t hash) {
    Fuse f;
    if (hash != GD_HASH_SERIAL_NUMBER || !fuse_of(synth_place(entry), &f) || f.icon < 0) {
        return 0;
    }
    *out = f.icon;
    return 1;
}

static uint64_t my_int(void *data, int *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_int(entry, out, hash) : gd_int(data, out, entry, hash);
}

static uint64_t my_int2(void *data, int *out, const uint64_t *entry, uint32_t hash) {
    return is_synth(entry) ? synth_int(entry, out, hash) : gd_int2(data, out, entry, hash);
}

static uint64_t synth_bool(const uint64_t *entry, uint8_t *out, uint32_t hash) {
    Fuse f;
    if (hash != GD_HASH_IS_VALID) {
        return 0;
    }
    *out = fuse_of(synth_place(entry), &f) && f.icon >= 0;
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
    ZN_LOCKED(&lock) {
        if (unfuse_locked(index)) {
            atomic_store(&redraw, 1); /* the title unfused too, as a sword's is, once the item menu is closed */
        }
    }
}

static void at_menu_events(ZNContext *c) {
    (void)c;
    const uint64_t open = atomic_load(&menu); /* 0 once the menu closed: its object may be gone */
    if (open && atomic_exchange(&redraw, 0)) {
        GAME(uint8_t, open + PAUSE_DETAIL_CACHED) = 0; /* the shown item forgotten: all of it redrawn */
        game.pause_item_details(open);
    }
}

static void at_detail(ZNContext *c) {
    atomic_store(&menu, c->x[0]);
}

/* ---- the pause menu's checks ---- */
/* the bows' item pass: its bow; the bows' descriptor learned (the stand-in's key) */
static void at_bow_pass(ZNContext *c) {
    pass_index = (int)c->x[2];
    const uint64_t record = sdk->gd_record("Pouch.Bow.Content[0].Name");
    if (record) {
        kept->bow_desc = record;
    }
}

static void at_bow_cell(ZNContext *c) {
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

static void at_pane_check(ZNContext *c) {
    if (*on && (uint32_t)c->x[21] == POUCH_CATEGORY_BOW && fused_at((int)c->x[22])) {
        c->skip = ZN_SKIP; /* on to the attachment's part */
    }
}

static void at_title_check(ZNContext *c) {
    if (*on && (uint32_t)c->x[8] == POUCH_CATEGORY_BOW && fused_at((int)game_u32(c->x[29] - 0x10))) {
        c->skip = ZN_SKIP;
    }
}

static void at_actions_switch(ZNContext *c) {
    if (*on && (uint32_t)c->x[8] == POUCH_CATEGORY_BOW && fused_at((int)c->x[21])) {
        c->x[10] = AT(zn_host, game.at.pause_actions_weapon_case);
    }
}

/* a bow's fused name: its "_Name" for the "_BaseName" it lacks */
static void at_base_name(ZNContext *c) {
    char text[NAME];
    if (!game_cstr(c->x[2], text, sizeof text)) { /* read fault-safe first: the label is the game's */
        return;
    }
    const size_t n = strlen(text);
    const uint64_t label = game_u64(c->x[2]);
    if (label && n > 9 && strncmp(text, "Weapon_Bow_", 11) == 0 && strcmp(text + n - 9, "_BaseName") == 0) {
        memcpy((char *)(uintptr_t)(label + n - 9), "_Name", 6);
    }
}

/* ---- ZL while an arrow with a material is drawn: the fuse (ZL kept from the game until it is let go) ---- */
static void pad(int style, int n, ZNNpad *o) {
    (void)style;
    if (n < 1 || !*on) {
        return;
    }
    const int held = (o[0].buttons & ZN_BUTTON_ZL) != 0;
    if (held && !atomic_exchange(&zl_was, held) && zn_now_ns() - atomic_load(&attached_ns) < SEEN_NS) {
        atomic_store(&fuse_until, zn_now_ns() + FUSE_WAIT_NS);
        zn_host->hold_back(ZN_BUTTON_ZL); /* from the next read; this one: */
        for (int k = 0; k < n; k++) {
            o[k].buttons &= ~(uint64_t)ZN_BUTTON_ZL;
        }
    }
    atomic_store(&zl_was, held);
}

/* ---- the SDK's events ---- */
static void menu_closed(const char *name, const void *data, size_t n) {
    (void)name;
    (void)data;
    (void)n;
    atomic_store(&menu, 0);
    atomic_store(&redraw, 0);
}

/* a fused bow gone from the pouch (its tag dropped: "to": -1): its icon with it */
static void tag_moved(const char *name, const void *data, size_t n) {
    const char *json = data;
    const char *value = n && json[n - 1] == 0 ? strstr(json, "\"value\": \"") : NULL;
    Fuse f = {"", -1};
    (void)name;
    if (!value || !strstr(json, "\"mod\": \"bow_fuse\"") || !strstr(json, "\"to\": -1")
        || !parse_fuse(value + 10, &f)) {
        return;
    }
    ZN_LOCKED(&lock) {
        drop_icon(f.icon);
    }
    ZN_LOG("a bow fused with %s gone from the pouch", f.material);
}

/* the fuses kept before the SDK's tags ("fuse.<place>" in bow_fuse's store) onto their bows, once */
static void old_fuses(void) {
    for (int i = 0; i < BOWS; i++) {
        char key[16];
        char bow[NAME];
        char was[NAME];
        char with[NAME];
        int life = 0;
        int value = 0;
        int icon = -1;
        unsigned type = 0;
        snprintf(key, sizeof key, "fuse.%d", i);
        if (sdk_store_scanf(sdk, key, "%d %u %d %63s %63s %d", &life, &type, &value, was, with, &icon) == 6) {
            bow_name(i, bow);
            if (strcmp(bow, was) == 0 && !fused_at(i) && set_fuse(i, with, icon)) {
                ZN_LOG("%s (place %d): its fuse with %s now the SDK's tag", bow, i, with);
            }
        }
        (void)sdk->store_set("bow_fuse", key, "");
    }
}

/* a save applied: its fuses are the bows' tags now; their icons made again (the cache may have lost them) */
static void game_loaded(const char *name, const void *data, size_t n) {
    (void)name;
    (void)data;
    (void)n;
    old_fuses();
    ZN_LOCKED(&lock) {
        for (int i = 0; i < BOWS; i++) {
            Fuse f;
            char bow[NAME];
            bow_name(i, bow);
            if (fuse_of(i, &f) && f.icon >= 0 && !make_icon(bow, f.material, f.icon)) {
                (void)set_fuse(i, f.material, -1);
            }
        }
    }
}

/* "bowfuse": the state in the log (while aiming); "bowfuse clear": every bow unfused */
static void command(const char *line) {
    if (strcmp(line, "bowfuse") == 0) {
        atomic_store(&status_pending, 1);
    } else if (strcmp(line, "bowfuse clear") == 0) {
        ZN_LOCKED(&lock) {
            for (int i = 0; i < BOWS; i++) {
                (void)unfuse_locked(i);
            }
        }
        ZN_LOG("every bow unfused");
    }
}

/* the replaced getters (their originals kept), then the hooks */
static const ZNSite SITES[] = {
    ZN_REPLACE("game_data_struct_field", my_struct, &gd_struct),
    ZN_REPLACE("game_data_item_name", my_name, &gd_name),
    ZN_REPLACE("game_data_string2", my_name2, &gd_name2),
    ZN_REPLACE("game_data_int", my_int, &gd_int),
    ZN_REPLACE("game_data_int2", my_int2, &gd_int2),
    ZN_REPLACE("game_data_bool", my_bool, &gd_bool),
    ZN_REPLACE("game_data_bool2", my_bool2, &gd_bool2),
    ZN_REPLACE("pouch_destroy_attachment", my_destroy, &destroy),
    ZN_HOOK("equipment_arrow_attachment", at_arrow_attachment),
    ZN_HOOK("arrow_material_check", at_check),
    ZN_HOOK("arrow_material_take", at_take),
    ZN_HOOK("arrow_material_give_back_call", at_give_back),
    ZN_HOOK("attachment_return_call", at_give_back),
    ZN_HOOK("pause_bow_item_pass", at_bow_pass),
    ZN_HOOK("pause_bow_cell_setup_call", at_bow_cell),
    ZN_HOOK("pause_details_category_test", at_pane_check),
    ZN_HOOK("pause_title_category_test", at_title_check),
    ZN_HOOK("pause_actions_switch", at_actions_switch),
    ZN_HOOK("fused_name_base_lookup", at_base_name),
    ZN_HOOK("fused_name_base_lookup2", at_base_name),
    ZN_HOOK("pause_item_details", at_detail),
    ZN_HOOK("pause_menu_events", at_menu_events),
};

ZN_MOD(bow_fuse, 60, "bow_fuse", "Fuse a material to a bow: its arrows get it free", "Bow fuse", NULL) {
    int fresh = 0;
    on = h->sw("bow_fuse");
    cost = h->value("bow_fuse.cost", "Bow fuse cost (materials)", 1, 41, 5); /* 1 to 41: the panel steps by 1 */
    kept = h->keep_fresh("bow_fuse.kept4", sizeof(Kept), &fresh);
    sdk = sdk_use(h);
    if (!cost || !kept || !sdk || !game_resolve()) {
        return 0;
    }
    (void)h->path(ZN_DIR_USER, "zonai/bow_fuse/icons", icon_src, sizeof icon_src);
    (void)h->path(ZN_DIR_PROFILE, "cache/0/icon", icon_dir, sizeof icon_dir);
    h->on_event("game_loaded", game_loaded);
    h->on_event("pouch_tag", tag_moved);
    h->on_event("menu_close", menu_closed);
    h->on_pad(pad);
    h->on_command(command);
    return ZN_SITES(SITES);
}
