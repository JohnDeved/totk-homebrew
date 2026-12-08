/* Every Korok on the map, the found ones checked: the found-flag tests (main+0x20fc7fc seed, +0x20fc858 pair) both pass
   and write the icon's frame to the entry's spare byte +0x1e (-1 / 0 seed found / missing, 1 / 2 pair missing / found),
   which both icon loops load (+0x734670, +0x91cfd0) and refresh on a shown icon (+0x734574, +0x91cad0). The minimap
   too: its icon mask (+0xb9ff8c) gets the Korok kind, its zoom test (+0x20fc720) lets them through while the switch is
   on (its switch is on only with the map's). */
#include "../hb.h"

enum {
    SEED,
    PAIR,
    LIVE,
    OPEN,
    KEEP,
    KEEP_MINI,
    SITES,
};

/* each site: where it is, 1.4.3's instruction there, where its veneer goes on */
static const uint64_t SITE[SITES] = {0x20fc7fc, 0x20fc858, 0x734670, 0x91cfd0, 0x734574, 0x91cad0};
static const uint32_t WANT[SITES] = {
    0x35000308U, /* cbnz w8, +0x60: a found seed is hidden */
    0x54fff661U, /* b.ne -0x134: a found pair is hidden */
    0x3d407500U, /* ldr b0, [x8, #0x1d]: the map loop's icon frame */
    0x3d4076c0U, /* ldr b0, [x22, #0x1d]: the minimap loop's */
    0xb4000635U, /* cbz x21, +0xc4: no icon shown yet (map) */
    0xb4001fb5U, /* cbz x21, +0x3f4: (minimap) */
};
static const uint64_t BACK[SITES] = {0x20fc85c, 0x20fc85c, 0x734674, 0x91cfd4, 0x734578, 0x91cad4};
static const uint64_t FRESH[2] = {0x734638, 0x91cec4}; /* the loops' "make a new icon" */

/* the found-flag tests (w8 the flag, x20 the entry): switched on, every one shown with its frame in +0x1e, checked
   when found; off, as the game (a found one shown, plain) */
static void put_seed(const HBHost *h, uint64_t s, uint64_t shown, uint64_t hidden) {
    uint32_t seed[14] = {
        a64_ldr_lit(s, s + 48, 9),  /* ldr x9, =the switch */
        0xb9400129U,                /* ldr w9, [x9] */
        a64_cbz(s + 8, s + 28, 9),  /* off: the game's test */
        0x7100011fU,                /* cmp w8, #0x0 */
        0x5a9f03e8U,                /* csetm w8, ne: -1 found (checked), 0 missing (plain) */
        0x39007a88U,                /* strb w8, [x20, #0x1e] */
        a64_b(s + 24, shown),       /* shown */
        a64_cbz(s + 28, s + 40, 8), /* off, missing: hidden */
        0x39007a9fU,                /* strb wzr, [x20, #0x1e]: off, found: plain */
        a64_b(s + 36, shown),       /* shown */
        a64_b(s + 40, hidden),      /* hidden */
    };
    a64_lit(seed, 12, h->sw("korok_map"));
    h->put(s, seed, sizeof seed);
}

static void put_pair(const HBHost *h, uint64_t p, uint64_t shown, uint64_t hidden) {
    uint32_t pair[14] = {
        a64_ldr_lit(p, p + 48, 9),    /* ldr x9, =the switch */
        0xb9400129U,                  /* ldr w9, [x9] */
        a64_cbz(p + 8, p + 28, 9),    /* off: the game's test */
        0x1a9f17e8U,                  /* cset w8, eq: found */
        0x11000508U,                  /* add w8, w8, #0x1: 2 found (checked), 1 missing (plain) */
        0x39007a88U,                  /* strb w8, [x20, #0x1e] */
        a64_b(p + 24, shown),         /* shown */
        a64_bcond(p + 28, p + 44, 1), /* off, missing (b.ne): hidden */
        0x52800028U,                  /* mov w8, #0x1: off, found: plain */
        0x39007a88U,                  /* strb w8, [x20, #0x1e] */
        a64_b(p + 40, shown),         /* shown */
        a64_b(p + 44, hidden),        /* hidden */
    };
    a64_lit(pair, 12, h->sw("korok_map"));
    h->put(p, pair, sizeof pair);
}

/* the icon loops: the entry's frame byte instead of the icon's */
static void put_frames(const HBHost *h, uint64_t live_at, uint64_t open_at) {
    const uint32_t live[3] = {
        0x39c07908U, /* ldrsb w8, [x8, #0x1e] */
        0x1e220100U, /* scvtf s0, w8 */
        a64_b(live_at + 8, AT(h, BACK[LIVE])),
    };
    const uint32_t open[3] = {
        0x39c07ac8U, /* ldrsb w8, [x22, #0x1e] */
        0x1e220100U, /* scvtf s0, w8 */
        a64_b(open_at + 8, AT(h, BACK[OPEN])),
    };
    h->put(live_at, live, sizeof live);
    h->put(open_at, open, sizeof open);
}

