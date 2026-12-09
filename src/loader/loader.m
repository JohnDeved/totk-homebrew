/* The loader: injected at start, never reloaded. It finds main, keeps the veneer space, the patch table (each site's
   original bytes and the library that owns it), the switches and the live values, and holds the stable dispatchers (the
   game's GetNpadStates imports, upstream's runtime_prompt_draw, the DualSense trigger calls; keys and a 120 Hz tick
   through ui.m) that call the libraries' handlers. Each mod library (<data>/zonai/mods/<lib>.dylib at start, any
   build on "reload <path> ...") is loaded, reloaded and unloaded on its own: a fresh copy, its mods installed into
   staging (a mod out is taken back whole), then committed as a diff (sites no longer patched get the game's own words
   back) and the handlers swapped. A reload that would drop a mod now in is refused; that library's generation stays.
   Hooks and replaces are made once per site and only their function is swapped; a veneer whose bytes did not change
   stays where it is; space no longer used comes back after a grace period. */
#include "loader/loader.h"

#include "hook/hook.h"
#include "hook/scan.h"
#include <zonai/layout.h>

#import <AppKit/AppKit.h>
#import <GameController/GameController.h>

#include <dirent.h>
#include <dlfcn.h>
#include <libkern/OSCacheControl.h>
#include <limits.h>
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

enum {
    MAX = 64,
    LIBS = 16,
    PATCHES = 256,
    SITES = 128,
    HOOKS = 96, /* hook uses per generation */
    REPLS = 32, /* replacements per generation */
    FAR_SIZE = 1 << 20,
    FREE = -1,   /* a table entry no one patches */
    CHAINS = -2, /* a table entry the hook chains own (a hook or replace site's branch) */
    BLOCKS = 64,
    EVENTS = 10,
    TEXT = 0x2bbc000,
    VIEW = 0x44f4000,
    PAD = 0x2bb9c00,
    PAD_END = 0x2bba000,
    TAIL = 0x44f26c0,
    TAIL_END = 0x44f4000 - 1088,
};

static char dir[1100], logpath[1200], mods_dir[1200], marker[1200];
static FILE *logfile;
static pthread_mutex_t lock =
    PTHREAD_MUTEX_INITIALIZER; /* the libraries, the table, the switches, the values, the events */
static uint8_t *main_base;
static mach_vm_address_t view, arena, arena_view;
static size_t room, vroom, perm_lo;
typedef struct Gen Gen;
static Gen *staging;
static int staging_mod, staging_k, conflict, no_reuse;
static char staging_line[160];

/* ---- the log: stderr and <data>/zonai/zonai.log (ZONAI_LOG) ---- */
static __thread int reply_fd = -1; /* the command thread, while it runs a request from the developer socket */

/* A line in the log file, after the time. A failed write is not worth saying anywhere. */
static void log_write(const char *line) {
    const time_t t = time(NULL);
    struct tm tm = {0};
    char ts[16] = "";
    localtime_r(&t, &tm);
    (void)strftime(ts, sizeof ts, "%H:%M:%S", &tm);
    (void)fprintf(logfile, "%s %s\n", ts, line);
    (void)fflush(logfile);
}

static void vsay(const char *fmt, va_list ap) __attribute__((format(printf, 1, 0)));

static void vsay(const char *fmt, va_list ap) {
    char line[1024];
    vsnprintf(line, sizeof line, fmt, ap);
    (void)fprintf(stderr, "[zonai] %s\n", line); /* the same */
    if (reply_fd >= 0) {
        dprintf(reply_fd, "%s\n", line);
    }
    /* a mod out: the last thing said while it installed */
    if (staging) {
        snprintf(staging_line, sizeof staging_line, "%s", line);
    }
    if (logfile) {
        log_write(line);
    }
}

static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}

void zn_say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    vsay(fmt, ap);
    va_end(ap);
}

const char *zn_log_path(void) {
    return logpath;
}

const char *zn_env(const char *name) {
    return getenv(name); /* NOLINT(concurrency-mt-unsafe): set before the game starts, never changed */
}

const char *zn_error_text(int err, char *buf, size_t n) {
    if (strerror_r(err, buf, n) != 0) {
        snprintf(buf, n, "error %d", err);
    }
    return buf;
}

NSString *zn_string(const char *s) {
    NSString *t = s ? @(s) : nil;
    return t ? t : @"";
}

/* whole or not at all: a temporary file renamed over it */
static void save_file(const char *path, const char *text) {
    char tmp[1300];
    snprintf(tmp, sizeof tmp, "%s.new", path);
    FILE *f = fopen(tmp, "w");
    if (!f) {
        say("%s: not saved (no file)", path);
        return;
    }
    const int wrote = fputs(text, f) >= 0;
    if (fclose(f) != 0 || !wrote || rename(tmp, path) != 0) {
        say("%s: not saved", path);
        unlink(tmp);
    }
}

/* ---- the switches: named slots (stable addresses for veneers), each 1 when it and its parent are on ---- */
typedef struct {
    char key[40];
    int parent, want, used;
} Switch;

static Switch switches[MAX];

static uint32_t sw_on[MAX], sw_none;
static char settings[1200];

/* -1: the table is full */
static int sw_index(const char *key) {
    for (int i = 0; i < MAX; i++) {
        if (switches[i].used && !strcmp(switches[i].key, key)) {
            return i;
        }
    }
    for (int i = 0; i < MAX; i++) {
        if (!switches[i].used) {
            snprintf(switches[i].key, sizeof switches[i].key, "%s", key);
            switches[i].used = 1;
            switches[i].want = 1;
            switches[i].parent = -1;
            return i;
        }
    }
    say("switches: no slot left for %s", key);
    return -1;
}

static void sw_derive(void) {
    for (int pass = 0; pass < 3; pass++) {
        for (int i = 0; i < MAX; i++) {
            __atomic_store_n(
                &sw_on[i],
                (uint32_t)(switches[i].used && switches[i].want
                           && (switches[i].parent < 0 || sw_on[switches[i].parent])),
                __ATOMIC_SEQ_CST
            );
        }
    }
}

/* word appended to a list joined by "+" */
static void join(char *list, size_t n, const char *word) {
    if (*list) {
        strlcat(list, "+", n);
    }
    strlcat(list, word, n);
}

static void sw_save(void) {
    char line[1024] = "";
    for (int i = 0; i < MAX; i++) {
        if (switches[i].used && !switches[i].want) {
            join(line, sizeof line, switches[i].key);
        }
    }
    strlcat(line, *line ? "\n" : "none\n", sizeof line);
    save_file(settings, line);
}

void zn_switch(const char *key, int on) {
    pthread_mutex_lock(&lock);
    const int i = sw_index(key);
    if (i >= 0) {
        switches[i].want = !!on;
        sw_derive();
        sw_save();
    }
    pthread_mutex_unlock(&lock);
    if (i >= 0) {
        say("%s %s", key, on ? "on" : "off");
        ui_changed();
    }
}

/* ---- the live values: stable slots, clamped, kept in zonai-values.txt ---- */
typedef struct {
    char key[40], title[80], owner[96];
    double lo, hi;
    int used;
} ValueInfo;

static ValueInfo value_info[MAX];

static double vals[MAX];

typedef struct {
    char key[40];
    double v;
} SavedValue;

static SavedValue saved[MAX];

static int nsaved;

/* One "key = number" line into saved (anything else left out). */
static void value_line(const char *line) {
    char k[40];
    int at = 0;
    char *end = NULL;
    if (sscanf(line, " %39[^= ] =%n", k, &at) != 1) {
        return;
    }
    const double v = strtod(line + at, &end);
    if (end == line + at || !isfinite(v)) {
        return;
    }
    snprintf(saved[nsaved].key, sizeof saved[nsaved].key, "%s", k);
    saved[nsaved++].v = v;
}

static void values_read(void) {
    char path[1200];
    char line[256];
    snprintf(path, sizeof path, "%s/zonai-values.txt", dir);
    FILE *f = fopen(path, "r");
    while (f && nsaved < MAX && fgets(line, sizeof line, f)) {
        value_line(line);
    }
    if (f) {
        (void)fclose(f); /* read only: nothing to lose */
    }
}

static void values_save(void) {
    char path[1200];
    char text[8192] = "";
    char line[128];
    snprintf(path, sizeof path, "%s/zonai-values.txt", dir);
    for (int i = 0; i < nsaved; i++) {
        snprintf(line, sizeof line, "%s = %.6g\n", saved[i].key, saved[i].v);
        strlcat(text, line, sizeof text);
    }
    save_file(path, text);
}

static void saved_set(const char *key, double v) {
    int i = 0;
    while (i < nsaved && strcmp(saved[i].key, key) != 0) {
        i++;
    }
    if (i == nsaved) {
        if (nsaved == MAX) {
            return;
        }
        snprintf(saved[nsaved++].key, 40, "%s", key);
    }
    saved[i].v = v;
}

static double clampv(int i, double v) {
    return fmin(fmax(v, value_info[i].lo), value_info[i].hi);
}

/* key's value slot, or -1 */
static int value_find(const char *key) {
    for (int i = 0; i < MAX; i++) {
        if (value_info[i].used && strcmp(value_info[i].key, key) == 0) {
            return i;
        }
    }
    return -1;
}

void zn_value_set(const char *key, double v) {
    if (!isfinite(v)) {
        return;
    }
    pthread_mutex_lock(&lock);
    const int i = value_find(key);
    if (i >= 0) {
        v = clampv(i, v);
        __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
        saved_set(key, v);
        values_save();
    }
    pthread_mutex_unlock(&lock);
    if (i >= 0) {
        ui_changed();
    }
}

/* ---- main, its writable view, the veneer space ---- */
static int region(mach_vm_address_t *a, mach_vm_size_t *size, vm_prot_t *prot) {
    vm_region_basic_info_data_64_t info;
    mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64;
    mach_port_t obj = 0;
    if (mach_vm_region(mach_task_self(), a, size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj)) {
        return 0;
    }
    *prot = info.protection;
    return 1;
}

