/* Hardware watchpoints (watchpoint.c) for the developer socket's watchw. */
#pragma once
#include <stdint.h>

enum {
    WATCH_MOST = 4, /* the CPU's watchpoint registers used */
};

typedef struct {
    uint64_t address, pc, lr, tid; /* the address accessed, where, the caller, the thread */
    uint64_t x[29];
    uint64_t bt[8];
    int nbt;
} WatchHit;

typedef struct {
    WatchHit *hits; /* in: room for n hits */
    int n;
    int found;  /* out: the accesses kept (each thread's first) */
    int set_on; /* the threads the watchpoint was set on, and those that refused it */
    int failed_on;
    int own;         /* threads with their own breakpoint handler (they would get the exception first) */
    int task_before; /* 1: the task had a breakpoint handler before (ours is put in front of it, then given back) */
} WatchResult;

/* Watch [at[i], at[i] + size) (up to WATCH_MOST addresses; size 1, 2, 4 or 8, aligned) for loads (lsc 1), stores (2) or
   both (3) on every thread for seconds, into r: 1, or 0 when it cannot be set up. */
int watch_run(const uint64_t *at, int nat, unsigned size, unsigned lsc, double seconds, WatchResult *r);
