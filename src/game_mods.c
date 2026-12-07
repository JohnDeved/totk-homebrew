/* The mods that are only the game's own code changed: no shield wear surfing on a cart (HB_CART_SURF) and every Korok on
   the map and minimap, the found ones checked (HB_KOROK_MAP, HB_KOROK_MINIMAP). The same veneers as the fork had
   (MacNativeGames games/totk/runtime/homebrew_mods.h, where the findings are written up), now outside main: each site's
   word is checked to be 1.4.3's own first, so a site anyone else patched (upstream, a cheat) turns its mod off instead. */
#include "a64.h"
#include "hb.h"

/* ---- no shield wear while surfing on a cart ----
   main+0x2b5050 loads the held shield's ShieldSurfingDamageRatio (+0x6f4) into the player's wear accumulator, and
   main+0x301958 loads it as a surf hit's factor. Each goes through a veneer that makes it 0 when the switch is on and the
   shield is fused (+0x50c) with something the game treats as slippery (bit 8 of the fuse's surf flags at +0x240). */
static void cart_surf(void) {
    if (hb_env_off(HB_CART_SURF)) { fprintf(stderr, "[homebrew] cart surfing: off (TOTK_CART_SURF=0)\n"); return; }
    const uint64_t site = 0x2b5050, site2 = 0x301958;
    if (!hb_expect(HB_CART_SURF, "cart surfing", site, 0xbd46f400u) || !hb_expect(HB_CART_SURF, "cart surfing", site2, 0xbd46f520u)) return;
    const uint64_t v = hb_veneer(48 + 64, "cart surfing"), v2 = v + 48;
    if (!v) { hb_unavailable(HB_CART_SURF, "no room for its code"); return; }
    uint32_t w[12] = {   /* the accumulator: x0 the shield component, x8 free */
        0xbd46f400u,                        /* ldr s0, [x0, #0x6f4] (the instruction replaced) */
        a64_ldr_lit(v + 4, v + 40, 8),      /* ldr x8, the switch */
        0xb9400108u,                        /* ldr w8, [x8] */
        a64_cbz(v + 12, v + 36, 8),         /* cbz w8, out */
        0x39543008u,                        /* ldrb w8, [x0, #0x50c]: fused? */
        a64_cbz(v + 20, v + 36, 8),
        0xb9424008u,                        /* ldr w8, [x0, #0x240]: the fuse's surf flags */
        a64_tbz(v + 28, v + 36, 8, 8, 0),   /* tbz w8, #8, out: not slipperinessUp */
        0x1e2703e0u,                        /* fmov s0, wzr: no wear */
        a64_b(v + 36, M(site + 4)), 0, 0};  /* out: back; the switch's address */
    a64_lit(w, 10, &g_hb_on[HB_CART_SURF]);
    uint32_t w2[14] = {   /* the surf hit's factor: x9 the shield component, w8 the request byte (live) */
        0xbd46f520u,                        /* ldr s0, [x9, #0x6f4] (the instruction replaced) */
        0xf81f0feau,                        /* str x10, [sp, #-16]! */
        a64_ldr_lit(v2 + 8, v2 + 48, 10),   /* ldr x10, the switch */
        0xb940014au,                        /* ldr w10, [x10] */
        a64_cbz(v2 + 16, v2 + 40, 10),
        0x3954312au,                        /* ldrb w10, [x9, #0x50c] */
        a64_cbz(v2 + 24, v2 + 40, 10),
        0xb942412au,                        /* ldr w10, [x9, #0x240] */
        a64_tbz(v2 + 32, v2 + 40, 8, 10, 0),
        0x1e2703e0u,                        /* fmov s0, wzr */
        0xf84107eau,                        /* restore: ldr x10, [sp], #16 */
        a64_b(v2 + 44, M(site2 + 4)), 0, 0};
    a64_lit(w2, 12, &g_hb_on[HB_CART_SURF]);
    const uint32_t jump = a64_b(M(site), v), jump2 = a64_b(M(site2), v2);
    if (!jump || !jump2 || !w[9] || !w2[11]) { hb_unavailable(HB_CART_SURF, "its code is out of a branch's reach"); return; }
    hb_veneer_put(v, w, sizeof w); hb_veneer_put(v2, w2, sizeof w2);
    hb_main_later(site, &jump, 4); hb_main_later(site2, &jump2, 4);
    hb_installed(HB_CART_SURF);
    fprintf(stderr, "[homebrew] 1.4.3 cart surfing: no shield wear while surfing on a cart, sled, mine cart or ice fuse (main+%#llx, +%#llx)\n",
            (unsigned long long)site, (unsigned long long)site2);
}

