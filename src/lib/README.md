# src/lib: linked into every library

The code every mod library is linked with (`make` adds `src/lib/*.c` to each `build/mods/<lib>.dylib`). It makes a
library something the loader can load: its ABI, its `ZN_MOD` registrations, and the `zn_host` pointer the helpers in
[include/zonai/zonai.h](../../include/zonai/zonai.h) use. The loader ([src/loader](../loader/README.md)) is linked with
`layout.c` too.

| File | What it does |
| --- | --- |
| `module.c` | a library's exports: `zn_abi` (the `ZN_ABI` it was built for), `zn_module()` (its `ZN_MOD` registrations, which the macro puts in the image's `__DATA,zn_mods` section), and `zn_host`, which `ZN_MOD` sets before each install |
| `layout.c` | the player's layouts (`controls.txt`, `keyboard.txt`) read with upstream's rules, again whenever a file changes: whether a PlayStation glyph names the default layout's buttons (`ps_prompts`), and whether key 0 or the touchpad is bound to something (`h->input_free`) ([include/zonai/layout.h](../../include/zonai/layout.h)) |
