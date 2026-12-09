/* Main, its writable view, and the veneer space (near main's code and far), given back after a grace period. */

#include "loader/internal.h"

/* ---- main, its writable view, the veneer space ---- */
int region(mach_vm_address_t *a, mach_vm_size_t *size, vm_prot_t *prot) {
    vm_region_basic_info_data_64_t info;
    mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64;
    mach_port_t obj = 0;
    if (mach_vm_region(mach_task_self(), a, size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj)) {
        return 0;
    }
    *prot = info.protection;
    return 1;
}

uint32_t word(uint64_t off) {
    uint32_t w = 0;
    memcpy(&w, main_base + off, 4);
    return w;
}

/* the executable region with 1.4.3's words at two of three patch sites */
uint8_t *find_main(void) {
    mach_vm_address_t a = 0;
    mach_vm_size_t size = 0;
    vm_prot_t prot = 0;
    for (; region(&a, &size, &prot); a += size) {
        const uint8_t *p = (const uint8_t *)(uintptr_t)a;
        uint32_t w[3];
        if (prot != (VM_PROT_READ | VM_PROT_EXECUTE) || size < TEXT) {
            continue;
        }
        memcpy(&w[0], p + 0x20fc7fc, 4);
        memcpy(&w[1], p + 0x2b5050, 4);
        memcpy(&w[2], p + 0x91a954, 4);
        if ((w[0] == 0x35000308U) + (w[1] == 0xbd46f400U) + (w[2] == 0x6db82bebU) >= 2) {
            return (uint8_t *)(uintptr_t)a;
        }
    }
    return NULL;
}

static mach_vm_address_t alias(mach_vm_address_t at, mach_vm_size_t size) {
    mach_vm_address_t v = 0;
    vm_prot_t cur = 0;
    vm_prot_t max = 0;
    if (mach_vm_remap(
            mach_task_self(),
            &v,
            size,
            0,
            VM_FLAGS_ANYWHERE,
            mach_task_self(),
            at,
            FALSE,
            &cur,
            &max,
            VM_INHERIT_NONE
        )
        || mach_vm_protect(mach_task_self(), v, size, FALSE, VM_PROT_READ | VM_PROT_WRITE)) {
        return 0;
    }
    return v;
}

