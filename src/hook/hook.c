/* The loader's hook engine (hook.h). A hooked instruction becomes a branch to its site's stub, which enters the common
   entry with the site's record: every register into an ZNContext, the chain's hooks and prefixes in order (one may
   skip the instruction, or return from the function with x0 / q0 as it set them), the registers back (changed or not),
   then the moved instruction (a pc-relative one rewritten for its new place) unless skipped, and on after the site.
   With postfixes in the chain, the return address is swapped for the postfix entry and the real one kept by stack
   pointer (the same when the function returns; different for every call in flight, on every thread, even a game thread
   moved between cores). Stubs and records are made once per site and kept: a commit only publishes a new chain, so no
   thread is ever left in freed code. Trampolines (a function's first instruction, moved anywhere) use x16 and x17, as a
   call allows. */
#include "hook/hook.h"

#include <os/lock.h>

static int64_t sx(uint64_t v, int bits) {
    return (int64_t)(v << (64 - bits)) >> (64 - bits);
}

enum {
    STP_X16_X17 = 0xa9bf47f0U, /* stp x16, x17, [sp, #-0x10]! */
    LDP_X16_X17 = 0xa8c147f0U, /* ldp x16, x17, [sp], #0x10 */
    BR_X16 = 0xd61f0200U,
    BR_X17 = 0xd61f0220U,
    RET = 0xd65f03c0U,
    NOP = 0xd503201fU,
};

/* ---- moving one instruction from pc to `at`, in reach of pc (a pc-relative one rewritten): the words, 0 if it can't
 */
/* adr / adrp: the address it makes, from a literal (*lit, placed at lit_at by the caller) */
static unsigned move_adr(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, uint64_t lit_at, uint64_t *lit) {
    const int64_t imm = sx(((w >> 29) & 3) | ((uint64_t)((w >> 5) & 0x7ffff) << 2), 21);
    *lit = w >> 31 ? (pc & ~0xfffULL) + (uint64_t)(imm << 12) : pc + (uint64_t)imm;
    code[0] = a64_ldr_lit(at, lit_at, w & 31);
    return 1;
}

/* b / bl: the same target from here */
static unsigned move_branch(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc) {
    code[0] = (w & 0x80000000U) | (a64_b(at, pc + (uint64_t)(sx(w & 0x3ffffff, 26) * 4)) & 0x7fffffffU);
    return 1;
}

static uint64_t cond_target(uint32_t w, uint64_t pc, int tb) {
    return pc + (uint64_t)(tb ? sx((w >> 5) & 0x3fff, 14) * 4 : sx((w >> 5) & 0x7ffff, 19) * 4);
}

/* w with its offset made `words` instructions */
static uint32_t cond_to(uint32_t w, int tb, unsigned words) {
    return tb ? (w & ~(0x3fffU << 5)) | (words << 5) : (w & ~(0x7ffffU << 5)) | (words << 5);
}

/* b.cond / cbz / cbnz / tbz / tbnz: taken, on to the target (the third word); not taken, the second goes on after the
   site */
static unsigned move_cond(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, int tb) {
    code[0] = cond_to(w, tb, 2);
    code[1] = a64_b(at + 4, pc + 4);
    code[2] = a64_b(at + 8, cond_target(w, pc, tb));
    return 3;
}

/* The load a literal load becomes once its address is in rd: ldr w / ldr x / ldrsw rd, [rd]. */
static uint32_t load_via(unsigned size, unsigned rd) {
    uint32_t op = 0xb9800000U; /* ldrsw */
    if (size == 0) {
        op = 0xb9400000U; /* ldr w */
    }
    if (size == 1) {
        op = 0xf9400000U; /* ldr x */
    }
    return op | (rd << 5) | rd;
}

static uint64_t literal_target(uint32_t w, uint64_t pc) {
    return pc + (uint64_t)(sx((w >> 5) & 0x7ffff, 19) * 4);
}

/* a literal load (ldr w / x, ldrsw): its address from a literal, then the load from there; prfm: nothing; a SIMD one
   cannot move */
