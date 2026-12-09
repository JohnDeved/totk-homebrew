/* The pouch's tags and pouch_item (src/sdk/pouch.c) against a pouch of its own: a tag following its bow as an earlier
   bow goes, as the equipped one is used, as the bows are sorted, dropped when its bow breaks (and not on one empty
   read), a count's item followed by its kind, the store's keys moved with the tags, the tags off while a save loads and
   the slot's put back after it (one that no longer fits dropped). Under the address and undefined-behaviour
   sanitizers. */
#include "sdk/sdk_int.h"

#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

const ZNHost *zn_host;
static int fails;
static char dir[64];
static char events[8192]; /* "name data" lines */
static int loading;

static void check(const char *what, int ok) {
    if (!ok) {
        fails++;
        (void)printf("FAIL %s\n", what);
    }
}

/* ---- the pouch here: each category's items in order, and the equipped one ---- */
typedef struct {
    const char *name;
    int life;
} Fake;

static Fake pouch[12][8];
static int counts[12], equipped[12] = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};

static void set_pouch(int c, const Fake *items, int n, int equip) {
    memcpy(pouch[c], items, sizeof *items * (size_t)n);
    counts[c] = n;
    equipped[c] = equip;
}

int sdk_pouch_item(int category, int index, char *name, int *count, char *effect, int *value) {
    name[0] = 0;
    snprintf(effect, SDK_NAME, "None");
    *value = 0;
    if (category < 0 || category >= 12 || index < 0 || index >= counts[category]) {
        return 0;
    }
    snprintf(name, SDK_NAME, "%s", pouch[category][index].name);
    *count = pouch[category][index].life;
    return 1;
}

int sdk_pouch_equipped(int category) {
    return category >= 0 && category < 12 ? equipped[category] : -1;
}

int sdk_gd_size(const char *path) {
    return strncmp(path, "Pouch.", 6) == 0 ? 8 : 0;
}

int sdk_loading(void) {
    return loading;
}

void loads_started(int slot) {
    (void)slot;
}

/* ---- the host ---- */
static void *keep_fresh(const char *key, size_t size, int *fresh) {
    (void)key;
    *fresh = 1;
    return calloc(1, size);
}

static void *keep(const char *key, size_t size) {
    int fresh = 0;
    return keep_fresh(key, size, &fresh);
}

static void data_path(const char *file, char *out, size_t n) {
    snprintf(out, n, "%s/%s", dir, file);
}

static void say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

static void say(const char *fmt, ...) {
    (void)fmt;
}

static void emit(const char *name, const void *data, size_t n) {
    const size_t used = strlen(events);
    (void)n;
    snprintf(events + used, sizeof events - used, "%s %s\n", name, (const char *)data);
}

static void on_request(const char *verb, int (*fn)(const char *line, char *out, size_t n)) {
    (void)verb;
    (void)fn;
}

/* the frame after a change the setters saw */
static void frame(int category) {
    events[0] = 0;
    pouch_dirty(category);
    pouch_frame();
}

static int tag_at(int category, int index, const char *mod) {
    char v[SDK_NAME];
    return sdk_pouch_tag_get(category, index, mod, v);
}

static int stored(const char *key) {
    char v[SDK_LINE];
    return sdk_store_get("sdk", key, v);
}

/* ---- the cases ---- */
static void bows(void) {
    const int bow = POUCH_CATEGORY_BOW;
    const Fake three[] = {{"Bow_A", 10}, {"Bow_B", 20}, {"Bow_C", 30}};
    set_pouch(bow, three, 3, 2);
    frame(bow); /* the first read: nothing to compare */
    check("a first read: no events", events[0] == 0);
    check("a tag set on C", sdk_pouch_tag_set(bow, 2, "test", "on C") && tag_at(bow, 2, "test"));
    check("kept in the store", stored("tag.1.2.test"));
    const Fake two[] = {{"Bow_B", 20}, {"Bow_C", 30}};
    set_pouch(bow, two, 2, 1);
    frame(bow);
    check("A gone: the tag on C's new place", sdk_pouch_tag_index(bow, "test", "") == 1 && !tag_at(bow, 2, "test"));
    check("its store key moved", stored("tag.1.1.test") && !stored("tag.1.2.test"));
    check(
        "pouch_tag: 2 -> 1",
        strstr(events, "pouch_tag {\"category\": \"Bow\", \"index\": 2, \"mod\": \"test\"") != NULL
            && strstr(events, "\"to\": 1}") != NULL
    );
    check(
        "pouch_item: the names moved up",
        strstr(events, "\"index\": 0, \"field\": \"Name\", \"old\": \"Bow_A\", \"new\": \"Bow_B\"") != NULL
    );
    check(
        "pouch_item: the equipped one's place",
        strstr(events, "\"field\": \"EquipIndex\", \"old\": 2, \"new\": 1") != NULL
    );
    const Fake used[] = {{"Bow_B", 20}, {"Bow_C", 29}};
    set_pouch(bow, used, 2, 1);
    frame(bow);
    check(
        "the equipped C used: the tag stays",
        sdk_pouch_tag_index(bow, "test", "on C") == 1 && !strstr(events, "pouch_tag")
    );
    check(
        "pouch_item: its life",
        strstr(events, "\"index\": 1, \"field\": \"Life\", \"old\": 30, \"new\": 29") != NULL
    );
    const Fake sorted[] = {{"Bow_C", 40}, {"Bow_C", 29}, {"Bow_B", 20}};
    set_pouch(bow, sorted, 3, 1);
    frame(bow);
    check("sorted, another C before it: the tag on its own C", sdk_pouch_tag_index(bow, "test", "") == 1);
    const Fake moved[] = {{"Bow_C", 29}, {"Bow_C", 40}, {"Bow_B", 20}};
    set_pouch(bow, moved, 3, 0);
    frame(bow);
    check("sorted again: on its C (the same life)", sdk_pouch_tag_index(bow, "test", "") == 0);
    const Fake broke[] = {{"Bow_C", 40}, {"Bow_B", 20}};
    set_pouch(bow, broke, 2, -1);
    frame(bow);
    check("its C broke: the tag dropped", sdk_pouch_tag_index(bow, "test", "") == -1 && strstr(events, "\"to\": -1}"));
    check("and its store key", !stored("tag.1.0.test"));
}

