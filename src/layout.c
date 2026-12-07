/* The player's key and controller layouts, read from their file (controls.txt: TOTK_CONTROLS) as upstream reads it --
   with fixed copies of its parsers (third_party/macnativegames), not upstream's memory -- and read again when the file
   changes (the settings panel writes it). No file, or one that does not parse: the default layouts, as upstream. */
#include "layout.h"
#include "hb.h"
#include "prompt_bindings.h"
#include <pthread.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

static pthread_mutex_t layout_lock = PTHREAD_MUTEX_INITIALIZER;
static KeyMap layout_keys;
static uint16_t layout_pad[CONTROLLER_BUTTONS];
static struct timespec layout_mtime; static off_t layout_size; static int layout_loaded;

static void layout_refresh_locked(void) {
    const char *path = getenv("TOTK_CONTROLS");
    struct stat st; const int have = path && *path && stat(path, &st) == 0;
    if (layout_loaded && (have ? st.st_mtimespec.tv_sec == layout_mtime.tv_sec && st.st_mtimespec.tv_nsec == layout_mtime.tv_nsec &&
                                 st.st_size == layout_size : layout_size == -1))
        return;
    uint8_t modes[CONTROLLER_BUTTONS];
    keymap_default(&layout_keys); controller_map_default(layout_pad, modes);
    layout_loaded = 1; layout_size = -1;
    if (!have) return;
    layout_mtime = st.st_mtimespec; layout_size = st.st_size;
    FILE *f = fopen(path, "rb");
    if (!f) return;
    char *text = malloc(16384); size_t n = text ? fread(text, 1, 16383, f) : 0; const int whole = text && feof(f); fclose(f);
    if (whole) {
        text[n] = 0; const char *error = NULL;
        keymap_parse(text, &layout_keys, &error);                    /* a line that does not parse leaves that layout default */
        controller_map_parse(text, layout_pad, modes, &error);
    }
    free(text);
}
int hb_layout_pad_default(void) {
    uint16_t def[CONTROLLER_BUTTONS]; uint8_t modes[CONTROLLER_BUTTONS]; controller_map_default(def, modes);
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    const int same = !memcmp(layout_pad, def, sizeof def);
    pthread_mutex_unlock(&layout_lock);
    return same;
}
int hb_layout_pad_bound(int physical) {
    if (physical < 0 || physical >= CONTROLLER_BUTTONS) return 0;
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    const int bound = layout_pad[physical] != 0;
    pthread_mutex_unlock(&layout_lock);
    return bound;
}
int hb_layout_key_action(int input) {
    int slot;
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    const int action = keymap_action_of(&layout_keys, input, &slot);
    pthread_mutex_unlock(&layout_lock);
    return action;
}
/* 1 when the glyph cp names, on a PlayStation pad, the same buttons with the player's layout as with the default one. */
int hb_layout_glyph_default(unsigned cp) {
    PromptBindings mine = {.device = PROMPT_PLAYSTATION}, def = {.device = PROMPT_PLAYSTATION};
    uint8_t modes[CONTROLLER_BUTTONS];
    keymap_default(&def.keyboard); controller_map_default(def.controller, modes);
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    mine.keyboard = layout_keys; memcpy(mine.controller, layout_pad, sizeof layout_pad);
    pthread_mutex_unlock(&layout_lock);
    PromptIcon a, b;
    const int ra = prompt_resolve(&mine, cp, &a), rb = prompt_resolve(&def, cp, &b);
    if (!ra || !rb) return ra == rb;   /* not a button glyph either way: the game's own */
    if (a.count != b.count) return 0;
    for (unsigned i = 0; i < a.count; i++) if (a.input[i] != b.input[i]) return 0;
    return 1;
}

/* The one pad button (physical, controller_map.h) a glyph names on a PlayStation pad with the player's layout, or -1
   (not a button glyph, or several buttons: a pair, the d-pad cross). */
int hb_layout_glyph_button(unsigned cp) {
    PromptBindings mine = {.device = PROMPT_PLAYSTATION};
    pthread_mutex_lock(&layout_lock); layout_refresh_locked();
    mine.keyboard = layout_keys; memcpy(mine.controller, layout_pad, sizeof layout_pad);
    pthread_mutex_unlock(&layout_lock);
    PromptIcon icon;
    return prompt_resolve(&mine, cp, &icon) && icon.count == 1 ? icon.input[0] : -1;
}
/* The glyph that shows the pad button physical by itself with the default layout (its art is that button's), or 0:
   the single-button glyphs (prompt_glyph_action), resolved with the default layout. */
static unsigned default_glyph[CONTROLLER_BUTTONS];
static void default_glyphs_build(void) {
    PromptBindings def = {.device = PROMPT_PLAYSTATION}; uint8_t modes[CONTROLLER_BUTTONS];
    keymap_default(&def.keyboard); controller_map_default(def.controller, modes);
    for (unsigned cp = 0xe040; cp < 0xe070; cp++) {
        PromptIcon icon;
        if (prompt_glyph_action(cp) < 0 || !prompt_resolve(&def, cp, &icon) || icon.count != 1) continue;
        const int input = icon.input[0];
        if (input >= 0 && input < CONTROLLER_BUTTONS && !default_glyph[input]) default_glyph[input] = cp;
    }
}
unsigned hb_default_glyph_of(int physical) {
    static pthread_once_t once = PTHREAD_ONCE_INIT;
    pthread_once(&once, default_glyphs_build);
    return physical >= 0 && physical < CONTROLLER_BUTTONS ? default_glyph[physical] : 0;
}
int hb_glyph_single(unsigned cp) { return prompt_glyph_action(cp) >= 0; }
