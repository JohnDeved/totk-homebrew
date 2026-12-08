/* The hook engine's relocator (make test; built with the address and undefined-behaviour sanitizers). Small functions
   are written into memory, each kind of instruction a hook can move is hooked, and every hooked call must give what the
   function gave before. Then: a handler that changes a register, one that skips the instruction, and a replaced
   function that calls its original through the trampoline. */
#include "../src/hook.h"

#include <libkern/OSCacheControl.h>
#include <stdlib.h>
#include <sys/mman.h>

#define RET  0xd65f03c0U /* ret */
#define MOV1 0xd2800020U /* mov x0, #1 */
#define MOV2 0xd2800040U /* mov x0, #2 */

enum {
    SIZE = 0x20000, /* the functions, one per SLOT, then the stubs from STUBS on */
    SLOT = 64,
    STUBS = 0x10000,
    STUB = 80,       /* a hook's stub */
    REPLACE = 16,    /* a replacement's stub */
    TRAMPOLINE = 32, /* a replacement's trampoline */
};

typedef uint64_t (*Fn)(uint64_t);

/* A function (its words), the word hooked, the argument, the result (0: what it gives unhooked: an address). */
typedef struct {
    const char *name;
    uint32_t words[6];
    int site;
    uint64_t arg, want;
} Case;

static const Case CASES[] = {
    {"plain add", {0x91000400U, RET}, 0, 5, 6}, /* add x0, x0, #1 */
    {"adrp", {0xd0000000U, RET}, 0, 0, 0},      /* adrp x0, +2 pages */
    {"adr", {0x10000080U, RET}, 0, 0, 0},       /* adr x0, +16 */
    {"b", {0x14000003U, MOV1, RET, MOV2, RET}, 0, 0, 2},
    {"bl", {0xa9bf7bfdU, 0x94000003U, 0xa8c17bfdU, RET, 0xd28000e0U, RET}, 1, 0, 7}, /* stp; bl; ldp; ...; mov x0, #7 */
    {"b.eq taken", {0xf100141fU, 0x54000060U, MOV1, RET, MOV2, RET}, 1, 5, 2},       /* cmp x0, #5; b.eq +12 */
    {"b.eq not taken", {0xf100141fU, 0x54000060U, MOV1, RET, MOV2, RET}, 1, 4, 1},
    {"cbz taken", {0xb4000060U, MOV1, RET, MOV2, RET}, 0, 0, 2}, /* cbz x0, +12 */
    {"cbz not taken", {0xb4000060U, MOV1, RET, MOV2, RET}, 0, 9, 1},
    {"tbnz taken", {0x37180060U, MOV1, RET, MOV2, RET}, 0, 8, 2}, /* tbnz x0, #3, +12 */
    {"tbnz not taken", {0x37180060U, MOV1, RET, MOV2, RET}, 0, 1, 1},
    {"ldr x literal", {0x58000040U, RET, 0x55667788U, 0x11223344U}, 0, 0, 0x1122334455667788ULL}, /* ldr x0, +8 */
    {"ldr w literal", {0x18000040U, RET, 0x55667788U, 0x11223344U}, 0, 0, 0x55667788U},           /* ldr w0, +8 */
    {"ldrsw literal", {0x98000040U, RET, 0xfffffff0U, 0}, 0, 0, 0xfffffffffffffff0ULL},           /* ldrsw x0, +8 */
};

enum {
    NCASES = sizeof CASES / sizeof CASES[0],
};

static uint8_t *mem;
static size_t used = STUBS; /* the stubs' next byte */
static HBHookRecord records[NCASES];
static int calls, add100, skip, fails;
static Fn original_add2;

static void handler(HBContext *c) {
    calls++;
    if (add100) {
        c->x[0] += 100;
    }
    if (skip) {
        c->skip = 1;
    }
}

static uint64_t times10(uint64_t x) {
    return original_add2(x) * 10;
}

/* ---- the memory ---- */
static uint64_t address(size_t at) {
    return (uint64_t)(uintptr_t)(mem + at);
}

