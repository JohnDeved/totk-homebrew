/* The loader's general hooks. hook: the game instruction at a site becomes a branch to a stub that saves every register
   into an HBContext, runs the mod's function, puts the registers back (changed or not), runs the instruction (moved, a
   pc-relative one rewritten for its new place) unless skipped, and goes on after the site. replace: a function's first
   instruction becomes a branch to a stub that jumps to the new function; the original stays callable through a
   trampoline. Both are made once per site and kept: a reload swaps the function (the record's fn, the stub's literal),
   so no thread is ever left in freed code. */
#include "hook.h"

static int64_t sx(uint64_t v, int bits) {
    return (int64_t)(v << (64 - bits)) >> (64 - bits);
}

/* ---- moving one instruction from pc to `at` (a pc-relative one rewritten): the words written, 0 if it can't ---- */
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

/* b.cond / cbz / cbnz / tbz / tbnz: taken, on to the target (the third word); not taken, the second goes on after the
   site */
static unsigned move_cond(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, int tb) {
    const uint64_t target = pc + (uint64_t)(tb ? sx((w >> 5) & 0x3fff, 14) * 4 : sx((w >> 5) & 0x7ffff, 19) * 4);
    code[0] = tb ? (w & ~(0x3fffU << 5)) | (2U << 5) : (w & ~(0x7ffffU << 5)) | (2U << 5);
    code[1] = a64_b(at + 4, pc + 4);
    code[2] = a64_b(at + 8, target);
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

/* a literal load (ldr w / x, ldrsw): its address from a literal, then the load from there; prfm: nothing; a SIMD one
   cannot move */
static unsigned move_literal(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, uint64_t lit_at, uint64_t *lit) {
    if (w & 0x04000000U) {
        return 0;
    }
    if ((w >> 30) == 3) {
        code[0] = 0xd503201fU; /* nop */
        return 1;
    }
    const unsigned rd = w & 31;
    const unsigned size = w >> 30;
    *lit = pc + (uint64_t)(sx((w >> 5) & 0x7ffff, 19) * 4);
    code[0] = a64_ldr_lit(at, lit_at, rd);
    code[1] = load_via(size, rd);
    return 2;
}

static unsigned move(uint32_t *code, uint64_t at, uint32_t w, uint64_t pc, uint64_t lit_at, uint64_t *lit) {
    if ((w & 0x1f000000U) == 0x10000000U) {
        return move_adr(code, at, w, pc, lit_at, lit);
    }
    if ((w & 0x7c000000U) == 0x14000000U) {
        return move_branch(code, at, w, pc);
    }
    if ((w & 0xff000010U) == 0x54000000U || (w & 0x7e000000U) == 0x34000000U) {
        return move_cond(code, at, w, pc, 0);
    }
    if ((w & 0x7e000000U) == 0x36000000U) {
        return move_cond(code, at, w, pc, 1);
    }
    if ((w & 0x3b000000U) == 0x18000000U) {
        return move_literal(code, at, w, pc, lit_at, lit);
    }
    code[0] = w;
    return 1;
}

/* The hook stub at `stub` (80 bytes): stp x16, x17 / ldr x16, record / ldr x17, entry / br x17; back (+16): ldp x16,
   x17 / the moved instruction / b pc + 4; skip (+36): ldp x16, x17 / b pc + 4; literals at +48. 1, or 0 when it cannot
   move. */
int hb_hook_build(uint32_t out[20], uint64_t stub, uint64_t pc, uint32_t w, HBHookRecord *rec, const void *entry) {
    uint64_t lit = 0;
    uint64_t lits[3] = {(uint64_t)(uintptr_t)rec, (uint64_t)(uintptr_t)entry, 0};
    memset(out, 0, 80);
    out[0] = 0xa9bf47f0U; /* stp x16, x17, [sp, #-0x10]! */
    out[1] = a64_ldr_lit(stub + 4, stub + 48, 16);
    out[2] = a64_ldr_lit(stub + 8, stub + 56, 17);
    out[3] = 0xd61f0220U; /* br x17 */
    out[4] = 0xa8c147f0U; /* ldp x16, x17, [sp], #0x10 */
    const unsigned n = move(&out[5], stub + 20, w, pc, stub + 64, &lit);
    if (!n) {
        return 0;
    }
    out[5 + n] = a64_b(stub + 20 + (4ULL * n), pc + 4);
    out[9] = 0xa8c147f0U; /* ldp x16, x17, [sp], #0x10 */
    out[10] = a64_b(stub + 40, pc + 4);
    lits[2] = lit;
    memcpy(&out[12], lits, sizeof lits);
    rec->back = stub + 16;
    rec->next = stub + 36;
    return 1;
}

/* replace: the stub at `stub` (16 bytes: ldr x16, with / br x16) and the trampoline at `tramp` (32 bytes: the moved
   first instruction, b func + 4, its literal at +24). 1, or 0 when the instruction cannot move. */
int hb_replace_build(
    uint32_t stub_out[4],
    uint32_t tramp_out[8],
    uint64_t tramp,
    uint64_t func,
    uint32_t w,
    const void *with
) {
    uint64_t lit = 0;
    const uint64_t to = (uint64_t)(uintptr_t)with;
    stub_out[0] = 0x58000050U; /* ldr x16, +8 */
    stub_out[1] = 0xd61f0200U; /* br x16 */
    memcpy(&stub_out[2], &to, 8);
    memset(tramp_out, 0, 32);
    const unsigned n = move(tramp_out, tramp, w, func, tramp + 24, &lit);
    if (!n || n > 3) {
        return 0;
    }
    tramp_out[n] = a64_b(tramp + (4ULL * n), func + 4);
    memcpy(&tramp_out[6], &lit, 8);
    return 1;
}

/* The stub and its record are the site's for good; a commit swaps fn (NULL: the instruction alone). One load of it. */
/* called by the entry's asm */
__attribute__((used)) static uint64_t hb_hook_run(HBHookRecord *rec, HBContext *c) {
    void (*fn)(HBContext *) = __atomic_load_n(&rec->fn, __ATOMIC_ACQUIRE);
    if (fn) {
        fn(c);
    }
    return c->skip ? rec->next : rec->back;
}

_Static_assert(
    sizeof(HBContext) == 800 && offsetof(HBContext, q) == 272 && offsetof(HBContext, cont) == 784,
    "the entry's offsets"
);
/* x16: the record; [sp]: x16, x17 as the stub pushed them. The context on the stack, hb_hook_run, the registers back
   (x16, x17 to where the stub pops them), on to the continuation hb_hook_run returned. */
// clang-format off: the entry's instructions are laid out by hand
// NOLINTNEXTLINE(portability-no-assembler): saving and restoring every register is what C cannot do
__asm__(".text\n.p2align 4\n.globl _hb_hook_entry\n_hb_hook_entry:\n  sub sp, sp, #800\n"
        "  stp x0, x1, [sp, #0]\n  stp x2, x3, [sp, #16]\n  stp x4, x5, [sp, #32]\n  stp x6, x7, [sp, #48]\n  stp x8, x9, [sp, #64]\n  stp x10, x11, [sp, #80]\n"
        "  stp x12, x13, [sp, #96]\n  stp x14, x15, [sp, #112]\n  ldr x0, [sp, #800]\n  ldr x1, [sp, #808]\n  stp x0, x1, [sp, #128]\n"
        "  stp x18, x19, [sp, #144]\n  stp x20, x21, [sp, #160]\n  stp x22, x23, [sp, #176]\n  stp x24, x25, [sp, #192]\n  stp x26, x27, [sp, #208]\n"
        "  stp x28, x29, [sp, #224]\n  add x0, sp, #816\n  stp x30, x0, [sp, #240]\n  mrs x0, nzcv\n  stp x0, xzr, [sp, #256]\n"
        "  stp q0, q1, [sp, #272]\n  stp q2, q3, [sp, #304]\n  stp q4, q5, [sp, #336]\n  stp q6, q7, [sp, #368]\n  stp q8, q9, [sp, #400]\n"
        "  stp q10, q11, [sp, #432]\n  stp q12, q13, [sp, #464]\n  stp q14, q15, [sp, #496]\n  stp q16, q17, [sp, #528]\n  stp q18, q19, [sp, #560]\n"
        "  stp q20, q21, [sp, #592]\n  stp q22, q23, [sp, #624]\n  stp q24, q25, [sp, #656]\n  stp q26, q27, [sp, #688]\n  stp q28, q29, [sp, #720]\n"
        "  stp q30, q31, [sp, #752]\n  mov x0, x16\n  mov x1, sp\n  bl _hb_hook_run\n  str x0, [sp, #784]\n"
        "  ldp q0, q1, [sp, #272]\n  ldp q2, q3, [sp, #304]\n  ldp q4, q5, [sp, #336]\n  ldp q6, q7, [sp, #368]\n  ldp q8, q9, [sp, #400]\n"
        "  ldp q10, q11, [sp, #432]\n  ldp q12, q13, [sp, #464]\n  ldp q14, q15, [sp, #496]\n  ldp q16, q17, [sp, #528]\n  ldp q18, q19, [sp, #560]\n"
        "  ldp q20, q21, [sp, #592]\n  ldp q22, q23, [sp, #624]\n  ldp q24, q25, [sp, #656]\n  ldp q26, q27, [sp, #688]\n  ldp q28, q29, [sp, #720]\n"
        "  ldp q30, q31, [sp, #752]\n  ldr x0, [sp, #256]\n  msr nzcv, x0\n  ldp x0, x1, [sp, #128]\n  str x0, [sp, #800]\n  str x1, [sp, #808]\n"
        "  ldp x18, x19, [sp, #144]\n  ldp x20, x21, [sp, #160]\n  ldp x22, x23, [sp, #176]\n  ldp x24, x25, [sp, #192]\n  ldp x26, x27, [sp, #208]\n"
        "  ldp x28, x29, [sp, #224]\n  ldr x30, [sp, #240]\n  ldr x16, [sp, #784]\n"
        "  ldp x0, x1, [sp, #0]\n  ldp x2, x3, [sp, #16]\n  ldp x4, x5, [sp, #32]\n  ldp x6, x7, [sp, #48]\n  ldp x8, x9, [sp, #64]\n  ldp x10, x11, [sp, #80]\n"
        "  ldp x12, x13, [sp, #96]\n  ldp x14, x15, [sp, #112]\n  add sp, sp, #800\n  br x16\n");
// clang-format on
