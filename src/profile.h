/* Sampling (profile.c) for the developer socket's profile: which of main's code runs, counted with its callers. */
#pragma once
#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint32_t key; /* main offset + 1 (0: empty) */
    uint32_t count;
} ProfileBucket;

typedef struct {
    ProfileBucket *table; /* in: room for size buckets (a power of two) */
    size_t size;
    uint64_t ticks, stacks; /* out: the ticks run, the thread stacks seen in main */
    int full;               /* 1: the table filled up, some addresses not counted */
} ProfileResult;

/* For seconds at hz, every thread but this one stopped a moment: its pc and the return addresses of its frame
   pointers' chain counted when inside main's code [main, main + text) (each address once per stack). 1, or 0 when the
   arguments do not do. */
int profile_run(uint64_t main, uint64_t text, double seconds, double hz, ProfileResult *r);
