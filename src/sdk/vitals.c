/* The player's life and stamina, the actor's own (game data's PlayerStatus.Life and .Stamina are copies the game
   writes from these each frame): read and written in its components (game.h COMPONENTS_LIFE, COMPONENTS_STAMINA;
   checked live: a write sticks, the game data copies follow a frame on). */
#include "sdk_int.h"

#include <math.h>

/* a component of the player's (game.h COMPONENTS_*), 0 while there is no player */
static uint64_t component(int slot) {
    const uint64_t player = sdk_player_actor();
    const uint64_t table = player ? game_u64(player + ACTOR_COMPONENTS) : 0;
    return table ? game_u64(table + (uint64_t)slot) : 0;
}

/* where the value of a life entry (LIFE_ENTRY, LIFE_MAX_ENTRY) is, 0 for none */
static uint64_t life_at(int entry) {
    const uint64_t life = component(COMPONENTS_LIFE);
    const uint64_t e = life ? game_u64(life + (uint64_t)entry) : 0;
    return e ? e + LIFE_ENTRY_VALUE : 0;
}

static uint64_t stamina_at(void) {
    const uint64_t c = component(COMPONENTS_STAMINA);
    return c ? c + STAMINA_OF_COMPONENT : 0;
}

int sdk_player_life(int *now, int *max) {
    const uint64_t at = life_at(LIFE_ENTRY);
    const uint64_t max_at = life_at(LIFE_MAX_ENTRY);
    uint32_t n = 0;
    uint32_t m = 0;
    if (!at || !max_at || !zn_host->read(at, &n, sizeof n) || !zn_host->read(max_at, &m, sizeof m)) {
        return 0;
    }
    *now = (int)n;
    *max = (int)m;
    return 1;
}

int sdk_player_set_life(int quarters) {
    int now = 0;
    int max = 0;
    const uint64_t at = life_at(LIFE_ENTRY);
    if (quarters < 0 || !at || !sdk_player_life(&now, &max)) {
        return 0;
    }
    const uint32_t v = (uint32_t)(quarters > max ? max : quarters);
    return zn_host->write(at, &v, sizeof v);
}

int sdk_player_stamina(float *now, float *extra) {
    const uint64_t at = stamina_at();
    return at && zn_host->read(at + STAMINA_NOW, now, sizeof *now)
        && zn_host->read(at + STAMINA_EXTRA, extra, sizeof *extra);
}

int sdk_player_set_stamina(float stamina) {
    float max = 0;
    const uint64_t at = stamina_at();
    if (!at || !sdk_gd_get_float("PlayerStatus.MaxStamina", &max)) {
        return 0;
    }
    const float v = fmaxf(0, fminf(stamina, max));
    return zn_host->write(at + STAMINA_NOW, &v, sizeof v);
}