/* a shown icon whose frame differs from the entry's: the icon's setter ([x21 + 0x40], vtable + 0xd0) */
static void put_keep(const HBHost *h, int i, uint64_t k) {
    const uint32_t keep[12] = {
        0xb5000000U | a64_o19(k, k + 8) | 21, /* cbnz x21, +8: an icon */
        a64_b(k + 4, AT(h, FRESH[i])),        /* none: a new one */
        0xf94022a0U,                          /* ldr x0, [x21, #0x40] */
        0x39c07ac8U,                          /* ldrsb w8, [x22, #0x1e] */
        0x1e220100U,                          /* scvtf s0, w8 */
        0xbd402001U,                          /* ldr s1, [x0, #0x20]: its frame now */
        0x1e212000U,                          /* fcmp s0, s1 */
        a64_bcond(k + 28, k + 44, 0),         /* the same (b.eq) */
        0xf9400008U,                          /* ldr x8, [x0] */
        0xf9406908U,                          /* ldr x8, [x8, #0xd0] */
        0xd63f0100U,                          /* blr x8: the setter */
        a64_b(k + 44, AT(h, BACK[KEEP + i])), /* back */
    };
    h->put(k, keep, sizeof keep);
}

MOD(korok_map, 30, "korok_map", "Every Korok on the map (found ones checked)", "Koroks", NULL) {
    for (int i = 0; i < SITES; i++) {
        if (!h->expect(SITE[i], WANT[i])) {
            return 0;
        }
    }
    /* ucvtf s0, s0: the frame as unsigned (map) */
    if (!h->expect(0x734678, 0x7e21d800U)) {
        return 0;
    }
    /* (minimap) */
    if (!h->expect(0x91cfdc, 0x7e21d800U)) {
        return 0;
    }
    const uint64_t base = h->space(256);
    if (!base) {
        return 0;
    }
    const uint64_t v[SITES] = {base, base + 64, base + 128, base + 144, base + 160, base + 208};
    const uint64_t shown = AT(h, 0x20fc85c);
    const uint64_t hidden = AT(h, 0x20fc724);
    put_seed(h, v[SEED], shown, hidden);
    put_pair(h, v[PAIR], shown, hidden);
    put_frames(h, v[LIVE], v[OPEN]);
    put_keep(h, 0, v[KEEP]);
    put_keep(h, 1, v[KEEP_MINI]);
    for (int i = 0; i < SITES; i++) {
        /* (the loader takes back all a mod staged when it is out) */
        if (!h->jump(SITE[i], v[i])) {
            return 0;
        }
    }
    const uint32_t nop = 0xd503201fU; /* the frame is signed now: no ucvtf */
    h->patch(0x734678, &nop, 4);
    h->patch(0x91cfdc, &nop, 4);
    return 1;
}

MOD(korok_minimap, 31, "korok_minimap", "On the minimap too", "Koroks", "korok_map") {
    /* movk x8, #0xfef7, lsl #16: the minimap's kinds */
    if (!h->expect(0xb9ff8c, 0xf2bfdee8U)) {
        return 0;
    }
    /* cbz w8, +0x24: too far out to show */
    if (!h->expect(0x20fc720, 0x34000128U)) {
        return 0;
    }
    const uint64_t z = h->space(48);
    if (!z) {
        return 0;
    }
    const uint32_t mask = 0xf2bffee8U; /* movk x8, #0xfff7, lsl #16: the Korok kind too */
    uint32_t mini[10] = {
        a64_cbz(z, z + 28, 8),            /* the game's test: shown */
        a64_ldr_lit(z + 4, z + 32, 8),    /* ldr x8, =the switch */
        0xb9400108U,                      /* ldr w8, [x8] */
        a64_cbz(z + 12, z + 24, 8),       /* off: hidden */
        0x39414668U,                      /* ldrb w8, [x19, #0x51]: the kind */
        a64_tbz(z + 20, z + 28, 0, 8, 1), /* a Korok (bit 0): shown */
        a64_b(z + 24, AT(h, 0x20fc724)),  /* hidden */
        a64_b(z + 28, AT(h, 0x20fc744)),  /* shown */
    };
    a64_lit(mini, 8, h->sw("korok_minimap"));
    h->put(z, mini, sizeof mini);
    h->patch(0xb9ff8c, &mask, 4);
    return h->jump(0x20fc720, z);
}
