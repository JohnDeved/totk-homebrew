/* Between the node invoker's files: nodes.c (the schema, building, running, the text path, Execute nodes over frames)
   and calls.c (the typed API, the surface "nodes"). */
#pragma once
#include "sdk_int.h"

enum {
    CELLS = 32, /* a call's parameters at most */
    STR = 128,  /* a string input's bytes */
};

typedef enum {
    T_BOOL,
    T_INT,
    T_FLOAT,
    T_STRING,
    T_VEC3,
    T_PTR,
    T_UNKNOWN,
} Type;

typedef enum {
    D_IN,
    D_OUT,
    D_FIXED,
    D_UNKNOWN,
} Dir;

typedef struct {
    char name[48], def[48], en[48]; /* en: its enum type (enums.txt), "" for none */
    uint8_t type, dir;
    uint16_t off;
} Param;

typedef struct {
    char name[80], kind[12], call[96]; /* call: its scripts' name (query.GetPlayerPos), "" for none */
    uint8_t mode;                      /* how it runs: Mode */
    uint64_t vtable, run, size, enter, update, leave, result;
    int context, typed, plain, listens, deep, first, n;
} Class;

typedef struct {
    uint64_t ctx;   /* -> {int counter; void *recorder} */
    float step, dt; /* the root's step rate and delta time */
    uint8_t flag, pad[7];
} CalcArg; /* the game's (ai_root_calc) */

typedef union {
    uint8_t b;
    int32_t i;
    float f;
    const char *s;
    float v[3];
    uint64_t p;
    uint8_t raw[16];
} Cell;

struct ZNNode {
    const Class *c;
    uint8_t *node; /* its size's bytes, after this */
    Cell cell[CELLS];
    char text[CELLS][STR];
    uint64_t ctx[8];
    uint64_t owner_info[0x80];
    uint64_t calc_ctx[2];
    CalcArg arg;
};

typedef enum {
    M_RUN,     /* Query, OneShot: slot 34 once */
    M_FRAMES,  /* Execute: enter, update each frame till its result, leave */
    M_TRIGGER, /* Trigger: enter, update with IsDrive rising (the base runs slot 35), leave: once */
    M_HELD,    /* Hold: enter, update each frame till stopped, leave */
    M_NEVER,   /* Operate: a logic graph's operator */
} Mode;

const Class *find_class(const char *name);                  /* NULL: no such class */
const Param *class_param(const Class *c, int i);            /* its i-th parameter */
int find_param(const Call *k, const char *name);            /* its index, -1 for none */
const Param *param_of(const Call *k, int i);                /* the call's i-th parameter */
int cell_from_text(Call *k, int i, const char *v);          /* a cell set from text, as its type reads it */
int cell_string(const Cell *x, char *out, size_t n);        /* a string cell's text, fault-safe */
const char *refusal(const Class *c, int frames, int force); /* why the invoker cannot run it, NULL when it can */
int start_call(Call *k, uint64_t owner);                    /* a built Execute node started: its id, 0 no room */
