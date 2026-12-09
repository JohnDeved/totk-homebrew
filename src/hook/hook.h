/* The hook engine (hook.c) for the loader. A site in main gets a small stub in reach of it; the stub enters the common
   entry, which runs the site's chain (every mod's hooks and prefixes there, in order), then the moved instruction (or
   not: skipped, or the function returned from), and arms the postfixes: the return address swapped for the postfix
   entry, the real one kept by stack pointer. A replaced function gets a stub to the chain's first replacement; each
   replacement's "original" is a link to the next one, the last to the trampoline (the moved first instruction, then
   on, from anywhere). */
#pragma once
#include <homebrew/hb.h>

#include <stdatomic.h>

enum {
    HB_STUB = 64,        /* a hook site's stub, at most */
    HB_SHARED = 32,      /* the shared pieces: the common entry's jump, the return way */
    HB_TRAMP = 64,       /* a trampoline, at most */
    HB_JUMP = 16,        /* ldr x16, literal / br x16 / literal */
    HB_SHADOW_WAYS = 64, /* postfix records per stripe (64 stripes) */
};

enum {
    HB_LINK_BEFORE,  /* a hook on the instruction, or a prefix: runs before it */
    HB_LINK_POSTFIX, /* runs when the function returns */
};

typedef struct {
    void (*fn)(HBContext *);
    int kind;
} HBLink;

typedef struct {
    int n, postfixes;
    HBLink e[];
} HBChain; /* a site's mods, in order; never freed (a postfix may still run one an old commit published) */

typedef struct {
    _Atomic(const HBChain *) chain; /* published by a commit; NULL: the instruction alone */
    uint64_t back, next, ret;       /* the ways on: the moved instruction; past it; back to the caller */
} HBHookRecord;

/* The shared pieces at `at` (HB_SHARED bytes, in reach of every site): +0 the common entry's jump, +16 the return way
   (ldp x16, x17 / ret). */
void hb_shared_build(uint32_t out[HB_SHARED / 4], uint64_t at, const void *entry);
/* A hook site's stub at `stub` for the instruction w at pc (shared: hb_shared_build's place): stp x16, x17 / ldr x16,
   the record / b shared; back: ldp / the moved instruction / b pc + 4; skip: ldp / b pc + 4; literals. Its size (a
   multiple of 16), or 0 when the instruction cannot move. */
size_t
hb_hook_build(uint32_t out[HB_STUB / 4], uint64_t stub, uint64_t pc, uint32_t w, HBHookRecord *rec, uint64_t shared);
/* A function's first instruction w (at func) moved to `tramp`, anywhere (x16 and x17 used, as a call allows), then on
   to func + 4: 1, or 0 when it cannot move. */
int hb_tramp_build(uint32_t out[HB_TRAMP / 4], uint64_t tramp, uint64_t func, uint32_t w);
/* A jump to `to` from anywhere (HB_JUMP bytes; its literal at +8). */
void hb_jump_build(uint32_t out[HB_JUMP / 4], uint64_t to);
/* The common entry: every register into an HBContext, the site's chain, the registers back, on. */
void hb_hook_entry(void);
/* Postfix records lost: the table full at a call (that call ran without its postfixes). */
unsigned hb_postfix_dropped(void);
