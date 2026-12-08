/* Bow fuse: a material fused to the bow; every arrow it draws gets that material, as if picked in the arrow-fuse menu,
   and none is taken for it. Fusing: aim, pick the material in the menu as usual, then ZL while it is on the arrow:
   bow_fuse.cost of it are taken and the bow (by its actor name) keeps it, in <data>/homebrew/bow_fuse.txt. The pouch
   needs at least one of it (the game's pick names the item); none is used. The one on the arrow when fusing counts
   toward the cost.

   The game (1.4.3): the menu's pick is pouch_use(mgr, index, category 5) (main+0x20afab4); while aiming it asks the
   player's EquipmentUser ([[player+0x228]+0x230]) to attach the material, which is spawned at the bow and attaches
   itself to the nocked arrow; that arrow's code checks the pouch (the bl to pouch_can_remove_by_name at
   main+0x1d1fdf8) and takes one (the bl to pouch_remove_by_name at main+0x1d1fa58). Here: equipment_arrow_attachment
   (main+0x4daa94, x0 the user; many calls a frame, on the game's thread) is hooked to follow the player's user: a
   nocked arrow (equipment_nocked_arrow, main+0x4dae80) without a material ([[arrow+0x228]+0x440]+0x130 links to an
   actor whose attachment state [[actor+0x228]+0x120]+0x420 is 4 on an arrow) gets the fused bow's, picked with
   pouch_use (the material's index from the game data, as pouch_use reads it); at the check and the take that material
   passes and is not taken, and when an arrow is not shot it is not given back: neither when another material is
   picked (the bl to pouch_add at main+0x1d1ffd4, in the arrow's routine that returns it) nor when the draw ends with
   it unused (the bl to pouch_add at main+0x1c95a2c, in the routine that returns an attachment let go). ZL is read in
   the controller hook and kept from the game while it fuses. */
#include "../hb.h"

#include <math.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

enum {
    ARROW_ATTACHMENT = 0x4daa94, /* equipment_arrow_attachment(user): hooked */
    NOCKED = 0x4dae80,           /* equipment_nocked_arrow(user): the nocked arrow's handle */
    CHECK = 0x1d1fdf8,           /* bl pouch_can_remove_by_name(mgr, &name, 1, 0, 1): hooked */
    TAKE = 0x1d1fa58,            /* bl pouch_remove_by_name(mgr, &name, 1, 1, 11, 0): hooked */
    GIVE_BACK = 0x1d1ffd4,       /* bl pouch_add(mgr, &name, ..., 1, 1, ...): an unshot arrow's material back: hooked */
    RETURN = 0x1c95a2c,          /* bl pouch_add(mgr, &name, ...): an attachment let go unused goes back: hooked */
    USE = 0x20afab4,             /* pouch_use(mgr, index, category): the menu's pick */
    CAN_REMOVE = 0xd62b58,
    REMOVE = 0x209b754,
    COUNT = 0x6e8368,        /* pouch_count_by_name(mgr, &name, 0) */
    CATEGORY_KEY = 0xd61a80, /* (mgr, category): the category's game-data key */
    ITEM_AT = 0x282ed8,      /* (game data, entry out, key, 0x4290322e, index): bit 0 when there is one */
    ITEM_NAME = 0x6e8e88,    /* (game data, const char **name out, entry, 0x25efa387): bit 0 when named */
    POUCH_MGR = 0x39601e8,   /* the pouch manager: **(main+this) */
    GAME_DATA = 0x395dff0,   /* the game data: **(main+this) */
    MATERIALS = 5,           /* the materials' pouch category */
    ITEMS = 420,             /* the indices looked at */
    REASON_ARROW = 11,       /* the arrow code's reason for taking one */
    BOW_SLOT = 3,
    ON_ARROW = 4, /* an attachment's state on an arrow */
    ZL = 1 << 8,
    BOWS = 32,
    NAME = 64,
    SEEN_NS = 200000000,       /* an arrow with a material seen this recently: ZL fuses it */
    FOLLOW_NS = 4000000,       /* the nocked arrow looked at every 4 ms */
    SETTLE_NS = 400000000,     /* the bow's material picked this long after the arrow is nocked */
    FUSE_WAIT_NS = 1000000000, /* ZL's fuse waits this long for a material picked in the menu to be on the arrow */
    RECHECK_NS = 1000000000,   /* a user's owner looked at again after this long */
    COUNT_NS = 1000000000,     /* the fused bows counted in the pouch this often */
    USERS = 8,                 /* the other users remembered as not the player's */
};

