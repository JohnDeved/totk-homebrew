/* No shield wear surfing on a cart: the surf wear ratio (WEAPON_SURF_WEAR) is 0 for a shield fused (WEAPON_FUSED)
   with something slippery (WEAPON_SLIPPERY), after the game loads it into s0 at the wear accumulator
   (shield_surf_wear_load, x0 the shield) and at a surf hit's factor (shield_surf_hit_wear_load, x9 the shield). */
#include <zonai/game.h>

static const uint32_t *on;

/* s0 = 0 when the switch is on and the shield is fused with something slippery (the shield read directly: the game
   has just read it there) */
static void no_wear(ZNContext *c, uint64_t shield) {
    if (*on && GAME(uint8_t, shield + WEAPON_FUSED) && (GAME(uint32_t, shield + WEAPON_FLAGS) & WEAPON_SLIPPERY)) {
        zn_set_q_f(c, 0, 0);
    }
}

static void at_wear(ZNContext *c) {
    no_wear(c, c->x[0]);
}

static void at_hit(ZNContext *c) {
    no_wear(c, c->x[9]);
}

static const ZNSite SITES[] = {
    ZN_AFTER("shield_surf_wear_load", at_wear),    /* ldr s0, [x0, #0x6f4] */
    ZN_AFTER("shield_surf_hit_wear_load", at_hit), /* ldr s0, [x9, #0x6f4] */
};

ZN_MOD(cart_surf, 20, "cart_surf", "No shield wear surfing on carts, sleds, ice", "Shield surfing", NULL) {
    on = h->sw("cart_surf");
    return ZN_SITES(SITES);
}
