/* The developer's interface: a Unix socket (<data>/homebrew/dev.sock, mode 0600; tools/hb is its client) answering one
   request line per connection, then "ok" or "error: ...". Loader commands (reload, load, unload, keep, start, latest,
   set, value, state, word, panel, menu, mark, a mod's own) run on the command thread with their log lines as the
   answer. The tools here run on the socket's thread:
     read <expr> [n] [hex|u8|u16|u32|u64|i32|f32|f64|ptr|str]   write <expr> <type> <value>...   dis <expr> [n]
     find <u32|u64|f32|f64> <value> / refine <value>   scan <hex bytes, ?? any>   xref <expr>
     trace <expr> [hits] [seconds]   watch <expr> <type> [seconds] [hz]   log [n] / follow [seconds]   window   shot
   <path> An expression: numbers, main, an upstream export, sw:<switch>, value:<key>, + / -, [x] the 8 bytes at x. */
#include "loader.h"
#import <AppKit/AppKit.h>
#include <ctype.h>
#include <dlfcn.h>
#include <errno.h>
#include <libgen.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>

enum { TEXT = 0x2bbc000, IMAGE = 0x44f4000 };
static int out_fd = -1, gone;
static void reply(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
static void reply(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    if (vdprintf(out_fd, fmt, ap) < 0) gone = 1;
    va_end(ap);
}
static uint64_t now_ns(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (uint64_t)t.tv_sec * 1000000000ull + (uint64_t)t.tv_nsec;
}
static uint64_t M(void) { return (uint64_t)(uintptr_t)hb_main(); }
static const char *where(uint64_t a, char *buf,
                         size_t n) { /* main+off, an upstream symbol, an image and offset, or the number */
    Dl_info d = {0};
    const int known = !(M() && a >= M() && a < M() + IMAGE) && dladdr((const void *)(uintptr_t)a, &d);
    if (M() && a >= M() && a < M() + IMAGE)
        snprintf(buf, n, "main+%#llx", (unsigned long long)(a - M()));
    else if (known && d.dli_sname)
        snprintf(buf, n, "%s+%#llx", d.dli_sname, (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_saddr));
    else if (known && d.dli_fname)
        snprintf(buf, n, "%s+%#llx", basename((char *)d.dli_fname),
                 (unsigned long long)(a - (uint64_t)(uintptr_t)d.dli_fbase));
    else
        snprintf(buf, n, "%#llx", (unsigned long long)a);
    return buf;
}

/* ---- expressions ---- */
static const char *ep;
static int eok;
static uint64_t expr(void);
static uint64_t term(void) {
    while (*ep == ' ') ep++;
    if (*ep == '[') {
        ep++;
        const uint64_t a = expr();
        uint64_t v = 0;
        if (*ep == ']')
            ep++;
        else
            eok = 0;
        if (!hb_read(a, &v, 8)) eok = 0;
        return v;
    }
    if (isdigit((unsigned char)*ep)) return strtoull(ep, (char **)&ep, 0);
    char name[96];
    int n = 0;
    while ((isalnum((unsigned char)*ep) || strchr("_:.", *ep)) && *ep && n < 95) name[n++] = *ep++;
    name[n] = 0;
    if (!n) {
        eok = 0;
        return 0;
    }
    if (!strcmp(name, "main")) return M();
    if (!strncmp(name, "sw:", 3)) {
        const uint32_t *p = hb_sw_slot(name + 3);
        if (!p) eok = 0;
        return (uint64_t)(uintptr_t)p;
    }
    if (!strncmp(name, "value:", 6)) {
        const double *p = hb_value_slot(name + 6);
        if (!p) eok = 0;
        return (uint64_t)(uintptr_t)p;
    }
    const void *s = dlsym(RTLD_DEFAULT, name);
    if (!s) eok = 0;
    return (uint64_t)(uintptr_t)s;
}
static uint64_t expr(void) {
    uint64_t v = term();
    for (;;) {
        while (*ep == ' ') ep++;
        if (*ep == '+') {
            ep++;
            v += term();
        } else if (*ep == '-') {
            ep++;
            v -= term();
        } else
            return v;
    }
}
static int eval(const char *s, uint64_t *out) {
    ep = s;
    eok = 1;
    *out = expr();
    return eok && !*ep;
}

/* ---- typed values ---- */
static int type_size(const char *t) {
    return !strcmp(t, "u8")                                              ? 1
           : !strcmp(t, "u16")                                           ? 2
           : !strcmp(t, "u32") || !strcmp(t, "i32") || !strcmp(t, "f32") ? 4
           : !strcmp(t, "u64") || !strcmp(t, "f64") || !strcmp(t, "ptr") ? 8
                                                                         : 0;
}
static void format(const char *t, const uint8_t *b, char *out, size_t n) {
    uint64_t u = 0;
    memcpy(&u, b, (size_t)type_size(t));
    char w[96];
    if (!strcmp(t, "f32")) {
        float f;
        memcpy(&f, b, 4);
        snprintf(out, n, "%g", f);
    } else if (!strcmp(t, "f64")) {
        double f;
        memcpy(&f, b, 8);
        snprintf(out, n, "%g", f);
    } else if (!strcmp(t, "i32"))
        snprintf(out, n, "%d", (int32_t)u);
    else if (!strcmp(t, "ptr"))
        snprintf(out, n, "%#llx %s", (unsigned long long)u, u ? where(u, w, sizeof w) : "");
    else
        snprintf(out, n, "%#llx (%llu)", (unsigned long long)u, (unsigned long long)u);
}
static int parse_value(const char *t, const char *s, uint8_t *b) {
    char *end;
    if (!strcmp(t, "f32")) {
        const float f = strtof(s, &end);
        memcpy(b, &f, 4);
        return *end == 0;
    }
    if (!strcmp(t, "f64")) {
        const double f = strtod(s, &end);
        memcpy(b, &f, 8);
        return *end == 0;
    }
    const uint64_t u = strtoull(s, &end, 0);
    memcpy(b, &u, (size_t)type_size(t));
    return *end == 0 && type_size(t) > 0;
}

/* ---- memory ---- */
static int cmd_read(char **a, int n) {
    uint64_t at;
    if (n < 2 || !eval(a[1], &at)) {
        reply("error: no such address: %s\n", n > 1 ? a[1] : "");
        return 0;
    }
    const char *t = n > 3 ? a[3] : "hex";
    int count = n > 2 ? atoi(a[2]) : 0;
    char w[96], v[160];
    if (!strcmp(t, "hex") || !strcmp(t, "str")) {
        if (count <= 0) count = !strcmp(t, "str") ? 256 : 64;
        if (count > 4096) count = 4096;
        uint8_t *buf = calloc(1, (size_t)count + 1);
        if (!hb_read(at, buf, (size_t)count)) {
            free(buf);
            reply("error: %#llx is not readable\n", (unsigned long long)at);
            return 0;
        }
        if (!strcmp(t, "str")) {
            reply("%s: \"", where(at, w, sizeof w));
            for (int i = 0; i < count && buf[i]; i++) reply(isprint(buf[i]) ? "%c" : "\\x%02x", buf[i]);
            reply("\"\n");
        } else
            for (int i = 0; i < count; i += 16) {
                char line[128] = "";
                for (int k = i; k < i + 16 && k < count; k++)
                    snprintf(line + strlen(line), sizeof line - strlen(line), "%02x%s", buf[k], k % 4 == 3 ? " " : "");
                reply("%-24s %s\n", where(at + (uint64_t)i, w, sizeof w), line);
            }
        free(buf);
        return 1;
    }
    const int size = type_size(t);
    if (!size) {
        reply("error: no type %s\n", t);
        return 0;
    }
    if (count <= 0) count = 1;
    for (int i = 0; i < count && i < 512; i++) {
        uint8_t b[8];
        if (!hb_read(at + (uint64_t)(i * size), b, (size_t)size)) {
            reply("error: %#llx is not readable\n", (unsigned long long)(at + (uint64_t)(i * size)));
            return 0;
        }
        format(t, b, v, sizeof v);
        reply("%-24s %s\n", where(at + (uint64_t)(i * size), w, sizeof w), v);
    }
    return 1;
}
static int
cmd_write(char **a,
          int n) { /* data only: the game's code changes through a mod (its original kept, taken back on unload) */
    uint64_t at, r, size;
    int prot;
    const int bytes = n > 2 ? type_size(a[2]) : 0;
    if (n < 4 || !eval(a[1], &at) || !bytes) {
        reply("error: write <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> <value>...\n");
        return 0;
    }
    if (M() && at < M() + TEXT && at + (uint64_t)(bytes * (n - 3)) > M()) {
        reply("error: main's code: write it with a mod\n");
        return 0;
    }
    r = at;
    if (!hb_region(&r, &size, &prot) || r > at || !(prot & VM_PROT_WRITE)) {
        reply("error: %#llx is not writable memory\n", (unsigned long long)at);
        return 0;
    }
    for (int i = 3; i < n; i++) {
        uint8_t b[8];
        if (!parse_value(a[2], a[i], b)) {
            reply("error: not a %s: %s\n", a[2], a[i]);
            return 0;
        }
        if (mach_vm_write(mach_task_self(), at + (uint64_t)((i - 3) * bytes), (vm_offset_t)b,
                          (mach_msg_type_number_t)bytes)) {
            reply("error: the write failed\n");
            return 0;
        }
    }
    char count[16];
    snprintf(count, sizeof count, "%d", n - 3);
    char *again[4] = {"read", a[1], count, a[2]};
    cmd_read(again, 4);
    return 1; /* what is there now */
}
static int cmd_dis(char **a,
                   int n) { /* the live words; tools/hb prints the instructions (vma: main offsets inside main) */
    uint64_t at;
    if (n < 2 || !eval(a[1], &at)) {
        reply("error: no such address\n");
        return 0;
    }
    int count = n > 2 ? atoi(a[2]) : 16;
    if (count <= 0 || count > 2048) count = 16;
    const int in_main = M() && at >= M() && at < M() + IMAGE;
    char w[96];
    reply("base %#llx %s\n", (unsigned long long)(in_main ? at - M() : at), where(at, w, sizeof w));
    for (int i = 0; i < count; i++) {
        uint32_t x;
        if (!hb_read(at + 4ull * (uint64_t)i, &x, 4)) break;
        reply("%#llx %08x\n", (unsigned long long)(in_main ? at - M() : at) + 4ull * (uint64_t)i, x);
    }
    return 1;
}
static uint64_t *hits;
static size_t nhits;
static char kind[8] = "u32";
static int cmd_find(char **a, int n, int refine) { /* a value's places in writable memory */
    if (!refine) {
        if (n < 3 || !type_size(a[1])) {
            reply("error: find <u32|u64|f32|f64> <value>\n");
            return 0;
        }
        snprintf(kind, sizeof kind, "%s", a[1]);
    }
    const char *vs = refine ? (n > 1 ? a[1] : "") : a[2];
    uint8_t want[8];
    const int size = type_size(kind);
    char w[96];
    if (!parse_value(kind, vs, want)) {
        reply("error: not a %s: %s\n", kind, vs);
        return 0;
    }
    uint64_t *next = malloc(sizeof *next * 100000);
    size_t count = 0;
    uint8_t *buf = malloc(1 << 20);
    if (refine) {
        for (size_t i = 0; i < nhits && count < 100000; i++) {
            uint8_t x[8];
            if (hb_read(hits[i], x, (size_t)size) && !memcmp(x, want, (size_t)size)) next[count++] = hits[i];
        }
    } else
        for (uint64_t r = 0, size_r;; r += size_r) {
            int prot;
            if (!hb_region(&r, &size_r, &prot)) break;
            if ((prot & (VM_PROT_READ | VM_PROT_WRITE)) != (VM_PROT_READ | VM_PROT_WRITE) || size_r > (1ull << 32))
                continue;
            for (uint64_t p = r; p < r + size_r && count < 100000; p += 1 << 20) {
                const size_t len = r + size_r - p < (1 << 20) ? (size_t)(r + size_r - p) : (1 << 20);
                if (hb_read(p, buf, len))
                    for (size_t k = 0; k + (size_t)size <= len && count < 100000; k += (size_t)size)
                        if (!memcmp(buf + k, want, (size_t)size)) next[count++] = p + k;
            }
        }
    free(buf);
    free(hits);
    hits = next;
    nhits = count;
    reply("%zu places\n", count);
    for (size_t i = 0; i < count && i < 30; i++)
        reply("  %#llx %s\n", (unsigned long long)hits[i], where(hits[i], w, sizeof w));
    return 1;
}
static int cmd_scan(char **a, int n) { /* bytes in main's code (instruction-aligned), ?? for any */
    uint8_t pat[64], mask[64];
    int len = 0;
    char hex[512] = "";
    for (int i = 1; i < n; i++) strlcat(hex, a[i], sizeof hex);
    for (const char *p = hex; p[0] && p[1] && len < 64; p += 2, len++) {
        if (p[0] == '?') {
            mask[len] = 0;
            pat[len] = 0;
            continue;
        }
        char b[3] = {p[0], p[1], 0};
        char *end;
        pat[len] = (uint8_t)strtoul(b, &end, 16);
        mask[len] = 0xff;
        if (*end) {
            reply("error: not hex: %s\n", b);
            return 0;
        }
    }
    if (!len || !M()) {
        reply("error: scan <hex bytes, ?? any>\n");
        return 0;
    }
    const uint8_t *code = (const uint8_t *)(uintptr_t)M();
    int found = 0;
    for (size_t at = 0; at + (size_t)len <= TEXT && found < 50; at += 4) {
        int k = 0;
        while (k < len && (code[at + k] & mask[k]) == pat[k]) k++;
        if (k == len) {
            reply("main+%#zx\n", at);
            found++;
        }
    }
    reply("%d found%s\n", found, found == 50 ? " (the first 50)" : "");
    return 1;
}
static int cmd_xref(char **a, int n) { /* main's code reaching a target: branches, adrp with add / a load or store */
    uint64_t t;
    if (n < 2 || !eval(a[1], &t) || !M()) {
        reply("error: xref <expr>\n");
        return 0;
    }
    const uint32_t *code = (const uint32_t *)(uintptr_t)M();
    int found = 0;
    char w[96];
    for (size_t i = 0; i < TEXT / 4 && found < 100; i++) {
        const uint32_t x = code[i];
        const uint64_t pc = M() + 4 * i;
        const char *kind_ = NULL;
        if ((x & 0x7c000000u) == 0x14000000u && pc + (uint64_t)((int64_t)((uint64_t)x << 38) >> 36) == t)
            kind_ = x >> 31 ? "bl" : "b";
        else if ((x & 0xff000010u) == 0x54000000u || (x & 0x7e000000u) == 0x34000000u) {
            if (pc + (uint64_t)((int64_t)((uint64_t)((x >> 5) & 0x7ffff) << 45) >> 43) == t)
                kind_ = "branch (cond / cbz)";
        } else if ((x & 0x9f000000u) ==
                   0x90000000u) { /* adrp: the page, then an add or a load / store on that register */
            const int64_t imm = (int64_t)((((uint64_t)((x >> 5) & 0x7ffff) << 2) | ((x >> 29) & 3)) << 43) >> 31;
            const uint64_t page = (pc & ~0xfffull) + (uint64_t)imm;
            const unsigned rd = x & 31;
            for (size_t k = i + 1; k < i + 6 && k < TEXT / 4 && !kind_; k++) {
                const uint32_t y = code[k];
                if ((y & 0xff800000u) == 0x91000000u && ((y >> 5) & 31) == rd &&
                    page + (((y >> 10) & 0xfff) << ((y >> 22) & 1 ? 12 : 0)) == t)
                    kind_ = "adrp+add";
                else if ((y & 0x3b000000u) == 0x39000000u && ((y >> 5) & 31) == rd) {
                    const unsigned size = y >> 30, v = (y >> 26) & 1, opc = (y >> 22) & 3,
                                   scale = v && size == 0 && opc >= 2 ? 16 : 1u << size;
                    if (page + ((y >> 10) & 0xfff) * scale == t) kind_ = "adrp+load/store";
                }
            }
        }
        if (kind_) {
            reply("main+%#zx %s\n", 4 * i, kind_);
            found++;
        }
    }
    reply("%d found for %s\n", found, where(t, w, sizeof w));
    return 1;
}

/* ---- traces: a temporary hook per site (the library "developer"), the first 16 hits kept with registers and a
 * backtrace ---- */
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
    if (k == 0) atomic_store(&s->first, now);
    atomic_store(&s->last, now);
    if (k >= 16) return;
    Hit *h = &s->hits[k];
    memcpy(h->x, c->x, sizeof h->x);
    h->sp = c->sp;
    memcpy(h->q, c->q, sizeof h->q);
    pthread_threadid_np(NULL, &h->tid);
    h->ns = now;
    uint64_t fp = c->x[29];
    h->nbt = 0;
    while (h->nbt < 8 && fp) {
        uint64_t fr[2];
        if (!hb_read(fp, fr, 16)) break;
        h->bt[h->nbt++] = fr[1];
        if (fr[0] <= fp) break;
        fp = fr[0];
    }
}
/* one entry per trace slot: a hook's function gets the registers, not which site it is */
static void trace0(HBContext *c) { hit(0, c); }
static void trace1(HBContext *c) { hit(1, c); }
static void trace2(HBContext *c) { hit(2, c); }
static void trace3(HBContext *c) { hit(3, c); }
static void trace4(HBContext *c) { hit(4, c); }
static void trace5(HBContext *c) { hit(5, c); }
static void trace6(HBContext *c) { hit(6, c); }
static void trace7(HBContext *c) { hit(7, c); }
static void (*const trace_fn[8])(HBContext *) = {trace0, trace1, trace2, trace3, trace4, trace5, trace6, trace7};
void dev_apply(void) {
    uint64_t sites[8];
    void (*fns[8])(HBContext *);
    int n = 0;
    for (int i = 0; i < 8; i++)
        if (slots[i].used) {
            sites[n] = slots[i].site;
            fns[n++] = trace_fn[i];
        }
    applied = hb_dev_hooks(n, sites, fns, applied_why, sizeof applied_why);
}
static int cmd_trace(char **a, int n) {
    uint64_t at;
    if (n < 2 || !eval(a[1], &at) || !M() || at < M() || at >= M() + TEXT || at % 4) {
        reply("error: trace <expr in main's code> [hits] [seconds]\n");
        return 0;
    }
    const int want = n > 2 && atoi(a[2]) > 0 ? atoi(a[2]) : 5;
    const double seconds = n > 3 && atof(a[3]) > 0 ? atof(a[3]) : 5;
    char w[96], w2[96];
    int i = 0;
    while (i < 8 && slots[i].used) i++;
    if (i == 8) {
        reply("error: eight traces already\n");
        return 0;
    }
    Slot *s = &slots[i];
    memset(s, 0, sizeof *s);
    s->site = at - M();
    s->used = 1;
    hb_run("dev-hooks", -1);
    if (!applied) {
        s->used = 0;
        hb_run("dev-hooks", -1);
        reply("error: %s\n", applied_why);
        return 0;
    }
    const uint64_t t0 = now_ns();
    while (atomic_load(&s->count) < (unsigned)want && now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) usleep(20000);
    s->used = 0;
    hb_run("dev-hooks", -1); /* the site is the game's own again */
    const unsigned count = atomic_load(&s->count);
    const double span = (double)(atomic_load(&s->last) - atomic_load(&s->first)) / 1e9;
    if (count > 1 && span > 0)
        reply("%s: %u hits in %.2f s (%.0f a second)\n", where(at, w, sizeof w), count, span, (count - 1) / span);
    else
        reply("%s: %u hits\n", where(at, w, sizeof w), count);
    for (unsigned k = 0; k < count && k < 16; k++) {
        const Hit *h = &s->hits[k];
        reply("hit %u, thread %llu, +%.3f s, lr %s\n", k + 1, (unsigned long long)h->tid,
              (double)(h->ns - atomic_load(&s->first)) / 1e9, where(h->x[30], w, sizeof w));
        for (int r = 0; r < 31; r += 4) {
            char line[256] = "";
            for (int j = r; j < r + 4 && j < 31; j++)
                snprintf(line + strlen(line), sizeof line - strlen(line), " x%-2d %016llx", j,
                         (unsigned long long)h->x[j]);
            reply(" %s\n", line);
        }
        reply("  sp %016llx\n", (unsigned long long)h->sp);
        for (int q = 0; q < 4; q++) {
            float f[4];
            double d;
            memcpy(f, h->q[q], 16);
            memcpy(&d, h->q[q], 8);
            reply("  q%d f32 %g %g %g %g | f64 %g\n", q, f[0], f[1], f[2], f[3], d);
        }
        reply("  bt");
        for (int b = 0; b < h->nbt; b++) reply(" %s", where(h->bt[b], w2, sizeof w2));
        reply("\n");
    }
    return 1;
}

