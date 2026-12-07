/* The player's layouts (controls.txt, keyboard.txt) read with upstream's rules (controller_map_parse: any bad line, the
   default layout), again whenever a file changes. */
#include "layout.h"
#include "../../hb.h"
#include <pthread.h>
#include <stdlib.h>
#include <strings.h>
#include <sys/stat.h>

enum { PHYSICAL = 22, BUTTONS = 16 };
static const char *const PHYS[PHYSICAL] = {"south",       "east",         "west",   "north", "l3",       "r3",
                                           "l1",          "r1",           "l2",     "r2",    "menu",     "view",
                                           "left",        "up",           "right",  "down",  "touchpad", "mouse_left",
                                           "mouse_right", "mouse_middle", "mouse4", "mouse5"};
static const char *const SWITCH[BUTTONS] = {"a",  "b",  "x",    "y",     "lstick", "rstick", "l",     "r",
                                            "zl", "zr", "plus", "minus", "left",   "up",     "right", "down"};
typedef struct {
    long long size, sec, nsec, ino;
} Stamp; /* a file's state: read again when it changes */

static pthread_mutex_t layout_lock = PTHREAD_MUTEX_INITIALIZER;
static uint16_t pad[PHYSICAL]; /* by physical input: the Switch buttons it drives */
static int key0_bound;
static Stamp seen[2] = {{-2, 0, 0, 0}, {-2, 0, 0, 0}};

