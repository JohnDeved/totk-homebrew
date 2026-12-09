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

/* The mod's own store values, its library's name as the mod (ZN_LIB), the value formatted and scanned:
     sdk_store_putf(sdk, "fuse.3", "%s %d", material, icon);   sdk_store_scanf(sdk, "fuse.3", "%63s %d", m, &icon) */
static inline int sdk_store_putf(const SDK *sdk, const char *key, const char *fmt, ...)
    __attribute__((format(printf, 3, 4)));
static inline int sdk_store_scanf(const SDK *sdk, const char *key, const char *fmt, ...)
    __attribute__((format(scanf, 3, 4)));

static inline int sdk_store_putf(const SDK *sdk, const char *key, const char *fmt, ...) {
    char value[SDK_LINE];
    va_list ap = NULL;
    va_start(ap, fmt);
    (void)vsnprintf(value, sizeof value, fmt, ap);
    va_end(ap);
    return sdk->store_set(ZN_LIB, key, value);
}

/* the fields scanned from the value (vsscanf's count), or 0 when there is none */
static inline int sdk_store_scanf(const SDK *sdk, const char *key, const char *fmt, ...) {
    char value[SDK_LINE];
    if (!sdk->store_get(ZN_LIB, key, value) || !value[0]) {
        return 0;
    }
    va_list ap = NULL;
    va_start(ap, fmt);
    const int n = vsscanf(value, fmt, ap);
    va_end(ap);
    return n > 0 ? n : 0;
}

/* A pouch category's items in order, as game.pouch.items has them: sdk_pouch_items(sdk, POUCH_CATEGORY_BOW, bows, 14)
 */
typedef struct {
    char name[SDK_NAME];
    int count; /* StockNum; a weapon's, bow's or shield's: its Life */
    char effect[SDK_NAME];
    int value; /* the effect's */
} SDKItem;

static inline int sdk_pouch_items(const SDK *sdk, int category, SDKItem *out, int most) {
    int n = 0;
    while (n < most && sdk->pouch_item(category, n, out[n].name, &out[n].count, out[n].effect, &out[n].value)) {
        n++;
    }
    return n;
}
