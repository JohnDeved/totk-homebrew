# src/lib: linked into every library

The code every mod library is linked with (`make` adds `src/lib/*.c` to each `build/mods/<lib>.dylib`). It makes a
library something the loader can load: its ABI, its `ZN_MOD` registrations, and the `zn_host` pointer the helpers in
[include/zonai/zonai.h](../../include/zonai/zonai.h) use. The headers here are shared by the SDK, the scripts and the
loader.

| File | What it does |
| --- | --- |
| `module.c` | a library's exports: `zn_abi` (the `ZN_ABI` it was built for), `zn_module()` (its `ZN_MOD` registrations, which the macro puts in the image's `__DATA,zn_mods` section), and `zn_host`, which `ZN_MOD` sets before each install |
| `natives_call.h` | a native's call, header only: the arguments placed as AArch64 passes them, the call, the signature letters' classes; the SDK's socket `call` (`src/sdk/sdk.c`) and the scripts (`src/scripts/bridge.m`) fill it |
| `text.h` | header only: a whole file read (`zn_file_text`) and `"x,y,z"` parsed (`zn_vec3_text`), for the SDK and the loader's `layout.c` |
