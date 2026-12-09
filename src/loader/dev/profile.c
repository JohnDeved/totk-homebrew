/* Sampling profiles (profile.h): at each tick every thread is suspended for a moment, its registers read and its frame
   pointers followed (fault-safe reads), then resumed. Nothing here allocates or takes a lock while a thread is
   stopped. */
#include "loader/dev/profile.h"

#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <time.h>
#include <unistd.h>

enum {
    DEPTH = 32, /* frames followed per stack */
};

/* one more for the address (a main offset) */
static void count(ProfileResult *r, uint32_t off) {
    const uint32_t key = off + 1;
    for (size_t i = ((size_t)key * 2654435761U) & (r->size - 1), n = 0; n < r->size; i = (i + 1) & (r->size - 1), n++) {
        if (r->table[i].key == key) {
            r->table[i].count++;
            return;
        }
        if (!r->table[i].key) {
            r->table[i].key = key;
            r->table[i].count = 1;
            return;
        }
    }
    r->full = 1;
}

/* the addresses of one stack inside main, each once */
static void count_stack(ProfileResult *r, const uint64_t *at, int n, uint64_t main, uint64_t text) {
    int any = 0;
    for (int i = 0; i < n; i++) {
        int seen = at[i] < main || at[i] >= main + text;
        for (int j = 0; j < i && !seen; j++) {
            seen = at[j] == at[i];
        }
        if (!seen) {
            count(r, (uint32_t)(at[i] - main));
            any = 1;
        }
    }
    r->stacks += (uint64_t)any;
}

/* one thread stopped: its pc, then each frame's return address (less 4: the call) */
static void sample(thread_t t, ProfileResult *r, uint64_t main, uint64_t text) {
    uint64_t at[DEPTH + 1];
    int n = 0;
    arm_thread_state64_t s;
    mach_msg_type_number_t k = ARM_THREAD_STATE64_COUNT;
    if (thread_suspend(t) != KERN_SUCCESS) {
        return;
    }
    if (thread_get_state(t, ARM_THREAD_STATE64, (thread_state_t)&s, &k) == KERN_SUCCESS) {
        uint64_t fp = arm_thread_state64_get_fp(s);
        at[n++] = arm_thread_state64_get_pc(s);
        while (n <= DEPTH && fp) {
            uint64_t fr[2];
            mach_vm_size_t got = 0;
            if (mach_vm_read_overwrite(mach_task_self(), fp, 16, (mach_vm_address_t)(uintptr_t)fr, &got) != KERN_SUCCESS
                || fr[0] <= fp) {
                break;
            }
            at[n++] = fr[1] - 4;
            fp = fr[0];
        }
    }
    (void)thread_resume(t);
    count_stack(r, at, n, main, text);
}

static uint64_t now_ns(void) {
    struct timespec ts;
    (void)clock_gettime(CLOCK_MONOTONIC, &ts);
    return ((uint64_t)ts.tv_sec * 1000000000ULL) + (uint64_t)ts.tv_nsec;
}

/* one tick: every thread but this one */
static void tick(ProfileResult *r, uint64_t main, uint64_t text) {
    thread_act_array_t list = NULL;
    mach_msg_type_number_t n = 0;
    if (task_threads(mach_task_self(), &list, &n) != KERN_SUCCESS) {
        return;
    }
    const thread_t self = mach_thread_self();
    for (mach_msg_type_number_t i = 0; i < n; i++) {
        if (list[i] != self) {
            sample(list[i], r, main, text);
        }
        (void)mach_port_deallocate(mach_task_self(), list[i]);
    }
    (void)mach_port_deallocate(mach_task_self(), self);
    (void)vm_deallocate(mach_task_self(), (vm_address_t)list, n * sizeof *list);
    r->ticks++;
}

int profile_run(uint64_t main, uint64_t text, double seconds, double hz, ProfileResult *r) {
    if (!main || !r->size || (r->size & (r->size - 1)) || seconds <= 0 || hz <= 0 || hz > 2000) {
        return 0;
    }
    const uint64_t period = (uint64_t)(1e9 / hz);
    const uint64_t end = now_ns() + (uint64_t)(seconds * 1e9);
    for (uint64_t next = now_ns(); now_ns() < end; next += period) {
        tick(r, main, text);
        const uint64_t t = now_ns();
        if (next + period > t) {
            (void)usleep((useconds_t)((next + period - t) / 1000));
        }
    }
    return 1;
}
