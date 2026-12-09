# examples/scripts: example scripts

Scripts in TypeScript that show the scripts' API at work: the pouch and its events, a patch with the per-save store,
a value in the panel and a module of their own. Each file's first lines say what it does. Writing your own:
[your first script](../../docs/js/getting-started.md); the API: [the scripts' API](../../docs/js/api.md).

| File | What it shows |
| --- | --- |
| `where.ts` | Link's position in a note every so many seconds (a value in the panel, `where.seconds`), and a note when he goes below the surface or back; imports `lib/every.ts` |
| `inventory.ts` | the pouch: the bows logged when a save loads (`store_loaded`, `game.enum`, `game.pouch.items`, `game.pouch.equipped`), and a note with the item's own name (`game.msg.text`) when a count changes (`pouch_changed`) |
| `pickups.ts` | a prefix on the game's `pouch_add` (a place in `data/names.txt`) counting what goes into the pouch; the count kept per save slot in the per-save store (`game.store.set` from the patch, written when the game writes the slot), and a note with it when a slot loads (`store_loaded`) |
| `lib/every.ts` | a module: `onceEvery(seconds)`, true at most once each period, read anew each time so a live value can change it; `lib/` is not run as a script |
| `tsconfig.json` | for `make lint-ts` in the repository: the scripts' compiler options (`src/scripts/tsconfig.base.json`) and the typings `make typings` writes (`build/scripts/game.d.ts`) |

## Trying one

Copy a script, and `lib/` for `where.ts`, into `<data>/zonai/scripts` while the game runs; it runs within a second:

```sh
scripts="$HOME/Library/Application Support/MacNativeGames/TOTK/zonai/scripts"
cp examples/scripts/inventory.ts "$scripts/"
mkdir -p "$scripts/lib" && cp examples/scripts/lib/every.ts "$scripts/lib/" && cp examples/scripts/where.ts "$scripts/"
```

Do not copy `tsconfig.json`: the scripts' folder has its own, written by `tools/zn.py install` with its `game.d.ts`.
Take a script out by deleting it from that folder.