static Fn function(uint64_t a) {
    return (Fn)(uintptr_t)a;
}

static uint64_t take(size_t n) {
    const uint64_t a = address(used);
    used += n;
    return a;
}

static void put(uint64_t a, const void *from, size_t n) {
    memcpy((void *)(uintptr_t)a, from, n);
}

static uint32_t word_at(uint64_t a) {
    uint32_t w = 0;
    memcpy(&w, (const void *)(uintptr_t)a, 4);
    return w;
}

static void branch(uint64_t from, uint64_t to) {
    const uint32_t b = a64_b(from, to);
    put(from, &b, 4);
}

/* writable, or runnable (the instruction cache cleared) */
static int writable(int w) {
    const int ok = mprotect(mem, SIZE, w ? PROT_READ | PROT_WRITE : PROT_READ | PROT_EXEC) == 0;
    sys_icache_invalidate(mem, SIZE);
    return ok;
}

/* ---- the checks ---- */
static void check(const char *what, uint64_t got, uint64_t want) {
    (void)printf(
        "%-28s %s (got %#llx want %#llx)\n",
        what,
        got == want ? "ok  " : "FAIL",
        (unsigned long long)got,
        (unsigned long long)want
    );
    fails += got != want;
}

/* a hook with the handler on the instruction at site: 1, or 0 when it cannot move */
static int hook_at(uint64_t site, HBHookRecord *rec) {
    uint32_t out[STUB / 4] = {0};
    const uint64_t stub = take(STUB);
    rec->fn = handler;
    if (!hb_hook_build(out, stub, site, word_at(site), rec, (const void *)hb_hook_entry)) {
        return 0;
    }
    put(stub, out, sizeof out);
    branch(site, stub);
    return 1;
}

/* add2 replaced by times10, which calls it through the trampoline: 1, or 0 */
static int replace_add2(uint64_t add2) {
    uint32_t stub[REPLACE / 4] = {0};
    uint32_t tramp[TRAMPOLINE / 4] = {0};
    const uint64_t t = take(TRAMPOLINE);
    const uint64_t s = take(REPLACE);
    if (!hb_replace_build(stub, tramp, t, add2, word_at(add2), (const void *)times10)) {
        return 0;
    }
    put(t, tramp, sizeof tramp);
    put(s, stub, sizeof stub);
    branch(add2, s);
    original_add2 = function(t);
    return 1;
}

/* The functions placed and run unhooked (the results wanted), all hooked, run again; then the handler's effects. */
int main(void) {
    uint64_t want[NCASES] = {0};
    int built = 1;
    mem = mmap(NULL, SIZE, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    if (mem == MAP_FAILED) {
        return 1;
    }
    for (int i = 0; i < NCASES; i++) {
        put(address((size_t)i * SLOT), CASES[i].words, sizeof CASES[i].words);
    }
    const uint32_t add2[] = {0x91000800U, RET}; /* add x0, x0, #2 */
    const uint64_t f_add2 = address((size_t)NCASES * SLOT);
    put(f_add2, add2, sizeof add2);
    built &= writable(0);
    for (int i = 0; i < NCASES; i++) {
        want[i] = CASES[i].want ? CASES[i].want : function(address((size_t)i * SLOT))(CASES[i].arg);
    }
    built &= writable(1);
    for (int i = 0; i < NCASES; i++) {
        built &= hook_at(address(((size_t)i * SLOT) + (4 * (size_t)CASES[i].site)), &records[i]);
    }
    built &= replace_add2(f_add2);
    built &= writable(0);
    check("all built", (uint64_t)built, 1);
    for (int i = 0; i < NCASES; i++) {
        check(CASES[i].name, function(address((size_t)i * SLOT))(CASES[i].arg), want[i]);
    }
    add100 = 1;
    check("plain, handler x0 += 100", function(address(0))(5), 106);
    add100 = 0;
    skip = 1;
    check("plain, skipped", function(address(0))(5), 5);
    skip = 0;
    check("replace: (x + 2) * 10", function(f_add2)(3), 50);
    check("handler calls", (uint64_t)calls, NCASES + 2);
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
