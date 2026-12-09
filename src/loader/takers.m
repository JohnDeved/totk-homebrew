/* The controller taken by libraries (take_pad, pad_read) and buttons held back (hold_back). */

#include "loader/internal.h"

/* ---- the controller taken by libraries (take_pad, pad_read) and buttons held back (hold_back) ---- */
enum {
    TAKERS = 16,
    STYLES = 5,
};

typedef struct {
    char key[32];      /* the take's key (the library's name) */
    const void *image; /* the image of the key's last caller (a library's string: its generation) */
    _Atomic int on;
    _Atomic uint64_t held, pressed, at;
    _Atomic int32_t lx, ly, rx, ry;
} Taker;

static Taker takers[TAKERS];

static pthread_mutex_t takers_lock = PTHREAD_MUTEX_INITIALIZER;

static PadHold takers_hold;

static _Atomic uint64_t held_back[STYLES];

/* a take by its key (add: made when there is none), its image the key's library's now; NULL when there is none */
static Taker *taker_of(const char *key, int add) {
    Taker *t = NULL;
    const void *image = image_of(key);
    pthread_mutex_lock(&takers_lock);
    for (int i = 0; i < TAKERS && !t && key; i++) {
        t = takers[i].image && strcmp(takers[i].key, key) == 0 ? &takers[i] : NULL;
    }
    for (int i = 0; i < TAKERS && !t && key && add; i++) {
        if (!takers[i].image) {
            snprintf(takers[i].key, sizeof takers[i].key, "%s", key);
            t = &takers[i];
        }
    }
    if (t && image) {
        t->image = image;
    }
    pthread_mutex_unlock(&takers_lock);
    return t;
}

int h_take_pad(const char *key, int on) {
    Taker *t = taker_of(key, on);
    if (t) {
        atomic_store(&t->pressed, 0);
        atomic_store(&t->on, on);
    }
    return t != NULL || !on;
}

int h_pad_read(const char *key, ZNPadIn *out) {
    Taker *t = taker_of(key, 0);
    memset(out, 0, sizeof *out);
    if (!t) {
        return 0;
    }
    out->held = atomic_load(&t->held);
    out->pressed = atomic_exchange(&t->pressed, 0);
    out->lx = atomic_load(&t->lx);
    out->ly = atomic_load(&t->ly);
    out->rx = atomic_load(&t->rx);
    out->ry = atomic_load(&t->ry);
    out->at = atomic_load(&t->at);
    return atomic_load(&t->on);
}

void h_hold_back(uint64_t buttons) {
    for (int s = 0; s < STYLES; s++) {
        atomic_fetch_or(&held_back[s], buttons);
    }
}

/* the game thread's controller read: the takers' state, the game's pad at rest while one takes it, held-back buttons
   kept from the game till let go */
void pad_takers(int style, int n, ZNNpad *o) {
    if (n <= 0 || !o || style < 0 || style >= STYLES || !(o[0].attributes & 1)) {
        return;
    }
    int taken = 0;
    for (int i = 0; i < TAKERS; i++) {
        Taker *t = &takers[i];
        if (t->image && atomic_load(&t->on)) {
            atomic_fetch_or(&t->pressed, o[0].buttons & ~atomic_exchange(&t->held, o[0].buttons));
            atomic_store(&t->lx, o[0].lx);
            atomic_store(&t->ly, o[0].ly);
            atomic_store(&t->rx, o[0].rx);
            atomic_store(&t->ry, o[0].ry);
            atomic_store(&t->at, zn_now_ns());
            taken = 1;
        }
    }
    pad_hold(&takers_hold, style, n, o, taken);
    const uint64_t mask = atomic_fetch_and(&held_back[style], o[0].buttons) & o[0].buttons;
    for (int k = 0; mask && k < n; k++) {
        o[k].buttons &= ~mask;
    }
}

/* the takers in the state: each one's library and its take */
void takers_state(void) {
    for (int i = 0; i < TAKERS; i++) {
        const void *image = takers[i].image;
        const char *lib = "(gone)";
        for (int l = 0; image && l < nlibs; l++) {
            const Gen *g = atomic_load(&libs[l].active);
            lib = g && g->base == image ? libs[l].name : lib;
        }
        if (image) {
            say("state take %s by %s: %s",
                takers[i].key,
                lib,
                atomic_load(&takers[i].on) ? "the controller taken" : "given back");
        }
    }
}

/* at a commit: the takers of generations no longer in forgotten (their take ends) */
void takers_drop_stale(void) {
    pthread_mutex_lock(&takers_lock);
    for (int i = 0; i < TAKERS; i++) {
        if (takers[i].image && !image_in(takers[i].image)) {
            atomic_store(&takers[i].on, 0);
            takers[i].image = NULL;
        }
    }
    pthread_mutex_unlock(&takers_lock);
}
