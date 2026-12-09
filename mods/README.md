# mods: the mods

Each C file here is one mod library: `make` builds `mods/<lib>.c` into `build/mods/<lib>.dylib`, which the loader
loads, reloads and unloads on its own while the game runs. A file holds one or more mods, each a `ZN_MOD(...)`
registration with its switch. What each mod does for the player, and its switches and values:
[docs/using.md](../docs/using.md). Writing one: [docs/c/getting-started.md](../docs/c/getting-started.md)
(`python3 tools/zn.py new mod <name>` adds a file here).

| File | Its switches | What it does |
| --- | --- | --- |
| `freecam.c` | `freecam`, `freecam_map`, `freecam_world` | the free camera: a hook on the look-at camera's update drives the gameplay camera from the controller it takes from the game (key 0, a touchpad tap or the command `freecam`); its state in kept memory, so a reload keeps it flying, and it lands before an unload (`ZN_STOP`). Children: the minimap follows the camera (a prefix that returns the camera's place), the world streams in around it (hooks around the streaming call) |
| `cart_surf.c` | `cart_surf` | no shield wear surfing on carts, sleds and ice: the surf wear ratio the game loads is made 0 for a shield fused with something slippery (two after-hooks) |
| `korok.c` | `korok_map`, `korok_minimap` | every Korok on the map, the found ones checked, and on the minimap too: hooks that steer the game's own found tests and icon loops, and patched words |
| `prompts.c` | `ps_prompts` | PlayStation button prompts as the player's button icon mod draws them (`h->on_prompt`); in only when that mod's font is there |
| `bow.c` | `bow_trigger` | the DualSense's R2 bowstring builds up as Link draws, over a live value's time, instead of at full strength (`h->on_slope`, `h->on_trigger_off`) |
| `bow_fuse.c` | `bow_fuse` | a material fused to one bow: its arrows get it free; shown and destroyed in the pouch like a fused shield (replaced game data getters, the pause menu's tests steered), its icons made with CoreGraphics, its fuses kept with the save in the SDK's per-save store |

The SDK (`sdk`) and the scripts library (`scripts`) are libraries too, built from [src/sdk](../src/sdk/README.md) and
[src/scripts](../src/scripts/README.md).
