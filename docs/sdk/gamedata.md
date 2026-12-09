# Game data by path

The game keeps its state (flags, counters, the pouch, the player's progress) as game data: named values, structs and
arrays the save holds. The SDK reads and writes them by path, through the game's own getters and setters, from C,
from scripts and from `tools/zn`. This page covers the paths, the types, which thread may do what, enums by their
members' names, and where the names come from. Each native's line is in [natives](natives.md); the SDK in general in
[services](../c/services.md#the-sdk); values a mod keeps itself with a save belong in [the per-save store](store.md).

## Paths

| Path | What it names |
| --- | --- |
| `DemonStatue_MeetCount` | a top-level value |
| `<Name>[3]` | an item of a top-level array (ints only) |
| `Pouch.Bow.EquipIndex` | a field of a struct |
| `Pouch.Bow.Content[2].Life` | a field of an item of an array of structs |
| `Pouch.Bow.Content[0].Effect.Type` | a field of a struct within that item |

How a path is read (`src/sdk/gamedata.c`): its root is the shortest prefix of dot-separated parts that is a
top-level struct; each further part is a field, or an array's item with `[index]`; the last part
is the value's name, without an index. A path with no struct root is one top-level value's whole name. Each part is
hashed with murmur3, as the game hashes its names. A path is at most 255 bytes, of 16 parts at most.

The pouch is game data too: `Pouch.<Category>.Content[i]` with `Name`, and `StockNum` for counted items or `Life` for
weapons, bows and shields; `Effect.Type` and `Effect.Value`; `Pouch.<Category>.EquipIndex`. The `pouch.*` natives
are built on these paths.

## The natives

| Native | What it does |
| --- | --- |
| `gd.get_int(path, &v)`, `gd.set_int(path, v)` | an int; top-level array items too |
| `gd.get_bool(path, &v)`, `gd.set_bool(path, v)` | a bool as 0 or 1 |
| `gd.get_float(path, &v)`, `gd.set_float(path, v)` | a float; not an item of a top-level array |
| `gd.get_string(path, out)`, `gd.set_string(path, s)` | a string: read into 64 bytes (`SDK_NAME`), written up to 63 |
| `gd.get_enum(path, out)`, `gd.set_enum(path, member)` | an enum by its member's name (below) |
| `gd.get_vec3(path, xyz)` | a top-level `float[3]` (no set) |
| `gd.size(name)` | a struct array's size by its full name: `gd.size("Pouch.Bow.Content")` is 14, the pouch's bows at most; 0 for none |
| `gd.record(path)` | the record of the entry holding a struct path's last part (`Pouch.Bow.Content[0].Name`: the bows' items'), 0 for none |
| `gd.hash(name)` | a name's murmur3, as the getters take it |

The gets answer 1 when they found the value, the sets 1 when they ran, else 0. `<zonai/sdk.h>` adds printf-style
forms: `sdk_gd_intf(sdk, &v, "Pouch.Bow.Content[%d].Life", i)`, `sdk_gd_stringf`, `sdk_gd_enumf`.

## Threads, and when a write shows

Reads (`gd.get_*`, `gd.size`, `gd.record`, `gd.hash`) may run on any thread. Writes (`gd.set_*`) run game code: call
them on the game's main thread (`on_frame`, `on_game_thread`), and in scripts from a handler. The game queues a write
and applies it as its frame commits: a read right after it still gives the old value, a read a frame on the new one
(checked live with a top-level int; the check's `tests/scripts/data.ts` reads its write back a frame on).

The game keeps some values itself: the equipped bow's `Life` is written back by the game, so a set there does not
stick. For the pouch's counts, the `pouch.*` natives (`pouch.add`, `pouch.remove`) go through the game's own pouch
calls ([natives](natives.md)).

## Enums by name

A game data enum's value is the murmur3 of its member's name. `gd.get_enum` answers the member's name
(`Pouch.Bow.Content[0].Effect.Type` gives a name such as `None`), and `gd.set_enum` takes one, which must be a member
of one of the game data's enums. The names come from `<data>/zonai/enums.txt`, which `tools/zn.py install` writes
from the game (`tools/gen/enums.py`); without it the enum natives find nothing.

In C, `include/zonai/game_enums.h` (made from the game by `make enums`) has the constants the mods compare with:
game data names' hashes (`GD_HASH_LIFE`, `GD_HASH_NAME`, ...), array sizes (`GD_SIZE_POUCH_BOW_CONTENT`), and the
game's own enums (`POUCH_CATEGORY_BOW`, ...). A replaced getter sees the hash, not the name: `mods/bow_fuse.c`
compares `hash == GD_HASH_NAME`.

## Where the names come from

The game's data list has each value's type and the hash of its name, not the name. `tools/gen/gdschema.py` finds the
names from every word of the game's scripts, settings, main and catalogs (`make game-data`; a struct's fields checked
by two hashes each) and writes the schema to `data/game/gamedata.txt`, kept in git: one `<kind> <path> [size]` line
each, in path order. The install copies it to `<data>/zonai/gamedata.txt`; the scripts' typings complete the `gd`
natives' paths from it, and [the reference](../reference/gamedata/README.md) lists every value and struct. Whether a
path is there, `tools/zn call` tells you (below).

## From C

```c
/* bow_log: game data by path: "bow_log" in the command file logs the pouch's bows (reads: any thread); "gd_raise
   <path>" raises a game data int by one on the game's main thread (writes run game code). */
#include <zonai/sdk.h>

#include <stdlib.h>
#include <string.h>

static const SDK *sdk;

static void log_bows(void) {
    const int n = sdk->gd_size("Pouch.Bow.Content");
    for (int i = 0; i < n; i++) {
        char name[SDK_NAME];
        char effect[SDK_NAME];
        int life = 0;
        if (!sdk_gd_stringf(sdk, name, "Pouch.Bow.Content[%d].Name", i) || !name[0]) {
            continue;
        }
        (void)sdk_gd_intf(sdk, &life, "Pouch.Bow.Content[%d].Life", i);
        (void)sdk_gd_enumf(sdk, effect, "Pouch.Bow.Content[%d].Effect.Type", i);
        ZN_LOG("bow %d: %s, life %d, effect %s", i, name, life, effect);
    }
}

/* on the game's main thread */
static void raise_by_one(void *arg) {
    char *path = arg;
    int v = 0;
    if (sdk->gd_get_int(path, &v) && sdk->gd_set_int(path, v + 1)) {
        ZN_LOG("%s goes to %d (the game applies it as its frame commits)", path, v + 1);
    }
    free(path);
}

static void command(const char *line) {
    if (strcmp(line, "bow_log") == 0) {
        log_bows();
    } else if (strncmp(line, "gd_raise ", 9) == 0) {
        char *path = strdup(line + 9);
        if (path && !zn_host->on_game_thread(raise_by_one, path)) {
            free(path);
        }
    }
}

ZN_MOD(bow_log, 99, "bow_log", "Log the bows", "Bow log", NULL) {
    sdk = sdk_use(h);
    h->on_command(command);
    return sdk != NULL;
}
```

`bow_log` reads on the command thread, which reads may; the write goes to the game's main thread with
`on_game_thread`.

## From scripts

`game.data` is game data as properties, typed from the schema (`types/game.d.ts`' `GameData`): a struct is an object
of its fields, an array of structs an array, a value reads and writes by its own kind, an enum by its member's name.

```ts
game.on("menu_open", () => {
  const bows = game.data.Pouch.Bow.Content; // 14 items: bows.length, bows.map(...), bows[0]
  console.log(bows[0].Name, bows[0].Life, bows[0].Effect.Type); // "Weapon_Bow_001", 40, "None"
  game.data.DemonStatue_MeetCount += 1; // a write (in a handler): the game's a frame on
});
```

How the schema's paths map (`src/scripts/gamedata.m`): a root struct is never indexed (`Pouch`'s size of 2 is not
reachable by path); a struct's field reads one value per item (`Life`, an `IntArray` of 28 in the list, is an int of
each bow); a top-level `IntArray` is an array of ints. A struct's field that is a real array (`CaptionData.IsOpenCannon`,
15 bools) is not reachable by path and reads `undefined`; so does a name the schema does not have. Writing a struct, or
a kind with no setter (`Vector3`, `BoolExp`), throws. The install copies the schema to `<data>/zonai/gamedata.txt`.

