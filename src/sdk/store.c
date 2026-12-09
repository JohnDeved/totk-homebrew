/* The per-save store: each mod's key/value pairs kept with the save slot, the way bow_fuse keeps its fuses. They are in
   memory while the game runs; when the game writes a slot's progress.sav they are written to
   <data>/zonai/store/slot_NN.txt (one "mod<TAB>key<TAB>value" line each), and when it reads one (a load) that slot's
   are read back and the event "store_loaded" (data: the slot, an int) tells the mods. */
#include "sdk_int.h"

#include <os/lock.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

enum {
    ENTRIES = 1024,
    KEY = 48,
    VALUE = SDK_LINE,
    MOD = 32,
};

typedef struct {
    char mod[MOD], key[KEY], value[VALUE];
} Entry;

typedef struct {
    os_unfair_lock lock; /* zeroed: unlocked */
    int n, slot1;        /* slot1: the slot + 1 (0: none loaded yet) */
    Entry e[ENTRIES];
} Store; /* kept across the SDK's reloads */

static Store *store;

/* the slot of a save file's path ("save:/slot_01/progress.sav"), or -1 when it is not a slot's progress.sav */
static int slot_of(const char *path) {
    const char *s = strstr(path, "/slot_");
    char *end = NULL;
    const long n = s ? strtol(s + 6, &end, 10) : -1;
    return s && end && strcmp(end, "/progress.sav") == 0 && n >= 0 && n < 100 ? (int)n : -1;
}

static void slot_path(int n, char *out, size_t size) {
    char name[32];
    snprintf(name, sizeof name, "store/slot_%02d.txt", n);
    zn_host->data_path(name, out, size);
}

static int find(const char *mod, const char *key) {
    for (int i = 0; i < store->n; i++) {
        if (strcmp(store->e[i].mod, mod) == 0 && strcmp(store->e[i].key, key) == 0) {
            return i;
        }
    }
    return -1;
}

int sdk_store_get(const char *mod, const char *key, char *out) {
    out[0] = 0;
    os_unfair_lock_lock(&store->lock);
    const int i = mod && key ? find(mod, key) : -1;
    if (i >= 0) {
        snprintf(out, SDK_LINE, "%s", store->e[i].value);
    }
    os_unfair_lock_unlock(&store->lock);
    return i >= 0;
}

/* a mod, key and value the file can hold: no tabs or line ends, within their sizes */
static int storable(const char *mod, const char *key, const char *value) {
    const int names = mod && key && *mod && *key && strlen(mod) < MOD && strlen(key) < KEY;
    return names && !strpbrk(mod, "\t\n") && !strpbrk(key, "\t\n")
        && (!value || (strlen(value) < VALUE && !strpbrk(value, "\t\n")));
}

/* "" or NULL takes the key out */
int sdk_store_set(const char *mod, const char *key, const char *value) {
    if (!storable(mod, key, value)) {
        return 0;
    }
    os_unfair_lock_lock(&store->lock);
    int i = find(mod, key);
    const int out = !value || !*value;
    const int ok = out || i >= 0 || store->n < ENTRIES;
    if (out && i >= 0) {
        store->e[i] = store->e[--store->n];
    } else if (!out && ok) {
        i = i >= 0 ? i : store->n++;
        snprintf(store->e[i].mod, MOD, "%s", mod);
        snprintf(store->e[i].key, KEY, "%s", key);
        snprintf(store->e[i].value, VALUE, "%s", value);
    }
    os_unfair_lock_unlock(&store->lock);
    return ok;
}

int sdk_store_slot(void) {
    os_unfair_lock_lock(&store->lock);
    const int n = store->slot1 - 1;
    os_unfair_lock_unlock(&store->lock);
    return n;
}

/* the store into slot n's file (through a .new file and a rename) */
static void write_slot(int n) {
    char path[1200];
    char tmp[1300];
    char dir[1200];
    zn_host->data_path("store", dir, sizeof dir);
    (void)mkdir(dir, 0755);
    slot_path(n, path, sizeof path);
    snprintf(tmp, sizeof tmp, "%s.new", path);
    FILE *f = fopen(tmp, "we");
    if (!f) {
        return;
    }
    int ok = 1;
    os_unfair_lock_lock(&store->lock);
    for (int i = 0; i < store->n; i++) {
        ok &= fprintf(f, "%s\t%s\t%s\n", store->e[i].mod, store->e[i].key, store->e[i].value) > 0;
    }
    os_unfair_lock_unlock(&store->lock);
    ok &= fclose(f) == 0;
    if (!ok || rename(tmp, path) != 0) {
        (void)remove(tmp);
        ZN_LOG("the store for slot %02d was not written", n);
    }
}

/* "mod<TAB>key<TAB>value" into e: 1, or 0 */
static int parse_line(char *line, Entry *e) {
    char *end = strchr(line, '\n');
    if (end) {
        *end = 0;
    }
    char *key = strchr(line, '\t');
    char *value = key ? strchr(key + 1, '\t') : NULL;
    if (!value) {
        return 0;
    }
    *key++ = 0;
    *value++ = 0;
    snprintf(e->mod, MOD, "%s", line);
    snprintf(e->key, KEY, "%s", key);
    snprintf(e->value, VALUE, "%s", value);
    return 1;
}

/* slot n's file into the store (none: an empty store) */
static void read_slot(int n) {
    char path[1200];
    char line[MOD + KEY + VALUE + 8];
    slot_path(n, path, sizeof path);
    FILE *f = fopen(path, "re");
    os_unfair_lock_lock(&store->lock);
    store->n = 0;
    store->slot1 = n + 1;
    while (f && store->n < ENTRIES && fgets(line, sizeof line, f)) {
        store->n += parse_line(line, &store->e[store->n]);
    }
    const int count = store->n;
    os_unfair_lock_unlock(&store->lock);
    if (f) {
        (void)fclose(f); /* read only */
    }
    ZN_LOG("slot %02d's store loaded (%d values)", n, count);
}

/* the game opening a save file: its progress.sav written (the store with it) or read (a load: the slot's store) */
void store_save_file(const char *path, int write) {
    const int n = slot_of(path);
    if (n < 0) {
        return;
    }
    if (write) {
        write_slot(n);
        return;
    }
    read_slot(n);
    loads_started(n);
    zn_host->emit("store_loaded", &n, sizeof n);
}

int store_matching(const char *mod, const char *prefix, StoreValue *out, int most) {
    int n = 0;
    const size_t len = strlen(prefix);
    os_unfair_lock_lock(&store->lock);
    for (int i = 0; i < store->n && n < most; i++) {
        if (strcmp(store->e[i].mod, mod) == 0 && strncmp(store->e[i].key, prefix, len) == 0) {
            snprintf(out[n].key, sizeof out[n].key, "%s", store->e[i].key);
            snprintf(out[n].value, sizeof out[n].value, "%s", store->e[i].value);
            n++;
        }
    }
    os_unfair_lock_unlock(&store->lock);
    return n;
}

int store_init(const ZNHost *h) {
    store = h->keep("sdk.store", sizeof *store);
    return store != NULL;
}
