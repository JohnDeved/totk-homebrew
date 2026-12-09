/* Staging a generation: its mods installed into it, judged; a mod out is taken back whole. */

#include "loader/internal.h"

/* ---- staging and committing generations ---- */
static void rollback_blocks(Gen *g, int m);

/* everything mod m staged, taken back (its fresh space never written) */
void rollback(Gen *g, int m) {
    int j = 0;
    for (int i = 0; i < g->npatch; i++) {
        if (g->patches[i].mod != m) {
            g->patches[j++] = g->patches[i];
        }
    }
    g->npatch = j;
    j = 0;
    for (int i = 0; i < g->nhooks; i++) {
        if (g->hooks[i].mod != m) {
            g->hooks[j++] = g->hooks[i];
        }
    }
    g->nhooks = j;
    j = 0;
    for (int i = 0; i < g->nrepls; i++) {
        if (g->repls[i].mod != m) {
            g->repls[j++] = g->repls[i];
        }
    }
    g->nrepls = j;
    j = 0;
    for (int i = 0; i < g->nhandlers; i++) {
        if (g->handlers[i].mod != m) {
            g->handlers[j++] = g->handlers[i];
        }
    }
    g->nhandlers = j;
    j = 0;
    for (int i = 0; i < g->nprovides; i++) {
        if (g->provides[i].mod != m) {
            g->provides[j++] = g->provides[i];
        }
    }
    g->nprovides = j;
    rollback_blocks(g, m);
}

/* mod m's blocks taken back: fresh space free again */
static void rollback_blocks(Gen *g, int m) {
    int j = 0;
    for (int i = 0; i < g->nblocks; i++) {
        if (g->blocks[i].mod != m) {
            g->blocks[j++] = g->blocks[i];
            continue;
        }
        if (!g->blocks[i].shared) {
            range_free(g->blocks[i].at - arena, g->blocks[i].size);
        }
        free(g->blocks[i].shadow);
    }
    g->nblocks = j;
}

/* a mod's reused space: its bytes as they are live */
static int shared_same(Gen *g, int m) {
    for (int b = 0; b < g->nblocks; b++) {
        if (g->blocks[b].mod == m && g->blocks[b].shared
            && memcmp(g->blocks[b].shadow, (void *)(uintptr_t)g->blocks[b].at, g->blocks[b].size) != 0) {
            return 0;
        }
    }
    return 1;
}

/* bl / blr inside: a thread may come back into it from the call */
int calls_out(const Block *b) {
    for (size_t i = 0; i + 4 <= b->size; i += 4) {
        uint32_t w = 0;
        memcpy(&w, b->shadow + i, 4);
        if ((w & 0xfc000000U) == 0x94000000U || (w & 0xfffffc1fU) == 0xd63f0000U) {
            return 1;
        }
    }
    return 0;
}

static int has_mod(const Gen *g, const char *key) {
    for (int i = 0; g && i < g->nmods; i++) {
        if (strcmp(g->mods[i]->key, key) == 0) {
            return 1;
        }
    }
    return 0;
}

int was_in(const Gen *g, const char *key) {
    for (int i = 0; g && i < g->nmods; i++) {
        if (g->in[i] && strcmp(g->mods[i]->key, key) == 0) {
            return 1;
        }
    }
    return 0;
}

/* another library's mod now, or one staged in this batch */
static int key_elsewhere(const char *key, int lib) {
    for (int l = 0; l < nlibs; l++) {
        if (l != lib && has_mod(atomic_load(&libs[l].active), key)) {
            return l;
        }
    }
    for (int b = 0; b < nbatch; b++) {
        if (batch_gens[b]->lib != lib && has_mod(batch_gens[b], key)) {
            return batch_gens[b]->lib;
        }
    }
    return -1;
}

/* One mod installed into g; a second time in fresh space when its reused veneers came out changed. 1: it is in; 0: all
   it staged taken back, the reason in g->why. */
static int install_mod(Gen *g, int m) {
    for (int pass = 0; pass < 2; pass++) {
        staging_mod = m;
        staging_k = 0;
        conflict = 0;
        no_reuse = pass;
        staging_line[0] = 0;
        if (!g->mods[m]->install(&host) || conflict) {
            break;
        }
        if (shared_same(g, m)) {
            return 1;
        }
        rollback(g, m); /* changed veneers: again, in fresh space */
    }
    rollback(g, m);
    snprintf(g->why[m], sizeof g->why[m], "%s", *staging_line ? staging_line : "its install said no");
    return 0;
}

/* a mod whose parent (a mod of the same library, installed before it) is out: its why, 1 */
static int parent_out(Gen *g, int m) {
    const char *parent = g->mods[m]->parent;
    for (int p = 0; parent && p < m; p++) {
        if (!g->in[p] && strcmp(g->mods[p]->key, parent) == 0) {
            snprintf(g->why[m], sizeof g->why[m], "its parent %s is out", parent);
            say("%s out: %s", g->mods[m]->key, g->why[m]);
            return 1;
        }
    }
    return 0;
}

void stage(Gen *g) {
    Gen *old = atomic_load(&libs[g->lib].active);
    staging = g;
    for (int m = 0; m < g->nmods; m++) {
        const char *key = g->mods[m]->key;
        const int other = key_elsewhere(key, g->lib);
        if (other >= 0) {
            snprintf(g->why[m], sizeof g->why[m], "%s is %s's", key, libs[other].name);
            say("%s", g->why[m]);
            continue;
        }
        g->in[m] = !parent_out(g, m) && install_mod(g, m);
        if (g->in[m]) {
            say("%s in", key);
        } else if (was_in(old, key)) {
            g->bad = 1; /* a mod in now would be out: the whole generation is refused */
        }
    }
    staging = NULL;
}
