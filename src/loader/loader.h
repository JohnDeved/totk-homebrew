/* Between the loader's core (loader.m: libraries, generations, patches, dispatchers, commands), its UI (ui.m: the
   reload note, the Homebrew menu, the in-game panel) and its developer socket (dev.m). */
#pragma once
#include <homebrew/hb.h>

#import <Foundation/Foundation.h>

typedef struct {
    char key[40], title[96], why[160];
    int in, want, on, child, fresh;
} HBModState;

typedef struct {
    char name[32], title[64];
    int gen, start, unloaded, can_start, can_latest, out;
    long at;
    int nmods;
    HBModState mods[12];
} HBLibState;

typedef struct {
    char key[40], title[80], owner[96];
    double lo, hi, v;
} HBValueState;

typedef struct {
    long at;
    char text[240];
    int bad;
} HBEvent;

typedef struct {
    int nlibs, nvalues, nevents;
    HBLibState libs[16];
    HBValueState values[32];
    HBEvent events[10];
} HBState;

/* ---- loader.m (any thread unless said) ---- */
/* A copy of the loader's state: the libraries and their mods, the live values, the recent reloads. */
void hb_state(HBState *s);
/* A command for the command thread: start / latest / keep / unload <lib>, start all, keep all. */
void hb_post(const char *line);
/* The same, run now there; its log lines are written to fd as they are said. 0: the queue is full. */
int hb_run(const char *line, int fd);
void hb_switch(const char *key, int on);
void hb_value_set(const char *key, double v);
void hb_say(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void hb_key(int code);                  /* main thread: the mods' key handlers */
void hb_tick(const HBPad *pads, int n); /* main thread: the mods' tick handlers */
int hb_game_input(void);
const char *hb_log_path(void);
const char *hb_env(const char *name);                    /* set before the game starts, never changed */
const char *hb_error_text(int err, char *buf, size_t n); /* strerror's text, thread-safe */
/* C text as an NSString, never nil ("" for NULL or bytes that are not UTF-8): @() gives nil there, and a nil handed
   to a collection or a file call throws, in the game */
NSString *hb_string(const char *s);
uint8_t *hb_main(void);
int hb_read(uint64_t address, void *out, size_t n);          /* fault-safe */
int hb_region(uint64_t *address, uint64_t *size, int *prot); /* the mapped region at or after *address */
uint32_t *hb_sw_slot(const char *key);                       /* an existing switch's slot, or NULL */
const double *hb_value_slot(const char *key);
/* Command thread: the library "developer" as these hooks (none: unloaded). 0, and why, when one cannot go in. */
int hb_dev_hooks(int n, const uint64_t *sites, void (*const *fns)(HBContext *), char *why, size_t len);
/* Socket thread: a library's request (on_request: the line's first word), its answer in out. -1: no library's word */
int hb_request(const char *line, char *out, size_t n);

/* ---- dev.m ---- */
void dev_start(const char *socket_path);   /* the developer socket */
void dev_apply(void);                      /* command thread: the developer library = the traces now */
void dev_pad(int style, int n, HBNpad *o); /* the game's controller read: the buttons and sticks "pad" holds */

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

static inline void pad_hold(PadHold *h, int style, int n, HBNpad *o, int taken) {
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
void ui_pad(int style, int n, HBNpad *o); /* game thread, before the mods' handlers: the panel's input */
void ui_command(const char *line);        /* panel open|close|up|down|left|right|press|page <n> */