typedef struct {
    char bow[NAME], material[NAME];
} Fuse;

typedef struct {
    Fuse fuse[BOWS];
    int nfuse, loaded;
    char untaken[NAME]; /* the material on the arrow that the pouch did not give (the bow's): not given back either */
} Kept;                 /* across reloads; the fuses in the file across restarts */

typedef int (*CanRemoveFn)(void *mgr, const char **name, int n, int, int);
typedef void (*RemoveFn)(void *mgr, const char **name, int n, int, int reason, int);
typedef int (*CountFn)(void *mgr, const char **name, int);
typedef uint64_t (*UseFn)(void *mgr, int index, int category);
typedef uint64_t (*KeyFn)(void *mgr, int category);
typedef uint64_t (*ItemAtFn)(void *data, void *entry, uint64_t key, uint32_t hash, int index);
typedef uint64_t (*ItemNameFn)(void *data, const char **name, void *entry, uint32_t hash);
typedef uint64_t (*NockedFn)(uint64_t user);

static const HBHost *host;
static uint32_t *on;
static const double *cost;
static Kept *kept;
static char path[1100];

/* the game's thread */
static uint64_t player_user;                        /* the player's EquipmentUser (also read by the status) */
static uint64_t player_checked_ns;                  /* when its owner was last looked at */
static uint64_t other_user[USERS], other_ns[USERS]; /* users not the player's, when looked at */
static uint64_t counted_ns;                         /* when the fused bows were last counted in the pouch */
static uint64_t nocked_arrow, nocked_ns;            /* the arrow on the string, since when */
static uint64_t requested_arrow;                    /* the arrow the bow's material was picked for */
static uint64_t last_follow;                        /* when the arrow was last looked at */
static char material[NAME];          /* the equipped bow's material, "" for none (read by the pouch hooks) */
static char attached[NAME];          /* the nocked arrow's material, "" for none */
static char noted_none[NAME];        /* the material whose "none left" note was shown */
static unsigned picks;               /* the materials picked for arrows (the status) */
static _Atomic uint64_t attached_ns; /* when the nocked arrow last had a material (the controller hook) */
static _Atomic uint64_t fuse_until;  /* a ZL's fuse waits until then for a material on the arrow */
static _Atomic int status_pending, zl_was, zl_masked;

/* ---- reading the game ---- */
static uint64_t now_ns(void) {
    struct timespec ts;
    (void)clock_gettime(CLOCK_MONOTONIC, &ts);
    return ((uint64_t)ts.tv_sec * 1000000000ULL) + (uint64_t)ts.tv_nsec;
}

static uint64_t read64(uint64_t a) {
    uint64_t v = 0;
    return a && host->read(a, &v, 8) ? v : 0;
}

static uint32_t read32(uint64_t a) {
    uint32_t v = 0;
    return a && host->read(a, &v, 4) ? v : 0xffffffffU;
}

/* an actor's name ("" when it cannot be read) */
static void actor_name(uint64_t actor, char out[NAME]) {
    const uint64_t at = read64(actor + 0x18);
    out[0] = 0;
    if (!at || !host->read(at, out, NAME - 1)) {
        out[0] = 0;
    }
    out[NAME - 1] = 0;
}

/* the actor a handle (+8 object, +0x10 id) leads to, or 0 */
static uint64_t handle_actor(uint64_t handle) {
    const uint64_t obj = read64(handle + 8);
    const uint32_t id = read32(handle + 0x10);
    if (!obj || id == 0xffffffffU || read32(obj + 0x48) != id) {
        return 0;
    }
    return read64(obj + 0x40);
}

static int owned_by_player(uint64_t user) {
    char name[NAME];
    actor_name(read64(user + 0x18), name);
    return strcmp(name, "Player") == 0;
}

static uint64_t bow_of(uint64_t user) {
    return handle_actor(user + 0x20 + ((uint64_t)BOW_SLOT * 0x18));
}

