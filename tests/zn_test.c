/* zonai.h's helpers for the libraries against a host here: places resolved by name (a missing one refused and logged),
   a sites table installed in order (stopped at a missing place), the vector registers, zn_every with threads asking at
   once, ZN_LOCKED unlocking on an early return (a mutex, an unfair lock), an optional site left out. Under the thread
   sanitizer. */
#include <zonai/vec.h>
#include <zonai/zonai.h>

#include <stdarg.h>
#include <stdlib.h>

const ZNHost *zn_host;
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

static int hook(uint64_t at, void (*fn)(ZNContext *)) {
    (void)fn;
    note_call("hook", at);
    return 1;
}

static int after(uint64_t at, void (*fn)(ZNContext *)) {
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
    note_call(w == ZN_NOP ? "nop" : "patch", at);
}

static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void say(const char *fmt, ...) {
    va_list ap = NULL;
    va_start(ap, fmt);
    (void)vsnprintf(logged, sizeof logged, fmt, ap);
    va_end(ap);
}

static void each(ZNContext *c) {
    (void)c;
}

static int mine(int x) {
    return x;
}

/* ---- places ---- */
#define GOOD(X, F) X(a_place) F(add_two, int, (int x)) X(b_place)
ZN_PLACES(good, GOOD)
#define BAD(X, F) X(a_place) X(nope)
ZN_PLACES(bad, BAD)

static void places(void) {
    check("places resolved", good_resolve() && good.at.a_place == 0x1000 && good.at.b_place == 0x2000);
    check("a function called by name", good.add_two && good.add_two(3) == 5);
    logged[0] = 0;
    check("a missing place refused", !bad_resolve());
    check("and logged by name", strstr(logged, "zonai: no place nope") != NULL);
}

/* ---- sites ---- */
static int (*saved_original)(int);

static void sites(void) {
    static const ZNSite ok[] = {
        ZN_HOOK("a_place", each),
        ZN_AFTER("b_place", each),
        ZN_REPLACE("a_place", mine, &saved_original),
        ZN_PATCH("b_place", ZN_NOP),
    };
    calls[0] = 0;
    check("a table installed", zn_sites(ok, sizeof ok / sizeof ok[0]));
    check("in its order", strcmp(calls, "hook@1000 after@2000 replace@1000 nop@2000 ") == 0);
    check("the original kept", saved_original && saved_original(4) == 40);
    static const ZNSite missing[] = {ZN_HOOK("a_place", each), ZN_HOOK("nope", each), ZN_HOOK("b_place", each)};
    calls[0] = 0;
    logged[0] = 0;
    check("a missing place stops it", !zn_sites(missing, sizeof missing / sizeof missing[0]));
    check("the ones before it in, none after", strcmp(calls, "hook@1000 ") == 0 && strstr(logged, "nope"));
    static const ZNSite optional[] = {
        ZN_HOOK("a_place", each),
        ZN_HOOK("nope", each, ZN_OPTIONAL),
        ZN_HOOK("b_place", each),
    };
    calls[0] = 0;
    logged[0] = 0;
    check("a missing optional place does not", zn_sites(optional, sizeof optional / sizeof optional[0]));
    check(
        "the others in, it logged as left out",
        strcmp(calls, "hook@1000 hook@2000 ") == 0 && strstr(logged, "nope") && strstr(logged, "left out")
    );
}

/* ---- registers ---- */
static void registers(void) {
    ZNContext c;
    memset(&c, 0xff, sizeof c);
    zn_set_q_f(&c, 3, 1.5F);
    check("a float in s3", zn_q_f(&c, 3) == 1.5F && c.q[3][4] == 0 && c.q[3][15] == 0);
    zn_set_q_d(&c, 31, -2.25);
    check("a double in d31", zn_q_d(&c, 31) == -2.25 && c.q[31][8] == 0 && c.q[30][0] == 0xff);
}

/* ---- zn_every: threads at once, one gets it ---- */
enum {
    THREADS = 8,
    TRIES = 2000,
};

static _Atomic uint64_t last_time;
static _Atomic int got;

