# Patching the game

This page covers changing the game's code from a C mod: finding places by name or by their bytes, hooks on single
instructions and their registers, after-hooks, prefixes, postfixes, replaced functions, patched words, the sites
tables that install them by name, how several mods share one place, what a reload does to all of it, and how to read
the game's memory from a hook. Start with [your first C mod](getting-started.md) if you have not; every call is in
[the host API](host-api.md); the places named so far are in [places](../reference/places.md); how a place is found
in the first place is [the reverse-engineering workflow](../re/workflow.md).

Offsets are main's: `main+0x2b5050` is 0x2b5050 bytes into the game's main as it is mapped (`h->main`), the same
offsets as in `main.patched.bin`. `AT(h, off)` is the address of main+off.

## Places

### By name

`data/names.txt` is what is known about the game's main, one place a line:

```text
main+0x2b5050 shield_surf_wear_load  # ldr s0, [x0, #0x6f4]: the wear accumulator
main+0x395dff0 g_game_data  # the game data: **(main+this)
```

`tools/zn name main+0x... <name> 'what it is'` adds or renames one (one name per offset). `tools/zn.py install`
writes the loader's copy, `<data>/zonai/names.txt`, with the game's own instruction word at each place in main's
code; the loader reads it at the start (`tools/zn names` reads it again while the game runs) and checks every word
against the game. A place in main's data (past its code) has no word to check.

| Call | What it gives |
| --- | --- |
| `h->sym("name")` | main+offset of the name; 0, with a log line, when the name is not in the loader's copy or the game's word there changed (another game build) |
| `tools/zn sym <name>` | the same, in the running game |

A mod that names its places gets 0 rather than the wrong code in another game build, and is out with a log line.

### A list of places: `ZN_PLACES`

`ZN_PLACES(var, LIST)` declares a struct of places and a function that looks them all up. In the list, `X(name)` is a
place and `F(name, return type, (parameters))` a function there, which you can call:

```c
#define PLACES(X, F)                                                                                           \
    X(pause_actions_weapon_case)                         /* the actions switch's weapons' and shields' case */ \
    F(equipment_nocked_arrow, uint64_t, (uint64_t user)) /* the nocked arrow's handle */                       \
    F(pause_item_details, void, (uint64_t menu))         /* the item details' update */
ZN_PLACES(game, PLACES)
```

(`mods/bow_fuse.c`.) This gives `game.at.pause_actions_weapon_case` (a main+ offset), `game.at.equipment_nocked_arrow`
and `game.equipment_nocked_arrow(user)` (the game's function, with that type), and `game_resolve()`: 1 when every
name is there, else 0 with a log line for each missing one (its entries 0 and `NULL`). Call it in the install, before
anything uses the places; it can go with the sites in the install's answer:

```c
ZN_MOD(surf_watch, 91, "surf_watch", "Surf watch (log lines)", "Surf watch", NULL) {
    h->on_command(command);
    return game_resolve() && ZN_SITES(SITES);
}
```

Calling a game function runs the game's code on your thread: call it where the game would (often its main thread,
[threads](../threads.md)). The SDK's own places (`src/sdk/world.c`, `src/sdk/gamedata.c`) are the same kind of list.

### By bytes: `h->find`

`h->find("08 80 40 f9 ?? ?? ?? b4")` is main+offset of the only place in main's code with these bytes, in memory
order, `??` for any byte, up to 64 bytes. It answers 0 for none or several, with a log line saying how many. It
matches the game's own bytes even where a mod has patched them. Call it in an install. These bytes are the first
instructions of the game's frame function (`framework_proc_frame`); the check's test library, `tests/mods/svc_a.c`,
finds it the same way and compares the answer with the name's:

```c
ZN_MOD(frame_count, 94, "frame_count", "Count frames", "Examples", NULL) {
    const uint64_t fn = h->find("ff 03 01 d1 fd 7b 01 a9 f6 57 02 a9 f4 4f 03 a9 fd 43 00 91 08 68 47 39");
    return fn && h->prefix(fn, counted);
}
```

