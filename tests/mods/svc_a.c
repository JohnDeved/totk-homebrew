/* The check's SDK test, provider side (zn.py check --reload-test builds it): the surface "test", a frame handler, game-
   thread work, an event handler, a socket request, sym and find, and a prefix on the frame function that svc_b also
   hooks (a postfix), timers (delay: on the game's main thread a frame on, on the Mac's, one cancelled), and the SDK's
   nodes as calls (sdk_nodes). Commands: "svc queue", "svc count", "svc delay", "svc node". */
#include <zonai/sdk.h>
#include <zonai/zonai.h>

#include <pthread.h>
#include <stdatomic.h>

static const ZNHost *host;
static _Atomic unsigned frames, prefixes;
static uint64_t (*guest_thread)(void); /* nn::os::GetCurrentThread: guest threads move between host threads */
static _Atomic uint64_t frame_thread;

static int add(int a, int b) {
    return a + b;
}

static const struct {
    int (*add)(int, int);
} SURFACE = {add};

static void frame(void) {
    atomic_fetch_add(&frames, 1);
    atomic_store(&frame_thread, guest_thread());
}

static void work(void *arg) {
    host->log(
        "svc_a: work %s ran %s",
        (const char *)arg,
        guest_thread() == atomic_load(&frame_thread) ? "on the frame's thread" : "on another thread"
    );
}

static void counted(ZNContext *c) {
    (void)c;
    atomic_fetch_add(&prefixes, 1);
}

static void pinged(const char *name, const void *data, size_t n) {
    host->log("svc_a: event %s: %.*s", name, (int)n, (const char *)data);
}

/* ---- timers ---- */
static unsigned asked_at; /* the frame "svc delay" came in */
static uint64_t asked_ns;

static void game_timer(void *arg) {
    (void)arg;
    host->log(
        "svc_a: delay ran %s, %u frames on",
        guest_thread() == atomic_load(&frame_thread) ? "on the frame's thread" : "on another thread",
        atomic_load(&frames) - asked_at
    );
}

static void mac_timer(void *arg) {
    (void)arg;
    host->log(
        "svc_a: delay on the Mac's main thread %s after %llu ms",
        pthread_main_np() ? "ran" : "ran elsewhere",
        (zn_now_ns() - asked_ns) / 1000000ULL
    );
}

static void cancelled(void *arg) {
    (void)arg;
    host->log("svc_a: a cancelled delay ran");
}

static void delays(void) {
    asked_at = atomic_load(&frames);
    asked_ns = zn_now_ns();
    const int gone = host->delay(ZN_MS(20), ZN_ON_GAME, cancelled, NULL);
    host->log(
        "svc_a: delays %d %d, cancelled %d",
        host->delay(0, ZN_ON_GAME, game_timer, NULL) > 0,
        host->delay(ZN_MS(30), ZN_ON_MAC, mac_timer, NULL) > 0,
        host->cancel_delay(gone)
    );
}

/* ---- the SDK's nodes as calls (sdk_nodes): the player's position, an actor's name, a value of another type ---- */
static void node_calls(void *arg) {
    (void)arg;
    const ZNNodes *n = sdk_nodes(host);
    ZNNode *k = n ? n->begin("QueryGetResidentPlayerPos") : NULL;
    float pos[3] = {0};
    int valid = 0;
    int as_int = 0;
    const int read = k && n->run(k, 0) > 0 && n->get_vec3(k, "Pos", pos) && n->get_bool(k, "IsValid", &valid);
    const int wrong = k && n->get_int(k, "Pos", &as_int); /* a vec3: refused */
    char why[128];
    snprintf(why, sizeof why, "%s", n && n->why() ? n->why() : "no SDK");
    if (n) {
        n->end(k);
    }
    ZNNode *a = n ? n->begin("QueryActorNameFromActorFileName") : NULL;
    char name[SDK_NAME] = "";
    const int named = a && n->set_string(a, "ActorFileName", "Weapon_Bow_001") && n->run(a, 0) > 0
                   && n->get_string(a, "ActorName", name);
    if (n) {
        n->end(a);
    }
    host->log(
        "svc_a: node pos %.0f %.0f %.0f valid %d read %d, name %s %d, a vec3 as an int %d (%s)",
        (double)pos[0],
        (double)pos[1],
        (double)pos[2],
        valid,
        read,
        name,
        named,
        wrong,
        why
    );
}

static int answer(const char *line, char *out, size_t n) {
    snprintf(out, n, "svc_a: %s: frames %u, prefixes %u", line, atomic_load(&frames), atomic_load(&prefixes));
    return 1;
}

static void command(const char *line) {
    if (strcmp(line, "svc queue") == 0) {
        host->log("svc_a: queued %d", host->on_game_thread(work, "one") && host->on_game_thread(work, "two"));
    } else if (strcmp(line, "svc delay") == 0) {
        delays();
    } else if (strcmp(line, "svc node") == 0) {
        (void)host->on_game_thread(node_calls, NULL);
    } else if (strcmp(line, "svc count") == 0) {
        host->log("svc_a: frames %u, prefixes %u", atomic_load(&frames), atomic_load(&prefixes));
    }
}

ZN_MOD(svc_a, 91, "svc_a", "SDK test: provider", "Test", NULL) {
    host = h;
    const uint64_t fn = h->sym("framework_proc_frame");
    const uint64_t thread = h->sym("nn_os_GetCurrentThread");
    guest_thread = (uint64_t (*)(void))(uintptr_t)AT(h, thread);
    const uint64_t found = h->find("ff 03 01 d1 fd 7b 01 a9 f6 57 02 a9 f4 4f 03 a9 fd 43 00 91 08 68 47 39");
    h->log("svc_a: sym main+%#llx, find main+%#llx", (unsigned long long)fn, (unsigned long long)found);
    h->on_frame(frame);
    h->on_event("svc_ping", pinged);
    h->on_request("svc", answer);
    h->on_command(command);
    return fn && thread && fn == found && h->provide("test", 1, &SURFACE, sizeof SURFACE) && h->prefix(fn, counted);
}
