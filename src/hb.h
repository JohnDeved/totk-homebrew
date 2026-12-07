/* totk-homebrew: the homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3, as one library the app loads at
   start (DYLD_INSERT_LIBRARIES in the app's Info.plist LSEnvironment; tools/install.py). Nothing of upstream's source
   is changed: the mods patch the game's own code (1.4.3 never changes) from outside, and reach upstream only through
   a few exported names (README.md lists them). This header is what the parts share. */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/* The mods, by the names homebrew-mods.txt (next to controls.txt) uses for the ones switched off. */
enum { HB_FREECAM, HB_FREECAM_MAP, HB_FREECAM_WORLD, HB_CART_SURF, HB_KOROK_MAP, HB_KOROK_MINIMAP, HB_PS_PROMPTS,
       HB_BOW_TRIGGER, HB_MODS };
extern const char *const hb_key[HB_MODS];
/* Read by the veneers (their literals point here): 1 the mod's behaviour, 0 the game's own. */
extern uint32_t g_hb_on[HB_MODS];
extern uint32_t g_hb_korok_minimap;   /* the Korok minimap's veneer: its switch and the Korok map's */

int hb_state(int mod);              /* -1 not in this session (hb_note says why), 0 off, 1 on */
void hb_set(int mod, int on);       /* at once, and saved */
const char *hb_note(int mod);
void hb_installed(int mod);         /* the mod is in this session */
void hb_unavailable(int mod, const char *why);
int hb_env_off(int mod);            /* TOTK_<MOD>=0 leaves it out */
int hb_not_applicable(int mod);     /* left out of the summary's count (no button icon mod) */
void hb_set_not_applicable(int mod, const char *why);

/* The game's main module: its base (guest addresses are host addresses) and the patch helpers. */
extern uint8_t *hb_main;
static inline uint64_t M(uint64_t off) { return (uint64_t)(uintptr_t)hb_main + off; }
uint32_t hb_word(uint64_t off);
/* 1 when main+off still holds want (1.4.3's word, nobody's patch); else a line and the mod is unavailable. */
int hb_expect(int mod, const char *what, uint64_t off, uint32_t want);
/* Veneer space near main (within a branch's reach), written now and executable once every mod is in. */
uint64_t hb_veneer(size_t bytes, const char *who);
void hb_veneer_put(uint64_t at, const void *words, size_t bytes);
/* Writes into main, done after the veneers are executable: a branch to a veneer, an import slot. */
void hb_main_later(uint64_t off, const void *bytes, size_t n);

/* Upstream's exported names (dlsym), NULL when this upstream has none. */
void *hb_upstream(const char *name);
/* The settings folder (controls.txt's), for the files next to it. */
const char *hb_settings_dir(void);

/* The parts. */
void hb_game_mods_install(void);     /* game_mods.c: cart surfing, the Korok map */
void hb_freecam_install(void);       /* freecam.c: the free camera, its minimap and world streaming, the controller */
void hb_freecam_input_start(void);   /* freecam_input.m: key, touchpad, analog triggers (main thread) */
void hb_prompts_install(void);       /* prompts.m */
void hb_triggers_install(void);      /* triggers.m */
void hb_triggers_swizzle(void);      /* triggers.m: at the start */
void hb_freecam_toggle(void);
int hb_freecam_on(void);
void hb_freecam_set(int on);
void hb_freecam_triggers(const void *controller, float left, float right);
void hb_menu_start(void);            /* core.m: the Homebrew menu (main thread) */
