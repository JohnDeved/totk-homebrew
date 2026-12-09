/* Traces: a temporary hook per site (the library "developer"), the first hits kept with registers. */

#include "loader/dev/dev_int.h"

/* ---- traces: a temporary hook per site (the library "developer"), the first 16 hits kept with registers and a
   backtrace ---- */
typedef struct {
    uint64_t x[31], sp, tid, ns, bt[8];
    uint8_t q[4][16];
    int nbt;
    char text[8][56]; /* what x0..x7 point at, when it is text */
} Hit;

typedef struct {
    uint64_t site;
    int used;
    int freg; /* the hits counted: only those with x<freg> == fval (-1: all) */
    uint64_t fval;
    _Atomic unsigned count;
    _Atomic uint64_t first, last;
    Hit hits[16];
    _Atomic uint64_t caller[64]; /* every hit's return address (x30 at the site), counted */
    _Atomic unsigned calls[64];
} Slot;

static Slot slots[8];

/* one more call from lr (the first 64 different callers) */
static void count_caller(Slot *s, uint64_t lr) {
    for (int i = 0; i < 64; i++) {
        uint64_t cur = atomic_load(&s->caller[i]);
        if (!cur && atomic_compare_exchange_strong(&s->caller[i], &cur, lr)) {
            cur = lr;
        }
        if (cur == lr) {
            atomic_fetch_add(&s->calls[i], 1);
            return;
        }
    }
}

static int applied;

static char applied_why[160];

/* A printable C string at a (3 characters or more, read up to its page's end), into out; 0 when there is none. */
static int text_at(uint64_t a, char *out, size_t n) {
    char buf[48] = {0};
    const size_t room = 0x1000 - (size_t)(a & 0xfff);
    const size_t len = room < sizeof buf - 1 ? room : sizeof buf - 1;
    if (a < 0x10000 || !zn_read(a, buf, len)) {
        return 0;
    }
    size_t k = 0;
    while (k < len && isprint((unsigned char)buf[k])) {
        k++;
    }
    if (k < 3 || (k < len && buf[k])) {
        return 0;
    }
    snprintf(out, n, "%.*s%s", (int)k, buf, k == len ? "..." : "");
    return 1;
}

/* The text an argument register leads to: at it, or behind it ([x], or [x+8] as sead's SafeString keeps it). */
void arg_text(uint64_t x, char *out, size_t n) {
    char s[48];
    uint64_t p[2] = {0, 0};
    out[0] = 0;
    if (text_at(x, s, sizeof s)) {
        snprintf(out, n, "\"%s\"", s);
    } else if (zn_read(x, p, sizeof p) && text_at(p[0], s, sizeof s)) {
        snprintf(out, n, "[+0] \"%s\"", s);
    } else if (text_at(p[1], s, sizeof s)) {
        snprintf(out, n, "[+8] \"%s\"", s);
    }
}

