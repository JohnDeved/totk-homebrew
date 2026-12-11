# Services

Besides patching, the loader gives a C mod a set of services through the same table, `ZNHost`: switches and live
values for the player, memory that survives reloads, the log and notes, commands, keys and the controller, folders,
work on the game's main thread, events, functions shared between libraries, requests from `tools/zn`, the SDK's calls
into the game, and a landing before an unload. This page shows how to use each; the exact declarations are in
[the host API](host-api.md), patching is [its own page](patching.md), and which thread runs what is explained in
[threads](../threads.md). New here? Start with [your first C mod](getting-started.md).

Handlers and building blocks are registered in an install (the body of `ZN_MOD`); outside one they are ignored with
a log line. A library's handlers are swapped with its generation at each reload.

## Which thread runs what

| Code | Thread |
| --- | --- |
| an install (`ZN_MOD`'s body) | the loader's start thread at the game's start (the start versions), its command thread for every later load |
| `ZN_STOP` | the loader's command thread |
| `on_command` handlers | the command thread |
| `on_request` handlers | the developer socket's thread |
| `on_frame` handlers, `on_game_thread` work | the game's main thread, once a frame |
| hooks, prefixes, postfixes, replacements | whichever game thread runs that code, several at once |
| `on_pad` handlers | the game's thread reading its controller |
| `on_key`, `on_tick` handlers | the app's main thread (AppKit's, not the game's) |
| `on_event` handlers | the thread that emits the event |
| `on_slope`, `on_trigger_off` handlers | the thread upstream sets the DualSense trigger on |

## Switches and parents

`h->sw(key)` returns a pointer to the switch's flag, 1 while it is on and its parent (if any) is on. Each `ZN_MOD`'s
key is a switch; the player sets it in the panel, with `tools/zn set <key> 0|1` or the command file's
`set <key> 0|1`, and the loader keeps the ones that are off in `<data>/zonai-mods.txt`. A mod stays installed while its
switch is off: read the flag in your handlers.

```c
ZN_MOD(korok_map, 30, "korok_map", "Every Korok on the map (found ones checked)", "Koroks", NULL) {
    map_on = h->sw("korok_map");
    return ZN_SITES(MAP);
}

ZN_MOD(korok_minimap, 31, "korok_minimap", "On the minimap too", "Koroks", "korok_map") {
    mini_on = h->sw("korok_minimap");
    return ZN_SITES(MINIMAP);
}
```

A library can also have switches beside its mods: `h->add_switch(key, title)`, only while a mod installs, adds a
row under the library in the panel (8 at most) and returns the switch's flag as `h->sw` does; its parent is the
library's first mod's switch. The scripts library makes each script's `game.switch` with it. Check `ZN_HAS(h,
add_switch)` first in a library that may run under an older loader.

`ZN_MOD`'s last argument makes `korok_minimap` a child of `korok_map` (a mod of the same library): its flag is 0
while `korok_map` is off, and the panel shows it indented under it. Any switch can be read by its key
(`mods/freecam.c` reads its two children's).

## Live values

`h->value(key, title, lo, hi, fallback)` makes a number the player changes in the panel's values page (or with
`tools/zn value <key> <number>`) and returns a pointer to it, valid for good: read `*value` whenever you need it. It
starts at the value saved in `<data>/zonai/zonai-values.txt` (written whenever it changes), else at `fallback`, and is
kept within `lo` .. `hi`; the panel steps it by about a fortieth of the range. It answers `NULL` when `lo` is not below
`hi`, `fallback` is not a number, or 64 values are in use.

```c
v_speed = h->value("freecam.speed", "Start speed (m/s; A resets to it)", 1, 100, 12);
v_boost = h->value("freecam.boost", "Boost while B is held (x)", 1, 20, 5);
v_look = h->value("freecam.look", "Look speed", 0.5, 5, 1.92);
```

## Kept memory

A reload loads a fresh copy of the library, so its static variables start over. `h->keep(key, size)` is zeroed memory
the loader keeps for the whole session: the same key and size give the same memory in every generation, and after an
unload and a load again. `h->keep_fresh(key, size, &fresh)` also says whether it was just made. A new size with the
same key is new memory, so when the layout changes, change the key (`freecam` uses `"freecam.2"`, `bow_fuse`
`"bow_fuse.kept3"`). Keys are up to 47 characters; call it in the install.

```c
typedef struct {
    _Atomic int taking;
    uint64_t presses;
} State; /* kept across reloads (a new layout: a new key) */

