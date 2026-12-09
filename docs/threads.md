# Threads

A mod's code runs on many threads: the game's main thread, the game's other threads, the loader's own, the developer
socket's, the Mac's main thread and upstream's. This page says which thread runs which of your functions, what you may call
there, and the rules that keep a mod from stalling or crashing the game. The terms are explained in
[concepts](concepts.md); each host call's own comment is in [the host API](c/host-api.md); the natives' are in
[natives](sdk/natives.md).

## The threads

| Thread | What runs there | What you may call there |
| --- | --- | --- |
| The game's main thread | the game's frames; your hooks on code it runs; once a frame, between the frame's draw and calc: the `on_frame` handlers, then the queued `on_game_thread` work (2 ms a frame at most); the SDK's `menu_open` and `menu_close`; every script handler and `game.later`; the socket's `tools/zn call` and `node` | every native and game function, and all the calls below |
| Any of the game's threads | your hooks on code the game runs off its main thread; `on_pad` (the thread that reads the controller); the SDK's `save_write`, `save_read`, `store_loaded` (the thread opening or reading the save) and `pouch_changed` (the thread writing the count) | natives marked "any thread"; natives marked "the game's threads" from a hook where the game itself calls such code; `GAME()` on the pointers the game just used there; the any-thread host calls |
| The loader's start thread | once, at the start: finding main, the dispatchers, then every start version's installs | in an install: the host's building blocks; natives marked "any thread"; the any-thread host calls |
| The loader's command thread | the command file (looked at every 50 ms), the panel's actions, the socket's loader commands; every later install, commit and unload, with the library's `ZN_STOP`; `on_command` handlers | as the start thread |
| The developer socket's thread | `tools/zn` requests, one connection at a time: the memory tools, traces, and `on_request` handlers | the any-thread host calls; natives marked "any thread" (the SDK's own requests hand game calls to the main thread and wait up to 3 s) |
| The Mac main thread | AppKit: `on_key` (a key down), `on_tick` (120 Hz with the controllers; not while the panel is open), the panel, the notes, the menu bar | the any-thread host calls; no game code |
| Upstream's calling threads | `on_prompt` (upstream drawing a button prompt); `on_slope` and `on_trigger_off` (upstream setting a DualSense trigger), on whichever thread upstream makes the call | the any-thread host calls; keep them short |

The **any-thread host calls** are `h->log`, `h->note`, `h->emit`, `h->use` (and the surface tables it returns, as
their provider allows), `h->on_game_thread`, `h->post`, `h->take_pad`, `h->pad_read`, `h->hold_back`, `h->word`,
`h->sym` and `h->read`, plus reading the words `h->sw` and `h->value` gave you.

## Each callback's thread

| You register | It runs on |
| --- | --- |
| `ZN_MOD(...)` body (the install) | the loader's start thread (start versions) or command thread (later loads), the loader's lock held |
| `ZN_STOP` | the command thread, before an unload, outside the lock |
| `h->hook`, `h->after`, `h->prefix`, `h->postfix`, `h->replace` | whichever thread runs the game's code there |
| `h->on_frame` | the game's main thread, once a frame |
| `h->on_game_thread` | the game's main thread, at its next frame |
| `h->on_pad` | the game's thread that reads the controller |
| `h->on_key`, `h->on_tick` | the Mac main thread |
| `h->on_prompt`, `h->on_slope`, `h->on_trigger_off` | the thread upstream calls on |
| `h->on_command` | the command thread |
| `h->on_request` | the socket's thread |
| `h->on_event` | the thread that emits the event ([events](sdk/events.md) names it for each of the SDK's) |

## Rules

**No `h->read` in a hot hook.** `h->read`, and the readers built on it (`game_u64`, `game_u32`, `game_cstr`,
`game_link_actor`, `game_equipped`), make a Mach call each, about 1 µs. A hook that runs often must read the game's
memory directly with `GAME(type, address)`, and only through pointers the game itself just used at that place, as
`korok.c` does at the minimap's zoom test (some 100,000 calls a second with the map open). Keep every hook short: it
runs inside the game's own code.

**Game code on the game's main thread.** A native without "any thread" in its description runs game code: call it
from `on_frame` or from work queued with `h->on_game_thread`, or, for one marked "the game's threads", from a hook in
code where the game makes such calls itself. `h->on_game_thread` returns 0 when its 256 places are full; queued work
runs in order, 2 ms a frame at most, and a library's work that has not run yet is dropped when it is reloaded or
unloaded.

**The building blocks only in an install.** `hook`, `after`, `prefix`, `postfix`, `replace`, `patch`, `space`, `put`,
`jump`, `expect`, `value`, `provide` and the `on_*` registrations work only while a mod installs; anywhere else they
log "... outside an install: ignored". Ask for `keep`, `sw`, `upstream` and `find` there too, and keep the pointers.

**Do not wait in an install.** An install runs with the loader's lock held, and the Mac main thread takes the same lock
to draw the panel: an install that waits for another thread can stall the loader, or the game with it. An install
that cannot finish now returns 0 (the mod is out) or queues the rest.

**Share state with care.** Any of your functions may run on several threads at once. Share state through atomics, a
mutex (`ZN_LOCKED(&m) { ... }` unlocks on a `return` or `break` inside), or an `os_unfair_lock`;
`zn_every(&last, ZN_MS(250))` lets one caller of many through at most once a period.

**Mind the generation before.** Right after a reload, a thread can still be inside the previous generation's code: an
old generation is never unmapped while the game runs. State kept in kept memory is seen by both, so guard it as you
would between threads (the free camera keeps its lock in its kept memory).

**Keep handlers short.** An event handler runs on the emitting thread, inside whatever that thread was doing; a
request handler holds up every other `tools/zn` request; a command handler holds up reloads. Hand game calls to the
game's main thread.

## Scripts

Scripts follow the same rules; the scripts' library enforces them:

| Where in a script | Thread | What may be called |
| --- | --- | --- |
| the top level | the loader's (the install) | natives marked "any thread"; `game.on`, `game.patch` and `game.value` (only here) |
| `game.on` handlers, `"frame"` and the events | the game's main thread (events from other threads are handed over) | every native, `game.node` |
| a `game.later` function | the game's main thread, at its next frame | every native, `game.node` |
| a `game.patch` function | whichever thread runs the place | natives marked "any thread"; called over 2,000 times a second, the patch is left out |

A native called where it may not be throws `game.<area>.<name>: on the game's thread only (in a handler)`.

## The loader's locks

For changes to the loader itself (`src/loader/internal.h`):

| Lock | File | What it guards |
| --- | --- | --- |
| `lock` | `start.m` | the libraries, the patch table, the switches, the values, the history; held while a batch is staged and committed |
| `surface_lock` | `services.m` | the surfaces |
| `work_lock` | `services.m` | the game-thread queue |
| `takers_lock` | `takers.m` | the controller's takers |
| `posted_lock` | `commands.m` | the posted commands |

`lock` is the outer one. The other four are leaves: each is private to its file and taken alone or inside `lock`,
never with another lock taken inside it.
