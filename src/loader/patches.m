/* Hooks and replacements: sites every library's mods share, a chain each (rebuilt at every commit); patches. */

#include "loader/internal.h"

/* ---- hooks and replacements: sites every library's mods share, a chain each (rebuilt at every commit) ---- */

/* the hook site's stub (made once and kept): its index, or -1 */
int hook_site(uint64_t site) {
    int i = 0;
    while (i < nhook_sites && hook_sites[i].site != site) {
        i++;
    }
    if (i < nhook_sites) {
        return i;
    }
    uint32_t out[ZN_STUB / 4];
    const uint64_t pc = (uint64_t)(uintptr_t)main_base + site;
    const uint32_t w = original_word(site);
    ZNHookRecord *rec = i < SITES ? calloc(1, sizeof *rec) : NULL;
    const size_t size = rec ? zn_hook_build(out, shared_at, pc, w, rec, shared_at) : 0; /* its size, then its place */
    const uint64_t stub = size ? perm_alloc(size) : 0;
    if (!stub || !zn_hook_build(out, stub, pc, w, rec, shared_at)) {
        say("main+%#llx: its instruction cannot move (or no stub space)", (unsigned long long)site);
        free(rec);
        return -1;
    }
    put_raw(stub, out, size);
    hook_sites[nhook_sites++] = (HookSite){site, stub, rec, 0};
    return i;
}

static int repl_index(uint64_t func) {
    for (int i = 0; i < nrepl_sites; i++) {
        if (repl_sites[i].func == func) {
            return i;
        }
    }
    return -1;
}

static int hook_index(uint64_t site) {
    for (int i = 0; i < nhook_sites; i++) {
        if (hook_sites[i].site == site) {
            return i;
        }
    }
    return -1;
}

/* a hook, prefix, postfix or after at main+site, chained with the other mods' there */
static int stage_hook(uint64_t site, void (*fn)(ZNContext *), int kind, const char *what) {
    if (!installing(what) || !fn || !site || site % 4 || site >= TEXT) { /* 0: sym's "not found" */
        return 0;
    }
    const char *o = owner_of(site, 4);
    if (o) {
        say("main+%#llx: %s's patch", (unsigned long long)site, o);
        return 0;
    }
    if (repl_index(site) >= 0) {
        say("main+%#llx: a replaced function (prefix and postfix go with replace on the replacement)",
            (unsigned long long)site);
        return 0;
    }
    const int i = hook_site(site);
    if (i < 0) {
        return 0;
    }
    if (staging->nhooks == HOOKS) {
        say("too many hooks in one library");
        return 0;
    }
    staging->hooks[staging->nhooks++] = (HookUse){site, fn, staging_mod, kind};
    return 1;
}

int h_hook(uint64_t site, void (*fn)(ZNContext *)) {
    return stage_hook(site, fn, ZN_LINK_BEFORE, "hook");
}

int h_prefix(uint64_t func, void (*fn)(ZNContext *)) {
    return stage_hook(func, fn, ZN_LINK_BEFORE, "prefix");
}

int h_postfix(uint64_t func, void (*fn)(ZNContext *)) {
    return stage_hook(func, fn, ZN_LINK_POSTFIX, "postfix");
}

int h_after(uint64_t site, void (*fn)(ZNContext *)) {
    return stage_hook(site + 4, fn, ZN_LINK_BEFORE, "after");
}

/* the replaced function's stub (near: to the first replacement) and trampoline (far), made once and kept: its index */
static int repl_site(uint64_t func) {
    const int i = repl_index(func);
    if (i >= 0) {
        return i;
    }
    uint32_t tramp_w[ZN_TRAMP / 4];
    uint32_t stub_w[ZN_JUMP / 4];
    const uint64_t pc = (uint64_t)(uintptr_t)main_base + func;
    const uint64_t tramp = nrepl_sites < SITES ? far_alloc(ZN_TRAMP) : 0;
    const uint64_t stub = tramp ? perm_alloc(ZN_JUMP) : 0;
    if (!stub || !zn_tramp_build(tramp_w, tramp, pc, original_word(func))) {
        say("main+%#llx: its first instruction cannot move (or no stub space)", (unsigned long long)func);
        return -1;
    }
    far_put(tramp, tramp_w, sizeof tramp_w);
    zn_jump_build(stub_w, tramp);
    put_raw(stub, stub_w, sizeof stub_w);
    repl_sites[nrepl_sites] = (ReplSite){func, stub, tramp, 0};
    return nrepl_sites++;
}