static uint32_t word(uint64_t off) {
    uint32_t w = 0;
    memcpy(&w, main_base + off, 4);
    return w;
}

/* the executable region with 1.4.3's words at two of three patch sites */
static uint8_t *find_main(void) {
    mach_vm_address_t a = 0;
    mach_vm_size_t size = 0;
    vm_prot_t prot = 0;
    for (; region(&a, &size, &prot); a += size) {
        const uint8_t *p = (const uint8_t *)(uintptr_t)a;
        uint32_t w[3];
        if (prot != (VM_PROT_READ | VM_PROT_EXECUTE) || size < TEXT) {
            continue;
        }
        memcpy(&w[0], p + 0x20fc7fc, 4);
        memcpy(&w[1], p + 0x2b5050, 4);
        memcpy(&w[2], p + 0x91a954, 4);
        if ((w[0] == 0x35000308U) + (w[1] == 0xbd46f400U) + (w[2] == 0x6db82bebU) >= 2) {
            return (uint8_t *)(uintptr_t)a;
        }
    }
    return NULL;
}

static mach_vm_address_t alias(mach_vm_address_t at, mach_vm_size_t size) {
    mach_vm_address_t v = 0;
    vm_prot_t cur = 0;
    vm_prot_t max = 0;
    if (mach_vm_remap(
            mach_task_self(),
            &v,
            size,
            0,
            VM_FLAGS_ANYWHERE,
            mach_task_self(),
            at,
            FALSE,
            &cur,
            &max,
            VM_INHERIT_NONE
        )
        || mach_vm_protect(mach_task_self(), v, size, FALSE, VM_PROT_READ | VM_PROT_WRITE)) {
        return 0;
    }
    return v;
}