The natives underneath are `game.gd.<name>(...)`, for any path, named or not; one with an out returns it, or
`undefined` when there is none:

```js
const flag = game.gd.get_int("DemonStatue_MeetCount");
const firstBow = game.gd.get_string("Pouch.Bow.Content[0].Name");
```

Reads work at a script's top level; sets only in handlers ([the scripts' API](../js/api.md)).

## Answering fields instead of the game

The SDK replaces the game data getters once (int, bool, float, enum, string, a struct's field), and each first asks
a table of fields the game should not answer itself. `tools/zn fields` lists it.

A script (or a C mod through the natives) fakes a struct field with a value: `game.gd.fake(path, value)` answers the
field at that path (`"Pouch.Bow.Content[0].Life"`; not a top-level value) whenever the game reads it, as the field's
own kind: an int, a bool, a float, an enum member's name or a string. `game.gd.unfake(path)` gives the game its own
value back; a script's fakes end with it (its `stop`). No script runs when the game reads a faked field: the value
waits in the SDK.

```ts
game.on("command", (line) => {
  if (line === "big bow") {
    game.gd.fake("Pouch.Bow.Content[0].Life", 999); // the menus show 999
  } else if (line === "real bow") {
    game.gd.unfake("Pouch.Bow.Content[0].Life");
  }
});
```

A C mod answers with code, through the surface `"gdfields"`: `sdk_gdfields(h)->add(record, index, hash, kind, fn)`.
`record` is the entry's record (`gd.record` of a path; 0: any), `index` its item (-1: any), `hash` the field's name
hashed (`GD_HASH_*`), `kind` one of `GD_FIELD_INT`, `BOOL`, `FLOAT`, `ENUM`, `STRING`, `STRUCT`. `fn(entry, hash, out)`
writes the answer (an int, a u8 bool, a float, an enum member's hash, a `const char *` whose text stays as long as the
game may hold it, a struct field's `GDEntry`) and returns 1, or returns 0 for the game's own. It runs on whatever
thread reads, very often: keep it short. An `add` for the same field replaces the earlier one (a reload); `remove` in
`ZN_STOP`. `bow_fuse` answers a fused bow's `Combined` with a stand-in entry, and that stand-in's `Name`,
`SerialNumber` (the captured icon) and `IsValid`:

```c
static int bow_combined(const GDEntry *e, uint32_t hash, void *out) {
    if (!*on || e->record != kept->bow_desc || !fused_at((int)e->index)) {
        return 0;
    }
    *(GDEntry *)out = (GDEntry){(uint64_t)(uintptr_t)kept->synth, e->index, 1, {0}};
    return 1;
}
...
    gdfields->add(0, -1, GD_HASH_COMBINED, GD_FIELD_STRUCT, bow_combined);
```

## From `tools/zn`

With the game running (quote paths with brackets for the shell):

```sh
tools/zn call gd.get_int DemonStatue_MeetCount
tools/zn call gd.get_string 'Pouch.Bow.Content[0].Name'
tools/zn call gd.get_enum 'Pouch.Bow.Content[0].Effect.Type'
tools/zn call gd.size Pouch.Bow.Content
tools/zn call gd.record 'Pouch.Bow.Content[0].Name'
tools/zn call gd.hash Life
```

Each runs on the game's main thread and answers the native's result (`= 1`; for `gd.size`, `gd.record` and `gd.hash`
the size, record or hash itself), then its out if it has one (`out = ...`). A name the game does not have answers
`= 0`. `tools/zn call gd.set_int <path> <value>` and the other sets work the same way;
they change the game, and its save once the game saves.
