/* The switches (named slots, stable addresses for veneers; zonai-mods.txt) and the live values (zonai-values.txt). */

#include "loader/internal.h"

Switch switches[MAX];

uint32_t sw_on[MAX], sw_none;

char settings[1200];

/* -1: the table is full */
int sw_index(const char *key) {
    for (int i = 0; i < MAX; i++) {
        if (switches[i].used && !strcmp(switches[i].key, key)) {
            return i;
        }
    }
    for (int i = 0; i < MAX; i++) {
        if (!switches[i].used) {
            snprintf(switches[i].key, sizeof switches[i].key, "%s", key);
            switches[i].used = 1;
            switches[i].want = 1;
            switches[i].parent = -1;
            return i;
        }
    }
    say("switches: no slot left for %s", key);
    return -1;
}

void sw_derive(void) {
    for (int pass = 0; pass < 3; pass++) {
        for (int i = 0; i < MAX; i++) {
            __atomic_store_n(
                &sw_on[i],
                (uint32_t)(switches[i].used && switches[i].want
                           && (switches[i].parent < 0 || sw_on[switches[i].parent])),
                __ATOMIC_SEQ_CST
            );
        }
    }
}

/* word appended to a list joined by "+" */
static void join(char *list, size_t n, const char *word) {
    if (*list) {
        strlcat(list, "+", n);
    }
    strlcat(list, word, n);
}

static void sw_save(void) {
    char line[1024] = "";
    for (int i = 0; i < MAX; i++) {
        if (switches[i].used && !switches[i].want) {
            join(line, sizeof line, switches[i].key);
        }
    }
    strlcat(line, *line ? "\n" : "none\n", sizeof line);
    save_file(settings, line);
}

void zn_switch(const char *key, int on) {
    pthread_mutex_lock(&lock);
    const int i = sw_index(key);
    if (i >= 0) {
        switches[i].want = !!on;
        sw_derive();
        sw_save();
    }
    pthread_mutex_unlock(&lock);
    if (i >= 0) {
        say("%s %s", key, on ? "on" : "off");
        ui_changed();
    }
}

ValueInfo value_info[MAX];

double vals[MAX];

SavedValue saved[MAX];

int nsaved;

/* One "key = number" line into saved (anything else left out). */
static void value_line(const char *line) {
    char k[40];
    int at = 0;
    char *end = NULL;
    if (sscanf(line, " %39[^= ] =%n", k, &at) != 1) {
        return;
    }
    const double v = strtod(line + at, &end);
    if (end == line + at || !isfinite(v)) {
        return;
    }
    snprintf(saved[nsaved].key, sizeof saved[nsaved].key, "%s", k);
    saved[nsaved++].v = v;
}

void values_read(void) {
    char path[1200];
    char line[256];
    snprintf(path, sizeof path, "%s/zonai-values.txt", dir);
    FILE *f = fopen(path, "r");
    while (f && nsaved < MAX && fgets(line, sizeof line, f)) {
        value_line(line);
    }
    if (f) {
        (void)fclose(f); /* read only: nothing to lose */
    }
}

static void values_save(void) {
    char path[1200];
    char text[8192] = "";
    char line[128];
    snprintf(path, sizeof path, "%s/zonai-values.txt", dir);
    for (int i = 0; i < nsaved; i++) {
        snprintf(line, sizeof line, "%s = %.6g\n", saved[i].key, saved[i].v);
        strlcat(text, line, sizeof text);
    }
    save_file(path, text);
}

static void saved_set(const char *key, double v) {
    int i = 0;
    while (i < nsaved && strcmp(saved[i].key, key) != 0) {
        i++;
    }
    if (i == nsaved) {
        if (nsaved == MAX) {
            return;
        }
        snprintf(saved[nsaved++].key, 40, "%s", key);
    }
    saved[i].v = v;
}

double clampv(int i, double v) {
    return fmin(fmax(v, value_info[i].lo), value_info[i].hi);
}

/* key's value slot, or -1 */
int value_find(const char *key) {
    for (int i = 0; i < MAX; i++) {
        if (value_info[i].used && strcmp(value_info[i].key, key) == 0) {
            return i;
        }
    }
    return -1;
}

void zn_value_set(const char *key, double v) {
    if (!isfinite(v)) {
        return;
    }
    pthread_mutex_lock(&lock);
    const int i = value_find(key);
    if (i >= 0) {
        v = clampv(i, v);
        __atomic_store(&vals[i], &v, __ATOMIC_RELEASE);
        saved_set(key, v);
        values_save();
    }
    pthread_mutex_unlock(&lock);
    if (i >= 0) {
        ui_changed();
    }
}