/* ---- watch, log, window, shot ---- */
static int cmd_watch(char **a, int n) {
    uint64_t at;
    const int size = n > 2 ? type_size(a[2]) : 0;
    if (n < 3 || !size || !eval(a[1], &at)) {
        reply("error: watch <expr> <u8|u16|u32|u64|i32|f32|f64|ptr> [seconds] [hz]\n");
        return 0;
    }
    const double seconds = n > 3 && atof(a[3]) > 0 ? atof(a[3]) : 10, hz = n > 4 && atof(a[4]) > 0 ? atof(a[4]) : 30;
    const uint64_t t0 = now_ns();
    char prev[160] = "", cur[160], w[96];
    int changes = 0;
    while (now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
        uint8_t b[8];
        if (!eval(a[1], &at) || !hb_read(at, b, (size_t)size))
            snprintf(cur, sizeof cur, "(not readable)");
        else
            format(a[2], b, cur, sizeof cur);
        if (strcmp(cur, prev)) {
            reply("+%.3f s %s %s\n", (double)(now_ns() - t0) / 1e9, where(at, w, sizeof w), cur);
            snprintf(prev, sizeof prev, "%s", cur);
            changes++;
        }
        usleep((useconds_t)(1e6 / hz));
    }
    reply("%d changes in %.0f s\n", changes - 1 > 0 ? changes - 1 : 0, seconds);
    return 1;
}
static int cmd_log(char **a, int n, int follow) {
    FILE *f = fopen(hb_log_path(), "r");
    if (!f) {
        reply("error: no log\n");
        return 0;
    }
    char line[1200];
    long *ends = calloc(4096, sizeof *ends);
    int count = 0;
    if (!follow) {
        const int want = n > 1 && atoi(a[1]) > 0 ? atoi(a[1]) : 30;
        while (fgets(line, sizeof line, f)) ends[count++ % 4096] = ftell(f);
        const int from = count > want ? count - want : 0;
        fseek(f, from ? ends[(from - 1) % 4096] : 0, SEEK_SET);
        while (fgets(line, sizeof line, f)) reply("%s", line);
    } else {
        const double seconds = n > 1 && atof(a[1]) > 0 ? atof(a[1]) : 10;
        const uint64_t t0 = now_ns();
        fseek(f, 0, SEEK_END);
        while (now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone) {
            if (fgets(line, sizeof line, f))
                reply("%s", line);
            else {
                clearerr(f);
                usleep(100000);
            }
        }
    }
    free(ends);
    fclose(f);
    return 1;
}
static int
cmd_window(void) { /* the game window's number (tools/hb capture photographs it, the panel and the notes with it) */
    __block long number = 0;
    __block NSRect frame = NSZeroRect;
    dispatch_sync(dispatch_get_main_queue(), ^{
        Class game = NSClassFromString(@"TOTKInputView");
        for (NSWindow *w in NSApp.windows)
            if (game && [w.contentView isKindOfClass:game]) {
                number = w.windowNumber;
                frame = w.frame;
            }
    });
    if (!number) {
        reply("error: no game window yet\n");
        return 0;
    }
    reply("window %ld %.0f %.0f %.0f %.0f\n", number, frame.origin.x, frame.origin.y, frame.size.width,
          frame.size.height);
    return 1;
}
static int cmd_shot(char **a, int n) { /* the game picture, through upstream's input file */
    if (n < 2 || a[1][0] != '/') {
        reply("error: shot <absolute path>\n");
        return 0;
    }
    const char *in = getenv("TOTK_INPUT_FILE"), *c = getenv("TOTK_CONTROLS");
    char path[1200];
    if (in && *in)
        snprintf(path, sizeof path, "%s", in);
    else {
        snprintf(path, sizeof path, "%s", c && *c ? c : "");
        char *slash = strrchr(path, '/');
        if (!slash) {
            reply("error: no input file\n");
            return 0;
        }
        snprintf(slash + 1, sizeof path - (size_t)(slash + 1 - path), "input.txt");
    }
    unlink(a[1]);
    FILE *f = fopen(path, "a");
    if (!f) {
        reply("error: %s: %s\n", path, strerror(errno));
        return 0;
    }
    fprintf(f, "shot %s\n", a[1]);
    fclose(f);
    struct stat st;
    for (int i = 0; i < 60 && stat(a[1], &st); i++) usleep(100000);
    if (stat(a[1], &st)) {
        reply("error: no picture in 6 s (a paused or hidden window draws none)\n");
        return 0;
    }
    usleep(200000);
    stat(a[1], &st);
    reply("%s (%lld bytes)\n", a[1], (long long)st.st_size);
    return 1;
}

