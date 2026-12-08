/* The hook engine (hook.c) for the loader: a site's stub and record, a function's replacement stub and trampoline. */
#pragma once
#include "hb.h"

typedef struct {
    void (*fn)(HBContext *); /* the mod's function (swapped by a commit; NULL: the instruction alone) */
    uint64_t back, next;     /* the stub's ways on: the moved instruction, or past it (skip) */
} HBHookRecord;

/* The hook stub (80 bytes) for the instruction w at pc, placed at stub. 1, or 0 when the instruction cannot move. */
int hb_hook_build(uint32_t out[20], uint64_t stub, uint64_t pc, uint32_t w, HBHookRecord *rec, const void *entry);
/* A replacement's stub (16 bytes) and trampoline (32 bytes, at tramp) for the function at func. 1, or 0. */
int hb_replace_build(
    uint32_t stub_out[4],
    uint32_t tramp_out[8],
    uint64_t tramp,
    uint64_t func,
    uint32_t w,
    const void *with
);
/* The stubs' common entry: every register into an HBContext, the record's function, the registers back. */
void hb_hook_entry(void);
