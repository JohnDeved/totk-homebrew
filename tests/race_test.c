/* A chain's swap while its site runs (make test; built with the thread sanitizer). One thread calls a hooked function
   nonstop; the other publishes the site's chain as one with a handler or none (the instruction alone), as a reload's
   commit does, 100000 times. Every call must give one of the two results. */
#include "../src/hook.h"

#include <libkern/OSCacheControl.h>
#include <pthread.h>
#include <stdlib.h>
#include <sys/mman.h>

enum {
    SIZE = 0x8000, /* the function, then the shared pieces at SHARED and its stub at STUB */
    SHARED = 0x3000,
    STUB = 0x4000,
    SWAPS = 100000,
    PAUSE = 200, /* spins between swaps: calls in between */
};

typedef struct {
    unsigned long with, without, wrong;
} Counts;

static HBHookRecord record;
static uint64_t (*hooked)(uint64_t);
static int done;

static void handler(HBContext *c) {
    c->x[0] += 100;
}

static void *caller(void *arg) {
    Counts *n = arg;
    for (uint64_t i = 0; !__atomic_load_n(&done, __ATOMIC_ACQUIRE); i++) {
        const uint64_t r = hooked(i);
        if (r == i + 1) {
            n->without++;
        } else if (r == i + 101) {
            n->with++;
        } else {
            n->wrong++;
        }
    }
    return NULL;
}

/* add x0, x0, #1 / ret, hooked on its first instruction: 1, or 0 */
static int place(uint8_t *mem) {
    const uint32_t words[] = {0x91000400U, 0xd65f03c0U};
    const uint64_t f = (uint64_t)(uintptr_t)mem;
    const uint64_t shared = (uint64_t)(uintptr_t)(mem + SHARED);
    const uint64_t stub = (uint64_t)(uintptr_t)(mem + STUB);
    uint32_t sh[HB_SHARED / 4] = {0};
    uint32_t out[HB_STUB / 4] = {0};
    memcpy(mem, words, sizeof words);
    hb_shared_build(sh, shared, (const void *)hb_hook_entry);
    memcpy(mem + SHARED, sh, sizeof sh);
    if (!hb_hook_build(out, stub, f, words[0], &record, shared)) {
        return 0;
    }
    memcpy(mem + STUB, out, sizeof out);
    const uint32_t b = a64_b(f, stub);
    memcpy(mem, &b, 4);
    hooked = (uint64_t (*)(uint64_t))(uintptr_t)f;
    const int ok = mprotect(mem, SIZE, PROT_READ | PROT_EXEC) == 0;
    sys_icache_invalidate(mem, SIZE);
    return ok;
}

int main(void) {
    Counts n = {0};
    pthread_t t = NULL;
    uint8_t *mem = mmap(NULL, SIZE, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    if (mem == MAP_FAILED || !place(mem) || pthread_create(&t, NULL, caller, &n) != 0) {
        (void)printf("FAIL: not set up\n");
        return 1;
    }
    HBChain *with = calloc(1, sizeof *with + sizeof(HBLink));
    with->n = 1;
    with->e[0] = (HBLink){handler, HB_LINK_BEFORE};
    for (int i = 0; i < SWAPS; i++) {
        atomic_store_explicit(&record.chain, (i & 1) ? NULL : with, memory_order_release);
        for (volatile int k = 0; k < PAUSE; k++) {
        }
    }
    __atomic_store_n(&done, 1, __ATOMIC_RELEASE);
    (void)pthread_join(t, NULL);
    (void)printf("calls: %lu with the handler, %lu without, %lu wrong\n", n.with, n.without, n.wrong);
    (void)printf("%s\n", n.wrong ? "FAIL" : "ok: 100000 swaps, no wrong result, no crash");
    return n.wrong != 0;
}