static State *st;
```

```c
ZN_MOD(pad_peek, 97, "pad_peek", "Pad peek", "Pad peek", NULL) {
    int fresh = 0;
    st = h->keep_fresh("pad_peek.1", sizeof(State), &fresh);
    sdk = sdk_use(h);
    if (!st || !sdk) {
        return 0;
    }
    if (!fresh && atomic_load(&st->taking)) {
        (void)h->take_pad(ZN_LIB, 1); /* reloaded while taking: this generation's take */
    }
    h->on_frame(frame);
    h->on_command(command);
    return 1;
}
```

This is how the free camera keeps flying through a reload of its own library.

## Notes and the log

| Call | What it does |
| --- | --- |
| `ZN_LOG("%d fused", n)` | a line in `<data>/zonai/zonai.log` (and stderr) after the library's name; any thread |
| `h->log(fmt, ...)` | the same without the name |
| `h->note(text, bad)` | a line over the game picture for a few seconds, green, or red when `bad` is 1; also logged (`note: ...`); any thread |
| `h->hud(ZN_LIB, key, spec)` | a row kept in the HUD over the game's bottom left till it is taken out (`spec` `NULL`; `key` `NULL`: all of the library's) or the library goes: `spec` a JSON object (`"label"`, `"value"` 0..1 for a bar, `"text"`, `"color"`); 16 rows for all; any thread (`ZN_HAS(h, hud)`) |

While a command from the developer socket runs, the lines logged on the command thread are also the socket's
answer, so `tools/zn <word>` prints what your `on_command` handler logged.

## Commands

`h->on_command(fn)` gets every line of the command file (`<data>/zonai/commands.txt`) that is not one of the loader's
commands, and every developer-socket line that no socket tool, library request or loader command takes, on the
command thread. Each mod's handler sees each such line: compare the whole line.

```c
/* "bowfuse": the state in the log (while aiming); "bowfuse clear": every bow unfused */
static void command(const char *line) {
    if (strcmp(line, "bowfuse") == 0) {
        atomic_store(&status_pending, 1);
    } else if (strcmp(line, "bowfuse clear") == 0) {
        ZN_LOCKED(&lock) {
            for (int i = 0; i < BOWS; i++) {
                drop_icon(kept->at[i].material[0] ? kept->at[i].icon : -1);
                memset(&kept->at[i], 0, sizeof kept->at[i]);
                kept->at[i].icon = -1;
            }
            store_fuses();
        }
        ZN_LOG("every bow unfused");
    }
}
```

(`mods/bow_fuse.c`.) The loader reads new whole lines every 50 ms; lines already in the file at the start are
skipped. Its own commands (`reload`, `set`, `value`, `keep`, `state`, `patches`, ...) are listed in
[the developer socket](../reference/socket.md).

`h->post(line)` queues one of the loader's commands for the command thread, as if it were a line of the file; it runs
later, after the current one (16 wait at most). The scripts library installs itself again this way when a script changes
(`host->post("again scripts")`).

## Keys, the tick and the controller

### Keys and the 120 Hz tick

| Call | What the handler gets |
| --- | --- |
| `h->on_key(fn)` | `fn(code)` for each key pressed on the Mac: the virtual key code (`ZN_KEY_DIGIT_0`, `ZN_KEY_F5`, ...). Not repeats, not with Command held, not while the panel is open; the key still reaches the game |
| `h->on_tick(fn)` | `fn(pads, n)` 120 times a second with up to 8 controllers: `ZNPad` has `id` (the controller), `touchpad` (1 on the tick of a tap, -1 for a controller without one), `left` and `right` (the triggers, 0 to 1). Not while the panel is open |
| `h->input_free(ZN_INPUT_KEY0)`, `h->input_free(ZN_INPUT_TOUCHPAD)` | 1 when the game has the input (upstream's settings panel is closed) and the player's layouts (`keyboard.txt`, `controls.txt`) do not use that input; the touchpad also must not be the settings button |

### Toggles

A mod switched on and off by key 0, a touchpad tap or a command line takes all three with one call:
`h->on_toggle(inputs, command, fn)`. `inputs` is `ZN_TOGGLE_KEY0`, `ZN_TOGGLE_TOUCHPAD` or both; each counts only
while `input_free` says the input is free. `command` is the command line that toggles it (NULL: none). `fn(input)`
gets `ZN_INPUT_KEY0`, `ZN_INPUT_TOUCHPAD`, or 0 for the command, on the thread it came on (a key or a tap: the Mac's
main thread; the command: the command thread), so keep it to setting state. From `mods/freecam.c`:

```c
/* key 0, a touchpad tap, the command "freecam" (on_toggle) */
static void toggle(int input) {
    (void)input;
    set(!atomic_load(&fc->want));
}
...
    h->on_toggle(ZN_TOGGLE_KEY0 | ZN_TOGGLE_TOUCHPAD, "freecam", toggle);
