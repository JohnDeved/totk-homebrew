/* Waiting for the game instead of for time: the events every library emits (h->emit: the SDK's game_loaded,
   menu_open, pouch_changed, pouch_item, ...; the pad's pad_done) kept in a ring with a sequence number, and the
   frames counted. A client takes the number first ("await"), acts, then waits for an event after it, so one that came
   quickly is not missed:
     await                                    seq <n>
     await <event> [seconds] [after <n>]      event <name> <seq> <data> (an int's: the number; text: as it is)
     frames <n> [seconds]                     once n more frames have run */
#include "loader/dev/dev_int.h"

#include <pthread.h>

enum {
    RING = 64,
    NAME = 32,
    DATA = 240,
};

typedef struct {
    uint64_t seq;
    char name[NAME], data[DATA];
} Seen;

static Seen ring[RING];
static uint64_t last_seq; /* the newest event's (ring[last_seq % RING]) */
static pthread_mutex_t ring_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t ring_cond = PTHREAD_COND_INITIALIZER;

void dev_event(const char *name, const void *data, size_t n) {
    const char *text = data;
    pthread_mutex_lock(&ring_lock);
    Seen *s = &ring[++last_seq % RING];
    s->seq = last_seq;
    snprintf(s->name, NAME, "%s", name);
    s->data[0] = 0;
    if (n && text[n - 1] == 0) {
        snprintf(s->data, DATA, "%s", text);
    } else if (n == sizeof(int)) {
        int v = 0;
        memcpy(&v, data, sizeof v);
        snprintf(s->data, DATA, "%d", v);
    }
    pthread_cond_broadcast(&ring_cond);
    pthread_mutex_unlock(&ring_lock);
}

/* the first event of that name after seq still in the ring (the lock held), or NULL */
static const Seen *after_locked(const char *name, uint64_t seq) {
    const uint64_t oldest = last_seq > RING ? last_seq - RING + 1 : 1;
    for (uint64_t q = seq + 1 > oldest ? seq + 1 : oldest; q <= last_seq; q++) {
        const Seen *s = &ring[q % RING];
        if (s->seq == q && strcmp(s->name, name) == 0) {
            return s;
        }
    }
    return NULL;
}

static struct timespec deadline(double seconds) {
    struct timespec t;
    clock_gettime(CLOCK_REALTIME, &t);
    const uint64_t ns = (uint64_t)t.tv_nsec + (uint64_t)(seconds * 1e9);
    t.tv_sec += (time_t)(ns / 1000000000ULL);
    t.tv_nsec = (long)(ns % 1000000000ULL);
    return t;
}

/* await [event [seconds] [after seq]] */
int cmd_await(char **a, int n) {
    char *end = NULL;
    const double seconds = n > 2 ? strtod(a[2], &end) : 10;
    pthread_mutex_lock(&ring_lock);
    const uint64_t now = last_seq;
    const uint64_t after = n > 4 && is(a[3], "after") ? strtoull(a[4], NULL, 10) : now;
    if (n < 2) {
        pthread_mutex_unlock(&ring_lock);
        reply("seq %llu\n", (unsigned long long)now);
        return 1;
    }
    const struct timespec until = deadline(seconds > 0 ? seconds : 10);
    const Seen *s = NULL;
    while (!(s = after_locked(a[1], after)) && pthread_cond_timedwait(&ring_cond, &ring_lock, &until) == 0) {
    }
    Seen got = s ? *s : (Seen){0};
    pthread_mutex_unlock(&ring_lock);
    if (!got.seq) {
        return fail("await: no %s within %.1f s", a[1], seconds > 0 ? seconds : 10);
    }
    reply("event %s %llu %s\n", got.name, (unsigned long long)got.seq, got.data);
    return 1;
}

/* frames <n> [seconds]: once n more of the game's frames have run */
int cmd_frames(char **a, int n) {
    const uint64_t want = n > 1 ? strtoull(a[1], NULL, 10) : 1;
    const double seconds = n > 2 ? strtod(a[2], NULL) : 10;
    const uint64_t from = zn_frames();
    const uint64_t until = zn_now_ns() + (uint64_t)((seconds > 0 ? seconds : 10) * 1e9);
    while (zn_frames() - from < want && zn_now_ns() < until) {
        usleep(1000);
    }
    const uint64_t ran = zn_frames() - from;
    if (ran < want) {
        return fail("frames: %llu of %llu in %.1f s", (unsigned long long)ran, (unsigned long long)want, seconds);
    }
    reply("frames %llu\n", (unsigned long long)ran);
    return 1;
}
