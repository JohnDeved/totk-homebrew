/* Loading libraries: a batch of files (one note), each opened (a fresh copy, its build ID, its image), staged
   together, judged, committed; unloading, keeping. */

#include "loader/internal.h"

/* ---- loading libraries: a batch of files (one note), unloading, keeping ---- */

/* the image's LC_UUID, bounds checked */
int read_uuid(const char *path, uint8_t uuid[16]) {
    FILE *f = fopen(path, "rb");
    uint8_t buf[65536];
    const size_t got = f ? fread(buf, 1, sizeof buf, f) : 0;
    if (f) {
        (void)fclose(f); /* read only: nothing to lose */
    }
    const struct mach_header_64 *mh = (const void *)buf;
    if (got < sizeof *mh || mh->magic != MH_MAGIC_64 || sizeof *mh + mh->sizeofcmds > got) {
        return 0;
    }
    for (size_t off = sizeof *mh, i = 0;
         i < mh->ncmds && off + sizeof(struct load_command) <= sizeof *mh + mh->sizeofcmds;
         i++) {
        const struct load_command *lc = (const void *)(buf + off);
        if (lc->cmdsize < sizeof *lc || off + lc->cmdsize > sizeof *mh + mh->sizeofcmds) {
            return 0;
        }
        if (lc->cmd == LC_UUID && lc->cmdsize >= sizeof(struct uuid_command)) {
            memcpy(uuid, ((const struct uuid_command *)lc)->uuid, 16);
            return 1;
        }
        off += lc->cmdsize;
    }
    return 0;
}

/* freecam.dylib, freecam-1765.dylib: freecam */
static int lib_name(const char *path, char name[32]) {
    const char *b = strrchr(path, '/') ? strrchr(path, '/') + 1 : path;
    size_t n = 0;
    while (b[n] && b[n] != '.' && b[n] != '-' && n < 31) {
        n++;
    }
    memcpy(name, b, n);
    name[n] = 0;
    for (size_t i = 0; i < n; i++) {
        if (!((name[i] >= 'a' && name[i] <= 'z') || (name[i] >= '0' && name[i] <= '9') || name[i] == '_')) {
            return 0;
        }
    }
    return n > 0;
}

int lib_slot(const char *name) {
    for (int l = 0; l < nlibs; l++) {
        if (strcmp(libs[l].name, name) == 0) {
            return l;
        }
    }
    if (nlibs == LIBS) {
        return -1;
    }
    snprintf(libs[nlibs].name, sizeof libs[nlibs].name, "%s", name);
    return nlibs++;
}

static int count_in(const Gen *g) {
    int in = 0;
    for (int i = 0; g && i < g->nmods; i++) {
        in += g->in[i];
    }
    return in;
}

/* ---- a batch: each file opened (a fresh copy, its build ID, its image), staged together, judged, committed ---- */

/* a generation and its copy */
static Gen *copy_of(const char *path, const char *name, int l, const char **why) {
    pthread_mutex_lock(&lock);
    const int gen = libs[l].gens + 1; /* counted once it loads (a skip is none) */
    pthread_mutex_unlock(&lock);
    Gen *g = calloc(1, sizeof *g);
    g->lib = l;
    g->n = gen;
    g->at = time(NULL);
    snprintf(g->path, sizeof g->path, "%s", path);
    g->start = strncmp(path, mods_dir, strlen(mods_dir)) == 0 && path[strlen(mods_dir)] == '/';
    snprintf(g->copy, sizeof g->copy, "%s/gen/%s-%d.dylib", dir, name, gen);
    NSError *e = nil;
    [NSFileManager.defaultManager removeItemAtPath:zn_string(g->copy) error:nil];
    if (![NSFileManager.defaultManager copyItemAtPath:zn_string(path) toPath:zn_string(g->copy) error:&e]) {
        *why = "no copy";
    } else if (!read_uuid(g->copy, g->uuid)) {
        *why = "not a 64-bit image";
    }
    return g;
}

/* the running build (all its mods in), unless forced */
static int unchanged(const Gen *g, int force) {
    const Gen *old = atomic_load(&libs[g->lib].active);
    return !force && old && !old->empty && count_in(old) == old->nmods && memcmp(old->uuid, g->uuid, 16) == 0;
}

static void sort_mods(Gen *g) {
    for (int a = 0; a < g->nmods; a++) {
        for (int b = a + 1; b < g->nmods; b++) {
            if (g->mods[b]->order < g->mods[a]->order) {
                const ZNMod *t = g->mods[a];
                g->mods[a] = g->mods[b];
                g->mods[b] = t;
            }
        }
    }
}