/* ---- every Korok on the map, the found ones marked; on the minimap too ----
   The map's Korok entries (32 bytes: +0x1d the kind, 0 a seed, 1 a pair; +0x1e spare) pass main+0x20fc6c8 only when
   found (a seed's flag at main+0x20fc7fc, a pair's at main+0x20fc858). Here both outcomes pass, and the veneer writes the
   icon's frame to +0x1e: -1 a found seed, 0 a missing one, 1 a missing pair, 2 a found pair; the frame loads of both icon
   loops (main+0x734670, +0x91cfd0) take it from there (ldrsb + scvtf; the ucvtf after them a nop). Switched off the
   veneers hide a missing Korok and give a found one its kind, as the game. The icon loops' "already has an icon" tests
   (main+0x734574, +0x91cad0) go through a veneer that calls the frame setter when the shown frame differs, so a Korok
   found while shown gets its check mark at once. The minimap: movk at main+0xb9ff8c adds the Korok kind to its icon mask,
   and main+0x20fc720 lets a Korok through at the minimap's zoom while both switches are on. */
static void korok_keep(uint32_t w[12], uint64_t k, uint64_t fresh, uint64_t back) {
    const uint32_t keep[12] = {
        a64_cbnz_x(k, k + 8, 21),           /* cbnz x21, has one */
        a64_b(k + 4, fresh),                /* none yet: the game's hand-out */
        0xf94022a0u,                        /* ldr x0, [x21, #0x40]: the icon's Type animator */
        0x39c07ac8u,                        /* ldrsb w8, [x22, #0x1e]: the frame the entry wants */
        0x1e220100u,                        /* scvtf s0, w8 */
        0xbd402001u,                        /* ldr s1, [x0, #0x20]: the frame it shows */
        0x1e212000u,                        /* fcmp s0, s1 */
        a64_bcond(k + 28, k + 44, 0),       /* b.eq on */
        0xf9400008u,                        /* ldr x8, [x0] */
        0xf9406908u,                        /* ldr x8, [x8, #0xd0]: the setter */
        0xd63f0100u,                        /* blr x8 */
        a64_b(k + 44, back)};               /* on */
    memcpy(w, keep, sizeof keep);
}
static void korok_map(void) {
    if (hb_env_off(HB_KOROK_MAP)) { fprintf(stderr, "[homebrew] Korok map: off (TOTK_KOROK_MAP=0)\n"); return; }
    enum { SEED, PAIR, LIVE, OPEN, KEEP, KEEP_MINI, SITES };
    static const uint64_t site[SITES] = {0x20fc7fc, 0x20fc858, 0x734670, 0x91cfd0, 0x734574, 0x91cad0},
                          back[SITES] = {0x20fc85c, 0x20fc85c, 0x734674, 0x91cfd4, 0x734578, 0x91cad4},
                          fresh[2] = {0x734638, 0x91cec4}, conv[2] = {0x734678, 0x91cfdc}, shown = 0x20fc85c, hidden = 0x20fc724;
    static const uint32_t want[SITES] = {0x35000308u, 0x54fff661u, 0x3d407500u, 0x3d4076c0u, 0xb4000635u, 0xb4001fb5u};
    for (int i = 0; i < SITES; i++) if (!hb_expect(HB_KOROK_MAP, "Korok map", site[i], want[i])) return;
    for (int i = 0; i < 2; i++) if (!hb_expect(HB_KOROK_MAP, "Korok map", conv[i], 0x7e21d800u)) return;
    const uint64_t base = hb_veneer(64 + 64 + 16 + 16 + 48 + 48, "Korok map");
    if (!base) { hb_unavailable(HB_KOROK_MAP, "no room for its code"); return; }
    const uint64_t v[SITES] = {base, base + 64, base + 128, base + 144, base + 160, base + 208}, s = v[SEED], p = v[PAIR];
    uint32_t seed[14] = {   /* w8: the seed's bool flag; x20 the entry */
        a64_ldr_lit(s, s + 48, 9),          /* ldr x9, the switch */
        0xb9400129u,                        /* ldr w9, [x9] */
        a64_cbz(s + 8, s + 28, 9),          /* cbz w9, off */
        0x7100011fu,                        /* cmp w8, #0 */
        0x5a9f03e8u,                        /* csetm w8, ne: found -1, missing 0 */
        0x39007a88u,                        /* strb w8, [x20, #0x1e] */
        a64_b(s + 24, M(shown)),
        a64_cbz(s + 28, s + 40, 8),         /* off: cbz w8, hide */
        0x39007a9fu,                        /* strb wzr, [x20, #0x1e] */
        a64_b(s + 36, M(shown)),
        a64_b(s + 40, M(hidden)),           /* hide */
        0, 0, 0};
    a64_lit(seed, 12, &g_hb_on[HB_KOROK_MAP]);
    uint32_t pair[14] = {   /* flags: the pair's enum flag compared with its last state */
        a64_ldr_lit(p, p + 48, 9),
        0xb9400129u,
        a64_cbz(p + 8, p + 28, 9),
        0x1a9f17e8u,                        /* cset w8, eq */
        0x11000508u,                        /* add w8, w8, #1: missing 1, found 2 */
        0x39007a88u,
        a64_b(p + 24, M(shown)),
        a64_bcond(p + 28, p + 44, 1),       /* off: b.ne hide */
        0x52800028u,                        /* mov w8, #1 */
        0x39007a88u,
        a64_b(p + 40, M(shown)),
        a64_b(p + 44, M(hidden)),
        0, 0};
    a64_lit(pair, 12, &g_hb_on[HB_KOROK_MAP]);
    const uint32_t live[3] = {0x39c07908u, 0x1e220100u, a64_b(v[LIVE] + 8, M(back[LIVE]))};   /* ldrsb w8, [x8, #0x1e]; scvtf s0, w8 */
    const uint32_t open[3] = {0x39c07ac8u, 0x1e220100u, a64_b(v[OPEN] + 8, M(back[OPEN]))};   /* ldrsb w8, [x22, #0x1e]; scvtf s0, w8 */
    uint32_t keep[2][12];
    for (int i = 0; i < 2; i++) korok_keep(keep[i], v[KEEP + i], M(fresh[i]), M(back[KEEP + i]));
    uint32_t jumps[SITES];
    for (int i = 0; i < SITES; i++) if (!(jumps[i] = a64_b(M(site[i]), v[i]))) { hb_unavailable(HB_KOROK_MAP, "out of a branch's reach"); return; }
    hb_veneer_put(v[SEED], seed, sizeof seed); hb_veneer_put(v[PAIR], pair, sizeof pair);
    hb_veneer_put(v[LIVE], live, sizeof live); hb_veneer_put(v[OPEN], open, sizeof open);
    hb_veneer_put(v[KEEP], keep[0], sizeof keep[0]); hb_veneer_put(v[KEEP_MINI], keep[1], sizeof keep[1]);
    const uint32_t nop = 0xd503201fu;
    for (int i = 0; i < SITES; i++) hb_main_later(site[i], &jumps[i], 4);
    for (int i = 0; i < 2; i++) hb_main_later(conv[i], &nop, 4);
    hb_installed(HB_KOROK_MAP);
    fprintf(stderr, "[homebrew] 1.4.3 Korok map: every Korok on the map, found ones at frame -1 / 2 of their Type animation, kept current on a shown icon\n");

    if (hb_env_off(HB_KOROK_MINIMAP)) { fprintf(stderr, "[homebrew] Korok map: not on the minimap (TOTK_KOROK_MINIMAP=0)\n"); return; }
    if (!hb_expect(HB_KOROK_MINIMAP, "Korok minimap", 0xb9ff8c, 0xf2bfdee8u) || !hb_expect(HB_KOROK_MINIMAP, "Korok minimap", 0x20fc720, 0x34000128u)) return;
    const uint64_t z = hb_veneer(48, "Korok minimap");
    if (!z) { hb_unavailable(HB_KOROK_MINIMAP, "no room for its code"); return; }
    uint32_t mini[10] = {   /* w8: the zoom level; x19 the map state */
        a64_cbz(z, z + 28, 8),              /* cbz w8, ok: the map's closest zoom */
        a64_ldr_lit(z + 4, z + 32, 8),      /* ldr x8, the switch */
        0xb9400108u,
        a64_cbz(z + 12, z + 24, 8),         /* cbz w8, fail */
        0x39414668u,                        /* ldrb w8, [x19, #0x51] */
        a64_tbz(z + 20, z + 28, 0, 8, 1),   /* tbnz w8, #0, ok: the minimap */
        a64_b(z + 24, M(0x20fc724)),        /* fail: no icon */
        a64_b(z + 28, M(0x20fc744)),        /* ok: on to the position test */
        0, 0};
    a64_lit(mini, 8, &g_hb_korok_minimap);
    const uint32_t mask = 0xf2bffee8u, jump = a64_b(M(0x20fc720), z);
    if (!jump) { hb_unavailable(HB_KOROK_MINIMAP, "out of a branch's reach"); return; }
    hb_veneer_put(z, mini, sizeof mini);
    hb_main_later(0xb9ff8c, &mask, 4); hb_main_later(0x20fc720, &jump, 4);
    hb_installed(HB_KOROK_MINIMAP);
    fprintf(stderr, "[homebrew] 1.4.3 Korok map: on the minimap too (main+0xb9ff8c, +0x20fc720)\n");
}

void hb_game_mods_install(void) {
    cart_surf();
    korok_map();
}