static void hit(int i, ZNContext *c) {
    Slot *s = &slots[i];
    if (s->freg >= 0 && c->x[s->freg] != s->fval) {
        return;
    }
    const unsigned k = atomic_fetch_add(&s->count, 1);
    const uint64_t now = zn_now_ns();
    count_caller(s, c->x[30]);
    if (k == 0) {
        atomic_store(&s->first, now);
    }
    atomic_store(&s->last, now);
    if (k >= 16) {
        return;
    }
    Hit *h = &s->hits[k];
    memcpy(h->x, c->x, sizeof h->x);
    for (int r = 0; r < 8; r++) {
        arg_text(c->x[r], h->text[r], sizeof h->text[r]);
    }
    h->sp = c->sp;
    memcpy(h->q, c->q, sizeof h->q);
    pthread_threadid_np(NULL, &h->tid);
    h->ns = now;
    uint64_t fp = c->x[29];
    h->nbt = 0;
    /* the frame pointers' chain: each frame's return address */
    while (h->nbt < 8 && fp) {
        uint64_t fr[2];
        if (!zn_read(fp, fr, 16)) {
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
static void trace0(ZNContext *c) {
    hit(0, c);
}

static void trace1(ZNContext *c) {
    hit(1, c);
}

static void trace2(ZNContext *c) {
    hit(2, c);
}

static void trace3(ZNContext *c) {
    hit(3, c);
}

static void trace4(ZNContext *c) {
    hit(4, c);
}

static void trace5(ZNContext *c) {
    hit(5, c);
}

static void trace6(ZNContext *c) {
    hit(6, c);
}

static void trace7(ZNContext *c) {
    hit(7, c);
}

static void (*const TRACE_FN[8])(ZNContext *) = {trace0, trace1, trace2, trace3, trace4, trace5, trace6, trace7};

void dev_apply(void) {
    uint64_t sites[8];
    void (*fns[8])(ZNContext *);
    int n = 0;
    for (int i = 0; i < 8; i++) {
        if (slots[i].used) {
            sites[n] = slots[i].site;
            fns[n++] = TRACE_FN[i];
        }
    }
    applied = zn_dev_hooks(n, sites, fns, applied_why, sizeof applied_why);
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
    for (int r = 0; r < 8; r++) {
        if (h->text[r][0]) {
            reply("  x%d %s\n", r, h->text[r]);
        }
    }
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

/* the slots taken back before their hooks went in */
static int release_slots(const int *taken, int k) {
    for (int j = 0; j < k; j++) {
        slots[taken[j]].used = 0;
    }
    return -1;
}

/* The sites in "a,b,c" (each in main's code) into free slots: how many, or -1 (and the answer) when one is not. */
static int arm_sites(const char *list, int *taken) {
    char copy[512];
    char *save = NULL;
    int k = 0;
    snprintf(copy, sizeof copy, "%s", list);
    for (char *e = strtok_r(copy, ",", &save); e; e = strtok_r(NULL, ",", &save)) {
        uint64_t at = 0;
        int i = 0;
        if (!eval(e, &at) || !main_address() || at < main_address() || at >= main_address() + TEXT || at % 4) {
            return fail("not in main's code: %s", e) + release_slots(taken, k);
        }
        while (i < 8 && slots[i].used) {
            i++;
        }
        if (i == 8) {
            return fail("eight traces already") + release_slots(taken, k);
        }
        memset(&slots[i], 0, sizeof slots[i]);
        slots[i].site = at - main_address();
        slots[i].freg = -1;
        slots[i].used = 1;
        taken[k++] = i;
    }
    return k;
}

static void disarm(const int *taken, int k) {
    for (int j = 0; j < k; j++) {
        slots[taken[j]].used = 0;
    }
    zn_run("dev-hooks", -1); /* the sites are the game's own again */
}

/* until each site has its hits, or the time is up */
static void wait_hits(const int *taken, int k, unsigned want, double seconds) {
    const uint64_t t0 = zn_now_ns();
    for (int all = 0; !all && zn_now_ns() - t0 < (uint64_t)(seconds * 1e9) && !gone; usleep(20000)) {
        all = 1;
        for (int j = 0; j < k; j++) {
            all &= atomic_load(&slots[taken[j]].count) >= want;
        }
    }
}

static void report_site(const Slot *s) {
    char w[96];
    const uint64_t at = main_address() + s->site;
    const unsigned count = atomic_load(&s->count);
    const double span = (double)(atomic_load(&s->last) - atomic_load(&s->first)) / 1e9;
    if (count > 1 && span > 0) {
        reply("%s: %u hits in %.2f s (%.0f a second)\n", where(at, w, sizeof w), count, span, (count - 1) / span);
    } else {
        reply("%s: %u hits\n", where(at, w, sizeof w), count);
    }
    for (unsigned h = 0; h < count && h < 16; h++) {
        print_hit(s, h);
    }
    for (int i = 0; i < 64 && atomic_load(&s->caller[i]); i++) {
        reply("  caller %s: %u\n", where(atomic_load(&s->caller[i]), w, sizeof w), atomic_load(&s->calls[i]));
    }
}

/* "x3=<expr>" as the last argument: every site counts only the hits with that register's value */
static void trace_filter(char **a, int n, const int *taken, int k) {
    uint64_t v = 0;
    char *end = NULL;
    const long r = n > 2 && a[n - 1][0] == 'x' ? strtol(a[n - 1] + 1, &end, 10) : -1;
    if (r < 0 || r > 30 || !end || *end != '=' || !eval(end + 1, &v)) {
        return;
    }
    for (int j = 0; j < k; j++) {
        slots[taken[j]].fval = v;
        slots[taken[j]].freg = (int)r;
    }
}

/* trace <site[,site...]> [hits] [seconds] [x<n>=<value>]: temporary hooks, each site's first hits (those with the
   register's value) with registers and backtraces */
int cmd_trace(char **a, int n) {
    int taken[8] = {0};
    if (n < 2) {
        return fail("trace <expr in main's code>[,<expr>...] [hits] [seconds] [x<n>=<value>]");
    }
    const int k = arm_sites(a[1], taken);
    if (k <= 0) {
        return k == 0 ? fail("trace <expr in main's code>[,<expr>...] [hits] [seconds] [x<n>=<value>]") : 0;
    }
    trace_filter(a, n, taken, k);
    zn_run("dev-hooks", -1);
    if (!applied) {
        disarm(taken, k);
        return fail("%s", applied_why);
    }
    wait_hits(taken, k, (unsigned)arg(a, n, 2, 5), arg(a, n, 3, 5));
    disarm(taken, k);
    for (int j = 0; j < k; j++) {
        report_site(&slots[taken[j]]);
    }
    return 1;
}
