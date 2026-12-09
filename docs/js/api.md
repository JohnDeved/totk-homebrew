# The scripts' API

Every script sees one global object, `game`, and `console.log`. This page describes all of it: the natives and how
they are called, script nodes, enums, events, values, patches, notes, the per-save store, and the rules on threads,
numbers and errors. A first script: [your first script](getting-started.md); TypeScript and modules:
[TypeScript](typescript.md); the lists the API is made from: [natives](../sdk/natives.md),
[events](../sdk/events.md), [places](../reference/places.md). The source is `src/scripts/` (its
[README](../../src/scripts/README.md)); the typings are `src/scripts/game.base.d.ts` plus the generated part of
`game.d.ts`.

## At a glance

| Part | What it is | Where it works |
| --- | --- | --- |
| `game.<area>.<name>(...)` | the SDK's natives: the pouch, game data, the player, actors, the store, enums, messages | handlers; those marked "(any thread)" in patches too |
| `game.node(name, params, owner)` | a Query or OneShot script node, run once | handlers |
| `game.node.start(name, params, owner)` | an Execute script node, run over frames | handlers |
| `game.enum.<Type>.<Member>`, `game.enum.name(Type, value)` | the game's enums | handlers, patches |
| `game.pouch.items(category)` | a pouch category's items as objects | handlers, patches |
| `game.on(event, fn)` | `fn` on each event, on the game's main thread | a script's top level |
| `game.later(fn)` | `fn` on the game's main thread at its next frame | anywhere |
| `game.value(key, title, lo, hi, fallback)` | a live number in the Zonai Hook panel | a script's top level |
| `game.patch.hook` / `prefix` / `postfix(place, fn)` | `fn` at a named place in the game's code | a script's top level |
| `game.note(text, bad)` | a line over the game, and in the log | anywhere |
| `console.log(...)` | a line in the log | anywhere |

Handlers are the functions given to `game.on` and `game.later`: they run on the game's main thread.

## Where code runs

A script's code runs in three places, and what it may call depends on which:

| Where | Runs | May call |
| --- | --- | --- |
| the top level | once, while the scripts library installs | `game.on`, `game.patch.*`, `game.value` (only here), `game.later`, `game.note`, `console.log` |
| handlers (`game.on`, including `"frame"`) and `game.later` functions | the game's main thread, between a frame's draw and calc | everything but the three registrations |
| patch functions (`game.patch.*`) | whichever of the game's threads reaches the place, as it runs | the "(any thread)" natives, `game.enum`, `game.pouch.items`, `game.later`, `game.note`, `console.log` |

**Register at the top level; call the game in handlers.** At the game's start, the SDK library and the scripts library
go in together, in one batch, and the SDK's natives answer only once that batch is in. A native called at a script's
top level during that first install gets 0 or `undefined`: `game.enum.PouchCategory` is `undefined`,
`game.pouch.items("Bow")` is `[]`. The same line works when the scripts install again later, with the SDK already in,
so a script that calls the game at its top level behaves differently at the start than after an edit. An enum looked
up while it answered nothing also stays `undefined` in that script until the script runs again (each enum's object is
made once per script).

A native that is not marked "(any thread)", and `game.node`, throw outside handlers (in a patch too, even one the main
thread reaches): `game.pouch.count: on the game's thread only (in a handler)`. From a patch, hand such calls to the
main thread with `game.later`. [Threads](../threads.md) has the why.

```ts
// the top level: what the script registers
const every = game.value("seconds", "Example: a note every (s)", 5, 600, 60);
let last = 0;

game.on("frame", () => {
  // a handler: the game's main thread, every native
  const now = Date.now() / 1000;
  if (now - last >= every()) {
    last = now;
    const wings = game.pouch.count("Item_Enemy_18");
    const bows = game.pouch.items(game.enum.PouchCategory.Bow).length;
    game.note(`${wings} Keese Wings, ${bows} bows`);
  }
});

game.patch.prefix("pouch_add", () => {
  // a patch: the "(any thread)" natives here, the others through game.later
  const meets = game.gd.get_int("DemonStatue_MeetCount");
  game.later(() => console.log("pouch_add; meets", meets, "wings", game.pouch.count("Item_Enemy_18")));
});
```

