# Zonai Hook documentation

Zonai Hook adds mods to MacNativeGames' Tears of the Kingdom 1.4.3 on the Mac and swaps them **while the game runs**.
Mods are C libraries or JavaScript / TypeScript scripts; the loader injected at start keeps every patch, swaps in a
library's new build on `make reload` (a script the moment it is saved), and refuses a reload that would break a mod
that is in.

## Start here

| If you want to | Read |
| --- | --- |
| install it and play with the mods | [install](install.md), then [using the mods](using.md) |
| write a script (JavaScript or TypeScript) | [your first script](js/getting-started.md), [TypeScript](js/typescript.md), [the scripts' API](js/api.md) |
| write a C mod | [your first C mod](c/getting-started.md), [patching the game](c/patching.md), [services](c/services.md) |
| understand how it works | [concepts](concepts.md), [threads](threads.md) |
| find something in the game | [the reverse-engineering workflow](re/workflow.md), [the tools](re/tools.md), [Ghidra](re/ghidra.md) |
| fix something that went wrong | [troubleshooting](troubleshooting.md) |
| change Zonai Hook itself | [contributing](contributing.md) |

## Reference

| Page | Made from |
| --- | --- |
| [the host API](c/host-api.md): `ZNHost`, the types, the helpers | `include/zonai/zonai.h` (generated) |
| [the game's objects](c/game-objects.md): named offsets, readers | `include/zonai/game.h` (generated) |
| [natives](sdk/natives.md): the SDK's calls into the game | `include/zonai/natives.def` (generated) |
| [events](sdk/events.md): save writes and reads, the store, the pouch, the menu | `include/zonai/events.def` (generated) |
| [the per-save store](sdk/store.md), [game data by path](sdk/gamedata.md) | |
| [places](reference/places.md): every named place in main | `data/names.txt` (generated) |
| [the developer socket](reference/socket.md): `tools/zn`'s commands | the command tables (generated) |

The generated pages are made by `make docs` and checked by `make lint`. The pages made from the installed game's own
data (its script nodes and enums: `build/docs/nodes.md`, `build/docs/enums.md`) are not kept in git.

## The repository

| Folder | What is there |
| --- | --- |
| [include/zonai](../include/zonai/README.md) | the public API a mod includes: `<zonai/zonai.h>`, `game.h`, `sdk.h`, `natives.def`, `events.def` |
| [mods](../mods/README.md) | the mods, one C file (one library) each |
| [src/loader](../src/loader/README.md) | `libzonai.dylib`, the loader: libraries, patches, commands, the panel (`ui/`), the socket (`dev/`) |
| [src/hook](../src/hook/README.md) | the patching engine: relocated instructions, trampolines, byte scans |
| [src/lib](../src/lib/README.md) | linked into every library: the registration, the button layouts |
| [src/sdk](../src/sdk/README.md) | `sdk.dylib`: natives, script nodes, game data, enums, events, the store |
| [src/scripts](../src/scripts/README.md) | `scripts.dylib`: JavaScriptCore, TypeScript (Sucrase), the `game` object |
| `src/re` | `zn-re`: the game's main without the game (strings, xrefs, callers) |
| `src/game_build.h` | the game build it targets: main's layout |
| [data](../data/README.md) | what we know about main: place names, enum names |
| [examples/scripts](../examples/scripts/README.md) | example scripts in TypeScript |
| [tests](../tests/README.md) | unit tests (`make test`) and the live check's fixtures |
| [tools](../tools/README.md) | `tools/zn` (the socket and static research), `tools/zn.py` (install, check, sessions, updates, new mods) |
| `third_party/sucrase` | the TypeScript transpiler, vendored with its licenses |
