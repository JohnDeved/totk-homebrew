/* A native's call, shared by the socket's "call" (src/sdk/sdk.c: arguments from words) and the scripts
   (src/scripts/bridge.m: from JavaScript values): the arguments placed as AArch64 passes them (integers and pointers
   in x0..x5, floats in s0..s3 or doubles in d0..d3: a native takes one kind, natives.def), the call made, and the
   signature letters' classes (natives.def). Header only. */
#pragma once
#include <stdint.h>
#include <string.h>

enum {
    ZN_CALL_ARGS = 6,  /* integer and pointer arguments (outs too) */
    ZN_CALL_FARGS = 4, /* float or double ones */
};

typedef struct {
    uint64_t x[ZN_CALL_ARGS];
    float f[ZN_CALL_FARGS];
    double d[ZN_CALL_FARGS];
    int nx, nf, nd;
} ZNCallFrame;

/* an argument placed: 1, or 0 when the native has too many of its kind */
static inline int zn_call_int(ZNCallFrame *k, uint64_t v) {
    if (k->nx == ZN_CALL_ARGS) {
        return 0;
    }
    k->x[k->nx++] = v;
    return 1;
}

static inline int zn_call_float(ZNCallFrame *k, float v) {
    if (k->nf + k->nd == ZN_CALL_FARGS) {
        return 0;
    }
    k->f[k->nf++] = v;
    return 1;
}

static inline int zn_call_double(ZNCallFrame *k, double v) {
    if (k->nf + k->nd == ZN_CALL_FARGS) {
        return 0;
    }
    k->d[k->nd++] = v;
    return 1;
}

typedef uint64_t (*ZNCallF)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, float, float, float, float);
typedef uint64_t (*ZNCallD)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, double, double, double, double);

/* the native at fn called with the frame: what it returned (int, pointer, or nothing: natives.def's i, p, v) */
static inline uint64_t zn_call_invoke(uintptr_t fn, const ZNCallFrame *k) {
    const uint64_t *x = k->x;
    if (k->nd) {
        return ((ZNCallD)fn)(x[0], x[1], x[2], x[3], x[4], x[5], k->d[0], k->d[1], k->d[2], k->d[3]);
    }
    return ((ZNCallF)fn)(x[0], x[1], x[2], x[3], x[4], x[5], k->f[0], k->f[1], k->f[2], k->f[3]);
}

/* a signature letter that takes an argument (i f d s p u v), or an out (I U F D V S L T) */
static inline int zn_sig_in(char letter) {
    return letter && strchr("ifdspuv", letter) != NULL;
}

static inline int zn_sig_out(char letter) {
    return letter && strchr("IUFDVSLT", letter) != NULL;
}