static void *ask(void *arg) {
    (void)arg;
    for (int i = 0; i < TRIES; i++) {
        if (zn_every(&last_time, ZN_S(60))) {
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
    check("zn_every: one of the threads in the period", atomic_load(&got) == 1);
    check("ZN_MS, ZN_S", ZN_MS(4) == 4000000ULL && ZN_S(2) == 2000000000ULL && zn_now_ns() > 0);
}

/* ---- ZN_LOCKED ---- */
static pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;
static os_unfair_lock unfair = OS_UNFAIR_LOCK_INIT;
static int counter;

static int locked_return(int early) {
    ZN_LOCKED(&m) {
        counter++;
        if (early) {
            return 1;
        }
    }
    return 0;
}

static int unfair_return(int early) {
    ZN_LOCKED(&unfair) {
        os_unfair_lock_assert_owner(&unfair);
        counter++;
        if (early) {
            return 1;
        }
    }
    return 0;
}

static int unfair_free(void) {
    if (!os_unfair_lock_trylock(&unfair)) {
        return 0;
    }
    os_unfair_lock_unlock(&unfair);
    return 1;
}

static void locks(void) {
    check("a block run once", locked_return(0) == 0 && counter == 1);
    check("unlocked after it", pthread_mutex_trylock(&m) == 0 && pthread_mutex_unlock(&m) == 0);
    check("an early return", locked_return(1) == 1 && counter == 2);
    check("unlocked after that", pthread_mutex_trylock(&m) == 0 && pthread_mutex_unlock(&m) == 0);
    check("an unfair lock: a block run once", unfair_return(0) == 0 && counter == 3 && unfair_free());
    check("an unfair lock: an early return", unfair_return(1) == 1 && counter == 4 && unfair_free());
}

/* ---- vec.h ---- */
static int near(double a, double b) {
    return fabs(a - b) < 1e-9;
}

static int near3(ZNVec3 a, double x, double y, double z) {
    return near(a.x, x) && near(a.y, y) && near(a.z, z);
}

static void vectors(void) {
    const ZNVec3 a = zn_v3(1, 2, 3);
    const ZNVec3 b = zn_v3(-4, 0.5, 2);
    check(
        "add, sub, scale",
        near3(zn_v3_add(a, b), -3, 2.5, 5) && near3(zn_v3_sub(a, b), 5, 1.5, 1) && near3(zn_v3_scale(a, 2), 2, 4, 6)
    );
    check("dot, cross", near(zn_v3_dot(a, b), 3) && near3(zn_v3_cross(zn_v3(1, 0, 0), zn_v3(0, 1, 0)), 0, 0, 1));
    check("len, norm", near(zn_v3_len(zn_v3(3, 4, 0)), 5) && near3(zn_v3_norm(zn_v3(0, 0, -7)), 0, 0, -1));
    check("norm of 0 stays 0", near3(zn_v3_norm(zn_v3(0, 0, 0)), 0, 0, 0));
    check("lerp", near3(zn_v3_lerp(a, b, 0.5), -1.5, 1.25, 2.5));
    check(
        "yaw 0 looks along +z, a quarter turn along +x",
        near3(zn_dir(0, 0), 0, 0, 1) && near3(zn_dir(M_PI / 2, 0), 1, 0, 0)
    );
    check("pitch up looks along +y", near3(zn_dir(0.3, M_PI / 2), 0, 1, 0));
    double yaw = 0;
    double pitch = 0;
    zn_yaw_pitch(zn_v3_scale(zn_dir(-2.0, 0.4), 3), &yaw, &pitch);
    check("yaw and pitch back from a direction", near(yaw, -2.0) && near(pitch, 0.4));
    check("clamp", zn_clamp(5, 0, 1) == 1 && zn_clamp(-5, 0, 1) == 0 && zn_clamp(0.5, 0, 1) == 0.5);
    check(
        "ease: none at 0 s, near all after long",
        zn_ease(0, 10) == 0 && zn_ease(10, 10) > 0.999 && zn_ease(0.1, 10) < 1
    );
    check(
        "ease: two halves make the whole",
        near(1 - ((1 - zn_ease(0.05, 8)) * (1 - zn_ease(0.05, 8))), zn_ease(0.1, 8))
    );
    uint64_t last = 0;
    check("dt: 0 the first time", zn_dt(&last, ZN_S(5), 0.1) == 0 && last == ZN_S(5));
    check("dt: the seconds since", near(zn_dt(&last, ZN_S(5) + ZN_MS(16), 0.1), 0.016));
    check("dt: at most most", zn_dt(&last, ZN_S(9), 0.1) == 0.1 && zn_dt(&last, ZN_S(8), 0.1) == 0);
    check("axis: 0 inside the dead zone", zn_axis(0.05, 0.1) == 0 && zn_axis(-0.1, 0.1) == 0);
    check("axis: 0..1 from its edge, sign kept", near(zn_axis(0.55, 0.1), 0.5) && near(zn_axis(-1, 0.1), -1));
}

int main(void) {
    static ZNHost h;
    h.size = sizeof h;
    h.sym = sym;
    h.hook = hook;
    h.after = after;
    h.replace = replace;
    h.patch = patch;
    h.log = say;
    zn_host = &h;
    check("ZN_HAS", ZN_HAS(&h, post));
    places();
    sites();
    registers();
    every();
    locks();
    vectors();
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
