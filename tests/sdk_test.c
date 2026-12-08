/* The SDK's parts that need no game: the node schema (nodes.c reading a nodes.txt), the invoker's binding (a node
   whose run is a function here: its input slots read, its output slot tagged as written), its refusals, and the
   per-save store (store.c: values, a slot written and read back). Under the address and undefined-behaviour
   sanitizers. */
#include "../src/sdk/sdk_int.h"

#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

const HBHost *host;
static int fails;
static char dir[64];
static int loaded_slot = -1;

static void check(const char *what, int ok) {
    if (!ok) {
        fails++;
        (void)printf("FAIL %s\n", what);
    }
}

/* ---- a host with what the SDK's parts use ---- */
static void *keep(const char *key, size_t size) {
    (void)key;
    return calloc(1, size);
}

static void data_path(const char *file, char *out, size_t n) {
    snprintf(out, n, "%s/%s", dir, file);
}

static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void say(const char *fmt, ...) {
    (void)fmt;
}

static void emit(const char *name, const void *data, size_t n) {
    if (strcmp(name, "store_loaded") == 0 && n == sizeof(int)) {
        memcpy(&loaded_slot, data, sizeof(int));
    }
}

/* ---- a node class whose run is here: Out = In * 2 + Default, when Out's slot is tagged written ---- */
static void double_run(uint8_t *node) {
    uint64_t in = 0;
    uint64_t def = 0;
    uint64_t out = 0;
    memcpy(&in, node + 0x20, 8);
    memcpy(&def, node + 0x28, 8);
    memcpy(&out, node + 0x30, 8);
    if (out & 1) {
        *(int *)(uintptr_t)(out & ~(uint64_t)3) =
            (*(int *)(uintptr_t)(in & ~(uint64_t)3) * 2) + *(int *)(uintptr_t)(def & ~(uint64_t)3);
    }
}

static void schema(void) {
    char path[128];
    snprintf(path, sizeof path, "%s/nodes.txt", dir);
    FILE *f = fopen(path, "w");
    if (!f) {
        check("nodes.txt written", 0);
        return;
    }
    /* sorted by name, as tools/nodes.py writes it; host->main is 0, so a run's "offset" is its address */
    (void)fprintf(f, "# test\nN ExecuteLoop Execute 0x10 0x20 0 1\n");
    (void)fprintf(f, "N QueryDouble Query 0x10 %#llx 0 1\n", (unsigned long long)(uintptr_t)double_run);
    (void)fprintf(f, "P In int in 0x20\nP Default int in 0x28 5\nP Out int out 0x30\n");
    (void)fprintf(f, "N QueryLinked Query 0x10 0x20 0 0\nP Actor ptr out 0x38\n");
    (void)fclose(f);
    check("three classes read", nodes_load(path) == 3);
}

static void invoker(void) {
    char out[SDK_TEXT];
    check("a run: In * 2 + the default", node_run_text("QueryDouble", "In=21", 0, out, sizeof out, 0));
    check("its output as text", strstr(out, "Out = 47\n") != NULL);
    check(
        "a default overridden",
        node_run_text("QueryDouble", "In=1 Default=0", 0, out, sizeof out, 0) && strstr(out, "Out = 2\n")
    );
    check(
        "a parameter it does not have",
        !node_run_text("QueryDouble", "Nope=1", 0, out, sizeof out, 0) && strstr(out, "Nope")
    );
    check("not its type", !node_run_text("QueryDouble", "In=x", 0, out, sizeof out, 0));
    check(
        "an Execute node refused",
        !node_run_text("ExecuteLoop", "", 0, out, sizeof out, 0) && strstr(out, "Execute")
    );
    check(
        "member objects refused",
        !node_run_text("QueryLinked", "", 0, out, sizeof out, 0) && strstr(out, "member objects")
    );
    check("no such node", !node_run_text("QueryNone", "", 0, out, sizeof out, 0));
    check("listed by a regex", nodes_list("Double$", out, sizeof out) == 1 && strstr(out, "  Default int in = 5\n"));
}

static void store(void) {
    char v[SDK_LINE];
    check("the store's memory", store_init(host));
    check("a value set", sdk_store_set("mod", "key", "a value"));
    check("read back", sdk_store_get("mod", "key", v) && strcmp(v, "a value") == 0);
    check("no tabs in keys", !sdk_store_set("mod", "k\tey", "x"));
    check("another mod's", !sdk_store_get("other", "key", v));
    store_save_file("save:/slot_03/caption.jpg", 1); /* not a progress.sav: nothing */
    store_save_file("save:/slot_03/progress.sav", 1);
    check("taken out", sdk_store_set("mod", "key", "") && !sdk_store_get("mod", "key", v));
    store_save_file("save:/slot_03/progress.sav", 0);
    check("a slot read back", sdk_store_get("mod", "key", v) && strcmp(v, "a value") == 0);
    check("its slot", sdk_store_slot() == 3 && loaded_slot == 3);
    store_save_file("save:/slot_04/progress.sav", 0);
    check("a slot never written: empty", !sdk_store_get("mod", "key", v) && sdk_store_slot() == 4);
}

int main(void) {
    static HBHost h;
    snprintf(dir, sizeof dir, "/tmp/sdk_test.%d", (int)getpid());
    if (mkdir(dir, 0700) != 0) {
        return 1;
    }
    h.keep = keep;
    h.data_path = data_path;
    h.log = say;
    h.emit = emit;
    host = &h;
    schema();
    invoker();
    store();
    const char *const files[] = {"store/slot_03.txt", "store", "nodes.txt", ""};
    for (size_t i = 0; i < sizeof files / sizeof files[0]; i++) {
        char path[128];
        data_path(files[i], path, sizeof path);
        (void)remove(path);
    }
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