/* ---- words and lines ---- */
static int is(const char *s, const char *e, const char *w) {
    return s && (size_t)(e - s) == strlen(w) && strncasecmp(s, w, (size_t)(e - s)) == 0;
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
static const char *line_end(const char *p) {
    const char *nl = strchr(p, '\n');
    return nl ? nl : p + strlen(p);
}
static const char *next_line(const char *p) {
    const char *nl = strchr(p, '\n');
    return nl ? nl + 1 : NULL;
}
static const char *before_comment(const char *p, const char *stop) {
    const char *hash = memchr(p, '#', (size_t)(stop - p));
    return hash ? hash : stop;
}

/* ---- controls.txt ---- */
static void pad_default(uint16_t m[PHYSICAL]) { /* positional: south B, east A, west Y, north X */
    for (int i = 0; i < PHYSICAL; i++) m[i] = i < BUTTONS ? (uint16_t)(1u << i) : 0;
    m[0] = 2;
    m[1] = 1;
    m[2] = 8;
    m[3] = 4;
}
/* The words after "=": a button (or none), a mode, the aim mode's input that fires; each with its end. */
typedef struct {
    const char *value, *ve, *mode, *me, *fire, *fe;
} Rest;
static Rest rest_of(const char *eq, const char *stop) {
    Rest r = {0};
    r.value = word(eq + 1, stop, &r.ve);
    r.mode = r.value ? word(r.ve, stop, &r.me) : NULL;
    r.fire = r.mode ? word(r.me, stop, &r.fe) : NULL;
    return r;
}
/* The mode's rules: a known one; "none" only held; aim with another physical input to fire; nothing after. */
static int mode_ok(const Rest *r, int physical, int none, const char *stop) {
    const char *after = r->ve, *x;
    if (r->mode) {
        const int aim = is(r->mode, r->me, "aim"), hold = is(r->mode, r->me, "hold");
        if (!aim && !hold && !is(r->mode, r->me, "tap") && !is(r->mode, r->me, "toggle")) return 0;
        if (none && !hold) return 0;
        if (aim) {
            const int f = r->fire ? name_of(PHYS, PHYSICAL, r->fire, r->fe) : -1;
            if (f < 0 || f == physical) return 0;
        }
        after = aim ? r->fe : r->me;
    }
    return !word(after, stop, &x);
}
/* One line "physical = button [mode [fire]]" into m. 0: a bad line. */
static int parse_line(const char *p, const char *stop, uint16_t m[PHYSICAL]) {
    const char *eq = memchr(p, '=', (size_t)(stop - p)), *ke = eq;
    if (!eq) return 0;
    while (ke > p && (ke[-1] == ' ' || ke[-1] == '\t')) ke--;
    const Rest r = rest_of(eq, stop);
    const int physical = name_of(PHYS, PHYSICAL, p, ke), none = is(r.value, r.ve, "none");
    const int target = !r.value ? -1 : none ? BUTTONS : name_of(SWITCH, BUTTONS, r.value, r.ve);
    if (physical < 0 || target < 0 || !mode_ok(&r, physical, none, stop)) return 0;
    m[physical] = target == BUTTONS ? 0 : (uint16_t)(1u << target);
    return 1;
}
static int parse_pad(const char *p, uint16_t m[PHYSICAL]) { /* 1 and the layout, or 0 (a bad line) */
    for (; p && *p; p = next_line(p)) {
        const char *stop = before_comment(p, line_end(p));
        while (p < stop && strchr(" \t\r", *p)) p++;
        while (stop > p && strchr(" \t\r", stop[-1])) stop--;
        if (p != stop && !parse_line(p, stop, m)) return 0;
    }
    return 1;
}

/* ---- keyboard.txt: only whether key 0 (no default binding) is listed for an action ---- */
static int lists_key0(const char *t) {
    for (const char *p = t; p && *p; p = next_line(p)) {
        const char *stop = before_comment(p, line_end(p)), *eq = memchr(p, '=', (size_t)(stop - p)), *e;
        if (!eq) continue;
        for (const char *w = word(eq + 1, stop, &e); w; w = word(e, stop, &e))
            if (e - w == 1 && *w == '0') return 1;
    }
    return 0;
}

/* ---- the files ---- */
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
static Stamp stamp_of(const char *path) {
    struct stat st;
    if (!*path || stat(path, &st) != 0) return (Stamp){-1, 0, 0, 0};
    return (Stamp){st.st_size, st.st_mtimespec.tv_sec, st.st_mtimespec.tv_nsec, (long long)st.st_ino};
}
static void layout_refresh_locked(void) {
    const char *c = getenv("TOTK_CONTROLS");
    char path[2][1100] = {"", ""};
    if (c && *c) {
        snprintf(path[0], sizeof path[0], "%s", c);
        snprintf(path[1], sizeof path[1], "%s", c);
        char *slash = strrchr(path[1], '/');
        if (slash) snprintf(slash + 1, sizeof path[1] - (size_t)(slash + 1 - path[1]), "keyboard.txt");
    }
    const Stamp now[2] = {stamp_of(path[0]), stamp_of(path[1])};
    if (memcmp(now, seen, sizeof now) == 0) return;
    memcpy(seen, now, sizeof now);
    char *t = read_text(path[0]);
    uint16_t m[PHYSICAL];
    pad_default(pad);
    pad_default(m);
    if (t && parse_pad(t, m)) memcpy(pad, m, sizeof m);
    free(t);
    t = read_text(path[1]);
    key0_bound = t && lists_key0(t);
    free(t);
}

/* ---- for the mods ---- */
int layout_glyph_default(unsigned cp) { /* a PlayStation glyph names the same pad buttons as with the default layout */
    static const uint16_t single[BUTTONS] = {0xe040, 0xe041, 0xe042, 0xe043, 0xe056, 0xe057, 0xe044, 0xe045,
                                             0xe046, 0xe047, 0xe04b, 0xe04c, 0xe062, 0xe060, 0xe063, 0xe061};
    int b[4] = {-1, -1, -1, -1}, same = 1; /* the Switch buttons the glyph names */
    uint16_t def[PHYSICAL];
    pad_default(def);
    for (int i = 0; i < BUTTONS; i++)
        if (single[i] == cp) b[0] = i;
    if (cp == 0xe049) { /* the d-pad cross: its four */
        b[0] = 13;
        b[1] = 12;
        b[2] = 15;
        b[3] = 14;
    }
    if (cp == 0xe064 || cp == 0xe065) { /* its pairs */
        b[0] = cp == 0xe064 ? 13 : 12;
        b[1] = cp == 0xe064 ? 15 : 14;
    }
    pthread_mutex_lock(&layout_lock);
    layout_refresh_locked();
    for (int i = 0; i < 4 && b[i] >= 0; i++) { /* the first pad button driving it, as upstream's prompt_action_input */
        int mine = -1, theirs = -1;
        for (int j = BUTTONS; j >= 0; j--) {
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
