/* Hardware watchpoints (make test): a thread writes a value every 5 ms; a store watch on it catches that thread once,
   at the store in its loop, with the address written, and the thread goes on to the end. A load watch on another
   value nobody reads catches nothing. */
#include "loader/dev/watchpoint.h"

#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

enum {
    WRITES = 200,
};

static volatile uint32_t target;
static volatile uint32_t unread;
static volatile int writes_done;

static void *writer(void *arg) {
    (void)arg;
    for (uint32_t i = 0; i < WRITES; i++) {
        target = i;
        (void)usleep(5000);
    }
    writes_done = 1;
    return NULL;
}

int main(void) {
    WatchHit h[16];
    pthread_t t = NULL;
    int fails = 0;
    if (pthread_create(&t, NULL, writer, NULL) != 0) {
        return 1;
    }
    (void)usleep(20000);
    WatchResult stores = {.hits = h, .n = 8};
    WatchResult loads = {.hits = h + 8, .n = 8};
    const uint64_t store_at[2] = {(uint64_t)(uintptr_t)&unread, (uint64_t)(uintptr_t)&target};
    const uint64_t load_at[1] = {(uint64_t)(uintptr_t)&unread};
    const int armed = watch_run(store_at, 2, 4, 2, 0.3, &stores) && watch_run(load_at, 1, 4, 1, 0.1, &loads);
    const int k = stores.found;
    const int none = loads.found;
    (void)pthread_join(t, NULL);
    const int at_target = k >= 1 && h[0].address == (uint64_t)(uintptr_t)&target;
    fails += !armed || k != 1 || !at_target || none != 0 || !writes_done || target != WRITES - 1;
    (void)printf(
        "store watch: %d hits%s (pc %#llx); load watch: %d hits; writer finished: %s\n",
        k,
        at_target ? " at the value" : "",
        k ? (unsigned long long)h[0].pc : 0ULL,
        none,
        writes_done ? "yes" : "no"
    );
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails;
}