The natives that work on any thread (their description in [natives](../sdk/natives.md) ends "(any thread)"):

| Area | Natives |
| --- | --- |
| `gd` | `get_int`, `get_bool`, `get_float`, `get_string`, `get_enum`, `get_vec3`, `size`, `hash`, `record` |
| `pouch` | `list`, `equipped`, `count_now`, `index`, `item` |
| `enums` | `value`, `name`, `members` |
| `store` | `get`, `set` |
| `player` | `equip_user` |

All scripts share one JavaScript machine: while one thread runs a script's code, another that reaches a patch waits.
Keep patch functions short.

## Natives

`game.<area>.<name>(...)` calls the SDK's native `area.name`. The list, with each one's C signature and description,
is [natives](../sdk/natives.md) (made from `include/zonai/natives.def`); `tools/zn natives` prints it from the running
game, and `tools/zn call <area>.<name> ...` runs one from a shell.

| Area | What |
| --- | --- |
| `game.pouch` | the pouch: counts, items, add, remove, use, the equipped item, the menu's cursor |
| `game.gd` | game data by path: `"DemonStatue_MeetCount"`, `"Pouch.Bow.Content[2].Life"` ([game data](../sdk/gamedata.md)) |
| `game.player` | the player's actor, position, equipment |
| `game.actor` | an actor's name and position, an actor by name, a new actor |
| `game.store` | the per-save store ([below](#the-per-save-store)) |
| `game.enums` | the game's enums as text (`game.enum` is the easier way) |
| `game.msg` | a message's text in the game's language |

```ts
game.on("menu_open", () => {
  const wings: number = game.pouch.count("Item_Enemy_18"); // no out: the number it returns
  const pos: Vec3 | undefined = game.player.pos(); // one out: [x, y, z], or undefined
  const bow = game.pouch.item("Bow", 0); // several outs: { name, count, effect, value }, or undefined
  const lines = game.pouch.list(game.enum.PouchCategory.Bow); // an enum argument by its number
  const meets = game.gd.get_int("DemonStatue_MeetCount"); // game data by path
  const life = game.gd.get_int("Pouch.Bow.Content[0].Life");
  const name = game.actor.name("player"); // an actor: "player", or an address
  console.log(wings, pos, bow && bow.name, lines, meets, life, name);
});
```

### Arguments

The arguments follow the native's signature, in order; its outs are not passed.

| Parameter (signature letter) | Pass |
| --- | --- |
| string (`s`) | a string (any other value is turned into text) |
| int (`i`) | a number; it is cut to a 32-bit integer |
| float (`f`) | a number |
| actor (`p`) | `"player"` for the player's actor, or an actor's address as a number (any other string is 0) |
| vec3 (`v`) | `[x, y, z]` |
| enum (`{Type}`) | a member's name (`"Bow"`) or its number (`game.enum.PouchCategory.Bow`); an unknown name throws `game.pouch.list: Bows is not a PouchCategory (game.enum.PouchCategory)` |

```ts
game.on("menu_close", () => {
  const pos = game.player.pos();
  if (pos) {
    game.actor.spawn("Item_Fruit_A", [pos[0], pos[1] + 2, pos[2]]); // a vec3 argument: [x, y, z]
  }
});
```

### Results

| The native has | It returns |
| --- | --- |
| no out | the number it returns: an int, or an address (`player.actor`, `actor.find`, `player.equipped`, `gd.record`, `player.equip_user`) |
| one out | the out's value: a number, `[x, y, z]`, or a string; `undefined` when the native returns 0 |
| several outs | an object with one field per out, named by the native's C parameters (`pouch.item` gives `{ name, count, effect, value }`); `undefined` when it returns 0 |

A native with outs returns 0 when there is nothing to give: an unknown game data path, no player yet, an empty pouch
category (`pouch.list` and `enums.members` return how many lines they wrote). So check for `undefined`. While the SDK
library is out, every native returns 0.

## Script nodes

`game.node(name, params, owner)` runs one of the game's Query or OneShot script nodes once and returns its outputs as
an object. `params` sets its inputs (an enum input by its member's name, a vec3 as `[x, y, z]`); `owner` is the actor
it runs as (`"player"`, an address, or none). Outputs that read as numbers are numbers; the rest are strings. When the
node cannot run, it throws the reason.

```ts
game.on("menu_open", () => {
  const out = game.node("QueryGetPouchContentNumByActorName", { ActorName: "Item_Enemy_18" });
  console.log("Keese Wings:", out.Num);
  const verb = game.node("QueryBSAGetActionVerbID", { ActionVerb: "Run" }); // an enum input by member name
  console.log("Run is", verb.ID);
});
```

The node classes, their inputs and outputs are read from the game at install (`tools/gen/nodes.py`, into
`<data>/zonai/nodes.txt`); `game.d.ts` types each one, `tools/zn nodes <regex>` lists them, and `make docs` writes them
all to `build/docs/nodes.md`. `tools/zn node <Name> Param=value ...` runs one from a shell.

### Execute nodes

`game.node.start(name, params, owner)` starts one of the game's Execute nodes, which runs over frames as the game's AI
drives it, and returns an object for it. It throws when the node is refused, or when 16 already run.

| Member | What |
| --- | --- |
| `id` | the node's number |
| `state` | how it runs now, the first word of its state's text: `"none"`, `"busy"`, `"success"`, `"failure"`, `"stopped"`, ...; `"gone"` once it is no longer kept |
| `done` | `false` while its state is `"busy"` or `"none"`, else `true` |
| `outputs` | its outputs so far, as an object |
| `stop()` | the node stopped and forgotten: 1 when it was |
| `then(fn)` | `fn(s)` once, at the first frame it is done; `s` is `{ state, done, head, outputs }` (`head`: the state's first line, as `<Name>: success, done after 40 frames`) |

```ts
game.on("menu_close", () => {
  const landing = game.node.start("ExecuteCctWaitUntilLanding", {}, "player");
  console.log("started node", landing.id, landing.state); // "busy" while it runs
  landing.then((s) => console.log("landing:", s.state)); // once done: "success", "failure", ...
});
```

`state`, `done` and `outputs` ask the game each time they are read, so read them in handlers.

## Enums

`game.enum.<Type>.<Member>` is a member's number; `game.enum.name(Type, value)` is the name of the member with that
number, or `undefined`. Each enum's object is made the first time a script uses it, from the enums the SDK reads from
`<data>/zonai/enums.txt` (made by `tools/gen/enums.py` at install); an unknown type is `undefined`. Both work in
handlers and in patches, on any thread, but not at the top level ([where code runs](#where-code-runs)).
`tools/zn enums` lists the enums, `tools/zn enums PouchCategory` one's members.

`game.pouch.items(category)` is a category's items as objects, `{ index, name, count, effect?, value? }` (`effect`
and `value` when the item has them), from `pouch.list`; an empty category gives `[]`. It works in handlers and in
patches.

```ts
game.on("menu_open", () => {
  const bow: number = game.enum.PouchCategory.Bow; // 1
  const named = game.enum.name("PouchCategory", 1); // "Bow"
  const bows: PouchItem[] = game.pouch.items("Bow"); // [{ index, name, count, effect?, value? }]
  console.log(bow, named, bows.map((b) => `${b.name} (${b.count})`).join(", "));
});
```

## Events

`game.on(event, fn)` calls `fn` on each event. It works only at a script's top level (elsewhere it throws
`game.on: at a script's top level, with a function`) and returns `true`.

| Event | When | `fn` gets |
| --- | --- | --- |
| `"frame"` | once a frame | nothing |
| the SDK's: `save_write`, `save_read`, `store_loaded`, `pouch_changed`, `menu_open`, `menu_close` | as [events](../sdk/events.md) describes | the event's data: a save file's path, a slot number, `{ category, index, item, old, new }`, or nothing |

Every handler runs on the game's main thread, whatever thread the event happened on: the scripts library hands each
SDK event to the main thread, and its handlers run at the next frame. So every native works in a handler.

```ts
game.on("store_loaded", (slot) => console.log("slot", slot, "loaded"));
game.on("save_write", (path) => console.log("the game writes", path));
game.on("pouch_changed", (e) => {
  if (e.category === "Material" && e.new > e.old) {
    game.note(`${e.item}: ${e.old} -> ${e.new}`);
  }
});
```

## Later

`game.later(fn)` runs `fn` on the game's main thread at its next frame. It works anywhere, which makes it the way out
of a patch. Its queue (256 entries) is shared with every library, and runs for 2 ms a frame at most; when it is full,
`fn` does not run and the log says `scripts: game.later: the queue is full`. Work still queued when the scripts install
again is dropped.

```ts
game.patch.prefix("pouch_add", () => {
  // a patch runs on whichever thread reaches the place: hand the game calls to the main thread
  game.later(() => {
    game.note(`Keese Wings: ${game.pouch.count("Item_Enemy_18")}`);
  });
});
```

## Values

`game.value(key, title, lo, hi, fallback)` makes a live number and returns a function that reads it. It works only at
a script's top level, with `lo` below `hi`; otherwise it throws `game.value: at a script's top level`.

- The panel's Values page shows it by its `title`, under the scripts library; left and right change it, between `lo`
  and `hi`.
- Its full key is `<script>.<key>`, the script's file name without its extension first: `where.seconds` for
  `where.ts`. `tools/zn value where.seconds 30` sets it from a shell.
- It starts at the number saved for its key, if there is one, else at `fallback`. A change is saved in
  `<data>/zonai/zonai-values.txt`, and the number stays when the scripts install again.

```ts
const most = game.value("most", "Example: most a note shows", 1, 999, 10); // the panel: example.most
game.on("pouch_changed", (e) => {
  if (e.new > most()) {
    game.note(`${e.item}: more than ${most()}`, true); // a red note
  }
});
```

## Patches

`game.patch.hook(place, fn)`, `game.patch.prefix(place, fn)` and `game.patch.postfix(place, fn)` put `fn` at a named
place in the game's code, as a C mod's `h->hook`, `h->prefix` and `h->postfix` do ([patching](../c/patching.md)). The
places are the names in `data/names.txt` ([places](../reference/places.md)); a name the loader does not know, or
whose code is not this game's, throws `game.patch: <name> is not a place it can patch`. They work only at a script's
top level and return `true`. Other mods' patches on the same place run in their order.

| Kind | `fn(ctx)` runs | Useful there |
| --- | --- | --- |
| `hook(place, fn)` | before the instruction at the place | `ctx.x(i)`, `ctx.setX(i, v)`: any register |
| `prefix(place, fn)` | when the function at the place is entered | `ctx.x(0)`..`ctx.x(7)`: its arguments; `ctx.setX` changes them; `ctx.ret(v)` returns `v` at once and the function does not run |
| `postfix(place, fn)` | when that function returns | `ctx.x(0)`: its result, `ctx.setX(0, v)` changes it; `ctx.arg(i)`: argument `i` (0 to 7) as it was called |

| `ctx` member | What |
| --- | --- |
| `x(i)` | register `x0`..`x30` as a number (signed) |
| `setX(i, v)` | register `xi` set to `v` |
| `ret(v)` | a prefix: return `v` (in `x0`) to the caller at once |
| `arg(i)` | a postfix: the function's argument `i` |

```ts
let adds = 0;
let counts = 0;
let most = 0;

// a prefix: before the function runs; its arguments are x0..x7
game.patch.prefix("pouch_add", () => {
  adds++;
});

// a postfix: as it returns; x0 is its result, ctx.arg(i) the arguments it was called with
game.patch.postfix("pouch_count_by_name", (ctx) => {
  counts++;
  most = Math.max(most, ctx.x(0));
});

// a hook: before one instruction, with every register (this one is a bl: x0..x7 are its arguments)
game.patch.hook("arrow_material_take", (ctx) => {
  console.log("an arrow takes", ctx.x(2), "of its material"); // console.log works on any thread
});

game.on("menu_open", () => console.log(`pouch_add ${adds} calls, pouch_count_by_name ${counts}, most ${most}`));
```

The limits:

- **32 patches** for all scripts together. More throws `game.patch: at a script's top level, a function, 32 patches at
  most`.
- **2,000 calls a second** for each patch. A patch called more often than that within one second is left out: it stops
  running, a red note says `A script's patch is called too often: left out`, and the log gives its number
  (`scripts: patch 3 called over 2000 times a second: left out`). It stays out until the scripts install again. Hot code
  is a C mod's job ([patching](../c/patching.md)).
- **No `after` or `replace`.** Those are C only.
- `ctx` is only valid while `fn` runs: read what you need from it there, not later.
- The registers are integers only: a float argument or result (in `q0`..`q7`) is not reachable from a script.

## Notes and the log

`game.note(text, bad)` shows `text` over the game, at the bottom of its window, for about three seconds: green, or red
when `bad` is `true`. A newer note replaces it. It also writes `note: <text>` to the log. It works anywhere, but a note
made while the scripts install (at a top level) is replaced at once by the loader's own note for the install, and one
made at the game's start, before its window shows, is not shown: the log has both.

`console.log(...parts)` writes one line to the log, `<data>/zonai/zonai.log`: `script <file>: <parts>`, the parts
turned into text as `String()` does and joined by spaces (an object prints as `[object Object]`: use
`JSON.stringify`). It works anywhere. `console` has only `log`.

## The per-save store

`game.store` keeps strings with the save slot ([the store](../sdk/store.md)): a value set is written when the game
next writes that slot, and comes back when it loads (then `store_loaded` runs).

| Call | What |
| --- | --- |
| `game.store.get(mod, key)` | the value, or `undefined` (any thread) |
| `game.store.set(mod, key, value)` | a value kept with the slot; `""` takes it out (any thread) |
| `game.store.slot()` | the slot the store holds (the last one loaded), -1 before a load (the game's main thread) |

```ts
const mod = "example";
game.on("store_loaded", (slot) => {
  const seen = Number(game.store.get(mod, "seen") || 0) + 1;
  game.store.set(mod, "seen", String(seen)); // written with the game's next save of this slot
  game.note(`Slot ${slot} loaded ${seen} times with this script`);
});
```

`get` and `set` work on any thread, so a patch can keep a count in the store as it happens
([examples/scripts/pickups.ts](../../examples/scripts/pickups.ts)).

## Numbers

Every number in JavaScript is a double. Integers are exact up to 2^53; a 64-bit value above that (a register holding
something other than an address or a count) loses its low bits in `ctx.x(i)`, and `ctx.setX(i, v)` writes `v` as a
64-bit integer. An int argument to a native is cut to 32 bits. Addresses in the game's memory are well below 2^53 and
pass through exactly.

## Errors

A thrown error, from a script's top level or from any function the game calls, is a red note
`<file>:<line>: <message>` and a log line `scripts: <file>:<line>: <message>`; the line is the file's own, in
TypeScript too. The other scripts and handlers go on. A handler that throws stays registered and is reported each time.

An error while the scripts install (at a top level, a file that does not compile, a script left out for its name) is
followed at once by the loader's note for the install, which takes the red note's place: read those in the log
(`tools/zn log 40`, or `<data>/zonai/zonai.log`).

## When the scripts run again

Adding, changing or removing any script or module in `<data>/zonai/scripts` installs the scripts library again (the
folder is looked at every 60 frames). Every script then runs again from its top in a fresh context: handlers, patches
and values are registered anew and the old ones go, variables start over, queued `game.later` work is dropped, and a
patch that was left out is back. Values keep their numbers. What should outlive that belongs in a value or the store.

## The typings

`game.d.ts` (written by `tools/zn.py install`) types all of the above. The names a script can use:

| Type | What |
| --- | --- |
| `Vec3` | `[number, number, number]` |
| `Actor` | an actor's address, or `"player"` |
| `PouchItem` | an item of `game.pouch.items` |
| `PatchContext` | a patch function's `ctx` |
| `Running<N>`, `NodeState<N>` | what `game.node.start` returns, and what `then` passes |
| `Events` | the events and their handlers |
| `Enums`, `<Type>Member` | the game's enums, and each one's member names |
| `OneShotNodes`, `ExecuteNodes` | each script node's inputs and outputs |
| `GdInt`, `GdBool`, `GdFloat`, `GdString`, `GdEnum`, `GdVec3` | the game data names of each type (any other string is allowed too) |
