/* The loader: injected at start, never reloaded. It finds main, keeps the veneer space, the patch table (each site's
   original bytes and the library that owns it), the switches and the live values, and holds the stable dispatchers (the
   game's GetNpadStates imports, upstream's runtime_prompt_draw, the DualSense trigger calls; keys and a 120 Hz tick
   through ui.m) that call the libraries' handlers. Each mod library (<data>/homebrew/mods/<lib>.dylib at start, any
   build on "reload <path> ...") is loaded, reloaded and unloaded on its own: a fresh copy, its mods installed into
   staging (a mod out is taken back whole), then committed as a diff (sites no longer patched get the game's own words
   back) and the handlers swapped. A reload that would drop a mod now in is refused; that library's generation stays.
   Hooks and replaces are made once per site and only their function is swapped; a veneer whose bytes did not change
   stays where it is; space no longer used comes back after a grace period. */
#include "loader.h"
#import <AppKit/AppKit.h>
#include <dirent.h>
#include <dlfcn.h>
#include <libkern/OSCacheControl.h>
#include <mach-o/loader.h>
#include <mach/mach.h>
#include <mach/mach_time.h>
#include <mach/mach_vm.h>
#include <math.h>
#import <objc/runtime.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

typedef struct {
    void (*fn)(HBContext *);
    uint64_t back, next;
} HBHookRecord;
int hb_hook_build(uint32_t out[20], uint64_t stub, uint64_t pc, uint32_t w, HBHookRecord *rec, const void *entry);
int hb_replace_build(uint32_t stub_out[4], uint32_t tramp_out[8], uint64_t tramp, uint64_t func, uint32_t w,
                     const void *with);
extern void hb_hook_entry(void);

enum {
    MAX = 64,
    LIBS = 16,
    PATCHES = 256,
    SITES = 64,
    BLOCKS = 64,
    EVENTS = 10,
    TEXT = 0x2bbc000,
    VIEW = 0x44f4000,
    PAD = 0x2bb9c00,
    PAD_END = 0x2bba000,
    TAIL = 0x44f26c0,
    TAIL_END = 0x44f4000 - 1088
};
static char dir[1100], logpath[1200], mods_dir[1200], marker[1200];
static FILE *logfile;
static pthread_mutex_t lock =
    PTHREAD_MUTEX_INITIALIZER; /* the libraries, the table, the switches, the values, the events */
static uint8_t *main_;
static mach_vm_address_t view, arena, arena_view;
static size_t room, vroom, perm_lo;
typedef struct Gen Gen;
static Gen *staging;
static int staging_mod, staging_k, conflict, no_reuse;
static char staging_line[160];

/* ---- the log: stderr and <data>/homebrew/homebrew.log (TOTK_HOMEBREW_LOG) ---- */
static __thread int reply_fd = -1; /* the command thread, while it runs a request from the developer socket */
static void vsay(const char *fmt, va_list ap) {
    char line[1024];
    vsnprintf(line, sizeof line, fmt, ap);
    fprintf(stderr, "[homebrew] %s\n", line);
    if (reply_fd >= 0) dprintf(reply_fd, "%s\n", line);
    if (staging)
        snprintf(staging_line, sizeof staging_line, "%s", line); /* a mod out: the last thing said while it installed */
    if (logfile) {
        time_t t = time(NULL);
        char ts[16];
        strftime(ts, sizeof ts, "%H:%M:%S", localtime(&t));
        fprintf(logfile, "%s %s\n", ts, line);
        fflush(logfile);
    }
}
static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
static void say(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}
void hb_say(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}
const char *hb_log_path(void) { return logpath; }
static void save_file(const char *path, const char *text) { /* whole or not at all: a temporary file renamed over it */
    char tmp[1300];
    snprintf(tmp, sizeof tmp, "%s.new", path);
    FILE *f = fopen(tmp, "w");
    if (f) {
        fputs(text, f);
        fclose(f);
        rename(tmp, path);
    }
}

/* ---- the switches: named slots (stable addresses for veneers), each 1 when it and its parent are on ---- */
static struct {
    char key[40];
    int parent, want, used;
} sw_[MAX];
static uint32_t sw_on[MAX], sw_none;
static char settings[1200];
static int sw_index(const char *key) { /* -1: the table is full */
    for (int i = 0; i < MAX; i++)
        if (sw_[i].used && !strcmp(sw_[i].key, key)) return i;
    for (int i = 0; i < MAX; i++)
        if (!sw_[i].used) {
            snprintf(sw_[i].key, sizeof sw_[i].key, "%s", key);
            sw_[i].used = 1;
            sw_[i].want = 1;
            sw_[i].parent = -1;
            return i;
        }
    say("switches: no slot left for %s", key);
    return -1;
}
static void sw_derive(void) {
    for (int pass = 0; pass < 3; pass++)
        for (int i = 0; i < MAX; i++)
            __atomic_store_n(&sw_on[i],
                             (uint32_t)(sw_[i].used && sw_[i].want && (sw_[i].parent < 0 || sw_on[sw_[i].parent])),
                             __ATOMIC_SEQ_CST);
}
static void sw_save(void) {
    char line[1024] = "";
    for (int i = 0; i < MAX; i++)
        if (sw_[i].used && !sw_[i].want) {
            if (*line) strlcat(line, "+", sizeof line);
            strlcat(line, sw_[i].key, sizeof line);
        }
    strlcat(line, *line ? "\n" : "none\n", sizeof line);
    save_file(settings, line);
}
void hb_switch(const char *key, int on) {
    pthread_mutex_lock(&lock);
    const int i = sw_index(key);
    if (i >= 0) {
        sw_[i].want = !!on;
        sw_derive();
        sw_save();
    }
    pthread_mutex_unlock(&lock);
    if (i >= 0) {
        say("%s %s", key, on ? "on" : "off");
        ui_changed();
    }
}

/* ---- the live values: stable slots, clamped, kept in homebrew-values.txt ---- */
static struct {
    char key[40], title[80], owner[96];
    double lo, hi;
    int used;
} val_[MAX];
static double vals[MAX];
static struct {
    char key[40];
    double v;
} saved[MAX];
static int nsaved;
static void values_read(void) {
    char path[1200], line[256], k[40];
    double v;
    snprintf(path, sizeof path, "%s/homebrew-values.txt", dir);
    FILE *f = fopen(path, "r");
    while (f && nsaved < MAX && fgets(line, sizeof line, f))
        if (sscanf(line, " %39[^= ] = %lf", k, &v) == 2 && isfinite(v)) {
            snprintf(saved[nsaved].key, 40, "%s", k);
            saved[nsaved++].v = v;
        }
    if (f) fclose(f);
}
static void values_save(void) {
    char path[1200], text[8192] = "", line[128];
    snprintf(path, sizeof path, "%s/homebrew-values.txt", dir);
    for (int i = 0; i < nsaved; i++) {
        snprintf(line, sizeof line, "%s = %.6g\n", saved[i].key, saved[i].v);
        strlcat(text, line, sizeof text);
    }
    save_file(path, text);
}
static void saved_set(const char *key, double v) {
    int i = 0;
    while (i < nsaved && strcmp(saved[i].key, key)) i++;
    if (i == nsaved) {
        if (nsaved == MAX) return;
        snprintf(saved[nsaved++].key, 40, "%s", key);
    }
    saved[i].v = v;
}
static double clampv(int i, double v) { return v < val_[i].lo ? val_[i].lo : v > val_[i].hi ? val_[i].hi : v; }
void hb_value_set(const char *key, double v) {
    if (!isfinite(v)) return;
    pthread_mutex_lock(&lock);
    int i = 0;
    while (i < MAX && !(val_[i].used && !strcmp(val_[i].key, key))) i++;
    if (i < MAX) {
        v = clampv(i, v);
        __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
        saved_set(key, v);
        values_save();
    }
    pthread_mutex_unlock(&lock);
    if (i < MAX) ui_changed();
}