/* the material on an arrow: the actor its component links to, while it is on the arrow; "" for none */
static void arrow_material(uint64_t arrow, char out[NAME]) {
    const uint64_t actor = handle_actor(read64(read64(read64(arrow + 0x228) + 0x440) + 0x130));
    out[0] = 0;
    if (actor && read32(read64(read64(actor + 0x228) + 0x120) + 0x420) == ON_ARROW) {
        actor_name(actor, out);
    }
}

/* ---- the pouch ---- */
static void *pouch_mgr(void) {
    return (void *)(uintptr_t)read64(read64(AT(host, POUCH_MGR)));
}

static int pouch_count(const char *what) {
    void *mgr = pouch_mgr();
    return mgr ? ((CountFn)(uintptr_t)AT(host, COUNT))(mgr, &what, 0) : 0;
}

/* a material's index in the pouch, as the menu's pick names it (pouch_use's own reads), or -1 for none of it */
static int material_index(const char *what) {
    void *mgr = pouch_mgr();
    void *data = (void *)(uintptr_t)read64(read64(AT(host, GAME_DATA)));
    if (!mgr || !data) {
        return -1;
    }
    const uint64_t key = ((KeyFn)(uintptr_t)AT(host, CATEGORY_KEY))(mgr, MATERIALS);
    for (int i = 0; i < ITEMS; i++) {
        uint64_t entry[2] = {0, 0};
        const char *name = NULL;
        if (!(((ItemAtFn)(uintptr_t)AT(host, ITEM_AT))(data, entry, key, 0x4290322eU, i) & 1)) {
            return -1;
        }
        const uint64_t named = ((ItemNameFn)(uintptr_t)AT(host, ITEM_NAME))(data, &name, entry, 0x25efa387U);
        if ((named & 1) && name && strcmp(name, what) == 0) {
            return i;
        }
    }
    return -1;
}

/* ---- the fuses: by bow, kept, and in the file ---- */
static const char *fused(const char *bow) {
    for (int i = 0; i < kept->nfuse; i++) {
        if (strcmp(kept->fuse[i].bow, bow) == 0) {
            return kept->fuse[i].material;
        }
    }
    return "";
}

static void save(void) {
    char tmp[1200];
    snprintf(tmp, sizeof tmp, "%s.new", path);
    FILE *f = fopen(tmp, "we");
    if (!f) {
        host->log("bow_fuse: %s not saved", path);
        return;
    }
    int ok = 1;
    for (int i = 0; i < kept->nfuse; i++) {
        ok &= fprintf(f, "%s %s\n", kept->fuse[i].bow, kept->fuse[i].material) > 0;
    }
    ok &= fclose(f) == 0;
    if (!ok || rename(tmp, path) != 0) {
        host->log("bow_fuse: %s not saved", path);
        (void)remove(tmp);
    }
}

static void load(void) {
    FILE *f = fopen(path, "re");
    char line[(2 * NAME) + 8];
    kept->nfuse = 0;
    while (f && kept->nfuse < BOWS && fgets(line, sizeof line, f)) {
        Fuse *x = &kept->fuse[kept->nfuse];
        if (sscanf(line, "%63s %63s", x->bow, x->material) == 2) { /* NOLINT(cert-err34-c): words, not numbers */
            kept->nfuse++;
        }
    }
    if (f) {
        (void)fclose(f); /* read only */
    }
}

static void set_fuse(const char *bow, const char *what) {
    int i = 0;
    while (i < kept->nfuse && strcmp(kept->fuse[i].bow, bow) != 0) {
        i++;
    }
    if (i == BOWS) {
        return;
    }
    if (i == kept->nfuse) {
        kept->nfuse++;
    }
    snprintf(kept->fuse[i].bow, NAME, "%s", bow);
    snprintf(kept->fuse[i].material, NAME, "%s", what);
    save();
}

static void unfuse(const char *bow) {
    for (int i = 0; i < kept->nfuse; i++) {
        if (strcmp(kept->fuse[i].bow, bow) == 0) {
            kept->fuse[i] = kept->fuse[--kept->nfuse];
            save();
            return;
        }
    }
}