```

Key 9 opens the Zonai Hook panel (unless `keyboard.txt` uses it) and does not reach the mods.

### The game's controller reads

`h->on_pad(fn)` calls `fn(style, n, states)` each time the game reads its controller, on that thread, with the `n`
states it got (`ZNNpad`: `buttons` with `ZN_BUTTON_*` bits, the sticks `lx`, `ly`, `rx`, `ry`). The handler may change
them before the game sees them. `h->hold_back(buttons)` keeps buttons from the game from its next read until each is
let go. From `mods/bow_fuse.c`, ZL held while aiming turned into Up held (the game's material menu), and the
fuse armed when it is let go:

```c
static void pad(int style, int n, ZNNpad *o) {
    (void)style;
    if (n < 1) {
        return;
    }
    const int held = (o[0].buttons & ZN_BUTTON_ZL) != 0;
    const int was = atomic_exchange(&zl_was, held);
    if (held && !was && *on && zn_now_ns() - atomic_load(&aiming_ns) < SEEN_NS) {
        atomic_store(&menu, 1);
    }
    if (!atomic_load(&menu)) {
        return;
    }
    if (o[0].buttons & ZN_BUTTON_B) { /* B: the menu closed as the game closes it, nothing fused */
        atomic_store(&menu, 0);
        return;
    }
    if (held) { /* the game sees Up held, not ZL */
        for (int k = 0; k < n; k++) {
            o[k].buttons = (o[k].buttons & ~(uint64_t)ZN_BUTTON_ZL) | ZN_BUTTON_UP;
        }
        return;
    }
    atomic_store(&menu, 0); /* let go: Up too (this read has neither); the pick goes on the arrow, then the fuse */
    atomic_store(&fuse_from, zn_now_ns() + PICK_NS);
    atomic_store(&fuse_until, zn_now_ns() + FUSE_WAIT_NS);
}
```

A handler sees the buttons after `hold_back` took its own out: to know when a button is let go, change the states
yourself, as here.

### Taking the controller

`h->take_pad(ZN_LIB, 1)` takes the controller from the game, as the panel does: the game gets one at rest, and your
library reads the real one with `h->pad_read(ZN_LIB, &in)`, which answers 1 while the take is on. `ZNPadIn` has
`held` (the buttons held now), `pressed` (those pressed since the last `pad_read`), the sticks, and `at` (when the game
last read it, in `zn_now_ns` time). `h->take_pad(ZN_LIB, 0)` gives it back; buttons still held then stay away from the
game until they are let go. The key must be a string literal of your library's, which `ZN_LIB` (the library's name)
is: it also tells the loader whose take it is, so a take ends with the generation that made it.

```c
static void take(int on) {
    atomic_store(&st->taking, on);
    (void)zn_host->take_pad(ZN_LIB, on);
}

