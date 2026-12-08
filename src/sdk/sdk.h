/* The SDK for mod libraries (sdk.dylib: src/sdk): the game's natives and its script nodes, as the surface "sdk".
     const SDK *sdk = sdk_use(h);          (in a mod's install; the table is valid for good)
     int n = sdk->pouch_count("Item_Enemy_18");
   Every entry runs game code: call it on the game's main thread (h->on_frame, h->on_game_thread). While sdk.dylib is
   out every entry returns 0. The list is natives.def; tools/hb call <area.name> ... and tools/hb natives use it too. */
#pragma once
#include "../hb.h"

#define SDK_VERSION 1

enum {
    SDK_NAME = 64,   /* an S out: a name */
    SDK_LINE = 256,  /* an L out: a stored value */
    SDK_TEXT = 4096, /* a T out: a node's outputs */
};

typedef struct SDK {
#define NATIVE(area, name, ret, params, sig, doc) ret(*area##_##name) params; /* NOLINT(bugprone-macro-parentheses) */
#include "natives.def"
#undef NATIVE
} SDK;

static inline const SDK *sdk_use(const HBHost *h) {
    return (const SDK *)h->use("sdk", SDK_VERSION);
}
