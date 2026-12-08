/* Every Korok on the map, the found ones checked. Hooks on the game's own instructions, each steering the game's own
   branch (the register or flag it tests) so every path stays the game's:
   - the found-flag tests (korok_seed_found_test: cbnz w8 to "shown"; korok_pair_found_test: b.ne to "hidden") write
     the icon's frame into the entry's spare byte +0x1e (-1 / 0 for a seed, 1 / 2 for a pair) and let it be shown;
   - both icon loops load that byte as the frame (map_icon_frame_load, x8 the entry; minimap_icon_frame_load, x22),
     signed (their ucvtf a nop), and refresh a shown icon whose frame differs (map_icon_shown_test,
     minimap_icon_shown_test: x21 the icon, x22 the entry; the icon's setter at its vtable + 0xd0);
   - the minimap's icon mask (minimap_icon_mask) gets the Korok kind, and its zoom test (minimap_zoom_test: cbz w8 to
     "shown") lets them through while the switch is on (on only with the map's).
   Switched off, the tests are the game's (a found Korok's frame plain). The game's own objects are read directly (as
   the game reads them there): the zoom test runs some 100,000 times a second with the map open. */
#include "../hb.h"

enum {
    FRAME = 0x1e,      /* the entry's spare byte: the icon's frame */
    KIND = 0x51,       /* the minimap entry's kind: bit 0 a Korok */
    ICON = 0x40,       /* the shown icon (x21 + this) */
    ICON_FRAME = 0x20, /* its frame now (a float) */
    SETTER = 0xd0,     /* its frame setter's place in its vtable */
    Z = 1U << 30,      /* nzcv's Z flag */
};

static const uint32_t *map_on, *mini_on;

/* the game's memory at a pointer it uses itself right there */
#define AT_GAME(type, a) (*(const volatile type *)(uintptr_t)(a))

static int8_t frame_of(uint64_t entry) {
    return AT_GAME(int8_t, entry + FRAME);
}

static void set_frame(uint64_t entry, int8_t f) {
    *(volatile int8_t *)(uintptr_t)(entry + FRAME) = f;
}

/* ldrb w8, [sp, #0xc] / cbnz w8, shown / b hidden (x20 the entry) */
static void at_seed(HBContext *c) {
    const int flag = (uint32_t)c->x[8] != 0;
    if (*map_on) {
        set_frame(c->x[20], (int8_t)(flag ? -1 : 0));
        c->x[8] = 1; /* shown (w8 is not read there) */
    } else if (flag) {
        set_frame(c->x[20], 0);
    }
}

/* cmp w8, w9 / b.ne hidden / shown (x20 the entry) */
static void at_pair(HBContext *c) {
    const int eq = (c->nzcv & Z) != 0;
    if (*map_on) {
        set_frame(c->x[20], eq ? 2 : 1);
        c->nzcv |= Z; /* shown (the flags are not read there) */
    } else if (eq) {
        set_frame(c->x[20], 1);
    }
}

/* ldr b0, [entry, #0x1d] (the icon's own frame): the entry's signed frame instead */
static void frame_load(HBContext *c, uint64_t entry) {
    const float f = (float)frame_of(entry);
    memset(c->q[0], 0, sizeof c->q[0]);
    memcpy(c->q[0], &f, sizeof f);
    c->skip = HB_SKIP;
}

static void at_map_frame(HBContext *c) {
    frame_load(c, c->x[8]);
}

static void at_mini_frame(HBContext *c) {
    frame_load(c, c->x[22]);
}

/* cbz x21, new icon: a shown icon whose frame is not the entry's gets it (x22 the entry) */
static void at_shown(HBContext *c) {
    const uint64_t icon = c->x[21] ? AT_GAME(uint64_t, c->x[21] + ICON) : 0;
    if (!icon) {
        return;
    }
    const float want = (float)frame_of(c->x[22]);
    if (want != AT_GAME(float, icon + ICON_FRAME)) {
        const uint64_t setter = AT_GAME(uint64_t, AT_GAME(uint64_t, icon) + SETTER);
        ((void (*)(uint64_t, float))(uintptr_t)setter)(icon, want);
    }
}

/* cbz w8, shown / hidden (x19 the entry): a Korok shown while the switch is on */
static void at_zoom(HBContext *c) {
    if ((uint32_t)c->x[8] && *mini_on && (AT_GAME(uint8_t, c->x[19] + KIND) & 1)) {
        c->x[8] = 0; /* shown (w8 is 0 there on the game's own way) */
    }
}

MOD(korok_map, 30, "korok_map", "Every Korok on the map (found ones checked)", "Koroks", NULL) {
    map_on = h->sw("korok_map");
    const uint32_t nop = 0xd503201fU; /* the frame is signed now: no ucvtf */
    const uint64_t convert = h->sym("map_icon_frame_convert");
    const uint64_t mini_convert = h->sym("minimap_icon_frame_convert");
    if (!convert || !mini_convert) {
        return 0;
    }
    h->patch(convert, &nop, 4);
    h->patch(mini_convert, &nop, 4);
    return h->hook(h->sym("korok_seed_found_test"), at_seed) && h->hook(h->sym("korok_pair_found_test"), at_pair)
        && h->hook(h->sym("map_icon_frame_load"), at_map_frame)
        && h->hook(h->sym("minimap_icon_frame_load"), at_mini_frame) && h->hook(h->sym("map_icon_shown_test"), at_shown)
        && h->hook(h->sym("minimap_icon_shown_test"), at_shown);
}

MOD(korok_minimap, 31, "korok_minimap", "On the minimap too", "Koroks", "korok_map") {
    mini_on = h->sw("korok_minimap");
    const uint32_t mask = 0xf2bffee8U; /* movk x8, #0xfff7, lsl #16: the Korok kind too (the game's #0xfef7) */
    const uint64_t at = h->sym("minimap_icon_mask");
    if (!at) {
        return 0;
    }
    h->patch(at, &mask, 4);
    return h->hook(h->sym("minimap_zoom_test"), at_zoom);
}
