# totk-homebrew

Homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3 on the Mac, as **one library the app loads at start**.
The app runs upstream's runtime as it is: nothing is merged, and the library builds in about a second.

| Mod | Switch (`homebrew-mods.txt`) | Leave it out |
| --- | --- | --- |
| Free camera (key 0 / touchpad) | `freecam` | `TOTK_FREECAM=0` |
| ↳ Minimap follows the camera | `freecam_map` | `TOTK_FREECAM_MAP=0` |
| ↳ World loads around the camera | `freecam_world` | `TOTK_FREECAM_WORLD=0` |
| No shield wear surfing on carts, sleds, ice | `cart_surf` | `TOTK_CART_SURF=0` |
| Every Korok on the map (found ones checked) | `korok_map` | `TOTK_KOROK_MAP=0` |
| ↳ On the minimap too | `korok_minimap` | `TOTK_KOROK_MINIMAP=0` |
| PlayStation buttons as the icon mod draws them | `ps_prompts` | `TOTK_PS_PROMPTS=0` |
| R2's bowstring builds up as Link draws (no kick) | `bow_trigger` | `TOTK_BOW_TRIGGER=0` |

The switches are in the **Homebrew** menu in the menu bar; each is in force at once and kept in `homebrew-mods.txt`
next to `controls.txt` (the mods switched off, joined by `+`, or `none`). `TOTK_HOMEBREW=0` leaves the whole library out.
The free camera's controls are the fork's (see `src/freecam.c`): left stick flies, right stick looks, R / L rise and sink,
ZR / ZL fine speed (analog by how far pressed), d-pad up / down base speed, B held 5x, A resets, Plus leaves.

## How it works

- **Loading**: the app's Info.plist names the library in `LSEnvironment` (`DYLD_INSERT_LIBRARIES`); the app is signed
  again as upstream's builder signs it. The game binary has no hardened runtime, so macOS loads it. In any other process
  (the shader service) it does nothing.
- **The game's code** (1.4.3 never changes): the library waits until upstream's loader has made main executable, checks
  every word it patches is still 1.4.3's own (a site anyone else patched turns its mod off), puts its veneers in a free
  gap within a branch's reach of main (else the zero padding after main's code) and writes the branches through a second
  writable view of main, so the code stays executable throughout. The findings behind each patch are in the sources.
- **The controller** for the free camera: main imports `nn::hid::GetNpadStates` for its five pad styles through slots
  upstream fills with its input; those slots get wrappers that hand the camera the controller and the game a pad at rest.
- **Upstream, by exported name only** (`dlsym`): `g_vr_cam` (which camera is the gameplay one), `runtime_prompt_draw`
  (hooked for the PlayStation prompts: the library reads only the prompt device, the first field of what it is handed,
  forwards the arguments untouched and never draws, so a changed upstream can at worst keep a glyph the game's own),
  `runtime_gamepad_settings_button`, `runtime_gamepad_game_input`, `runtime_setting_word`. The bow trigger swizzles
  Apple's own `GCDualSenseAdaptiveTrigger` slope call.
- **The player's layouts** (which buttons a glyph shows, whether the touchpad or the free camera's key is bound) come
  from `controls.txt`, read with fixed copies of upstream's header-only parsers (`third_party/macnativegames`, MIT), so
  the library needs nothing of upstream's source to build and no new build for an upstream update.
- **PlayStation prompts**: a glyph that shows the same buttons with the player's layout as with the default one keeps
  the icon mod's artwork; a remapped button's glyph is upstream's live keycap (so it names the right button).

## Tools

```sh
python3.14 tools/update.py            # upstream's latest into the app, the library with it (backup first, checked after)
python3.14 tools/update.py --bench    # also the benchmark: the app as it was (the backup) against the updated app, A B B A (~25 min)
python3.14 tools/update.py --no-install   # try an upstream update, then put the backup back
python3.14 tools/install.py           # (re)build and install the library into the app; --remove takes it out
python3.14 tools/check.py --app <app> --out <folder>   # the mods in a scripted session (the library injected)
python3.14 tools/make_korok_map_icons.py "$HOME/Library/Application Support/MacNativeGames/TOTK/mods/v143" \
  --app "/Applications/Tears of the Kingdom.app"    # the found Koroks' check mark (a layout mod in the mods folder)
```

`update.py` keeps the upstream checkout (`~/Developer/MacNativeGames`, upstream's main as it is) at upstream's latest,
backs up the app, the game data folder and the library (`~/Developer/TOTK-backups/update-<time>`, the last three kept),
updates the app with upstream's `update_runtime.py`, installs the library, checks the mods in a session and optionally
benchmarks the backup against the updated app. Any failure puts the backup back (the app, its library and the
checkout); the updated app stays in the run folder (`~/Developer/TOTK-sync-runs/update-<time>`). To go back by hand:
move the app aside and `cp -Rc ~/Developer/TOTK-backups/update-<time>/"Tears of the Kingdom.app" /Applications/`.

**The Korok check marks**: `make_korok_map_icons.py` edits the Korok icon in the mods folder's copy of the common layout
archive (or the game's), from the player's own game files, and writes the manifest again with upstream's
`make_mod_manifest.py` (from the checkout, `--upstream`). Without it every Korok shows the plain icon. Run it again only
after the mods folder's layout archive changes.

`tools/re/` has the helpers the findings were made with (disassembler, callers, string references, the game window's
id for screenshots).

Built with `make` (about a second; nothing of upstream needed). Tests launch sessions with the library injected
and a command file (`TOTK_HOMEBREW_INPUT`: `freecam`, `set <mod> 0|1`, `state`), since a scripted session's keys do not
reach the library.
