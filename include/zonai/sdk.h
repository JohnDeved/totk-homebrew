/* The SDK for mod libraries (sdk.dylib: src/sdk): the game's natives and its script nodes, as the surface "sdk".
     const SDK *sdk = sdk_use(h);          (in a mod's install; the table is valid for good)
     int n = sdk->pouch_count("Item_Enemy_18");
   Every entry runs game code: call it on the game's main thread (h->on_frame, h->on_game_thread). While sdk.dylib is
   out every entry returns 0. The list is natives.def; tools/zn call <area.name> ... and tools/zn natives use it too. */
#pragma once
#include <zonai/zonai.h>

#include <stdarg.h>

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

static inline const SDK *sdk_use(const ZNHost *h) {
    return (const SDK *)h->use("sdk", SDK_VERSION);
}

/* Game data and the store with their paths and keys formatted: sdk_gd_intf(sdk, &v, "Pouch.Bow.Content[%d].Life", i) */
enum {
    SDK_PATH = 256,
};

static inline int sdk_gd_intf(const SDK *sdk, int *v, const char *fmt, ...) __attribute__((format(printf, 3, 4)));
static inline int sdk_gd_stringf(const SDK *sdk, char *out, const char *fmt, ...) __attribute__((format(printf, 3, 4)));
static inline int sdk_gd_enumf(const SDK *sdk, char *out, const char *fmt, ...) __attribute__((format(printf, 3, 4)));
static inline int sdk_store_getf(const SDK *sdk, const char *mod, char *out, const char *fmt, ...)
    __attribute__((format(printf, 4, 5)));
static inline int sdk_store_setf(const SDK *sdk, const char *mod, const char *value, const char *fmt, ...)
    __attribute__((format(printf, 4, 5)));

#define SDK_FORMATTED(path, fmt)                       \
    char path[SDK_PATH];                               \
    do {                                               \
        va_list ap_ = NULL;                            \
        va_start(ap_, fmt);                            \
        (void)vsnprintf(path, sizeof(path), fmt, ap_); \
        va_end(ap_);                                   \
    } while (0)

static inline int sdk_gd_intf(const SDK *sdk, int *v, const char *fmt, ...) {
    SDK_FORMATTED(path, fmt);
    return sdk->gd_get_int(path, v);
}

static inline int sdk_gd_stringf(const SDK *sdk, char *out, const char *fmt, ...) {
    SDK_FORMATTED(path, fmt);
    return sdk->gd_get_string(path, out);
}

static inline int sdk_gd_enumf(const SDK *sdk, char *out, const char *fmt, ...) {
    SDK_FORMATTED(path, fmt);
    return sdk->gd_get_enum(path, out);
}

static inline int sdk_store_getf(const SDK *sdk, const char *mod, char *out, const char *fmt, ...) {
    SDK_FORMATTED(key, fmt);
    return sdk->store_get(mod, key, out);
}

static inline int sdk_store_setf(const SDK *sdk, const char *mod, const char *value, const char *fmt, ...) {
    SDK_FORMATTED(key, fmt);
    return sdk->store_set(mod, key, value);
}