static void empty_read(void) {
    const int bow = POUCH_CATEGORY_BOW;
    const Fake one[] = {{"Bow_D", 12}};
    set_pouch(bow, one, 1, 0);
    frame(bow);
    check("a tag on D", sdk_pouch_tag_set(bow, 0, "test", "on D"));
    set_pouch(bow, one, 0, -1);
    frame(bow);
    check("one empty read: the tag kept", sdk_pouch_tag_index(bow, "test", "") == 0);
    frame(bow);
    check("two: believed, the tag dropped", sdk_pouch_tag_index(bow, "test", "") == -1);
}

static void counted(void) {
    const int mat = POUCH_CATEGORY_MATERIAL;
    const Fake items[] = {{"Item_A", 5}, {"Item_B", 2}};
    set_pouch(mat, items, 2, -1);
    check("a tag on a material", sdk_pouch_tag_set(mat, 1, "test", "on B"));
    frame(mat);
    const Fake fewer[] = {{"Item_C", 1}, {"Item_A", 5}, {"Item_B", 1}};
    set_pouch(mat, fewer, 3, -1);
    frame(mat);
    check("a count's item followed by its kind", sdk_pouch_tag_index(mat, "test", "on B") == 2);
    check("no pouch_item for counts", !strstr(events, "pouch_item"));
    check("tag_get, another mod's: none", !tag_at(mat, 2, "other") && tag_at(mat, 2, "test"));
    check("taken off", sdk_pouch_tag_set(mat, 2, "test", "") && sdk_pouch_tag_index(mat, "test", "") == -1);
}

static void load(void) {
    const int bow = POUCH_CATEGORY_BOW;
    const Fake before[] = {{"Bow_E", 15}, {"Bow_F", 25}};
    set_pouch(bow, before, 2, 0);
    frame(bow);
    check("a tag on F", sdk_pouch_tag_set(bow, 1, "test", "on F"));
    check("one on E", sdk_pouch_tag_set(bow, 0, "keep", "on E"));
    pouch_load_started();
    loading = 1;
    check("off while a save loads", sdk_pouch_tag_index(bow, "test", "") == -1 && !sdk_pouch_tag_set(bow, 0, "x", "y"));
    const Fake after[] = {{"Bow_E", 15}, {"Bow_G", 25}};
    set_pouch(bow, after, 2, 0);
    frame(bow);
    check("nothing read while it loads", events[0] == 0);
    loading = 0;
    pouch_loaded();
    check("the slot's tag back on its bow", sdk_pouch_tag_index(bow, "keep", "on E") == 0);
    check(
        "one whose place holds another bow dropped",
        sdk_pouch_tag_index(bow, "test", "") == -1 && !stored("tag.1.1.test")
    );
}

int main(void) {
    static ZNHost h;
    snprintf(dir, sizeof dir, "/tmp/pouch_test.%d", (int)getpid());
    if (mkdir(dir, 0700) != 0) {
        return 1;
    }
    h.size = sizeof h;
    h.keep = keep;
    h.keep_fresh = keep_fresh;
    h.data_path = data_path;
    h.log = say;
    h.emit = emit;
    h.on_request = on_request;
    zn_host = &h;
    char path[128];
    snprintf(path, sizeof path, "%s/enums.txt", dir);
    FILE *f = fopen(path, "w");
    if (f) {
        (void)fprintf(f, "E PouchCategory Weapon=0 Bow=1 Arrow=2 Shield=3 Armor=4 Material=5 Food=6 SpecialParts=7 ");
        (void)fprintf(f, "KeyItem=8 Rupee=9 Grain=10 SpecialPower=11\n");
        (void)fclose(f);
    }
    check("the enums", enums_load(path) == 1);
    check("the store", store_init(&h));
    check("the tags", pouch_init(&h));
    bows();
    empty_read();
    counted();
    load();
    (void)remove(path);
    (void)rmdir(dir);
    (void)printf("%s\n", fails ? "FAILED" : "all passed");
    return fails != 0;
}
