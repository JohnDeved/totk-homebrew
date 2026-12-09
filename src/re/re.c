/* hb-re: the game's main without the game (tools/hb's static commands; build/hb-re). main.patched.bin's offsets are
   main's. A target is main+0x..., a name from tools/names.txt, or else a string (each of its copies in main).
     hb-re <main.patched.bin> <names.txt> strings <regex> [most]   strings matching an extended regex
     hb-re ... xref <target>      code reaching it (branches, adrp + add / load / store, each with its function) and
                                  the 8-byte pointers to it in data (vtables, tables)
     hb-re ... callers <target>   bl / b to it, each with its function
     hb-re ... func <target>      the function holding it: bounds, callers, the calls and strings in it
     hb-re ... scan <hex ...>     bytes in the code (?? any)
     hb-re ... funcs <profile>    a profile (tools/hb profile's lines) by function, the busiest first
     hb-re ... diff <a> <b>       two profiles by function, those most more in b first
   A function here runs from a bl target to the next one: exact for called functions, a guess for the rest (those
   only reached through a pointer); hb decomp has Ghidra's view. */
#include "hook/scan.h"

#include <ctype.h>
#include <fcntl.h>
#include <regex.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

enum {
    TEXT = 0x2bbc000, /* main's code ends here; read-only data and data follow */
    MOST_HITS = 200,
    MIN_STRING = 4,
    MAX_NAMES = 8192,
    DT_PLTRELSZ = 2,
    DT_STRTAB = 5,
    DT_SYMTAB = 6,
    DT_JMPREL = 23,
};

typedef struct {
    uint64_t at;
    char name[64];
} Name;

typedef struct {
    const uint8_t *bytes;
    size_t size;
    const uint32_t *code;
    size_t nwords;
    uint64_t *starts; /* the bl targets, sorted: the functions' starts */
    size_t nstarts;
    Name names[MAX_NAMES];
    size_t nnames;
} Main;

static Main m;

/* ---- main and its names ---- */
static int open_main(const char *path) {
    const int fd = open(path, O_RDONLY | O_CLOEXEC);
    struct stat st;
    if (fd < 0 || fstat(fd, &st) != 0 || (size_t)st.st_size < TEXT) {
        (void)fprintf(stderr, "hb-re: cannot read %s\n", path);
        return 0;
    }
    void *p = mmap(NULL, (size_t)st.st_size, PROT_READ, MAP_PRIVATE, fd, 0);
    (void)close(fd);
    if (p == MAP_FAILED) {
        return 0;
    }
    m.bytes = p;
    m.size = (size_t)st.st_size;
    m.code = p;
    m.nwords = TEXT / 4;
    return 1;
}

