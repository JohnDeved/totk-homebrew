/* Hardware watchpoints for the developer socket (watchw): the CPU's debug registers on every thread of the game watch a
   few bytes; an access stops that thread with a breakpoint exception, caught here on a Mach exception port (the task's,
   for EXC_BREAKPOINT only, given back after), its registers and backtrace kept, the watchpoint taken off that thread
   so it goes on. Any other breakpoint exception is passed on (KERN_FAILURE: the next handler, then the signal). */
#include "loader/dev/watchpoint.h"

#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <stdatomic.h>
#include <string.h>
#include <unistd.h>

enum {
    EXC_ARM_DA_DEBUG_CODE = 0x102, /* a watchpoint (data abort, debug) */
    RAISE_ID = 2405,               /* mach_exception_raise */
    PAC_EL0 = 2 << 1,
    ENABLE = 1,
};

#pragma pack(push, 4)

typedef struct {
    mach_msg_header_t head;
    mach_msg_body_t body;
    mach_msg_port_descriptor_t thread;
    mach_msg_port_descriptor_t task;
    NDR_record_t ndr;
    exception_type_t exception;
    mach_msg_type_number_t ncode;
    int64_t code[2];
    mach_msg_trailer_t trailer;
} Request;

typedef struct {
    mach_msg_header_t head;
    NDR_record_t ndr;
    kern_return_t ret;
} Reply;

#pragma pack(pop)

static mach_port_t port;
static WatchHit *hits;
static uint64_t watched[WATCH_MOST]; /* the addresses, each in its own watchpoint register */
static int nwatched;
static int most;
static WatchResult *result;
static _Atomic int nhits;
static _Atomic int running;
static exception_mask_t old_masks[EXC_TYPES_COUNT];
static mach_port_t old_ports[EXC_TYPES_COUNT];
static exception_behavior_t old_behaviors[EXC_TYPES_COUNT];
static thread_state_flavor_t old_flavors[EXC_TYPES_COUNT];
static mach_msg_type_number_t nold;

/* the debug registers of one thread: watchpoints 0.. on watched[i] .. + size for the access kind, or off (lsc 0); 1
   when set */
static int set_watch(thread_t t, unsigned size, unsigned lsc) {
    arm_debug_state64_t d;
    mach_msg_type_number_t n = ARM_DEBUG_STATE64_COUNT;
    if (thread_get_state(t, ARM_DEBUG_STATE64, (thread_state_t)&d, &n) != KERN_SUCCESS) {
        memset(&d, 0, sizeof d);
    }
    for (int i = 0; i < WATCH_MOST; i++) {
        const uint64_t at = i < nwatched ? watched[i] : 0;
        const unsigned bas = ((1U << size) - 1) << (at & 7);
        d.__wvr[i] = at & ~7ULL;
        d.__wcr[i] = lsc && i < nwatched ? (bas << 5) | (lsc << 3) | PAC_EL0 | ENABLE : 0;
    }
    return thread_set_state(t, ARM_DEBUG_STATE64, (thread_state_t)&d, ARM_DEBUG_STATE64_COUNT) == KERN_SUCCESS;
}

static int threads_set, threads_failed, threads_own;

/* a thread with its own breakpoint handler (it gets the exception before the task's) */
static int own_handler(thread_t t) {
    exception_mask_t masks[EXC_TYPES_COUNT];
    mach_port_t ports[EXC_TYPES_COUNT];
    exception_behavior_t behaviors[EXC_TYPES_COUNT];
    thread_state_flavor_t flavors[EXC_TYPES_COUNT];
    mach_msg_type_number_t n = EXC_TYPES_COUNT;
    int own = 0;
    if (thread_get_exception_ports(t, EXC_MASK_BREAKPOINT, masks, &n, ports, behaviors, flavors) != KERN_SUCCESS) {
        return 0;
    }
    for (mach_msg_type_number_t i = 0; i < n; i++) {
        own |= MACH_PORT_VALID(ports[i]);
        if (MACH_PORT_VALID(ports[i])) {
            (void)mach_port_deallocate(mach_task_self(), ports[i]);
        }
    }
    return own;
}

/* every thread but this one */
static void set_all(unsigned size, unsigned lsc) {
    thread_act_array_t list = NULL;
    mach_msg_type_number_t n = 0;
    threads_set = 0;
    threads_failed = 0;
    threads_own = 0;
    if (task_threads(mach_task_self(), &list, &n) != KERN_SUCCESS) {
        return;
    }
    const thread_t self = mach_thread_self();
    for (mach_msg_type_number_t i = 0; i < n; i++) {
        if (list[i] != self) {
            const int ok = set_watch(list[i], size, lsc);
            threads_set += ok;
            threads_failed += !ok;
            threads_own += lsc && own_handler(list[i]);
        }
        (void)mach_port_deallocate(mach_task_self(), list[i]);
    }
    (void)mach_port_deallocate(mach_task_self(), self);
    (void)vm_deallocate(mach_task_self(), (vm_address_t)list, n * sizeof *list);
}

