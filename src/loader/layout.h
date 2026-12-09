/* The player's layouts (controls.txt, keyboard.txt) read with upstream's rules, again whenever a file changes
 * (layout.c): the loader's; the libraries ask through the host (input_free, glyph_default). */
#pragma once
int layout_glyph_default(unsigned cp); /* a PlayStation glyph names the same pad buttons as with the default layout */
int layout_bound(int touchpad);        /* 1: the touchpad drives a Switch button; 0: key 0 drives a game action */