static int by_address(const void *a, const void *b) {
    const uint64_t x = *(const uint64_t *)a;
    const uint64_t y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

/* every bl target in the code, sorted and unique */
static void find_starts(void) {
    m.starts = malloc(sizeof *m.starts * (m.nwords / 8));
    size_t n = 0;
    for (size_t i = 0; i < m.nwords && m.starts && n < m.nwords / 8; i++) {
        const char *kind = NULL;
        const uint64_t t = scan_branch_target(m.code[i], 4 * (uint64_t)i, &kind);
        if (t && t < TEXT && strcmp(kind, "bl") == 0) {
            m.starts[n++] = t;
        }
    }
    if (!m.starts) {
        return;
    }
    qsort(m.starts, n, sizeof *m.starts, by_address);
    size_t u = 0;
    for (size_t i = 0; i < n; i++) {
        if (u == 0 || m.starts[u - 1] != m.starts[i]) {
            m.starts[u++] = m.starts[i];
        }
    }
    m.nstarts = u;
}

/* tools/names.txt: "main+0x... name  # what it is" */
static void read_names(const char *path) {
    FILE *f = fopen(path, "re");
    char line[512];
    while (f && m.nnames < MAX_NAMES && fgets(line, sizeof line, f)) {
        char *end = NULL;
        const unsigned long long at = strncmp(line, "main+", 5) == 0 ? strtoull(line + 5, &end, 16) : 0;
        const char *name = end ? end + strspn(end, " \t") : NULL;
        const size_t len = name ? strcspn(name, " \t\r\n#") : 0;
        if (len && len < sizeof m.names[0].name) {
            m.names[m.nnames].at = at;
            memcpy(m.names[m.nnames].name, name, len);
            m.names[m.nnames].name[len] = 0;
            m.nnames++;
        }
    }
    if (f) {
        (void)fclose(f); /* read only */
    }
}

static void add_name(uint64_t at, const char *name) {
    if (m.nnames < MAX_NAMES) {
        m.names[m.nnames].at = at;
        snprintf(m.names[m.nnames].name, sizeof m.names[m.nnames].name, "%s", name);
        m.nnames++;
    }
}

static uint64_t u64_at(uint64_t off) {
    uint64_t v = 0;
    if (off + 8 <= m.size) {
        memcpy(&v, m.bytes + off, 8);
    }
    return v;
}

static uint32_t u32_at(uint64_t off) {
    uint32_t v = 0;
    if (off + 4 <= m.size) {
        memcpy(&v, m.bytes + off, 4);
    }
    return v;
}

/* The dynamic section's entry for a tag (from MOD0, as the loader finds it), or 0. */
static uint64_t dynamic(int64_t tag) {
    const uint64_t mod0 = u32_at(4);
    const int32_t rel = (int32_t)u32_at(mod0 + 4);
    const uint64_t dyn = mod0 + (uint64_t)(int64_t)rel;
    for (uint64_t e = dyn; e + 16 <= m.size && u64_at(e); e += 16) {
        if ((int64_t)u64_at(e) == tag) {
            return u64_at(e + 8);
        }
    }
    return 0;
}

/* The GOT slot a PLT stub at off loads (adrp x16 / ldr x17, [x16, #o] / add x16 / br x17), or 0. */
static uint64_t plt_slot(uint64_t off) {
    const uint32_t adrp = u32_at(off);
    const uint32_t ldr = u32_at(off + 4);
    if ((adrp & 0x9f00001fU) != 0x90000010U || (ldr & 0xffc003ffU) != 0xf9400211U || u32_at(off + 12) != 0xd61f0220U) {
        return 0;
    }
    const char *kind = NULL;
    const uint32_t pair[2] = {adrp, ldr};
    return scan_adrp_target(pair, 0, 2, off, &kind);
}

/* The imports by name: each PLT stub named after the symbol its GOT slot is bound to (the jump-slot relocations). */
static void import_names(void) {
    const uint64_t jmprel = dynamic(DT_JMPREL);
    const uint64_t size = dynamic(DT_PLTRELSZ);
    const uint64_t symtab = dynamic(DT_SYMTAB);
    const uint64_t strtab = dynamic(DT_STRTAB);
    if (!jmprel || !symtab || !strtab) {
        return;
    }
    for (uint64_t stub = TEXT - 0x10000; stub < TEXT; stub += 4) {
        const uint64_t slot = plt_slot(stub);
        for (uint64_t r = jmprel; slot && r + 24 <= jmprel + size; r += 24) {
            if (u64_at(r) == slot) {
                const uint64_t name = strtab + u32_at(symtab + (24 * (u64_at(r + 8) >> 32)));
                add_name(stub, name < m.size ? (const char *)m.bytes + name : "?");
                break;
            }
        }
    }
}

static const char *name_at(uint64_t at) {
    for (size_t i = 0; i < m.nnames; i++) {
        if (m.names[i].at == at) {
            return m.names[i].name;
        }
    }
    return NULL;
}

/* "main+0x..." with its name when it has one */
static const char *label(uint64_t at, char *buf, size_t n) {
    const char *name = name_at(at);
    snprintf(buf, n, "main+%#llx%s%s", (unsigned long long)at, name ? " " : "", name ? name : "");
    return buf;
}

/* ---- functions ---- */
static uint64_t call_end(uint64_t at);

/* a prologue: stp (pre-index, sp, x or d registers), str of one register (pre-index, sp), or sub sp, sp */
static int is_prologue(uint32_t w) {
    const int stp = (w & 0xffc003e0U) == 0xa98003e0U || (w & 0xffc003e0U) == 0x6d8003e0U;
    const int str = (w & 0x3b200c00U) == 0x38000c00U && ((w >> 5) & 31) == 31;
    return stp || str || (w & 0xff8003ffU) == 0xd10003ffU;
}

/* an end: ret, b, br, brk, udf */
static int is_end(uint32_t w) {
    return w == 0xd65f03c0U || (w & 0xfc000000U) == 0x14000000U || (w & 0xfffffc1fU) == 0xd61f0000U
        || (w & 0xffe0001fU) == 0xd4200000U || (w & 0xffff0000U) == 0;
}

/* the nearest prologue after an end at or before at (64 KB back at most), or 0 */
static uint64_t prologue_start(uint64_t at) {
    for (uint64_t pc = at & ~3ULL; pc >= 4 && pc / 4 < m.nwords && at - pc < 0x10000; pc -= 4) {
        if (is_prologue(u32_at(pc)) && is_end(u32_at(pc - 4))) {
            return pc;
        }
    }
    return 0;
}

/* the last bl target at or before at, or 0 */
static uint64_t call_start(uint64_t at) {
    size_t lo = 0;
    size_t hi = m.nstarts;
    while (lo < hi) {
        const size_t mid = lo + ((hi - lo) / 2);
        if (m.starts[mid] <= at) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }
    return lo ? m.starts[lo - 1] : 0;
}

/* The start of the function holding at: the closer of the last bl target and the last prologue after an end (a
   function only reached through a pointer has no bl to it). */
static uint64_t func_start(uint64_t at) {
    const uint64_t c = call_start(at);
    const uint64_t p = prologue_start(at);
    return p > c ? p : c;
}

/* the next function's start after at (a bl target, or a prologue after an end), or the code's end */
static uint64_t func_end(uint64_t at) {
    const uint64_t calls = call_end(at);
    for (uint64_t pc = (at & ~3ULL) + 4; pc < calls && pc / 4 < m.nwords; pc += 4) {
        if (is_prologue(u32_at(pc)) && is_end(u32_at(pc - 4))) {
            return pc;
        }
    }
    return calls;
}

/* the next bl target after at, or the code's end */
static uint64_t call_end(uint64_t at) {
    for (size_t lo = 0, hi = m.nstarts; lo < hi;) {
        const size_t mid = lo + ((hi - lo) / 2);
        if (m.starts[mid] <= at) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
        if (lo >= hi) {
            return lo < m.nstarts ? m.starts[lo] : TEXT;
        }
    }
    return TEXT;
}

/* ---- strings ---- */
/* the NUL-terminated printable string at off (MIN_STRING or more, NUL before it), or NULL */
static const char *string_at(uint64_t off) {
    if (off < TEXT || off >= m.size || m.bytes[off - 1]) {
        return NULL;
    }
    size_t len = 0;
    while (off + len < m.size && isprint(m.bytes[off + len])) {
        len++;
    }
    return len >= MIN_STRING && off + len < m.size && !m.bytes[off + len] ? (const char *)m.bytes + off : NULL;
}

/* each copy of text (as a whole string) after the code: up to most, their count */
static size_t string_copies(const char *text, uint64_t *out, size_t most) {
    const size_t len = strlen(text);
    size_t n = 0;
    for (const uint8_t *p = m.bytes + TEXT; n < most;) {
        p = memmem(p, (size_t)(m.bytes + m.size - p), text, len + 1);
        if (!p) {
            break;
        }
        if (!p[-1]) {
            out[n++] = (uint64_t)(p - m.bytes);
        }
        p += len;
    }
    return n;
}

static int cmd_strings(char **a, int n) {
    regex_t rx;
    if (n < 1 || regcomp(&rx, a[0], REG_EXTENDED | REG_NOSUB) != 0) {
        (void)fprintf(stderr, "strings <extended regex> [most]\n");
        return 1;
    }
    const long most = n > 1 ? strtol(a[1], NULL, 10) : MOST_HITS;
    long found = 0;
    for (uint64_t off = TEXT; off < m.size && found < most; off++) {
        const char *s = string_at(off);
        if (!s) {
            continue;
        }
        if (regexec(&rx, s, 0, NULL, 0) == 0) {
            (void)printf("main+%#llx %s\n", (unsigned long long)off, s);
            found++;
        }
        off += strlen(s);
    }
    regfree(&rx);
    (void)printf("%ld found%s\n", found, found == most ? " (the first ones; more with a count)" : "");
    return 0;
}

/* ---- targets ---- */
/* a target: main+0x... or a number, a name, or else a string's copies; their count */
static size_t targets(const char *t, uint64_t *out, size_t most) {
    char *end = NULL;
    const char *num = strncmp(t, "main+", 5) == 0 ? t + 5 : t;
    const unsigned long long v = strtoull(num, &end, 0);
    if (end != num && !*end) {
        out[0] = v;
        return 1;
    }
    for (size_t i = 0; i < m.nnames; i++) {
        if (strcmp(m.names[i].name, t) == 0) {
            out[0] = m.names[i].at;
            return 1;
        }
    }
    return string_copies(t, out, most);
}

static int is_target(uint64_t a, const uint64_t *t, size_t nt) {
    for (size_t k = 0; k < nt; k++) {
        if (t[k] == a) {
            return 1;
        }
    }
    return 0;
}

/* how code[i] reaches one of the targets (branches only when calls_only), or NULL */
static const char *reaches(size_t i, const uint64_t *t, size_t nt, int calls_only) {
    const uint64_t pc = 4 * (uint64_t)i;
    const char *kind = NULL;
    const uint64_t b = scan_branch_target(m.code[i], pc, &kind);
    if (b && is_target(b, t, nt) && (!calls_only || kind[0] == 'b')) {
        return kind;
    }
    if (calls_only || (m.code[i] & 0x9f000000U) != 0x90000000U) {
        return NULL;
    }
    for (size_t k = 0; k < nt; k++) {
        const char *how = scan_adrp_reaches(m.code, i, m.nwords, pc, t[k]);
        if (how) {
            return how;
        }
    }
    return NULL;
}

/* the 8-byte pointers to the targets after the code (vtables, function and data tables): their count */
static int data_refs(const uint64_t *t, size_t nt) {
    int found = 0;
    for (uint64_t off = TEXT; off + 8 <= m.size && found < MOST_HITS; off += 8) {
        const uint64_t v = u64_at(off);
        if (v && is_target(v, t, nt)) {
            (void)printf("main+%#llx %-16s (a pointer: a vtable or a table)\n", (unsigned long long)off, "data");
            found++;
        }
    }
    return found;
}

static int cmd_refs(char **a, int n, int calls_only) {
    uint64_t t[16];
    const size_t nt = n > 0 ? targets(a[0], t, 16) : 0;
    char w[96];
    char f[96];
    if (!nt) {
        (void)fprintf(stderr, "%s <main+0x... | name | string>: nothing found\n", calls_only ? "callers" : "xref");
        return 1;
    }
    for (size_t k = 0; k < nt; k++) {
        (void)printf("target %s\n", label(t[k], w, sizeof w));
    }
    int found = 0;
    for (size_t i = 0; i < m.nwords && found < MOST_HITS; i++) {
        const char *how = reaches(i, t, nt, calls_only);
        if (how) {
            (void)printf("main+%#llx %-16s in %s\n", 4ULL * i, how, label(func_start(4 * (uint64_t)i), f, sizeof f));
            found++;
        }
    }
    if (!calls_only) {
        found += data_refs(t, nt);
    }
    (void)printf("%d found%s\n", found, found == MOST_HITS ? " (the first ones)" : "");
    return 0;
}

/* ---- func ---- */
static int count_callers(uint64_t start) {
    int n = 0;
    for (size_t i = 0; i < m.nwords; i++) {
        const char *kind = NULL;
        if (scan_branch_target(m.code[i], 4 * (uint64_t)i, &kind) == start && kind[0] == 'b') {
            n++;
        }
    }
    return n;
}

/* one line per call and per string referenced between start and end */
static void func_body(uint64_t start, uint64_t end) {
    char w[96];
    for (uint64_t pc = start; pc < end; pc += 4) {
        const size_t i = pc / 4;
        const char *kind = NULL;
        const uint64_t b = scan_branch_target(m.code[i], pc, &kind);
        if (b && strcmp(kind, "bl") == 0) {
            (void)printf("  +%#-6llx call    %s\n", (unsigned long long)(pc - start), label(b, w, sizeof w));
            continue;
        }
        const uint64_t a = scan_adrp_target(m.code, i, m.nwords, pc, &kind);
        const char *s = a ? string_at(a) : NULL;
        if (s) {
            (void)printf(
                "  +%#-6llx string  main+%#llx \"%.100s\"\n",
                (unsigned long long)(pc - start),
                (unsigned long long)a,
                s
            );
        } else if (a) {
            (void)printf("  +%#-6llx address %s\n", (unsigned long long)(pc - start), label(a, w, sizeof w));
        }
    }
}

static int cmd_func(char **a, int n) {
    uint64_t t[1];
    char w[96];
    if (n < 1 || targets(a[0], t, 1) != 1 || t[0] >= TEXT) {
        (void)fprintf(stderr, "func <main+0x... in the code | name>\n");
        return 1;
    }
    const uint64_t start = func_start(t[0]);
    const uint64_t end = func_end(t[0]);
    (void)printf(
        "%s: %#llx bytes, %d callers\n",
        label(start, w, sizeof w),
        (unsigned long long)(end - start),
        count_callers(start)
    );
    func_body(start, end);
    return 0;
}

static int cmd_scan(char **a, int n) {
    uint8_t pat[64];
    uint8_t mask[64];
    const int len = scan_pattern(a, n, pat, mask);
    char w[96];
    if (len <= 0) {
        (void)fprintf(stderr, "scan <hex bytes in memory order, ?? any>\n");
        return 1;
    }
    int found = 0;
    for (size_t at = 0; at + (size_t)len <= TEXT && found < MOST_HITS; at += 4) {
        if (scan_matches(m.bytes + at, pat, mask, (size_t)len)) {
            (void)printf("main+%#zx in %s\n", at, label(func_start(at), w, sizeof w));
            found++;
        }
    }
    (void)printf("%d found\n", found);
    return 0;
}

/* ---- funcs / diff: a profile (tools/hb profile's "main+0x... count" lines) by function ---- */
typedef struct {
    uint64_t start;
    uint64_t count[2];
} FuncCount;

static FuncCount *fc;
static size_t nfc;

static void add_count(uint64_t start, uint64_t count, int which) {
    for (size_t i = 0; i < nfc; i++) {
        if (fc[i].start == start) {
            fc[i].count[which] += count;
            return;
        }
    }
    fc[nfc].start = start;
    fc[nfc].count[0] = 0;
    fc[nfc].count[1] = 0;
    fc[nfc].count[which] = count;
    nfc++;
}

/* a profile's lines into the function counts (column which): 1, or 0 when the file cannot be read */
static int read_profile(const char *path, int which) {
    FILE *f = fopen(path, "re");
    char line[128];
    if (!f) {
        return 0;
    }
    while (fgets(line, sizeof line, f) && nfc < (1U << 16)) {
        char *end = NULL;
        const uint64_t at = strncmp(line, "main+", 5) == 0 ? strtoull(line + 5, &end, 16) : TEXT;
        if (at < TEXT && end) {
            add_count(func_start(at), strtoull(end, NULL, 10), which);
        }
    }
    (void)fclose(f); /* read only */
    return 1;
}

static int by_count(const void *a, const void *b) {
    const FuncCount *x = a;
    const FuncCount *y = b;
    const int64_t dx = (int64_t)x->count[1] - (int64_t)x->count[0];
    const int64_t dy = (int64_t)y->count[1] - (int64_t)y->count[0];
    return (dy > dx) - (dy < dx);
}

/* funcs <profile> (the busiest functions, with their callers' share) or diff <a> <b> (most more in b than in a) */
static int cmd_funcs(char **a, int n, int diff) {
    fc = calloc(1U << 16, sizeof *fc);
    if (!fc || n < 1 + diff || !read_profile(a[diff], 1) || (diff && !read_profile(a[0], 0))) {
        (void)fprintf(stderr, diff ? "diff <profile a> <profile b>\n" : "funcs <profile>\n");
        return 1;
    }
    qsort(fc, nfc, sizeof *fc, by_count);
    char w[96];
    for (size_t i = 0; i < nfc && i < 80; i++) {
        if (diff) {
            (void)printf(
                "%6llu %6llu  %s\n",
                (unsigned long long)fc[i].count[0],
                (unsigned long long)fc[i].count[1],
                label(fc[i].start, w, sizeof w)
            );
        } else {
            (void)printf("%6llu  %s\n", (unsigned long long)fc[i].count[1], label(fc[i].start, w, sizeof w));
        }
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 4 || !open_main(argv[1])) {
        (void)fprintf(stderr, "hb-re <main.patched.bin> <names.txt> strings|xref|callers|func|scan ...\n");
        return 2;
    }
    read_names(argv[2]);
    import_names();
    find_starts();
    const char *cmd = argv[3];
    char **a = argv + 4;
    const int n = argc - 4;
    if (strcmp(cmd, "strings") == 0) {
        return cmd_strings(a, n);
    }
    if (strcmp(cmd, "xref") == 0 || strcmp(cmd, "callers") == 0) {
        return cmd_refs(a, n, cmd[0] == 'c');
    }
    if (strcmp(cmd, "func") == 0) {
        return cmd_func(a, n);
    }
    if (strcmp(cmd, "scan") == 0) {
        return cmd_scan(a, n);
    }
    if (strcmp(cmd, "funcs") == 0 || strcmp(cmd, "diff") == 0) {
        return cmd_funcs(a, n, cmd[0] == 'd');
    }
    (void)fprintf(stderr, "hb-re: unknown command %s\n", cmd);
    return 2;
}
