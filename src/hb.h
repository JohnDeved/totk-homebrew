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
    uint64_t x[8];
    uint8_t q[8][16];
} HBArgs; /* a function's arguments as it was entered (a postfix's) */

typedef struct {
    uint64_t x[31], sp, nzcv, skip;
    uint8_t q[32][16];
    uint64_t cont, args;
} HBContext; /* a hook's registers. skip: HB_SKIP not the instruction, HB_RETURN (a prefix) back to the caller with x0 /
                q0 as set. A postfix's: the return registers, x30 the caller, args its HBArgs * */

enum {
    HB_RUN,    /* the instruction runs (the default) */
    HB_SKIP,   /* not the instruction: on after it */
    HB_RETURN, /* at a function's start: it is not run, the caller gets x0 / q0 */
};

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

enum {
    HB_BUTTON_A = 1 << 0, /* HBNpad.buttons: nn::hid::NpadButton's bits */
    HB_BUTTON_B = 1 << 1,
    HB_BUTTON_X = 1 << 2,
    HB_BUTTON_Y = 1 << 3,
    HB_BUTTON_STICK_L = 1 << 4,
    HB_BUTTON_STICK_R = 1 << 5,
    HB_BUTTON_L = 1 << 6,
    HB_BUTTON_R = 1 << 7,
    HB_BUTTON_ZL = 1 << 8,
    HB_BUTTON_ZR = 1 << 9,
    HB_BUTTON_PLUS = 1 << 10,
    HB_BUTTON_MINUS = 1 << 11,
    HB_BUTTON_LEFT = 1 << 12,
    HB_BUTTON_UP = 1 << 13,
    HB_BUTTON_RIGHT = 1 << 14,
    HB_BUTTON_DOWN = 1 << 15,
    HB_SETTINGS_TOUCHPAD = 16, /* upstream("runtime_gamepad_settings_button")()'s answer for the touchpad */
};

enum {
    HB_KEY_A = 0x00, /* on_key's codes: the Mac's virtual key codes (Carbon's kVK_ANSI_... and kVK_...) */
    HB_KEY_S = 0x01,
    HB_KEY_D = 0x02,
    HB_KEY_F = 0x03,
    HB_KEY_H = 0x04,
    HB_KEY_G = 0x05,
    HB_KEY_Z = 0x06,
    HB_KEY_X = 0x07,
    HB_KEY_C = 0x08,
    HB_KEY_V = 0x09,
    HB_KEY_B = 0x0b,
    HB_KEY_Q = 0x0c,
    HB_KEY_W = 0x0d,
    HB_KEY_E = 0x0e,
    HB_KEY_R = 0x0f,
    HB_KEY_Y = 0x10,
    HB_KEY_T = 0x11,
    HB_KEY_DIGIT_1 = 0x12,
    HB_KEY_DIGIT_2 = 0x13,
    HB_KEY_DIGIT_3 = 0x14,
    HB_KEY_DIGIT_4 = 0x15,
    HB_KEY_DIGIT_6 = 0x16,
    HB_KEY_DIGIT_5 = 0x17,
    HB_KEY_DIGIT_9 = 0x19,
    HB_KEY_DIGIT_7 = 0x1a,
    HB_KEY_DIGIT_8 = 0x1c,
    HB_KEY_DIGIT_0 = 0x1d,
    HB_KEY_O = 0x1f,
    HB_KEY_U = 0x20,
    HB_KEY_I = 0x22,
    HB_KEY_P = 0x23,
    HB_KEY_RETURN = 0x24,
    HB_KEY_L = 0x25,
    HB_KEY_J = 0x26,
    HB_KEY_K = 0x28,
    HB_KEY_N = 0x2d,
    HB_KEY_M = 0x2e,
    HB_KEY_TAB = 0x30,
    HB_KEY_SPACE = 0x31,
    HB_KEY_DELETE = 0x33,
    HB_KEY_ESCAPE = 0x35,
    HB_KEY_F5 = 0x60,
    HB_KEY_F6 = 0x61,
    HB_KEY_F7 = 0x62,
    HB_KEY_F3 = 0x63,
    HB_KEY_F8 = 0x64,
    HB_KEY_F9 = 0x65,
    HB_KEY_F11 = 0x67,
    HB_KEY_F10 = 0x6d,
    HB_KEY_F12 = 0x6f,
    HB_KEY_F4 = 0x76,
    HB_KEY_F2 = 0x78,
    HB_KEY_F1 = 0x7a,
    HB_KEY_LEFT = 0x7b,
    HB_KEY_RIGHT = 0x7c,
    HB_KEY_DOWN = 0x7d,
    HB_KEY_UP = 0x7e,
};

