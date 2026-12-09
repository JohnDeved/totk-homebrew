/* The game build Zonai Hook is made for: Tears of the Kingdom 1.4.3 (MacNativeGames' port), its main
   (main.patched.bin). One place for the loader, the socket and zn-re; the Python tools read it too
   (tools/gen/game_build.py), and tools/re/ghidra/TotkSetup.java repeats MAIN_TEXT_END. A new game version starts here
   (and with data/names.txt). */
#pragma once

enum {
    MAIN_TEXT_END = 0x2bbc000, /* main's code ends here; read-only data and data follow */
    MAIN_DATA_END = 0x3adf000, /* main's data ends here (its vtables are in it) */
    MAIN_IMAGE = 0x44f4000,    /* main's whole image */
    MAIN_PAD = 0x2bb9c00,      /* the zero padding at the end of main's code: veneer space when the tail has none */
    MAIN_PAD_END = 0x2bba000,
    MAIN_TAIL = 0x44f26c0, /* the image's tail: its longest zero run is the veneer space */
    MAIN_TAIL_END = MAIN_IMAGE - 1088,
};
