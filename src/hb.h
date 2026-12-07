/* totk-homebrew: homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3, one library the app loads at start. */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

enum { HB_FREECAM, HB_FREECAM_MAP, HB_FREECAM_WORLD, HB_CART_SURF, HB_KOROK_MAP, HB_KOROK_MINIMAP, HB_PS_PROMPTS, HB_BOW_TRIGGER, HB_MODS };
extern uint32_t g_hb_on[HB_MODS], g_hb_korok_minimap;   /* read by the veneers: 1 the mod, 0 the game's own */
extern uint8_t *hb_main;                                 /* main's base (guest addresses are host addresses) */
int hb_state(int mod);                                   /* -1 not in this session, 0 off, 1 on */
void hb_set(int mod, int on);
void hb_installed(int mod);
uint32_t hb_word(uint64_t off);
uint64_t hb_veneer(size_t bytes);                        /* veneer space within a branch's reach of main */
void hb_veneer_put(uint64_t at, const void *words, size_t bytes);
void hb_main_later(uint64_t off, const void *bytes, size_t n);   /* into main once the veneers are executable */
void *hb_upstream(const char *name);                     /* an exported name of upstream's, or NULL */
void hb_mods_install(void);                              /* mods.c: game patches, the free camera */
void hb_freecam_set(int on), hb_freecam_toggle(void), hb_freecam_triggers(const void *pad, float left, float right);
int hb_freecam_on(void);
void hb_host_swizzle(void), hb_host_install(void), hb_host_start(void);   /* host.m */