/* A free gap of `want` bytes where every instruction of main's code is within a branch's reach: the veneer space. */
static int gap(size_t want) {
    const uint64_t lo = (uint64_t)(uintptr_t)main_base;
    const uint64_t reach = (1ULL << 27) - 0x1000;
    const uint64_t first = lo + TEXT > reach ? lo + TEXT - reach : 0;
    const uint64_t last = lo + reach - want;
    mach_vm_address_t a = first;
    mach_vm_address_t g = first;
    mach_vm_size_t size = 0;
    vm_prot_t prot = 0;
    for (;; g = a = a + size) {
        const int more = region(&a, &size, &prot);
        mach_vm_address_t at = ((g > first ? g : first) + 0x3fff) & ~(mach_vm_address_t)0x3fff;
        if (at + want <= (more ? a : last + want) && at <= last
            && !mach_vm_allocate(mach_task_self(), &at, want, VM_FLAGS_FIXED)) {
            mach_vm_protect(mach_task_self(), at, want, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
            arena = at;
            arena_view = alias(at, want);
            room = want;
            return arena_view != 0;
        }
        if (!more || a > last) {
            return 0;
        }
    }
}

/* The zero words from s on (up to end): their bytes. */
static size_t zeros_from(size_t s, size_t end) {
    size_t e = s;
    while (e < end && !word(e)) {
        e += 4;
    }
    return e - s;
}

/* The longest zero run in the image's tail (upstream's patches are in before us, so their words are not zero), else
   the code's padding, as the veneer space. 0: under 1 KiB. */
static int zero_space(void) {
    size_t best = 0;
    size_t at0 = 0;
    for (size_t s = MAIN_TAIL; s < MAIN_TAIL_END;) {
        const size_t len = zeros_from(s, MAIN_TAIL_END);
        if (len > best) {
            best = len;
            at0 = s;
        }
        s += len + 4;
    }
    if (best < 1024) {
        at0 = MAIN_PAD;
        best = zeros_from(MAIN_PAD, MAIN_PAD_END);
    }
    const uint64_t lo = (uint64_t)(uintptr_t)main_base;
    arena = lo + ((at0 + 15) & ~(size_t)15);
    arena_view = view + (arena - lo);
    room = (best - ((arena - lo) - at0)) & ~(size_t)15;
    return room >= 1024;
}

/* The bytes for hook and replace stubs in a small space: half of it (the mods' veneers need about 600 bytes, twice
   that while a reload's old ones retire; a hook stub is 80, a replace 48), or ZONAI_STUBS's (research games
   without mods: traces' stubs), the veneers keeping 256 at least */
static size_t stub_bytes(void) {
    const char *e = zn_env("ZONAI_STUBS");
    const unsigned long long want = e ? strtoull(e, NULL, 10) : room / 2;
    if (want < 1024) {
        return 1024;
    }
    return (size_t)(want > room - 256 ? room - 256 : want);
}

static int far_space(void);

static int make_shared(void);

/* The veneer space: a gap (256, 64 or 16 KiB), else a zero run in main; main's writable view. */
int make_space(void) {
    view = alias((uint64_t)(uintptr_t)main_base, VIEW);
    if (!view) {
        return 0;
    }
    if (!gap(0x40000) && !gap(0x10000) && !gap(0x4000) && !zero_space()) {
        return 0;
    }
    vroom = room >= 0x10000 ? room / 4 * 3 : room - stub_bytes();
    perm_lo = room; /* the top: hook and replace stubs, for good */
    say("veneer space: %zu bytes for veneers, %zu for hook stubs", vroom, room - vroom);
    return far_space() && make_shared();
}

void put_raw(uint64_t at, const void *bytes, size_t n) {
    memcpy((void *)(uintptr_t)(arena_view + (at - arena)), bytes, n);
    sys_icache_invalidate((void *)(uintptr_t)at, n);
}

uint64_t perm_alloc(size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (perm_lo < vroom + bytes) {
        say("no stub space left (a restart gives it back)");
        return 0;
    }
    perm_lo -= bytes;
    return arena + perm_lo;
}

/* far code (trampolines, replacements' links): anywhere, run from its own mapping and written through an alias */
static mach_vm_address_t far_base, far_view;

static size_t far_used;

uint64_t shared_at; /* the hook stubs' shared pieces (the common entry's jump, the return way) */

static int far_space(void) {
    mach_vm_address_t a = 0;
    if (mach_vm_allocate(mach_task_self(), &a, FAR_SIZE, VM_FLAGS_ANYWHERE)) {
        return 0;
    }
    far_view = alias(a, FAR_SIZE);
    if (!far_view || mach_vm_protect(mach_task_self(), a, FAR_SIZE, FALSE, VM_PROT_READ | VM_PROT_EXECUTE)) {
        return 0;
    }
    far_base = a;
    return 1;
}

uint64_t far_alloc(size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (far_used + bytes > FAR_SIZE) {
        say("no far code space left (a restart gives it back)");
        return 0;
    }
    const uint64_t at = far_base + far_used;
    far_used += bytes;
    return at;
}

void far_put(uint64_t at, const void *bytes, size_t n) {
    memcpy((void *)(uintptr_t)(far_view + (at - far_base)), bytes, n);
    sys_icache_invalidate((void *)(uintptr_t)at, n);
}

/* a jump's target (its literal at +8), at once: near (in the veneer space) or far */
void jump_retarget(uint64_t jump, uint64_t to) {
    const int near = jump >= arena && jump < arena + room;
    uint64_t *lit = (uint64_t *)(uintptr_t)(near ? arena_view + (jump + 8 - arena) : far_view + (jump + 8 - far_base));
    __atomic_store_n(lit, to, __ATOMIC_RELEASE);
}

static int make_shared(void) {
    uint32_t w[ZN_SHARED / 4];
    shared_at = perm_alloc(ZN_SHARED);
    if (!shared_at) {
        return 0;
    }
    zn_shared_build(w, shared_at, (const void *)zn_hook_entry);
    put_raw(shared_at, w, sizeof w);
    return 1;
}

/* veneer blocks below: first fit, neighbours merged; a block no longer used comes back after half a second (five when
   it calls out with bl / blr: a thread may come back into it from the call) */
typedef struct {
    size_t off, size;
    uint64_t when;
    int calls;
} Range;

static Range free_ranges[BLOCKS], retired[BLOCKS];

static int nfree, nretired;

void range_free(size_t off, size_t size) {
    int i = 0;
    while (i < nfree && free_ranges[i].off < off) {
        i++;
    }
    if (nfree == BLOCKS) {
        say("veneer space: too many pieces (%zu bytes lost until a restart)", size);
        return;
    }
    memmove(&free_ranges[i + 1], &free_ranges[i], (size_t)(nfree - i) * sizeof *free_ranges);
    free_ranges[i] = (Range){off, size, 0, 0};
    nfree++;
    if (i + 1 < nfree && free_ranges[i].off + free_ranges[i].size == free_ranges[i + 1].off) {
        free_ranges[i].size += free_ranges[i + 1].size;
        memmove(&free_ranges[i + 1], &free_ranges[i + 2], (size_t)(nfree - i - 2) * sizeof *free_ranges);
        nfree--;
    }
    if (i > 0 && free_ranges[i - 1].off + free_ranges[i - 1].size == free_ranges[i].off) {
        free_ranges[i - 1].size += free_ranges[i].size;
        memmove(&free_ranges[i], &free_ranges[i + 1], (size_t)(nfree - i - 1) * sizeof *free_ranges);
        nfree--;
    }
}

uint64_t block_alloc(size_t bytes) {
    const uint64_t now = zn_now_ns();
    for (int i = 0; i < nretired;) {
        if (now - retired[i].when >= (retired[i].calls ? 5000000000ULL : 500000000ULL)) {
            range_free(retired[i].off, retired[i].size);
            retired[i] = retired[--nretired];
        } else {
            i++;
        }
    }
    for (int i = 0; i < nfree; i++) {
        if (free_ranges[i].size >= bytes) {
            const uint64_t at = arena + free_ranges[i].off;
            free_ranges[i].off += bytes;
            free_ranges[i].size -= bytes;
            if (!free_ranges[i].size) {
                memmove(&free_ranges[i], &free_ranges[i + 1], (size_t)(nfree - i - 1) * sizeof *free_ranges);
                nfree--;
            }
            return at;
        }
    }
    return 0;
}

void block_retire(uint64_t at, size_t size, int calls) {
    if (nretired == BLOCKS) {
        say("veneer space: too many retired pieces (%zu bytes lost until a restart)", size);
        return;
    }
    retired[nretired++] = (Range){at - arena, size, zn_now_ns(), calls};
}