/* ---- main, its writable view, the veneer space ---- */
static int region(mach_vm_address_t *a, mach_vm_size_t *size, vm_prot_t *prot) {
    vm_region_basic_info_data_64_t info;
    mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64;
    mach_port_t obj;
    if (mach_vm_region(mach_task_self(), a, size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj)) return 0;
    *prot = info.protection;
    return 1;
}
static uint32_t word(uint64_t off) {
    uint32_t w;
    memcpy(&w, main_ + off, 4);
    return w;
}
static uint8_t *find_main(void) { /* the executable region with 1.4.3's words at two of three patch sites */
    mach_vm_address_t a = 0;
    mach_vm_size_t size;
    vm_prot_t prot;
    for (; region(&a, &size, &prot); a += size) {
        const uint8_t *p = (const uint8_t *)(uintptr_t)a;
        uint32_t w[3];
        if (prot != (VM_PROT_READ | VM_PROT_EXECUTE) || size < TEXT) continue;
        memcpy(&w[0], p + 0x20fc7fc, 4);
        memcpy(&w[1], p + 0x2b5050, 4);
        memcpy(&w[2], p + 0x91a954, 4);
        if ((w[0] == 0x35000308u) + (w[1] == 0xbd46f400u) + (w[2] == 0x6db82bebu) >= 2) return (uint8_t *)(uintptr_t)a;
    }
    return NULL;
}
static mach_vm_address_t alias(mach_vm_address_t at, mach_vm_size_t size) {
    mach_vm_address_t v = 0;
    vm_prot_t cur, max;
    if (mach_vm_remap(mach_task_self(), &v, size, 0, VM_FLAGS_ANYWHERE, mach_task_self(), at, FALSE, &cur, &max,
                      VM_INHERIT_NONE) ||
        mach_vm_protect(mach_task_self(), v, size, FALSE, VM_PROT_READ | VM_PROT_WRITE))
        return 0;
    return v;
}
static int
gap(size_t want) { /* a free gap of `want` bytes where every instruction of main's code is within a branch's reach */
    const uint64_t lo = (uint64_t)(uintptr_t)main_, reach = (1ull << 27) - 0x1000,
                   first = lo + TEXT > reach ? lo + TEXT - reach : 0, last = lo + reach - want;
    mach_vm_address_t a, g = first;
    mach_vm_size_t size = 0;
    vm_prot_t prot;
    for (a = first;; g = a = a + size) {
        const int more = region(&a, &size, &prot);
        mach_vm_address_t at = ((g > first ? g : first) + 0x3fff) & ~(mach_vm_address_t)0x3fff;
        if (at + want <= (more ? a : last + want) && at <= last &&
            !mach_vm_allocate(mach_task_self(), &at, want, VM_FLAGS_FIXED)) {
            mach_vm_protect(mach_task_self(), at, want, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
            arena = at;
            arena_view = alias(at, want);
            room = want;
            return arena_view != 0;
        }
        if (!more || a > last) return 0;
    }
}
static int make_space(
    void) { /* a gap (256, 64 or 16 KiB), else the longest zero run in the image's tail, else the code's padding */
    if (!(view = alias((uint64_t)(uintptr_t)main_, VIEW))) return 0;
    if (!gap(0x40000) && !gap(0x10000) && !gap(0x4000)) {
        size_t best = 0, at0 = 0; /* upstream's patches are in before us, so their words are not zero */
        for (size_t s = TAIL; s < TAIL_END;) {
            size_t e = s;
            while (e < TAIL_END && !word(e)) e += 4;
            if (e - s > best) {
                best = e - s;
                at0 = s;
            }
            s = e + 4;
        }
        if (best < 1024) {
            at0 = PAD;
            best = 0;
            while (PAD + best < PAD_END && !word(PAD + best)) best += 4;
        }
        const uint64_t lo = (uint64_t)(uintptr_t)main_;
        arena = lo + ((at0 + 15) & ~(size_t)15);
        arena_view = view + (arena - lo);
        room = (best - ((arena - lo) - at0)) & ~(size_t)15;
        if (room < 1024) return 0;
    }
    vroom = room >= 0x10000 ? room / 4 * 3 : room - 1024;
    perm_lo = room; /* the top: hook and replace stubs, for good */
    return 1;
}
static void put_raw(uint64_t at, const void *bytes, size_t n) {
    memcpy((void *)(uintptr_t)(arena_view + (at - arena)), bytes, n);
    sys_icache_invalidate((void *)(uintptr_t)at, n);
}
static uint64_t perm_alloc(size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (perm_lo < vroom + bytes) {
        say("no stub space left (a restart gives it back)");
        return 0;
    }
    perm_lo -= bytes;
    return arena + perm_lo;
}
/* veneer blocks below: first fit, neighbours merged; a block no longer used comes back after half a second (five when
   it calls out with bl / blr: a thread may come back into it from the call) */
typedef struct {
    size_t off, size;
    uint64_t when;
    int calls;
} Range;
static Range free_[BLOCKS], retired[BLOCKS];
static int nfree, nretired;
static uint64_t now_ns(void) {
    static mach_timebase_info_data_t tb;
    if (!tb.denom) mach_timebase_info(&tb);
    return mach_absolute_time() * tb.numer / tb.denom;
}
static void range_free(size_t off, size_t size) {
    int i = 0;
    while (i < nfree && free_[i].off < off) i++;
    if (nfree == BLOCKS) {
        say("veneer space: too many pieces (%zu bytes lost until a restart)", size);
        return;
    }
    memmove(&free_[i + 1], &free_[i], (size_t)(nfree - i) * sizeof *free_);
    free_[i] = (Range){off, size, 0, 0};
    nfree++;
    if (i + 1 < nfree && free_[i].off + free_[i].size == free_[i + 1].off) {
        free_[i].size += free_[i + 1].size;
        memmove(&free_[i + 1], &free_[i + 2], (size_t)(nfree - i - 2) * sizeof *free_);
        nfree--;
    }
    if (i > 0 && free_[i - 1].off + free_[i - 1].size == free_[i].off) {
        free_[i - 1].size += free_[i].size;
        memmove(&free_[i], &free_[i + 1], (size_t)(nfree - i - 1) * sizeof *free_);
        nfree--;
    }
}
static uint64_t block_alloc(size_t bytes) {
    const uint64_t now = now_ns();
    for (int i = 0; i < nretired;)
        if (now - retired[i].when >= (retired[i].calls ? 5000000000ull : 500000000ull)) {
            range_free(retired[i].off, retired[i].size);
            retired[i] = retired[--nretired];
        } else
            i++;
    for (int i = 0; i < nfree; i++)
        if (free_[i].size >= bytes) {
            const uint64_t at = arena + free_[i].off;
            free_[i].off += bytes;
            free_[i].size -= bytes;
            if (!free_[i].size) {
                memmove(&free_[i], &free_[i + 1], (size_t)(nfree - i - 1) * sizeof *free_);
                nfree--;
            }
            return at;
        }
    return 0;
}
static void block_retire(uint64_t at, size_t size, int calls) {
    if (nretired == BLOCKS) {
        say("veneer space: too many retired pieces (%zu bytes lost until a restart)", size);
        return;
    }
    retired[nretired++] = (Range){at - arena, size, now_ns(), calls};
}

/* ---- libraries, generations, the patch table ---- */
typedef struct {
    uint64_t off;
    size_t n;
    uint8_t bytes[8];
    int mod;
} Patch;
typedef struct {
    uint64_t at;
    size_t size;
    int mod, k, shared;
    const char *modkey;
    uint8_t *shadow;
} Block;
typedef struct {
    uint64_t site;
    void (*fn)(HBContext *);
    int mod;
} HookUse;
typedef struct {
    uint64_t func;
    const void *with;
    int mod;
} ReplUse;
enum { H_PAD, H_KEY, H_TICK, H_PROMPT, H_SLOPE, H_OFF, H_CMD, H_KINDS };
typedef struct {
    void *fn;
    int kind, mod, order;
} Handler;
struct Gen {
    int lib, n, nmods, in[MAX], bad, empty, start;
    const HBMod *mods[MAX];
    char why[MAX][160];
    Patch patches[PATCHES];
    int npatch;
    Block blocks[BLOCKS];
    int nblocks;
    HookUse hooks[32];
    int nhooks;
    ReplUse repls[16];
    int nrepls;
    Handler handlers[64];
    int nhandlers;
    int (*stop)(void);
    uint8_t uuid[16];
    char path[1100], copy[1300];
    time_t at;
};
typedef struct {
    char name[32];
    _Atomic(Gen *) active;
    int gens;
    char dev_path[1100];
} Lib; /* dev_path: its last build from elsewhere ("latest") */
static Lib libs[LIBS];
static int nlibs;
static char start_keys[MAX][40];
static int nstart_keys, starting = 1; /* the mods loaded at start ("new": the others) */
static struct {
    uint64_t off;
    size_t n;
    uint8_t original[8];
    int owner;
} table[PATCHES];
static int ntable;
typedef struct {
    uint64_t site, stub;
    HBHookRecord *rec;
} HookSite;
static HookSite hook_sites[SITES];
static int nhook_sites;
typedef struct {
    uint64_t func, stub, tramp;
} ReplSite;
static ReplSite repl_sites[SITES];
static int nrepl_sites;
static Gen *batch_gens[LIBS];
static int nbatch; /* the generations staged together */
static struct {
    long at;
    char text[240];
    int bad;
} events[EVENTS];
static int nevents;
static void event(int bad, const char *fmt, ...) __attribute__((format(printf, 2, 3)));
static void event(int bad, const char *fmt, ...) {
    memmove(&events[1], &events[0], sizeof events[0] * (EVENTS - 1));
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(events[0].text, sizeof events[0].text, fmt, ap);
    va_end(ap);
    events[0].at = time(NULL);
    events[0].bad = bad;
    if (nevents < EVENTS) nevents++;
}

static int overlaps(uint64_t a, size_t an, uint64_t b, size_t bn) { return a < b + bn && b < a + an; }
static void original_bytes(uint64_t off, uint8_t *out,
                           size_t n) { /* the game's own bytes, whatever is patched over them now */
    memcpy(out, main_ + off, n);
    for (int i = 0; i < ntable; i++)
        if (table[i].owner >= 0 && overlaps(off, n, table[i].off, table[i].n))
            for (size_t b = 0; b < n; b++)
                if (off + b >= table[i].off && off + b < table[i].off + table[i].n)
                    out[b] = table[i].original[off + b - table[i].off];
}
static uint32_t original_word(uint64_t off) {
    uint32_t w;
    original_bytes(off, (uint8_t *)&w, 4);
    return w;
}
static const char *owner_of(uint64_t off,
                            size_t n) { /* another library's site there (live, or staged in this batch), or NULL */
    for (int i = 0; i < ntable; i++)
        if (table[i].owner >= 0 && table[i].owner != staging->lib && overlaps(off, n, table[i].off, table[i].n))
            return libs[table[i].owner].name;
    for (int b = 0; b < nbatch; b++)
        if (batch_gens[b] != staging)
            for (int p = 0; p < batch_gens[b]->npatch; p++)
                if (overlaps(off, n, batch_gens[b]->patches[p].off, batch_gens[b]->patches[p].n))
                    return libs[batch_gens[b]->lib].name;
    for (int p = 0; p < staging->npatch; p++)
        if (staging->patches[p].mod != staging_mod && overlaps(off, n, staging->patches[p].off, staging->patches[p].n))
            return staging->mods[staging->patches[p].mod]->key;
    return NULL;
}
static void write_main(uint64_t off, const uint8_t *bytes,
                       size_t n) { /* whole as it lands (aligned: checked when staged) */
    void *v = (uint8_t *)(uintptr_t)view + off;
    uint64_t x = 0;
    memcpy(&x, bytes, n);
    if (n == 8)
        __atomic_store_n((uint64_t *)v, x, __ATOMIC_SEQ_CST);
    else
        __atomic_store_n((uint32_t *)v, (uint32_t)x, __ATOMIC_SEQ_CST);
    sys_icache_invalidate(main_ + off, n);
}

/* ---- the host's building blocks: only while a mod installs (the command thread, the lock held) ---- */
static int installing(const char *what) {
    if (staging) return 1;
    say("%s outside an install: ignored", what);
    return 0;
}
static uint32_t h_word(uint64_t off) { return off + 4 <= VIEW ? word(off) : 0; }
static int h_expect(uint64_t off, uint32_t want) {
    if (!installing("expect") || off % 4 || off + 4 > VIEW) return 0;
    const char *o = owner_of(off, 4);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)off, o);
        return 0;
    }
    const uint32_t w = original_word(off);
    if (w == want) return 1;
    say("main+%#llx is %08x, not 1.4.3's %08x", (unsigned long long)off, w, want);
    return 0;
}
static int stage_patch(uint64_t off, const void *bytes, size_t n) {
    if (!installing("patch")) return 0;
    if ((n != 4 && n != 8) || off % n || off + n > VIEW) {
        say("main+%#llx: a patch must be 4 or 8 bytes, aligned", (unsigned long long)off);
        conflict = 1;
        return 0;
    }
    const char *o = owner_of(off, n);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)off, o);
        conflict = 1;
        return 0;
    }
    if (staging->npatch == PATCHES) {
        say("too many patches");
        conflict = 1;
        return 0;
    }
    Patch *p = &staging->patches[staging->npatch++];
    p->off = off;
    p->n = n;
    p->mod = staging_mod;
    memcpy(p->bytes, bytes, n);
    return 1;
}
static void h_patch(uint64_t off, const void *bytes, size_t n) { stage_patch(off, bytes, n); }
static int h_jump(uint64_t site, uint64_t to) { /* a branch from main+site to `to`, when it reaches */
    const int64_t d = (int64_t)(to - ((uint64_t)(uintptr_t)main_ + site));
    if (d < -(1ll << 27) || d >= (1ll << 27)) {
        say("main+%#llx: %#llx out of a branch's reach", (unsigned long long)site, (unsigned long long)to);
        conflict = 1;
        return 0;
    }
    const uint32_t b = a64_b((uint64_t)(uintptr_t)main_ + site, to);
    return stage_patch(site, &b, 4);
}
static int h_hook(uint64_t site, void (*fn)(HBContext *)) {
    if (!installing("hook") || !fn || site % 4 || site >= TEXT) return 0;
    const char *o = owner_of(site, 4);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)site, o);
        return 0;
    }
    int i = 0;
    while (i < nhook_sites && hook_sites[i].site != site) i++;
    if (i == nhook_sites) { /* the site's stub, made once and kept */
        uint32_t out[20];
        HBHookRecord *rec = calloc(1, sizeof *rec);
        const uint64_t stub = i < SITES ? perm_alloc(80) : 0;
        if (!rec || !stub) {
            free(rec);
            return 0;
        }
        if (!hb_hook_build(out, stub, (uint64_t)(uintptr_t)main_ + site, original_word(site), rec,
                           (const void *)hb_hook_entry)) {
            say("main+%#llx: its instruction cannot move", (unsigned long long)site);
            free(rec);
            return 0;
        }
        put_raw(stub, out, 80);
        hook_sites[nhook_sites++] = (HookSite){site, stub, rec};
    }
    if (staging->nhooks == 32) return 0;
    staging->hooks[staging->nhooks++] = (HookUse){site, fn, staging_mod};
    return h_jump(site, hook_sites[i].stub);
}
static void *h_replace(uint64_t func, const void *with) {
    if (!installing("replace") || !with || func % 4 || func >= TEXT) return NULL;
    const char *o = owner_of(func, 4);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)func, o);
        return NULL;
    }
    int i = 0;
    while (i < nrepl_sites && repl_sites[i].func != func) i++;
    if (i == nrepl_sites) { /* the function's stub (ldr x16, its literal / br x16) and trampoline, made once and kept */
        uint32_t stub_w[4], tramp_w[8];
        const uint64_t stub = i < SITES ? perm_alloc(48) : 0;
        if (!stub || !hb_replace_build(stub_w, tramp_w, stub + 16, (uint64_t)(uintptr_t)main_ + func,
                                       original_word(func), with)) {
            say("main+%#llx: its first instruction cannot move", (unsigned long long)func);
            return NULL;
        }
        put_raw(stub, stub_w, 16);
        put_raw(stub + 16, tramp_w, 32);
        repl_sites[nrepl_sites++] = (ReplSite){func, stub, stub + 16};
    }
    if (staging->nrepls == 16) return NULL;
    staging->repls[staging->nrepls++] = (ReplUse){func, with, staging_mod};
    return h_jump(func, repl_sites[i].stub) ? (void *)(uintptr_t)repl_sites[i].tramp : NULL;
}
static uint64_t h_space(
    size_t bytes) { /* the k-th space of a mod: where the running generation has it, if its bytes come out the same */
    if (!installing("space") || !bytes || staging->nblocks == BLOCKS) return 0;
    bytes = (bytes + 15) & ~(size_t)15;
    const int k = staging_k++;
    const char *key = staging->mods[staging_mod]->key;
    Gen *old = atomic_load(&libs[staging->lib].active);
    uint64_t at = 0;
    int shared = 0;
    for (int b = 0; !no_reuse && old && b < old->nblocks; b++)
        if (old->blocks[b].k == k && old->blocks[b].size == bytes && !strcmp(old->blocks[b].modkey, key)) {
            at = old->blocks[b].at;
            shared = 1;
        }
    if (!at && !(at = block_alloc(bytes))) {
        say("no veneer space left for %s (%zu bytes; it comes back within seconds, or at a restart)", key, bytes);
        conflict = 1;
        return 0;
    }
    staging->blocks[staging->nblocks++] = (Block){at, bytes, staging_mod, k, shared, key, calloc(1, bytes)};
    return at;
}
static void h_put(uint64_t at, const void *bytes, size_t n) {
    if (!installing("put")) return;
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
static struct {
    char key[48];
    size_t size;
    void *p;
} kept[MAX];
static void *h_keep(const char *key, size_t size) {
    for (int i = 0; i < MAX; i++)
        if (kept[i].p && !strcmp(kept[i].key, key) && kept[i].size == size) return kept[i].p;
    for (int i = 0; i < MAX; i++)
        if (!kept[i].p) {
            snprintf(kept[i].key, sizeof kept[i].key, "%s", key);
            kept[i].size = size;
            return kept[i].p = calloc(1, size);
        }
    return NULL;
}
static uint32_t *h_sw(const char *key) {
    const int i = sw_index(key);
    return i < 0 ? &sw_none : &sw_on[i];
}
static const double *h_value(const char *key, const char *title, double lo, double hi, double fallback) {
    if (!installing("value") || !(lo < hi) || !isfinite(fallback)) return NULL;
    int i = 0;
    while (i < MAX && !(val_[i].used && !strcmp(val_[i].key, key))) i++;
    if (i == MAX) {
        i = 0;
        while (i < MAX && val_[i].used) i++;
        if (i == MAX) {
            say("values: no slot left for %s", key);
            return NULL;
        }
        snprintf(val_[i].key, sizeof val_[i].key, "%s", key);
        val_[i].used = 1;
        double v = fallback;
        for (int s = 0; s < nsaved; s++)
            if (!strcmp(saved[s].key, key)) v = saved[s].v;
        val_[i].lo = lo;
        val_[i].hi = hi;
        v = clampv(i, v);
        __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
    }
    snprintf(val_[i].title, sizeof val_[i].title, "%s", title ? title : key);
    snprintf(val_[i].owner, sizeof val_[i].owner, "%s", staging->mods[staging_mod]->title);
    val_[i].lo = lo;
    val_[i].hi = hi;
    double v = clampv(i, vals[i]);
    __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
    return &vals[i];
}
static int h_read(uint64_t a, void *out, size_t n) {
    mach_vm_size_t got = 0;
    return !mach_vm_read_overwrite(mach_task_self(), a, n, (mach_vm_address_t)(uintptr_t)out, &got) && got == n;
}
static void *h_upstream(const char *name) { return dlsym(RTLD_DEFAULT, name); }
static int (*game_input_fn)(void);
int hb_game_input(void) { return !game_input_fn || game_input_fn(); }
static void on(int kind, void *fn) {
    if (!installing("on_*") || !fn || staging->nhandlers == 64) return;
    staging->handlers[staging->nhandlers++] = (Handler){fn, kind, staging_mod, staging->mods[staging_mod]->order};
}
typedef void (*PadFn)(int, int, HBNpad *);
typedef void (*KeyFn)(int);
typedef void (*TickFn)(const HBPad *, int);
typedef int (*PromptFn)(int, unsigned);
typedef int (*SlopeFn)(void *, float, float, float, float, HBSlope);
typedef void (*OffFn)(void *);
typedef void (*CmdFn)(const char *);
static void h_on_pad(PadFn f) { on(H_PAD, (void *)f); }
static void h_on_key(KeyFn f) { on(H_KEY, (void *)f); }
static void h_on_tick(TickFn f) { on(H_TICK, (void *)f); }
static void h_on_prompt(PromptFn f) { on(H_PROMPT, (void *)f); }
static void h_on_slope(SlopeFn f) { on(H_SLOPE, (void *)f); }
static void h_on_off(OffFn f) { on(H_OFF, (void *)f); }
static void h_on_cmd(CmdFn f) { on(H_CMD, (void *)f); }
static HBHost host;

/* ---- the handlers of all libraries in one list per kind, by order: rebuilt at each commit, never changed or freed
 * ---- */
typedef struct {
    void *fn[H_KINDS][32];
    int n[H_KINDS];
} Handlers;
static _Atomic(Handlers *) handlers;
static void handlers_publish(void) {
    Handlers *h = calloc(1, sizeof *h);
    int order[H_KINDS][32];
    for (int l = 0; l < nlibs; l++) {
        Gen *g = atomic_load(&libs[l].active);
        for (int k = 0; g && k < g->nhandlers; k++) {
            const Handler *x = &g->handlers[k];
            int *n = &h->n[x->kind];
            if (*n == 32) continue;
            int at = *n;
            while (at > 0 && order[x->kind][at - 1] > x->order) {
                h->fn[x->kind][at] = h->fn[x->kind][at - 1];
                order[x->kind][at] = order[x->kind][at - 1];
                at--;
            }
            h->fn[x->kind][at] = x->fn;
            order[x->kind][at] = x->order;
            (*n)++;
        }
    }
    atomic_store_explicit(&handlers, h, memory_order_release);
}
static Handlers *hs(void) {
    static Handlers none;
    Handlers *h = atomic_load_explicit(&handlers, memory_order_acquire);
    return h ? h : &none;
}

/* ---- staging and committing generations ---- */
static void rollback(Gen *g, int m) { /* everything mod m staged, taken back (its fresh space never written) */
    int j = 0;
    for (int i = 0; i < g->npatch; i++)
        if (g->patches[i].mod != m) g->patches[j++] = g->patches[i];
    g->npatch = j;
    j = 0;
    for (int i = 0; i < g->nhooks; i++)
        if (g->hooks[i].mod != m) g->hooks[j++] = g->hooks[i];
    g->nhooks = j;
    j = 0;
    for (int i = 0; i < g->nrepls; i++)
        if (g->repls[i].mod != m) g->repls[j++] = g->repls[i];
    g->nrepls = j;
    j = 0;
    for (int i = 0; i < g->nhandlers; i++)
        if (g->handlers[i].mod != m) g->handlers[j++] = g->handlers[i];
    g->nhandlers = j;
    j = 0;
    for (int i = 0; i < g->nblocks; i++) {
        if (g->blocks[i].mod != m) {
            g->blocks[j++] = g->blocks[i];
            continue;
        }
        if (!g->blocks[i].shared) range_free(g->blocks[i].at - arena, g->blocks[i].size);
        free(g->blocks[i].shadow);
    }
    g->nblocks = j;
}
static int shared_same(Gen *g, int m) { /* a mod's reused space: its bytes as they are live */
    for (int b = 0; b < g->nblocks; b++)
        if (g->blocks[b].mod == m && g->blocks[b].shared &&
            memcmp(g->blocks[b].shadow, (void *)(uintptr_t)g->blocks[b].at, g->blocks[b].size))
            return 0;
    return 1;
}
static int calls_out(const Block *b) { /* bl / blr inside: a thread may come back into it from the call */
    for (size_t i = 0; i + 4 <= b->size; i += 4) {
        uint32_t w;
        memcpy(&w, b->shadow + i, 4);
        if ((w & 0xfc000000u) == 0x94000000u || (w & 0xfffffc1fu) == 0xd63f0000u) return 1;
    }
    return 0;
}
static int key_elsewhere(const char *key, int lib) { /* another library's mod now, or one staged in this batch */
    for (int l = 0; l < nlibs; l++) {
        Gen *g = atomic_load(&libs[l].active);
        if (l == lib || !g) continue;
        for (int i = 0; i < g->nmods; i++)
            if (!strcmp(g->mods[i]->key, key)) return l;
    }
    for (int b = 0; b < nbatch; b++)
        if (batch_gens[b]->lib != lib)
            for (int i = 0; i < batch_gens[b]->nmods; i++)
                if (!strcmp(batch_gens[b]->mods[i]->key, key)) return batch_gens[b]->lib;
    return -1;
}
static void stage(Gen *g) {
    Gen *old = atomic_load(&libs[g->lib].active);
    staging = g;
    for (int m = 0; m < g->nmods; m++) {
        const int other = key_elsewhere(g->mods[m]->key, g->lib);
        if (other >= 0) {
            snprintf(g->why[m], sizeof g->why[m], "%s is %s's", g->mods[m]->key, libs[other].name);
            say("%s", g->why[m]);
            continue;
        }
        int in = 0;
        for (int pass = 0; pass < 2; pass++) {
            staging_mod = m;
            staging_k = 0;
            conflict = 0;
            no_reuse = pass;
            staging_line[0] = 0;
            in = g->mods[m]->install(&host) && !conflict;
            if (in && !shared_same(g, m)) {
                rollback(g, m);
                in = 0;
                continue;
            } /* changed veneers: again, in fresh space */
            break;
        }
        if (!in) {
            rollback(g, m);
            snprintf(g->why[m], sizeof g->why[m], "%s", *staging_line ? staging_line : "its install said no");
        }
        g->in[m] = in;
        if (in) say("%s in", g->mods[m]->key);
        for (int j = 0; old && !in && j < old->nmods; j++)
            if (old->in[j] && !strcmp(old->mods[j]->key, g->mods[m]->key)) g->bad = 1;
    }
    staging = NULL;
}
static int gen_patches(Gen *g, uint64_t off, size_t n) {
    for (int p = 0; g && p < g->npatch; p++)
        if (g->patches[p].off == off && g->patches[p].n == n) return 1;
    return 0;
}
static void commit(Gen **gs, int n) { /* the batch's generations in: sites released before any is claimed */
    for (int i = 0; i < ntable; i++)
        for (int b = 0; b < n; b++)
            if (table[i].owner == gs[b]->lib && !gen_patches(gs[b], table[i].off, table[i].n)) {
                write_main(table[i].off, table[i].original, table[i].n);
                table[i].owner = -1;
                say("main+%#llx: the game's own again", (unsigned long long)table[i].off);
            }
    for (int b = 0; b < n; b++) { /* new veneers, hook functions, replace targets: before the branches to them land */
        Gen *g = gs[b];
        for (int k = 0; k < g->nblocks; k++)
            if (!g->blocks[k].shared) put_raw(g->blocks[k].at, g->blocks[k].shadow, g->blocks[k].size);
        for (int k = 0; k < g->nhooks; k++)
            for (int s = 0; s < nhook_sites; s++)
                if (hook_sites[s].site == g->hooks[k].site)
                    __atomic_store_n(&hook_sites[s].rec->fn, g->hooks[k].fn, __ATOMIC_RELEASE);
        for (int k = 0; k < g->nrepls; k++)
            for (int s = 0; s < nrepl_sites; s++)
                if (repl_sites[s].func == g->repls[k].func)
                    __atomic_store_n((uint64_t *)(uintptr_t)(arena_view + (repl_sites[s].stub + 8 - arena)),
                                     (uint64_t)(uintptr_t)g->repls[k].with, __ATOMIC_RELEASE);
    }
    for (int b = 0; b < n; b++)
        for (int p = 0; p < gs[b]->npatch; p++) {
            const Patch *x = &gs[b]->patches[p];
            int i = 0;
            while (i < ntable && !(table[i].off == x->off && table[i].n == x->n)) i++;
            if (i == ntable) {
                if (ntable == PATCHES) {
                    say("patch table full: main+%#llx left alone", (unsigned long long)x->off);
                    continue;
                }
                table[i].off = x->off;
                table[i].n = x->n;
                memcpy(table[i].original, main_ + x->off, x->n);
                ntable++;
            }
            table[i].owner = gs[b]->lib;
            if (memcmp(main_ + x->off, x->bytes, x->n)) write_main(x->off, x->bytes, x->n);
        }
    for (int b = 0; b < n; b++) {
        Gen *g = gs[b], *old = atomic_exchange(&libs[g->lib].active, g);
        for (int k = 0; old && k < old->nblocks; k++) { /* the old generation's space no longer used */
            int kept_on = 0;
            for (int j = 0; j < g->nblocks; j++) kept_on |= g->blocks[j].at == old->blocks[k].at;
            if (!kept_on) block_retire(old->blocks[k].at, old->blocks[k].size, calls_out(&old->blocks[k]));
        }
        for (int m = 0; m < g->nmods; m++) { /* parents within the library */
            const int s = sw_index(g->mods[m]->key);
            if (s < 0) continue;
            sw_[s].parent = -1;
            for (int p = 0; g->mods[m]->parent && p < g->nmods; p++)
                if (!strcmp(g->mods[p]->key, g->mods[m]->parent)) sw_[s].parent = sw_index(g->mods[m]->parent);
        }
    }
    for (int s = 0; s < nhook_sites;
         s++) { /* a hook no library has any more: the instruction alone (its site is the game's own) */
        int used = 0;
        for (int l = 0; l < nlibs; l++) {
            Gen *g = atomic_load(&libs[l].active);
            for (int k = 0; g && k < g->nhooks; k++) used |= g->hooks[k].site == hook_sites[s].site;
        }
        if (!used) __atomic_store_n(&hook_sites[s].rec->fn, NULL, __ATOMIC_RELEASE);
    }
    sw_derive();
    handlers_publish();
}

/* ---- loading libraries: a batch of files (one note), unloading, keeping ---- */
static int read_uuid(const char *path, uint8_t uuid[16]) { /* the image's LC_UUID, bounds checked */
    FILE *f = fopen(path, "rb");
    uint8_t buf[65536];
    const size_t got = f ? fread(buf, 1, sizeof buf, f) : 0;
    if (f) fclose(f);
    const struct mach_header_64 *mh = (const void *)buf;
    if (got < sizeof *mh || mh->magic != MH_MAGIC_64 || sizeof *mh + mh->sizeofcmds > got) return 0;
    for (size_t off = sizeof *mh, i = 0;
         i < mh->ncmds && off + sizeof(struct load_command) <= sizeof *mh + mh->sizeofcmds; i++) {
        const struct load_command *lc = (const void *)(buf + off);
        if (lc->cmdsize < sizeof *lc || off + lc->cmdsize > sizeof *mh + mh->sizeofcmds) return 0;
        if (lc->cmd == LC_UUID && lc->cmdsize >= sizeof(struct uuid_command)) {
            memcpy(uuid, ((const struct uuid_command *)lc)->uuid, 16);
            return 1;
        }
        off += lc->cmdsize;
    }
    return 0;
}
static int lib_name(const char *path, char name[32]) { /* freecam.dylib, freecam-1765.dylib: freecam */
    const char *b = strrchr(path, '/') ? strrchr(path, '/') + 1 : path;
    size_t n = 0;
    while (b[n] && b[n] != '.' && b[n] != '-' && n < 31) n++;
    memcpy(name, b, n);
    name[n] = 0;
    for (size_t i = 0; i < n; i++)
        if (!((name[i] >= 'a' && name[i] <= 'z') || (name[i] >= '0' && name[i] <= '9') || name[i] == '_')) return 0;
    return n > 0;
}
static int lib_slot(const char *name) {
    for (int l = 0; l < nlibs; l++)
        if (!strcmp(libs[l].name, name)) return l;
    if (nlibs == LIBS) return -1;
    snprintf(libs[nlibs].name, sizeof libs[nlibs].name, "%s", name);
    return nlibs++;
}
static int count_in(Gen *g) {
    int in = 0;
    for (int i = 0; g && i < g->nmods; i++) in += g->in[i];
    return in;
}
static void batch(char paths[][1100], const int *force, int n,
                  const char *verb) { /* the libraries from these files, together */
    NSMutableArray *parts = [NSMutableArray array];
    int bad_any = 0;
    Gen *gs[LIBS];
    int ng = 0;
    for (int i = 0; i < n && ng < LIBS; i++) {
        char name[32];
        struct stat st;
        Gen *g = NULL;
        const char *why = NULL;
        int l = -1;
        if (!lib_name(paths[i], name))
            why = "not a library name ([a-z0-9_] then .dylib or -<n>.dylib)";
        else if (stat(paths[i], &st))
            why = "no such file";
        if (!why) {
            pthread_mutex_lock(&lock);
            if ((l = lib_slot(name)) < 0) why = "too many libraries";
            pthread_mutex_unlock(&lock);
        }
        if (!why) {
            pthread_mutex_lock(&lock);
            const int gen = libs[l].gens + 1;
            pthread_mutex_unlock(&lock); /* counted once it loads (a skip is none) */
            g = calloc(1, sizeof *g);
            g->lib = l;
            g->n = gen;
            g->at = time(NULL);
            snprintf(g->path, sizeof g->path, "%s", paths[i]);
            g->start = !strncmp(paths[i], mods_dir, strlen(mods_dir)) && paths[i][strlen(mods_dir)] == '/';
            snprintf(g->copy, sizeof g->copy, "%s/gen/%s-%d.dylib", dir, name, gen);
            NSError *e = nil;
            [NSFileManager.defaultManager removeItemAtPath:@(g->copy) error:nil];
            Gen *old = atomic_load(&libs[l].active);
            if (![NSFileManager.defaultManager copyItemAtPath:@(paths[i]) toPath:@(g->copy) error:&e])
                why = "no copy";
            else if (!read_uuid(g->copy, g->uuid))
                why = "not a 64-bit image";
            else if (!force[i] && old && !old->empty && count_in(old) == old->nmods &&
                     !memcmp(old->uuid, g->uuid, 16)) {
                say("%s: unchanged, skipped", name);
                [parts addObject:[NSString stringWithFormat:@"%s unchanged", name]];
                unlink(g->copy);
                free(g);
                continue;
            } else {
                void *image = dlopen(g->copy, RTLD_NOW | RTLD_LOCAL);
                const int *abi = image ? dlsym(image, "hb_abi") : NULL;
                const HBMod *(*module)(int *) = image ? (const HBMod *(*)(int *))dlsym(image, "hb_module") : NULL;
                if (!image)
                    why = dlerror();
                else if (!abi || *abi != HB_ABI || !module)
                    why = !abi             ? "built for an older loader (no hb_abi)"
                          : *abi != HB_ABI ? "built for another loader ABI"
                                           : "no hb_module";
                else {
                    int count = 0;
                    const HBMod *m = module(&count);
                    g->nmods = count < MAX ? count : MAX;
                    g->stop = (int (*)(void))dlsym(image, "hb_stop");
                    for (int k = 0; k < g->nmods; k++) g->mods[k] = &m[k];
                    for (int a = 0; a < g->nmods; a++)
                        for (int b = a + 1; b < g->nmods; b++)
                            if (g->mods[b]->order < g->mods[a]->order) {
                                const HBMod *t = g->mods[a];
                                g->mods[a] = g->mods[b];
                                g->mods[b] = t;
                            }
                }
            }
        }
        if (why) {
            say("%s: refused (%s)", *name ? name : paths[i], why);
            [parts addObject:[NSString stringWithFormat:@"%s refused (%@)", *name ? name : "?", @(why)]];
            bad_any = 1;
            pthread_mutex_lock(&lock);
            event(1, "%s refused: %s", *name ? name : paths[i], why);
            pthread_mutex_unlock(&lock);
            free(g);
            continue;
        }
        int dup = 0;
        for (int k = 0; k < ng; k++) dup |= gs[k]->lib == g->lib;
        if (dup) {
            say("%s: twice in one reload; the first", name);
            free(g);
            continue;
        }
        pthread_mutex_lock(&lock);
        libs[g->lib].gens = g->n;
        pthread_mutex_unlock(&lock);
        gs[ng++] = g;
    }
    pthread_mutex_lock(&lock);
    nbatch = 0;
    for (int i = 0; i < ng; i++) {
        batch_gens[nbatch++] = gs[i];
        stage(gs[i]);
    }
    Gen *ok[LIBS];
    int nok = 0;
    for (int i = 0; i < ng; i++) {
        Gen *g = gs[i], *old = atomic_load(&libs[g->lib].active);
        const char *name = libs[g->lib].name;
        if (g->bad) {
            NSMutableArray *lost = [NSMutableArray array];
            for (int m = 0; m < g->nmods; m++)
                if (!g->in[m])
                    for (int j = 0; old && j < old->nmods; j++)
                        if (old->in[j] && !strcmp(old->mods[j]->key, g->mods[m]->key))
                            [lost addObject:@(g->mods[m]->key)];
            for (int m = 0; m < g->nmods; m++) rollback(g, m);
            say("%s: generation %d refused: %s would be out; generation %d stays", name, g->n,
                [lost componentsJoinedByString:@", "].UTF8String, old ? old->n : 0);
            event(1, "%s refused: %s would be out", name, [lost componentsJoinedByString:@", "].UTF8String);
            [parts addObject:[NSString stringWithFormat:@"%s refused (%@ would be out · gen %d stays)", name,
                                                        [lost componentsJoinedByString:@", "], old ? old->n : 0]];
            bad_any = 1;
            continue;
        }
        ok[nok++] = g;
    }
    commit(ok, nok);
    nbatch = 0;
    for (int i = 0; i < nok; i++) {
        Gen *g = ok[i];
        const char *name = libs[g->lib].name;
        NSMutableArray *fresh = [NSMutableArray array], *out = [NSMutableArray array];
        for (int m = 0; m < g->nmods; m++) {
            int seen = starting;
            for (int k = 0; k < nstart_keys; k++) seen |= !strcmp(start_keys[k], g->mods[m]->key);
            if (starting && nstart_keys < MAX) snprintf(start_keys[nstart_keys++], 40, "%s", g->mods[m]->key);
            if (!seen) [fresh addObject:@(g->mods[m]->key)];
            if (!g->in[m]) [out addObject:@(g->mods[m]->key)];
        }
        if (!g->start) snprintf(libs[g->lib].dev_path, sizeof libs[g->lib].dev_path, "%s", g->path);
        say("%s: generation %d in, %d of %d mods (%s)", name, g->n, count_in(g), g->nmods,
            g->start ? "start version" : g->path);
        NSMutableString *p = [NSMutableString stringWithFormat:@"%s gen %d", name, g->n];
        if (fresh.count) [p appendFormat:@" · new: %@", [fresh componentsJoinedByString:@", "]];
        if (out.count) {
            [p appendFormat:@" · out: %@", [out componentsJoinedByString:@", "]];
            bad_any = 1;
        }
        [parts addObject:p];
        event(out.count > 0, "%s", p.UTF8String);
    }
    int in = 0, total = 0, sw = 0, loaded = 0;
    for (int l = 0; l < nlibs; l++) {
        Gen *g = atomic_load(&libs[l].active);
        if (!g || g->empty) continue;
        loaded++;
        for (int m = 0; m < g->nmods; m++) {
            total++;
            in += g->in[m];
            const int s = sw_index(g->mods[m]->key);
            sw += g->in[m] && s >= 0 && sw_on[s];
        }
    }
    pthread_mutex_unlock(&lock);
    say("mods: %d of %d in, %d switched on, %d libraries (%s)", in, total, sw, loaded, verb);
    if (!starting || bad_any)
        ui_note([NSString stringWithFormat:@"Homebrew %s: %@ · %d of %d mods in", verb,
                                           [parts componentsJoinedByString:@" · "], in, total],
                bad_any, starting ? 60 : 0);
    ui_changed();
}
static void unload(const char *name) {
    int l = 0;
    while (l < nlibs && strcmp(libs[l].name, name)) l++;
    Gen *old = l < nlibs ? atomic_load(&libs[l].active) : NULL;
    if (!old || old->empty) {
        say("%s: not loaded", name);
        return;
    }
    for (int i = 0; old->stop && i < 50 && !old->stop(); i++) usleep(20000); /* it lands first (outside the lock) */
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
    ui_note([NSString stringWithFormat:@"Homebrew: %s unloaded", name], NO, 0);
    ui_changed();
}
static void keep(const char *name) { /* the running build becomes the start version (the old one in mods/.previous/) */
    int l = 0;
    while (l < nlibs && strcmp(libs[l].name, name)) l++;
    Gen *g = l < nlibs ? atomic_load(&libs[l].active) : NULL;
    if (!g || g->empty || g->start) {
        say("%s: nothing to keep", name);
        return;
    }
    char to[1300], prev[1300], tmp[1300];
    snprintf(to, sizeof to, "%s/%s.dylib", mods_dir, name);
    snprintf(prev, sizeof prev, "%s/.previous/%s.dylib", mods_dir, name);
    snprintf(tmp, sizeof tmp, "%s/.%s.new", mods_dir, name);
    [NSFileManager.defaultManager createDirectoryAtPath:@(prev).stringByDeletingLastPathComponent
                            withIntermediateDirectories:YES
                                             attributes:nil
                                                  error:nil];
    unlink(tmp);
    NSError *e = nil;
    if (![NSFileManager.defaultManager copyItemAtPath:@(g->copy) toPath:@(tmp) error:&e]) {
        say("%s: not kept (%s)", name, e.localizedDescription.UTF8String);
        return;
    }
    unlink(prev);
    rename(to, prev);
    rename(tmp, to);
    pthread_mutex_lock(&lock);
    g->start = 1;
    snprintf(g->path, sizeof g->path, "%s", to);
    event(0, "%s gen %d kept as the start version", name, g->n);
    pthread_mutex_unlock(&lock);
    say("%s: generation %d kept as the start version (the one before: %s)", name, g->n, prev);
    ui_note([NSString stringWithFormat:@"Homebrew: %s kept as the start version", name], NO, 0);
    ui_changed();
}
static void load_start(int only_lib, const char *name) { /* the start versions (all, or one library's) */
    char (*paths)[1100] = calloc(LIBS, 1100);
    int force[LIBS] = {0}, n = 0;
    DIR *dp = opendir(mods_dir);
    struct dirent *e;
    char nm[32];
    while (dp && (e = readdir(dp)) && n < LIBS) {
        const size_t len = strlen(e->d_name);
        if (e->d_name[0] == '.' || len < 7 || strcmp(e->d_name + len - 6, ".dylib") || !lib_name(e->d_name, nm) ||
            (only_lib && strcmp(nm, name)))
            continue;
        snprintf(paths[n++], 1100, "%s/%s", mods_dir, e->d_name);
    }
    if (dp) closedir(dp);
    qsort(paths, (size_t)n, 1100, (int (*)(const void *, const void *))strcmp);
    if (n)
        batch(paths, force, n,
              only_lib   ? "back to the start version"
              : starting ? "started"
                         : "back to the start versions");
    else
        say("no start version%s%s in %s", only_lib ? " of " : "s", only_lib ? name : "", mods_dir);
    free(paths);
}
void hb_state(HBState *s) {
    memset(s, 0, sizeof *s);
    pthread_mutex_lock(&lock);
    for (int l = 0; l < nlibs && s->nlibs < 16; l++) {
        Gen *g = atomic_load(&libs[l].active);
        char p[1300];
        uint8_t u[16];
        if (!strcmp(libs[l].name, "developer") && (!g || g->empty)) continue; /* shown only while something is traced */
        HBLibState *x = &s->libs[s->nlibs++];
        snprintf(x->name, sizeof x->name, "%s", libs[l].name);
        snprintf(x->title, sizeof x->title, "%s", libs[l].name);
        if (!g) continue;
        x->gen = g->n;
        x->start = g->start;
        x->unloaded = g->empty;
        x->at = (long)g->at;
        snprintf(p, sizeof p, "%s/%s.dylib", mods_dir, libs[l].name);
        x->can_start = (g->empty || !g->start) && read_uuid(p, u) && (g->empty || memcmp(u, g->uuid, 16));
        x->can_latest = *libs[l].dev_path && read_uuid(libs[l].dev_path, u) && (g->empty || memcmp(u, g->uuid, 16));
        for (int m = 0; m < g->nmods && x->nmods < 12; m++) {
            HBModState *y = &x->mods[x->nmods++];
            const HBMod *d = g->mods[m];
            const int i = sw_index(d->key);
            if (m == 0) {
                snprintf(x->title, sizeof x->title, "%s", d->section);
                char *paren = strstr(x->title, " (");
                if (paren) *paren = 0;
            }
            snprintf(y->key, sizeof y->key, "%s", d->key);
            snprintf(y->title, sizeof y->title, "%s", d->title);
            snprintf(y->why, sizeof y->why, "%s", g->why[m]);
            y->in = g->in[m];
            y->want = i >= 0 && sw_[i].want;
            y->on = i >= 0 && sw_on[i];
            y->child = d->parent != NULL;
            x->out |= !y->in;
            y->fresh = 1;
            for (int k = 0; k < nstart_keys; k++) y->fresh &= !!strcmp(start_keys[k], d->key);
        }
    }
    for (int i = 0; i < MAX && s->nvalues < 32; i++)
        if (val_[i].used) {
            HBValueState *v = &s->values[s->nvalues++];
            snprintf(v->key, sizeof v->key, "%s", val_[i].key);
            snprintf(v->title, sizeof v->title, "%s", val_[i].title);
            snprintf(v->owner, sizeof v->owner, "%s", val_[i].owner);
            v->lo = val_[i].lo;
            v->hi = val_[i].hi;
            v->v = vals[i];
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
uint8_t *hb_main(void) { return main_; }
int hb_read(uint64_t a, void *out, size_t n) { return h_read(a, out, n); }
int hb_region(uint64_t *a, uint64_t *size, int *prot) {
    mach_vm_address_t x = *a;
    mach_vm_size_t sz;
    vm_prot_t p;
    if (!region(&x, &sz, &p)) return 0;
    *a = x;
    *size = sz;
    *prot = p;
    return 1;
}
uint32_t *hb_sw_slot(const char *key) {
    uint32_t *p = NULL;
    pthread_mutex_lock(&lock);
    for (int i = 0; i < MAX; i++)
        if (sw_[i].used && !strcmp(sw_[i].key, key)) p = &sw_on[i];
    pthread_mutex_unlock(&lock);
    return p;
}
const double *hb_value_slot(const char *key) {
    const double *p = NULL;
    pthread_mutex_lock(&lock);
    for (int i = 0; i < MAX; i++)
        if (val_[i].used && !strcmp(val_[i].key, key)) p = &vals[i];
    pthread_mutex_unlock(&lock);
    return p;
}
/* traces: the library "developer", one hook per traced site, committed like any library (the command thread) */
static HBMod dev_mods[8];
static char dev_keys[8][16], dev_titles[8][64];
static uint64_t dev_sites[8];
static void (*dev_fns[8])(HBContext *);
static int dev_install(const HBHost *h) { return h->hook(dev_sites[staging_mod], dev_fns[staging_mod]); }
int hb_dev_hooks(int n, const uint64_t *sites, void (*const *fns)(HBContext *), char *why, size_t len) {
    pthread_mutex_lock(&lock);
    const int l = lib_slot("developer");
    int ok = l >= 0;
    if (!ok) {
        snprintf(why, len, "too many libraries");
        pthread_mutex_unlock(&lock);
        return 0;
    }
    Gen *g = calloc(1, sizeof *g);
    g->lib = l;
    g->n = ++libs[l].gens;
    g->at = time(NULL);
    g->empty = n == 0;
    g->nmods = n < 8 ? n : 8;
    snprintf(g->path, sizeof g->path, "tools/hb trace");
    for (int i = 0; i < g->nmods; i++) {
        dev_sites[i] = sites[i];
        dev_fns[i] = fns[i];
        snprintf(dev_keys[i], sizeof dev_keys[i], "trace%d", i);
        snprintf(dev_titles[i], sizeof dev_titles[i], "Tracing main+%#llx", (unsigned long long)sites[i]);
        dev_mods[i] = (HBMod){9000 + i, dev_keys[i], dev_titles[i], "Developer (tools/hb)", NULL, dev_install};
        g->mods[i] = &dev_mods[i];
    }
    nbatch = 1;
    batch_gens[0] = g;
    stage(g);
    for (int m = 0; m < g->nmods; m++)
        if (!g->in[m]) {
            ok = 0;
            snprintf(why, len, "%s", g->why[m]);
        }
    if (ok) {
        Gen *one[1] = {g};
        commit(one, 1);
    } else
        for (int m = 0; m < g->nmods; m++) rollback(g, m);
    nbatch = 0;
    pthread_mutex_unlock(&lock);
    ui_changed();
    return ok;
}

/* ---- the stable dispatchers ---- */
typedef int (*npad_fn)(HBNpad *, int, const uint32_t *);
static npad_fn npad_orig[5];
static int npad(int i, HBNpad *o, int max, const uint32_t *id) {
    const int n = npad_orig[i](o, max, id);
    Handlers *h = hs();
    ui_pad(i, n, o); /* the panel first: while it is open the mods (and the game) get a pad at rest */
    for (int k = 0; k < h->n[H_PAD]; k++) ((PadFn)h->fn[H_PAD][k])(i, n, o);
    return n;
}
#define NPAD(i)                                                                                                        \
    static int npad##i(HBNpad *o, int max, const uint32_t *id) { return npad(i, o, max, id); }
NPAD(0) NPAD(1) NPAD(2) NPAD(3) NPAD(4) void hb_key(int code) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_KEY]; k++) ((KeyFn)h->fn[H_KEY][k])(code);
}
void hb_tick(const HBPad *pads, int n) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_TICK]; k++) ((TickFn)h->fn[H_TICK][k])(pads, n);
}
typedef int (*draw_fn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static draw_fn draw_original;
static int draw(const void *b, unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    int device = 0;
    Handlers *x = hs();
    if (b) memcpy(&device, b, sizeof device);
    for (int k = 0; k < x->n[H_PROMPT]; k++) {
        const int r = ((PromptFn)x->fn[H_PROMPT][k])(device, cp);
        if (r >= 0) return r;
    }
    static atomic_int told;
    if (!atomic_exchange(&told, 1)) say("prompts: upstream draws device %d's prompts itself", device);
    return draw_original(b, cp, px, w, h, stride);
}
static void (*slope_imp)(id, SEL, float, float, float, float);
static void (*off_imp)(id, SEL);
static void slope_call(void *t, float s, float e, float lo, float hi) {
    slope_imp((__bridge id)t, @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:),
              s, e, lo, hi);
}
static void slope(id self, SEL cmd, float s, float e, float lo, float hi) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_SLOPE]; k++)
        if (((SlopeFn)h->fn[H_SLOPE][k])((__bridge void *)self, s, e, lo, hi, slope_call)) return;
    slope_imp(self, cmd, s, e, lo, hi);
}
static void off(id self, SEL cmd) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_OFF]; k++) ((OffFn)h->fn[H_OFF][k])((__bridge void *)self);
    off_imp(self, cmd);
}
static void install_dispatchers(void) {
    static const uint64_t slot[5] = {0x398b590, 0x398b598, 0x398b5a0, 0x398b5a8,
                                     0x398b5b0}; /* GetNpadStates: JoyDual FullKey JoyLeft JoyRight Handheld */
    static const npad_fn wrap[5] = {npad0, npad1, npad2, npad3, npad4};
    for (int i = 0; i < 5; i++) {
        uint64_t p;
        memcpy(&p, main_ + slot[i], 8);
        npad_orig[i] = (npad_fn)(uintptr_t)p;
        if (p) {
            const uint64_t w = (uint64_t)(uintptr_t)wrap[i];
            write_main(slot[i], (const uint8_t *)&w, 8);
        }
    }
    /* upstream's prompt drawing: its first word becomes a branch to a stub in a page mapped within a branch of it (the
       trampoline goes on at +4, so only that word may change); the page of its code a private copy */
    uint8_t *target = dlsym(RTLD_DEFAULT, "runtime_prompt_draw");
    uint32_t stub_w[4], tramp_w[8];
    const uint64_t t = (uint64_t)(uintptr_t)target;
    uint8_t *near = target ? mmap((void *)(uintptr_t)(t & ~0x3fffull), 0x4000, PROT_READ | PROT_WRITE,
                                  MAP_PRIVATE | MAP_ANON, -1, 0)
                           : MAP_FAILED;
    const uint64_t stub = (uint64_t)(uintptr_t)near, reach = (stub > t ? stub - t : t - stub) < (1ull << 27) - 64;
    uint32_t w = 0;
    if (target) memcpy(&w, target, 4);
    if (near != MAP_FAILED && reach && hb_replace_build(stub_w, tramp_w, stub + 16, t, w, (const void *)draw)) {
        memcpy(near, stub_w, 16);
        memcpy(near + 16, tramp_w, 32);
        mprotect(near, 0x4000, PROT_READ | PROT_EXEC);
        sys_icache_invalidate(near, 48);
        draw_original = (draw_fn)(uintptr_t)(stub + 16);
        const uint32_t b = a64_b(t, stub);
        const mach_vm_address_t page = t & ~(mach_vm_address_t)(getpagesize() - 1);
        if (!mach_vm_protect(mach_task_self(), page, getpagesize(), FALSE,
                             VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY)) {
            __atomic_store_n((uint32_t *)(uintptr_t)target, b, __ATOMIC_RELEASE);
            mach_vm_protect(mach_task_self(), page, getpagesize(), FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
            sys_icache_invalidate(target, 4);
        }
    } else if (target) {
        if (near != MAP_FAILED) munmap(near, 0x4000);
        say("loader: upstream's prompt drawing left alone (%s)", near == MAP_FAILED ? "no page"
                                                                 : !reach ? "no page within a branch"
                                                                          : "its first instruction cannot move");
    }
    game_input_fn = dlsym(RTLD_DEFAULT, "runtime_gamepad_game_input");
}

/* ---- commands (the command file, the UI's queue, the developer socket): reload, load, unload, keep, start, latest,
   set, value, state, word, panel / menu, mark; the rest goes to the mods ---- */
static void state(void) {
    HBState *s = calloc(1, sizeof *s);
    hb_state(s);
    for (int l = 0; l < s->nlibs; l++) {
        const HBLibState *x = &s->libs[l];
        say("state %s: %s generation %d%s", x->name, x->unloaded ? "unloaded," : "", x->gen,
            x->start ? " (start version)" : " (dev)");
        for (int m = 0; m < x->nmods; m++)
            say("state   %s: %s, %s%s%s", x->mods[m].key, x->mods[m].in ? "in" : "out", x->mods[m].on ? "on" : "off",
                *x->mods[m].why ? ": " : "", x->mods[m].why);
    }
    for (int i = 0; i < s->nvalues; i++) say("state value %s = %g", s->values[i].key, s->values[i].v);
    free(s);
}
static void command(char *line) {
    char b[64];
    double v;
    unsigned long long off;
    line[strcspn(line, "\r\n")] = 0;
    const int load = !strncmp(line, "load ", 5), forced = !strncmp(line, "reload! ", 8);
    if (load || forced ||
        !strncmp(line, "reload ", 7)) { /* absolute paths, split only before " /" (they may hold spaces) */
        char (*paths)[1100] = calloc(LIBS, 1100);
        int force[LIBS], n = 0;
        for (const char *p = line + (load ? 5 : forced ? 8 : 7); *p && n < LIBS;) {
            const char *next = strstr(p, " /");
            const size_t len = next ? (size_t)(next - p) : strlen(p);
            if (len) {
                force[n] = forced;
                snprintf(paths[n++], 1100, "%.*s", (int)len, p);
            }
            p = next ? next + 1 : p + len;
        }
        batch(paths, force, n, load ? "loaded" : "reloaded");
        free(paths);
    } else if (sscanf(line, "unload %63s", b) == 1)
        unload(b);
    else if (sscanf(line, "keep %63s", b) == 1 && strcmp(b, "all"))
        keep(b);
    else if (!strcmp(line, "keep all")) {
        for (int l = 0; l < nlibs; l++) {
            Gen *g = atomic_load(&libs[l].active);
            if (g && !g->empty && !g->start) keep(libs[l].name);
        }
    } else if (sscanf(line, "start %63s", b) == 1) {
        if (strcmp(b, "all"))
            load_start(1, b);
        else
            load_start(0, NULL);
    } else if (sscanf(line, "latest %63s", b) == 1) {
        char (*p)[1100] = calloc(1, 1100);
        int f = 0, l = 0;
        while (l < nlibs && strcmp(libs[l].name, b)) l++;
        if (l < nlibs && *libs[l].dev_path) {
            snprintf(p[0], 1100, "%s", libs[l].dev_path);
            batch(p, &f, 1, "latest build");
        } else
            say("%s: no build from elsewhere yet", b);
        free(p);
    } else if (sscanf(line, "set %63s %lf", b, &v) == 2)
        hb_switch(b, v != 0);
    else if (sscanf(line, "value %63s %lf", b, &v) == 2)
        hb_value_set(b, v);
    else if (!strcmp(line, "state"))
        state();
    else if (sscanf(line, "word %llx", &off) == 1)
        say("main+%#llx %08x", off, h_word(off));
    else if (!strcmp(line, "dev-hooks"))
        dev_apply();
    else if (!strncmp(line, "panel", 5) || !strcmp(line, "menu"))
        ui_command(line);
    else if (!strncmp(line, "mark ", 5))
        say("%s", line); /* tests: a line in the log between phases */
    else {
        Handlers *h = hs();
        for (int k = 0; k < h->n[H_CMD]; k++) ((CmdFn)h->fn[H_CMD][k])(line);
    }
}
typedef struct {
    char line[1200];
    int fd;
    __unsafe_unretained dispatch_semaphore_t done;
} Posted;
static pthread_mutex_t posted_lock = PTHREAD_MUTEX_INITIALIZER;
static Posted posted[16];
static int nposted;
static int post(const char *line, int fd, dispatch_semaphore_t done) {
    pthread_mutex_lock(&posted_lock);
    const int ok = nposted < 16;
    if (ok) {
        snprintf(posted[nposted].line, sizeof posted[0].line, "%s", line);
        posted[nposted].fd = fd;
        posted[nposted++].done = done;
    }
    pthread_mutex_unlock(&posted_lock);
    return ok;
}
void hb_post(const char *line) { post(line, -1, nil); }
int hb_run(const char *line, int fd) {
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    if (!post(line, fd, done)) return 0;
    dispatch_semaphore_wait(done, DISPATCH_TIME_FOREVER);
    return 1;
}
static void *commands(void *path) {
    struct stat st;
    long at = stat(path, &st) ? 0 : (long)st.st_size;
    char line[1200]; /* from the end: old lines are done */
    for (FILE *f;; usleep(50000)) {
        for (;;) {
            pthread_mutex_lock(&posted_lock);
            const int have = nposted > 0;
            Posted p = {"", -1, nil};
            if (have) {
                p = posted[0];
                memmove(&posted[0], &posted[1], sizeof posted[0] * (size_t)--nposted);
            }
            pthread_mutex_unlock(&posted_lock);
            if (!have) break;
            reply_fd = p.fd;
            command(p.line);
            reply_fd = -1;
            if (p.done) dispatch_semaphore_signal(p.done);
        }
        if (!(f = fopen(path, "r"))) continue;
        for (fseek(f, at, SEEK_SET); fgets(line, sizeof line, f) && strchr(line, '\n');) {
            at = ftell(f);
            command(line);
        }
        fclose(f);
    }
    return NULL;
}

/* ---- the start ---- */
/* The crash guard's marker: made before the start versions load, gone 20 s later or at a normal end. Upstream ends the
   process with _exit (0 on a close, 128 + the signal after a crash report), so _exit is interposed: 0 takes the marker
   away, a crash leaves it, and the next start runs without the mods once. */
static void unmark(void) { unlink(marker); }
static void hb_exit(int code) {
    if (code == 0 && *marker) unlink(marker);
    _exit(code);
}
__attribute__((used, section("__DATA,__interpose"))) static const struct {
    const void *with, *instead_of;
} interpose_exit = {(const void *)hb_exit, (const void *)_exit};
static void *start_thread(void *arg) {
    (void)arg;
    for (int i = 0; i < 6000 && !(main_ = find_main()); i++)
        usleep(20000); /* the loader makes it executable within seconds */
    const char *c = getenv("TOTK_CONTROLS"), *home = getenv("HOME"), *e;
    char *slash;
    if (c && *c)
        snprintf(dir, sizeof dir, "%s", c);
    else
        snprintf(dir, sizeof dir, "%s/Library/Application Support/MacNativeGames/TOTK/x", home ? home : "");
    if ((slash = strrchr(dir, '/'))) *slash = 0;
    snprintf(settings, sizeof settings, "%s/homebrew-mods.txt", dir);
    char hb[1200], gen[1300], cmds[1300];
    snprintf(hb, sizeof hb, "%s/homebrew", dir);
    snprintf(gen, sizeof gen, "%s/gen", hb);
    mkdir(hb, 0755);
    [NSFileManager.defaultManager removeItemAtPath:@(gen) error:nil];
    mkdir(gen, 0755);
    snprintf(dir, sizeof dir, "%s", hb); /* from here: <data>/homebrew */
    snprintf(logpath, sizeof logpath, "%s",
             (e = getenv("TOTK_HOMEBREW_LOG")) && *e
                 ? e
                 : [@(hb) stringByAppendingPathComponent:@"homebrew.log"].UTF8String);
    snprintf(mods_dir, sizeof mods_dir, "%s",
             (e = getenv("TOTK_HOMEBREW_MODS")) && *e ? e : [@(hb) stringByAppendingPathComponent:@"mods"].UTF8String);
    snprintf(marker, sizeof marker, "%s/starting", hb);
    logfile = fopen(logpath, "a");
    FILE *f = fopen(settings, "r");
    char line[1024] = "", *save = NULL;
    if (f) {
        if (fgets(line, sizeof line, f)) line[strcspn(line, "\r\n")] = 0;
        fclose(f);
    }
    for (char *w = strtok_r(line, "+ ", &save); w; w = strtok_r(NULL, "+ ", &save)) {
        const int i = strcmp(w, "none") ? sw_index(w) : -1;
        if (i >= 0) sw_[i].want = 0;
    }
    values_read();
    if (!main_ || !make_space()) {
        say("no 1.4.3 main, or no room near it: no mods");
        return NULL;
    }
    host = (HBHost){sizeof(HBHost), HB_ABI,     main_,    h_word,        h_expect, h_space,  h_put,
                    h_patch,        h_jump,     h_hook,   h_replace,     h_keep,   h_sw,     h_value,
                    h_read,         h_upstream, hb_say,   hb_game_input, h_on_pad, h_on_key, h_on_tick,
                    h_on_prompt,    h_on_slope, h_on_off, h_on_cmd};
    range_free(0, vroom);
    say("loader: main at %p, veneer space at %#llx (%zu bytes)", (void *)main_, (unsigned long long)arena, room);
    install_dispatchers();
    struct stat st;
    if (!stat(marker, &st)) { /* the last start ended before its mods settled: this one without them, once */
        unlink(marker);
        say("the last start ended within 20 s of loading its mods: this start runs without them");
        ui_note(@"Homebrew: the last start ended right after loading the mods, so this one runs without them (Homebrew "
                @"› Back to start versions loads them)",
                YES, 60);
        pthread_mutex_lock(&lock);
        event(1, "started without mods (the last start ended within 20 s)");
        pthread_mutex_unlock(&lock);
    } else {
        save_file(marker, "loading\n");
        atexit(unmark); /* a normal end within the 20 s is no reason */
        load_start(0, NULL);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 20 * NSEC_PER_SEC),
                       dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{ unlink(marker); });
    }
    starting = 0;
    dispatch_async(dispatch_get_main_queue(), ^{ ui_start(); });
    snprintf(cmds, sizeof cmds, "%s",
             (e = getenv("TOTK_HOMEBREW_INPUT")) && *e
                 ? e
                 : [@(hb) stringByAppendingPathComponent:@"commands.txt"].UTF8String);
    pthread_t t;
    pthread_create(&t, NULL, commands, strdup(cmds));
    pthread_detach(t);
    dev_start((e = getenv("TOTK_HOMEBREW_SOCK")) && *e ? e
                                                       : [@(hb) stringByAppendingPathComponent:@"dev.sock"].UTF8String);
    return NULL;
}
__attribute__((constructor)) static void start(void) {
    const char *offenv = getenv("TOTK_HOMEBREW");
    if (!dlsym(RTLD_DEFAULT, "runtime_prompt_draw") || (offenv && !strcmp(offenv, "0")))
        return;                                                  /* not the game, or left out */
    Class tc = NSClassFromString(@"GCDualSenseAdaptiveTrigger"); /* before upstream attaches a DualSense */
    Method sm = class_getInstanceMethod(
               tc, @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:)),
           om = class_getInstanceMethod(tc, @selector(setModeOff));
    if (sm && om) {
        slope_imp = (void *)method_setImplementation(sm, (IMP)slope);
        off_imp = (void *)method_setImplementation(om, (IMP)off);
    }
    pthread_t t;
    pthread_create(&t, NULL, start_thread, NULL);
    pthread_detach(t);
}
