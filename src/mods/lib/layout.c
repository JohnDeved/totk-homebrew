#include "layout.h"
#include "../../hb.h"
#include <pthread.h>
#include <stdlib.h>
#include <strings.h>
#include <sys/stat.h>

/* ---- the layouts as upstream reads them (controller_map_parse: any bad line, the default layout), again on a change
 * ---- */
static const char *const PHYS[22] = {"south",       "east",         "west",   "north", "l3",       "r3",
                                     "l1",          "r1",           "l2",     "r2",    "menu",     "view",
                                     "left",        "up",           "right",  "down",  "touchpad", "mouse_left",
                                     "mouse_right", "mouse_middle", "mouse4", "mouse5"};
static const char *const SWITCH[16] = {"a",  "b",  "x",    "y",     "lstick", "rstick", "l",     "r",
                                       "zl", "zr", "plus", "minus", "left",   "up",     "right", "down"};
static pthread_mutex_t layout_lock = PTHREAD_MUTEX_INITIALIZER;
typedef struct {
    long long size, sec, nsec, ino;
} Stamp; /* a file's state: re-read when it changes */
static uint16_t pad[22];
static int key0_bound;
static Stamp seen[2] = {{-2, 0, 0, 0}, {-2, 0, 0, 0}};
static int is(const char *s, const char *e, const char *w) {
    return s && (size_t)(e - s) == strlen(w) && !strncasecmp(s, w, (size_t)(e - s));
}
static int name_of(const char *const *names, int n, const char *s, const char *e) {
    for (int i = 0; i < n; i++)
        if (is(s, e, names[i])) return i;
    return -1;
}
static const char *word(const char *p, const char *stop, const char **end) { /* the next word in [p, stop), or NULL */
    while (p < stop && (*p == ' ' || *p == '\t')) p++;
    for (*end = p; *end < stop && **end != ' ' && **end != '\t'; ++*end) {}
    return p < stop ? p : NULL;
}
static void pad_default(uint16_t m[22]) {
    for (int i = 0; i < 22; i++) m[i] = i < 16 ? (uint16_t)(1u << i) : 0;
    m[0] = 2;
    m[1] = 1;
    m[2] = 8;
    m[3] = 4;
}
static int parse_pad(const char *p, uint16_t m[22]) { /* 1 and the layout, or 0 (a bad line) */
    for (; p && *p; p = strchr(p, '\n') ? strchr(p, '\n') + 1 : NULL) {
        const char *stop = strchr(p, '\n') ? strchr(p, '\n') : p + strlen(p),
                   *hash = memchr(p, '#', (size_t)(stop - p)), *eq, *ke, *ve = NULL, *me = NULL, *fe = NULL, *x;
        if (hash) stop = hash;
        while (p < stop && strchr(" \t\r", *p)) p++;
        while (stop > p && strchr(" \t\r", stop[-1])) stop--;
        if (p == stop) continue;
        if (!(eq = memchr(p, '=', (size_t)(stop - p)))) return 0;
        for (ke = eq; ke > p && (ke[-1] == ' ' || ke[-1] == '\t'); ke--) {}
        const char *value = word(eq + 1, stop, &ve), *mode = value ? word(ve, stop, &me) : NULL,
                   *fire = mode ? word(me, stop, &fe) : NULL;
        const int physical = name_of(PHYS, 22, p, ke), none = is(value, ve, "none"),
                  target = !value ? -1
                           : none ? 16
                                  : name_of(SWITCH, 16, value, ve);
        const int aim = is(mode, me, "aim"), hold = is(mode, me, "hold");
        if (physical < 0 || target < 0 || (mode && !aim && !hold && !is(mode, me, "tap") && !is(mode, me, "toggle")) ||
            (none && mode && !hold))
            return 0;
        if (aim && (!fire || name_of(PHYS, 22, fire, fe) < 0 || name_of(PHYS, 22, fire, fe) == physical)) return 0;
        if (word(aim ? fe : mode ? me : ve, stop, &x)) return 0; /* too many words */
        m[physical] = target == 16 ? 0 : (uint16_t)(1u << target);
    }
    return 1;
}
static char *read_text(const char *path) { /* the whole file (up to 16 KB, as upstream), or NULL */
    FILE *f = fopen(path, "rb");
    char *t = f ? calloc(1, 16384) : NULL;
    size_t n = t ? fread(t, 1, 16383, f) : 0;
    if (f && !feof(f)) {
        free(t);
        t = NULL;
    }
    if (f) fclose(f);
    return t && n < 16384 ? t : NULL;
}
static void layout_refresh_locked(void) {
    const char *c = getenv("TOTK_CONTROLS");
    char path[2][1100] = {"", ""}, *s;
    struct stat st;
    Stamp now[2];
    if (c && *c) {
        snprintf(path[0], 1100, "%s", c);
        snprintf(path[1], 1100, "%s", c);
        if ((s = strrchr(path[1], '/'))) strcpy(s + 1, "keyboard.txt");
    }
    for (int i = 0; i < 2; i++)
        now[i] = !*path[i] || stat(path[i], &st)
                     ? (Stamp){-1, 0, 0, 0}
                     : (Stamp){st.st_size, st.st_mtimespec.tv_sec, st.st_mtimespec.tv_nsec, (long long)st.st_ino};
    if (!memcmp(now, seen, sizeof now)) return;
    memcpy(seen, now, sizeof now);
    char *t = read_text(path[0]);
    uint16_t m[22];
    pad_default(pad);
    pad_default(m);
    if (t && parse_pad(t, m)) memcpy(pad, m, sizeof m);
    free(t);
    key0_bound = 0; /* key 0 (no default binding) is bound when a keyboard.txt line lists it */
    if ((t = read_text(path[1])))
        for (const char *p = t, *e, *w, *stop, *eq; p && *p; p = strchr(p, '\n') ? strchr(p, '\n') + 1 : NULL) {
            stop = strchr(p, '\n') ? strchr(p, '\n') : p + strlen(p);
            if (memchr(p, '#', (size_t)(stop - p))) stop = memchr(p, '#', (size_t)(stop - p));
            if ((eq = memchr(p, '=', (size_t)(stop - p))))
                for (w = word(eq + 1, stop, &e); w; w = word(e, stop, &e)) key0_bound |= e - w == 1 && *w == '0';
        }
    free(t);
}
int layout_glyph_default(unsigned cp) { /* a PlayStation glyph names the same pad buttons as with the default layout */
    static const uint16_t single[16] = {0xe040, 0xe041, 0xe042, 0xe043, 0xe056, 0xe057, 0xe044, 0xe045, 0xe046,
                                        0xe047, 0xe04b, 0xe04c, 0xe062, 0xe060, 0xe063, 0xe061}; /* by Switch button */
    int b[4] = {-1, -1, -1, -1}, same = 1;
    uint16_t def[22];
    pad_default(def);
    for (int i = 0; i < 16; i++)
        if (single[i] == cp) b[0] = i;
    if (cp == 0xe049) {
        b[0] = 13;
        b[1] = 12;
        b[2] = 15;
        b[3] = 14;
    } /* the d-pad cross, its pairs */
    if (cp == 0xe064 || cp == 0xe065) {
        b[0] = cp == 0xe064 ? 13 : 12;
        b[1] = cp == 0xe064 ? 15 : 14;
    }
    pthread_mutex_lock(&layout_lock);
    layout_refresh_locked();
    for (int i = 0; i < 4 && b[i] >= 0; i++) { /* the first pad button driving it, as upstream's prompt_action_input */
        int mine = -1, theirs = -1;
        for (int j = 16; j >= 0; j--) {
            if (pad[j] & (1u << b[i])) mine = j;
            if (def[j] & (1u << b[i])) theirs = j;
        }
        same &= mine == theirs;
    }
    pthread_mutex_unlock(&layout_lock);
    return same;
}
int layout_bound(int touchpad) {
    pthread_mutex_lock(&layout_lock);
    layout_refresh_locked();
    const int r = touchpad ? pad[16] != 0 : key0_bound;
    pthread_mutex_unlock(&layout_lock);
    return r;
}
