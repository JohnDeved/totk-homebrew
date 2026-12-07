# totk-homebrew

Homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3 on the Mac. Upstream's runtime stays as it is; the mods
change, and new ones go in, **while the game runs**.

| Switch (`homebrew-mods.txt`, Homebrew menu) | Mod |
| --- | --- |
| `freecam`, `freecam_map`, `freecam_world` | Free camera (key 0 / touchpad): left stick flies, right stick looks, R / L rise and sink, ZR / ZL fine speed (analog by how far pressed), d-pad up / down base speed, left / right zoom, B held 5x, A resets, Plus leaves; the minimap follows it and the world loads around it |
| `cart_surf` | No shield wear surfing on carts, sleds and ice |
| `korok_map`, `korok_minimap` | Every Korok on the map and minimap, the found ones checked |
| `ps_prompts` | PlayStation buttons as the button icon mod draws them (a remapped button: upstream's keycap) |
| `bow_trigger` | The DualSense's R2 bowstring builds up as Link draws instead of kicking back |

## The loader and the mod libraries

- **The loader** (`src/loader.m`, `src/ui.m`, `src/hook.c`; `libtotk-homebrew.dylib`) is injected at start
  (`DYLD_INSERT_LIBRARIES` in the app's Info.plist) and never reloaded. It finds main and owns the veneer space, the
  patch table (each site's original bytes and the library that owns it), the switches, the live values and the stable
  dispatchers (the game's controller reads, upstream's prompt drawing, the DualSense trigger calls, keys, a 120 Hz tick).
- **One library per mod file** (`src/mods/<lib>.c` → `<lib>.dylib`; shared code in `src/mods/lib/`): freecam, korok,
  cart_surf, prompts, bow. Each is loaded, reloaded and unloaded on its own. The start versions are
  `<data>/homebrew/mods/<lib>.dylib`. A reload makes a fresh copy, installs its mods into staging (a mod that fails
  is taken back whole) and commits the diff: sites no longer patched get the game's own words back. A reload that
  would drop a mod now in is refused, and that library's running generation stays. An unchanged build is skipped.
  Hooks and replaces are made once per site, and a reload swaps only their function. A veneer whose bytes didn't
  change stays where it is. Kept memory (`h->keep`) carries state across reloads, so the free camera keeps flying.
  Unloaded, it lands first (`HB_STOP`).
- **What you see:**
  - **A note over the game on each reload:** green when it went in, red when something is out or refused.
  - **The Homebrew menu:** per library its generation and time, and a start / dev badge; its mods (out ones with
    the reason, new ones marked); its live values as sliders; and actions (keep as start version, back to start
    version, use the latest build, unload). Also the recent reloads.
  - **The in-game panel:** key 9, or hold the touchpad for a second. It has the same content on three pages, and is
    driven by the d-pad / stick, A, B, L / R or the keyboard. While it's open the game gets a controller at rest.

A mod is a C file in `src/mods/` with one `MOD(...)` per switch; `src/hb.h` is the whole API (ABI 2, only ever
appended to):
- `hook`: C at any instruction, with all registers; the instruction is moved and rewritten if pc-relative.
- `replace`: a game function, with its original still callable.
- `space` / `put` / `patch` / `jump`: veneers.
- `keep`, `sw`, `value` (a live number), `read`.
- `on_pad` / `on_key` / `on_tick` / `on_prompt` / `on_slope` / `on_trigger_off` / `on_command`.
- `upstream`: an export by name.
- `log`.

Upstream is reached by exported name only. `TOTK_HOMEBREW=0` leaves everything out. If a start ends within 20 s of
loading the mods, the next start runs without them, once, and a note says so.

```sh
python3.14 tools/hb.py reload [lib ...]   # build and swap the changed libraries into the running game (--force: unchanged too)
python3.14 tools/hb.py list               # the libraries and mods now
python3.14 tools/hb.py cmd unload freecam # unload / keep / start / latest <lib>, set <mod> 0|1, value <key> <v>, state, find ...
python3.14 tools/hb.py log                # the library's log (<data>/homebrew/homebrew.log)
python3.14 tools/hb.py install [lib ...]  # make the current builds the start versions (the game closed)
python3.14 tools/hb.py check --app <app> --out <dir> [--reload-test]   # a scripted session with the libraries
python3.14 tools/hb.py update --bench     # upstream's latest: backup, update, install, check, benchmark; restored on failure
```

A reloaded generation lives until the game closes, unless kept as the start version (menu, panel, `keep`). Asset mods (RomFS)
still need a restart. The findings behind each address are in the fork archive (`JohnDeved/MacNativeGames`, branch
`main`: `games/totk/runtime/homebrew_mods.h`, `freecam.h`) and in this repository's history, as are the Korok
check-mark icon script (`git show 464475f:tools/make_korok_map_icons.py`; its output is already in the mods folder)
and the reverse-engineering helpers (`464475f:tools/re/`).