/* this library's mod's link for the function (its "original"), kept for good: a reload gets the same one */
static uint64_t link_for(int site) {
    const char *lib = libs[staging->lib].name;
    const char *key = staging->mods[staging_mod]->key;
    const uint64_t func = repl_sites[site].func;
    for (int i = 0; i < nlinks; i++) {
        if (links[i].func == func && strcmp(links[i].lib, lib) == 0 && strcmp(links[i].key, key) == 0) {
            return links[i].link;
        }
    }
    uint32_t w[ZN_JUMP / 4];
    const uint64_t at = nlinks < SITES * 2 ? far_alloc(ZN_JUMP) : 0;
    if (!at) {
        return 0;
    }
    zn_jump_build(w, repl_sites[site].tramp);
    far_put(at, w, sizeof w);
    Link *l = &links[nlinks++];
    snprintf(l->lib, sizeof l->lib, "%s", lib);
    snprintf(l->key, sizeof l->key, "%s", key);
    l->func = func;
    l->link = at;
    return at;
}

/* main+func replaced by `with`, chained with the other mods' replacements: the original (the next one) to call */
void *h_replace(uint64_t func, const void *with) {
    if (!installing("replace") || !with || !func || func % 4 || func >= TEXT) {
        return NULL;
    }
    const char *o = owner_of(func, 4);
    if (o) {
        say("main+%#llx: %s's patch", (unsigned long long)func, o);
        return NULL;
    }
    if (hook_index(func) >= 0) {
        say("main+%#llx: hooked (a prefix or postfix): replace it on its own", (unsigned long long)func);
        return NULL;
    }
    const int i = repl_site(func);
    const uint64_t link = i >= 0 ? link_for(i) : 0;
    if (!link || staging->nrepls == REPLS) {
        return NULL;
    }
    staging->repls[staging->nrepls++] = (ReplUse){func, with, staging_mod, link};
    return (void *)(uintptr_t)link;
}

/* The k-th space of a mod: where the running generation has it (if its bytes come out the same), else new space. */
uint64_t h_space(size_t bytes) {
    if (!installing("space") || !bytes || staging->nblocks == BLOCKS) {
        return 0;
    }
    bytes = (bytes + 15) & ~(size_t)15;
    const int k = staging_k++;
    const char *key = staging->mods[staging_mod]->key;
    Gen *old = atomic_load(&libs[staging->lib].active);
    uint64_t at = 0;
    int shared = 0;
    for (int b = 0; !no_reuse && old && b < old->nblocks; b++) {
        if (old->blocks[b].k == k && old->blocks[b].size == bytes && strcmp(old->blocks[b].modkey, key) == 0) {
            at = old->blocks[b].at;
            shared = 1;
        }
    }
    if (!at) {
        at = block_alloc(bytes);
    }
    if (!at) {
        say("no veneer space left for %s (%zu bytes; it comes back within seconds, or at a restart)", key, bytes);
        conflict = 1;
        return 0;
    }
    staging->blocks[staging->nblocks++] = (Block){at, bytes, staging_mod, k, shared, key, calloc(1, bytes)};
    return at;
}

void h_put(uint64_t at, const void *bytes, size_t n) {
    if (!installing("put")) {
        return;
    }
    for (int b = 0; b < staging->nblocks; b++) {
        Block *k = &staging->blocks[b];
        if (k->mod == staging_mod && at >= k->at && at + n <= k->at + k->size) {
            memcpy(k->shadow + (at - k->at), bytes, n);
            return;
        }
    }
    say("put at %#llx: not this mod's space", (unsigned long long)at);
    conflict = 1;
}

typedef struct {
    char key[48];
    size_t size;
    void *p;
} Kept;

static Kept kept[MAX];

void *h_keep_fresh(const char *key, size_t size, int *fresh) {
    if (fresh) {
        *fresh = 0;
    }
    for (int i = 0; i < MAX; i++) {
        if (kept[i].p && !strcmp(kept[i].key, key) && kept[i].size == size) {
            return kept[i].p;
        }
    }
    for (int i = 0; i < MAX; i++) {
        if (!kept[i].p) {
            snprintf(kept[i].key, sizeof kept[i].key, "%s", key);
            kept[i].size = size;
            kept[i].p = calloc(1, size);
            if (fresh && kept[i].p) {
                *fresh = 1;
            }
            return kept[i].p;
        }
    }
    return NULL;
}

