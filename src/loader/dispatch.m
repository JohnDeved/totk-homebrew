/* The stable dispatchers: the game's GetNpadStates imports, upstream's prompt drawing, the DualSense trigger calls. */

#include "loader/internal.h"

/* ---- the stable dispatchers ---- */
typedef int (*NpadFn)(ZNNpad *, int, const uint32_t *);

static NpadFn npad_orig[5];

static int npad(int i, ZNNpad *o, int max, const uint32_t *id) {
    const int n = npad_orig[i](o, max, id);
    Handlers *h = hs();
    dev_pad(i, n, o);    /* the developer's buttons first, as a controller's: the panel and the mods see them */
    ui_pad(i, n, o);     /* then the panel: while it is open the mods (and the game) get a pad at rest */
    pad_takers(i, n, o); /* then the libraries that take it */
    for (int k = 0; k < h->n[H_PAD]; k++) {
        ((PadFn)h->fn[H_PAD][k])(i, n, o);
    }
    return n;
}

#define NPAD(i)                                                  \
    static int npad##i(ZNNpad *o, int max, const uint32_t *id) { \
        return npad(i, o, max, id);                              \
    }

NPAD(0) NPAD(1) NPAD(2) NPAD(3) NPAD(4) void zn_key(int code) {
    Handlers *h = hs();
    inputs_key(code);
    for (int k = 0; k < h->n[H_KEY]; k++) {
        ((KeyFn)h->fn[H_KEY][k])(code);
    }
}

void zn_tick(const ZNPad *pads, int n) {
    Handlers *h = hs();
    inputs_tick(pads, n);
    for (int k = 0; k < h->n[H_TICK]; k++) {
        ((TickFn)h->fn[H_TICK][k])(pads, n);
    }
}

typedef int (*DrawFn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);

static DrawFn draw_original;

static int draw(const void *b, unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    int device = 0;
    Handlers *x = hs();
    if (b) {
        memcpy(&device, b, sizeof device);
    }
    for (int k = 0; k < x->n[H_PROMPT]; k++) {
        const int r = ((PromptFn)x->fn[H_PROMPT][k])(device, cp);
        if (r >= 0) {
            return r;
        }
    }
    static atomic_int told;
    if (!atomic_exchange(&told, 1)) {
        say("prompts: upstream draws device %d's prompts itself", device);
    }
    return draw_original(b, cp, px, w, h, stride);
}

void (*slope_imp)(id, SEL, float, float, float, float);

void (*off_imp)(id, SEL);

static void slope_call(void *t, float s, float e, float lo, float hi) {
    slope_imp(
        (__bridge id)t,
        @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:),
        s,
        e,
        lo,
        hi
    );
}

void slope(id self, SEL cmd, float s, float e, float lo, float hi) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_SLOPE]; k++) {
        if (((SlopeFn)h->fn[H_SLOPE][k])((__bridge void *)self, s, e, lo, hi, slope_call)) {
            return;
        }
    }
    slope_imp(self, cmd, s, e, lo, hi);
}

void off(id self, SEL cmd) {
    Handlers *h = hs();
    for (int k = 0; k < h->n[H_OFF]; k++) {
        ((OffFn)h->fn[H_OFF][k])((__bridge void *)self);
    }
    off_imp(self, cmd);
}

/* the developer socket's stand-in trigger (its address): the handlers run as the game's call runs them, its own effect
   a log line (tests without a DualSense) */
static char stand_in;

static void stand_in_slope(void *t, float s, float e, float lo, float hi) {
    say("dualsense: effect slope %.3f %.3f %.3f %.3f (stand-in %p)", (double)s, (double)e, (double)lo, (double)hi, t);
}

void zn_dualsense_simulate(int on, float s, float e, float lo, float hi) {
    Handlers *h = hs();
    if (!on) {
        for (int k = 0; k < h->n[H_OFF]; k++) {
            ((OffFn)h->fn[H_OFF][k])(&stand_in);
        }
        say("dualsense: effect off (stand-in %p)", (void *)&stand_in);
        return;
    }
    for (int k = 0; k < h->n[H_SLOPE]; k++) {
        if (((SlopeFn)h->fn[H_SLOPE][k])(&stand_in, s, e, lo, hi, stand_in_slope)) {
            return;
        }
    }
    stand_in_slope(&stand_in, s, e, lo, hi);
}