/* ---- on the game's thread ---- */
/* the player's EquipmentUser: its owner looked at once a second, and a new one (after a load, a death) found again;
   other users' owners looked at once a second each, as many call */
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

/* a fused bow none of which the pouch holds any more (the last broke, or was dropped, sold or thrown): its fuse ends.
   The fuse is the bow kind's: while one of it is left, it stays. */
static void end_gone(void) {
    const uint64_t t = now_ns();
    if (t - counted_ns < COUNT_NS || !pouch_mgr()) {
        return;
    }
    counted_ns = t;
    for (int i = kept->nfuse - 1; i >= 0; i--) {
        if (pouch_count(kept->fuse[i].bow) == 0) {
            char text[200];
            snprintf(text, sizeof text, "Bow fuse ended: no %s left", kept->fuse[i].bow);
            host->note(text, 0);
            host->log("bow_fuse: no %s left, its fuse (%s) ended", kept->fuse[i].bow, kept->fuse[i].material);
            unfuse(kept->fuse[i].bow);
        }
    }
}

/* ZL with a material on the arrow: bow_fuse.cost of it used, the bow fused with it. The one on the arrow counts when
   the menu's pick took it (not when it was a fused bow's, untaken): it is not given back if the arrow is put away, as
   it is the bow's material now. */
static void fuse_now(uint64_t user) {
    char bow[NAME];
    char text[200];
    const char *name = attached;
    const int n = (int)lround(*cost);
    const int paid = strcmp(kept->untaken, attached) != 0; /* the one on the arrow */
    const int more = n - paid;
    actor_name(bow_of(user), bow);
    if (!bow[0] || !attached[0]) {
        return;
    }
    if (strcmp(fused(bow), attached) == 0) {
        snprintf(text, sizeof text, "The bow is fused with %s already", attached);
        host->note(text, 0);
        host->log("bow_fuse: %s", text);
        return;
    }
    if (more > 0 && !((CanRemoveFn)(uintptr_t)AT(host, CAN_REMOVE))(pouch_mgr(), &name, more, 0, 1)) {
        snprintf(text, sizeof text, "Bow fuse needs %d %s (you have %d)", n, attached, pouch_count(attached) + paid);
        host->note(text, 1);
        host->log("bow_fuse: %s", text);
        return;
    }
    if (more > 0) {
        ((RemoveFn)(uintptr_t)AT(host, REMOVE))(pouch_mgr(), &name, more, 1, REASON_ARROW, 0);
    }
    set_fuse(bow, attached);
    snprintf(material, sizeof material, "%s", attached);
    snprintf(kept->untaken, NAME, "%s", attached); /* the arrow's one is the cost's now */
    noted_none[0] = 0;
    snprintf(text, sizeof text, "Bow fused: %s (%d used)", attached, n);
    host->note(text, 0);
    host->log("bow_fuse: %s fused with %s, %d taken%s", bow, attached, more, paid ? " with the arrow's" : "");
}

/* the menu's pick of the bow's material; a note (once) when the pouch has none to name */
static void pick_bows_material(void) {
    const int index = material_index(material);
    if (index >= 0) {
        ((UseFn)(uintptr_t)AT(host, USE))(pouch_mgr(), index, MATERIALS);
        picks++;
    } else if (strcmp(noted_none, material) != 0) {
        char text[200];
        snprintf(text, sizeof text, "Bow fuse: no %s left to show (one is needed, none is used)", material);
        host->note(text, 1);
        snprintf(noted_none, sizeof noted_none, "%s", material);
    }
}

/* the nocked arrow: its material noted (for ZL); without one, the bow's picked (once per arrow, once settled) */
static void follow_arrow(uint64_t user) {
    char bow[NAME];
    actor_name(bow_of(user), bow);
    end_gone();
    const char *now = *on && bow[0] ? fused(bow) : "";
    if (strcmp(now, material) != 0) { /* written only when it changes: the pouch hooks read it */
        snprintf(material, sizeof material, "%s", now);
    }
    const uint64_t arrow = handle_actor(((NockedFn)(uintptr_t)AT(host, NOCKED))(user));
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
        "bow_fuse: player %s (its user %#llx), bow's material %s (%d in the pouch), on the arrow %s (%d), %u picked, "
        "%d "
        "bows fused (%s)",
        player_user ? "found" : "not found yet",
        (unsigned long long)player_user,
        material[0] ? material : "-",
        material[0] ? pouch_count(material) : 0,
        attached[0] ? attached : "-",
        attached[0] ? pouch_count(attached) : 0,
        picks,
        kept->nfuse,
        path
    );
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