/* A free gap of `want` bytes where every instruction of main's code is within a branch's reach: the veneer space. */
static int gap(size_t want) {
    const uint64_t lo = (uint64_t)(uintptr_t)main_base;
    const uint64_t reach = (1ULL << 27) - 0x1000;
    const uint64_t first = lo + TEXT > reach ? lo + TEXT - reach : 0;
    const uint64_t last = lo + reach - want;
    mach_vm_address_t a = first;
    mach_vm_address_t g = first;
    mach_vm_size_t size = 0;
    vm_prot_t prot = 0;
    for (;; g = a = a + size) {
        const int more = region(&a, &size, &prot);
        mach_vm_address_t at = ((g > first ? g : first) + 0x3fff) & ~(mach_vm_address_t)0x3fff;
        if (at + want <= (more ? a : last + want) && at <= last
            && !mach_vm_allocate(mach_task_self(), &at, want, VM_FLAGS_FIXED)) {
            mach_vm_protect(mach_task_self(), at, want, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
            arena = at;
            arena_view = alias(at, want);
            room = want;
            return arena_view != 0;
        }
        if (!more || a > last) {
            return 0;
        }
    }
}

/* The zero words from s on (up to end): their bytes. */
static size_t zeros_from(size_t s, size_t end) {
    size_t e = s;
    while (e < end && !word(e)) {
        e += 4;
    }
    return e - s;
}

/* The longest zero run in the image's tail (upstream's patches are in before us, so their words are not zero), else
   the code's padding, as the veneer space. 0: under 1 KiB. */
static int zero_space(void) {
    size_t best = 0;
    size_t at0 = 0;
    for (size_t s = TAIL; s < TAIL_END;) {
        const size_t len = zeros_from(s, TAIL_END);
        if (len > best) {
            best = len;
            at0 = s;
        }
        s += len + 4;
    }
    if (best < 1024) {
        at0 = PAD;
        best = zeros_from(PAD, PAD_END);
    }
    const uint64_t lo = (uint64_t)(uintptr_t)main_base;
    arena = lo + ((at0 + 15) & ~(size_t)15);
    arena_view = view + (arena - lo);
    room = (best - ((arena - lo) - at0)) & ~(size_t)15;
    return room >= 1024;
}

/* The bytes for hook and replace stubs in a small space: half of it (the mods' veneers need about 600 bytes, twice
   that while a reload's old ones retire; a hook stub is 80, a replace 48), or ZONAI_STUBS's (research games
   without mods: traces' stubs), the veneers keeping 256 at least */
static size_t stub_bytes(void) {
    const char *e = zn_env("ZONAI_STUBS");
    const unsigned long long want = e ? strtoull(e, NULL, 10) : room / 2;
    if (want < 1024) {
        return 1024;
    }
    return (size_t)(want > room - 256 ? room - 256 : want);
}

static int far_space(void);
static int make_shared(void);

/* The veneer space: a gap (256, 64 or 16 KiB), else a zero run in main; main's writable view. */
static int make_space(void) {
    view = alias((uint64_t)(uintptr_t)main_base, VIEW);
    if (!view) {
        return 0;
    }
    if (!gap(0x40000) && !gap(0x10000) && !gap(0x4000) && !zero_space()) {
        return 0;
    }
    vroom = room >= 0x10000 ? room / 4 * 3 : room - stub_bytes();
    perm_lo = room; /* the top: hook and replace stubs, for good */
    say("veneer space: %zu bytes for veneers, %zu for hook stubs", vroom, room - vroom);
    return far_space() && make_shared();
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

/* far code (trampolines, replacements' links): anywhere, run from its own mapping and written through an alias */
static mach_vm_address_t far_base, far_view;
static size_t far_used;
static uint64_t shared_at; /* the hook stubs' shared pieces (the common entry's jump, the return way) */

static int far_space(void) {
    mach_vm_address_t a = 0;
    if (mach_vm_allocate(mach_task_self(), &a, FAR_SIZE, VM_FLAGS_ANYWHERE)) {
        return 0;
    }
    far_view = alias(a, FAR_SIZE);
    if (!far_view || mach_vm_protect(mach_task_self(), a, FAR_SIZE, FALSE, VM_PROT_READ | VM_PROT_EXECUTE)) {
        return 0;
    }
    far_base = a;
    return 1;
}

static uint64_t far_alloc(size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (far_used + bytes > FAR_SIZE) {
        say("no far code space left (a restart gives it back)");
        return 0;
    }
    const uint64_t at = far_base + far_used;
    far_used += bytes;
    return at;
}

static void far_put(uint64_t at, const void *bytes, size_t n) {
    memcpy((void *)(uintptr_t)(far_view + (at - far_base)), bytes, n);
    sys_icache_invalidate((void *)(uintptr_t)at, n);
}

/* a jump's target (its literal at +8), at once: near (in the veneer space) or far */
static void jump_retarget(uint64_t jump, uint64_t to) {
    const int near = jump >= arena && jump < arena + room;
    uint64_t *lit = (uint64_t *)(uintptr_t)(near ? arena_view + (jump + 8 - arena) : far_view + (jump + 8 - far_base));
    __atomic_store_n(lit, to, __ATOMIC_RELEASE);
}

static int make_shared(void) {
    uint32_t w[ZN_SHARED / 4];
    shared_at = perm_alloc(ZN_SHARED);
    if (!shared_at) {
        return 0;
    }
    zn_shared_build(w, shared_at, (const void *)zn_hook_entry);
    put_raw(shared_at, w, sizeof w);
    return 1;
}

/* veneer blocks below: first fit, neighbours merged; a block no longer used comes back after half a second (five when
   it calls out with bl / blr: a thread may come back into it from the call) */
typedef struct {
    size_t off, size;
    uint64_t when;
    int calls;
} Range;

static Range free_ranges[BLOCKS], retired[BLOCKS];
static int nfree, nretired;

static void range_free(size_t off, size_t size) {
    int i = 0;
    while (i < nfree && free_ranges[i].off < off) {
        i++;
    }
    if (nfree == BLOCKS) {
        say("veneer space: too many pieces (%zu bytes lost until a restart)", size);
        return;
    }
    memmove(&free_ranges[i + 1], &free_ranges[i], (size_t)(nfree - i) * sizeof *free_ranges);
    free_ranges[i] = (Range){off, size, 0, 0};
    nfree++;
    if (i + 1 < nfree && free_ranges[i].off + free_ranges[i].size == free_ranges[i + 1].off) {
        free_ranges[i].size += free_ranges[i + 1].size;
        memmove(&free_ranges[i + 1], &free_ranges[i + 2], (size_t)(nfree - i - 2) * sizeof *free_ranges);
        nfree--;
    }
    if (i > 0 && free_ranges[i - 1].off + free_ranges[i - 1].size == free_ranges[i].off) {
        free_ranges[i - 1].size += free_ranges[i].size;
        memmove(&free_ranges[i], &free_ranges[i + 1], (size_t)(nfree - i - 1) * sizeof *free_ranges);
        nfree--;
    }
}

static uint64_t block_alloc(size_t bytes) {
    const uint64_t now = zn_now_ns();
    for (int i = 0; i < nretired;) {
        if (now - retired[i].when >= (retired[i].calls ? 5000000000ULL : 500000000ULL)) {
            range_free(retired[i].off, retired[i].size);
            retired[i] = retired[--nretired];
        } else {
            i++;
        }
    }
    for (int i = 0; i < nfree; i++) {
        if (free_ranges[i].size >= bytes) {
            const uint64_t at = arena + free_ranges[i].off;
            free_ranges[i].off += bytes;
            free_ranges[i].size -= bytes;
            if (!free_ranges[i].size) {
                memmove(&free_ranges[i], &free_ranges[i + 1], (size_t)(nfree - i - 1) * sizeof *free_ranges);
                nfree--;
            }
            return at;
        }
    }
    return 0;
}

static void block_retire(uint64_t at, size_t size, int calls) {
    if (nretired == BLOCKS) {
        say("veneer space: too many retired pieces (%zu bytes lost until a restart)", size);
        return;
    }
    retired[nretired++] = (Range){at - arena, size, zn_now_ns(), calls};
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
    void (*fn)(ZNContext *);
    int mod, kind; /* kind: ZN_LINK_BEFORE (a hook, a prefix, an after) or ZN_LINK_POSTFIX */
} HookUse;

typedef struct {
    uint64_t func;
    const void *with;
    int mod;
    uint64_t link; /* its "original": on to the next replacement, or the trampoline */
} ReplUse;

enum {
    H_PAD,
    H_KEY,
    H_TICK,
    H_PROMPT,
    H_SLOPE,
    H_OFF,
    H_CMD,
    H_FRAME,
    H_EVENT,
    H_REQ,
    H_KINDS,
};

typedef struct {
    void *fn;
    int kind, mod, order;
    char name[32]; /* an event's, a request's first word */
} Handler;

typedef struct {
    char name[32];
    int version, mod, n;
    const void *table;
} Provide; /* a surface this generation provides */

struct Gen {
    int lib, n, nmods, in[MAX], bad, empty, start;
    const ZNMod *mods[MAX];
    char why[MAX][160];
    Patch patches[PATCHES];
    int npatch;
    Block blocks[BLOCKS];
    int nblocks;
    HookUse hooks[HOOKS];
    int nhooks;
    ReplUse repls[REPLS];
    int nrepls;
    Handler handlers[64];
    int nhandlers;
    Provide provides[8];
    int nprovides;
    const void *base; /* its image's (queued work from it is dropped once it is no longer in) */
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

typedef struct {
    uint64_t off;
    size_t n;
    uint8_t original[8];
    int owner;
} TableEntry;

static TableEntry table[PATCHES];

static int ntable;

typedef struct {
    uint64_t site, stub;
    ZNHookRecord *rec;
    int patched; /* its branch in (the table entry the chains' own) */
} HookSite;

static HookSite hook_sites[SITES];
static int nhook_sites;

typedef struct {
    uint64_t func, stub, tramp; /* the stub (near) jumps to the first replacement, or the trampoline (far) */
    int patched;
} ReplSite;

static ReplSite repl_sites[SITES];
static int nrepl_sites;

typedef struct {
    char lib[32], key[48];
    uint64_t func, link;
} Link; /* a replacement's link (its "original"), one per library, mod and function: kept for good */

static Link links[SITES * 2];
static int nlinks;
static Gen *batch_gens[LIBS];
static int nbatch; /* the generations staged together */

typedef struct {
    long at;
    char text[240];
    int bad;
} RecentEvent;

static RecentEvent events[EVENTS];

static int nevents;
static void event(int bad, const char *fmt, ...) __attribute__((format(printf, 2, 3)));

static void event(int bad, const char *fmt, ...) {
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

static int overlaps(uint64_t a, size_t an, uint64_t b, size_t bn) {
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
static void original_bytes(uint64_t off, uint8_t *out, size_t n) {
    memcpy(out, main_base + off, n);
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner != FREE && overlaps(off, n, table[i].off, table[i].n)) {
            original_part(i, off, out, n);
        }
    }
}

static uint32_t original_word(uint64_t off) {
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
static const char *owner_of(uint64_t off, size_t n) {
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
static void write_main(uint64_t off, const uint8_t *bytes, size_t n) {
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

/* ---- the host's building blocks: only while a mod installs (the command thread, the lock held) ---- */
static int installing(const char *what) {
    if (staging) {
        return 1;
    }
    say("%s outside an install: ignored", what);
    return 0;
}

static uint32_t h_word(uint64_t off) {
    return off + 4 <= VIEW ? word(off) : 0;
}

static int h_expect(uint64_t off, uint32_t want) {
    if (!installing("expect") || off % 4 || off + 4 > VIEW) {
        return 0;
    }
    const char *o = owner_of(off, 4);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)off, o);
        return 0;
    }
    const uint32_t w = original_word(off);
    if (w == want) {
        return 1;
    }
    say("main+%#llx is %08x, not 1.4.3's %08x", (unsigned long long)off, w, want);
    return 0;
}

static int stage_patch(uint64_t off, const void *bytes, size_t n) {
    if (!installing("patch")) {
        return 0;
    }
    if (!off || (n != 4 && n != 8) || off % n || off + n > VIEW) { /* 0: sym's "not found" */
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
    for (int i = 0; i < nhook_sites + nrepl_sites; i++) {
        const int in = i < nhook_sites ? hook_sites[i].patched : repl_sites[i - nhook_sites].patched;
        const uint64_t at = i < nhook_sites ? hook_sites[i].site : repl_sites[i - nhook_sites].func;
        if (in && overlaps(off, n, at, 4)) {
            say("main+%#llx: a hooked site (hook, prefix, postfix or replace it instead)", (unsigned long long)off);
            conflict = 1;
            return 0;
        }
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

static void h_patch(uint64_t off, const void *bytes, size_t n) {
    stage_patch(off, bytes, n);
}

/* a branch from main+site to `to`, when it reaches */
static int h_jump(uint64_t site, uint64_t to) {
    const int64_t d = (int64_t)(to - ((uint64_t)(uintptr_t)main_base + site));
    if (d < -(1LL << 27) || d >= (1LL << 27)) {
        say("main+%#llx: %#llx out of a branch's reach", (unsigned long long)site, (unsigned long long)to);
        conflict = 1;
        return 0;
    }
    const uint32_t b = a64_b((uint64_t)(uintptr_t)main_base + site, to);
    return stage_patch(site, &b, 4);
}

/* ---- hooks and replacements: sites every library's mods share, a chain each (rebuilt at every commit) ---- */
/* the hook site's stub (made once and kept): its index, or -1 */
static int hook_site(uint64_t site) {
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

static int h_hook(uint64_t site, void (*fn)(ZNContext *)) {
    return stage_hook(site, fn, ZN_LINK_BEFORE, "hook");
}

static int h_prefix(uint64_t func, void (*fn)(ZNContext *)) {
    return stage_hook(func, fn, ZN_LINK_BEFORE, "prefix");
}

static int h_postfix(uint64_t func, void (*fn)(ZNContext *)) {
    return stage_hook(func, fn, ZN_LINK_POSTFIX, "postfix");
}

static int h_after(uint64_t site, void (*fn)(ZNContext *)) {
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
static void *h_replace(uint64_t func, const void *with) {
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
static uint64_t h_space(size_t bytes) {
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

static void h_put(uint64_t at, const void *bytes, size_t n) {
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

static void *h_keep_fresh(const char *key, size_t size, int *fresh) {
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

static void *h_keep(const char *key, size_t size) {
    return h_keep_fresh(key, size, NULL);
}

static uint32_t *h_sw(const char *key) {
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

static const double *h_value(const char *key, const char *title, double lo, double hi, double fallback) {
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

static int h_read(uint64_t a, void *out, size_t n) {
    mach_vm_size_t got = 0;
    return !mach_vm_read_overwrite(mach_task_self(), a, n, (mach_vm_address_t)(uintptr_t)out, &got) && got == n;
}

static void *h_upstream(const char *name) {
    return dlsym(RTLD_DEFAULT, name);
}

static int (*game_input_fn)(void);

int zn_game_input(void) {
    return !game_input_fn || game_input_fn();
}

static void on_named(int kind, const char *name, void *fn) {
    if (!installing("on_*") || !fn || staging->nhandlers == 64) {
        return;
    }
    if (name && (!*name || strlen(name) >= 32)) {
        say("%s: an event or request name of 1 to 31 characters", name);
        return;
    }
    Handler *x = &staging->handlers[staging->nhandlers++];
    *x = (Handler){fn, kind, staging_mod, staging->mods[staging_mod]->order, ""};
    snprintf(x->name, sizeof x->name, "%s", name ? name : "");
}

static void on(int kind, void *fn) {
    on_named(kind, NULL, fn);
}

typedef void (*PadFn)(int, int, ZNNpad *);
typedef void (*KeyFn)(int);
typedef void (*TickFn)(const ZNPad *, int);
typedef int (*PromptFn)(int, unsigned);
typedef int (*SlopeFn)(void *, float, float, float, float, ZNSlope);
typedef void (*OffFn)(void *);
typedef void (*CmdFn)(const char *);

static void h_on_pad(PadFn f) {
    on(H_PAD, (void *)f);
}

static void h_on_key(KeyFn f) {
    on(H_KEY, (void *)f);
}

static void h_on_tick(TickFn f) {
    on(H_TICK, (void *)f);
}

static void h_on_prompt(PromptFn f) {
    on(H_PROMPT, (void *)f);
}

static void h_on_slope(SlopeFn f) {
    on(H_SLOPE, (void *)f);
}

static void h_on_off(OffFn f) {
    on(H_OFF, (void *)f);
}

static void h_note(const char *text, int bad) {
    say("note: %s", text ? text : "");
    NSString *t = zn_string(text);
    dispatch_async(dispatch_get_main_queue(), ^{
        ui_note(t, bad, 0);
    });
}

static void h_on_cmd(CmdFn f) {
    on(H_CMD, (void *)f);
}

static ZNHost host;

/* ---- the handlers of all libraries in one list per kind, by order: rebuilt at each commit, never changed or freed
 * ---- */
typedef struct {
    void *fn[H_KINDS][32];
    char name[H_KINDS][32][32];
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
            if (*n == 32) {
                continue;
            }
            int at = *n;
            while (at > 0 && order[x->kind][at - 1] > x->order) {
                h->fn[x->kind][at] = h->fn[x->kind][at - 1];
                memcpy(h->name[x->kind][at], h->name[x->kind][at - 1], 32);
                order[x->kind][at] = order[x->kind][at - 1];
                at--;
            }
            h->fn[x->kind][at] = x->fn;
            memcpy(h->name[x->kind][at], x->name, 32);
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

/* ---- services: the runner (the game's main thread, once a frame), surfaces, events, requests, names ---- */
enum {
    RUNNER_SITE = 0x2dab78, /* framework_frame_between: between the frame's draw (+0xe8) and calc (+0xf0) */
    WORK = 256,
    RUN_BUDGET_NS = 2000000,
    SURFACES = 32,
    ENTRIES = 64,
    PROVIDES = 8,
};

static const uint32_t RUNNER_WORD = 0xf9400268U; /* ldr x8, [x19] */

typedef void (*FrameFn)(void);
typedef void (*EventFn)(const char *, const void *, size_t);
typedef int (*RequestFn)(const char *, char *, size_t);

/* the loader's own hooks: first in their site's chain, never out */
typedef struct {
    uint64_t site;
    void (*fn)(ZNContext *);
} CoreHook;

static CoreHook core_hooks[2];

static int ncore_hooks;

/* queued work for the game's main thread, with the image it came from */
typedef struct {
    void (*fn)(void *);
    void *arg;
    const void *base;
} Work;

static pthread_mutex_t work_lock = PTHREAD_MUTEX_INITIALIZER;
static Work work[WORK];
static int work_head, work_count;
static _Atomic uint64_t frames, work_done, work_dropped;
static const void *loader_base;

static const void *image_of(const void *fn) {
    Dl_info info;
    return dladdr(fn, &info) ? info.dli_fbase : NULL;
}

static int h_on_game_thread(void (*fn)(void *), void *arg) {
    if (!fn) {
        return 0;
    }
    const Work w = {fn, arg, image_of((const void *)fn)};
    pthread_mutex_lock(&work_lock);
    const int ok = work_count < WORK;
    if (ok) {
        work[(work_head + work_count++) % WORK] = w;
    }
    pthread_mutex_unlock(&work_lock);
    return ok;
}

static int work_take(Work *w) {
    pthread_mutex_lock(&work_lock);
    const int ok = work_count > 0;
    if (ok) {
        *w = work[work_head];
        work_head = (work_head + 1) % WORK;
        work_count--;
    }
    pthread_mutex_unlock(&work_lock);
    return ok;
}

/* whether base is the loader's or a running generation's image */
static int image_in(const void *base) {
    if (base == loader_base) {
        return 1;
    }
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        if (g && g->base == base) {
            return 1;
        }
    }
    return 0;
}

static void takers_drop_stale(void); /* the controller's takers (below) */

/* at a commit: the work of generations no longer in dropped */
static void work_drop_stale(void) {
    pthread_mutex_lock(&work_lock);
    int left = 0;
    Work still[WORK];
    for (int i = 0; i < work_count; i++) {
        const Work *w = &work[(work_head + i) % WORK];
        if (image_in(w->base)) {
            still[left++] = *w;
        }
    }
    atomic_fetch_add(&work_dropped, (uint64_t)(work_count - left));
    memcpy(work, still, sizeof still[0] * (size_t)left);
    work_head = 0;
    work_count = left;
    pthread_mutex_unlock(&work_lock);
}

/* the game's main thread, once a frame: the frame handlers, then queued work for 2 ms at most */
static void runner(ZNContext *c) {
    (void)c;
    atomic_fetch_add_explicit(&frames, 1, memory_order_relaxed);
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_FRAME]; k++) {
        ((FrameFn)h->fn[H_FRAME][k])();
    }
    const uint64_t end = zn_now_ns() + RUN_BUDGET_NS;
    Work w;
    while (work_take(&w)) {
        w.fn(w.arg);
        atomic_fetch_add_explicit(&work_done, 1, memory_order_relaxed);
        if (zn_now_ns() > end) {
            break;
        }
    }
}

static void h_on_frame(FrameFn f) {
    on(H_FRAME, (void *)f);
}

/* surfaces: stable tables, never freed; an entry is the provider's function or surface_out */
typedef struct {
    char name[32];
    int version;
    void *e[ENTRIES];
} Surface;

static pthread_mutex_t surface_lock = PTHREAD_MUTEX_INITIALIZER;
static Surface *surfaces[SURFACES];
static int nsurfaces;

static uint64_t surface_out(void) {
    return 0;
}

/* the running generation that provides name / version, or NULL */
static const Provide *provider(const char *name, int version, int *lib) {
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        for (int k = 0; g && k < g->nprovides; k++) {
            if (g->provides[k].version == version && strcmp(g->provides[k].name, name) == 0) {
                *lib = l;
                return &g->provides[k];
            }
        }
    }
    return NULL;
}

/* a surface's entries from its provider now (surface_lock held) */
static void surface_fill(Surface *s) {
    int lib = -1;
    const Provide *p = provider(s->name, s->version, &lib);
    for (int i = 0; i < ENTRIES; i++) {
        void *f = (void *)(uintptr_t)surface_out;
        if (p && i < p->n) {
            memcpy((void *)&f, (const uint8_t *)p->table + ((size_t)i * 8), 8);
        }
        __atomic_store_n(&s->e[i], f ? f : (void *)(uintptr_t)surface_out, __ATOMIC_RELEASE);
    }
}

static void surfaces_publish(void) {
    pthread_mutex_lock(&surface_lock);
    for (int i = 0; i < nsurfaces; i++) {
        surface_fill(surfaces[i]);
    }
    pthread_mutex_unlock(&surface_lock);
}

/* a surface the staging library may provide: its name, version and size well formed */
static int provide_ok(const char *name, int version, size_t size) {
    if (!*name || strlen(name) >= 32 || version < 1 || !size || size % 8 || size / 8 > ENTRIES) {
        say("provide %s: a name of 1 to 31 characters, a version from 1, up to %d function pointers", name, ENTRIES);
        return 0;
    }
    return 1;
}

static int h_provide(const char *name, int version, const void *fns, size_t size) {
    if (!installing("provide") || !name || !fns || !provide_ok(name, version, size)) {
        return 0;
    }
    int lib = -1;
    const Provide *other = provider(name, version, &lib);
    if (other && lib != staging->lib) {
        say("provide %s %d: %s provides it", name, version, libs[lib].name);
        return 0;
    }
    for (int k = 0; k < staging->nprovides; k++) {
        if (staging->provides[k].version == version && strcmp(staging->provides[k].name, name) == 0) {
            say("provide %s %d: provided twice", name, version);
            return 0;
        }
    }
    if (staging->nprovides == PROVIDES) {
        say("provide %s: %d surfaces a library at most", name, PROVIDES);
        return 0;
    }
    Provide *p = &staging->provides[staging->nprovides++];
    *p = (Provide){"", version, staging_mod, (int)(size / 8), fns};
    snprintf(p->name, sizeof p->name, "%s", name);
    return 1;
}

static const void *h_use(const char *name, int version) {
    if (!name || !*name || strlen(name) >= 32) {
        return NULL;
    }
    pthread_mutex_lock(&surface_lock);
    Surface *s = NULL;
    for (int i = 0; i < nsurfaces && !s; i++) {
        if (surfaces[i]->version == version && strcmp(surfaces[i]->name, name) == 0) {
            s = surfaces[i];
        }
    }
    if (!s && nsurfaces < SURFACES) {
        s = calloc(1, sizeof *s);
        if (s) {
            snprintf(s->name, sizeof s->name, "%s", name);
            s->version = version;
            surface_fill(s);
            surfaces[nsurfaces++] = s;
        }
    }
    pthread_mutex_unlock(&surface_lock);
    return s ? (const void *)s->e : NULL;
}

/* events: the handlers of that name, on the emitting thread */
static void h_on_event(const char *name, EventFn f) {
    if (name) {
        on_named(H_EVENT, name, (void *)f);
    }
}

static void h_emit(const char *name, const void *data, size_t n) {
    Handlers *h = hs();
    for (int k = 0; name && k < h->n[H_EVENT]; k++) {
        if (strcmp(h->name[H_EVENT][k], name) == 0) {
            ((EventFn)h->fn[H_EVENT][k])(name, data, n);
        }
    }
}

static void h_on_request(const char *word, RequestFn f) {
    if (word) {
        on_named(H_REQ, word, (void *)f);
    }
}

int zn_request(const char *line, char *out, size_t n) {
    const size_t len = strcspn(line, " ");
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_REQ]; k++) {
        if (strlen(h->name[H_REQ][k]) == len && strncmp(h->name[H_REQ][k], line, len) == 0) {
            out[0] = 0;
            const int ok = ((RequestFn)h->fn[H_REQ][k])(line, out, n);
            out[n - 1] = 0;
            return ok ? 1 : 0;
        }
    }
    return -1;
}

/* names: the mapping (<data>/zonai/names.txt), read at start and by the "names" command; published whole */
typedef struct {
    char name[56];
    uint32_t off, word; /* word 0: not checked */
    int ok;             /* the word was main's own at the last read */
} Name;

typedef struct {
    int n;
    Name e[];
} Names;

static _Atomic(Names *) names;

/* a hex number after `prefix` at *p (then past it): 1, or 0 */
static int hex_after(const char **p, const char *prefix, unsigned long long *v) {
    const size_t n = strlen(prefix);
    if (strncmp(*p, prefix, n) != 0) {
        return 0;
    }
    char *end = NULL;
    *v = strtoull(*p + n, &end, 16);
    if (end == *p + n) {
        return 0;
    }
    *p = end;
    return 1;
}

/* "main+0x<off> <name> [0x<word>]  # ...": 1 for a name line (code or data) */
static int name_line(const char *line, Name *x) {
    unsigned long long off = 0;
    unsigned long long word = 0;
    const char *p = line + strspn(line, " \t");
    if (!hex_after(&p, "main+0x", &off) || off >= VIEW || off % 4) {
        return 0;
    }
    p += strspn(p, " \t");
    const size_t len = strcspn(p, " \t\r\n#");
    if (!len || len >= sizeof x->name) {
        return 0;
    }
    *x = (Name){"", (uint32_t)off, 0, 0};
    snprintf(x->name, sizeof x->name, "%.*s", (int)len, p);
    p += len;
    p += strspn(p, " \t");
    if (off < TEXT && hex_after(&p, "0x", &word)) { /* data: no word to check */
        x->word = (uint32_t)word;
    }
    return 1;
}

/* the mapping as read (any thread: no lock), its words not checked yet; NULL when there is none */
static Names *names_load(const char *path) {
    FILE *f = fopen(path, "r");
    int cap = 256;
    Names *t = f ? calloc(1, sizeof *t + (sizeof(Name) * (size_t)cap)) : NULL;
    char line[512];
    while (t && fgets(line, sizeof line, f)) {
        Name x;
        if (!name_line(line, &x)) {
            continue;
        }
        if (t->n == cap) {
            cap *= 2;
            Names *bigger = realloc(t, sizeof *t + (sizeof(Name) * (size_t)cap));
            if (!bigger) {
                break;
            }
            t = bigger;
        }
        t->e[t->n++] = x;
    }
    if (f) {
        (void)fclose(f);
    }
    return t;
}

/* the mapping read again, each entry's word checked against main's own, published (not with the lock held: it takes
   it for the check) */
static void names_read(void) {
    char path[1300];
    snprintf(path, sizeof path, "%s/names.txt", dir);
    Names *t = names_load(path);
    if (!t) {
        say("names: no %s (zn.py install writes it)", path);
        return;
    }
    int changed = 0;
    pthread_mutex_lock(&lock);
    for (int i = 0; i < t->n; i++) {
        t->e[i].ok = !t->e[i].word || original_word(t->e[i].off) == t->e[i].word;
        changed += !t->e[i].ok;
    }
    pthread_mutex_unlock(&lock);
    atomic_store_explicit(&names, t, memory_order_release); /* the old table kept: a reader may hold it */
    say("names: %d from %s%s", t->n, path, changed ? "" : ", every word main's own");
    for (int i = 0; i < t->n && changed; i++) {
        if (!t->e[i].ok) {
            say("names: %s (main+%#x) is not this game's: its word changed", t->e[i].name, t->e[i].off);
        }
    }
}

static uint64_t h_sym(const char *name) {
    const Names *t = atomic_load_explicit(&names, memory_order_acquire);
    for (int i = 0; t && name && i < t->n; i++) {
        if (strcmp(t->e[i].name, name) == 0) {
            if (!t->e[i].ok) {
                say("sym %s: main+%#x is not this game's (its word changed)", name, t->e[i].off);
                return 0;
            }
            return t->e[i].off;
        }
    }
    say("sym %s: not in the mapping", name ? name : "(null)");
    return 0;
}

static void h_data_path(const char *file, char *out, size_t n) {
    snprintf(out, n, "%s/%s", dir, file ? file : "");
}

static char data_dir[1100]; /* <data>: beside controls.txt (set_paths) */

/* the folder of an ZN_DIR_ root into base: 1 when it is known */
static int root_dir(int root, char *base, size_t n) {
    char user[1100];
    char profile[1200];
    const char *home = zn_env("HOME");
    const char *prof = zn_env("TOTK_PROFILE_DIR");
    snprintf(user, sizeof user, "%s/Library/Application Support/MacNativeGames/TOTK", home ? home : "");
    if (prof && *prof) {
        snprintf(profile, sizeof profile, "%s", prof);
    } else {
        snprintf(profile, sizeof profile, "%s/profile", user);
    }
    const char *const roots[] = {dir, data_dir, user, profile, zn_env("TOTK_ROMFS_MODS")};
    const char *r = root >= 0 && root < (int)(sizeof roots / sizeof roots[0]) ? roots[root] : NULL;
    return r && *r && snprintf(base, n, "%s", r) > 0;
}

static int h_path(int root, const char *file, char *out, size_t n) {
    char base[1200];
    out[0] = 0;
    if (!root_dir(root, base, sizeof base)) {
        return 0;
    }
    snprintf(out, n, "%s%s%s", base, file && *file ? "/" : "", file ? file : "");
    return 1;
}

static int h_input_free(int input) {
    if (!zn_game_input()) {
        return 0;
    }
    if (input == ZN_INPUT_KEY0) {
        return !layout_bound(0);
    }
    return input == ZN_INPUT_TOUCHPAD && !layout_bound(1) && !settings_touchpad();
}

/* a pattern's matches, the game's own bytes (a patched word's original): their count, the first few in at[] */
typedef struct {
    uint8_t pat[64], mask[64];
    size_t len;
    uint64_t at[8];
    int count;
} Matches;

static int over_patch(uint64_t o, size_t len) {
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner != FREE && overlaps(o, len, table[i].off, table[i].n)) {
            return 1;
        }
    }
    return 0;
}

static void add_match(Matches *m, uint64_t o) {
    for (int k = 0; k < m->count && k < 8; k++) {
        if (m->at[k] == o) {
            return;
        }
    }
    if (m->count < 8) {
        m->at[m->count] = o;
    }
    m->count++;
}

/* the windows over patched words, in the game's own bytes */
static void match_patched(Matches *m) {
    for (int i = 0; i < ntable; i++) {
        const uint64_t end = table[i].off + table[i].n;
        const uint64_t from = table[i].off >= m->len ? (table[i].off - m->len + 4) & ~(uint64_t)3 : 0;
        for (uint64_t o = from; table[i].owner != FREE && o < end && o + m->len <= TEXT; o += 4) {
            uint8_t own[64];
            original_bytes(o, own, m->len);
            if (scan_matches(own, m->pat, m->mask, m->len)) {
                add_match(m, o);
            }
        }
    }
}

/* (the lock held: the patch table) */
static uint64_t h_find(const char *pattern) {
    char copy[400];
    char *words[64];
    int nw = 0;
    Matches m = {{0}, {0}, 0, {0}, 0};
    snprintf(copy, sizeof copy, "%s", pattern ? pattern : "");
    for (char *save = NULL, *w = strtok_r(copy, " ", &save); w && nw < 64; w = strtok_r(NULL, " ", &save)) {
        words[nw++] = w;
    }
    const int len = nw ? scan_pattern(words, nw, m.pat, m.mask) : -1;
    if (len <= 0) {
        say("find %s: hex bytes (?? any), up to 64", pattern ? pattern : "(null)");
        return 0;
    }
    m.len = (size_t)len;
    for (uint64_t o = 0; o + m.len <= TEXT; o += 4) {
        if (scan_matches(main_base + o, m.pat, m.mask, m.len) && !over_patch(o, m.len)) {
            add_match(&m, o);
        }
    }
    match_patched(&m);
    if (m.count != 1) {
        say("find %s: %d matches", pattern, m.count);
        return 0;
    }
    return m.at[0];
}

/* ---- staging and committing generations ---- */
static void rollback_blocks(Gen *g, int m);

/* everything mod m staged, taken back (its fresh space never written) */
static void rollback(Gen *g, int m) {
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
static int calls_out(const Block *b) {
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

static int was_in(const Gen *g, const char *key) {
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

static void stage(Gen *g) {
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
        g->in[m] = install_mod(g, m);
        if (g->in[m]) {
            say("%s in", key);
        } else if (was_in(old, key)) {
            g->bad = 1; /* a mod in now would be out: the whole generation is refused */
        }
    }
    staging = NULL;
}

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
static void release_sites(Gen **gs, int n) {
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
static void arm(const Gen *g) {
    for (int k = 0; k < g->nblocks; k++) {
        if (!g->blocks[k].shared) {
            put_raw(g->blocks[k].at, g->blocks[k].shadow, g->blocks[k].size);
        }
    }
}

/* the site's entry (made with the game's own bytes on first use), or -1 */
static int table_slot(const Patch *x) {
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

static void claim_sites(Gen **gs, int n) {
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
static void retire_space(const Gen *g, const Gen *old) {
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

/* a switch's parent: a mod of the same library */
static void set_parents(const Gen *g) {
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

/* ---- the chains: every site's mods from every library's running generation, in the mods' order ---- */
typedef struct {
    int order, lib;
    ZNLink link;
    const void *with;
    uint64_t own;
    int mod; /* in its library's running generation (lib -1: the loader's) */
} Use;

/* u inserted into the first n of us, by order then library (stable) */
static int insert_use(Use *us, int n, int cap, Use u) {
    if (n == cap) {
        return n;
    }
    int at = n;
    while (at > 0 && (us[at - 1].order > u.order || (us[at - 1].order == u.order && us[at - 1].lib > u.lib))) {
        us[at] = us[at - 1];
        at--;
    }
    us[at] = u;
    return n + 1;
}

enum {
    CHAIN_MOST = 64,
};

/* the hook uses at a site, in order */
static int hook_uses(uint64_t site, Use *us) {
    int n = 0;
    for (int k = 0; k < ncore_hooks; k++) {
        if (core_hooks[k].site == site) {
            n = insert_use(us, n, CHAIN_MOST, (Use){INT_MIN, -1, {core_hooks[k].fn, ZN_LINK_BEFORE}, NULL, 0, 0});
        }
    }
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        for (int k = 0; g && k < g->nhooks; k++) {
            if (g->hooks[k].site == site) {
                const HookUse *x = &g->hooks[k];
                const Use u = {g->mods[x->mod]->order, l, {x->fn, x->kind}, NULL, 0, x->mod};
                n = insert_use(us, n, CHAIN_MOST, u);
            }
        }
    }
    return n;
}

/* the replacements of a function, in order */
static int repl_uses(uint64_t func, Use *us) {
    int n = 0;
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        for (int k = 0; g && k < g->nrepls; k++) {
            if (g->repls[k].func == func) {
                const ReplUse *x = &g->repls[k];
                const Use u = {g->mods[x->mod]->order, l, {NULL, 0}, x->with, x->link, x->mod};
                n = insert_use(us, n, CHAIN_MOST, u);
            }
        }
    }
    return n;
}

/* the site's branch to `to` in, its table entry the chains' (made with the game's own bytes on first use) */
static void claim_branch(uint64_t site, uint64_t to, int *patched) {
    const Patch x = {site, 4, {0}, 0};
    const int i = table_slot(&x);
    if (i < 0) {
        return;
    }
    const uint32_t b = a64_b((uint64_t)(uintptr_t)main_base + site, to);
    table[i].owner = CHAINS;
    write_main(site, (const uint8_t *)&b, 4);
    *patched = 1;
}

static void release_branch(uint64_t site, int *patched) {
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner == CHAINS && table[i].off == site && table[i].n == 4) {
            write_main(site, table[i].original, 4);
            table[i].owner = FREE;
            say("main+%#llx: the game's own again", (unsigned long long)site);
        }
    }
    *patched = 0;
}

/* a hook site's chain published, then its branch in; or, with none, its branch out first */
static void rebuild_hook_site(HookSite *hs) {
    Use us[CHAIN_MOST];
    const int n = hook_uses(hs->site, us);
    if (!n) {
        if (hs->patched) {
            release_branch(hs->site, &hs->patched);
        }
        atomic_store_explicit(&hs->rec->chain, NULL, memory_order_release);
        return;
    }
    ZNChain *c = calloc(1, sizeof *c + ((size_t)n * sizeof(ZNLink)));
    if (!c) {
        return;
    }
    c->n = n;
    for (int k = 0; k < n; k++) {
        c->e[k] = us[k].link;
        c->postfixes += us[k].link.kind == ZN_LINK_POSTFIX;
    }
    atomic_store_explicit(&hs->rec->chain, c, memory_order_release); /* the old one kept: a postfix may still run it */
    if (!hs->patched) {
        claim_branch(hs->site, hs->stub, &hs->patched);
    }
}

/* a function's replacements linked (each one's original the next one, the last the trampoline), the stub to the first
 */
static void rebuild_repl_site(ReplSite *rs) {
    Use us[CHAIN_MOST];
    const int n = repl_uses(rs->func, us);
    for (int k = 0; k < n; k++) {
        jump_retarget(us[k].own, k + 1 < n ? (uint64_t)(uintptr_t)us[k + 1].with : rs->tramp);
    }
    if (!n) {
        if (rs->patched) {
            release_branch(rs->func, &rs->patched);
        }
        jump_retarget(rs->stub, rs->tramp);
        return;
    }
    jump_retarget(rs->stub, (uint64_t)(uintptr_t)us[0].with);
    if (!rs->patched) {
        claim_branch(rs->func, rs->stub, &rs->patched);
    }
}

static void rebuild_chains(void) {
    for (int s = 0; s < nhook_sites; s++) {
        rebuild_hook_site(&hook_sites[s]);
    }
    for (int s = 0; s < nrepl_sites; s++) {
        rebuild_repl_site(&repl_sites[s]);
    }
}

/* the batch's generations in: sites released before any is claimed */
static void commit(Gen **gs, int n) {
    release_sites(gs, n);
    for (int b = 0; b < n; b++) {
        arm(gs[b]);
    }
    claim_sites(gs, n);
    for (int b = 0; b < n; b++) {
        Gen *g = gs[b];
        Gen *old = atomic_exchange(&libs[g->lib].active, g);
        retire_space(g, old);
        set_parents(g);
    }
    rebuild_chains();
    sw_derive();
    handlers_publish();
    surfaces_publish();
    work_drop_stale();
    takers_drop_stale();
}

/* ---- loading libraries: a batch of files (one note), unloading, keeping ---- */
/* the image's LC_UUID, bounds checked */
static int read_uuid(const char *path, uint8_t uuid[16]) {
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

static int lib_slot(const char *name) {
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
static void batch(char paths[][1100], const int *force, int n, const char *verb) {
    NSMutableArray *parts = [NSMutableArray array];
    int bad_any = 0;
    Gen *gs[LIBS];
    Gen *ok[LIBS];
    const int ng = open_all(paths, force, n, gs, parts, &bad_any);
    int nok = 0;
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
static int lib_index(const char *name) {
    for (int l = 0; l < nlibs; l++) {
        if (strcmp(libs[l].name, name) == 0) {
            return l;
        }
    }
    return -1;
}

static void unload(const char *name) {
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
static void keep(const char *name) {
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
static void load_start(int only_lib, const char *name) {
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

static int h_take_pad(const char *key, int on) {
    Taker *t = taker_of(key, on);
    if (t) {
        atomic_store(&t->pressed, 0);
        atomic_store(&t->on, on);
    }
    return t != NULL || !on;
}

static int h_pad_read(const char *key, ZNPadIn *out) {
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

static void h_hold_back(uint64_t buttons) {
    for (int s = 0; s < STYLES; s++) {
        atomic_fetch_or(&held_back[s], buttons);
    }
}

/* the game thread's controller read: the takers' state, the game's pad at rest while one takes it, held-back buttons
   kept from the game till let go */
static void pad_takers(int style, int n, ZNNpad *o) {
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
static void takers_state(void) {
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
static void takers_drop_stale(void) {
    pthread_mutex_lock(&takers_lock);
    for (int i = 0; i < TAKERS; i++) {
        if (takers[i].image && !image_in(takers[i].image)) {
            atomic_store(&takers[i].on, 0);
            takers[i].image = NULL;
        }
    }
    pthread_mutex_unlock(&takers_lock);
}

/* ---- the stable dispatchers ---- */
typedef int (*NpadFn)(ZNNpad *, int, const uint32_t *);
static NpadFn npad_orig[5];

static int npad(int i, ZNNpad *o, int max, const uint32_t *id) {
    const int n = npad_orig[i](o, max, id);
    Handlers *h = hs();
    dev_pad(i, n, o);    /* the developer's buttons first, as a controller's: the panel and the mods see them */
    ui_pad(i, n, o);     /* then the panel: while it is open the mods (and the game) get a pad at rest */
    pad_takers(i, n, o); /* then the libraries that take it */
    for (int k = 0; k < h->n[H_PAD]; k++) {
        ((PadFn)h->fn[H_PAD][k])(i, n, o);
    }
    return n;
}

#define NPAD(i)                                                  \
    static int npad##i(ZNNpad *o, int max, const uint32_t *id) { \
        return npad(i, o, max, id);                              \
    }

NPAD(0) NPAD(1) NPAD(2) NPAD(3) NPAD(4) void zn_key(int code) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_KEY]; k++) {
        ((KeyFn)h->fn[H_KEY][k])(code);
    }
}

void zn_tick(const ZNPad *pads, int n) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_TICK]; k++) {
        ((TickFn)h->fn[H_TICK][k])(pads, n);
    }
}

typedef int (*DrawFn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static DrawFn draw_original;

static int draw(const void *b, unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    int device = 0;
    Handlers *x = hs();
    if (b) {
        memcpy(&device, b, sizeof device);
    }
    for (int k = 0; k < x->n[H_PROMPT]; k++) {
        const int r = ((PromptFn)x->fn[H_PROMPT][k])(device, cp);
        if (r >= 0) {
            return r;
        }
    }
    static atomic_int told;
    if (!atomic_exchange(&told, 1)) {
        say("prompts: upstream draws device %d's prompts itself", device);
    }
    return draw_original(b, cp, px, w, h, stride);
}

static void (*slope_imp)(id, SEL, float, float, float, float);
static void (*off_imp)(id, SEL);

static void slope_call(void *t, float s, float e, float lo, float hi) {
    slope_imp(
        (__bridge id)t,
        @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:),
        s,
        e,
        lo,
        hi
    );
}

static void slope(id self, SEL cmd, float s, float e, float lo, float hi) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_SLOPE]; k++) {
        if (((SlopeFn)h->fn[H_SLOPE][k])((__bridge void *)self, s, e, lo, hi, slope_call)) {
            return;
        }
    }
    slope_imp(self, cmd, s, e, lo, hi);
}

static void off(id self, SEL cmd) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_OFF]; k++) {
        ((OffFn)h->fn[H_OFF][k])((__bridge void *)self);
    }
    off_imp(self, cmd);
}

/* GetNpadStates' slots (JoyDual FullKey JoyLeft JoyRight Handheld), through npad */
static void wrap_npad(void) {
    static const uint64_t slot[5] = {
        0x398b590,
        0x398b598,
        0x398b5a0,
        0x398b5a8,
        0x398b5b0,
    };
    static const NpadFn wrap[5] = {npad0, npad1, npad2, npad3, npad4};
    for (int i = 0; i < 5; i++) {
        uint64_t p = 0;
        memcpy(&p, main_base + slot[i], 8);
        npad_orig[i] = (NpadFn)(uintptr_t)p;
        if (p) {
            const uint64_t w = (uint64_t)(uintptr_t)wrap[i];
            write_main(slot[i], (const uint8_t *)&w, 8);
        }
    }
}

/* The word at target, in upstream's code: written through a private copy of its page. */
static void code_word(uint8_t *target, uint32_t w) {
    const mach_vm_size_t size = (mach_vm_size_t)getpagesize();
    const mach_vm_address_t page = (uint64_t)(uintptr_t)target & ~(size - 1);
    if (mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY)) {
        say("loader: upstream's prompt drawing left alone (its page stays read only)");
        return;
    }
    __atomic_store_n((uint32_t *)(uintptr_t)target, w, __ATOMIC_RELEASE);
    mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
    sys_icache_invalidate(target, 4);
}

/* The replacement stub and trampoline for target, in near (a page within a branch of it), and target's first word a
   branch there. NULL, or why not. */
static const char *prompt_stub(uint8_t *near, uint8_t *target) {
    const uint64_t t = (uint64_t)(uintptr_t)target;
    const uint64_t stub = (uint64_t)(uintptr_t)near;
    uint32_t stub_w[ZN_JUMP / 4];
    uint32_t tramp_w[ZN_TRAMP / 4];
    uint32_t w = 0;
    if (near == MAP_FAILED) {
        return "no page";
    }
    if ((stub > t ? stub - t : t - stub) >= (1ULL << 27) - 64) {
        return "no page within a branch";
    }
    memcpy(&w, target, 4);
    if (!zn_tramp_build(tramp_w, stub + ZN_JUMP, t, w)) {
        return "its first instruction cannot move";
    }
    zn_jump_build(stub_w, (uint64_t)(uintptr_t)draw);
    memcpy(near, stub_w, ZN_JUMP);
    memcpy(near + ZN_JUMP, tramp_w, ZN_TRAMP);
    mprotect(near, 0x4000, PROT_READ | PROT_EXEC);
    sys_icache_invalidate(near, ZN_JUMP + ZN_TRAMP);
    draw_original = (DrawFn)(uintptr_t)(stub + ZN_JUMP);
    code_word(target, a64_b(t, stub));
    return NULL;
}

/* upstream's prompt drawing: its first word becomes a branch to a stub in a page mapped within a branch of it (the
   trampoline goes on at +4, so only that word may change) */
static void wrap_prompt_draw(void) {
    uint8_t *target = dlsym(RTLD_DEFAULT, "runtime_prompt_draw");
    if (!target) {
        return;
    }
    void *hint = (void *)(uintptr_t)((uint64_t)(uintptr_t)target & ~0x3fffULL);
    uint8_t *near = mmap(hint, 0x4000, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    const char *why = prompt_stub(near, target);
    if (!why) {
        return;
    }
    if (near != MAP_FAILED) {
        munmap(near, 0x4000);
    }
    say("loader: upstream's prompt drawing left alone (%s)", why);
}

/* the runner in (its chain is the loader's alone until a mod hooks there too), the names read */
static void install_core(void) {
    loader_base = image_of((const void *)install_core);
    names_read();
    pthread_mutex_lock(&lock);
    if (word(RUNNER_SITE) != RUNNER_WORD || hook_site(RUNNER_SITE) < 0) {
        say("the runner's place main+%#x is not 1.4.3's: no game-thread work, no frame handlers", RUNNER_SITE);
    } else {
        core_hooks[ncore_hooks++] = (typeof(core_hooks[0])){RUNNER_SITE, runner};
        rebuild_chains();
    }
    pthread_mutex_unlock(&lock);
}

static void install_dispatchers(void) {
    wrap_npad();
    wrap_prompt_draw();
    game_input_fn = dlsym(RTLD_DEFAULT, "runtime_gamepad_game_input");
}

/* ---- commands (the command file, the UI's queue, the developer socket): reload, load, unload, keep, start, latest,
   set, value, state, word, panel, mark; the rest goes to the mods ---- */
static void say_lib_state(const ZNLibState *x) {
    say("state %s: %s generation %d%s",
        x->name,
        x->unloaded ? "unloaded," : "",
        x->gen,
        x->start ? " (start version)" : " (dev)");
    for (int m = 0; m < x->nmods; m++) {
        say("state   %s: %s, %s%s%s",
            x->mods[m].key,
            x->mods[m].in ? "in" : "out",
            x->mods[m].on ? "on" : "off",
            *x->mods[m].why ? ": " : "",
            x->mods[m].why);
    }
}

static void state(void) {
    ZNState *s = calloc(1, sizeof *s);
    zn_state(s);
    for (int l = 0; l < s->nlibs; l++) {
        say_lib_state(&s->libs[l]);
    }
    for (int i = 0; i < s->nvalues; i++) {
        say("state value %s = %g", s->values[i].key, s->values[i].v);
    }
    say("state hooks: %d sites, %d replaced functions, %zu of %zu stub bytes used, %u postfix calls dropped",
        nhook_sites,
        nrepl_sites,
        room - perm_lo,
        room - vroom,
        zn_postfix_dropped());
    say("state runner: %llu frames, %llu work done, %llu dropped, %d surfaces",
        (unsigned long long)atomic_load(&frames),
        (unsigned long long)atomic_load(&work_done),
        (unsigned long long)atomic_load(&work_dropped),
        nsurfaces);
    takers_state();
    free(s);
}

static void chomp(char *s) {
    for (char *p = s; *p; p++) {
        if (*p == '\r' || *p == '\n') {
            *p = 0;
            return;
        }
    }
}

static void first_word(const char *rest, char out[64]) {
    snprintf(out, 64, "%.*s", (int)strcspn(rest, " "), rest);
}

/* absolute paths, split only before " /" */
static void reload_paths(const char *rest, int forced, const char *verb) {
    char (*paths)[1100] = calloc(LIBS, 1100);
    int force[LIBS];
    int n = 0;
    for (const char *p = rest; *p && n < LIBS;) {
        const char *next = strstr(p, " /");
        const size_t len = next ? (size_t)(next - p) : strlen(p);
        if (len) {
            force[n] = forced;
            snprintf(paths[n++], 1100, "%.*s", (int)len, p);
        }
        p = next ? next + 1 : p + len;
    }
    batch(paths, force, n, verb);
    free(paths);
}

static void run_reload(const char *rest) {
    reload_paths(rest, 0, "reloaded");
}

static void run_reload_forced(const char *rest) {
    reload_paths(rest, 1, "reloaded");
}

static void run_load(const char *rest) {
    reload_paths(rest, 0, "loaded");
}

static void run_unload(const char *rest) {
    char lib[64];
    first_word(rest, lib);
    unload(lib);
}

static void run_keep(const char *rest) {
    char lib[64];
    first_word(rest, lib);
    if (strcmp(lib, "all") != 0) {
        keep(lib);
        return;
    }
    for (int l = 0; l < nlibs; l++) {
        const Gen *g = atomic_load(&libs[l].active);
        if (g && !g->empty && !g->start) {
            keep(libs[l].name);
        }
    }
}

static void run_start(const char *rest) {
    char lib[64];
    first_word(rest, lib);
    if (strcmp(lib, "all") == 0) {
        load_start(0, NULL);
    } else {
        load_start(1, lib);
    }
}

/* again <lib>: the running generation's file installed again, forced (its mods' installs run anew: a library of
   scripts whose scripts changed) */
static void run_again(const char *rest) {
    char lib[64];
    char path[1100] = "";
    first_word(rest, lib);
    pthread_mutex_lock(&lock);
    const int l = lib_index(lib);
    const Gen *g = l >= 0 ? atomic_load(&libs[l].active) : NULL;
    if (g) {
        snprintf(path, sizeof path, "%s", g->path);
    }
    pthread_mutex_unlock(&lock);
    if (!path[0]) {
        say("again %s: not a library that is in", lib);
        return;
    }
    reload_paths(path, 1, "installed again");
}

static void run_latest(const char *rest) {
    char lib[64];
    first_word(rest, lib);
    const int l = lib_index(lib);
    if (l < 0 || !*libs[l].dev_path) {
        say("%s: no build from elsewhere yet", lib);
        return;
    }
    char (*p)[1100] = calloc(1, 1100);
    int force = 0;
    snprintf(p[0], 1100, "%s", libs[l].dev_path);
    batch(p, &force, 1, "latest build");
    free(p);
}

/* "<key> <number>" */
static int key_and_number(const char *rest, char key[64], double *v) {
    const size_t k = strcspn(rest, " ");
    if (!rest[k] || k >= 64) {
        return 0;
    }
    snprintf(key, 64, "%.*s", (int)k, rest);
    char *end = NULL;
    *v = strtod(rest + k + 1, &end);
    return end != rest + k + 1 && *end == 0;
}

static void run_set(const char *rest) {
    char key[64];
    double v = 0;
    if (key_and_number(rest, key, &v)) {
        zn_switch(key, v != 0);
    }
}

static void run_value(const char *rest) {
    char key[64];
    double v = 0;
    if (key_and_number(rest, key, &v)) {
        zn_value_set(key, v);
    }
}

static void run_word(const char *rest) {
    char *end = NULL;
    const unsigned long long off = strtoull(rest, &end, 16);
    if (end != rest) {
        say("main+%#llx %08x", off, h_word(off));
    }
}

static void run_state(const char *rest) {
    (void)rest;
    state();
}

/* a use as "lib/mod" ("loader" for the runner) */
static void use_name(const Use *u, char out[96]) {
    const Gen *g = u->lib >= 0 ? atomic_load(&libs[u->lib].active) : NULL;
    if (g) {
        snprintf(out, 96, "%s/%s", libs[u->lib].name, g->mods[u->mod]->key);
    } else {
        snprintf(out, 96, "loader");
    }
}

/* a chain's uses as "lib/mod, lib/mod (postfix)" (sep: between them) */
static void chain_text(const Use *us, int n, const char *sep, char *out, size_t size) {
    out[0] = 0;
    for (int k = 0; k < n; k++) {
        char who[96];
        use_name(&us[k], who);
        const size_t at = strlen(out);
        const char *kind = us[k].link.kind == ZN_LINK_POSTFIX && !us[k].with ? " (postfix)" : "";
        snprintf(out + at, size - at, "%s%s%s", k ? sep : "", who, kind);
    }
    if (!n) {
        snprintf(out, size, "none (the game's own)");
    }
}

/* who patches what: every hooked site's chain, every replaced function's, every other patched word */
static void run_patches(const char *rest) {
    (void)rest;
    char line[600];
    Use us[CHAIN_MOST];
    pthread_mutex_lock(&lock);
    for (int s = 0; s < nhook_sites; s++) {
        chain_text(us, hook_uses(hook_sites[s].site, us), ", ", line, sizeof line);
        say("patches main+%#llx hook: %s", (unsigned long long)hook_sites[s].site, line);
    }
    for (int s = 0; s < nrepl_sites; s++) {
        chain_text(us, repl_uses(repl_sites[s].func, us), " -> ", line, sizeof line);
        say("patches main+%#llx replace: %s", (unsigned long long)repl_sites[s].func, line);
    }
    for (int i = 0; i < ntable; i++) {
        if (table[i].owner >= 0) {
            say("patches main+%#llx %zu bytes: %s",
                (unsigned long long)table[i].off,
                table[i].n,
                libs[table[i].owner].name);
        }
    }
    pthread_mutex_unlock(&lock);
}

static void run_names(const char *rest) {
    (void)rest;
    names_read();
}

static void run_sym(const char *rest) {
    const uint64_t off = h_sym(rest);
    if (off) {
        say("sym %s main+%#llx", rest, (unsigned long long)off);
    }
}

static void run_find(const char *rest) {
    pthread_mutex_lock(&lock);
    const uint64_t off = h_find(rest);
    pthread_mutex_unlock(&lock);
    if (off) {
        say("find %s main+%#llx", rest, (unsigned long long)off);
    }
}

static void run_dev_hooks(const char *rest) {
    (void)rest;
    dev_apply();
}

static const struct {
    const char *verb;
    int needs_rest;
    void (*run)(const char *rest);
} COMMANDS[] = {
    {"reload", 1, run_reload},
    {"reload!", 1, run_reload_forced},
    {"load", 1, run_load},
    {"unload", 1, run_unload},
    {"keep", 1, run_keep},
    {"start", 1, run_start},
    {"latest", 1, run_latest},
    {"again", 1, run_again},
    {"set", 1, run_set},
    {"value", 1, run_value},
    {"word", 1, run_word},
    {"state", 0, run_state},
    {"patches", 0, run_patches},
    {"names", 0, run_names},
    {"sym", 1, run_sym},
    {"code", 1, run_find},
    {"dev-hooks", 0, run_dev_hooks},
};

static void command(char *line) {
    chomp(line);
    const char *space = strchr(line, ' ');
    const size_t verb_len = space ? (size_t)(space - line) : strlen(line);
    const char *rest = space ? space + 1 : "";
    for (size_t c = 0; c < sizeof COMMANDS / sizeof COMMANDS[0]; c++) {
        if (strlen(COMMANDS[c].verb) != verb_len || strncmp(line, COMMANDS[c].verb, verb_len) != 0) {
            continue;
        }
        if (COMMANDS[c].needs_rest && !*rest) {
            break;
        }
        COMMANDS[c].run(rest);
        return;
    }
    if (strncmp(line, "panel", 5) == 0) {
        ui_command(line);
        return;
    }
    /* tests: a line in the log between phases */
    if (strncmp(line, "mark ", 5) == 0) {
        say("%s", line);
        return;
    }
    Handlers *h = hs(); /* a mod's own */
    for (int k = 0; k < h->n[H_CMD]; k++) {
        ((CmdFn)h->fn[H_CMD][k])(line);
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

void zn_post(const char *line) {
    post(line, -1, nil);
}

int zn_run(const char *line, int fd) {
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    if (!post(line, fd, done)) {
        return 0;
    }
    dispatch_semaphore_wait(done, DISPATCH_TIME_FOREVER);
    return 1;
}

/* The next posted command, taken off the queue: 1, or 0 (none). */
static int next_posted(Posted *p) {
    pthread_mutex_lock(&posted_lock);
    const int have = nposted > 0;
    if (have) {
        *p = posted[0];
        memmove(&posted[0], &posted[1], sizeof posted[0] * (size_t)--nposted);
    }
    pthread_mutex_unlock(&posted_lock);
    return have;
}

static void run_posted(void) {
    Posted p = {"", -1, nil};
    while (next_posted(&p)) {
        reply_fd = p.fd;
        command(p.line);
        reply_fd = -1;
        if (p.done) {
            dispatch_semaphore_signal(p.done);
        }
    }
}

/* The command file's whole new lines from *at on; *at moves past them. */
static void run_file(const char *path, long *at) {
    char line[1200];
    FILE *f = fopen(path, "r");
    if (!f) {
        return;
    }
    if (fseek(f, *at, SEEK_SET) == 0) {
        while (fgets(line, sizeof line, f) && strchr(line, '\n')) {
            *at = ftell(f);
            command(line);
        }
    }
    (void)fclose(f); /* read only: nothing to lose */
}

static void *commands(void *path) {
    struct stat st;
    long at = stat(path, &st) ? 0 : (long)st.st_size; /* from the end: old lines are done */
    for (;; usleep(50000)) {
        run_posted();
        run_file(path, &at);
    }
    return NULL;
}

/* ---- the start ---- */
/* The crash guard's marker: made before the start versions load, gone 20 s later or at a normal end. Upstream ends the
   process with _exit (0 on a close, 128 + the signal after a crash report), so _exit is interposed: 0 takes the marker
   away, a crash leaves it, and the next start runs without the mods once. */
static void unmark(void) {
    unlink(marker);
}

__attribute__((noreturn)) static void zn_exit(int code) {
    if (code == 0 && *marker) {
        unlink(marker);
    }
    _exit(code);
}

__attribute__((used, section("__DATA,__interpose"))) static const struct {
    const void *with, *instead_of;
} INTERPOSE_EXIT = {(const void *)zn_exit, (const void *)_exit};

static void path_or_env(char *out, size_t n, const char *env, const char *home, const char *file) {
    const char *e = zn_env(env);
    if (e && *e) {
        snprintf(out, n, "%s", e);
    } else {
        snprintf(out, n, "%s/%s", home, file);
    }
}

/* The data folder (beside controls.txt), <data>/zonai and the files in it; the generations' copies cleared. */
/* <data>: controls.txt's folder (the user's data folder without one) */
static void data_folder(char *out, size_t n) {
    const char *c = zn_env("TOTK_CONTROLS");
    const char *home = zn_env("HOME");
    if (c && *c) {
        snprintf(out, n, "%s", c);
    } else {
        snprintf(out, n, "%s/Library/Application Support/MacNativeGames/TOTK/x", home ? home : "");
    }
    char *slash = strrchr(out, '/');
    if (slash) {
        *slash = 0;
    }
}

static void set_paths(char home[1200]) {
    data_folder(dir, sizeof dir);
    snprintf(settings, sizeof settings, "%s/zonai-mods.txt", dir);
    snprintf(home, 1200, "%s/zonai", dir);
    char gen[1300];
    snprintf(gen, sizeof gen, "%s/gen", home);
    mkdir(home, 0755);
    [NSFileManager.defaultManager removeItemAtPath:zn_string(gen) error:nil];
    mkdir(gen, 0755);
    snprintf(data_dir, sizeof data_dir, "%s", dir);
    snprintf(dir, sizeof dir, "%s", home); /* from here: <data>/zonai */
    path_or_env(logpath, sizeof logpath, "ZONAI_LOG", home, "zonai.log");
    path_or_env(mods_dir, sizeof mods_dir, "ZONAI_MODS", home, "mods");
    snprintf(marker, sizeof marker, "%s/starting", home);
}

/* zonai-mods.txt: the mods switched off, joined by "+", or "none" */
static void read_switches(void) {
    FILE *f = fopen(settings, "r");
    char line[1024] = "";
    char *save = NULL;
    if (f) {
        if (fgets(line, sizeof line, f)) {
            chomp(line);
        }
        (void)fclose(f); /* read only: nothing to lose */
    }
    for (char *w = strtok_r(line, "+ ", &save); w; w = strtok_r(NULL, "+ ", &save)) {
        const int i = strcmp(w, "none") != 0 ? sw_index(w) : -1;
        if (i >= 0) {
            switches[i].want = 0;
        }
    }
}

/* under the crash guard */
static void start_versions(void) {
    struct stat st;
    /* the last start ended before its mods settled: this one without them, once */
    if (stat(marker, &st) == 0) {
        unlink(marker);
        say("the last start ended within 20 s of loading its mods: this start runs without them");
        ui_note(
            @"Zonai: the last start ended right after loading the mods, so this one runs without them (Zonai Hook "
            @"› Back to start versions loads them)",
            YES,
            60
        );
        pthread_mutex_lock(&lock);
        event(1, "started without mods (the last start ended within 20 s)");
        pthread_mutex_unlock(&lock);
        return;
    }
    save_file(marker, "loading\n");
    (void)atexit(unmark); /* a normal end within the 20 s is no reason (without it: the interposed _exit) */
    load_start(0, NULL);
    dispatch_after(
        dispatch_time(DISPATCH_TIME_NOW, 20 * NSEC_PER_SEC),
        dispatch_get_global_queue(QOS_CLASS_UTILITY, 0),
        ^{
            unlink(marker);
        }
    );
}

static void *start_thread(void *arg) {
    (void)arg;
    /* the loader makes main executable within seconds */
    for (int i = 0; i < 6000; i++) {
        main_base = find_main();
        if (main_base) {
            break;
        }
        usleep(20000);
    }
    char home[1200];
    char cmds[1300];
    char sock[1300];
    set_paths(home);
    logfile = fopen(logpath, "a");
    read_switches();
    values_read();
    if (!main_base || !make_space()) {
        say("no 1.4.3 main, or no room near it: no mods");
        return NULL;
    }
    host = (ZNHost){
        sizeof(ZNHost), ZN_ABI,        main_base,   h_word,       h_expect,  h_space,          h_put,       h_patch,
        h_jump,         h_hook,        h_replace,   h_keep,       h_sw,      h_value,          h_read,      h_upstream,
        zn_say,         zn_game_input, h_on_pad,    h_on_key,     h_on_tick, h_on_prompt,      h_on_slope,  h_on_off,
        h_on_cmd,       h_note,        h_prefix,    h_postfix,    h_after,   h_on_game_thread, h_on_frame,  h_provide,
        h_use,          h_on_event,    h_emit,      h_on_request, h_sym,     h_find,           h_data_path, zn_post,
        h_take_pad,     h_pad_read,    h_hold_back, h_input_free, h_path,    h_keep_fresh,
    };
    range_free(0, vroom);
    say("loader: main at %p, veneer space at %#llx (%zu bytes)", (void *)main_base, (unsigned long long)arena, room);
    install_dispatchers();
    install_core();
    start_versions();
    starting = 0;
    dispatch_async(dispatch_get_main_queue(), ^{
        ui_start();
    });
    path_or_env(cmds, sizeof cmds, "ZONAI_INPUT", home, "commands.txt");
    pthread_t t = NULL;
    pthread_create(&t, NULL, commands, strdup(cmds));
    pthread_detach(t);
    path_or_env(sock, sizeof sock, "ZONAI_SOCK", home, "dev.sock");
    dev_start(sock);
    return NULL;
}

__attribute__((constructor)) static void start(void) {
    const char *offenv = zn_env("ZONAI");
    /* not the game, or left out */
    if (!dlsym(RTLD_DEFAULT, "runtime_prompt_draw") || (offenv && strcmp(offenv, "0") == 0)) {
        return;
    }
    Class tc = NSClassFromString(@"GCDualSenseAdaptiveTrigger"); /* before upstream attaches a DualSense */
    Method sm = class_getInstanceMethod(
        tc,
        @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:)
    );
    Method om = class_getInstanceMethod(tc, @selector(setModeOff));
    if (sm && om) {
        slope_imp = (void *)method_setImplementation(sm, (IMP)slope);
        off_imp = (void *)method_setImplementation(om, (IMP)off);
    }
    pthread_t t = NULL;
    pthread_create(&t, NULL, start_thread, NULL);
    pthread_detach(t);
}
