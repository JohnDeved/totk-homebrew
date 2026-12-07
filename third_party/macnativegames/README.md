Fixed copies of three header-only files of MacNativeGames (MIT, LICENSE here), from upstream commit 8668d94:
keyboard_map.h and controller_map.h (the key and controller layouts in controls.txt, their file format) and
prompt_bindings.h (which buttons a game glyph names). totk-homebrew uses them only on its own data -- the player's
controls.txt and the game's glyph code points -- never on upstream's memory, so they need no update when upstream changes.
