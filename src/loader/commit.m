/* Committing: sites released, the new code armed, sites claimed, the generations swapped. */

#include "loader/internal.h"

/* ---- committing: sites released, the new code armed, sites claimed, the generations swapped ---- */
static int gen_patches(Gen *g, uint64_t off, size_t n) {
    for (int p = 0; g && p < g->npatch; p++) {
        if (g->patches[p].off == off && g->patches[p].n == n) {
            return 1;
        }
    }
    return 0;
}

/* the batch's libraries' sites no longer patched: the game's own again */
void release_sites(Gen **gs, int n) {
    for (int i = 0; i < ntable; i++) {
        for (int b = 0; b < n; b++) {
            if (table[i].owner != gs[b]->lib || gen_patches(gs[b], table[i].off, table[i].n)) {
                continue;
            }
            write_main(table[i].off, table[i].original, table[i].n);
            table[i].owner = -1;
            say("main+%#llx: the game's own again", (unsigned long long)table[i].off);
        }
    }
}

/* new veneers: before the branches to them land (hooks and replacements: rebuild_chains) */
void arm(const Gen *g) {
    for (int k = 0; k < g->nblocks; k++) {
        if (!g->blocks[k].shared) {
            put_raw(g->blocks[k].at, g->blocks[k].shadow, g->blocks[k].size);
        }
    }
}

/* the site's entry (made with the game's own bytes on first use), or -1 */
int table_slot(const Patch *x) {
    int i = 0;
    while (i < ntable && !(table[i].off == x->off && table[i].n == x->n)) {
        i++;
    }
    if (i < ntable) {
        return i;
    }
    if (ntable == PATCHES) {
        say("patch table full: main+%#llx left alone", (unsigned long long)x->off);
        return -1;
    }
    table[i].off = x->off;
    table[i].n = x->n;
    memcpy(table[i].original, main_base + x->off, x->n);
    ntable++;
    return i;
}

void claim_sites(Gen **gs, int n) {
    for (int b = 0; b < n; b++) {
        for (int p = 0; p < gs[b]->npatch; p++) {
            const Patch *x = &gs[b]->patches[p];
            const int i = table_slot(x);
            if (i < 0) {
                continue;
            }
            table[i].owner = gs[b]->lib;
            if (memcmp(main_base + x->off, x->bytes, x->n) != 0) {
                write_main(x->off, x->bytes, x->n);
            }
        }
    }
}

/* the old generation's space the new one does not use */
void retire_space(const Gen *g, const Gen *old) {
    for (int k = 0; old && k < old->nblocks; k++) {
        int kept_on = 0;
        for (int j = 0; j < g->nblocks; j++) {
            kept_on |= g->blocks[j].at == old->blocks[k].at;
        }
        if (!kept_on) {
            block_retire(old->blocks[k].at, old->blocks[k].size, calls_out(&old->blocks[k]));
        }
    }
}

/* a switch's parent: a mod of the same library (a switch beside the mods: the library's first mod) */
void set_parents(const Gen *g) {
    for (int k = 0; k < g->nsw; k++) {
        const int s = sw_index(g->sw_keys[k]);
        if (s >= 0) {
            switches[s].parent = g->nmods ? sw_index(g->mods[0]->key) : -1;
        }
    }
    for (int m = 0; m < g->nmods; m++) {
        const int s = sw_index(g->mods[m]->key);
        if (s < 0) {
            continue;
        }
        switches[s].parent = -1;
        for (int p = 0; g->mods[m]->parent && p < g->nmods; p++) {
            if (strcmp(g->mods[p]->key, g->mods[m]->parent) == 0) {
                switches[s].parent = sw_index(g->mods[m]->parent);
            }
        }
    }
}
