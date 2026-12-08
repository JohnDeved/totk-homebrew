/* No shield wear surfing on a cart: the surf wear ratio (+0x6f4) is 0 for a shield fused (+0x50c) with something
   slippery (bit 8 of +0x240), at the wear accumulator (main+0x2b5050) and a surf hit's factor (main+0x301958). */
#include "../hb.h"

MOD(cart_surf, 20, "cart_surf", "No shield wear surfing on carts, sleds, ice", "Shield surfing", NULL) {
    /* ldr s0, [x0, #0x6f4]: the wear ratio */
    if (!h->expect(0x2b5050, 0xbd46f400U)) {
        return 0;
    }
    /* ldr s0, [x9, #0x6f4]: the same, for a surf hit */
    if (!h->expect(0x301958, 0xbd46f520U)) {
        return 0;
    }
    const uint64_t v = h->space(112);
    if (!v) {
        return 0;
    }
    const uint64_t v2 = v + 48;
    /* the accumulator (x0 the shield): the ratio as the game reads it, then 0 when the switch is on and the shield is
       fused with something slippery */
    uint32_t w[12] = {
        0xbd46f400U,                      /* ldr s0, [x0, #0x6f4] */
        a64_ldr_lit(v + 4, v + 40, 8),    /* ldr x8, =the switch */
        0xb9400108U,                      /* ldr w8, [x8] */
        a64_cbz(v + 12, v + 36, 8),       /* off: as the game had it */
        0x39543008U,                      /* ldrb w8, [x0, #0x50c]: the fused material */
        a64_cbz(v + 20, v + 36, 8),       /* none */
        0xb9424008U,                      /* ldr w8, [x0, #0x240] */
        a64_tbz(v + 28, v + 36, 8, 8, 0), /* not slippery */
        0x1e2703e0U,                      /* fmov s0, wzr: no wear */
        a64_b(v + 36, AT(h, 0x2b5054)),   /* back */
    };
    /* the surf hit: the same test with x9 the shield (x10 saved around it) */
    uint32_t w2[14] = {
        0xbd46f520U,                         /* ldr s0, [x9, #0x6f4] */
        0xf81f0feaU,                         /* str x10, [sp, #-0x10]! */
        a64_ldr_lit(v2 + 8, v2 + 48, 10),    /* ldr x10, =the switch */
        0xb940014aU,                         /* ldr w10, [x10] */
        a64_cbz(v2 + 16, v2 + 40, 10),       /* off */
        0x3954312aU,                         /* ldrb w10, [x9, #0x50c] */
        a64_cbz(v2 + 24, v2 + 40, 10),       /* not fused */
        0xb942412aU,                         /* ldr w10, [x9, #0x240] */
        a64_tbz(v2 + 32, v2 + 40, 8, 10, 0), /* not slippery */
        0x1e2703e0U,                         /* fmov s0, wzr */
        0xf84107eaU,                         /* ldr x10, [sp], #0x10 */
        a64_b(v2 + 44, AT(h, 0x30195c)),     /* back */
    };
    a64_lit(w, 10, h->sw("cart_surf"));
    a64_lit(w2, 12, h->sw("cart_surf"));
    h->put(v, w, sizeof w);
    h->put(v2, w2, sizeof w2);
    return h->jump(0x2b5050, v) && h->jump(0x301958, v2);
}
