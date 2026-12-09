/* The handlers of all libraries in one list per kind, by order: rebuilt at each commit, never changed or freed. */

#include "loader/internal.h"

static _Atomic(Handlers *) handlers;

void handlers_publish(void) {
    Handlers *h = calloc(1, sizeof *h);
    int order[H_KINDS][32];
    for (int l = 0; l < nlibs; l++) {
        Gen *g = atomic_load(&libs[l].active);
        for (int k = 0; g && k < g->nhandlers; k++) {
            const Handler *x = &g->handlers[k];
            int *n = &h->n[x->kind];
            if (*n == 32) {
                continue;
            }
            int at = *n;
            while (at > 0 && order[x->kind][at - 1] > x->order) {
                h->fn[x->kind][at] = h->fn[x->kind][at - 1];
                h->flags[x->kind][at] = h->flags[x->kind][at - 1];
                memcpy(h->name[x->kind][at], h->name[x->kind][at - 1], 32);
                order[x->kind][at] = order[x->kind][at - 1];
                at--;
            }
            h->fn[x->kind][at] = x->fn;
            h->flags[x->kind][at] = x->flags;
            memcpy(h->name[x->kind][at], x->name, 32);
            order[x->kind][at] = x->order;
            (*n)++;
        }
    }
    atomic_store_explicit(&handlers, h, memory_order_release);
}

Handlers *hs(void) {
    static Handlers none;
    Handlers *h = atomic_load_explicit(&handlers, memory_order_acquire);
    return h ? h : &none;
}
