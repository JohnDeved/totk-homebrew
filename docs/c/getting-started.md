# Your first C mod

This page walks through a C mod from an empty file to a patch in the running game: making the file, what is in it,
building it, swapping it into the game while you play, reading its log lines, switching it, sending it a command,
giving it a live value, patching a named place in the game's code, and keeping the build for the next start. It ends
with the short form most mods take. Hooks, sites and registers in full are in [patching the game](patching.md); the
other things the loader offers (threads, the controller, events, other libraries, the SDK) in
[services](services.md); every call in [the host API](host-api.md). Prefer JavaScript or TypeScript? See
[your first script](../js/getting-started.md).

You need Zonai Hook built and installed ([install](../install.md)) and, from step 4 on, the game running with it.
`<data>` is the port's data folder, `~/Library/Application Support/MacNativeGames/TOTK`.

## 1. Make the file

From the repository:

```sh
python3 tools/zn.py new mod surf_wear
```

This writes `mods/surf_wear.c` from the template `tools/zonai/templates/mod.c`. A name is lower case letters, digits
and `_`, starting with a letter, 31 characters at most (it becomes a C identifier and the library's name); a name
that is taken is refused. The title is made from the name ("Surf wear"). The template builds as it is (`make lint`
compiles it).

## 2. What is in it

```c
/* surf_wear: what it does, in a sentence or two: the game's places it patches and what it changes there.
   zn.py new mod wrote this. make builds it (build/mods/surf_wear.dylib); make reload swaps it into the running game.
   docs/c/getting-started.md walks through it; docs/c/patching.md has hooks, sites and registers. */
#include <zonai/game.h>

#include <stdatomic.h>
#include <string.h>

static const uint32_t *on;      /* the switch "surf_wear" (the Zonai Hook panel, zonai-mods.txt) */
static _Atomic uint64_t frames; /* frames seen while on */

/* the game's main thread, once a frame */
static void frame(void) {
    if (*on) {
        atomic_fetch_add(&frames, 1);
    }
}

/* a line of the command file (<data>/zonai/commands.txt) the loader did not take: "surf_wear" logs the count */
static void command(const char *line) {
    if (strcmp(line, "surf_wear") == 0) {
        ZN_LOG("%llu frames while on", (unsigned long long)atomic_load(&frames));
    }
}

/* Patching the game: name the places (data/names.txt) and list the sites, then return ZN_SITES(SITES):
     static void after_add(ZNContext *c) { ZN_LOG("added %llu", (unsigned long long)c->x[1]); }
     static const ZNSite SITES[] = {ZN_AFTER("pouch_add", after_add)}; */

ZN_MOD(surf_wear, 90, "surf_wear", "Surf wear", "Surf wear", NULL) {
    on = h->sw("surf_wear");
    h->on_frame(frame);
    h->on_command(command);
    return 1;
}
```

| Part | What it is |
| --- | --- |
| `#include <zonai/game.h>` | the game's objects and readers ([the game's objects](game-objects.md)); it includes `<zonai/zonai.h>`, the host API |
| `ZN_MOD(name, order, key, title, section, parent) { ... }` | one mod: a registration the loader finds in the library, and its install, the body. A file may hold several (`mods/korok.c` has two) |
| `name` | a C identifier for the registration (`surf_wear`) |
| `order` | lower installs first, and comes first where several mods share a place or a handler list (the shipped mods use 1 to 60; the template's is 90) |
| `key` | the switch's name (`h->sw`, the panel, `tools/zn set`); one library's only: a key another library has makes this mod out |
| `title` | the mod's row in the panel |
| `section` | the heading it goes under; a library's name in the panel is its first mod's section, without a part in parentheses |
| `parent` | the key of another mod of this library, or `NULL`: a child is on only while its parent is on (`korok_minimap` under `korok_map`) |
| `h` | the loader's table, `const ZNHost *`; the helpers use `zn_host`, which `ZN_MOD` sets to the same |
| `return 1` | the mod is in. `0` (or a building block that failed) puts it out, and everything it registered is taken back |
| `h->sw("surf_wear")` | the switch: a pointer to a 32-bit flag, 1 while the mod (and its parent) is on. Switching off does not take the mod's hooks out: read `*on` where it matters |
| `h->on_frame(frame)` | `frame` runs once a frame on the game's main thread |
| `h->on_command(command)` | `command` gets each line of the command file the loader does not take itself |
| `ZN_LOG(...)` | a line in the log, after the library's name (`surf_wear: ...`) |

The install runs on one of the loader's threads, with its lock held: at the game's start (the start versions) its start
thread, later its command thread. The host's building blocks (hooks, patches, values, handlers, surfaces) are only
taken while an install runs; outside one they are ignored with a log line.

## 3. Build it

```sh
make
```

`make` builds every library, `build/mods/surf_wear.dylib` among them: one library per file in `mods/`, linked with
`src/lib` ([src/lib](../../src/lib/README.md)), every warning an error. It also builds the loader, `sdk.dylib`,
`scripts.dylib` and `build/zn-re`.

## 4. Swap it into the running game

With the game running:

```sh
make reload
```

`make reload` builds, then sends every library to the loader as one batch (`tools/zn reload <path>...`). A library
whose build did not change is skipped (`FORCE=1` sends it anyway); a new one, like `surf_wear`, is loaded. Each load
is a new generation: a fresh copy of the file, its mods installed in their order, then committed together. A note over
the game picture says what happened: green when everything went in, red when a mod is out or a library refused. The
answer is printed too; for this library it has lines like

```text
surf_wear in
surf_wear: generation 1 in, 1 of 1 mods (/Users/you/Developer/zonai-hook/build/mods/surf_wear.dylib)
```

and a last line counting all mods (`mods: N of M in, ...`). Open the Zonai Hook panel (key 9, a one-second hold on a
DualSense or DualShock touchpad, or the menu bar's Zonai Hook › Open the panel (9)) to see the library, its
generation, "dev build", and its mod under "Surf wear" ([the panel](../using.md#the-zonai-hook-panel)).

Change the file and run `make reload` again as often as you like: only changed libraries are swapped, and a reload that
would put out a mod that is in now is refused as a whole, the running generation staying ([concepts](../concepts.md)).

## 5. Read the log

Every `ZN_LOG` line goes to `<data>/zonai/zonai.log` (and to stderr), after the time:

```sh
tail -f ~/Library/Application\ Support/MacNativeGames/TOTK/zonai/zonai.log
tools/zn log 40      # the last 40 lines
tools/zn follow 60   # the lines as they are written, for 60 seconds
```

## 6. Send it a command

The template logs its frame count when the command file gets the line `surf_wear`:

```sh
echo surf_wear >> ~/Library/Application\ Support/MacNativeGames/TOTK/zonai/commands.txt
```

The loader reads each new whole line (lines already there when the game started are skipped), runs its own commands
(`set`, `keep`, `reload`, ...) and hands every other line to each mod's `on_command` handler, on its command thread.
The same line through the developer socket prints the log lines it caused:

```sh
tools/zn surf_wear
```

```text
surf_wear: 5421 frames while on
ok
```

## 7. Switch it off and on

In the panel, or:

```sh
tools/zn set surf_wear 0   # off; 1: on
```

The log says `surf_wear off`, the frame count stops, and `<data>/zonai-mods.txt` remembers it for the next start.
The mod stays installed while off: its own code checks `*on`.

## 8. Give it a live value

A live value is a number in the panel's values page that the mod reads whenever it likes. Add it to the install:

```c
static const double *scale; /* the live value "surf_wear.scale" */

ZN_MOD(surf_wear, 90, "surf_wear", "Surf wear", "Surf wear", NULL) {
    on = h->sw("surf_wear");
    scale = h->value("surf_wear.scale", "Surf wear (x)", 0, 2, 0.5);
    if (!scale) {
        return 0;
    }
    h->on_frame(frame);
    h->on_command(command);
    return 1;
}
```

`h->value(key, title, lo, hi, fallback)` returns a pointer that stays valid; `*scale` is the value now. It starts at
the value saved in `<data>/zonai/zonai-values.txt`, else the fallback, always within `lo` .. `hi`. Change it in the
panel (its step is about a fortieth of the range) or with `tools/zn value surf_wear.scale 1.5`.

## 9. A first patch

Mods find the game's code by name. `data/names.txt` names places in the game's main; this one and the next are where
the game loads a shield's surf wear ratio (the float at `WEAPON_SURF_WEAR` in the shield) into `s0`:

```text
main+0x2b5050 shield_surf_wear_load  # ldr s0, [x0, #0x6f4]: the wear accumulator
main+0x301958 shield_surf_hit_wear_load  # the same for a surf hit
```

`tools/zn.py install` copies the names to `<data>/zonai/names.txt` with the game's own instruction at each place; the
loader checks it, so in another game build the name answers nothing and the mod is out instead of patching the wrong
code. The whole list: [places](../reference/places.md).

An after-hook runs right after the instruction, with every register in a `ZNContext`. After this load `s0` holds the
ratio; `zn_q_f` reads a vector register as a float and `zn_set_q_f` writes one. The whole mod, the frame count
replaced by a count of scaled ratios:

```c
/* surf_wear: shield surfing with less (or more) wear. The game loads the shield's surf wear ratio into s0 at two
   places, the wear accumulator (shield_surf_wear_load) and a surf hit's factor (shield_surf_hit_wear_load); an
   after-hook on each multiplies it by a live value. "surf_wear" in the command file logs how often it did. */
#include <zonai/game.h>

#include <stdatomic.h>
#include <string.h>

static const uint32_t *on;      /* the switch "surf_wear" (the Zonai Hook panel, zonai-mods.txt) */
static const double *scale;     /* the live value "surf_wear.scale" */
static _Atomic uint64_t scaled; /* ratios scaled while on */

/* after ldr s0, [x0, #0x6f4] (or [x9, ...]): s0 holds the shield's surf wear ratio */
static void at_wear(ZNContext *c) {
    if (*on) {
        zn_set_q_f(c, 0, zn_q_f(c, 0) * (float)*scale);
        atomic_fetch_add(&scaled, 1);
    }
}

/* a line of the command file (<data>/zonai/commands.txt) the loader did not take: "surf_wear" logs the count */
static void command(const char *line) {
    if (strcmp(line, "surf_wear") == 0) {
        ZN_LOG("%llu ratios scaled by %.2f", (unsigned long long)atomic_load(&scaled), *scale);
    }
}

static const ZNSite SITES[] = {
    ZN_AFTER("shield_surf_wear_load", at_wear),     /* ldr s0, [x0, #0x6f4]: the wear accumulator */
    ZN_AFTER("shield_surf_hit_wear_load", at_wear), /* ldr s0, [x9, #0x6f4]: a surf hit */
};

ZN_MOD(surf_wear, 90, "surf_wear", "Surf wear", "Surf wear", NULL) {
    on = h->sw("surf_wear");
    scale = h->value("surf_wear.scale", "Surf wear (x)", 0, 2, 0.5);
    if (!scale) {
        return 0;
    }
    h->on_command(command);
    return ZN_SITES(SITES);
}
```

`SITES` lists what to install by place name; `ZN_SITES(SITES)` installs them all and answers 1, or logs the first
place that is missing (or would not install) and answers 0, which puts the mod out. `make reload`, then surf.

The shipped `cart_surf` mod (`mods/cart_surf.c`) hooks the same two instructions. Both stay: the loader keeps one
chain per place and runs every mod's hook there in their order, `cart_surf` (order 20) first, then `surf_wear` (90).
`tools/zn patches` shows it; an after-hook sits on the next instruction, hence `+4`:

```text
patches main+0x2b5054 hook: cart_surf/cart_surf, surf_wear/surf_wear
```

To watch the registers there while you surf, trace the place for 30 seconds:

```sh
tools/zn trace main+0x2b5054 4 30   # the first 4 hits, with their registers and a backtrace
```

## 10. Keep it for the next start

What you reloaded is a dev build: it runs until the game closes. At the start the loader loads the start versions,
`<data>/zonai/mods/<lib>.dylib`. To make the running build `surf_wear`'s start version:

```sh
tools/zn keep surf_wear
```

or the panel's "Keep as start version". The start version before it goes to `<data>/zonai/mods/.previous/`.
`tools/zn start surf_wear` goes back to the start version, `tools/zn unload surf_wear` takes the library out for this
session (its places get the game's own code back), and `python3 tools/zn.py install` (with the game closed) installs
every build in `build/mods` as the start versions.

## When it does not go in

| What you see | What it means |
| --- | --- |
| a red note; the panel shows the mod out, with a reason | its install answered 0; the reason is the last log line while it installed |
| `surf_wear: no place shield_surf_wear_load (data/names.txt; or the game's word there is not 1.4.3's)` | the name is not in `<data>/zonai/names.txt`, or the game's code there is not 1.4.3's |
| `surf_wear: generation 2 refused: surf_wear would be out; generation 1 stays` | the new build's mod failed while the old one is in: the old generation keeps running |
| `surf_wear: refused (built for another loader ABI)` | the library was built against another `zonai.h`: build it again |
| the game ends right after the start, then starts without mods | a start that ends within 20 seconds of loading the mods makes the next start skip them, once |

More in [troubleshooting](../troubleshooting.md).

## A mod in a few declarations

Most mods are a list of places, a table of sites and short handlers. This one logs what the game reads as a shield
surfs and answers a command with a count from the game's own pouch function:

```c
/* surf_watch: what the game reads as a shield surfs, logged at most once a second; "surf_watch" in the command file
   logs the highest surf wear ratio seen and how many Keese Wings the pouch holds. */
#include <zonai/game.h>

#include <pthread.h>
#include <stdatomic.h>
#include <string.h>

/* the game's places by name (data/names.txt): X a place, F a function there (with its C type) */
#define PLACES(X, F) X(g_pouch_mgr) F(pouch_count_by_name, int, (void *mgr, const char **name, int zero))
ZN_PLACES(game, PLACES) /* game.at.g_pouch_mgr: its main+ offset; game.pouch_count_by_name(...): a call */

static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static float highest;         /* the highest ratio seen (under lock) */
static _Atomic uint64_t said; /* zn_every's last time */

/* after ldr s0, [x0, #0x6f4]: s0 the ratio, x0 the shield (read directly: the game has just read it) */
static void at_wear(ZNContext *c) {
    const float ratio = zn_q_f(c, 0);
    ZN_LOCKED(&lock) {
        if (ratio > highest) {
            highest = ratio;
        }
    }
    if (zn_every(&said, ZN_S(1))) {
        const unsigned fused = GAME(uint8_t, c->x[0] + WEAPON_FUSED);
        ZN_LOG("surf wear ratio %.3f, fused material %u", (double)ratio, fused);
    }
}

/* the pouch's count of an item, through the game's own function (as the SDK's pouch.count_now) */
static int pouch_count(const char *item) {
    void *mgr = (void *)(uintptr_t)game_u64(game_global(game.at.g_pouch_mgr));
    return mgr ? game.pouch_count_by_name(mgr, &item, 0) : 0;
}

static void command(const char *line) {
    if (strcmp(line, "surf_watch") != 0) {
        return;
    }
    float seen = 0;
    ZN_LOCKED(&lock) {
        seen = highest;
    }
    ZN_LOG("highest ratio %.3f; %d Keese Wings", (double)seen, pouch_count("Item_Enemy_18"));
}

static const ZNSite SITES[] = {
    ZN_AFTER("shield_surf_wear_load", at_wear),
};

ZN_MOD(surf_watch, 91, "surf_watch", "Surf watch (log lines)", "Surf watch", NULL) {
    h->on_command(command);
    return game_resolve() && ZN_SITES(SITES);
}
```

| Piece | What it does |
| --- | --- |
| `ZN_PLACES(game, PLACES)` | declares `game.at.<name>` (each place's main+ offset) and `game.<name>(...)` for each `F` entry (the function, typed), and `game_resolve()`, which looks every name up and logs the missing ones: 1 when all are there |
| `ZN_SITES(SITES)` | hooks, after-hooks, prefixes, postfixes, replacements and patched words by place name ([sites tables](patching.md#sites-tables)) |
| `GAME(type, addr)` | the game's memory read or written directly; only where the game has just used that pointer itself, as in a hook on its own load. A wrong address crashes the game |
| `game_u64(addr)` and the readers in `<zonai/game.h>` | fault-safe reads (a wrong address gives 0), about a microsecond each: never in a hook that runs thousands of times a second; `game_set_u32(addr, v)` and the other writers the same way (1, or 0 where the memory is not writable) |
| `game_global(game.at.g_pouch_mgr)` | the pointer a global of the game's holds (0 when the place is unknown) |
| `AT(zn_host, off)`, `ZN_FN(type, off)` | the address of main+off; the game's function there as a function pointer type |
| `GAME_VCALL(obj, slot, type)` | an object's virtual function (a byte offset in its vtable), read directly as `GAME` does |
| `zn_q_f`, `zn_q_d`, `zn_set_q_f`, `zn_set_q_d` | a hook's vector registers as floats and doubles |
| `ZN_LOG(...)` | a log line after the library's name; any thread |
| `ZN_NOTE(bad, ...)` | a formatted note over the game picture (and in the log); `bad` 1 for a warning |
| `zn_every(&last, ZN_S(1))` | 1 at most once a period, for one caller even when threads ask at once (`ZN_MS(n)`, `ZN_S(n)`) |
| `ZN_LOCKED(&lock) { ... }` | the block under a `pthread_mutex_t` or an `os_unfair_lock`; a `return` or `break` inside unlocks too |
| `<zonai/vec.h>` | small 3D math in doubles (`ZNVec3`, `zn_v3_add`, `zn_dir`, `zn_yaw_pitch`, ...), `zn_clamp`, frame-rate free easing (`zn_ease`, `zn_dt`) and a stick's dead zone (`zn_axis`); the scripts have the same as `game.vec` |

Hooks run on whatever thread runs that game code, several at once: keep their state atomic or locked
([threads](../threads.md)).

## Next

- [Patching the game](patching.md): places, hooks, prefixes, postfixes, replacements, patched words, chains, reloads.
- [Services](services.md): switches, values, kept memory, commands, the controller, the game's main thread, events,
  other libraries, the SDK.
- [The host API](host-api.md) and [the game's objects](game-objects.md): every call, type and offset.
- [The reverse-engineering workflow](../re/workflow.md): finding a place in the game and naming it.
- The shipped mods in [mods](../../mods/README.md): `cart_surf.c` and `korok.c` are short; `freecam.c` and
  `bow_fuse.c` use most of the services.
