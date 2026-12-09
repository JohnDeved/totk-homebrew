/* Between the loader's core (src/loader's .m files: libraries, generations, patches, dispatchers, commands), its UI
   (ui/: the reload note, the Zonai Hook menu, the in-game panel) and its developer socket (dev/). README.md: which file
   does what. */
#pragma once
#include <zonai/zonai.h>

#import <Foundation/Foundation.h>

typedef struct {
    char key[40], title[96], why[160];
    int in, want, on, child, fresh;
} ZNModState;

typedef struct {
    char name[32], title[64];
    int gen, start, unloaded, can_start, can_latest, out;
    long at;
    int nmods;
    ZNModState mods[12];
} ZNLibState;

typedef struct {
    char key[40], title[80], owner[96];
    double lo, hi, v;
} ZNValueState;

typedef struct {
    long at;
    char text[240];
    int bad;
} ZNEvent;

typedef struct {
    int nlibs, nvalues, nevents;
    ZNLibState libs[16];
    ZNValueState values[32];
    ZNEvent events[10];
} ZNState;

/* ---- loader.m (any thread unless said) ---- */
/* A copy of the loader's state: the libraries and their mods, the live values, the recent reloads. */
void zn_state(ZNState *s);
/* A command for the command thread: start / latest / keep / unload <lib>, start all, keep all. */
void zn_post(const char *line);
/* The same, run now there; its log lines are written to fd as they are said. 0: the queue is full. */
int zn_run(const char *line, int fd);
/* The DualSense handlers run on a stand-in trigger as if the game set a slope effect (on) or turned it off; its own
   effect is a log line ("dualsense: effect ..."). */
void zn_dualsense_simulate(int on, float start, float end, float lo, float hi);
/* The loader's i-th command (from 0): its verb, its words and what it does; 0 past the last. */
int zn_command_help(int i, const char **verb, const char **usage, const char **what);
void zn_switch(const char *key, int on);
void zn_value_set(const char *key, double v);
void zn_say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void zn_key(int code);                  /* main thread: the mods' key handlers */
void zn_tick(const ZNPad *pads, int n); /* main thread: the mods' tick handlers */
int zn_game_input(void);
const char *zn_log_path(void);
const char *zn_env(const char *name);                    /* set before the game starts, never changed */
const char *zn_error_text(int err, char *buf, size_t n); /* strerror's text, thread-safe */
/* C text as an NSString, never nil ("" for NULL or bytes that are not UTF-8): @() gives nil there, and a nil handed
   to a collection or a file call throws, in the game */
NSString *zn_string(const char *s);
uint8_t *zn_main(void);
int zn_read(uint64_t address, void *out, size_t n);          /* fault-safe */
int zn_region(uint64_t *address, uint64_t *size, int *prot); /* the mapped region at or after *address */
uint32_t *zn_sw_slot(const char *key);                       /* an existing switch's slot, or NULL */
const double *zn_value_slot(const char *key);
/* Command thread: the library "developer" as these hooks (none: unloaded). 0, and why, when one cannot go in. */
int zn_dev_hooks(int n, const uint64_t *sites, void (*const *fns)(ZNContext *), char *why, size_t len);
/* Socket thread: a library's request (on_request: the line's first word), its answer in out. -1: no library's word */
int zn_request(const char *line, char *out, size_t n);

/* ---- dev.m ---- */
void dev_start(const char *socket_path);   /* the developer socket */
void dev_apply(void);                      /* command thread: the developer library = the traces now */
void dev_pad(int style, int n, ZNNpad *o); /* the game's controller read: the buttons and sticks "pad" holds */
void dev_event(const char *name, const void *data, size_t n); /* an event emitted: kept for "await" (any thread) */
int inputs_dev_triggers(float *lt, float *rt); /* a pad plan's stand-in analog triggers: 1 while a step holds them */
uint64_t zn_frames(void);                      /* the game's frames the runner has seen */

/* ---- ui.m ---- */
void ui_note(NSString *text, BOOL bad, int tries); /* a line over the game picture */
void ui_changed(void);                             /* the panel again (any thread) */
void ui_start(void);                               /* main thread: the menu bar item, keys, the tick */

/* A controller taken from the game: while taken, the game gets one at rest; once given back, the buttons held then
   stay away from the game until let go (the panel's and the libraries' takes, by style 0..4). */
typedef struct {
    _Atomic int was[5];
    _Atomic uint64_t held[5];
} PadHold;

static inline void pad_hold(PadHold *h, int style, int n, ZNNpad *o, int taken) {
    if (taken) {
        for (int k = 0; k < n; k++) {
            o[k].buttons = 0;
            o[k].lx = o[k].ly = o[k].rx = o[k].ry = 0;
        }
        atomic_store(&h->was[style], 1);
        return;
    }
    if (atomic_exchange(&h->was[style], 0)) {
        atomic_store(&h->held[style], o[0].buttons);
    }
    const uint64_t mask = atomic_fetch_and(&h->held[style], o[0].buttons) & o[0].buttons;
    for (int k = 0; mask && k < n; k++) {
        o[k].buttons &= ~mask;
    }
}

int settings_touchpad(void);              /* upstream's settings button is the touchpad */
void ui_pad(int style, int n, ZNNpad *o); /* game thread, before the mods' handlers: the panel's input */
void ui_command(const char *line);        /* panel open|close|up|down|left|right|press|page <n> */
