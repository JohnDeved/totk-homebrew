/* No shield wear surfing on a cart: the surf wear ratio (+0x6f4) is 0 for a shield fused (+0x50c) with something
   slippery (bit 8 of +0x240), after the game loads it into s0 at the wear accumulator (shield_surf_wear_load, x0 the
   shield) and at a surf hit's factor (shield_surf_hit_wear_load, x9 the shield). */
#include "../hb.h"

enum {
    FUSED = 0x50c, /* the fused material (a byte; 0: none) */
    FLAGS = 0x240, /* bit 8: the material is slippery */
    SLIPPERY = 1 << 8,
};

static const uint32_t *on;

/* s0 = 0 when the switch is on and the shield is fused with something slippery (the shield read directly: the game
   has just read it there) */
static void no_wear(HBContext *c, uint64_t shield) {
    const volatile uint8_t *s = (const volatile uint8_t *)(uintptr_t)shield;
    uint32_t flags = 0;
    if (*on && s[FUSED]) {
        memcpy(&flags, (const void *)(uintptr_t)(shield + FLAGS), 4);
        if (flags & SLIPPERY) {
            memset(c->q[0], 0, sizeof c->q[0]);
        }
    }
}

static void at_wear(HBContext *c) {
    no_wear(c, c->x[0]);
}

static void at_hit(HBContext *c) {
    no_wear(c, c->x[9]);
}

MOD(cart_surf, 20, "cart_surf", "No shield wear surfing on carts, sleds, ice", "Shield surfing", NULL) {
    on = h->sw("cart_surf");
    const uint64_t wear = h->sym("shield_surf_wear_load");    /* ldr s0, [x0, #0x6f4] */
    const uint64_t hit = h->sym("shield_surf_hit_wear_load"); /* ldr s0, [x9, #0x6f4] */
    return wear && hit && h->after(wear, at_wear) && h->after(hit, at_hit);
}
