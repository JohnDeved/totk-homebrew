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

## Two libraries

- **The loader** (`src/loader.m`, `src/hook.c`; `libtotk-homebrew.dylib`) is injected at start (`DYLD_INSERT_LIBRARIES`
  in the app's Info.plist) and never reloaded. It finds main, owns the veneer space, the patch table (each site's
  original bytes), the switches, the Homebrew menu and the stable dispatchers (the game's controller reads, upstream's
  prompt drawing, the DualSense trigger calls, a key monitor, a 120 Hz tick), and it shows a note over the game on
  each reload (as upstream's screenshot note: green when it went in, red when refused).
- **The mods module** (`src/mods/*.c`; `libtotk-homebrew-mods.dylib`) is everything that changes. It is loaded as
  generation 1 at start and again on `reload`: a fresh copy, its mods installed into staging, then committed as a diff
  (a site no longer patched gets the game's own word back). A reload that would drop a mod now in is refused, and
  the running generation stays. Kept memory (`h->keep`) carries state across, so the free camera keeps flying.

A mod is a C file in `src/mods/` with one `MOD(...)` per switch; `src/hb.h` is the whole API: `hook` (C at any
instruction, all registers, the instruction moved and rewritten if pc-relative), `replace` (a game function, its
original callable), `space` / `put` / `patch` / `jump` (veneers), `keep`, `sw`, `value`, `read`, `on_pad` / `on_key` /
`on_tick` / `on_prompt` / `on_slope` / `on_trigger_off` / `on_command`, `upstream` (an export by name), `log`.
Upstream is reached by exported name only. `TOTK_HOMEBREW=0` leaves everything out.

```sh
python3.14 tools/hb.py reload             # build the mods and swap them into the running game; prints that generation's log
python3.14 tools/hb.py log                # the library's log (<data>/homebrew/homebrew.log)
python3.14 tools/hb.py cmd set korok_map 0   # a command: set, state, word <hex>, find u32|f32 <v>, refine <v>, or a mod's own
python3.14 tools/hb.py install            # make the current build the one the game starts with (the game closed)
python3.14 tools/hb.py check --app <app> --out <dir> [--reload-test]   # a scripted session with the libraries
python3.14 tools/hb.py update --bench     # upstream's latest: backup, update, install, check, benchmark; restored on failure
```

A reloaded generation lives until the game closes; the next start loads the installed module. Asset mods (RomFS)
still need a restart. The findings behind each address are in the fork archive (`JohnDeved/MacNativeGames`, branch
`main`: `games/totk/runtime/homebrew_mods.h`, `freecam.h`) and in this repository's history, as are the Korok
check-mark icon script (`git show 464475f:tools/make_korok_map_icons.py`; its output is already in the mods folder)
and the reverse-engineering helpers (`464475f:tools/re/`).
