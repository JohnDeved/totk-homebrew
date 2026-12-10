/* PlayStation button prompts as the player's button icon mod draws them: on a PlayStation pad, a glyph naming the
   default layout's buttons keeps the font's own (the icon mod's) glyph -- 0, upstream's "nothing to draw" (the loader's
   hook on runtime_prompt_draw); anything else, a remapped button's glyph included, is upstream's live keycap. */
#include <zonai/zonai.h>

#include <unistd.h>
static uint32_t *on;

/* button glyphs in the game's text font (NormalS_00: no button glyph there, it shows "-"), not its button font
   (External_00, the icon mod's): always upstream's keycap. ZL: the bow fuse's aiming hint, "Fuse to Bow ZL"
   (tools/gen/bow_fuse_ui.py); the game's own ZL prompts get the keycap too. */
static const unsigned IN_TEXT[] = {0xe046};

static int prompt(int device, unsigned cp) {
    if (device != ZN_PROMPT_PLAYSTATION || !*on) {
        return -1;
    }
    for (size_t i = 0; i < sizeof IN_TEXT / sizeof IN_TEXT[0]; i++) {
        if (cp == IN_TEXT[i]) {
            return -1;
        }
    }
    return zn_host->glyph_default(cp) ? 0 : -1;
}

ZN_MOD(
    ps_prompts,
    40,
    "ps_prompts",
    "PlayStation buttons as the icon mod draws them",
    "Button prompts (Input › Button prompts on Auto or PlayStation)",
    NULL
) {
    char font[4096];
    if (!ZN_HAS(h, glyph_default)) {
        return 0; /* a loader before glyph_default */
    }
    if (!h->path(ZN_DIR_ROMFS_MODS, "Font/Font.Nin_NX_NVN.bfarc.zs", font, sizeof font) || access(font, R_OK)) {
        return 0; /* no button icon mod */
    }
    on = h->sw("ps_prompts");
    h->on_prompt(prompt);
    return 1;
}