/* GetNpadStates' slots (JoyDual FullKey JoyLeft JoyRight Handheld), through npad */
static void wrap_npad(void) {
    static const uint64_t slot[5] = {
        0x398b590,
        0x398b598,
        0x398b5a0,
        0x398b5a8,
        0x398b5b0,
    };
    static const NpadFn wrap[5] = {npad0, npad1, npad2, npad3, npad4};
    for (int i = 0; i < 5; i++) {
        uint64_t p = 0;
        memcpy(&p, main_base + slot[i], 8);
        npad_orig[i] = (NpadFn)(uintptr_t)p;
        if (p) {
            const uint64_t w = (uint64_t)(uintptr_t)wrap[i];
            write_main(slot[i], (const uint8_t *)&w, 8);
        }
    }
}

/* The word at target, in upstream's code: written through a private copy of its page. */
static void code_word(uint8_t *target, uint32_t w) {
    const mach_vm_size_t size = (mach_vm_size_t)getpagesize();
    const mach_vm_address_t page = (uint64_t)(uintptr_t)target & ~(size - 1);
    if (mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY)) {
        say("loader: upstream's prompt drawing left alone (its page stays read only)");
        return;
    }
    __atomic_store_n((uint32_t *)(uintptr_t)target, w, __ATOMIC_RELEASE);
    mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
    sys_icache_invalidate(target, 4);
}

/* The replacement stub and trampoline for target, in near (a page within a branch of it), and target's first word a
   branch there. NULL, or why not. */
static const char *prompt_stub(uint8_t *near, uint8_t *target) {
    const uint64_t t = (uint64_t)(uintptr_t)target;
    const uint64_t stub = (uint64_t)(uintptr_t)near;
    uint32_t stub_w[ZN_JUMP / 4];
    uint32_t tramp_w[ZN_TRAMP / 4];
    uint32_t w = 0;
    if (near == MAP_FAILED) {
        return "no page";
    }
    if ((stub > t ? stub - t : t - stub) >= (1ULL << 27) - 64) {
        return "no page within a branch";
    }
    memcpy(&w, target, 4);
    if (!zn_tramp_build(tramp_w, stub + ZN_JUMP, t, w)) {
        return "its first instruction cannot move";
    }
    zn_jump_build(stub_w, (uint64_t)(uintptr_t)draw);
    memcpy(near, stub_w, ZN_JUMP);
    memcpy(near + ZN_JUMP, tramp_w, ZN_TRAMP);
    mprotect(near, 0x4000, PROT_READ | PROT_EXEC);
    sys_icache_invalidate(near, ZN_JUMP + ZN_TRAMP);
    draw_original = (DrawFn)(uintptr_t)(stub + ZN_JUMP);
    code_word(target, a64_b(t, stub));
    return NULL;
}

/* upstream's prompt drawing: its first word becomes a branch to a stub in a page mapped within a branch of it (the
   trampoline goes on at +4, so only that word may change) */
static void wrap_prompt_draw(void) {
    uint8_t *target = dlsym(RTLD_DEFAULT, "runtime_prompt_draw");
    if (!target) {
        return;
    }
    void *hint = (void *)(uintptr_t)((uint64_t)(uintptr_t)target & ~0x3fffULL);
    uint8_t *near = mmap(hint, 0x4000, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    const char *why = prompt_stub(near, target);
    if (!why) {
        return;
    }
    if (near != MAP_FAILED) {
        munmap(near, 0x4000);
    }
    say("loader: upstream's prompt drawing left alone (%s)", why);
}

/* the runner in (its chain is the loader's alone until a mod hooks there too), the names read */
void install_core(void) {
    loader_base = image_of((const void *)install_core);
    names_read();
    pthread_mutex_lock(&lock);
    if (word(RUNNER_SITE) != RUNNER_WORD || hook_site(RUNNER_SITE) < 0) {
        say("the runner's place main+%#x is not 1.4.3's: no game-thread work, no frame handlers", RUNNER_SITE);
    } else {
        core_hooks[ncore_hooks++] = (typeof(core_hooks[0])){RUNNER_SITE, runner};
        rebuild_chains();
    }
    pthread_mutex_unlock(&lock);
}

void install_dispatchers(void) {
    wrap_npad();
    wrap_prompt_draw();
    game_input_fn = dlsym(RTLD_DEFAULT, "runtime_gamepad_game_input");
}
