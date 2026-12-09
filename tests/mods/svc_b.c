/* The check's SDK test, consumer side: the surface "test" from svc_a, an event to it, and a postfix on the frame
   function svc_a hooks too (a prefix). Commands: "svc call", "svc ping", "svc count". */
#include <zonai/zonai.h>

#include <stdatomic.h>

typedef struct {
    int (*add)(int, int);
} Test;

static const ZNHost *host;
static const Test *test;
static _Atomic unsigned postfixes;

static void counted(ZNContext *c) {
    (void)c;
    atomic_fetch_add(&postfixes, 1);
}

static void command(const char *line) {
    if (strcmp(line, "svc call") == 0) {
        host->log("svc_b: test.add(2, 3) = %d", test->add(2, 3));
    } else if (strcmp(line, "svc ping") == 0) {
        host->emit("svc_ping", "hello", 5);
    } else if (strcmp(line, "svc count") == 0) {
        host->log("svc_b: postfixes %u", atomic_load(&postfixes));
    }
}

ZN_MOD(svc_b, 92, "svc_b", "SDK test: consumer", "Test", NULL) {
    host = h;
    test = h->use("test", 1);
    h->on_command(command);
    return test && h->postfix(h->sym("framework_proc_frame"), counted);
}