/* the taken controller's presses; B gives it back */
static void read_pad(void) {
    ZNPadIn in;
    if (zn_host->pad_read(ZN_LIB, &in) && in.pressed) {
        st->presses++;
        ZN_LOG("pressed %#llx (%llu so far)", (unsigned long long)in.pressed, (unsigned long long)st->presses);
        if (in.pressed & ZN_BUTTON_B) {
            take(0);
        }
    }
}
```

`read_pad` runs in the library's frame handler; the command `pad_peek` calls `take` (below).

`h->pad_now(ZN_LIB, &now, sizeof now)` reads the same take with the analog triggers too: `ZNPadNow` adds `lt` and
`rt` (0 to 1: the most pressed Mac controller's at the 120 Hz tick, 0 without one) and `triggers_at`. `freecam` takes
its fine speed from them.

### Prompts and the DualSense triggers

| Call | What the handler does |
| --- | --- |
| `h->on_prompt(fn)` | `fn(device, codepoint)` as upstream draws a button prompt: -1 lets upstream draw it, 0 keeps the font's own glyph; the first handler that answers 0 or more decides (`mods/prompts.c`) |
| `h->on_slope(fn)` | `fn(trigger, start, end, lo, hi, original)` when upstream sets a DualSense trigger's slope feedback: 1 when handled (call `original` yourself, as `mods/bow.c` does over time), 0 to pass it on |
| `h->on_trigger_off(fn)` | `fn(trigger)` when the game turns a trigger's effect off |

`h->game_input()` is 1 while the game has the input (upstream's settings panel closed).

## Folders

`h->path(root, file, out, n)` writes `<root>/<file>` into `out` and answers 1 when the folder is known; `file` may
be empty for the folder itself.

| Root | The folder |
| --- | --- |
| `ZN_DIR_ZONAI` | `<data>/zonai`, or a scripted session's own |
| `ZN_DIR_DATA` | `<data>`, the folder of `controls.txt` |
| `ZN_DIR_USER` | `~/Library/Application Support/MacNativeGames/TOTK`, also in a session |
| `ZN_DIR_PROFILE` | the game's profile (`TOTK_PROFILE_DIR`, else `profile` in the user's folder above) |
| `ZN_DIR_ROMFS_MODS` | the RomFS mods (`TOTK_ROMFS_MODS`); 0 when none is set |

`h->data_path(file, out, n)` is `<data>/zonai/<file>`: put a library's own files there. From the SDK's
`src/sdk/icons.c`, where it reads the decoded icons and writes the captured ones:

```c
    (void)h->path(ZN_DIR_USER, "zonai/icons", src_dir, sizeof src_dir);
    (void)h->path(ZN_DIR_PROFILE, "cache/0/icon", dest_dir, sizeof dest_dir);
```

## The game's main thread

The SDK's natives that run game code, and most game functions a mod calls itself, belong on the game's main thread.

| Call | What it does |
| --- | --- |
| `h->on_frame(fn)` | `fn()` once a frame on the game's main thread, between the frame's draw and calc, where the game runs nothing of its own; before the queued work |
| `h->on_game_thread(fn, arg)` | `fn(arg)` queued for the game's main thread from any thread: 1, or 0 when the queue (256) is full. Queued work runs in order, 2 ms of it a frame at most; a library's work is dropped when it is reloaded or unloaded before it ran |

```c
/* queued from the command thread, run on the game's main thread */
static void count_wings(void *arg) {
    (void)arg;
    ZN_LOG("%d Keese Wings", sdk->pouch_count("Item_Enemy_18"));
}

static void command(const char *line) {
    if (strcmp(line, "pad_peek") == 0) {
        take(!atomic_load(&st->taking));
    } else if (strcmp(line, "pad_peek wings") == 0 && !zn_host->on_game_thread(count_wings, NULL)) {
        ZN_LOG("the game thread's queue is full");
    }
}
```

### Timers

`h->delay(ns, where, fn, arg)` calls `fn(arg)` once `ns` have passed: on the game's main thread at the first frame
after (`ZN_ON_GAME`), or on the Mac's (`ZN_ON_MAC`, where the DualSense calls go). It answers the timer's id (0 when
64 wait already); `h->cancel_delay(id)` takes it back (1 when it had not run). A library's timers are dropped when it
is reloaded or unloaded. `mods/bow.c` builds the trigger's effect up in twelve of them:

```c
static void step(void *arg) {
    Ramp *r = arg;
    ...
    r->original(r->trigger, r->start, r->end, r->lo * f, r->hi * f);
    r->step++;
    if (f >= 1 || !zn_host->delay((uint64_t)(*build_up / (double)STEPS * 1e9), ZN_ON_MAC, step, r)) {
        free(r);
    }
}
```

## Events

`h->on_event(name, fn)` calls `fn(name, data, n)` for each `h->emit(name, data, n)` of that name, from any library,
on the emitting thread. Names are 1 to 31 characters. The SDK's events (save writes and reads, the store, the pouch,
the pause menu) are listed in `include/zonai/events.def` and [events](../sdk/events.md); a library may emit its own.
The data is the emitter's: copy what you keep.

```c
/* the SDK's store read for a slot (on the game's file thread): its fuses onto the bows once they are in */
static void store_loaded(const char *name, const void *data, size_t n) {
    int slot = -1;
    (void)name;
    if (n >= sizeof slot) {
        memcpy(&slot, data, sizeof slot);
    }
    if (slot < 0) {
        return;
    }
    atomic_store(&load_ns, zn_now_ns());
    atomic_store(&load_slot, slot);
}
```

(`mods/bow_fuse.c`, registered with `h->on_event("store_loaded", store_loaded)`.) The SDK emits its save and pouch
events on the game thread doing that work, which need not be the main one (each event's thread is in
[events](../sdk/events.md)): note what happened there, and do the work that needs the main thread from a frame handler
or queued work.

## Surfaces: libraries for each other

A library offers functions to the others as a surface: a named, versioned table of function pointers.

```c
static uint64_t frames_now(void) {
    return atomic_load_explicit(&frames, memory_order_relaxed);
}

