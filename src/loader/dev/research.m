/* Research: watchw (who accesses some bytes: hardware watchpoints, watchpoint.c) and profile (which of main's
   code runs, sampled, with its callers). */

#include "loader/dev/dev_int.h"

/* ---- watchw: who accesses some bytes (hardware watchpoints, watchpoint.c) ---- */
static void print_watch_hit(const WatchHit *h) {
    char w[96];
    char text[56];
    reply("%#llx accessed at %s", (unsigned long long)h->address, where(h->pc, w, sizeof w));
    reply(" by thread %llu, lr %s\n", (unsigned long long)h->tid, where(h->lr, w, sizeof w));
    for (int r = 0; r < 8; r++) {
        arg_text(h->x[r], text, sizeof text);
        reply("  x%d %016llx %s\n", r, (unsigned long long)h->x[r], text);
    }
    reply("  bt");
    for (int b = 0; b < h->nbt; b++) {
        reply(" %s", where(h->bt[b], w, sizeof w));
    }
    reply("\n");
}

/* r, w, rw as the debug register's access kind (load 1, store 2, both 3), else 0 */
static unsigned access_kind(const char *mode) {
    if (is(mode, "r")) {
        return 1;
    }
    if (is(mode, "w")) {
        return 2;
    }
    return is(mode, "rw") ? 3 : 0;
}

/* "a,b,c" as addresses (up to WATCH_MOST): how many, or 0 when one does not read */
static int watch_list(const char *list, uint64_t *at) {
    char copy[512];
    char *save = NULL;
    int k = 0;
    snprintf(copy, sizeof copy, "%s", list);
    for (char *e = strtok_r(copy, ",", &save); e; e = strtok_r(NULL, ",", &save)) {
        if (k == WATCH_MOST || !eval(e, &at[k])) {
            return 0;
        }
        k++;
    }
    return k;
}

/* watchw <expr>[,<expr>...] [size] [seconds] [r|w|rw] */
int cmd_watchw(char **a, int n) {
    uint64_t at[WATCH_MOST] = {0};
    WatchHit found[16];
    WatchResult r = {.hits = found, .n = 16};
    const unsigned lsc = access_kind(n > 4 ? a[4] : "w");
    const int k = n > 1 ? watch_list(a[1], at) : 0;
    if (!k || !lsc) {
        return fail("watchw <expr>[,<expr>... up to 4] [size 1|2|4|8] [seconds] [r|w|rw]");
    }
    if (!watch_run(at, k, (unsigned)arg(a, n, 2, 4), lsc, arg(a, n, 3, 10), &r)) {
        return fail("no watchpoint (size 1, 2, 4 or 8, aligned to it)");
    }
    reply(
        "%d accesses (each thread's first); set on %d threads, refused by %d; %d with their own breakpoint handler%s\n",
        r.found,
        r.set_on,
        r.failed_on,
        r.own,
        r.task_before ? "; the task had one before" : ""
    );
    for (int i = 0; i < r.found; i++) {
        print_watch_hit(&found[i]);
    }
    return 1;
}

/* ---- profile: which of main's code runs (sampled, with its callers) ---- */

/* profile [seconds] [hz]: each address in main as "main+0x... count" (tools/zn funcs / diff: by function) */
int cmd_profile(char **a, int n) {
    enum {
        BUCKETS = 1 << 17,
    };

    ProfileResult r = {.table = calloc(BUCKETS, sizeof(ProfileBucket)), .size = BUCKETS};
    if (!r.table || !profile_run(main_address(), TEXT, arg(a, n, 1, 3), arg(a, n, 2, 500), &r)) {
        free(r.table);
        return fail("profile [seconds] [hz up to 2000]");
    }
    reply(
        "profile: %llu ticks, %llu stacks in main%s\n",
        (unsigned long long)r.ticks,
        (unsigned long long)r.stacks,
        r.full ? " (the table filled up)" : ""
    );
    for (size_t i = 0; i < r.size && !gone; i++) {
        if (r.table[i].key) {
            reply("main+%#x %u\n", r.table[i].key - 1, r.table[i].count);
        }
    }
    free(r.table);
    return 1;
}