static unsigned move_literal(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, uint64_t lit_at, uint64_t *lit) {
    if (w & 0x04000000U) {
        return 0;
    }
    if ((w >> 30) == 3) {
        code[0] = NOP;
        return 1;
    }
    const unsigned rd = w & 31;
    *lit = literal_target(w, pc);
    code[0] = a64_ldr_lit(at, lit_at, rd);
    code[1] = load_via(w >> 30, rd);
    return 2;
}

static int is_adr(uint32_t w) {
    return (w & 0x1f000000U) == 0x10000000U;
}

static int is_branch(uint32_t w) {
    return (w & 0x7c000000U) == 0x14000000U;
}

/* 0 for none, 1 b.cond / cbz / cbnz, 2 tbz / tbnz */
static int cond_kind(uint32_t w) {
    if ((w & 0xff000010U) == 0x54000000U || (w & 0x7e000000U) == 0x34000000U) {
        return 1;
    }
    return (w & 0x7e000000U) == 0x36000000U ? 2 : 0;
}

static int is_literal(uint32_t w) {
    return (w & 0x3b000000U) == 0x18000000U;
}

static unsigned move(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, uint64_t lit_at, uint64_t *lit) {
    if (is_adr(w)) {
        return move_adr(code, at, w, pc, lit_at, lit);
    }
    if (is_branch(w)) {
        return move_branch(code, at, w, pc);
    }
    if (cond_kind(w)) {
        return move_cond(code, at, w, pc, cond_kind(w) == 2);
    }
    if (is_literal(w)) {
        return move_literal(code, at, w, pc, lit_at, lit);
    }
    code[0] = w;
    return 1;
}

/* ---- the builders ---- */
void zn_shared_build(uint32_t out[ZN_SHARED / 4], uint64_t at, const void *entry) {
    const uint64_t e = (uint64_t)(uintptr_t)entry;
    memset(out, 0, ZN_SHARED);
    out[0] = a64_ldr_lit(at, at + 8, 17);
    out[1] = BR_X17;
    memcpy(&out[2], &e, 8);
    out[4] = LDP_X16_X17;
    out[5] = RET;
}

size_t
zn_hook_build(uint32_t out[ZN_STUB / 4], uint64_t stub, uint64_t pc, uint32_t w, ZNHookRecord *rec, uint64_t shared) {
    uint64_t lit = 0;
    memset(out, 0, ZN_STUB);
    /* the moved instruction first (into a scratch run), its size decides where the literals go */
    uint32_t moved[3];
    unsigned n = move(moved, stub + 16, w, pc, 0, &lit);
    if (!n) {
        return 0;
    }
    const unsigned words = 7 + n;
    const uint64_t lits = stub + (((4ULL * words) + 7) & ~7ULL); /* the record's, then the moved instruction's */
    n = move(&out[4], stub + 16, w, pc, lits + 8, &lit);
    out[0] = STP_X16_X17;
    out[1] = a64_ldr_lit(stub + 4, lits, 16);
    out[2] = a64_b(stub + 8, shared);
    out[3] = LDP_X16_X17; /* back */
    out[4 + n] = a64_b(stub + 16 + (4ULL * n), pc + 4);
    out[5 + n] = LDP_X16_X17; /* skip */
    out[6 + n] = a64_b(stub + 24 + (4ULL * n), pc + 4);
    const uint64_t r = (uint64_t)(uintptr_t)rec;
    memcpy((uint8_t *)out + (lits - stub), &r, 8);
    memcpy((uint8_t *)out + (lits - stub) + 8, &lit, 8);
    rec->back = stub + 12;
    rec->next = stub + 20 + (4ULL * n);
    rec->ret = shared + 16;
    return (size_t)((lits - stub + 16 + 15) & ~15ULL);
}

void zn_jump_build(uint32_t out[ZN_JUMP / 4], uint64_t to) {
    out[0] = 0x58000050U; /* ldr x16, +8 */
    out[1] = BR_X16;
    memcpy(&out[2], &to, 8);
}

/* the trampoline's code: `a` the target of its literal k (literals at +40) */
static uint32_t tramp_ldr(uint64_t tramp, unsigned word, unsigned k, unsigned reg) {
    return a64_ldr_lit(tramp + (4ULL * word), tramp + 40 + (8ULL * k), reg);
}

