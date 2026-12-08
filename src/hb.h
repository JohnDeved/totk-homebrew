/* totk-homebrew's API between the loader (libtotk-homebrew.dylib: injected at start, never reloaded) and the mod
   libraries (src/mods/<lib>.c -> <lib>.dylib, each loaded, reloaded and unloaded on its own while the game runs). A
   library has MOD(...) registrations; each install uses the host's building blocks and returns 1 when that mod is in.
   HB_ABI: a library built against another ABI is refused. HBHost is only ever appended to. */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define HB_ABI 2

typedef struct {
    uint64_t x[31], sp, nzcv, skip;
    uint8_t q[32][16];
    uint64_t cont, pad;
} HBContext; /* a hook's registers; skip: not the instruction */

typedef struct {
    int64_t sampling;
    uint64_t buttons;
    int32_t lx, ly, rx, ry;
    uint32_t attributes, pad;
} HBNpad; /* the game's controller state */

typedef struct {
    const void *id;
    int touchpad;
    float left, right;
} HBPad; /* a controller at the 120 Hz tick; touchpad: 1 on a tap's tick */

typedef void (*HBSlope)(void *trigger, float start, float end, float lo, float hi);

typedef struct HBHost {
    size_t size;
    int abi; /* the loader's sizeof(HBHost) and HB_ABI */
    uint8_t *main;
    uint32_t (*word)(uint64_t off);             /* main's word now */
    int (*expect)(uint64_t off, uint32_t want); /* 1.4.3's own word there, not another library's (else a log line) */
    uint64_t (*space)(size_t bytes);            /* veneer space within a branch of all of main */
    void (*put)(uint64_t at, const void *bytes, size_t n);    /* into it (this mod's own space only) */
    void (*patch)(uint64_t off, const void *bytes, size_t n); /* into main (4 or 8 bytes, aligned), at the commit */
    int (*jump)(uint64_t site, uint64_t to);                  /* a branch from main+site, when it reaches */
    int (*hook)(uint64_t site, void (*fn)(HBContext *));      /* fn before the instruction at main+site */
    void *(*replace)(uint64_t func, const void *with);        /* a game function replaced; returns its original */
    void *(*keep)(const char *key, size_t size); /* zeroed memory kept across reloads (same key and size) */
    uint32_t *(*sw)(const char *key);            /* a switch: 1 when it and its parent are on */
    const double *(*value)(
        const char *key,
        const char *title,
        double lo,
        double hi,
        double fallback
    );                                                  /* a live number (menu, panel) */
    int (*read)(uint64_t address, void *out, size_t n); /* fault-safe */
    void *(*upstream)(const char *name);
    void (*log)(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
    int (*game_input)(void);                                 /* the game has the input (no settings panel) */
    void (*on_pad)(void (*fn)(int style, int n, HBNpad *o)); /* each time the game reads its controller */
    void (*on_key)(void (*fn)(int code));                    /* a Mac key down (main thread) */
    void (*on_tick)(void (*fn)(const HBPad *pads, int n));   /* 120 Hz with the controllers (main thread) */
    void (*on_prompt)(int (*fn)(int device, unsigned cp));   /* -1 upstream draws; 0 the font's own glyph */
    void (*on_slope)(int (*fn)(void *trigger, float s, float e, float lo, float hi, HBSlope original)); /* 1 handled */
    void (*on_trigger_off)(void (*fn)(void *trigger));
    void (*on_command)(void (*fn)(const char *line));
    void (*note)(const char *text, int bad); /* a line over the game picture (the reload note's); check size first */
} HBHost;

typedef struct {
    int order;
    const char *key, *title, *section, *parent;
    int (*install)(const HBHost *h);
} HBMod;

#define MOD(name, order, key, title, sect, parent)                                   \
    static int name##_install(const HBHost *h);                                      \
    __attribute__((used, section("__DATA,hb_mods"))) static const HBMod name##_mod = \
        {order, key, title, sect, parent, name##_install};                           \
    static int name##_install(const HBHost *h)
/* A library's exports (lib/module.c, and HB_STOP): its ABI, its registrations, its optional landing. */
extern const int hb_abi;
const HBMod *hb_module(int *n);
int hb_stop(void);
/* A library's optional landing before it is unloaded: called until it returns 1 (up to a second). */
#define HB_STOP __attribute__((visibility("default"))) int hb_stop(void)

/* A64 encodings with absolute addresses (veneer space is within reach of every site in main). */
#define AT(h, off) ((uint64_t)(uintptr_t)(h)->main + (off))

static inline uint32_t a64_b(uint64_t at, uint64_t to) {
    return 0x14000000U | ((uint32_t)((int64_t)(to - at) >> 2) & 0x3ffffffU);
}

static inline uint32_t a64_o19(uint64_t at, uint64_t to) {
    return ((uint32_t)((int64_t)(to - at) >> 2) & 0x7ffffU) << 5;
}

static inline uint32_t a64_ldr_lit(uint64_t at, uint64_t lit, unsigned x) {
    return 0x58000000U | a64_o19(at, lit) | x;
}

static inline uint32_t a64_cbz(uint64_t at, uint64_t to, unsigned w) {
    return 0x34000000U | a64_o19(at, to) | w;
}

static inline uint32_t a64_bcond(uint64_t at, uint64_t to, unsigned c) {
    return 0x54000000U | a64_o19(at, to) | c;
}

static inline uint32_t a64_tbz(uint64_t at, uint64_t to, unsigned bit, unsigned w, int nz) {
    return (nz ? 0x37000000U : 0x36000000U) | bit << 19 | ((uint32_t)((int64_t)(to - at) >> 2) & 0x3fffU) << 5 | w;
}

static inline void a64_lit(uint32_t *w, unsigned word, const void *p) {
    const uint64_t a = (uint64_t)(uintptr_t)p;
    memcpy(&w[word], &a, 8);
}
