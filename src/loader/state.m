/* The state for the UI (a copy, under the lock) and for the developer socket (its hooks, requests). */

#include "loader/internal.h"

/* ---- the state for the UI (a copy, under the lock) ---- */
static void mod_state(ZNModState *y, const Gen *g, int m) {
    const ZNMod *d = g->mods[m];
    const int i = sw_index(d->key);
    snprintf(y->key, sizeof y->key, "%s", d->key);
    snprintf(y->title, sizeof y->title, "%s", d->title);
    snprintf(y->why, sizeof y->why, "%s", g->why[m]);
    y->in = g->in[m];
    y->want = i >= 0 && switches[i].want;
    y->on = i >= 0 && sw_on[i];
    y->child = d->parent != NULL;
    y->fresh = 1;
    for (int k = 0; k < nstart_keys; k++) {
        if (strcmp(start_keys[k], d->key) == 0) {
            y->fresh = 0;
        }
    }
}

/* a build there, not the running one */
static int other_build(const char *path, const Gen *g) {
    uint8_t u[16];
    return *path && read_uuid(path, u) && (g->empty || memcmp(u, g->uuid, 16) != 0);
}

/* a library's switches beside its mods (add_switch): rows in while it is */
static void switch_rows(ZNLibState *x, const Gen *g) {
    for (int k = 0; k < g->nsw && x->nmods < 12; k++) {
        ZNModState *y = &x->mods[x->nmods++];
        const int i = sw_index(g->sw_keys[k]);
        snprintf(y->key, sizeof y->key, "%s", g->sw_keys[k]);
        snprintf(y->title, sizeof y->title, "%s", g->sw_titles[k]);
        y->in = 1;
        y->want = i >= 0 && switches[i].want;
        y->on = i >= 0 && sw_on[i];
        y->child = 1;
    }
}

static void lib_state(ZNLibState *x, int l) {
    const Gen *g = atomic_load(&libs[l].active);
    char start_path[1300];
    snprintf(x->name, sizeof x->name, "%s", libs[l].name);
    snprintf(x->title, sizeof x->title, "%s", libs[l].name);
    if (!g) {
        return;
    }
    x->gen = g->n;
    x->start = g->start;
    x->unloaded = g->empty;
    x->at = (long)g->at;
    snprintf(start_path, sizeof start_path, "%s/%s.dylib", mods_dir, libs[l].name);
    x->can_start = (g->empty || !g->start) && other_build(start_path, g);
    x->can_latest = other_build(libs[l].dev_path, g);
    /* the title: the first mod's section, without its parenthesis */
    if (g->nmods) {
        snprintf(x->title, sizeof x->title, "%s", g->mods[0]->section);
        char *paren = strstr(x->title, " (");
        if (paren) {
            *paren = 0;
        }
    }
    for (int m = 0; m < g->nmods && x->nmods < 12; m++) {
        mod_state(&x->mods[x->nmods], g, m);
        x->out |= !x->mods[x->nmods++].in;
    }
    switch_rows(x, g);
}

static void value_state(ZNValueState *v, int i) {
    snprintf(v->key, sizeof v->key, "%s", value_info[i].key);
    snprintf(v->title, sizeof v->title, "%s", value_info[i].title);
    snprintf(v->owner, sizeof v->owner, "%s", value_info[i].owner);
    v->lo = value_info[i].lo;
    v->hi = value_info[i].hi;
    v->v = vals[i];
}

void zn_state(ZNState *s) {
    memset(s, 0, sizeof *s);
    pthread_mutex_lock(&lock);
    for (int l = 0; l < nlibs && s->nlibs < 16; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        /* shown only while tracing */
        if (strcmp(libs[l].name, "developer") == 0 && (!g || g->empty)) {
            continue;
        }
        lib_state(&s->libs[s->nlibs++], l);
    }
    for (int i = 0; i < MAX && s->nvalues < 32; i++) {
        if (value_info[i].used) {
            value_state(&s->values[s->nvalues++], i);
        }
    }
    for (int i = 0; i < nevents; i++) {
        s->events[i].at = events[i].at;
        s->events[i].bad = events[i].bad;
        snprintf(s->events[i].text, sizeof s->events[i].text, "%s", events[i].text);
    }
    s->nevents = nevents;
    pthread_mutex_unlock(&lock);
}