/* ---- the socket ---- */
static void request(char *line) {
    line[strcspn(line, "\r\n")] = 0;
    char copy[4096];
    snprintf(copy, sizeof copy, "%s", line);
    char *a[24];
    int n = 0;
    for (char *save = NULL, *w = strtok_r(copy, " ", &save); w && n < 24; w = strtok_r(NULL, " ", &save)) a[n++] = w;
    if (!n) {
        reply("error: empty\n");
        return;
    }
    if (!M() && strcmp(a[0], "help") && strcmp(a[0], "log")) {
        reply("error: no 1.4.3 main yet\n");
        return;
    }
    int ok = 1;
    if (!strcmp(a[0], "read"))
        ok = cmd_read(a, n);
    else if (!strcmp(a[0], "write"))
        ok = cmd_write(a, n);
    else if (!strcmp(a[0], "dis"))
        ok = cmd_dis(a, n);
    else if (!strcmp(a[0], "find"))
        ok = cmd_find(a, n, 0);
    else if (!strcmp(a[0], "refine"))
        ok = cmd_find(a, n, 1);
    else if (!strcmp(a[0], "scan"))
        ok = cmd_scan(a, n);
    else if (!strcmp(a[0], "xref"))
        ok = cmd_xref(a, n);
    else if (!strcmp(a[0], "trace"))
        ok = cmd_trace(a, n);
    else if (!strcmp(a[0], "watch"))
        ok = cmd_watch(a, n);
    else if (!strcmp(a[0], "log"))
        ok = cmd_log(a, n, 0);
    else if (!strcmp(a[0], "follow"))
        ok = cmd_log(a, n, 1);
    else if (!strcmp(a[0], "window"))
        ok = cmd_window();
    else if (!strcmp(a[0], "shot"))
        ok = cmd_shot(a, n);
    else if (!strcmp(a[0], "help"))
        reply("read write dis find refine scan xref trace watch log follow window shot | reload[!] load unload keep "
              "start latest set value state word panel menu mark (see src/dev.m)\n");
    else if (!hb_run(line, out_fd)) {
        reply("error: the command queue is full\n");
        return;
    }
    if (ok) reply("ok\n");
}
static void *serve(void *arg) {
    const char *path = arg;
    struct sockaddr_un addr = {.sun_family = AF_UNIX};
    const int s = socket(AF_UNIX, SOCK_STREAM, 0);
    if (strlen(path) >= sizeof addr.sun_path) {
        hb_say("dev: the socket's path is too long: %s", path);
        return NULL;
    }
    snprintf(addr.sun_path, sizeof addr.sun_path, "%s", path);
    unlink(path);
    if (s < 0 || bind(s, (struct sockaddr *)&addr, sizeof addr) || listen(s, 4)) {
        hb_say("dev: no socket at %s (%s)", path, strerror(errno));
        return NULL;
    }
    chmod(path, 0600);
    hb_say("dev: the developer socket at %s", path);
    for (;;) {
        const int c = accept(s, NULL, NULL);
        if (c < 0) continue;
        int one = 1;
        setsockopt(c, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
        char line[4096];
        size_t n = 0;
        while (n < sizeof line - 1 && read(c, line + n, 1) == 1 && line[n] != '\n') n++;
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
    pthread_t t;
    pthread_create(&t, NULL, serve, strdup(socket_path));
    pthread_detach(t);
}