static int is_bows_material(const char *name) {
    return *on && material[0] && strcmp(name, material) == 0;
}

/* the arrow code's pouch check and take: the fused bow's material passes and is not taken */
static void at_check(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (is_bows_material(name)) {
        c->x[0] = 1;
        c->skip = 1;
    }
}

static void at_take(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (is_bows_material(name)) {
        c->skip = 1;
        snprintf(kept->untaken, NAME, "%s", name);
    } else if (strcmp(name, kept->untaken) == 0) { /* taken now: the untaken one was shot */
        kept->untaken[0] = 0;
    }
}

/* the material of an arrow not shot (another material picked, the draw ended) goes back to the pouch: one the pouch
   did not give is not given back either (also once the bow or the switch has changed since) */
static void at_give_back(HBContext *c) {
    char name[NAME];
    call_material(c, name);
    if (name[0] && strcmp(name, kept->untaken) == 0) {
        c->skip = 1;
        kept->untaken[0] = 0;
    }
}

/* ---- ZL while an arrow with a material is drawn: the fuse (that ZL is kept from the game until let go) ---- */
static void pad(int style, int n, HBNpad *o) {
    (void)style;
    if (n < 1 || !*on) {
        return;
    }
    const int held = (o[0].buttons & ZL) != 0;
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
        o[k].buttons &= ~(uint64_t)ZL;
    }
}

/* "bowfuse": the state in the log; "bowfuse clear": every bow unfused */
static void command(const char *line) {
    if (strcmp(line, "bowfuse") == 0) {
        atomic_store(&status_pending, 1);
    } else if (strcmp(line, "bowfuse clear") == 0) {
        kept->nfuse = 0;
        save();
        host->log("bow_fuse: every bow unfused");
    }
}

/* <data>/homebrew/bow_fuse.txt, <data> beside controls.txt as the loader has it */
static void find_path(void) {
    const char *c = getenv("TOTK_CONTROLS"); /* NOLINT(concurrency-mt-unsafe): set before the game starts, read only */
    const char *home = getenv("HOME");       /* NOLINT(concurrency-mt-unsafe): the same */
    char data[1000];
    if (c && *c) {
        snprintf(data, sizeof data, "%s", c);
    } else {
        snprintf(data, sizeof data, "%s/Library/Application Support/MacNativeGames/TOTK/x", home ? home : "");
    }
    char *slash = strrchr(data, '/');
    if (slash) {
        *slash = 0;
    }
    snprintf(path, sizeof path, "%s/homebrew/bow_fuse.txt", data);
}

static int game_as_known(const HBHost *h) {
    return h->expect(ARROW_ATTACHMENT, 0xd10143ffU) && h->expect(CHECK, 0x97c10b58U) && h->expect(TAKE, 0x940def3fU)
        && h->expect(GIVE_BACK, 0x940de1b7U) && h->expect(RETURN, 0x94100b21U) && h->expect(USE, 0xd102c3ffU);
}

MOD(bow_fuse, 60, "bow_fuse", "Fuse a material to the bow: its arrows get it free", "Bow fuse", NULL) {
    host = h;
    on = h->sw("bow_fuse");
    cost = h->value("bow_fuse.cost", "Bow fuse cost (materials)", 1, 41, 5); /* 1 to 41: the panel steps by 1 */
    kept = h->keep("bow_fuse.kept", sizeof(Kept));
    if (!cost || !kept || h->size <= offsetof(HBHost, note) || !game_as_known(h)) {
        return 0;
    }
    find_path();
    if (!kept->loaded) {
        load();
        kept->loaded = 1;
    }
    h->on_pad(pad);
    h->on_command(command);
    return h->hook(ARROW_ATTACHMENT, at_arrow_attachment) && h->hook(CHECK, at_check) && h->hook(TAKE, at_take)
        && h->hook(GIVE_BACK, at_give_back) && h->hook(RETURN, at_give_back);
}