/* the first instruction moved anywhere: its words (then on, from the literals: 0 the target or address, 1 func + 4) */
static unsigned tramp_moved(uint32_t *out, uint64_t tramp, uint32_t w, uint64_t func, uint64_t *l0) {
    const int ck = cond_kind(w);
    if (is_adr(w)) {
        (void)move_adr(out, tramp, w, func, 0, l0); /* the address; the load from the trampoline's literal below */
        out[0] = tramp_ldr(tramp, 0, 0, w & 31);
        return 1;
    }
    if (is_branch(w)) { /* b: there for good; bl: there, returning to func + 4 */
        *l0 = func + (uint64_t)(sx(w & 0x3ffffff, 26) * 4);
        unsigned k = 0;
        if (w & 0x80000000U) {
            out[k++] = tramp_ldr(tramp, 0, 1, 30);
        }
        out[k] = tramp_ldr(tramp, k, 0, 16);
        out[k + 1] = BR_X16;
        return k + 2 + 8; /* +8: no jump back after it */
    }
    if (ck) { /* taken: on to the target (word 3); not taken: the jump back after it */
        *l0 = cond_target(w, func, ck == 2);
        out[0] = cond_to(w, ck == 2, 3);
        out[1] = tramp_ldr(tramp, 1, 1, 16);
        out[2] = BR_X16;
        out[3] = tramp_ldr(tramp, 3, 0, 16);
        out[4] = BR_X16;
        return 5 + 8;
    }
    if (is_literal(w)) {
        if (w & 0x04000000U) {
            return 0;
        }
        if ((w >> 30) == 3) {
            out[0] = NOP;
            return 1;
        }
        *l0 = literal_target(w, func);
        out[0] = tramp_ldr(tramp, 0, 0, w & 31);
        out[1] = load_via(w >> 30, w & 31);
        return 2;
    }
    out[0] = w;
    return 1;
}

int zn_tramp_build(uint32_t out[ZN_TRAMP / 4], uint64_t tramp, uint64_t func, uint32_t w) {
    uint64_t lits[2] = {0, func + 4};
    memset(out, 0, ZN_TRAMP);
    unsigned n = tramp_moved(out, tramp, w, func, &lits[0]);
    if (!n) {
        return 0;
    }
    if (n < 8) { /* on to func + 4 */
        out[n] = tramp_ldr(tramp, n, 1, 16);
        out[n + 1] = BR_X16;
    }
    memcpy(&out[10], lits, sizeof lits);
    return 1;
}

/* ---- postfixes: the real return addresses, kept by the stack pointer at the call ---- */
typedef struct {
    uint64_t key, ret, age;
    const ZNChain *chain;
    ZNArgs args;
} Shadow;

enum {
    STRIPES = 64,
};

static struct {
    os_unfair_lock lock;
    Shadow way[ZN_SHADOW_WAYS];
} stripes[STRIPES];

static _Atomic uint64_t shadow_age;
static _Atomic unsigned dropped;

/* Where a function with postfixes returns to (the asm below, local to this file): the return registers into an
   ZNContext, the postfixes, on to the real return address. */
void zn_postfix_entry(void);

static uint64_t postfix_entry(void) {
    return (uint64_t)(uintptr_t)zn_postfix_entry;
}

/* the call's record (its arguments, the real return address); 0 when the table is full there */
static int shadow_push(const ZNContext *c, const ZNChain *ch) {
    __typeof__(stripes[0]) *s = &stripes[(c->sp >> 4) & (STRIPES - 1)];
    int at = -1;
    os_unfair_lock_lock(&s->lock);
    for (int i = 0; i < ZN_SHADOW_WAYS && at < 0; i++) {
        at = s->way[i].key == c->sp ? i : at; /* the same stack pointer: a call that never returned, replaced */
    }
    for (int i = 0; i < ZN_SHADOW_WAYS && at < 0; i++) {
        at = s->way[i].key == 0 ? i : at;
    }
    if (at >= 0) {
        Shadow *w = &s->way[at];
        w->key = c->sp;
        w->ret = c->x[30];
        w->age = atomic_fetch_add(&shadow_age, 1);
        w->chain = ch;
        memcpy(w->args.x, c->x, sizeof w->args.x);
        memcpy(w->args.q, c->q, sizeof w->args.q);
    }
    os_unfair_lock_unlock(&s->lock);
    if (at < 0) {
        atomic_fetch_add(&dropped, 1);
    }
    return at >= 0;
}

