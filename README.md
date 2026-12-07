# totk-homebrew

Homebrew mods for MacNativeGames' Tears of the Kingdom 1.4.3 on the Mac, as one library the app loads at start
(`DYLD_INSERT_LIBRARIES` in its Info.plist). Upstream's runtime stays as it is; the library builds in about a second.

| Switch (`homebrew-mods.txt`, Homebrew menu) | Mod |
| --- | --- |
| `freecam`, `freecam_map`, `freecam_world` | Free camera (key 0 / touchpad): left stick flies, right stick looks, R / L rise and sink, ZR / ZL fine speed (analog by how far pressed), d-pad up / down base speed, left / right zoom, B held 5x, A resets, Plus leaves; the minimap follows it and the world loads around it |
| `cart_surf` | No shield wear surfing on carts, sleds and ice |
| `korok_map`, `korok_minimap` | Every Korok on the map and minimap, the found ones checked |
| `ps_prompts` | PlayStation buttons as the button icon mod draws them (a remapped button: upstream's keycap) |
| `bow_trigger` | The DualSense's R2 bowstring builds up as Link draws instead of kicking back |

`src/mods.c` patches the game's own code (veneers near main, each site checked to be 1.4.3's own word);
`src/host.m` holds the free camera's inputs, the player's layouts, the prompts hook and the bow trigger; `src/hb.m` the
start, the switches and the menu. Upstream is reached by exported name only: `g_vr_cam`, `g_vr_headlook`,
`runtime_prompt_draw`, `runtime_gamepad_game_input`, `runtime_gamepad_settings_button`. `TOTK_HOMEBREW=0` leaves it out.

```sh
python3.14 tools/hb.py install            # build and put it into the app
python3.14 tools/hb.py check --app <app> --out <dir>   # a scripted session with the library
python3.14 tools/hb.py update --bench     # upstream's latest: backup, update, install, check, benchmark; restored on failure
```

The findings behind each address are in the fork archive (`JohnDeved/MacNativeGames`, branch `main`:
`games/totk/runtime/homebrew_mods.h`, `freecam.h`) and in this repository's history, as are the Korok check-mark icon
script (`git show 464475f:tools/make_korok_map_icons.py`; its output is already in the mods folder) and the
reverse-engineering helpers (`464475f:tools/re/`).
