# src/scripts: scripts.dylib

The scripts library runs JavaScript and TypeScript mods: each `.js` or `.ts` file directly in `<data>/zonai/scripts`
in a JavaScriptCore context of its own, on the SDK's natives and nodes (`sdk.dylib`, through its surface `sdk`). The
scripts are evaluated while the library installs, so what a script registers at its top level (handlers, patches,
values) is staged like a C mod's. A change to any script or module in the folder (looked at every 60 frames) has the
library installed again (`again scripts`), and every script runs anew. It registers one mod, the switch `scripts`.

`make` builds it as `build/mods/scripts.dylib`, with Sucrase (`third_party/sucrase/sucrase.min.js`) embedded for
TypeScript and modules. Writing scripts: [your first script](../../docs/js/getting-started.md),
[TypeScript](../../docs/js/typescript.md), [the scripts' API](../../docs/js/api.md).

| File | What it does |
| --- | --- |
| `context.m` | the scripts' contexts and the `game` object: `game.on`, `game.later`, `game.value`, `game.patch`, `game.note`, `console.log`, and the JavaScript prelude over the natives (`game.enum`, `game.node.start`, `game.pouch.items`); the events handed to the game's main thread; errors reported as `<file>:<line>: <message>` |
| `bridge.m` | the bridge to the game: the SDK's natives as `game.<area>.<name>` (arguments and outs marshalled by `natives.def`'s signatures; only in handlers, on the game's main thread, unless "(any thread)"), `game.node`, and the patches' trampolines (32 at most, 2,000 calls a second each) |
| `files.m` | the scripts' files: found, compiled, evaluated each in its context, watched (a change installs the library again), modules (`require` of `./` and `../` paths inside the folder), and the library's `ZN_MOD` |
| `typescript.m` | TypeScript and modules through Sucrase, run in a context of its own: types taken out, `import` / `export` made `require` / `exports`, every line kept; a syntax error as `file:line: message` |
| `scripts_int.h` | what the library's files share: the limits (`PATCHES`, `RATE`, `WATCH_FRAMES`, the natives' argument counts), the shared state and functions |
| `game.base.d.ts` | the typings written by hand (`game.node`, `game.on`, `game.value`, `game.patch`, the patch context, ...); `tools/gen/docs.py --dts` adds the generated part (natives, events, enums, nodes, game data names) to make `game.d.ts` |
| `tsconfig.base.json` | the compiler options for scripts: the `tsconfig.json` that `zn.py install` writes into the scripts' folder, and the one `examples/scripts` and `tests/scripts` extend |
