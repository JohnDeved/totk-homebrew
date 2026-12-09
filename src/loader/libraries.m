/* The libraries, their generations, the patch table, the hook and replacement sites, the recent events. */

#include "loader/internal.h"

Lib libs[LIBS];

int nlibs;

char start_keys[MAX][40];

int nstart_keys, starting = 1; /* the mods loaded at start ("new": the others) */

TableEntry table[PATCHES];

int ntable;

HookSite hook_sites[SITES];

int nhook_sites;

ReplSite repl_sites[SITES];

int nrepl_sites;

Link links[SITES * 2];

int nlinks;

Gen *batch_gens[LIBS];

int nbatch; /* the generations staged together */

RecentEvent events[EVENTS];

int nevents;

void event(int bad, const char *fmt, ...) {
    memmove(&events[1], &events[0], sizeof events[0] * (EVENTS - 1));
    va_list ap = NULL;
    va_start(ap, fmt);
    vsnprintf(events[0].text, sizeof events[0].text, fmt, ap);
    va_end(ap);
    events[0].at = time(NULL);
    events[0].bad = bad;
    if (nevents < EVENTS) {
        nevents++;
    }
}

int overlaps(uint64_t a, size_t an, uint64_t b, size_t bn) {
    return a < b + bn && b < a + an;
}

/* table entry i's original bytes, where it overlaps [off, off + n) */
static void original_part(int i, uint64_t off, uint8_t *out, size_t n) {
    for (size_t b = 0; b < n; b++) {
        if (off + b >= table[i].off && off + b < table[i].off + table[i].n) {
            out[b] = table[i].original[off + b - table[i].off];
        }
    }
}

/* the game's own bytes, whatever is patched over them now */
void original_bytes(uint64_t off, uint8_t *out, size_t n) {
    memcpy(out, main_base + off, n);
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner != FREE && overlaps(off, n, table[i].off, table[i].n)) {
            original_part(i, off, out, n);
        }
    }
}

uint32_t original_word(uint64_t off) {
    uint32_t w = 0;
    original_bytes(off, (uint8_t *)&w, 4);
    return w;
}

/* another library's live site there, or NULL */
static const char *live_owner(uint64_t off, size_t n) {
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner >= 0 && table[i].owner != staging->lib && overlaps(off, n, table[i].off, table[i].n)) {
            return libs[table[i].owner].name;
        }
    }
    return NULL;
}

/* another library's site staged in this batch, or NULL */
static const char *batch_owner(uint64_t off, size_t n) {
    for (int b = 0; b < nbatch; b++) {
        const Gen *g = batch_gens[b];
        if (g == staging) {
            continue;
        }
        for (int p = 0; p < g->npatch; p++) {
            if (overlaps(off, n, g->patches[p].off, g->patches[p].n)) {
                return libs[g->lib].name;
            }
        }
    }
    return NULL;
}

/* another mod's site staged in this library, or NULL */
static const char *staged_owner(uint64_t off, size_t n) {
    for (int p = 0; p < staging->npatch; p++) {
        if (staging->patches[p].mod != staging_mod
            && overlaps(off, n, staging->patches[p].off, staging->patches[p].n)) {
            return staging->mods[staging->patches[p].mod]->key;
        }
    }
    return NULL;
}

/* another library's site there (live, or staged in this batch), or another mod's in this one: its name, or NULL */
const char *owner_of(uint64_t off, size_t n) {
    const char *live = live_owner(off, n);
    if (live) {
        return live;
    }
    const char *batched = batch_owner(off, n);
    if (batched) {
        return batched;
    }
    return staged_owner(off, n);
}

/* whole as it lands (aligned: checked when staged) */
void write_main(uint64_t off, const uint8_t *bytes, size_t n) {
    void *v = (uint8_t *)(uintptr_t)view + off;
    uint64_t x = 0;
    memcpy(&x, bytes, n);
    if (n == 8) {
        __atomic_store_n((uint64_t *)v, x, __ATOMIC_SEQ_CST);
    } else {
        __atomic_store_n((uint32_t *)v, (uint32_t)x, __ATOMIC_SEQ_CST);
    }
    sys_icache_invalidate(main_base + off, n);
}
