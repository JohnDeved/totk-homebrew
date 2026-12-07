/* The player's layouts from controls.txt (layout.c). Any thread. */
#pragma once
int hb_layout_pad_default(void);           /* the controller layout is the default one */
int hb_layout_pad_bound(int physical);     /* that pad button drives a Switch button */
int hb_layout_key_action(int input);       /* the game action a key / mouse input drives, or -1 */
int hb_layout_glyph_default(unsigned cp);  /* a PlayStation glyph shows the same buttons as with the default layout */
int hb_layout_glyph_button(unsigned cp);   /* the one pad button a PlayStation glyph names with the player's layout, or -1 */
unsigned hb_default_glyph_of(int physical); /* the glyph that shows that pad button with the default layout, or 0 */
int hb_glyph_single(unsigned cp);           /* a single-button glyph (its art is one button's) */
