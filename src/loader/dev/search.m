/* Searching: values in writable memory, bytes and references in main's code. */

#include "loader/dev/dev_int.h"

/* ---- searching: values in writable memory, bytes and references in main's code ---- */
enum {
    MOST = 4000000,
    CHUNK = 1 << 20,
    SHOWN = 30,
};

typedef struct {
    char kind[8];      /* u8 ... f64, or str */
    uint8_t bytes[64]; /* the value as it is in memory */
    size_t size, step; /* its length, and the alignment it is searched at */
    uint64_t lo, hi;   /* the range searched */
} Want;

static uint64_t *hits;

static size_t nhits;

static Want last = {.kind = "u32"};

/* One region's places of the value, appended to found: the new count. */
static size_t scan_region(uint64_t r, uint64_t len_r, const Want *w, uint64_t *found, size_t count) {
    uint8_t *buf = malloc(CHUNK + 64);
    for (uint64_t p = r; buf && p < r + len_r && count < MOST; p += CHUNK) {
        const size_t len = (size_t)fmin((double)(r + len_r - p), CHUNK);
        if (!zn_read(p, buf, len)) {
            continue;
        }
        for (size_t k = 0; k + w->size <= len && count < MOST; k += w->step) {
            if (buf[k] == w->bytes[0] && memcmp(buf + k, w->bytes, w->size) == 0) {
                found[count++] = p + k;
            }
        }
    }
    free(buf);
    return count;
}

/* Every readable and writable region (up to 4 GiB each), clipped to the range; in a range given, every readable one
   (upstream write-protects pages it tracks, the game's data among them). */
static size_t scan_writable(const Want *w, uint64_t *found) {
    size_t count = 0;
    const int ranged = w->lo != 0 || w->hi != UINT64_MAX;
    const int rw = ranged ? VM_PROT_READ : VM_PROT_READ | VM_PROT_WRITE;
    for (uint64_t r = w->lo, len_r = 0; count < MOST && r < w->hi; r += len_r) {
        int prot = 0;
        if (!zn_region(&r, &len_r, &prot) || r >= w->hi) {
            break;
        }
        const uint64_t from = r < w->lo ? w->lo : r;
        const uint64_t to = r + len_r > w->hi ? w->hi : r + len_r;
        if ((prot & rw) == rw && len_r <= (1ULL << 32) && to > from) {
            count = scan_region(from, to - from, w, found, count);
        }
    }
    return count;
}

static size_t refine_hits(const Want *w, uint64_t *found) {
    size_t count = 0;
    for (size_t i = 0; i < nhits && count < MOST; i++) {
        uint8_t x[64] = {0};
        if (zn_read(hits[i], x, w->size) && memcmp(x, w->bytes, w->size) == 0) {
            found[count++] = hits[i];
        }
    }
    return count;
}

/* The value (of last.kind) into w: 1, or 0 when it is not one. */
static int want_value(const char *value, Want *w) {
    if (is(w->kind, "hex")) {
        uint8_t mask[64];
        char *const words[1] = {(char *)(uintptr_t)value};
        const int len = scan_pattern(words, 1, w->bytes, mask);
        w->size = len > 0 ? (size_t)len : 0;
        w->step = 1;
        return len > 0;
    }
    if (is(w->kind, "str")) {
        w->size = strnlen(value, sizeof w->bytes);
        w->step = 1;
        memcpy(w->bytes, value, w->size);
        return w->size > 0;
    }
    w->size = (size_t)type_size(w->kind);
    w->step = w->size;
    return parse_value(w->kind, value, w->bytes);
}

/* "in <from> <size>" after the value: the range (else all memory); 0 when it does not read */
static int want_range(char **a, int n, int at, Want *w) {
    uint64_t size = 0;
    w->lo = 0;
    w->hi = UINT64_MAX;
    if (at >= n) {
        return 1;
    }
    if (n < at + 3 || !is(a[at], "in") || !eval(a[at + 1], &w->lo) || !eval(a[at + 2], &size)) {
        return 0;
    }
    w->hi = w->lo + size;
    return 1;
}

static void show_hits(void) {
    char w[96];
    reply("%zu places%s\n", nhits, nhits == MOST ? " (the first ones: a narrower range finds all)" : "");
    for (size_t i = 0; i < nhits && i < SHOWN; i++) {
        reply("  %#llx %s\n", (unsigned long long)hits[i], where(hits[i], w, sizeof w));
    }
}

/* find's kind and range into w: 1, or 0 (and the answer) when they do not read */
static int find_args(char **a, int n, Want *w) {
    if (n < 3 || (!type_size(a[1]) && !is(a[1], "str") && !is(a[1], "hex")) || !want_range(a, n, 3, w)) {
        return fail("find <u8|u16|u32|i32|u64|f32|f64|str|hex> <value> [in <from> <size>]");
    }
    snprintf(w->kind, sizeof w->kind, "%s", a[1]);
    return 1;
}

/* a value's places in writable memory (in a range: readable); refine: those still holding one (of the same kind) */
int cmd_find(char **a, int n, int refine) {
    Want w = last;
    if (refine ? n < 2 : !find_args(a, n, &w)) {
        return refine ? fail("refine <value>") : 0;
    }
    if (!want_value(a[refine ? 1 : 2], &w)) {
        return fail("not a %s: %s", w.kind, a[refine ? 1 : 2]);
    }
    uint64_t *found = malloc(sizeof *found * MOST);
    if (!found) {
        return fail("no memory for the places");
    }
    const size_t count = refine ? refine_hits(&w, found) : scan_writable(&w, found);
    if (refine && !count && nhits) {
        free(found);
        reply("none holds %s now: the %zu places kept\n", a[1], nhits);
        return 1;
    }
    free(hits);
    hits = found;
    nhits = count;
    last = w;
    show_hits();
    return 1;
}

/* places [from] [n]: more of the last find's places */
int cmd_places(char **a, int n) {
    char w[96];
    const size_t from = (size_t)arg(a, n, 1, 0);
    const size_t count = (size_t)arg(a, n, 2, 100);
    for (size_t i = from; i < nhits && i < from + count; i++) {
        reply("  %#llx %s\n", (unsigned long long)hits[i], where(hits[i], w, sizeof w));
    }
    reply("%zu places in all\n", nhits);
    return 1;
}

/* bytes in main's code (instruction-aligned), ?? for any */
int cmd_scan(char **a, int n) {
    uint8_t pat[64];
    uint8_t mask[64];
    const int len = scan_pattern(a + 1, n - 1, pat, mask);
    if (len < 0) {
        return fail("not hex");
    }
    if (!len || !main_address()) {
        return fail("scan <hex bytes in memory order, ?? any>");
    }
    const uint8_t *code = (const uint8_t *)(uintptr_t)main_address();
    int found = 0;
    for (size_t at = 0; at + (size_t)len <= TEXT && found < 50; at += 4) {
        if (!scan_matches(code + at, pat, mask, (size_t)len)) {
            continue;
        }
        reply("main+%#zx\n", at);
        found++;
    }
    reply("%d found%s\n", found, found == 50 ? " (the first 50)" : "");
    return 1;
}

/* main's code reaching a target */
int cmd_xref(char **a, int n) {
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
        if (scan_branch_target(code[i], pc, &how) != t) {
            how = NULL;
        }
        if (!how && (code[i] & 0x9f000000U) == 0x90000000U) {
            how = scan_adrp_reaches(code, i, TEXT / 4, pc, t);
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
