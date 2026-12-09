# totk-homebrew

Homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3 on the Mac. Upstream's runtime stays as it is; the mods
change, and new ones go in, **while the game runs**.

| Switch (`homebrew-mods.txt`, the Homebrew panel) | Mod |
| --- | --- |
| `freecam`, `freecam_map`, `freecam_world` | Free camera (key 0 / touchpad): left stick flies, right stick looks, R / L rise and sink, ZR / ZL fine speed (analog by how far pressed), d-pad up / down base speed, left / right zoom, B held 5x, A resets, Plus leaves; the minimap follows it and the world loads around it |
| `cart_surf` | No shield wear surfing on carts, sleds and ice |
| `korok_map`, `korok_minimap` | Every Korok on the map and minimap, the found ones checked |
| `ps_prompts` | PlayStation buttons as the button icon mod draws them (a remapped button: upstream's keycap) |
| `bow_trigger` | The DualSense's R2 bowstring builds up as Link draws instead of kicking back |
| `bow_fuse` | A material fused to a bow (aim, pick it in the arrow-fuse menu, ZL): `bow_fuse.cost` of it (default 5) once, then every arrow from that bow gets it free; shown and destroyed in the pouch like a fused shield |
| `sdk` | The SDK for the other mods: the game's natives and script nodes, the per-save store, save events ([Writing mods](#writing-mods)) |
| `scripts` | JavaScript mods: `<data>/homebrew/scripts/*.js`, reloaded when one changes |

The bow fuse in detail: aim with the bow, pick a material in the arrow-fuse menu (↑) as usual, then ZL while it is
on the arrow: `bow_fuse.cost` of it (default 5) are taken from the pouch, and that bow (the one in hand, not every bow
of its kind) is fused with it. Every arrow it draws gets the material as if picked, none taken; another material
picked in the menu is used for the shot, paid as usual. In the pouch it shows like a fused shield: the bow's icon
with the material on it, the fused name ("Keese Strong Construct Bow"), "Strong Construct Bow + Keese Wing", and
"Destroy fused material" in its menu, which unfuses it. The fuse follows its bow as the pouch is sorted or changes,
and ends when the bow breaks or leaves the pouch. It is saved with the game, in the SDK's per-save store (`sdk` must be
on): when the game writes a save slot, its fuses are written with it, and loading the slot brings them back. A slot's
fuses from before (`<data>/homebrew/bow_fuse/slot_NN.txt`) are taken into the store when it loads; once the game saves
that slot, the old file is kept as `slot_NN.txt.migrated`. The pouch needs at least one of the material for the game
to put it on the arrow; that one is not used. `bowfuse` in the command file logs each bow's state (while aiming),
`bowfuse clear` unfuses every bow, `bowfuse migrate <slot>` takes a slot's old file into the store at once. The icons are made from the game's own
(`hb.py install` decodes them once into `<data>/homebrew/bow_fuse/icons`); the material does not show on the bow in
the world or on Link in the pouch.

## The loader and the mod libraries

