/* The check's SDK test, provider side (zn.py check --reload-test builds it): the surface "test", a frame handler, game-
   thread work, an event handler, a socket request, sym and find, and a prefix on the frame function that svc_b also
   hooks (a postfix). Commands: "svc queue". */
#include <zonai/zonai.h>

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

static int answer(const char *line, char *out, size_t n) {
    snprintf(out, n, "svc_a: %s: frames %u, prefixes %u", line, atomic_load(&frames), atomic_load(&prefixes));
    return 1;
}

static void command(const char *line) {
    if (strcmp(line, "svc queue") == 0) {
        host->log("svc_a: queued %d", host->on_game_thread(work, "one") && host->on_game_thread(work, "two"));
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