static int shadow_pop(uint64_t key, Shadow *out) {
    __typeof__(stripes[0]) *s = &stripes[(key >> 4) & (STRIPES - 1)];
    int found = 0;
    os_unfair_lock_lock(&s->lock);
    for (int i = 0; i < ZN_SHADOW_WAYS && !found; i++) {
        if (s->way[i].key == key) {
            *out = s->way[i];
            s->way[i].key = 0;
            found = 1;
        }
    }
    os_unfair_lock_unlock(&s->lock);
    return found;
}

unsigned zn_postfix_dropped(void) {
    return atomic_load(&dropped);
}

/* ---- running a chain (the entry's asm calls these) ---- */
__attribute__((used)) static uint64_t zn_hook_run(ZNHookRecord *rec, ZNContext *c) {
    const ZNChain *ch = atomic_load_explicit(&rec->chain, memory_order_acquire);
    for (int i = 0; ch && i < ch->n && c->skip != ZN_RETURN; i++) {
        if (ch->e[i].kind == ZN_LINK_BEFORE) {
            ch->e[i].fn(c);
        }
    }
    if (c->skip == ZN_RETURN) {
        return rec->ret;
    }
    /* postfixes armed once per call (a tail call into the same function returns through the first) */
    if (ch && ch->postfixes && c->x[30] != postfix_entry() && shadow_push(c, ch)) {
        c->x[30] = postfix_entry();
    }
    return c->skip ? rec->next : rec->back;
}

/* key: the stack pointer at the return (the call's); c: the return registers. The real return address. */
__attribute__((used)) static uint64_t zn_postfix_run(uint64_t key, ZNContext *c) {
    Shadow s;
    if (!shadow_pop(key, &s)) {
        __builtin_trap(); /* a return through the postfix entry always has its record: a corrupted stack */
    }
    c->sp = key;
    c->x[30] = s.ret;
    c->args = (uint64_t)(uintptr_t)&s.args;
    for (int i = 0; i < s.chain->n; i++) {
        if (s.chain->e[i].kind == ZN_LINK_POSTFIX) {
            s.chain->e[i].fn(c);
        }
    }
    return s.ret;
}

_Static_assert(
    sizeof(ZNContext) == 800 && offsetof(ZNContext, q) == 272 && offsetof(ZNContext, cont) == 784,
    "the entry's offsets"
);
/* x16: the record; [sp]: x16, x17 as the stub pushed them. The context on the stack, zn_hook_run, the registers back
   (x16, x17 to where the stub pops them), on to the continuation zn_hook_run returned. */