void *h_keep(const char *key, size_t size) {
    return h_keep_fresh(key, size, NULL);
}

uint32_t *h_sw(const char *key) {
    const int i = sw_index(key);
    return i < 0 ? &sw_none : &sw_on[i];
}

/* key's value as saved, or fallback */
static double saved_value(const char *key, double fallback) {
    for (int s = 0; s < nsaved; s++) {
        if (strcmp(saved[s].key, key) == 0) {
            return saved[s].v;
        }
    }
    return fallback;
}

/* key's value slot; a new one starts at its saved value, else fallback (clamped by the caller). -1: none left. */
static int value_slot(const char *key, double fallback) {
    const int found = value_find(key);
    if (found >= 0) {
        return found;
    }
    for (int i = 0; i < MAX; i++) {
        if (!value_info[i].used) {
            double v = saved_value(key, fallback);
            snprintf(value_info[i].key, sizeof value_info[i].key, "%s", key);
            value_info[i].used = 1;
            __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
            return i;
        }
    }
    say("values: no slot left for %s", key);
    return -1;
}

const double *h_value(const char *key, const char *title, double lo, double hi, double fallback) {
    if (!installing("value") || !(lo < hi) || !isfinite(fallback)) {
        return NULL;
    }
    const int i = value_slot(key, fallback);
    if (i < 0) {
        return NULL;
    }
    snprintf(value_info[i].title, sizeof value_info[i].title, "%s", title ? title : key);
    snprintf(value_info[i].owner, sizeof value_info[i].owner, "%s", staging->mods[staging_mod]->title);
    value_info[i].lo = lo;
    value_info[i].hi = hi;
    double v = clampv(i, vals[i]);
    __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
    return &vals[i];
}

int h_read(uint64_t a, void *out, size_t n) {
    mach_vm_size_t got = 0;
    return !mach_vm_read_overwrite(mach_task_self(), a, n, (mach_vm_address_t)(uintptr_t)out, &got) && got == n;
}

int h_write(uint64_t a, const void *bytes, size_t n) {
    return bytes && n && n <= UINT32_MAX
        && mach_vm_write(mach_task_self(), a, (vm_offset_t)(uintptr_t)bytes, (mach_msg_type_number_t)n) == KERN_SUCCESS;
}

void *h_upstream(const char *name) {
    return dlsym(RTLD_DEFAULT, name);
}

int (*game_input_fn)(void);

int zn_game_input(void) {
    return !game_input_fn || game_input_fn();
}

void on_named(int kind, const char *name, void *fn) {
    if (!installing("on_*") || !fn || staging->nhandlers == 64) {
        return;
    }
    if (name && (!*name || strlen(name) >= 32)) {
        say("%s: an event or request name of 1 to 31 characters", name);
        return;
    }
    Handler *x = &staging->handlers[staging->nhandlers++];
    *x = (Handler){fn, kind, staging_mod, staging->mods[staging_mod]->order, "", 0};
    snprintf(x->name, sizeof x->name, "%s", name ? name : "");
}

void on(int kind, void *fn) {
    on_named(kind, NULL, fn);
}

void h_on_pad(PadFn f) {
    on(H_PAD, (void *)f);
}

void h_on_key(KeyFn f) {
    on(H_KEY, (void *)f);
}

void h_on_tick(TickFn f) {
    on(H_TICK, (void *)f);
}

void h_on_prompt(PromptFn f) {
    on(H_PROMPT, (void *)f);
}

void h_on_slope(SlopeFn f) {
    on(H_SLOPE, (void *)f);
}

void h_on_off(OffFn f) {
    on(H_OFF, (void *)f);
}

void h_note(const char *text, int bad) {
    say("note: %s", text ? text : "");
    NSString *t = zn_string(text);
    dispatch_async(dispatch_get_main_queue(), ^{
        ui_note(t, bad, 0);
    });
}

void h_on_cmd(CmdFn f) {
    on(H_CMD, (void *)f);
}

ZNHost host;
