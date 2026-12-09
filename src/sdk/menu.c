/* The pause menu's item details drawn again on request (menu.refresh: a fused item's new name or icon): the menu's
   object kept while it is open (a hook where its details are drawn, pause_item_details: x0), the redraw made by the
   menu's own event handler on the game's thread (pause_menu_events, hundreds a second) with the shown item forgotten
   first (PAUSE_DETAIL_CACHED) so all of it is drawn anew; never once the menu has closed (its object may be gone:
   events.c's menu_close lets go of it). */
#include "sdk_int.h"

#include <stdatomic.h>

#define PLACES(X, F) F(pause_item_details, void, (uint64_t menu)) /* the item details' update */
ZN_PLACES(menu, PLACES)

static _Atomic uint64_t open_menu; /* the pause menu while it is open, else 0 */
static _Atomic int redraw;         /* the details to draw again at the menu's next event */

static void at_details(ZNContext *c) {
    atomic_store(&open_menu, c->x[0]);
}

static void at_events(ZNContext *c) {
    (void)c;
    const uint64_t m = atomic_load(&open_menu);
    if (m && menu.pause_item_details && atomic_exchange(&redraw, 0)) {
        GAME(uint8_t, m + PAUSE_DETAIL_CACHED) = 0; /* the shown item forgotten: all of it drawn anew */
        menu.pause_item_details(m);
    }
}

void menu_closed(void) {
    atomic_store(&open_menu, 0);
    atomic_store(&redraw, 0);
}

int sdk_menu_refresh(void) {
    if (!atomic_load(&open_menu)) {
        return 0;
    }
    atomic_store(&redraw, 1);
    return 1;
}

static const ZNSite SITES[] = {
    ZN_HOOK("pause_item_details", at_details, ZN_OPTIONAL),
    ZN_HOOK("pause_menu_events", at_events, ZN_OPTIONAL),
};

void menu_init(const ZNHost *h) {
    (void)h;
    menu_closed();
    (void)menu_resolve();
    (void)ZN_SITES(SITES);
}