static const struct {
    uint64_t (*frames)(void);
} CLOCK = {frames_now};
```

```c
ZN_MOD(clock, 95, "clock", "Frame clock", "Clock", NULL) {
    h->on_frame(frame);
    h->on_event("clock_ping", pinged);
    h->on_request("clock", answer);
    return h->provide("clock", 1, &CLOCK, sizeof CLOCK);
}
```

Another library takes it with `h->use`:

```c
typedef struct {
    uint64_t (*frames)(void);
} Clock;

static const Clock *clock_api; /* valid for good: its entries return 0 while the provider is out */

static void command(const char *line) {
    if (strcmp(line, "clock") == 0) {
        ZN_LOG("%llu frames so far", (unsigned long long)clock_api->frames());
        zn_host->emit("clock_ping", "asked", 5);
    }
}

ZN_MOD(clock_user, 96, "clock_user", "Frame clock user", "Clock", NULL) {
    clock_api = h->use("clock", 1);
    h->on_command(command);
    return clock_api != NULL;
}
```

| Call | Rules |
| --- | --- |
| `h->provide(name, version, table, size)` | in an install; `size` / 8 function pointers, 256 at most; a name of 1 to 31 characters, a version from 1; one library provides a name and version (another's is refused); 8 surfaces a library. A later version of a surface only appends entries; `use` takes the version it asks for, exactly |
| `h->use(name, version)` | any thread, any time: the loader's copy of the table, which stays valid for good. Before the provider is in and after it is out every entry returns 0; at the provider's reload the entries are swapped in place. `NULL` when the name is too long or 32 surfaces are in use |

The calls run the provider's code on the caller's thread. The SDK is one such surface, `"sdk"`.

## Requests: your own `tools/zn` words

`h->on_request(word, fn)` answers `tools/zn <word> ...` on the socket's thread: `fn(line, out, n)` gets the whole line,
writes its answer into `out` (64 KiB) and returns 1, which `tools/zn` prints followed by `ok`, or 0 for an
`error: <out>` answer.

```c
/* tools/zn clock: the answer into out (n bytes); 1, or 0 for "error: <out>" */
static int answer(const char *line, char *out, size_t n) {
    (void)line;
    snprintf(out, n, "%llu frames", (unsigned long long)frames_now());
    return 1;
}
```

The socket's own tools (`read`, `trace`, ...) come first, then the libraries' words, then the loader's commands: pick a
word that none of them uses ([the developer socket](../reference/socket.md)). The SDK answers `call`, `natives`,
`node`, `nodes`, `enums` and `events` this way.

## The SDK

`sdk.dylib` offers the game's own functions, script nodes, game data and a per-save store as the surface `"sdk"`:

```c
#include <zonai/sdk.h>

static const SDK *sdk;
```

```c
    sdk = sdk_use(h);
