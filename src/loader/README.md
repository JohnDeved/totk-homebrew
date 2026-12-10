# src/loader: libzonai.dylib

The loader is injected at the game's start (`DYLD_INSERT_LIBRARIES`, set in the app's Info.plist by `zn.py install`)
and never reloaded. It finds main, keeps the veneer space and the patch table (each site's original bytes and the
library that owns it), the switches and the live values, and holds the stable dispatchers (the game's GetNpadStates
imports, upstream's prompt drawing, the DualSense trigger calls; keys and a 120 Hz tick through `ui/`) that call the
libraries' handlers.

Each mod library (`<data>/zonai/mods/<lib>.dylib` at start, any build on `reload <path> ...`) is loaded, reloaded and
unloaded on its own: a fresh copy, its mods installed into staging (a mod out is taken back whole), then committed as a
diff (sites no longer patched get the game's own words back) and the handlers swapped. A reload that would drop a mod
now in is refused; that library's generation stays. Hooks and replaces are made once per site and only their function
is swapped; a veneer whose bytes did not change stays where it is; space no longer used comes back after a grace
period. The mods see all of it through one table, `ZNHost` (`include/zonai/zonai.h`), only ever appended to.

The concepts in full: [docs/concepts.md](../../docs/concepts.md); which thread runs what: [docs/threads.md](../../docs/threads.md).

## The core

| File | What it does |
| --- | --- |
| `internal.h` | what the core's files share: its types, globals and functions, and the locks' order |
| `loader.h` | what the core, `ui/` and `dev/` share (the state for the UI, commands, the pad) |
| `start.m` | the start: paths, the crash guard, main found, the start versions loaded, the threads; the core's globals |
| `log.m` | the log (stderr and `zonai.log`), a command's lines to its socket too |
| `settings.m` | the switches (`zonai-mods.txt`) and the live values (`zonai-values.txt`) |
| `space.m` | main, its writable view, the veneer space near main's code and far from it |
| `libraries.m` | the libraries, their generations, the patch table, the hook and replacement sites |
| `host.m` | the building blocks a mod installs with (hook, after, replace, patch, ...) |
| `patches.m` | hooks and replacements: shared sites, a chain each; plain patches |
| `handlers.m` | every library's handlers in one list per kind, rebuilt at each commit |
| `services.m` | the runner (the game's main thread, once a frame), surfaces, events, requests, names, paths |
| `stage.m` | a generation staged: its mods installed into it and judged |
| `commit.m` | a commit: sites released, new code armed, sites claimed, generations swapped |
| `chains.m` | each site's chain: the mods of every library's running generation, in order |
| `batch.m` | a batch of libraries loaded together (one note); unload, keep |
| `state.m` | the state for the UI and the developer socket |
| `layout.c`, `layout.h` | the player's layouts (`controls.txt`, `keyboard.txt`) read with upstream's rules, again whenever a file changes (a look once a second at most): whether a PlayStation glyph names the default layout's buttons (`h->glyph_default`, `ps_prompts`), and whether key 0 or the touchpad is bound to something (`h->input_free`) |
| `inputs.m` | the inputs the libraries share: toggles (`h->on_toggle`: key 0, a touchpad tap, a command line, each input only while it is free) and the analog triggers `h->pad_now` gives (the most pressed Mac controller's at the tick) |
| `timers.m` | the libraries' timers (`h->delay`, `h->cancel_delay`): on the game's main thread at a frame or on the Mac's, dropped at the commit when their library is reloaded or unloaded |
| `takers.m` | the controller taken by libraries (`take_pad`, `pad_read`) and buttons held back |
| `dispatch.m` | the stable dispatchers the game and upstream call |
| `commands.m` | the commands: the command file, the panel's queue, the socket |

Locks: `lock` (start.m) is the outer one; `surface_lock`, `work_lock` (services.m), `takers_lock` (takers.m) and
`posted_lock` (commands.m) are leaves, each private to its file, never with another lock taken inside it.

## ui/: the note, the menu and the in-game panel

| File | What it does |
| --- | --- |
| `ui_int.h` | what the UI's files share |
| `note.m` | the note over the game picture (green, red when something is out or refused) |
| `hud.m` | the HUD (`hud`): the libraries' rows (a label, a bar, a text) in a box over the game's bottom left, each its library's by the owner it was set with, gone with it at a commit |
| `rows.m` | the panel's rows: mods, actions, values, recent reloads |
| `panel.m` | the menu bar's item and the in-game panel |
| `input.m` | the panel's input: the game thread's pad, the main thread's keys and tick, the command file's panel commands |

## dev/: the developer socket (`tools/zn`)

| File | What it does |
| --- | --- |
| `dev_int.h` | what the socket's files share |
| `socket.m` | the socket (`<data>/zonai/dev.sock`), its command table, the replies |
| `expr.m` | expressions (`main+0x..`, registers, names, arithmetic) and typed values |
| `memory.m` | read, write, dis, regions |
| `search.m` | values in writable memory; bytes and references in main's code |
| `trace.m` | temporary hooks that keep their first hits with registers |
| `observe.m` | watch, log, window, shot, help |
| `pad.m` | Switch buttons and sticks held for the game (`pad_done` when a plan is over) |
| `await.m` | waiting for the game, not for time: every emitted event kept with a sequence number (`await [event] [seconds] [after seq]`), and `frames <n>` |
| `research.m` | watchw (hardware watchpoints) and profile (sampling) |
| `watchpoint.c`, `watchpoint.h` | hardware watchpoints on every thread of the game |
| `profile.c`, `profile.h` | sampling: which of main's code runs, with its callers |