/* ---- for the developer socket (dev.m) ---- */
uint8_t *zn_main(void) {
    return main_base;
}

int zn_read(uint64_t a, void *out, size_t n) {
    return h_read(a, out, n);
}

int zn_region(uint64_t *a, uint64_t *size, int *prot) {
    mach_vm_address_t x = *a;
    mach_vm_size_t sz = 0;
    vm_prot_t p = 0;
    if (!region(&x, &sz, &p)) {
        return 0;
    }
    *a = x;
    *size = sz;
    *prot = p;
    return 1;
}

uint32_t *zn_sw_slot(const char *key) {
    uint32_t *p = NULL;
    pthread_mutex_lock(&lock);
    for (int i = 0; i < MAX; i++) {
        if (switches[i].used && !strcmp(switches[i].key, key)) {
            p = &sw_on[i];
        }
    }
    pthread_mutex_unlock(&lock);
    return p;
}

const double *zn_value_slot(const char *key) {
    pthread_mutex_lock(&lock);
    const int i = value_find(key);
    pthread_mutex_unlock(&lock);
    return i >= 0 ? &vals[i] : NULL;
}

/* traces: the library "developer", one hook per traced site, committed like any library (the command thread) */
static ZNMod dev_mods[8];

static char dev_keys[8][16], dev_titles[8][64];

static uint64_t dev_sites[8];

static void (*dev_fns[8])(ZNContext *);

static int dev_install(const ZNHost *h) {
    return h->hook(dev_sites[staging_mod], dev_fns[staging_mod]);
}

/* The library "developer"'s next generation: a mod for each traced site (up to eight). */
static Gen *dev_gen(int l, int n, const uint64_t *sites, void (*const *fns)(ZNContext *)) {
    Gen *g = calloc(1, sizeof *g);
    g->lib = l;
    g->n = ++libs[l].gens;
    g->at = time(NULL);
    g->empty = n == 0;
    g->nmods = n < 8 ? n : 8;
    snprintf(g->path, sizeof g->path, "tools/zn trace");
    for (int i = 0; i < g->nmods; i++) {
        dev_sites[i] = sites[i];
        dev_fns[i] = fns[i];
        snprintf(dev_keys[i], sizeof dev_keys[i], "trace%d", i);
        snprintf(dev_titles[i], sizeof dev_titles[i], "Tracing main+%#llx", (unsigned long long)sites[i]);
        dev_mods[i] = (ZNMod){9000 + i, dev_keys[i], dev_titles[i], "Developer (tools/zn)", NULL, dev_install};
        g->mods[i] = &dev_mods[i];
    }
    return g;
}

/* every mod of g in: 1, else 0 and a reason */
static int all_in(const Gen *g, char *why, size_t len) {
    int ok = 1;
    for (int m = 0; m < g->nmods; m++) {
        if (!g->in[m]) {
            ok = 0;
            snprintf(why, len, "%s", g->why[m]);
        }
    }
    return ok;
}

int zn_dev_hooks(int n, const uint64_t *sites, void (*const *fns)(ZNContext *), char *why, size_t len) {
    pthread_mutex_lock(&lock);
    const int l = lib_slot("developer");
    if (l < 0) {
        snprintf(why, len, "too many libraries");
        pthread_mutex_unlock(&lock);
        return 0;
    }
    Gen *g = dev_gen(l, n, sites, fns);
    nbatch = 1;
    batch_gens[0] = g;
    stage(g);
    const int ok = all_in(g, why, len);
    if (ok) {
        Gen *one[1] = {g};
        commit(one, 1);
    } else {
        for (int m = 0; m < g->nmods; m++) {
            rollback(g, m);
        }
    }
    nbatch = 0;
    pthread_mutex_unlock(&lock);
    ui_changed();
    return ok;
}
