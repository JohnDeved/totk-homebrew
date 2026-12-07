/* No shield wear surfing on a cart: the surf wear ratio (+0x6f4) is 0 for a shield fused (+0x50c) with something
   slippery (bit 8 of +0x240), at the wear accumulator (main+0x2b5050) and a surf hit's factor (main+0x301958). */
#include "../hb.h"
MOD(cart_surf, 20, "cart_surf", "No shield wear surfing on carts, sleds, ice", "Shield surfing", NULL) {
    uint64_t v, v2;
    if (!h->expect(0x2b5050, 0xbd46f400u) || !h->expect(0x301958, 0xbd46f520u) || !(v = h->space(112))) return 0;
    v2 = v + 48;
    uint32_t w[12] = {0xbd46f400u, a64_ldr_lit(v + 4, v + 40, 8), 0xb9400108u, a64_cbz(v + 12, v + 36, 8),
                      0x39543008u, a64_cbz(v + 20, v + 36, 8),    0xb9424008u, a64_tbz(v + 28, v + 36, 8, 8, 0),
                      0x1e2703e0u, a64_b(v + 36, AT(h, 0x2b5054))};
    uint32_t w2[14] = {0xbd46f520u,
                       0xf81f0feau,
                       a64_ldr_lit(v2 + 8, v2 + 48, 10),
                       0xb940014au,
                       a64_cbz(v2 + 16, v2 + 40, 10),
                       0x3954312au,
                       a64_cbz(v2 + 24, v2 + 40, 10),
                       0xb942412au,
                       a64_tbz(v2 + 32, v2 + 40, 8, 10, 0),
                       0x1e2703e0u,
                       0xf84107eau,
                       a64_b(v2 + 44, AT(h, 0x30195c))};
    a64_lit(w, 10, h->sw("cart_surf"));
    a64_lit(w2, 12, h->sw("cart_surf"));
    h->put(v, w, sizeof w);
    h->put(v2, w2, sizeof w2);
    return h->jump(0x2b5050, v) && h->jump(0x301958, v2);
}
