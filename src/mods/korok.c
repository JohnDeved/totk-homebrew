/* Every Korok on the map, the found ones checked: the found-flag tests (main+0x20fc7fc seed, +0x20fc858 pair) both pass
   and write the icon's frame to the entry's spare byte +0x1e (-1 / 0 seed found / missing, 1 / 2 pair missing / found),
   which both icon loops load (+0x734670, +0x91cfd0) and refresh on a shown icon (+0x734574, +0x91cad0). The minimap
   too: its icon mask (+0xb9ff8c) gets the Korok kind, its zoom test (+0x20fc720) lets them through while the switch is
   on (its switch is on only with the map's). */
#include "../hb.h"
MOD(korok_map, 30, "korok_map", "Every Korok on the map (found ones checked)", "Koroks", NULL) {
    enum { SEED, PAIR, LIVE, OPEN, KEEP, KEEP_MINI, SITES };
    static const uint64_t site[SITES] = {0x20fc7fc, 0x20fc858, 0x734670, 0x91cfd0, 0x734574, 0x91cad0},
                          back[SITES] = {0x20fc85c, 0x20fc85c, 0x734674, 0x91cfd4, 0x734578, 0x91cad4},
                          fresh[2] = {0x734638, 0x91cec4};
    static const uint32_t want[SITES] = {0x35000308u, 0x54fff661u, 0x3d407500u, 0x3d4076c0u, 0xb4000635u, 0xb4001fb5u};
    const uint64_t shown = AT(h, 0x20fc85c), hidden = AT(h, 0x20fc724);
    uint64_t base;
    for (int i = 0; i < SITES; i++)
        if (!h->expect(site[i], want[i])) return 0;
    if (!h->expect(0x734678, 0x7e21d800u) || !h->expect(0x91cfdc, 0x7e21d800u) || !(base = h->space(256))) return 0;
    const uint64_t v[SITES] = {base, base + 64, base + 128, base + 144, base + 160, base + 208}, s = v[SEED],
                   p = v[PAIR];
    uint32_t seed[14] = {a64_ldr_lit(s, s + 48, 9),
                         0xb9400129u,
                         a64_cbz(s + 8, s + 28, 9),
                         0x7100011fu,
                         0x5a9f03e8u,
                         0x39007a88u,
                         a64_b(s + 24, shown),
                         a64_cbz(s + 28, s + 40, 8),
                         0x39007a9fu,
                         a64_b(s + 36, shown),
                         a64_b(s + 40, hidden)};
    uint32_t pair[14] = {a64_ldr_lit(p, p + 48, 9),
                         0xb9400129u,
                         a64_cbz(p + 8, p + 28, 9),
                         0x1a9f17e8u,
                         0x11000508u,
                         0x39007a88u,
                         a64_b(p + 24, shown),
                         a64_bcond(p + 28, p + 44, 1),
                         0x52800028u,
                         0x39007a88u,
                         a64_b(p + 40, shown),
                         a64_b(p + 44, hidden)};
    const uint32_t live[3] = {0x39c07908u, 0x1e220100u, a64_b(v[LIVE] + 8, AT(h, back[LIVE]))},
                   open[3] = {0x39c07ac8u, 0x1e220100u, a64_b(v[OPEN] + 8, AT(h, back[OPEN]))};
    a64_lit(seed, 12, h->sw("korok_map"));
    a64_lit(pair, 12, h->sw("korok_map"));
    h->put(s, seed, sizeof seed);
    h->put(p, pair, sizeof pair);
    h->put(v[LIVE], live, sizeof live);
    h->put(v[OPEN], open, sizeof open);
    for (int i = 0; i < 2;
         i++) { /* a shown icon whose frame differs from the entry's: the setter ([x21+0x40] vtable +0xd0) */
        const uint64_t k = v[KEEP + i];
        const uint32_t keep[12] = {0xb5000000u | a64_o19(k, k + 8) | 21,
                                   a64_b(k + 4, AT(h, fresh[i])),
                                   0xf94022a0u,
                                   0x39c07ac8u,
                                   0x1e220100u,
                                   0xbd402001u,
                                   0x1e212000u,
                                   a64_bcond(k + 28, k + 44, 0),
                                   0xf9400008u,
                                   0xf9406908u,
                                   0xd63f0100u,
                                   a64_b(k + 44, AT(h, back[KEEP + i]))};
        h->put(k, keep, sizeof keep);
    }
    const uint32_t nop = 0xd503201fu;
    for (int i = 0; i < SITES; i++)
        if (!h->jump(site[i], v[i])) return 0; /* (the loader takes back all a mod staged when it is out) */
    h->patch(0x734678, &nop, 4);
    h->patch(0x91cfdc, &nop, 4);
    return 1;
}
MOD(korok_minimap, 31, "korok_minimap", "On the minimap too", "Koroks", "korok_map") {
    uint64_t z;
    const uint32_t mask = 0xf2bffee8u;
    if (!h->expect(0xb9ff8c, 0xf2bfdee8u) || !h->expect(0x20fc720, 0x34000128u) || !(z = h->space(48))) return 0;
    uint32_t mini[10] = {a64_cbz(z, z + 28, 8),
                         a64_ldr_lit(z + 4, z + 32, 8),
                         0xb9400108u,
                         a64_cbz(z + 12, z + 24, 8),
                         0x39414668u,
                         a64_tbz(z + 20, z + 28, 0, 8, 1),
                         a64_b(z + 24, AT(h, 0x20fc724)),
                         a64_b(z + 28, AT(h, 0x20fc744))};
    a64_lit(mini, 8, h->sw("korok_minimap"));
    h->put(z, mini, sizeof mini);
    h->patch(0xb9ff8c, &mask, 4);
    return h->jump(0x20fc720, z);
}