/* the thread stopped at a watchpoint: its registers and the frame pointers' return addresses */
static void keep_hit(thread_t t, uint64_t address) {
    arm_thread_state64_t s;
    mach_msg_type_number_t n = ARM_THREAD_STATE64_COUNT;
    const int k = atomic_fetch_add(&nhits, 1);
    if (k >= most || thread_get_state(t, ARM_THREAD_STATE64, (thread_state_t)&s, &n) != KERN_SUCCESS) {
        return;
    }
    WatchHit *h = &hits[k];
    memset(h, 0, sizeof *h);
    h->address = address;
    h->pc = arm_thread_state64_get_pc(s);
    h->lr = arm_thread_state64_get_lr(s);
    memcpy(h->x, s.__x, sizeof h->x);
    (void)pthread_threadid_np(pthread_from_mach_thread_np(t), &h->tid);
    uint64_t fp = arm_thread_state64_get_fp(s);
    while (h->nbt < 8 && fp) {
        uint64_t fr[2];
        mach_vm_size_t got = 0;
        if (mach_vm_read_overwrite(mach_task_self(), fp, 16, (mach_vm_address_t)(uintptr_t)fr, &got) != KERN_SUCCESS) {
            break;
        }
        h->bt[h->nbt++] = fr[1];
        if (fr[0] <= fp) {
            break;
        }
        fp = fr[0];
    }
}

/* one exception message: a watchpoint kept and taken off its thread (it goes on), anything else passed on */
static void handle(const Request *q) {
    Reply r;
    memset(&r, 0, sizeof r);
    const int ours = q->exception == EXC_BREAKPOINT && q->ncode >= 2 && q->code[0] == EXC_ARM_DA_DEBUG_CODE;
    if (ours) {
        keep_hit(q->thread.name, (uint64_t)q->code[1]);
        (void)set_watch(q->thread.name, 1, 0);
    }
    r.head.msgh_bits = MACH_MSGH_BITS(MACH_MSGH_BITS_REMOTE(q->head.msgh_bits), 0);
    r.head.msgh_remote_port = q->head.msgh_remote_port;
    r.head.msgh_size = sizeof r;
    r.head.msgh_id = q->head.msgh_id + 100;
    r.ndr = NDR_record;
    r.ret = ours ? KERN_SUCCESS : KERN_FAILURE;
    (void)mach_msg(&r.head, MACH_SEND_MSG, sizeof r, 0, MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);
    (void)mach_port_deallocate(mach_task_self(), q->thread.name);
    (void)mach_port_deallocate(mach_task_self(), q->task.name);
}

static void *serve(void *arg) {
    (void)arg;
    while (atomic_load(&running)) {
        Request q;
        memset(&q, 0, sizeof q);
        const kern_return_t k =
            mach_msg(&q.head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0, sizeof q, port, 100, MACH_PORT_NULL);
        if (k == KERN_SUCCESS && q.head.msgh_id == RAISE_ID) {
            handle(&q);
        }
    }
    return NULL;
}

/* the task's breakpoint exceptions to port (the old handlers kept): 1, or 0 */
static int take_exceptions(void) {
    if (mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE, &port) != KERN_SUCCESS
        || mach_port_insert_right(mach_task_self(), port, port, MACH_MSG_TYPE_MAKE_SEND) != KERN_SUCCESS) {
        return 0;
    }
    nold = EXC_TYPES_COUNT;
    if (task_swap_exception_ports(
            mach_task_self(),
            EXC_MASK_BREAKPOINT,
            port,
            (exception_behavior_t)(EXCEPTION_DEFAULT | MACH_EXCEPTION_CODES),
            THREAD_STATE_NONE,
            old_masks,
            &nold,
            old_ports,
            old_behaviors,
            old_flavors
        )
        != KERN_SUCCESS) {
        (void)mach_port_mod_refs(mach_task_self(), port, MACH_PORT_RIGHT_RECEIVE, -1);
        return 0;
    }
    result->task_before = 0;
    for (mach_msg_type_number_t i = 0; i < nold; i++) {
        result->task_before |= MACH_PORT_VALID(old_ports[i]);
    }
    return 1;
}

/* the old handlers back, the port gone */
static void give_back(void) {
    for (mach_msg_type_number_t i = 0; i < nold; i++) {
        (void)task_set_exception_ports(mach_task_self(), old_masks[i], old_ports[i], old_behaviors[i], old_flavors[i]);
    }
    (void)mach_port_mod_refs(mach_task_self(), port, MACH_PORT_RIGHT_RECEIVE, -1);
    (void)mach_port_deallocate(mach_task_self(), port);
}

int watch_run(const uint64_t *at, int nat, unsigned size, unsigned lsc, double seconds, WatchResult *r) {
    pthread_t server = NULL;
    if ((size != 1 && size != 2 && size != 4 && size != 8) || !lsc || lsc > 3 || nat < 1 || nat > WATCH_MOST) {
        return 0;
    }
    for (int i = 0; i < nat; i++) {
        if (at[i] & (size - 1)) {
            return 0;
        }
        watched[i] = at[i];
    }
    nwatched = nat;
    result = r;
    hits = r->hits;
    most = r->n;
    atomic_store(&nhits, 0);
    if (!take_exceptions()) {
        return 0;
    }
    atomic_store(&running, 1);
    (void)pthread_create(&server, NULL, serve, NULL);
    set_all(size, lsc);
    r->set_on = threads_set;
    r->failed_on = threads_failed;
    r->own = threads_own;
    (void)usleep((useconds_t)(seconds * 1e6));
    set_all(size, 0);
    (void)usleep(200000); /* exceptions already raised are still answered */
    give_back();
    atomic_store(&running, 0);
    (void)pthread_join(server, NULL);
    const int k = atomic_load(&nhits);
    r->found = k < r->n ? k : r->n;
    return 1;
}