/* the copy opened, its ABI checked, its mods by order. NULL, or why not */
static const char *load_image(Gen *g) {
    void *image = dlopen(g->copy, RTLD_NOW | RTLD_LOCAL);
    if (!image) {
        return dlerror(); /* NOLINT(concurrency-mt-unsafe): its text is per thread on macOS */
    }
    const int *abi = dlsym(image, "zn_abi");
    const ZNMod *(*module)(int *) = (const ZNMod *(*)(int *))dlsym(image, "zn_module");
    if (!abi) {
        return dlsym(image, "hb_abi") ? "built for the loader before Zonai Hook (ABI 2): build it again"
                                      : "built for an older loader (no zn_abi)";
    }
    if (*abi != ZN_ABI) {
        return "built for another loader ABI";
    }
    if (!module) {
        return "no zn_module";
    }
    int count = 0;
    const ZNMod *m = module(&count);
    g->base = image_of((const void *)module);
    g->nmods = count < MAX ? count : MAX;
    g->stop = (int (*)(void))dlsym(image, "zn_stop");
    g->save = (void (*)(void))dlsym(image, "zn_save");
    for (int k = 0; k < g->nmods; k++) {
        g->mods[k] = &m[k];
    }
    sort_mods(g);
    return NULL;
}

static void refuse_file(const char *who, const char *why, NSMutableArray *parts) {
    say("%s: refused (%s)", who, why);
    [parts addObject:[NSString stringWithFormat:@"%@ refused (%@)", @(who), @(why)]];
    pthread_mutex_lock(&lock);
    event(1, "%s refused: %s", who, why);
    pthread_mutex_unlock(&lock);
}

/* One file's library, ready to stage; NULL when refused (said, and in parts) or unchanged (skipped). */
static Gen *open_one(const char *path, int force, NSMutableArray *parts, int *bad) {
    char name[32];
    struct stat st;
    const char *why = NULL;
    Gen *g = NULL;
    int l = -1;
    if (!lib_name(path, name)) {
        why = "not a library name ([a-z0-9_] then .dylib or -<n>.dylib)";
    } else if (stat(path, &st) != 0) {
        why = "no such file";
    }
    if (!why) {
        pthread_mutex_lock(&lock);
        l = lib_slot(name);
        pthread_mutex_unlock(&lock);
        if (l < 0) {
            why = "too many libraries";
        }
    }
    if (!why) {
        g = copy_of(path, name, l, &why);
    }
    if (!why && unchanged(g, force)) {
        say("%s: unchanged, skipped", name);
        [parts addObject:[NSString stringWithFormat:@"%@ unchanged", @(name)]];
        unlink(g->copy);
        free(g);
        return NULL;
    }
    if (!why) {
        why = load_image(g);
    }
    if (!why) {
        return g;
    }
    refuse_file(*name ? name : path, why, parts);
    *bad = 1;
    free(g);
    return NULL;
}

static int open_all(char paths[][1100], const int *force, int n, Gen **gs, NSMutableArray *parts, int *bad) {
    int ng = 0;
    for (int i = 0; i < n && ng < LIBS; i++) {
        Gen *g = open_one(paths[i], force[i], parts, bad);
        if (!g) {
            continue;
        }
        int dup = 0;
        for (int k = 0; k < ng; k++) {
            dup |= gs[k]->lib == g->lib;
        }
        if (dup) {
            say("%s: twice in one reload; the first", libs[g->lib].name);
            free(g);
            continue;
        }
        pthread_mutex_lock(&lock);
        libs[g->lib].gens = g->n;
        pthread_mutex_unlock(&lock);
        gs[ng++] = g;
    }
    return ng;
}

/* A generation that would drop a mod now in: all it staged taken back, the old one stays (lock held). */
static void refuse_generation(Gen *g, NSMutableArray *parts) {
    const Gen *old = atomic_load(&libs[g->lib].active);
    const char *name = libs[g->lib].name;
    NSMutableArray *lost = [NSMutableArray array];
    for (int m = 0; m < g->nmods; m++) {
        if (!g->in[m] && was_in(old, g->mods[m]->key)) {
            [lost addObject:zn_string(g->mods[m]->key)];
        }
    }
    for (int m = 0; m < g->nmods; m++) {
        rollback(g, m);
    }
    NSString *list = [lost componentsJoinedByString:@", "];
    say("%s: generation %d refused: %s would be out; generation %d stays",
        name,
        g->n,
        list.UTF8String,
        old ? old->n : 0);
    event(1, "%s refused: %s would be out", name, list.UTF8String);
    [parts addObject:[NSString stringWithFormat:@"%@ refused (%@ would be out · gen %d stays)",
                                                @(name),
                                                list,
                                                old ? old->n : 0]];
}