`tools/zn code '<bytes>'` answers the same in the running game, and `tools/zn scan --static <bytes>` searches
`main.patched.bin` without it ([the RE tools](../re/tools.md)). A name is easier to read and checks itself; prefer one.

## Hooks

`h->hook(site, fn)` runs `fn` before the instruction at main+site, on whatever thread gets there, with every register
in a `ZNContext`:

| Field | What it is |
| --- | --- |
| `x[0]` .. `x[30]` | the general registers (`w` registers: the low 32 bits) |
| `sp` | the stack pointer |
| `nzcv` | the flags: `ZN_NZCV_N`, `ZN_NZCV_Z`, `ZN_NZCV_C`, `ZN_NZCV_V` |
| `q[0]` .. `q[31]` | the vector registers, 16 bytes each; `zn_q_f(c, r)` / `zn_q_d(c, r)` read one as a float / double, `zn_set_q_f` / `zn_set_q_d` write one as a scalar instruction does (the rest zeroed) |
| `skip` | `ZN_RUN` (the default), `ZN_SKIP`: the instruction does not run, the game goes on after it; `ZN_RETURN`: see [prefixes](#prefixes) |

What the handler changes goes back into the registers. To steer a branch, change the register or the flag it tests,
so every path stays the game's own. From `mods/korok.c`:

```c
/* ldrb w8, [sp, #0xc] / cbnz w8, shown / b hidden (x20 the entry) */
static void at_seed(ZNContext *c) {
    const int flag = (uint32_t)c->x[8] != 0;
    if (*map_on) {
        set_frame(c->x[20], (int8_t)(flag ? -1 : 0));
        c->x[8] = 1; /* shown (w8 is not read there) */
    } else if (flag) {
        set_frame(c->x[20], 0);
    }
}

/* cmp w8, w9 / b.ne hidden / shown (x20 the entry) */
static void at_pair(ZNContext *c) {
    const int eq = (c->nzcv & ZN_NZCV_Z) != 0;
    if (*map_on) {
        set_frame(c->x[20], eq ? 2 : 1);
        c->nzcv |= ZN_NZCV_Z; /* shown (the flags are not read there) */
    } else if (eq) {
        set_frame(c->x[20], 1);
    }
}
```

and one that replaces a load with its own value, skipping the game's:

```c
/* ldr b0, [entry, #MAP_ENTRY_FRAME] (the icon's own frame): the entry's signed frame instead */
static void frame_load(ZNContext *c, uint64_t entry) {
    zn_set_q_f(c, 0, (float)frame_of(entry));
    c->skip = ZN_SKIP;
}
```

Skipping a `bl` leaves the call out; set `x0` if the code after it reads a result (`mods/bow_fuse.c`'s `at_check`
sets `x[0] = 1` and skips the pouch's check).

The instruction moves into a small stub near main, so any instruction can be hooked, the pc-relative ones too
(`adr`, `adrp`, `b`, `bl`, `b.cond`, `cbz`, `cbnz`, `tbz`, `tbnz`, literal loads) except a literal load into a vector
register; that one is refused ("its instruction cannot move"). A hooked instruction costs about 12 ns, so hooks are
fine in hot code: `korok`'s hook on the minimap's zoom test runs some 100,000 times a second with the map open.

## After-hooks

`h->after(site, fn)` runs `fn` after the instruction at main+site: after a load, with the loaded value in its
register; after a `bl`, once the call has returned (`x0` / `q0` its result). It is a hook on the next instruction,
so it also runs when the game branches straight to that one, and it shares that instruction's chain. From
`mods/cart_surf.c`:

```c
/* s0 = 0 when the switch is on and the shield is fused with something slippery (the shield read directly: the game
   has just read it there) */
static void no_wear(ZNContext *c, uint64_t shield) {
    if (*on && GAME(uint8_t, shield + WEAPON_FUSED) && (GAME(uint32_t, shield + WEAPON_FLAGS) & WEAPON_SLIPPERY)) {
        zn_set_q_f(c, 0, 0);
    }
}

static void at_wear(ZNContext *c) {
    no_wear(c, c->x[0]);
}
```

## Prefixes

`h->prefix(func, fn)` runs `fn` when the function at main+func is entered: its arguments are in `x0` .. `x7` and
`q0` .. `q7` (AArch64's calling convention), and the handler may change them. Or it returns at once: set the result
in `x0` (or `q0`) and `c->skip = ZN_RETURN`; the function does not run, the caller gets the result, and the prefixes
after it in the chain do not run either. `ZN_RETURN` means "back to the caller" only at a function's first
instruction. From `mods/freecam.c`, the minimap asking where the player is:

```c
/* Where the minimap asks for the player (x0 its out: x, y, z): while it flies, the camera's place, the function not run
 */
static void map_follow(ZNContext *c) {
    if (__atomic_load_n(&fc->map_on, __ATOMIC_ACQUIRE) && c->x[0]) {
        for (int i = 0; i < 3; i++) {
            float p = 0;
            __atomic_load(&fc->where[i], &p, __ATOMIC_RELAXED);
            GAME(float, c->x[0] + ((uint64_t)i * 4)) = p;
        }
        c->skip = ZN_RETURN;
    }
}
```

A prefix is a hook on the function's first instruction: the two share one chain.

## Postfixes

`h->postfix(func, fn)` runs `fn` when the function at main+func returns. In its `ZNContext`, `x0` .. `x8` and
`q0` .. `q7` are the results (`x0` / `q0` changeable), `x30` is the caller, `sp` the stack pointer of the call, and
`args` points at a `ZNArgs` with the arguments as the function was entered (`x[8]`, `q[8][16]`); the other fields
mean nothing there.

```c
/* ---- a postfix: msg_get(MsgText *out, const char **file, const char **label) has returned ---- */
static _Atomic uint64_t missing_said;

static void after_msg_get(ZNContext *c) {
    const ZNArgs *args = (const ZNArgs *)(uintptr_t)c->args; /* x0..x7, q0..q7 as the function was entered */
    char label[64];
    if (!(c->x[0] & 1) && zn_every(&missing_said, ZN_S(1)) && game_cstr(args->x[2], label, sizeof label)) {
        ZN_LOG("no message for %s", label);
    }
}

static const ZNSite MSG[] = {
    ZN_POSTFIX("msg_get", after_msg_get),
};
```

On entry, the loader swaps the return address for its postfix entry and keeps the real one by stack pointer, so each
call finds its own when it returns, recursive calls and calls on other threads too. Postfixes are armed once per call.
When the loader's table of calls in flight is full at a call, that call runs without its postfixes; `tools/zn state`
counts those ("postfix calls dropped"). A prefix that returns at once leaves the postfixes out for that call.

## Replacing a function

`h->replace(func, with)` sends every call of the function at main+func to `with` and returns the original: the next
mod's replacement in the chain, or, for the last one, the game's own function (its first instruction moved, then on).
Call the original through that pointer to keep the game's behaviour around yours. The pointer belongs to this
library's mod and that function and stays the same across reloads. `mods/bow_fuse.c` replaces the game data's getters
this way; the same shape, counting the reads of a `Life`:

```c
/* ---- a replacement: game_data_int(data, int *out, entry, hash), the original called through its pointer ---- */
typedef uint64_t (*IntFn)(void *data, int *out, const void *entry, uint32_t hash);

static IntFn gd_int; /* the original: the next mod's replacement, or the game's own function */
static _Atomic uint64_t life_reads;

static uint64_t my_int(void *data, int *out, const void *entry, uint32_t hash) {
    if (hash == GD_HASH_LIFE) {
        atomic_fetch_add_explicit(&life_reads, 1, memory_order_relaxed);
    }
    return gd_int(data, out, entry, hash);
}

static const ZNSite INT[] = {
    ZN_REPLACE("game_data_int", my_int, &gd_int),
};
```

A function is either replaced or hooked at its first instruction, not both: a prefix, postfix or hook there is
refused while it is replaced, and a replacement is refused while one of those is there. Put what a prefix would do
into your replacement instead.

## Patched words

`h->patch(off, bytes, n)` writes 4 or 8 bytes (aligned) into main at the commit. A patched word is one mod's: a patch
where another mod (of any library) has one, or on a hooked or replaced instruction, is refused and the mod is out; so
is a hook on another mod's patched word. When the library stops patching it (a reload without it, an unload), the
game's own bytes go back. `ZN_PATCH(place, word)` patches one word at a named place; `ZN_NOP` is an ARM64 `nop`. From
`mods/korok.c`:

```c
static const ZNSite MAP[] = {
    ZN_PATCH("map_icon_frame_convert", ZN_NOP), /* the frame is signed now: no ucvtf */
    ZN_PATCH("minimap_icon_frame_convert", ZN_NOP),
    ZN_HOOK("korok_seed_found_test", at_seed),
    ZN_HOOK("korok_pair_found_test", at_pair),
    ZN_HOOK("map_icon_frame_load", at_map_frame),
    ZN_HOOK("minimap_icon_frame_load", at_mini_frame),
    ZN_HOOK("map_icon_shown_test", at_shown),
    ZN_HOOK("minimap_icon_shown_test", at_shown),
};

static const ZNSite MINIMAP[] = {
    ZN_PATCH("minimap_icon_mask", 0xf2bffee8U), /* movk x8, #0xfff7, lsl #16: the Korok kind too (the game's #0xfef7) */
    ZN_HOOK("minimap_zoom_test", at_zoom),
};
```

A name checks the word at its own offset only. For a word near it, `h->expect(off, want)` answers 1 when the game's
own word at main+off is `want` and no other mod patches it (else 0 and a log line).

The encoders in `<zonai/zonai.h>` make branch words from absolute addresses (`AT(h, off)` for a place in main):

| Encoder | The word |
| --- | --- |
| `a64_b(at, to)` | `b to`, placed at `at` |
| `a64_cbz(at, to, w)` | `cbz w<w>, to` |
| `a64_bcond(at, to, c)` | `b.<c> to` (`c`: the condition's number) |
| `a64_tbz(at, to, bit, w, nz)` | `tbz w<w>, #bit, to`, or `tbnz` when `nz` |
| `a64_ldr_lit(at, lit, x)` | `ldr x<x>, lit` (a literal load) |
| `a64_o19(at, to)` | the 19-bit offset field the conditional branches share |
| `a64_lit(words, k, p)` | the 8-byte address `p` into `words[k]`, `words[k + 1]` |

For code of your own, `h->space(bytes)` gives veneer space within a branch of all of main (an address), `h->put(at,
bytes, n)` fills this mod's space, and `h->jump(site, to)` patches a `b` from main+site to it (refused when out of
reach). New space is written before any branch to it lands; space whose bytes a reload gives again stays where it is,
and space no longer used comes back after a grace period. A hook costs so little that these are rarely worth it.

## Sites tables

A mod's patches are usually one table, installed by name with `ZN_SITES`:

| Entry | Installs |
| --- | --- |
| `ZN_HOOK("place", fn)` | `h->hook` before the instruction |
| `ZN_AFTER("place", fn)` | `h->after` after it |
| `ZN_PREFIX("function", fn)` | `h->prefix` |
| `ZN_POSTFIX("function", fn)` | `h->postfix` |
| `ZN_REPLACE("function", with, &original)` | `h->replace`; the original into the function pointer `original` points at |
| `ZN_PATCH("place", word)` | `h->patch`, one word |

`ZN_SITES(TABLE)` installs the entries in order and answers 1 when all are in. At the first place that is not in the
names or does not install it logs which (`no place <name> (...)` or `<name>: not installed`) and answers 0; return
that from the install and the mod is out, everything it staged taken back. One file can have several tables for
several mods (`mods/korok.c`: `MAP` for `korok_map`, `MINIMAP` for `korok_minimap`).

An entry the mod can do without takes `ZN_OPTIONAL` last: `ZN_PREFIX("game_data_add_int", at_add, ZN_OPTIONAL)`. When
its place is missing or it does not install, `ZN_SITES` logs it with `: left out` and goes on with the rest (the SDK's
events: each event's hook is optional).

## Several mods on one place

Hooks, after-hooks, prefixes, postfixes and replacements are shared: any number of mods, in any libraries, can be on
one place, and each is installed and taken out on its own. The loader keeps a chain per place, in the mods' `ZN_MOD`
order (then by library):

- at one instruction, every hook (and prefix, and the after-hooks of the instruction before) runs in order, each
  seeing the registers as the one before left them, `skip` included; one that sets `ZN_RETURN` ends the chain;
- postfixes run in order when the function returns;
- replacements are linked: the first gets the call, its original is the second, the last one's is the game's.

Patched words are not shared (above). `tools/zn patches` lists every chain and patched word with its mods as
`library/mod` (here with [the tutorial's](getting-started.md#9-a-first-patch) `surf_wear` loaded):

```text
patches main+0x2b5054 hook: cart_surf/cart_surf, surf_wear/surf_wear
patches main+0x19f9d4 replace: bow_fuse/bow_fuse
patches main+0x734678 4 bytes: korok
```

## What a reload does

A reload installs the library's mods into a new generation, then commits the difference in one step:

1. Words the library no longer patches get the game's own bytes back.
2. New veneers are written.
3. New patched words are written.
4. Every chain is rebuilt from the running generations. A hooked place's stub is made once and kept for the session;
   only its chain is swapped, so no thread is ever left in freed code. A place no mod hooks any more gets the game's
   own instruction back.
5. The handler lists and surfaces are rebuilt; the old generation's queued game-thread work is dropped and its
   controller take ends (a mod that should keep it takes it again in its install, as `freecam` does).

So a reload changes no more of the game than the difference, and a mod whose build did not change keeps running
throughout. Unloading is the same commit with nothing in the library. Static and global variables start fresh in a
new generation; what must survive goes in kept memory ([services](services.md#kept-memory)).

## Reading the game's memory from a hook

| Way | Cost | Where |
| --- | --- | --- |
| `GAME(type, addr)` | a plain load or store | where the game itself has just used that pointer, as in a hook on its own load (`cart_surf`, `korok`). A wrong address crashes the game |
| `game_u64`, `game_u32`, `game_u8`, `game_f32`, `game_f64`, `game_global`, `game_cstr`, `game_link_actor`, `game_actor_name`, `game_equip_user`, `game_equipped` | about 1 µs each: `h->read`, a Mach call | anywhere the pointer may be stale; a failed read gives 0 (`game_u32`: `LINK_NONE`; `game_read32(addr, &v)` tells the two apart). Never in a hook that runs thousands of times a second |
| `game_set_u8`, `game_set_u32`, `game_set_u64`, `game_set_f32`, `game_set_f64`, `game_write(addr, bytes, n)` | the same: `h->write` | 1 when written; 0 where the memory is not mapped or not writable (main's code: patch it with `h->patch`) |
| `h->read(address, out, n)` | the same | any bytes; 1 when all were read |

The named offsets and readers are in [the game's objects](game-objects.md).

## Seeing it live

| Command | What it shows |
| --- | --- |
| `tools/zn patches` | every chain and patched word, with its mods |
| `tools/zn sym <name>` | a place's offset |
| `tools/zn word <offset>` | main's word now at main+offset (hex) |
| `tools/zn dis main+0x2b5050 8` | the live code there |
| `tools/zn trace main+0x2b5054,main+0x30195c 4 30` | temporary hooks: each place's first hits with registers and a backtrace |
| `tools/zn state` | the libraries, their mods (in or out, and why), the hook sites and stub space |

A trace is committed like a library of its own, "developer", one mod per traced place (up to eight), with orders from
9000, so it runs after the mods' hooks and sees the registers they left. More in
[the developer socket](../reference/socket.md) and [the RE tools](../re/tools.md).
