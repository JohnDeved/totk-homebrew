# data: what we know about the game's main

Hand-kept knowledge of Tears of the Kingdom 1.4.3's `main.patched.bin`, kept in git. The game build itself (main's
layout) is in [src/game_build.h](../src/game_build.h).

| File | What it is |
| --- | --- |
| `names.txt` | the places mods use, `main+0x<offset> <name>  # what it is`, grouped by mod. `zn.py install` writes it to `<data>/zonai/names.txt` with the game's word at each one, which the loader checks; `tools/zn`'s static commands, Ghidra (`make ghidra`) and `zn decomp` label code with it. A new one: `tools/zn name main+0x... <name> [what]`. Reference: [docs/reference/places.md](../docs/reference/places.md) |
| `enums.txt` | the game's enums the mods use, named by their first members, and game data names (hashes, sizes): `make enums` turns it into [include/zonai/game_enums.h](../include/zonai/game_enums.h) with the game's own values, and `tools/gen/enums.py check` (run by `zn.py install` and the check) confirms the header is the game's |

| [game/](game/README.md) | the game's own lists, made from a copy of the game (`make game-data`): its script nodes, enums, game data schema, actors, items, messages and locations. The [references](../docs/README.md) and the scripts' typings (`types/game.d.ts`) are made from them |

How places are found: [docs/re/workflow.md](../docs/re/workflow.md).