enum {
    HB_NZCV_V = 1 << 28, /* HBContext.nzcv's flags */
    HB_NZCV_C = 1 << 29,
    HB_NZCV_Z = 1 << 30,
    HB_NZCV_N = (int)(1U << 31),
};

#define HB_NOP 0xd503201fU /* an ARM64 nop (h->patch) */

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
    int (*hook)(
        uint64_t site,
        void (*fn)(HBContext *)
    ); /* fn before the instruction at main+site (with other mods' there) */
    void *(*replace)(
        uint64_t func,
        const void *with
    );                                           /* a game function replaced; returns its original (the next mod's) */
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
    /* fn before the function at main+func: it may change the arguments (x0..x7, q0..q7), or return at once (skip =
       HB_RETURN, x0 / q0 the result); other mods' prefixes there run in their order */
    int (*prefix)(uint64_t func, void (*fn)(HBContext *));
    /* fn when the function at main+func returns: x0 / q0 its result (changeable), args its arguments (HBArgs *) */
    int (*postfix)(uint64_t func, void (*fn)(HBContext *));
    /* fn after the instruction at main+site (before the next one; after a bl: once the call returns) */
    int (*after)(uint64_t site, void (*fn)(HBContext *));
    /* ---- services: libraries for each other, the game's own thread, names ---- */
    /* fn(arg) on the game's main thread at its next frame (between the frame's draw and calc, where the game runs
       nothing else of its own), from any thread at any time: 0 when the queue (256) is full. Queued work runs in
       order, 2 ms a frame at most; a library's is dropped when it is reloaded or unloaded before it ran. */
    int (*on_game_thread)(void (*fn)(void *arg), void *arg);
    /* fn once a frame on the game's main thread, before the queued work (the same place) */
    void (*on_frame)(void (*fn)(void));
    /* a surface: other libraries call this one's functions through it. table: size / 8 function pointers (64 at
       most; a later version only appends). Its entries are swapped in place at this library's reload; once it is out
       they all return 0 */
    int (*provide)(const char *name, int version, const void *table, size_t size);
    /* a surface's table, stable for good (valid before its provider is in and after it is out: then its entries
       return 0); any thread. NULL: the name is too long, or 32 surfaces are in use */
    const void *(*use)(const char *name, int version);
    /* fn for each emit of the event: on the emitting thread, with its data */
    void (*on_event)(const char *name, void (*fn)(const char *name, const void *data, size_t n));
    void (*emit)(const char *name, const void *data, size_t n); /* any thread */
    /* developer-socket requests whose first word is `word` (tools/hb <word> ...), on the socket's thread: fn writes
       its answer into out (n bytes, NUL-terminated) and returns 1, or 0 for an "error: <out>" answer */
    void (*on_request)(const char *word, int (*fn)(const char *line, char *out, size_t n));
    /* main+off of a name in the mapping (<data>/homebrew/names.txt, from tools/names.txt with each entry's word),
       its word checked against main's now: 0 (and a log line) when the name is unknown or its word changed */
    uint64_t (*sym)(const char *name);
    /* main+off of the only match of a byte pattern (memory order, ?? any: "08 80 40 f9 ?? ?? ?? b4") in main's
       code: 0 for none or several (a log line says which) */
    uint64_t (*find)(const char *pattern);
    /* <data>/homebrew/<file> into out (a scripted session's own folder in one): libraries' files go there */
    void (*data_path)(const char *file, char *out, size_t n);
    /* a loader command (as in commands.txt: "reload! <path>", "set <key> 0"...) for the command thread, run later: a
       library can have itself installed again (its scripts changed) */
    void (*post)(const char *line);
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
