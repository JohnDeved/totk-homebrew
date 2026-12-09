# The per-save store

The SDK keeps values for mods with the game's save slots: a mod sets a value under its own name and a key, the value
is written when the game writes that slot's save, and it comes back when the player loads the slot. This page covers
how it works, its limits, and using it from C, from scripts and from `tools/zn`. The natives themselves are in
[natives](natives.md), the event in [events](events.md); the SDK in general in [services](../c/services.md#the-sdk).
`mods/bow_fuse.c` keeps its fused bows this way.

## How it works

The store lives in `sdk.dylib` (`src/sdk/store.c`), in memory, kept across reloads of the SDK. It holds
`mod`, `key`, `value` text triples.

| When | What the store does |
| --- | --- |
| a mod sets or takes out a value | changes it in memory; nothing is written yet |
| the game opens `save:/slot_NN/progress.sav` to write it | writes all of it, every mod's values, to `<data>/zonai/store/slot_NN.txt` (through a `.new` file and a rename) |
| the game opens a slot's `progress.sav` to read it (a load) | replaces its contents with that slot's file (empty when there is none), then emits `store_loaded` with the slot |

The file has one line per value, `mod<TAB>key<TAB>value`. `store.slot` answers the slot the store holds: the last
one loaded, -1 before any load.

Some consequences:

- A value set and not yet saved is lost when the player loads a slot, as the game's own progress is.
- Saving into another slot writes the current values into that slot's file.
- `store_loaded` comes each time the game opens the slot's save to read it, on that game thread (a game thread, not
  necessarily the main one).
- While `sdk.dylib` is not loaded, nothing is saved or read back, and the natives answer 0.

## Limits

| What | Limit |
| --- | --- |
| values, all mods together | 1024 |
| `mod` | 1 to 31 bytes |
| `key` | 1 to 47 bytes |
| `value` | up to 255 bytes (`SDK_LINE` with its NUL) |
| any of them | no tab, no line end |
| slots | `slot_00` to `slot_99` |

A set that breaks a limit, or a new value in a full store, answers 0 and changes nothing.

## The natives

| Native | What it does | Thread |
| --- | --- | --- |
| `store.get(mod, key, out)` | the value into `out` (`SDK_LINE`, 256 bytes): 1 when there is one | any |
| `store.set(mod, key, value)` | sets it; `""` (or `NULL` from C) takes it out: 1 when it could | any |
| `store.slot()` | the slot the store holds, -1 before a load | the game's main thread (its description has no "any thread") |

`<zonai/sdk.h>` also has `sdk_store_getf(sdk, mod, out, fmt, ...)` and `sdk_store_setf(sdk, mod, value, fmt, ...)`,
the key formatted printf-style (`"fuse.%d"`).

## From C

Use the mod's key as `mod`. Read the values back in a `store_loaded` handler; set them whenever they change.

```c
/* pickup_count: what goes into the pouch counted (a prefix on pouch_add), the count kept with the save slot in the
   SDK's per-save store. */
#include <zonai/sdk.h>

#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>

static const SDK *sdk;
static _Atomic long total;

/* the game's thread adding to the pouch: the new total into the store (written with the slot's next save) */
static void at_add(ZNContext *c) {
    char value[32];
    (void)c;
    snprintf(value, sizeof value, "%ld", atomic_fetch_add(&total, 1) + 1);
    (void)sdk->store_set("pickup_count", "total", value);
}

/* a slot's store read back (the game's thread reading the save): the total from it, 0 when it has none */
static void loaded(const char *name, const void *data, size_t n) {
    char value[SDK_LINE];
    int slot = -1;
    (void)name;
    if (n >= sizeof slot) {
        memcpy(&slot, data, sizeof slot);
    }
    atomic_store(&total, sdk->store_get("pickup_count", "total", value) ? strtol(value, NULL, 10) : 0);
    ZN_LOG("slot %02d: %ld picked up so far", slot, atomic_load(&total));
}

static const ZNSite SITES[] = {
    ZN_PREFIX("pouch_add", at_add),
};

ZN_MOD(pickup_count, 98, "pickup_count", "Count pickups per save", "Pickup count", NULL) {
    sdk = sdk_use(h);
    if (!sdk) {
        return 0;
    }
    h->on_event("store_loaded", loaded);
    return ZN_SITES(SITES);
}
```

`store_get` and `store_set` may run on any thread, so the prefix and the event handler call them directly. Work that
needs the save applied (the pouch holding the slot's items, the player in the world) belongs in a `game_loaded`
handler: it comes once per load, after `store_loaded`, on the game's main thread.

`sdk_store_putf(sdk, key, fmt, ...)` and `sdk_store_scanf(sdk, key, fmt, ...)` format and scan the mod's own values
(its library's name, `ZN_LIB`, as the mod): `sdk_store_putf(sdk, "total", "%ld", n)`,
`sdk_store_scanf(sdk, "total", "%ld", &n)` (the fields scanned, 0 when there is no value).

## Pouch tags

A value about one pouch item is a tag: `pouch.tag_set(category, index, mod, value)` puts a mod's text (63 bytes) on
the item at that place, `pouch.tag_get` reads it, `pouch.tag_index(category, mod, value)` finds the place of the item
tagged so. The SDK keeps tags with the save (`"sdk"`, `tag.<category>.<place>.<mod>`) and moves each with its item as
the pouch changes: sorted, an item before it used up or added, the equipped one used (the same item: the same kind
and life; else the equipped one if it was, its life used; else the only one of its kind with no more life). A tagged
item that is gone drops its tag; each move is the event `pouch_tag` (`{category, index, mod, value, to}`, `to` -1:
dropped). While a save loads there are none (tag_set refuses); at `game_loaded` the slot's are back on their items.
`bow_fuse`'s fuses are tags on the bows (`"<material> <icon>"`); it moved its old `fuse.<place>` values onto them.

## From scripts

The same natives are `game.store.get(mod, key)` (the value, or `undefined`), `game.store.set(mod, key, value)` and
`game.store.slot()`. `get` and `set` work at a script's top level too; a script's `store_loaded` handler runs on the
game's main thread. From `examples/scripts/pickups.ts`:

```ts
const mod = "pickups";
let total: number = 0;

game.patch.prefix("pouch_add", () => {
  total++;
  game.store.set(mod, "total", String(total)); // the store works on any thread; natives only on the main one
});

game.on("store_loaded", (slot: number) => {
  total = Number(game.store.get(mod, "total") || 0);
  game.note(`Slot ${slot}: ${total} things picked up so far`);
});
```

More in [the scripts' API](../js/api.md).

## From `tools/zn`

With the game running:

```sh
tools/zn call store.slot
tools/zn call store.set pickup_count total 12
tools/zn call store.set pickup_count total '""'   # "" on the socket: an empty string, the value taken out
tools/zn call store.get bow_fuse fuse.0
```

The answer is the native's result, then its outs; `tools/zn call store.get pickup_count total` after the first set:

```text
= 1
out = 12
ok
```

The socket splits its words at spaces, so a value with a space in it cannot be set from there. The files in
`<data>/zonai/store/` are plain text; edit one only with the game closed.