// clang-format off: the entries' instructions are laid out by hand
// NOLINTNEXTLINE(portability-no-assembler): saving and restoring every register is what C cannot do
__asm__(".text\n.p2align 4\n.globl _zn_hook_entry\n.private_extern _zn_hook_entry\n_zn_hook_entry:\n  sub sp, sp, #800\n"
        "  stp x0, x1, [sp, #0]\n  stp x2, x3, [sp, #16]\n  stp x4, x5, [sp, #32]\n  stp x6, x7, [sp, #48]\n  stp x8, x9, [sp, #64]\n  stp x10, x11, [sp, #80]\n"
        "  stp x12, x13, [sp, #96]\n  stp x14, x15, [sp, #112]\n  ldr x0, [sp, #800]\n  ldr x1, [sp, #808]\n  stp x0, x1, [sp, #128]\n"
        "  stp x18, x19, [sp, #144]\n  stp x20, x21, [sp, #160]\n  stp x22, x23, [sp, #176]\n  stp x24, x25, [sp, #192]\n  stp x26, x27, [sp, #208]\n"
        "  stp x28, x29, [sp, #224]\n  add x0, sp, #816\n  stp x30, x0, [sp, #240]\n  mrs x0, nzcv\n  stp x0, xzr, [sp, #256]\n"
        "  stp q0, q1, [sp, #272]\n  stp q2, q3, [sp, #304]\n  stp q4, q5, [sp, #336]\n  stp q6, q7, [sp, #368]\n  stp q8, q9, [sp, #400]\n"
        "  stp q10, q11, [sp, #432]\n  stp q12, q13, [sp, #464]\n  stp q14, q15, [sp, #496]\n  stp q16, q17, [sp, #528]\n  stp q18, q19, [sp, #560]\n"
        "  stp q20, q21, [sp, #592]\n  stp q22, q23, [sp, #624]\n  stp q24, q25, [sp, #656]\n  stp q26, q27, [sp, #688]\n  stp q28, q29, [sp, #720]\n"
        "  stp q30, q31, [sp, #752]\n  str xzr, [sp, #784]\n  str xzr, [sp, #792]\n  mov x0, x16\n  mov x1, sp\n  bl _zn_hook_run\n  str x0, [sp, #784]\n"
        "  ldp q0, q1, [sp, #272]\n  ldp q2, q3, [sp, #304]\n  ldp q4, q5, [sp, #336]\n  ldp q6, q7, [sp, #368]\n  ldp q8, q9, [sp, #400]\n"
        "  ldp q10, q11, [sp, #432]\n  ldp q12, q13, [sp, #464]\n  ldp q14, q15, [sp, #496]\n  ldp q16, q17, [sp, #528]\n  ldp q18, q19, [sp, #560]\n"
        "  ldp q20, q21, [sp, #592]\n  ldp q22, q23, [sp, #624]\n  ldp q24, q25, [sp, #656]\n  ldp q26, q27, [sp, #688]\n  ldp q28, q29, [sp, #720]\n"
        "  ldp q30, q31, [sp, #752]\n  ldr x0, [sp, #256]\n  msr nzcv, x0\n  ldp x0, x1, [sp, #128]\n  str x0, [sp, #800]\n  str x1, [sp, #808]\n"
        "  ldp x18, x19, [sp, #144]\n  ldp x20, x21, [sp, #160]\n  ldp x22, x23, [sp, #176]\n  ldp x24, x25, [sp, #192]\n  ldp x26, x27, [sp, #208]\n"
        "  ldp x28, x29, [sp, #224]\n  ldr x30, [sp, #240]\n  ldr x16, [sp, #784]\n"
        "  ldp x0, x1, [sp, #0]\n  ldp x2, x3, [sp, #16]\n  ldp x4, x5, [sp, #32]\n  ldp x6, x7, [sp, #48]\n  ldp x8, x9, [sp, #64]\n  ldp x10, x11, [sp, #80]\n"
        "  ldp x12, x13, [sp, #96]\n  ldp x14, x15, [sp, #112]\n  add sp, sp, #800\n  br x16\n"
        /* the postfix entry: a function returned here; x0..x8 and q0..q7 its results (the rest of the caller-saved
           registers are dead after a return, the callee-saved ones C keeps) */
        ".p2align 4\n_zn_postfix_entry:\n  sub sp, sp, #800\n"
        "  stp x0, x1, [sp, #0]\n  stp x2, x3, [sp, #16]\n  stp x4, x5, [sp, #32]\n  stp x6, x7, [sp, #48]\n  str x8, [sp, #64]\n"
        "  stp q0, q1, [sp, #272]\n  stp q2, q3, [sp, #304]\n  stp q4, q5, [sp, #336]\n  stp q6, q7, [sp, #368]\n"
        "  add x0, sp, #800\n  mov x1, sp\n  bl _zn_postfix_run\n  mov x16, x0\n"
        "  ldp q0, q1, [sp, #272]\n  ldp q2, q3, [sp, #304]\n  ldp q4, q5, [sp, #336]\n  ldp q6, q7, [sp, #368]\n"
        "  ldp x0, x1, [sp, #0]\n  ldp x2, x3, [sp, #16]\n  ldp x4, x5, [sp, #32]\n  ldp x6, x7, [sp, #48]\n  ldr x8, [sp, #64]\n"
        "  add sp, sp, #800\n  br x16\n");
// clang-format on
