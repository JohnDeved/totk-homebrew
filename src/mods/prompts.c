/* PlayStation button prompts as the player's button icon mod draws them: on a PlayStation pad, a glyph naming the
   default layout's buttons keeps the font's own (the icon mod's) glyph -- 0, upstream's "nothing to draw" (the loader's
   hook on runtime_prompt_draw); anything else, a remapped button's glyph included, is upstream's live keycap. */
#include "../hb.h"
#include "lib/layout.h"

#include <stdlib.h>
#include <unistd.h>
static uint32_t *on;

static int prompt(int device, unsigned cp) {
    return device == 3 /* PROMPT_PLAYSTATION */ && *on && layout_glyph_default(cp) ? 0 : -1;
}

MOD(ps_prompts,
    40,
    "ps_prompts",
    "PlayStation buttons as the icon mod draws them",
    "Button prompts (Input › Button prompts on Auto or PlayStation)",
    NULL) {
    const char *mods = getenv("TOTK_ROMFS_MODS"); /* NOLINT(concurrency-mt-unsafe): set before the game starts */
    char font[4096];
    snprintf(font, sizeof font, "%s/Font/Font.Nin_NX_NVN.bfarc.zs", mods ? mods : "");
    /* no button icon mod */
    if (access(font, R_OK)) {
        return 0;
    }
    on = h->sw("ps_prompts");
    h->on_prompt(prompt);
    return 1;
}