- **The loader** (`src/loader.m`, `src/ui.m`, `src/dev.m`, `src/hook.c`; `libtotk-homebrew.dylib`) is injected at start
  (`DYLD_INSERT_LIBRARIES` in the app's Info.plist) and never reloaded. It finds main and owns the veneer space, the
  patch table (each site's original bytes and the library that owns it), the switches, the live values and the stable
  dispatchers (the game's controller reads, upstream's prompt drawing, the DualSense trigger calls, keys, a 120 Hz tick).
- **One library per mod file** (`src/mods/<lib>.c` → `<lib>.dylib`; shared code in `src/mods/lib/`): freecam, korok,
  cart_surf, prompts, bow, bow_fuse; and two of several files, `src/sdk/` (sdk) and `src/scripts/` (scripts). Each is
  loaded, reloaded and unloaded on its own. The start versions are
  `<data>/homebrew/mods/<lib>.dylib`. A reload makes a fresh copy, installs its mods into staging (a mod that fails
  is taken back whole) and commits the diff: sites no longer patched get the game's own words back. A reload that
  would drop a mod now in is refused, and that library's running generation stays. An unchanged build is skipped.
  Hooks and replaces are made once per site, and a reload swaps only their function. A veneer whose bytes didn't
  change stays where it is. Kept memory (`h->keep`) carries state across reloads, so the free camera keeps flying.
  Unloaded, it lands first (`HB_STOP`).
- **What you see:**
  - **A note over the game on each reload:** green when it went in, red when something is out or refused.
  - **The in-game Homebrew panel:** key 9, hold the touchpad for a second, or the menu bar's Homebrew › Open the
    panel. Mods: per library its generation and time, start version or dev build, its mods (out ones with the reason,
    new ones marked) and its actions (keep as start version, back to start version, use the latest build, unload).
    Values: the live numbers. History: the recent reloads. Driven by the d-pad / stick, A, B, L / R or the keyboard;
    while it's open the game gets a controller at rest.

A mod is a C file in `src/mods/` with one `MOD(...)` per switch, or a script in `<data>/homebrew/scripts/`; see
[Writing mods](#writing-mods).

Upstream is reached by exported name only. `TOTK_HOMEBREW=0` leaves everything out. If a start ends within 20 s of
loading the mods, the next start runs without them, once, and a note says so.

```sh
make reload [FORCE=1]                     # build; the changed libraries into the running game as one batch (the answer prints)
tools/hb state                            # the developer socket (<data>/homebrew/dev.sock); "tools/hb help" lists the commands:
tools/hb read '[g_vr_cam+8]+0x60' 3 f64   #   memory, typed, through pointers; write (data only); scan; xref
tools/hb find u32 13 in 0x7030000000 0x100000000   # a value's places (u8..f64, str, hex bytes; in a range); refine, places
tools/hb dis main+0x628828 8              #   the live code (--static: from main.patched.bin, no game needed)
tools/hb trace main+0x16fdcc,main+0x209b754 4 10 x1=11   # temporary hooks: registers (and the text x0..x7 lead to) and
                                          #   backtraces of their next hits (optionally only those with a register's value)
tools/hb watchw 0x7086c1541c 4 10 rw      #   who reads / writes some bytes: hardware watchpoints on every thread
tools/hb pad zr 1.5 then zr+up 1 then zr 0.8   # Switch buttons (and sticks, rx=30000) held for the game, step by step
tools/hb watch sw:cart_surf u32 10        #   a value's changes; log / follow; window / capture; shot
tools/hb unload freecam                   #   and the loader's commands: load, reload, unload, keep, start, latest, set, value
python3.14 tools/hb.py install            # the loader and all libraries as the start versions (the game closed)
python3.14 tools/hb.py check --app <app> --out <dir> [--reload-test]   # a scripted session with the libraries
python3.14 tools/hb.py session --app <app> --out <dir> [--mods LIB,...]   # a game for research (3 h at most): its
                                          #   socket, its memory layout; --mods: only those libraries (more trace stubs)
python3.14 tools/hb.py update --bench     # upstream's latest: backup, update, install, check, benchmark; restored on failure
```

Reverse engineering without the game (`main.patched.bin`; a target is `main+0x...`, a name, or a string):

```sh
tools/hb strings 'ArrowAttach'            # strings in main (an extended regex)
tools/hb xref --static AttachmentArrow    # the code reaching a string or an address, each with its function
tools/hb callers main+0x253e60c           # the calls to a function
tools/hb func main+0x253e7d8              # the function holding it: its size, callers, the calls and strings in it
tools/hb decomp main+0x24f6b18 --here     # the function as C (Ghidra: make ghidra once; make ghidra-analyze for its own
                                          #   analysis, hours, swapped in when done)
tools/hb name main+0x628828 lookat_camera_update_site 'x20 the camera'   # tools/names.txt: labels everywhere
tools/hb romfs dump Item_Fruit_E 'AttachmentParam'   # the game's files: ls, members, dump (BYML, both byte orders), grep,
                                          #   get, msg (messages by label or text), icons (UI icons as PNGs)
```

`tools/hb` and the socket share the decoders (`src/scan.c`); the static ones are `build/hb-re` (`src/re.c`: functions
from call targets and prologues, the imports named from main's own dynamic symbols, pointers in data). Ghidra's project is
`build/ghidra` (`tools/ghidra/`: main cut into its segments, a function at each call target and import, the names).
`tools/names.txt` is what is known about main, by address.

A reloaded generation lives until the game closes, unless kept as the start version (the panel, `keep`). Asset mods (RomFS)
still need a restart. The findings behind each address are in the fork archive (`JohnDeved/MacNativeGames`, branch
`main`: `games/totk/runtime/homebrew_mods.h`, `freecam.h`) and in this repository's history, as are the Korok
check-mark icon script (`git show 464475f:tools/make_korok_map_icons.py`; its output is already in the mods folder)
and the first reverse-engineering helpers (`464475f:tools/re/`, now these commands).

## Writing mods

`src/hb.h` is the whole API between the loader and a library (ABI 2, only ever appended to). A mod's install stages
what it asks for; the loader commits a library's mods together, and a reload swaps them in place.

**Places by name.** `h->sym("pouch_add")` is main+offset of a name in `tools/names.txt`, as `hb.py install` writes it
to `<data>/homebrew/names.txt` with each function's first word from this game's main: a name whose word changed (another
game version) answers 0, and the mod is out with a log line instead of patching the wrong code. `h->find("08 80 40 f9
?? ?? ?? b4")` is the only match of a byte pattern. The mods use names only; `tools/hb name` adds one.

**Patching, Harmony-style.** Every kind chains: any number of mods on one place, run in their `MOD` order, each
unloaded on its own.
- `h->hook(site, fn)`: C before an instruction, with every register (`HBContext`: `x[31]`, `sp`, `nzcv`, `q[32]`);
  `c->skip = HB_SKIP` leaves the instruction out. To steer a branch, set the register or flag it tests.
- `h->after(site, fn)`: C after an instruction (after a `bl`: once the call returns).
- `h->prefix(func, fn)`: before a function: change its arguments, or return at once (`c->skip = HB_RETURN`, `x0` /
  `q0` the result).
- `h->postfix(func, fn)`: when it returns: `x0` / `q0` its result (changeable), `c->args` its arguments (`HBArgs *`).
  The return address is swapped for the postfix entry, the real one kept by stack pointer (safe under recursion).
- `h->replace(func, with)`: the function replaced; it returns the original to call (the next mod's replacement).
- `h->patch` / `space` / `put` / `jump`: words and veneers, for the rare place a hook is too slow (a hook costs about 12
  ns: the minimap's icon loop runs some 100,000 times a second, and is still fine).

`tools/hb patches` lists every place with the mods on it, in order.

**A mod in a few declarations** (`src/hb.h`; `hb_host` is the library's host, set by `MOD`):

```c
#define PLACES(X, F) X(pause_actions_weapon_case) F(equipment_nocked_arrow, uint64_t, (uint64_t user))
HB_PLACES(game, PLACES)              /* game.at.<name> (main+), game.<name>(...) for functions */
static const HBSite SITES[] = {      /* hooks, afters, prefixes, postfixes, replacements, patches by name */
    HB_REPLACE("game_data_int", my_int, &gd_int),
    HB_HOOK("arrow_material_check", at_check),
    HB_PATCH("map_icon_frame_convert", HB_NOP),
};
MOD(name, 60, "key", "title", "section", NULL) {
    return game_resolve() && HB_SITES(SITES);   /* a missing name: logged, the mod out */
}
```

- `hb_q_f` / `hb_q_d` / `hb_set_q_f` / `hb_set_q_d`: a hook's vector registers as floats and doubles;
  `GAME(type, addr)`: the game's memory directly where the game itself just used it (hot hooks); `game_u64`,
  `game_cstr`, `game_link_actor`, `game_equipped` (`src/sdk/game.h`): fault-safe reads.
- `HB_LOG("%d fused", n)`: a log line with the library's name; `h->note` shows a line over the game and logs it.
- `hb_now_ns()`, `HB_MS(n)`, `HB_S(n)`; `hb_every(&last, HB_MS(250))`: 1 at most once a period, one thread of many;
  `HB_LOCKED(&mutex) { ... }`: a return or break in it unlocks.
- `h->take_pad(HB_LIB, 1)` / `h->pad_read(HB_LIB, &in)`: the controller taken from the game (it gets one at rest;
  buttons held as it is given back stay away from it until let go), as the Homebrew panel takes it;
  `h->hold_back(HB_BUTTON_ZL)`: buttons kept from the game until let go; `h->input_free(HB_INPUT_KEY0)` /
  `HB_INPUT_TOUCHPAD`: the game has the input and the player's layouts do not use it.
- `h->path(HB_DIR_USER | HB_DIR_PROFILE | HB_DIR_DATA | HB_DIR_HOMEBREW | HB_DIR_ROMFS_MODS, file, out, n)`: the
  folders; `h->keep_fresh(key, size, &fresh)`: kept memory that says whether it was just made.

**Services.**
- `h->on_frame(fn)`: once a frame on the game's main thread (between the frame's draw and calc, where none of the
  game's own work runs); `h->on_game_thread(fn, arg)`: work for it from any thread (2 ms a frame at most).
- `h->provide(name, version, table, size)` / `h->use(name, version)`: a library's functions for the others, in a
  table that stays valid for good (each entry returns 0 while its provider is out; a reload swaps them in place).
- `h->on_event(name, fn)` / `h->emit(name, data, n)`; `h->on_request(word, fn)`: `tools/hb <word> ...` answered by the
  library; `h->on_command(fn)`: lines of the command file.
- `h->keep`, `h->sw`, `h->value` (a live number in the panel), `h->data_path`, `h->post` (a loader command), `h->log`,
  `h->note`, `h->read`, `h->upstream` (an export of upstream's runtime by name), and the input dispatchers `on_pad` /
  `on_key` / `on_tick` / `on_prompt` / `on_slope` / `on_trigger_off`.

**The game's own names, not numbers.** `src/sdk/game_enums.h` is made from the game (`make enums`: `tools/enums.py`
reads its sead enum lists in main and its game data list; `tools/enums.txt` names the ones the mods use):
`POUCH_CATEGORY_BOW`, `POUCH_REASON_SCRA_BUILD`, `DYNAMIC_EQUIPMENT_SLOT_BOW`, `GD_HASH_NAME` (a game data name's murmur3),
`GD_SIZE_POUCH_BOW_CONTENT`. `src/sdk/game.h` names the objects' fields the mods read (`ACTOR_COMPONENTS`,
`WEAPON_FUSED`, `CAMERA_UP`, ...), with small readers (`game_link_actor`, `game_actor_name`, `game_equipped`); a field
marked `@<site>` is the immediate of the game's own instruction there, and `tools/enums.py check` (run by `hb.py check`
and `install`) decodes each one. `src/hb.h` has the controller's buttons (`HB_BUTTON_ZL`), the Mac's keys
(`HB_KEY_DIGIT_0`), `HB_NZCV_Z` and `HB_NOP`.

**The SDK** (`sdk.dylib`, `src/sdk/sdk.h`): `const SDK *sdk = sdk_use(h);` in an install, then natives. The list is
`src/sdk/natives.def` (`make docs`: `build/docs/natives.md`, `enums.md`, `nodes.md`); a new native is one line there.
- **Game data by path**: `sdk->gd_get_int("Pouch.Bow.Content[2].Life", &v)`, a top-level name
  (`"DemonStatue_MeetCount"`), an array's item (`"OldKorok_ExpandPouchNum[0]"`); ints, bools, floats, strings, enums
  by their member's name (`gd.get_enum`), vec3s, an array's size (`gd.size`), sets; through the game's own getters and
  setters, from any thread for reads. `hb.py install` writes the 6,000-odd names found in the game's scripts to
  `<data>/homebrew/gamedata.txt`.
- **The pouch**: `pouch.count` (`count_now` from any thread), `add`, `remove` (a `PouchReason`), `list` (a category's
  items), `item` (one: name, count, effect, value), `index` (an item's place), `equipped`, `use`,
  `destroy_attachment`, `cursor` (the pause menu's selection). A change shows in a count from the next frame.
- **Formatted paths and keys** (`src/sdk/sdk.h`): `sdk_gd_intf(sdk, &v, "Pouch.Bow.Content[%d].Life", i)`,
  `sdk_gd_stringf`, `sdk_gd_enumf`, `sdk_store_getf` / `setf`; `gd.record(path)` (a struct entry's record),
  `gd.hash(name)`.
- **Actors**: `player.actor`, `player.pos`, `player.equipped` (a `DynamicEquipmentSlot`), `player.equip_user` (any
  thread, as of the last frame), `actor.find`, `actor.name`,
  `actor.pos`, `actor.spawn("Item_Fruit_A", xyz)`. **Text**: `msg.text("ActorMsg/PouchContent", "Item_Enemy_18_Name")`
  in the game's language, its tags left out.
- **Enums**: `enums.value`, `enums.name`, `enums.members`; a native's enum argument (`{Type}` in its signature) takes
  a member's name on the socket and in scripts (`tools/hb call pouch.list Bow`).
- **The per-save store**: `sdk->store_set(mod, key, value)`, kept with the save slot (written when the game writes it,
  back when it loads: event `store_loaded`). bow_fuse keeps its fuses there.
- **The game's script nodes**: `sdk->node_run(name, "Param=value ...", owner, out)` runs a Query or OneShot node once
  (an enum input by its member's name: `ActionVerb=Run`); `node.start` / `node.state` / `node.stop` run an Execute
  node over frames (enter, then each frame an update and its result, leave when it is done or stopped), as the game's
  AI drives them. `tools/nodes.py` reads all 5,863 classes from main at install (vtable, size, slots, parameters with
  the romfs's defaults and enum types). Refused: classes with member objects of their own, ones that read their AI
  instance's fields beyond the owner, or link listeners into it.
- **Events**: `save_write`, `save_read`, `store_loaded`, `pouch_changed` (a count set or added to: category, index,
  item, old, new), `menu_open` / `menu_close` (the pause menu's item pages). `tools/hb events` shows their state.

```sh
tools/hb natives                                              # the natives with their signatures
tools/hb call pouch.list Bow                                  # one, on the game's main thread
tools/hb call gd.get_string 'Pouch.Bow.Content[0].Name'
tools/hb call actor.spawn Item_Fruit_A 1768,127,278
tools/hb enums Pouch; tools/hb enums PouchCategory            # the game's enums, one's members
tools/hb nodes 'GameData(Int|Bool)$'                          # node classes and their parameters
tools/hb node QueryBSAGetActionVerbID ActionVerb=Run          # one run: its outputs
tools/hb call node.start ExecuteCctWaitUntilLanding "" player; tools/hb call node.state 1
tools/hb sym pouch_add; tools/hb code 'ff 03 01 d1 fd 7b 01 a9'; tools/hb patches; tools/hb events
```

**JavaScript** (`scripts.dylib`, JavaScriptCore): each `<data>/homebrew/scripts/*.js` runs in a context of its own. A
script's top level registers; the game is called from handlers, on the game's main thread (natives marked "any
thread", like game data reads and enums, also at the top level). A script changed, added or removed while the game
runs has the library installed again; an error is a red note with its file and line. `hb.py install` writes
`game.d.ts` and `jsconfig.json` beside the scripts (`tools/docs.py --dts`): VS Code completes the natives, the game's
enums, node names with their parameters and game data names, and checks the scripts' types.

```js
const every = game.value("every", "Log every n frames", 1, 1000, 300); // a live value in the panel
game.patch.prefix("pouch_add", (ctx) => console.log("pouch_add", ctx.x(2)));   // fn(ctx) on the game's thread there
game.on("frame", () => {
  const pos = game.player.pos();                                     // a native: [x, y, z], or undefined
  const n = game.node("QueryGetPouchContentNumByActorName", { ActorName: "Item_Enemy_18" }).Num;
});
game.on("pouch_changed", (e) => game.note(`${game.msg.text("ActorMsg/PouchContent", `${e.item}_Name`)}: ${e.new}`));
game.on("store_loaded", () => game.later(() => console.log(game.pouch.items(game.enum.PouchCategory.Bow))));
game.node.start("ExecuteCctWaitUntilLanding", {}, "player").then((s) => console.log(s.state));
```

`game.<area>.<name>(...)` are the natives (one with an out returns it, one with several an object by their names:
`game.pouch.item("Bow", 0)` → `{name, count, effect, value}`); `game.enum.<Type>.<Member>`;
`game.pouch.items(category)`; `game.node(name, {...}, owner)` and `game.node.start(...)` (`{id, state, done, outputs,
stop(), then(fn)}`); `game.on` (`frame`, `save_write`, `save_read`, `store_loaded`, `pouch_changed`, `menu_open`,
`menu_close`); `game.later(fn)`; `game.value`; `game.patch.hook` / `prefix` / `postfix` (named places; `ctx.x(i)`,
`ctx.setX(i, v)`, `ctx.ret(v)`, `ctx.arg(i)`; a patch called over 2,000 times a second is left out); `game.note`;
`console.log`. Examples: `examples/where.js`, `examples/pickups.js`, `examples/inventory.js`.

## Development

```sh
brew install llvm shellcheck shfmt && make dev-tools   # once: clang-format / clang-tidy, shell tools; .venv: ruff, mypy, vulture, lizard
make format                                            # clang-format (C / Objective-C), ruff (Python), shfmt (tools/hb)
make lint                                              # all of the checks below
make test                                              # the hook engine's tests, under the sanitizers
```

The build itself treats every warning as an error: `-Wall -Wextra` and the further ones that find bugs here (the list,
with why not `-Weverything`, is at the top of the Makefile). `make lint` fails on any finding:
- the formatting (`.clang-format`, `ruff format`, `shfmt -i 2 -ci -bn -sr`; 120 columns, one statement per line, braces
  always, a blank line between definitions);
- clang-tidy (`.clang-tidy`): every family that applies to C and Objective-C, with what is off and why;
- ruff with every rule, the preview ones too (`ruff.toml`, the exceptions and their reasons), mypy `--strict` with
  its optional error codes, and shellcheck with every optional check (`.shellcheckrc`, the same);
- unused Python (vulture) and unused global C functions (`deadcode`);
- functions over complexity 15, 80 lines, nesting 4 or 7 parameters, and duplicate blocks (lizard, clang-tidy).

`make test` runs `tests/`: the relocator (every kind of instruction a hook moves, a handler changing a register or
skipping the instruction, a replaced function calling its original), chains (hooks, prefixes returning at once,
postfixes under recursion, chained replacements) under the address and undefined-behaviour sanitizers, and a hook's
chain swapped 100000 times while another thread runs its site, under the thread sanitizer. `hb.py check
--reload-test` also loads `tests/mods/svc_a.c` and `svc_b.c` (two libraries on one function, a surface, an event, a
request) and `tests/scripts/*.js`, and calls the natives and nodes through the socket.
