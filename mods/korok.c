/* Every Korok on the map, the found ones checked. Hooks on the game's own instructions, each steering the game's own
   branch (the register or flag it tests) so every path stays the game's:
   - the found-flag tests (korok_seed_found_test: cbnz w8 to "shown"; korok_pair_found_test: b.ne to "hidden") write
     the icon's frame into the entry's spare byte (MAP_ENTRY_SPARE) (-1 / 0 for a seed, 1 / 2 for a pair) and let it be
   shown;
   - both icon loops load that byte as the frame (map_icon_frame_load, x8 the entry; minimap_icon_frame_load, x22),
     signed (their ucvtf a nop), and refresh a shown icon whose frame differs (map_icon_shown_test,
     minimap_icon_shown_test: x21 the icon, x22 the entry; the icon's setter MAP_ICON_SET_FRAME);
   - the minimap's icon mask (minimap_icon_mask) gets the Korok kind, and its zoom test (minimap_zoom_test: cbz w8 to
     "shown") lets them through while the switch is on (on only with the map's).
   Switched off, the tests are the game's (a found Korok's frame plain). The game's own objects are read directly (as
   the game reads them there): the zoom test runs some 100,000 times a second with the map open. */
#include <zonai/game.h>

enum {
    FRAME = MAP_ENTRY_SPARE, /* the icon's frame: the entry's spare byte */
};

static const uint32_t *map_on, *mini_on;

static int8_t frame_of(uint64_t entry) {
    return GAME(int8_t, entry + FRAME);
}

static void set_frame(uint64_t entry, int8_t f) {
    GAME(int8_t, entry + FRAME) = f;
}

/* ldrb w8, [sp, #0xc] / cbnz w8, shown / b hidden (x20 the entry) */
static void at_seed(ZNContext *c) {
    const int flag = (uint32_t)c->x[8] != 0;
    if (*map_on) {
        set_frame(c->x[20], (int8_t)(flag ? -1 : 0));
        c->x[8] = 1; /* shown (w8 is not read there) */
    } else if (flag) {
        set_frame(c->x[20], 0);
    }
}

/* cmp w8, w9 / b.ne hidden / shown (x20 the entry) */
static void at_pair(ZNContext *c) {
    const int eq = (c->nzcv & ZN_NZCV_Z) != 0;
    if (*map_on) {
        set_frame(c->x[20], eq ? 2 : 1);
        c->nzcv |= ZN_NZCV_Z; /* shown (the flags are not read there) */
    } else if (eq) {
        set_frame(c->x[20], 1);
    }
}

/* ldr b0, [entry, #MAP_ENTRY_FRAME] (the icon's own frame): the entry's signed frame instead */
static void frame_load(ZNContext *c, uint64_t entry) {
    zn_set_q_f(c, 0, (float)frame_of(entry));
    c->skip = ZN_SKIP;
}

static void at_map_frame(ZNContext *c) {
    frame_load(c, c->x[8]);
}

static void at_mini_frame(ZNContext *c) {
    frame_load(c, c->x[22]);
}

/* cbz x21, new icon: a shown icon whose frame is not the entry's gets it (x22 the entry) */
static void at_shown(ZNContext *c) {
    const uint64_t icon = c->x[21] ? GAME(uint64_t, c->x[21] + MAP_HOLDER_ICON) : 0;
    if (!icon) {
        return;
    }
    const float want = (float)frame_of(c->x[22]);
    if (want != GAME(float, icon + MAP_ICON_FRAME)) {
        const uint64_t setter = GAME(uint64_t, GAME(uint64_t, icon) + MAP_ICON_SET_FRAME);
        ((void (*)(uint64_t, float))(uintptr_t)setter)(icon, want);
    }
}

/* cbz w8, shown / hidden (x19 the entry): a Korok shown while the switch is on */
static void at_zoom(ZNContext *c) {
    if ((uint32_t)c->x[8] && *mini_on && (GAME(uint8_t, c->x[19] + MINIMAP_ENTRY_KIND) & 1)) {
        c->x[8] = 0; /* shown (w8 is 0 there on the game's own way) */
    }
}

static const ZNSite MAP[] = {
    ZN_PATCH("map_icon_frame_convert", ZN_NOP), /* the frame is signed now: no ucvtf */
    ZN_PATCH("minimap_icon_frame_convert", ZN_NOP),
    ZN_HOOK("korok_seed_found_test", at_seed),
    ZN_HOOK("korok_pair_found_test", at_pair),
    ZN_HOOK("map_icon_frame_load", at_map_frame),
    ZN_HOOK("minimap_icon_frame_load", at_mini_frame),
    ZN_HOOK("map_icon_shown_test", at_shown),
    ZN_HOOK("minimap_icon_shown_test", at_shown),
};

static const ZNSite MINIMAP[] = {
    ZN_PATCH("minimap_icon_mask", 0xf2bffee8U), /* movk x8, #0xfff7, lsl #16: the Korok kind too (the game's #0xfef7) */
    ZN_HOOK("minimap_zoom_test", at_zoom),
};

ZN_MOD(korok_map, 30, "korok_map", "Every Korok on the map (found ones checked)", "Koroks", NULL) {
    map_on = h->sw("korok_map");
    return ZN_SITES(MAP);
}

ZN_MOD(korok_minimap, 31, "korok_minimap", "On the minimap too", "Koroks", "korok_map") {
    mini_on = h->sw("korok_minimap");
    return ZN_SITES(MINIMAP);
}