```

`sdk_use(h)` is `h->use("sdk", SDK_VERSION)`: the table is valid for good, and every entry returns 0 while `sdk.dylib`
is out. Each native is `sdk-><area>_<name>(...)`, one per line of `include/zonai/natives.def`, all listed with their
arguments in [natives](../sdk/natives.md). A native runs game code, so call it on the game's main thread (`on_frame`,
`on_game_thread`), unless its description ends "(any thread)" (game data reads, the store, enums), or "(the game's
threads)" (also from a hook where the game calls it). Text outs take `SDK_NAME` (64), `SDK_LINE` (256) or
`SDK_TEXT` (4096) bytes, as the native says.

`<zonai/sdk.h>` adds printf-style forms for paths and keys: `sdk_gd_intf`, `sdk_gd_stringf`, `sdk_gd_enumf`,
`sdk_store_getf`, `sdk_store_setf`, and `sdk_store_putf` / `sdk_store_scanf` (a value written and read back with a
format); `sdk_pouch_items(sdk, category, out, most)` fills `SDKItem`s (name, count, effect, value) with a category's
items in order, as `game.pouch.items` has them. Two more surfaces come with it: `sdk_nodes(h)`, the game's script
nodes as typed calls ([nodes](../sdk/nodes.md)), and `sdk_gdfields(h)`, game data fields a library answers instead
of the game ([game data](../sdk/gamedata.md#answering-fields-instead-of-the-game)).

```c
/* game data by path, every 10 s (reads: any thread) */
static void check_bow(void) {
    int life = 0;
    if (zn_every(&checked, ZN_S(10)) && sdk_gd_intf(sdk, &life, "Pouch.Bow.Content[%d].Life", 0)) {
        ZN_LOG("the first bow's life: %d", life);
    }
}
```

| Area | Pages |
| --- | --- |
| `gd` (game data by path) | [game data](../sdk/gamedata.md) |
| `store` (values kept with the save slot) | [the per-save store](../sdk/store.md) |
| `pouch` (with tags: a mod's text on one item, moved with it), `player`, `actor`, `msg`, `enums`, `icon`, `menu`, `mem` | [natives](../sdk/natives.md); tags: [the per-save store](../sdk/store.md) |
| `node` (the game's script nodes) | [nodes as calls](../sdk/nodes.md) (`sdk_nodes`: values in their own types); by text, [natives](../sdk/natives.md): `node.run` runs a Query or OneShot node once by name with `"Param=value ..."` inputs and an owner actor, its outputs as `Param = value` lines; `node.start`, `node.state`, `node.stop` run an Execute node over frames (16 at a time) |

What the game offers through all of these, with recipes: [what a mod can do](../game.md).

`tools/zn natives` lists the natives, `tools/zn call <area.name> ...` runs one on the game's main thread, and
`tools/zn nodes <regex>` / `tools/zn node <Name> Param=value ...` find and run nodes, all in the running game.

## Landing before an unload: `ZN_STOP`

A library may define `ZN_STOP`: before it is unloaded (`tools/zn unload`, the panel's "Unload"), the loader calls it
on the command thread until it returns 1, every 20 ms for about a second, then unloads it either way. A reload does not
call it. From `mods/freecam.c`, the camera back to Link first:

```c
/* before an unload: back to Link, the game's field of view back */
ZN_STOP {
    if (!fc) {
        return 1;
    }
    fly(0);
    os_unfair_lock_lock(&fc->lock);
    const int landed = !fc->active && !fc->restoring;
    os_unfair_lock_unlock(&fc->lock);
    return landed;
}
```

The loader takes back the library's hooks, patches, handlers, surface entries, queued work, timers and controller
take itself; `ZN_STOP` is for what only the mod knows about.

`ZN_SAVE` is the other last word: before the library's running generation is replaced (a reload, `again`), not
unloaded, the loader calls it once on the command thread. What the next generation needs goes into kept memory there;
the scripts library keeps `game.keep`'s objects that way. Most mods keep their state in kept memory all along and need
neither.

## Newer calls: `ZN_HAS`

`ZNHost` is only ever appended to. A library built against a newer `<zonai/zonai.h>` than the running loader's can
check a call before using it: `ZN_HAS(h, member)` is 1 when the loader's table has that member
(`h->size > offsetof(ZNHost, member)`). A change that is not an append changes `ZN_ABI`, and the loader refuses a
library built for another ABI ("built for another loader ABI": build it again).

## Limits

| What | At most |
| --- | --- |
| libraries | 16 |
| mods a library | 64 |
| switches; live values; kept pieces | 64 each |
| hooked places; replaced functions | 128 each |
| hook uses (hooks, after-hooks, prefixes, postfixes) a library generation | 96 |
| replacements a library generation | 32 |
| patch table entries (patched words, hooked and replaced places), all libraries | 256 |
| handlers a library; handlers of one kind, all libraries | 64; 32 |
| surfaces in use; provided a library; entries a surface | 32; 8; 64 |
| queued game-thread work | 256 |
