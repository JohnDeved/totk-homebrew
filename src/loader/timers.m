/* Timers for the libraries (delay): fn(arg) once a time has passed, on the game's main thread (the runner's next frame
   after it) or the Mac's (a dispatch_after that looks the timer up again first). Each keeps the image of its fn: one
   whose library has been reloaded or unloaded is dropped at the commit, as queued work is. */

#include "loader/internal.h"

enum {
    TIMERS = 64,
};

typedef struct {
    int id; /* 0: a free slot */
    int where;
    uint64_t due;
    void (*fn)(void *);
    void *arg;
    const void *base;
} Timer;

static pthread_mutex_t timers_lock = PTHREAD_MUTEX_INITIALIZER;
static Timer timers[TIMERS];
static int next_id;

/* timer id taken out (the lock held): 1 and its copy in out when it was there */
static int take_locked(int id, Timer *out) {
    for (int i = 0; i < TIMERS; i++) {
        if (timers[i].id == id && id) {
            *out = timers[i];
            timers[i].id = 0;
            return 1;
        }
    }
    return 0;
}

static void mac_due(int id) {
    Timer t;
    pthread_mutex_lock(&timers_lock);
    const int still = take_locked(id, &t) && image_in(t.base);
    pthread_mutex_unlock(&timers_lock);
    if (still) {
        t.fn(t.arg);
    }
}

int h_delay(uint64_t ns, int where, void (*fn)(void *), void *arg) {
    if (!fn || (where != ZN_ON_GAME && where != ZN_ON_MAC)) {
        return 0;
    }
    int id = 0;
    pthread_mutex_lock(&timers_lock);
    for (int i = 0; i < TIMERS && !id; i++) {
        if (!timers[i].id) {
            next_id = next_id == INT32_MAX ? 1 : next_id + 1;
            id = next_id;
            timers[i] = (Timer){id, where, zn_now_ns() + ns, fn, arg, image_of((const void *)fn)};
        }
    }
    pthread_mutex_unlock(&timers_lock);
    if (id && where == ZN_ON_MAC) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)ns), dispatch_get_main_queue(), ^{
            mac_due(id);
        });
    }
    return id;
}

int h_cancel_delay(int id) {
    Timer t;
    pthread_mutex_lock(&timers_lock);
    const int was = take_locked(id, &t);
    pthread_mutex_unlock(&timers_lock);
    return was;
}

void timers_frame(void) {
    const uint64_t now = zn_now_ns();
    for (;;) {
        Timer t = {0};
        pthread_mutex_lock(&timers_lock);
        for (int i = 0; i < TIMERS && !t.id; i++) {
            if (timers[i].id && timers[i].where == ZN_ON_GAME && timers[i].due <= now) {
                (void)take_locked(timers[i].id, &t);
            }
        }
        pthread_mutex_unlock(&timers_lock);
        if (!t.id) {
            return;
        }
        if (image_in(t.base)) {
            t.fn(t.arg);
        }
    }
}

void timers_drop_stale(void) {
    pthread_mutex_lock(&timers_lock);
    for (int i = 0; i < TIMERS; i++) {
        if (timers[i].id && !image_in(timers[i].base)) {
            timers[i].id = 0;
        }
    }
    pthread_mutex_unlock(&timers_lock);
}
