/* hb.h's helpers for the libraries against a host here: places resolved by name (a missing one refused and logged),
   a sites table installed in order (stopped at a missing place), the vector registers, hb_every with threads asking at
   once, HB_LOCKED unlocking on an early return. Under the thread sanitizer. */
#include <homebrew/hb.h>

#include <stdarg.h>
#include <stdlib.h>

const HBHost *hb_host;
static int fails;
static char logged[512];
static char calls[512];

static void check(const char *what, int ok) {
    if (!ok) {
        fails++;
        (void)printf("FAIL %s\n", what);
    }
}

/* ---- the host: main at 0, so a place's "offset" is an address here ---- */
static int add_two(int x) {
    return x + 2;
}

static int original_fn(int x) {
    return x * 10;
}

static uint64_t sym(const char *name) {
    if (strcmp(name, "add_two") == 0) {
        return (uint64_t)(uintptr_t)add_two;
    }
    if (strcmp(name, "a_place") == 0) {
        return 0x1000;
    }
    return strcmp(name, "b_place") == 0 ? 0x2000 : 0;
}

static void note_call(const char *kind, uint64_t at) {
    const size_t used = strlen(calls);
    snprintf(calls + used, sizeof calls - used, "%s@%llx ", kind, (unsigned long long)at);
}

static int hook(uint64_t at, void (*fn)(HBContext *)) {
    (void)fn;
    note_call("hook", at);
    return 1;
}

static int after(uint64_t at, void (*fn)(HBContext *)) {
    (void)fn;
    note_call("after", at);
    return 1;
}

static void *replace(uint64_t at, const void *with) {
    (void)with;
    note_call("replace", at);
    return (void *)(uintptr_t)original_fn;
}

static void patch(uint64_t at, const void *bytes, size_t n) {
    uint32_t w = 0;
    memcpy(&w, bytes, n < 4 ? n : 4);
    note_call(w == HB_NOP ? "nop" : "patch", at);
}

static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    (void)vsnprintf(logged, sizeof logged, fmt, ap);
    va_end(ap);
}

static void each(HBContext *c) {
    (void)c;
}

static int mine(int x) {
    return x;
}

/* ---- places ---- */
#define GOOD(X, F) X(a_place) F(add_two, int, (int x)) X(b_place)
HB_PLACES(good, GOOD)
#define BAD(X, F) X(a_place) X(nope)
HB_PLACES(bad, BAD)

static void places(void) {
    check("places resolved", good_resolve() && good.at.a_place == 0x1000 && good.at.b_place == 0x2000);
    check("a function called by name", good.add_two && good.add_two(3) == 5);
    logged[0] = 0;
    check("a missing place refused", !bad_resolve());
    check("and logged by name", strstr(logged, "homebrew: no place nope") != NULL);
}

/* ---- sites ---- */
static int (*saved_original)(int);

static void sites(void) {
    static const HBSite ok[] = {
        HB_HOOK("a_place", each),
        HB_AFTER("b_place", each),
        HB_REPLACE("a_place", mine, &saved_original),
        HB_PATCH("b_place", HB_NOP),
    };
    calls[0] = 0;
    check("a table installed", hb_sites(ok, sizeof ok / sizeof ok[0]));
    check("in its order", strcmp(calls, "hook@1000 after@2000 replace@1000 nop@2000 ") == 0);
    check("the original kept", saved_original && saved_original(4) == 40);
    static const HBSite missing[] = {HB_HOOK("a_place", each), HB_HOOK("nope", each), HB_HOOK("b_place", each)};
    calls[0] = 0;
    logged[0] = 0;
    check("a missing place stops it", !hb_sites(missing, sizeof missing / sizeof missing[0]));
    check("the ones before it in, none after", strcmp(calls, "hook@1000 ") == 0 && strstr(logged, "nope"));
}

/* ---- registers ---- */
static void registers(void) {
    HBContext c;
    memset(&c, 0xff, sizeof c);
    hb_set_q_f(&c, 3, 1.5F);
    check("a float in s3", hb_q_f(&c, 3) == 1.5F && c.q[3][4] == 0 && c.q[3][15] == 0);
    hb_set_q_d(&c, 31, -2.25);
    check("a double in d31", hb_q_d(&c, 31) == -2.25 && c.q[31][8] == 0 && c.q[30][0] == 0xff);
}

/* ---- hb_every: threads at once, one gets it ---- */
enum {
    THREADS = 8,
    TRIES = 2000,
};

static _Atomic uint64_t last_time;
static _Atomic int got;

static void *ask(void *arg) {
    (void)arg;
    for (int i = 0; i < TRIES; i++) {
        if (hb_every(&last_time, HB_S(60))) {
            atomic_fetch_add(&got, 1);
        }
    }
    return NULL;
}

static void every(void) {
    pthread_t t[THREADS];
    atomic_store(&last_time, 0);
    for (int i = 0; i < THREADS; i++) {
        (void)pthread_create(&t[i], NULL, ask, NULL);
    }
    for (int i = 0; i < THREADS; i++) {
        (void)pthread_join(t[i], NULL);
    }
    check("hb_every: one of the threads in the period", atomic_load(&got) == 1);
    check("HB_MS, HB_S", HB_MS(4) == 4000000ULL && HB_S(2) == 2000000000ULL && hb_now_ns() > 0);
}

/* ---- HB_LOCKED ---- */
static pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;
static int counter;

static int locked_return(int early) {
    HB_LOCKED(&m) {
        counter++;
        if (early) {
            return 1;
        }
    }
    return 0;
}

static void locks(void) {
    check("a block run once", locked_return(0) == 0 && counter == 1);
    check("unlocked after it", pthread_mutex_trylock(&m) == 0 && pthread_mutex_unlock(&m) == 0);
    check("an early return", locked_return(1) == 1 && counter == 2);
    check("unlocked after that", pthread_mutex_trylock(&m) == 0 && pthread_mutex_unlock(&m) == 0);
}

int main(void) {
    static HBHost h;
    h.size = sizeof h;
    h.sym = sym;
    h.hook = hook;
    h.after = after;
    h.replace = replace;
    h.patch = patch;
    h.log = say;
    hb_host = &h;
    check("HB_HAS", HB_HAS(&h, post));
    places();
    sites();
    registers();
    every();
    locks();
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
