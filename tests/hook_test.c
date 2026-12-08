/* The hook engine (make test; built with the address and undefined-behaviour sanitizers). Small functions are written
   into memory ("near", in reach of their stubs) and run unhooked for the results wanted, then:
   - each kind of instruction a hook can move, hooked with a handler: the same results;
   - a chain: two hooks in order, a prefix returning early, postfixes reading the arguments and changing the result,
     a postfix on a recursive function (each return finds its own call);
   - each kind of first instruction moved into a trampoline in other memory ("far"), a replacement calling through it;
     two replacements chained (each calls the next through its link). */
#include "../src/hook.h"

#include <libkern/OSCacheControl.h>
#include <stdlib.h>
#include <sys/mman.h>

#define RET  0xd65f03c0U /* ret */
#define MOV1 0xd2800020U /* mov x0, #1 */
#define MOV2 0xd2800040U /* mov x0, #2 */

enum {
    SIZE = 0x20000, /* near: the functions, one per SLOT, then the shared pieces and stubs from STUBS on */
    SLOT = 64,
    STUBS = 0x10000,
    FAR = 0x10000, /* far: trampolines and links */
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
    F_ADD2 = NCASES,      /* add x0, x0, #2: chains, prefix, postfix */
    F_SUM = NCASES + 1,   /* sum(n) = n + sum(n - 1), recursive: postfix per call */
    F_PLAIN = NCASES + 2, /* add x0, x0, #2 again: the replacement chain */
    FUNCTIONS = NCASES + 3,
};

static const uint32_t ADD2[] = {0x91000800U, RET};
/* stp x29, x30, [sp, #-32]! / str x19, [sp, #16] / mov x19, x0 / cbz x0, +28 / sub x0, x0, #1 / bl sum / add x0, x0,
   x19 / back: ldr x19, [sp, #16] / ldp x29, x30, [sp], #32 / ret / zero: mov x0, #0 / b back */
static const uint32_t SUM[] = {
    0xa9be7bfdU,
    0xf9000bf3U,
    0xaa0003f3U,
    0xb40000e0U,
    0xd1000400U,
    0x97fffffbU,
    0x8b130000U,
    0xf9400bf3U,
    0xa8c27bfdU,
    RET,
    0xd2800000U,
    0x17fffffcU,
};

static uint8_t *mem, *far;
static size_t used = STUBS, far_used;
static uint64_t shared;
static HBHookRecord records[FUNCTIONS];
static int calls, add100, skip, fails, postfix_calls;
static uint64_t seen_arg;
static Fn original_case, original_top, original_next;

/* ---- the memory ---- */
static uint64_t address(size_t at) {
    return (uint64_t)(uintptr_t)(mem + at);
}

static uint64_t function_at(int i) {
    return address((size_t)i * SLOT);
}

static Fn function(uint64_t a) {
    return (Fn)(uintptr_t)a;
}

static uint64_t take(size_t n) {
    const uint64_t a = address(used);
    used += (n + 15) & ~(size_t)15;
    return a;
}

static uint64_t take_far(size_t n) {
    const uint64_t a = (uint64_t)(uintptr_t)(far + far_used);
    far_used += (n + 15) & ~(size_t)15;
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
    const int prot = w ? PROT_READ | PROT_WRITE : PROT_READ | PROT_EXEC;
    const int ok = mprotect(mem, SIZE, prot) == 0 && mprotect(far, FAR, prot) == 0;
    sys_icache_invalidate(mem, SIZE);
    sys_icache_invalidate(far, FAR);
    return ok;
}

/* ---- the checks ---- */
static void check(const char *what, uint64_t got, uint64_t want) {
    (void)printf(
        "%-40s %s (got %#llx want %#llx)\n",
        what,
        got == want ? "ok  " : "FAIL",
        (unsigned long long)got,
        (unsigned long long)want
    );
    fails += got != want;
}

/* ---- handlers ---- */
static void handler(HBContext *c) {
    calls++;
    if (add100) {
        c->x[0] += 100;
    }
    if (skip) {
        c->skip = HB_SKIP;
    }
}