/* not loaded at start (at start: remembered as one that was) */
static int new_this_session(const char *key) {
    int seen = starting;
    for (int k = 0; k < nstart_keys; k++) {
        seen |= strcmp(start_keys[k], key) == 0;
    }
    if (starting && nstart_keys < MAX) {
        snprintf(start_keys[nstart_keys++], sizeof start_keys[0], "%s", key);
    }
    return !seen;
}

/* A generation in: the log, the note's part, the history (lock held). 1 when a mod of it is out. */
static int report_in(Gen *g, NSMutableArray *parts) {
    const char *name = libs[g->lib].name;
    NSMutableArray *fresh = [NSMutableArray array];
    NSMutableArray *out = [NSMutableArray array];
    for (int m = 0; m < g->nmods; m++) {
        if (new_this_session(g->mods[m]->key)) {
            [fresh addObject:zn_string(g->mods[m]->key)];
        }
        if (!g->in[m]) {
            [out addObject:zn_string(g->mods[m]->key)];
        }
    }
    if (!g->start) {
        snprintf(libs[g->lib].dev_path, sizeof libs[g->lib].dev_path, "%s", g->path);
    }
    say("%s: generation %d in, %d of %d mods (%s)",
        name,
        g->n,
        count_in(g),
        g->nmods,
        g->start ? "start version" : g->path);
    NSMutableString *p = [NSMutableString stringWithFormat:@"%@ gen %d", @(name), g->n];
    if (fresh.count) {
        [p appendFormat:@" · new: %@", [fresh componentsJoinedByString:@", "]];
    }
    if (out.count) {
        [p appendFormat:@" · out: %@", [out componentsJoinedByString:@", "]];
    }
    [parts addObject:p];
    event(out.count > 0, "%s", p.UTF8String);
    return out.count > 0;
}

typedef struct {
    int in, total, on, loaded;
} Totals;

/* all libraries' mods now (lock held) */
static Totals totals(void) {
    Totals t = {0};
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        if (!g || g->empty) {
            continue;
        }
        t.loaded++;
        for (int m = 0; m < g->nmods; m++) {
            const int s = sw_index(g->mods[m]->key);
            t.total++;
            t.in += g->in[m];
            t.on += g->in[m] && s >= 0 && sw_on[s];
        }
    }
    return t;
}

/* these files' libraries, together */
void batch(char paths[][1100], const int *force, int n, const char *verb) {
    NSMutableArray *parts = [NSMutableArray array];
    int bad_any = 0;
    Gen *gs[LIBS];
    Gen *ok[LIBS];
    const int ng = open_all(paths, force, n, gs, parts, &bad_any);
    int nok = 0;
    for (int i = 0; i < ng; i++) { /* the generations to be replaced: their last word, outside the lock */
        const Gen *old = atomic_load(&libs[gs[i]->lib].active);
        if (old && !old->empty && old->save) {
            old->save();
        }
    }
    pthread_mutex_lock(&lock);
    nbatch = 0;
    for (int i = 0; i < ng; i++) {
        batch_gens[nbatch++] = gs[i];
        stage(gs[i]);
    }
    for (int i = 0; i < ng; i++) {
        if (!gs[i]->bad) {
            ok[nok++] = gs[i];
            continue;
        }
        refuse_generation(gs[i], parts);
        bad_any = 1;
    }
    commit(ok, nok);
    nbatch = 0;
    for (int i = 0; i < nok; i++) {
        bad_any |= report_in(ok[i], parts);
    }
    const Totals t = totals();
    pthread_mutex_unlock(&lock);
    say("mods: %d of %d in, %d switched on, %d libraries (%s)", t.in, t.total, t.on, t.loaded, verb);
    if (!starting || bad_any) {
        ui_note(
            [NSString stringWithFormat:@"Zonai %@: %@ · %d of %d mods in",
                                       @(verb),
                                       [parts componentsJoinedByString:@" · "],
                                       t.in,
                                       t.total],
            bad_any,
            starting ? 60 : 0
        );
    }
    ui_changed();
}

/* a library seen this session, or -1 */
int lib_index(const char *name) {
    for (int l = 0; l < nlibs; l++) {
        if (strcmp(libs[l].name, name) == 0) {
            return l;
        }
    }
    return -1;
}

