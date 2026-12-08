/* The developer's interface: a Unix socket (<data>/homebrew/dev.sock, mode 0600; tools/hb is its client) answering one
   request line per connection, then "ok" or "error: ...". Loader commands (reload, load, unload, keep, start, latest,
   set, value, state, word, panel, mark, a mod's own) run on the command thread with their log lines as the
   answer. The tools here run on the socket's thread:
     read <expr> [n] [hex|u8|u16|u32|u64|i32|f32|f64|ptr|str]    write <expr> <type> <value>...    dis <expr> [n]
     find <u32|u64|f32|f64> <value>    refine <value>    scan <hex bytes in memory order, ?? any>    xref <expr>
     trace <expr> [hits] [seconds]    watch <expr> <type> [seconds] [hz]    log [n]    follow [seconds]    window
     shot <path>
   An expression: numbers, main, an upstream export, sw:<switch>, value:<key>, + / -, [x] the 8 bytes at x. */
#include "loader.h"

#import <AppKit/AppKit.h>

#include <ctype.h>
#include <dlfcn.h>
#include <errno.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <math.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>

enum {
    TEXT = 0x2bbc000,
    IMAGE = 0x44f4000,
    MAX_ARGS = 24,
};

static int out_fd = -1, gone;

static void reply(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void reply(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    if (vdprintf(out_fd, fmt, ap) < 0) {
        gone = 1;
    }
    va_end(ap);
}

static int fail(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

/* an "error: ..." answer; 0 for the command to return */
static int fail(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    reply("error: ");
    if (vdprintf(out_fd, fmt, ap) < 0) {
        gone = 1;
    }
    va_end(ap);
    reply("\n");
    return 0;
}

static uint64_t now_ns(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return ((uint64_t)t.tv_sec * 1000000000ULL) + (uint64_t)t.tv_nsec;
}

static uint64_t main_address(void) {
    return (uint64_t)(uintptr_t)hb_main();
}

/* A path's last part (basename may keep its result in shared storage). */
static const char *file_name(const char *path) {
    const char *slash = strrchr(path, '/');
    return slash ? slash + 1 : path;
}

static int in_main(uint64_t a) {
    return main_address() && a >= main_address() && a < main_address() + IMAGE;
}

/* An address as main+off, an upstream symbol and offset, an image and offset, or the number. */
static const char *where(uint64_t a, char *buf, size_t n) {
    Dl_info d = {0};
    if (in_main(a)) {
        snprintf(buf, n, "main+%#llx", (unsigned long long)(a - main_address()));
    } else if (dladdr((const void *)(uintptr_t)a, &d) && d.dli_sname) {
        snprintf(buf, n, "%s+%#llx", d.dli_sname, (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_saddr));
    } else if (d.dli_fname) {
        snprintf(
            buf,
            n,
            "%s+%#llx",
            file_name(d.dli_fname),
            (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_fbase)
        );
    } else {
        snprintf(buf, n, "%#llx", (unsigned long long)a);
    }
    return buf;
}

/* The i-th argument as a number, or the fallback when it is missing, not a number or not above 0. */
static double arg(char **a, int n, int i, double fallback) {
    if (i >= n) {
        return fallback;
    }
    char *end = NULL;
    const double v = strtod(a[i], &end);
    return *end == 0 && v > 0 ? v : fallback;
}

/* ---- expressions ---- */
static const char *ep;
static int eok;
static uint64_t expr(void);

/* main, sw:<switch>, value:<key>, an upstream export */
static uint64_t named(const char *name) {
    const void *p = NULL;
    if (strcmp(name, "main") == 0) {
        return main_address();
    }
    if (strncmp(name, "sw:", 3) == 0) {
        p = hb_sw_slot(name + 3);
    } else if (strncmp(name, "value:", 6) == 0) {
        p = hb_value_slot(name + 6);
    } else {
        p = dlsym(RTLD_DEFAULT, name);
    }
    if (!p) {
        eok = 0;
    }
    return (uint64_t)(uintptr_t)p;
}

static uint64_t term(void) {
    while (*ep == ' ') {
        ep++;
    }
    /* the 8 bytes there */
    if (*ep == '[') {
        ep++;
        const uint64_t a = expr();
        uint64_t v = 0;
        const int closed = *ep == ']';
        if (closed) {
            ep++;
        }
        if (!closed || !hb_read(a, &v, 8)) {
            eok = 0;
        }
        return v;
    }
    if (isdigit((unsigned char)*ep)) {
        char *end = NULL;
        const uint64_t v = strtoull(ep, &end, 0);
        ep = end;
        return v;
    }
    char name[96];
    int n = 0;
    while (*ep && (isalnum((unsigned char)*ep) || strchr("_:.", *ep)) && n < 95) {
        name[n++] = *ep++;
    }
    name[n] = 0;
    if (n) {
        return named(name);
    }
    eok = 0;
    return 0;
}

static uint64_t expr(void) {
    uint64_t v = term();
    for (;;) {
        while (*ep == ' ') {
            ep++;
        }
        if (*ep != '+' && *ep != '-') {
            return v;
        }
        const int minus = *ep++ == '-';
        const uint64_t t = term();
        v = minus ? v - t : v + t;
    }
}

static int eval(const char *s, uint64_t *out) {
    ep = s;
    eok = 1;
    *out = expr();
    return eok && !*ep;
}

/* ---- typed values ---- */
static int is(const char *a, const char *b) {
    return strcmp(a, b) == 0;
}

static int type_size(const char *t) {
    if (is(t, "u8")) {
        return 1;
    }
    if (is(t, "u16")) {
        return 2;
    }
    if (is(t, "u32") || is(t, "i32") || is(t, "f32")) {
        return 4;
    }
    if (is(t, "u64") || is(t, "f64") || is(t, "ptr")) {
        return 8;
    }
    return 0;
}

/* f32 / f64 as a number: 1 when the type is one of them. */
static int format_float(const char *t, const uint8_t *b, char *out, size_t n) {
    if (is(t, "f32")) {
        float f = NAN;
        memcpy(&f, b, 4);
        snprintf(out, n, "%g", (double)f);
        return 1;
    }
    if (is(t, "f64")) {
        double f = 0;
        memcpy(&f, b, 8);
        snprintf(out, n, "%g", f);
        return 1;
    }
    return 0;
}

static void format(const char *t, const uint8_t *b, char *out, size_t n) {
    uint64_t u = 0;
    char w[96];
    if (format_float(t, b, out, n)) {
        return;
    }
    memcpy(&u, b, (size_t)type_size(t));
    if (is(t, "i32")) {
        snprintf(out, n, "%d", (int32_t)u);
    } else if (is(t, "ptr")) {
        snprintf(out, n, "%#llx %s", (unsigned long long)u, u ? where(u, w, sizeof w) : "");
    } else {
        snprintf(out, n, "%#llx (%llu)", (unsigned long long)u, (unsigned long long)u);
    }
}

static int parse_value(const char *t, const char *s, uint8_t *b) {
    char *end = NULL;
    if (is(t, "f32")) {
        const float f = strtof(s, &end);
        memcpy(b, &f, 4);
        return *end == 0;
    }
    if (is(t, "f64")) {
        const double f = strtod(s, &end);
        memcpy(b, &f, 8);
        return *end == 0;
    }
    const uint64_t u = strtoull(s, &end, 0);
    memcpy(b, &u, (size_t)type_size(t));
    return *end == 0 && type_size(t) > 0;
}

/* ---- memory ---- */
/* a C string, its unprintable bytes escaped */
static void reply_string(uint64_t at, const uint8_t *buf, int count) {
    char w[96];
    reply("%s: \"", where(at, w, sizeof w));
    for (int i = 0; i < count && buf[i]; i++) {
        reply(isprint(buf[i]) ? "%c" : "\\x%02x", buf[i]);
    }
    reply("\"\n");
}

/* a hex dump, 16 bytes a line */
static void reply_hex(uint64_t at, const uint8_t *buf, int count) {
    char w[96];
    for (int i = 0; i < count; i += 16) {
        char line[128] = "";
        for (int k = i; k < i + 16 && k < count; k++) {
            snprintf(line + strlen(line), sizeof line - strlen(line), "%02x%s", buf[k], k % 4 == 3 ? " " : "");
        }
        reply("%-24s %s\n", where(at + (uint64_t)i, w, sizeof w), line);
    }
}

static int read_bytes(uint64_t at, int count, int text) {
    uint8_t *buf = calloc(1, (size_t)count + 1);
    if (!hb_read(at, buf, (size_t)count)) {
        free(buf);
        return fail("%#llx is not readable", (unsigned long long)at);
    }
    if (text) {
        reply_string(at, buf, count);
    } else {
        reply_hex(at, buf, count);
    }
    free(buf);
    return 1;
}

/* one value a line */
static int read_typed(uint64_t at, int count, const char *t) {
    const int size = type_size(t);
    char w[96];
    char v[160];
    if (!size) {
        return fail("no type %s", t);
    }
    for (int i = 0; i < count && i < 512; i++) {
        const uint64_t p = at + ((uint64_t)i * (uint64_t)size);
        uint8_t b[8];
        if (!hb_read(p, b, (size_t)size)) {
            return fail("%#llx is not readable", (unsigned long long)p);
        }
        format(t, b, v, sizeof v);
        reply("%-24s %s\n", where(p, w, sizeof w), v);
    }
    return 1;
}

static int cmd_read(char **a, int n) {
    uint64_t at = 0;
    if (n < 2 || !eval(a[1], &at)) {
        return fail("no such address: %s", n > 1 ? a[1] : "");
    }
    const char *t = n > 3 ? a[3] : "hex";
    const int text = is(t, "str");
    if (text || is(t, "hex")) {
        return read_bytes(at, (int)fmin(arg(a, n, 2, text ? 256 : 64), 4096), text);
    }
    return read_typed(at, (int)arg(a, n, 2, 1), t);
}

/* data only: the game's code changes through a mod (taken back on unload) */
static int cmd_write(char **a, int n) {
    uint64_t at = 0;
    uint64_t r = 0;
    uint64_t size = 0;
    int prot = 0;
    const int bytes = n > 2 ? type_size(a[2]) : 0;
    if (n < 4 || !eval(a[1], &at) || !bytes) {
        return fail("write <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> <value>...");
    }
    if (main_address() && at < main_address() + TEXT && at + ((uint64_t)bytes * (uint64_t)(n - 3)) > main_address()) {
        return fail("main's code: write it with a mod");
    }
    r = at;
    if (!hb_region(&r, &size, &prot) || r > at || !(prot & VM_PROT_WRITE)) {
        return fail("%#llx is not writable memory", (unsigned long long)at);
    }
    for (int i = 3; i < n; i++) {
        uint8_t b[8];
        if (!parse_value(a[2], a[i], b)) {
            return fail("not a %s: %s", a[2], a[i]);
        }
        const uint64_t p = at + ((uint64_t)(i - 3) * (uint64_t)bytes);
        if (mach_vm_write(mach_task_self(), p, (vm_offset_t)b, (mach_msg_type_number_t)bytes)) {
            return fail("the write failed");
        }
    }
    return read_typed(at, n - 3, a[2]); /* what is there now */
}

/* the live words; tools/hb prints the instructions (vma: main offsets in main) */
static int cmd_dis(char **a, int n) {
    uint64_t at = 0;
    if (n < 2 || !eval(a[1], &at)) {
        return fail("no such address");
    }
    const int count = (int)fmin(arg(a, n, 2, 16), 2048);
    const uint64_t vma = in_main(at) ? at - main_address() : at;
    char w[96];
    reply("base %#llx %s\n", (unsigned long long)vma, where(at, w, sizeof w));
    for (int i = 0; i < count; i++) {
        uint32_t x = 0;
        if (!hb_read(at + (4ULL * (uint64_t)i), &x, 4)) {
            break;
        }
        reply("%#llx %08x\n", vma + (4ULL * (uint64_t)i), x);
    }
    return 1;
}

/* ---- searching: values in writable memory, bytes and references in main's code ---- */
enum {
    MOST = 100000,
    CHUNK = 1 << 20,
};

static uint64_t *hits;
static size_t nhits;
static char kind[8] = "u32";

/* One region's places of want (size bytes, aligned), appended to found: the new count. */
static size_t scan_region(uint64_t r, uint64_t len_r, const uint8_t *want, size_t size, uint64_t *found, size_t count) {
    uint8_t *buf = malloc(CHUNK);
    for (uint64_t p = r; p < r + len_r && count < MOST; p += CHUNK) {
        const size_t len = (size_t)fmin((double)(r + len_r - p), CHUNK);
        if (!hb_read(p, buf, len)) {
            continue;
        }
        for (size_t k = 0; k + size <= len && count < MOST; k += size) {
            if (memcmp(buf + k, want, size) == 0) {
                found[count++] = p + k;
            }
        }
    }
    free(buf);
    return count;
}

/* Every readable and writable region (up to 4 GiB each). */
static size_t scan_writable(const uint8_t *want, size_t size, uint64_t *found) {
    size_t count = 0;
    const int rw = VM_PROT_READ | VM_PROT_WRITE;
    for (uint64_t r = 0, len_r = 0; count < MOST; r += len_r) {
        int prot = 0;
        if (!hb_region(&r, &len_r, &prot)) {
            break;
        }
        if ((prot & rw) == rw && len_r <= (1ULL << 32)) {
            count = scan_region(r, len_r, want, size, found, count);
        }
    }
    return count;
}

static size_t refine_hits(const uint8_t *want, size_t size, uint64_t *found) {
    size_t count = 0;
    for (size_t i = 0; i < nhits && count < MOST; i++) {
        uint8_t x[8] = {0};
        if (hb_read(hits[i], x, size) && memcmp(x, want, size) == 0) {
            found[count++] = hits[i];
        }
    }
    return count;
}

/* a value's places in writable memory; refine: those still holding one */
static int cmd_find(char **a, int n, int refine) {
    if (refine && n < 2) {
        return fail("refine <value>");
    }
    if (!refine) {
        if (n < 3 || !type_size(a[1])) {
            return fail("find <u32|u64|f32|f64> <value>");
        }
        snprintf(kind, sizeof kind, "%s", a[1]);
    }
    const char *value = a[refine ? 1 : 2];
    const size_t size = (size_t)type_size(kind);
    uint8_t want[8] = {0};
    char w[96];
    if (!parse_value(kind, value, want)) {
        return fail("not a %s: %s", kind, value);
    }
    uint64_t *found = malloc(sizeof *found * MOST);
    const size_t count = refine ? refine_hits(want, size, found) : scan_writable(want, size, found);
    free(hits);
    hits = found;
    nhits = count;
    reply("%zu places\n", count);
    for (size_t i = 0; i < count && i < 30; i++) {
        reply("  %#llx %s\n", (unsigned long long)hits[i], where(hits[i], w, sizeof w));
    }
    return 1;
}

/* The arguments as bytes (hex pairs, ?? any) into pat / mask: their count, or -1 (not hex). */
static int parse_pattern(char **a, int n, uint8_t pat[64], uint8_t mask[64]) {
    char hex[512] = "";
    int len = 0;
    for (int i = 1; i < n; i++) {
        strlcat(hex, a[i], sizeof hex);
    }
    for (const char *p = hex; p[0] && p[1] && len < 64; p += 2, len++) {
        const char b[3] = {p[0], p[1], 0};
        char *end = NULL;
        mask[len] = p[0] == '?' ? 0 : 0xff;
        pat[len] = p[0] == '?' ? 0 : (uint8_t)strtoul(b, &end, 16);
        if (mask[len] && *end) {
            return -1;
        }
    }
    return len;
}

/* bytes in main's code (instruction-aligned), ?? for any */
/* the pattern at p: every byte equal under its mask */
static int matches(const uint8_t *p, const uint8_t *pat, const uint8_t *mask, size_t len) {
    for (size_t k = 0; k < len; k++) {
        if ((p[k] & mask[k]) != pat[k]) {
            return 0;
        }
    }
    return 1;
}

static int cmd_scan(char **a, int n) {
    uint8_t pat[64];
    uint8_t mask[64];
    const int len = parse_pattern(a, n, pat, mask);
    if (len < 0) {
        return fail("not hex");
    }
    if (!len || !main_address()) {
        return fail("scan <hex bytes in memory order, ?? any>");
    }
    const uint8_t *code = (const uint8_t *)(uintptr_t)main_address();
    int found = 0;
    for (size_t at = 0; at + (size_t)len <= TEXT && found < 50; at += 4) {
        if (!matches(code + at, pat, mask, (size_t)len)) {
            continue;
        }
        reply("main+%#zx\n", at);
        found++;
    }
    reply("%d found%s\n", found, found == 50 ? " (the first 50)" : "");
    return 1;
}

/* What the instruction x at pc reaches: b / bl, b.cond / cbz / cbnz (else 0). */
static uint64_t branch_target(uint32_t x, uint64_t pc, const char **kind_out) {
    if ((x & 0x7c000000U) == 0x14000000U) {
        *kind_out = x >> 31 ? "bl" : "b";
        return pc + (uint64_t)((int64_t)((uint64_t)x << 38) >> 36);
    }
    if ((x & 0xff000010U) == 0x54000000U || (x & 0x7e000000U) == 0x34000000U) {
        *kind_out = "branch (cond / cbz)";
        return pc + (uint64_t)((int64_t)((uint64_t)((x >> 5) & 0x7ffff) << 45) >> 43);
    }
    return 0;
}

/* The page an adrp at pc makes. */
static uint64_t adrp_page(uint32_t x, uint64_t pc) {
    const int64_t imm = (int64_t)((((uint64_t)((x >> 5) & 0x7ffff) << 2) | ((x >> 29) & 3)) << 43) >> 31;
    return (pc & ~0xfffULL) + (uint64_t)imm;
}

/* An add (immediate) on the page reaching t. */
static int add_reaches(uint32_t y, uint64_t page, uint64_t t) {
    const unsigned shift = (y >> 22) & 1 ? 12 : 0;
    return (y & 0xff800000U) == 0x91000000U && page + (((y >> 10) & 0xfff) << shift) == t;
}

/* A load / store (unsigned offset, scaled by its size) on the page reaching t. */
static int load_store_reaches(uint32_t y, uint64_t page, uint64_t t) {
    if ((y & 0x3b000000U) != 0x39000000U) {
        return 0;
    }
    const unsigned size = y >> 30;
    const unsigned simd_q = ((y >> 26) & 1) && size == 0 && ((y >> 22) & 3) >= 2;
    const unsigned scale = simd_q ? 16 : 1U << size;
    return page + ((uint64_t)((y >> 10) & 0xfff) * scale) == t;
}

/* An adrp at code[i]: does it, with an add or a load / store on its register in the next five, reach t? */
static const char *adrp_reaches(const uint32_t *code, size_t i, uint64_t pc, uint64_t t) {
    const uint64_t page = adrp_page(code[i], pc);
    const unsigned rd = code[i] & 31;
    for (size_t k = i + 1; k < i + 6 && k < TEXT / 4; k++) {
        const uint32_t y = code[k];
        if (((y >> 5) & 31) != rd) {
            continue;
        }
        if (add_reaches(y, page, t)) {
            return "adrp+add";
        }
        if (load_store_reaches(y, page, t)) {
            return "adrp+load/store";
        }
    }
    return NULL;
}

/* main's code reaching a target */
static int cmd_xref(char **a, int n) {
    uint64_t t = 0;
    if (n < 2 || !eval(a[1], &t) || !main_address()) {
        return fail("xref <expr>");
    }
    const uint32_t *code = (const uint32_t *)(uintptr_t)main_address();
    int found = 0;
    char w[96];
    for (size_t i = 0; i < TEXT / 4 && found < 100; i++) {
        const uint64_t pc = main_address() + (4 * i);
        const char *how = NULL;
        if (branch_target(code[i], pc, &how) != t) {
            how = NULL;
        }
        if (!how && (code[i] & 0x9f000000U) == 0x90000000U) {
            how = adrp_reaches(code, i, pc, t);
        }
        if (!how) {
            continue;
        }
        reply("main+%#zx %s\n", 4 * i, how);
        found++;
    }
    reply("%d found for %s\n", found, where(t, w, sizeof w));
    return 1;
}

/* ---- traces: a temporary hook per site (the library "developer"), the first 16 hits kept with registers and a
   backtrace ---- */
typedef struct {
    uint64_t x[31], sp, tid, ns, bt[8];
    uint8_t q[4][16];
    int nbt;
} Hit;

typedef struct {
    uint64_t site;
    int used;
    _Atomic unsigned count;
    _Atomic uint64_t first, last;
    Hit hits[16];
} Slot;

static Slot slots[8];
static int applied;
static char applied_why[160];

static void hit(int i, HBContext *c) {
    Slot *s = &slots[i];
    const unsigned k = atomic_fetch_add(&s->count, 1);
    const uint64_t now = now_ns();
    if (k == 0) {
        atomic_store(&s->first, now);
    }
    atomic_store(&s->last, now);
    if (k >= 16) {
        return;
    }
    Hit *h = &s->hits[k];
    memcpy(h->x, c->x, sizeof h->x);
    h->sp = c->sp;
    memcpy(h->q, c->q, sizeof h->q);
    pthread_threadid_np(NULL, &h->tid);
    h->ns = now;
    uint64_t fp = c->x[29];
    h->nbt = 0;
    /* the frame pointers' chain: each frame's return address */
    while (h->nbt < 8 && fp) {
        uint64_t fr[2];
        if (!hb_read(fp, fr, 16)) {
            break;
        }
        h->bt[h->nbt++] = fr[1];
        if (fr[0] <= fp) {
            break;
        }
        fp = fr[0];
    }
}

/* one entry per trace slot: a hook's function gets the registers, not which site it is */
static void trace0(HBContext *c) {
    hit(0, c);
}

static void trace1(HBContext *c) {
    hit(1, c);
}

static void trace2(HBContext *c) {
    hit(2, c);
}

static void trace3(HBContext *c) {
    hit(3, c);
}

static void trace4(HBContext *c) {
    hit(4, c);
}

static void trace5(HBContext *c) {
    hit(5, c);
}

static void trace6(HBContext *c) {
    hit(6, c);
}

static void trace7(HBContext *c) {
    hit(7, c);
}

static void (*const TRACE_FN[8])(HBContext *) = {trace0, trace1, trace2, trace3, trace4, trace5, trace6, trace7};

void dev_apply(void) {
    uint64_t sites[8];
    void (*fns[8])(HBContext *);
    int n = 0;
    for (int i = 0; i < 8; i++) {
        if (slots[i].used) {
            sites[n] = slots[i].site;
            fns[n++] = TRACE_FN[i];
        }
    }
    applied = hb_dev_hooks(n, sites, fns, applied_why, sizeof applied_why);
}

static void print_hit(const Slot *s, unsigned k) {
    const Hit *h = &s->hits[k];
    char w[96];
    reply(
        "hit %u, thread %llu, +%.3f s, lr %s\n",
        k + 1,
        (unsigned long long)h->tid,
        (double)(h->ns - atomic_load(&s->first)) / 1e9,
        where(h->x[30], w, sizeof w)
    );
    for (int r = 0; r < 31; r += 4) {
        char line[256] = "";
        for (int j = r; j < r + 4 && j < 31; j++) {
            snprintf(line + strlen(line), sizeof line - strlen(line), " x%-2d %016llx", j, (unsigned long long)h->x[j]);
        }
        reply(" %s\n", line);
    }
    reply("  sp %016llx\n", (unsigned long long)h->sp);
    for (int q = 0; q < 4; q++) {
        float f[4];
        double d = 0;
        memcpy(f, h->q[q], 16);
        memcpy(&d, h->q[q], 8);
        reply("  q%d f32 %g %g %g %g | f64 %g\n", q, (double)f[0], (double)f[1], (double)f[2], (double)f[3], d);
    }
    reply("  bt");
    for (int b = 0; b < h->nbt; b++) {
        reply(" %s", where(h->bt[b], w, sizeof w));
    }
    reply("\n");
}

static int cmd_trace(char **a, int n) {
    uint64_t at = 0;
    if (n < 2 || !eval(a[1], &at) || !main_address() || at < main_address() || at >= main_address() + TEXT || at % 4) {
        return fail("trace <expr in main's code> [hits] [seconds]");
    }
    const unsigned want = (unsigned)arg(a, n, 2, 5);
    const double seconds = arg(a, n, 3, 5);
    char w[96];
    int i = 0;
    while (i < 8 && slots[i].used) {
        i++;
    }
    if (i == 8) {
        return fail("eight traces already");
    }
    Slot *s = &slots[i];
    memset(s, 0, sizeof *s);
    s->site = at - main_address();
    s->used = 1;
    hb_run("dev-hooks", -1);
    if (!applied) {
        s->used = 0;
        hb_run("dev-hooks", -1);
        return fail("%s", applied_why);
    }
    const uint64_t t0 = now_ns();
    while (atomic_load(&s->count) < want && now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        usleep(20000);
    }
    s->used = 0;
    hb_run("dev-hooks", -1); /* the site is the game's own again */
    const unsigned count = atomic_load(&s->count);
    const double span = (double)(atomic_load(&s->last) - atomic_load(&s->first)) / 1e9;
    if (count > 1 && span > 0) {
        reply("%s: %u hits in %.2f s (%.0f a second)\n", where(at, w, sizeof w), count, span, (count - 1) / span);
    } else {
        reply("%s: %u hits\n", where(at, w, sizeof w), count);
    }
    for (unsigned k = 0; k < count && k < 16; k++) {
        print_hit(s, k);
    }
    return 1;
}

/* ---- watch, log, window, shot ---- */
/* The value now, as text (a chain is followed again each time). */
static void watch_sample(const char *expr_text, const char *type, int size, uint64_t *at, char *cur, size_t n) {
    uint8_t b[8];
    if (!eval(expr_text, at) || !hb_read(*at, b, (size_t)size)) {
        snprintf(cur, n, "(not readable)");
        return;
    }
    format(type, b, cur, n);
}

static int cmd_watch(char **a, int n) {
    uint64_t at = 0;
    const int size = n > 2 ? type_size(a[2]) : 0;
    if (n < 3 || !size || !eval(a[1], &at)) {
        return fail("watch <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> [seconds] [hz]");
    }
    const double seconds = arg(a, n, 3, 10);
    const double hz = arg(a, n, 4, 30);
    const uint64_t t0 = now_ns();
    char prev[160] = "";
    char cur[160];
    char w[96];
    int changes = 0;
    while (now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        watch_sample(a[1], a[2], size, &at, cur, sizeof cur);
        if (strcmp(cur, prev) != 0) {
            reply("+%.3f s %s %s\n", (double)(now_ns() - t0) / 1e9, where(at, w, sizeof w), cur);
            snprintf(prev, sizeof prev, "%s", cur);
            changes++;
        }
        usleep((useconds_t)(1e6 / hz));
    }
    reply("%d changes in %.0f s\n", changes > 1 ? changes - 1 : 0, seconds);
    return 1;
}

/* the last lines */
static void log_tail(FILE *f, int want) {
    char line[1200];
    long *ends = calloc(4096, sizeof *ends);
    int count = 0;
    if (want > 4000) {
        want = 4000;
    }
    while (fgets(line, sizeof line, f)) {
        ends[count++ % 4096] = ftell(f);
    }
    const int from = count > want ? count - want : 0;
    if (fseek(f, from ? ends[(from - 1) % 4096] : 0, SEEK_SET) == 0) {
        while (fgets(line, sizeof line, f)) {
            reply("%s", line);
        }
    }
    free(ends);
}

/* the new lines, for a while (whole lines only) */
static void log_follow(FILE *f, double seconds) {
    char line[1200];
    const uint64_t t0 = now_ns();
    if (fseek(f, 0, SEEK_END) != 0) {
        return;
    }
    long at = ftell(f);
    while (now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        if (fgets(line, sizeof line, f) && strchr(line, '\n')) {
            reply("%s", line);
            at = ftell(f);
            continue;
        }
        clearerr(f); /* nothing new yet, or half a line: from the last whole one again */
        if (fseek(f, at, SEEK_SET) != 0) {
            return;
        }
        usleep(100000);
    }
}

static int cmd_log(char **a, int n, int follow) {
    FILE *f = fopen(hb_log_path(), "r");
    if (!f) {
        return fail("no log");
    }
    if (follow) {
        log_follow(f, arg(a, n, 1, 10));
    } else {
        log_tail(f, (int)arg(a, n, 1, 30));
    }
    (void)fclose(f); /* read only: nothing to lose */
    return 1;
}

/* the game window's number (tools/hb capture photographs it) */
static int cmd_window(char **a, int n) {
    (void)a;
    (void)n;
    __block long number = 0;
    __block NSRect frame = NSZeroRect;
    dispatch_sync(dispatch_get_main_queue(), ^{
        Class game = NSClassFromString(@"TOTKInputView");
        for (NSWindow *w in NSApp.windows) {
            if (game && [w.contentView isKindOfClass:game]) {
                number = w.windowNumber;
                frame = w.frame;
            }
        }
    });
    if (!number) {
        return fail("no game window yet");
    }
    reply(
        "window %ld %.0f %.0f %.0f %.0f\n",
        number,
        frame.origin.x,
        frame.origin.y,
        frame.size.width,
        frame.size.height
    );
    return 1;
}

/* upstream's input file: TOTK_INPUT_FILE, or input.txt by the layouts */
static int input_file(char *path, size_t n) {
    const char *in = hb_env("TOTK_INPUT_FILE");
    const char *c = hb_env("TOTK_CONTROLS");
    if (in && *in) {
        snprintf(path, n, "%s", in);
        return 1;
    }
    snprintf(path, n, "%s", c && *c ? c : "");
    char *slash = strrchr(path, '/');
    if (!slash) {
        return 0;
    }
    snprintf(slash + 1, n - (size_t)(slash + 1 - path), "input.txt");
    return 1;
}

/* the game picture, through upstream's input file */
static int cmd_shot(char **a, int n) {
    char path[1200];
    struct stat st;
    if (n < 2 || a[1][0] != '/') {
        return fail("shot <absolute path>");
    }
    if (!input_file(path, sizeof path)) {
        return fail("no input file");
    }
    unlink(a[1]);
    char why[128];
    FILE *f = fopen(path, "a");
    if (!f) {
        return fail("%s: %s", path, hb_error_text(errno, why, sizeof why));
    }
    const int wrote = fprintf(f, "shot %s\n", a[1]) > 0;
    if (fclose(f) != 0 || !wrote) {
        return fail("%s: not written", path);
    }
    for (int i = 0; i < 60 && stat(a[1], &st) != 0; i++) {
        usleep(100000);
    }
    if (stat(a[1], &st) != 0) {
        return fail("no picture in 6 s (a paused or hidden window draws none)");
    }
    usleep(200000);
    stat(a[1], &st);
    reply("%s (%lld bytes)\n", a[1], (long long)st.st_size);
    return 1;
}

static int cmd_help(char **a, int n) {
    (void)a;
    (void)n;
    reply(
        "read write dis find refine scan xref trace watch log follow window shot | reload[!] load unload keep start "
        "latest set value state word panel mark (see src/dev.m)\n"
    );
    return 1;
}

/* ---- the socket ---- */
static int cmd_find_new(char **a, int n) {
    return cmd_find(a, n, 0);
}

static int cmd_refine(char **a, int n) {
    return cmd_find(a, n, 1);
}

static int cmd_log_tail(char **a, int n) {
    return cmd_log(a, n, 0);
}

static int cmd_follow(char **a, int n) {
    return cmd_log(a, n, 1);
}

static const struct {
    const char *name;
    int (*run)(char **a, int n);
} TOOLS[] = {
    {"read", cmd_read},
    {"write", cmd_write},
    {"dis", cmd_dis},
    {"find", cmd_find_new},
    {"refine", cmd_refine},
    {"scan", cmd_scan},
    {"xref", cmd_xref},
    {"trace", cmd_trace},
    {"watch", cmd_watch},
    {"log", cmd_log_tail},
    {"follow", cmd_follow},
    {"window", cmd_window},
    {"shot", cmd_shot},
    {"help", cmd_help},
};

static void request(char *line) {
    line[strcspn(line, "\r\n")] = 0;
    char copy[4096];
    char *a[MAX_ARGS];
    int n = 0;
    snprintf(copy, sizeof copy, "%s", line);
    for (char *save = NULL, *w = strtok_r(copy, " ", &save); w && n < MAX_ARGS; w = strtok_r(NULL, " ", &save)) {
        a[n++] = w;
    }
    if (!n) {
        fail("empty");
        return;
    }
    if (!main_address() && !is(a[0], "help") && !is(a[0], "log")) {
        fail("no 1.4.3 main yet");
        return;
    }
    for (size_t t = 0; t < sizeof TOOLS / sizeof TOOLS[0]; t++) {
        if (is(a[0], TOOLS[t].name)) {
            if (TOOLS[t].run(a, n)) {
                reply("ok\n");
            }
            return;
        }
    }
    /* a loader command: on the command thread, its log lines the answer */
    if (!hb_run(line, out_fd)) {
        fail("the command queue is full");
        return;
    }
    reply("ok\n");
}

static void *serve(void *arg_path) {
    const char *path = arg_path;
    struct sockaddr_un addr = {.sun_family = AF_UNIX};
    const int s = socket(AF_UNIX, SOCK_STREAM, 0);
    if (strlen(path) >= sizeof addr.sun_path) {
        hb_say("dev: the socket's path is too long: %s", path);
        return NULL;
    }
    snprintf(addr.sun_path, sizeof addr.sun_path, "%s", path);
    unlink(path);
    if (s < 0 || bind(s, (struct sockaddr *)&addr, sizeof addr) != 0 || listen(s, 4) != 0) {
        char why[128];
        hb_say("dev: no socket at %s (%s)", path, hb_error_text(errno, why, sizeof why));
        return NULL;
    }
    chmod(path, 0600);
    hb_say("dev: the developer socket at %s", path);
    for (;;) {
        const int c = accept(s, NULL, NULL);
        if (c < 0) {
            continue;
        }
        int one = 1;
        setsockopt(c, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
        char line[4096];
        size_t n = 0;
        while (n < sizeof line - 1 && read(c, line + n, 1) == 1 && line[n] != '\n') {
            n++;
        }
        line[n] = 0;
        out_fd = c;
        gone = 0;
        request(line);
        out_fd = -1;
        close(c);
    }
    return NULL;
}

void dev_start(const char *socket_path) {
    pthread_t t = NULL;
    pthread_create(&t, NULL, serve, strdup(socket_path));
    pthread_detach(t);
}