static void times2(HBContext *c) {
    c->x[0] *= 2;
}

static void answer(HBContext *c) {
    c->x[0] = 42;
    c->skip = HB_RETURN;
}

static void post_times3(HBContext *c) {
    const HBArgs *a = (const HBArgs *)(uintptr_t)c->args;
    seen_arg = a->x[0];
    postfix_calls++;
    c->x[0] *= 3;
}

static void post_plus1(HBContext *c) {
    postfix_calls++;
    c->x[0] += 1;
}

static uint64_t through(uint64_t x) {
    return original_case(x);
}

static uint64_t top(uint64_t x) {
    return original_top(x) * 10;
}

static uint64_t next(uint64_t x) {
    return original_next(x) + 1;
}

/* ---- building ---- */
static HBChain *chain(int n, const HBLink *links) {
    HBChain *c = calloc(1, sizeof *c + ((size_t)n * sizeof *links));
    c->n = n;
    for (int i = 0; i < n; i++) {
        c->e[i] = links[i];
        c->postfixes += links[i].kind == HB_LINK_POSTFIX;
    }
    return c;
}

/* site's stub (record rec, its chain none yet): 1, or 0 when the instruction cannot move */
static int hook_at(uint64_t site, HBHookRecord *rec) {
    uint32_t out[HB_STUB / 4] = {0};
    const uint64_t stub = take(HB_STUB);
    const size_t n = hb_hook_build(out, stub, site, word_at(site), rec, shared);
    if (!n) {
        return 0;
    }
    put(stub, out, n);
    branch(site, stub);
    return 1;
}

static void publish(HBHookRecord *rec, int n, const HBLink *links) {
    atomic_store_explicit(&rec->chain, chain(n, links), memory_order_release);
}

/* f replaced by `with`, its original through a far trampoline: the trampoline, or 0 when it cannot move */
static uint64_t replace(uint64_t f, Fn with) {
    uint32_t tramp[HB_TRAMP / 4] = {0};
    uint32_t stub[HB_JUMP / 4] = {0};
    const uint64_t t = take_far(HB_TRAMP);
    const uint64_t s = take(HB_JUMP);
    if (!hb_tramp_build(tramp, t, f, word_at(f))) {
        return 0;
    }
    put(t, tramp, sizeof tramp);
    hb_jump_build(stub, (uint64_t)(uintptr_t)with);
    put(s, stub, sizeof stub);
    branch(f, s);
    return t;
}

/* a link (far): a jump to `to` */
static uint64_t link_to(uint64_t to) {
    uint32_t w[HB_JUMP / 4] = {0};
    const uint64_t l = take_far(HB_JUMP);
    hb_jump_build(w, to);
    put(l, w, sizeof w);
    return l;
}

/* ---- the runs ---- */
static void relocations(const uint64_t *want) {
    for (int i = 0; i < NCASES; i++) {
        check(CASES[i].name, function(function_at(i))(CASES[i].arg), want[i]);
    }
    add100 = 1;
    check("plain, handler x0 += 100", function(function_at(0))(5), 106);
    add100 = 0;
    skip = 1;
    check("plain, skipped", function(function_at(0))(5), 5);
    skip = 0;
    check("handler calls", (uint64_t)calls, NCASES + 2);
}

static void chains(void) {
    const HBLink two[] = {{handler, HB_LINK_BEFORE}, {times2, HB_LINK_BEFORE}};
    add100 = 1;
    publish(&records[F_ADD2], 2, two);
    check("chain: (x + 100) * 2, then + 2", function(function_at(F_ADD2))(1), 204);
    add100 = 0;
    const HBLink early[] = {{answer, HB_LINK_BEFORE}, {times2, HB_LINK_BEFORE}};
    publish(&records[F_ADD2], 2, early);
    check("prefix returns 42 (body not run)", function(function_at(F_ADD2))(1), 42);
    const HBLink post[] = {{post_times3, HB_LINK_POSTFIX}};
    publish(&records[F_ADD2], 1, post);
    check("postfix: (x + 2) * 3", function(function_at(F_ADD2))(5), 21);
    check("postfix saw the argument", seen_arg, 5);
    const HBLink rec[] = {{post_plus1, HB_LINK_POSTFIX}};
    postfix_calls = 0;
    publish(&records[F_SUM], 1, rec);
    check("recursive sum(3), each return + 1", function(function_at(F_SUM))(3), 10);
    check("postfix calls: one per call", (uint64_t)postfix_calls, 4);
    check("postfix records dropped", hb_postfix_dropped(), 0);
    atomic_store(&records[F_ADD2].chain, NULL);
    check("no chain: the function alone", function(function_at(F_ADD2))(5), 7);
}