void unload(const char *name) {
    const int l = lib_index(name);
    Gen *old = l >= 0 ? atomic_load(&libs[l].active) : NULL;
    if (!old || old->empty) {
        say("%s: not loaded", name);
        return;
    }
    /* it lands first (outside the lock) */
    for (int i = 0; old->stop && i < 50 && !old->stop(); i++) {
        usleep(20000);
    }
    Gen *g = calloc(1, sizeof *g);
    g->lib = l;
    g->n = old->n;
    g->empty = 1;
    g->at = time(NULL);
    pthread_mutex_lock(&lock);
    Gen *one[1] = {g};
    commit(one, 1);
    event(0, "%s unloaded", name);
    pthread_mutex_unlock(&lock);
    say("%s: unloaded", name);
    ui_note([NSString stringWithFormat:@"Zonai: %@ unloaded", @(name)], NO, 0);
    ui_changed();
}

/* the running build becomes the start version (the old one in mods/.previous/) */
void keep(const char *name) {
    const int l = lib_index(name);
    Gen *g = l >= 0 ? atomic_load(&libs[l].active) : NULL;
    if (!g || g->empty || g->start) {
        say("%s: nothing to keep", name);
        return;
    }
    char to[1300];
    char prev[1300];
    char tmp[1300];
    snprintf(to, sizeof to, "%s/%s.dylib", mods_dir, name);
    snprintf(prev, sizeof prev, "%s/.previous/%s.dylib", mods_dir, name);
    snprintf(tmp, sizeof tmp, "%s/.%s.new", mods_dir, name);
    [NSFileManager.defaultManager createDirectoryAtPath:zn_string(prev).stringByDeletingLastPathComponent
                            withIntermediateDirectories:YES
                                             attributes:nil
                                                  error:nil];
    unlink(tmp);
    NSError *e = nil;
    if (![NSFileManager.defaultManager copyItemAtPath:zn_string(g->copy) toPath:zn_string(tmp) error:&e]) {
        say("%s: not kept (%s)", name, e.localizedDescription.UTF8String);
        return;
    }
    unlink(prev);
    (void)rename(to, prev); /* none yet: no version before */
    if (rename(tmp, to) != 0) {
        char why[128];
        say("%s: not kept (%s)", name, zn_error_text(errno, why, sizeof why));
        unlink(tmp);
        return;
    }
    pthread_mutex_lock(&lock);
    g->start = 1;
    snprintf(g->path, sizeof g->path, "%s", to);
    event(0, "%s gen %d kept as the start version", name, g->n);
    pthread_mutex_unlock(&lock);
    say("%s: generation %d kept as the start version (the one before: %s)", name, g->n, prev);
    ui_note([NSString stringWithFormat:@"Zonai: %@ kept as the start version", @(name)], NO, 0);
    ui_changed();
}

static int path_order(const void *a, const void *b) {
    return strcmp(a, b);
}

/* The start versions in mods_dir (all, or one library's), sorted: their count. */
static int start_files(int only_lib, const char *name, char paths[][1100]) {
    int n = 0;
    char nm[32];
    DIR *dp = opendir(mods_dir);
    struct dirent *e = NULL;
    /* NOLINTNEXTLINE(concurrency-mt-unsafe): the stream is this thread's own */
    while (dp && n < LIBS && (e = readdir(dp)) != NULL) {
        const size_t len = strlen(e->d_name);
        if (e->d_name[0] == '.' || len < 7 || strcmp(e->d_name + len - 6, ".dylib") != 0) {
            continue;
        }
        if (!lib_name(e->d_name, nm) || (only_lib && strcmp(nm, name) != 0)) {
            continue;
        }
        snprintf(paths[n++], 1100, "%s/%s", mods_dir, e->d_name);
    }
    if (dp) {
        closedir(dp);
    }
    qsort(paths, (size_t)n, 1100, path_order);
    return n;
}

/* the start versions (all, or one library's) */
void load_start(int only_lib, const char *name) {
    char (*paths)[1100] = calloc(LIBS, 1100);
    int force[LIBS] = {0};
    const int n = start_files(only_lib, name, paths);
    const char *verb = starting ? "started" : "back to the start versions";
    if (only_lib) {
        verb = "back to the start version";
    }
    if (n) {
        batch(paths, force, n, verb);
    } else {
        say("no start version%s%s in %s", only_lib ? " of " : "s", only_lib ? name : "", mods_dir);
    }
    free(paths);
}