/* each case with its first instruction hooked: replaced by `through`, calling it through the trampoline */
static int trampolines(uint64_t *trampoline) {
    int built = 1;
    for (int i = 0; i < NCASES; i++) {
        if (CASES[i].site == 0) {
            trampoline[i] = replace(function_at(i), through);
            built &= trampoline[i] != 0;
        }
    }
    return built;
}

static void run_trampolines(const uint64_t *trampoline, const uint64_t *want) {
    for (int i = 0; i < NCASES; i++) {
        if (CASES[i].site == 0) {
            char what[64];
            original_case = function(trampoline[i]);
            snprintf(what, sizeof what, "trampoline: %s", CASES[i].name);
            check(what, function(function_at(i))(CASES[i].arg), want[i]);
        }
    }
    check("replacements chained: ((x + 2) + 1) * 10", function(function_at(F_PLAIN))(4), 70);
}

static int place_functions(void) {
    for (int i = 0; i < NCASES; i++) {
        put(function_at(i), CASES[i].words, sizeof CASES[i].words);
    }
    put(function_at(F_ADD2), ADD2, sizeof ADD2);
    put(function_at(F_SUM), SUM, sizeof SUM);
    put(function_at(F_PLAIN), ADD2, sizeof ADD2);
    uint32_t sh[HB_SHARED / 4];
    shared = take(HB_SHARED);
    hb_shared_build(sh, shared, (const void *)hb_hook_entry);
    put(shared, sh, sizeof sh);
    return writable(0);
}

static int hook_all(void) {
    int built = writable(1);
    const HBLink one[] = {{handler, HB_LINK_BEFORE}};
    for (int i = 0; i < NCASES; i++) {
        built &= hook_at(function_at(i) + (4 * (uint64_t)CASES[i].site), &records[i]);
        publish(&records[i], 1, one);
    }
    built &= hook_at(function_at(F_ADD2), &records[F_ADD2]);
    built &= hook_at(function_at(F_SUM), &records[F_SUM]);
    return built & writable(0);
}

/* every case's first instruction moved far (the old hooks undone first), two replacements chained on F_PLAIN: top
   (* 10) over next (+ 1) over the function (+ 2) */
static int replace_all(uint64_t *trampoline) {
    int built = writable(1);
    for (int i = 0; i < NCASES; i++) {
        put(function_at(i), CASES[i].words, sizeof CASES[i].words);
    }
    built &= trampolines(trampoline);
    const uint64_t t = replace(function_at(F_PLAIN), top);
    original_top = function(link_to((uint64_t)(uintptr_t)next));
    original_next = function(link_to(t));
    return built & writable(0) & (t != 0);
}

int main(void) {
    uint64_t want[NCASES] = {0};
    uint64_t trampoline[NCASES] = {0};
    mem = mmap(NULL, SIZE, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    far = mmap(NULL, FAR, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    if (mem == MAP_FAILED || far == MAP_FAILED || !place_functions()) {
        return 1;
    }
    for (int i = 0; i < NCASES; i++) {
        want[i] = CASES[i].want ? CASES[i].want : function(function_at(i))(CASES[i].arg);
    }
    check("all built", (uint64_t)hook_all(), 1);
    relocations(want);
    chains();
    check("trampolines built", (uint64_t)replace_all(trampoline), 1);
    run_trampolines(trampoline, want);
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
