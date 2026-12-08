/* The node invoker: the game's script nodes run by name, standalone. The schema (tools/nodes.py's nodes.txt) gives each
   class's vtable, run (slot 34) and parameters (name, type, direction, offset, default). A run builds the node as the
   game's factory does (the vtable, +0x1e = 0xff), points each parameter's slot at a cell of its own (the run reads
   *(T *)(slot & ~3); outputs are written there), and calls the run on this thread (the game's main thread). An owner
   actor is given as the game's context: node+8 -> instance, instance+8 -> owner info, owner info+0x1f8 -> the actor
   (verified with OneShotModelSetVisible on the player). Query and OneShot nodes are done in one run; Execute nodes
   (run each frame by the game) are refused here. */
#include "sdk_int.h"

#include <regex.h>
#include <stdlib.h>
#include <string.h>

enum {
    CLASSES = 6000,
    PARAMS = 24000,
    NODE_BYTES = 0x400, /* more than any class's own fields */
    CELLS = 32,
    STR = 128,
    VPTR_FLAG = 0x1e, /* the factory's 0xff */
    STATUS = 0x18,    /* the node's state word: bit 31 done (a OneShot), bit 30 failed */
    FAILED = 0x40000000,
    BOUND = 1,               /* an output slot's tag: written (a pointer output is only written when it is set) */
    OWNER_ACTOR = 0x1f8 / 8, /* in the owner info, as words */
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
    char name[48], def[48];
    uint8_t type, dir;
    uint16_t off;
} Param;

typedef struct {
    char name[80], kind[12];
    uint64_t vtable, run;
    int context, typed, plain, first, n;
} Class;

typedef union {
    uint8_t b;
    int32_t i;
    float f;
    const char *s;
    float v[3];
    uint64_t p;
    uint8_t raw[16];
} Cell;

struct Call {
    const Class *c;
    _Alignas(16) uint8_t node[NODE_BYTES];
    Cell cell[CELLS];
    char text[CELLS][STR];
    uint64_t ctx[8];
    uint64_t owner_info[0x80];
};

static Class *classes;
static Param *params;
static int nclasses, nparams;

static const char *const TYPES[] = {"bool", "int", "float", "string", "vec3", "ptr"};
static const char *const DIRS[] = {"in", "out", "fixed"};

static int word_index(const char *w, const char *const *list, int n) {
    for (int i = 0; i < n; i++) {
        if (strcmp(w, list[i]) == 0) {
            return i;
        }
    }
    return n;
}

/* "N <name> <kind> <vtable> <run> <context>" */
static int class_line(const char *line) {
    Class *c = &classes[nclasses];
    char vt[24];
    char run[24];
    char context[4];
    char plain[4];
    if (nclasses == CLASSES
        || sscanf(line, "N %79s %11s %23s %23s %3s %3s", c->name, c->kind, vt, run, context, plain) != 6) {
        return 0;
    }
    c->vtable = strtoull(vt, NULL, 16);
    c->run = strtoull(run, NULL, 16);
    c->context = context[0] == '1';
    c->plain = plain[0] == '1';
    c->first = nparams;
    c->n = 0;
    c->typed = 1;
    nclasses++;
    return 1;
}

/* "P <name> <type> <dir> <offset> [<default>]" (to the last class) */
static int param_line(const char *line) {
    if (!nclasses || nparams == PARAMS || classes[nclasses - 1].n == CELLS) {
        return 0;
    }
    Param *p = &params[nparams];
    char type[24];
    char dir[12];
    char off[16];
    p->def[0] = 0;
    if (sscanf(line, "P %47s %23s %11s %15s %47s", p->name, type, dir, off, p->def) < 4) {
        return 0;
    }
    p->type = (uint8_t)word_index(type, TYPES, T_UNKNOWN);
    p->dir = (uint8_t)word_index(dir, DIRS, D_UNKNOWN);
    p->off = (uint16_t)strtoul(off, NULL, 16);
    Class *c = &classes[nclasses - 1];
    c->typed &= p->type != T_UNKNOWN && p->dir != D_UNKNOWN && p->off + 8 <= NODE_BYTES;
    c->n++;
    nparams++;
    return 1;
}

int nodes_load(const char *path) {
    FILE *f = fopen(path, "r");
    if (!f) {
        return -1;
    }
    free(classes);
    free(params);
    classes = calloc(CLASSES, sizeof *classes);
    params = calloc(PARAMS, sizeof *params);
    nclasses = nparams = 0;
    char line[512];
    while (classes && params && fgets(line, sizeof line, f)) {
        if (line[0] == 'N') {
            (void)class_line(line);
        } else if (line[0] == 'P') {
            (void)param_line(line);
        }
    }
    (void)fclose(f);
    return nclasses;
}

static int by_name(const void *key, const void *c) {
    return strcmp(key, ((const Class *)c)->name);
}

static const Class *find_class(const char *name) {
    return classes ? bsearch(name, classes, (size_t)nclasses, sizeof *classes, by_name) : NULL;
}

static int find_param(const Call *k, const char *name) {
    for (int i = 0; i < k->c->n; i++) {
        if (strcmp(params[k->c->first + i].name, name) == 0) {
            return i;
        }
    }
    return -1;
}

static const Param *param_of(const Call *k, int i) {
    return &params[k->c->first + i];
}

/* "x,y,z": 1, or 0 */
static int vec3_from_text(const char *v, float out[3]) {
    const char *p = v;
    for (int i = 0; i < 3; i++) {
        char *end = NULL;
        out[i] = strtof(p, &end);
        if (end == p || *end != (i < 2 ? ',' : 0)) {
            return 0;
        }
        p = end + 1;
    }
    return 1;
}

/* a cell set from text, as its type reads it: 1, or 0 when it does not */
static int cell_from_text(Call *k, int i, const char *v) {
    Cell *x = &k->cell[i];
    char *end = NULL;
    switch (param_of(k, i)->type) {
        case T_BOOL:
            x->b = strcmp(v, "1") == 0 || strcmp(v, "true") == 0;
            return x->b || strcmp(v, "0") == 0 || strcmp(v, "false") == 0;
        case T_INT:
            x->i = (int32_t)strtol(v, &end, 0);
            return end != v && !*end;
        case T_FLOAT:
            x->f = strtof(v, &end);
            return end != v && !*end;
        case T_STRING:
            snprintf(k->text[i], STR, "%s", v);
            x->s = k->text[i];
            return 1;
        case T_VEC3:
            return vec3_from_text(v, x->v);
        case T_PTR:
            x->p = strtoull(v, &end, 16);
            return end != v && !*end;
        default:
            return 0;
    }
}

Call *call_begin(const char *name) {
    const Class *c = find_class(name);
    Call *k = c ? calloc(1, sizeof *k) : NULL;
    if (!k) {
        return NULL;
    }
    k->c = c;
    const uint64_t vt = (uint64_t)(uintptr_t)host->main + c->vtable;
    memcpy(k->node, &vt, 8);
    k->node[VPTR_FLAG] = 0xff;
    for (int i = 0; i < c->n; i++) {
        const Param *p = param_of(k, i);
        const uint64_t slot = (uint64_t)(uintptr_t)&k->cell[i] | (p->dir == D_OUT ? BOUND : 0);
        memcpy(k->node + p->off, &slot, 8);
        if (p->type == T_STRING) {
            k->cell[i].s = k->text[i]; /* "" unless a default */
        }
        if (p->def[0]) {
            (void)cell_from_text(k, i, p->def);
        }
    }
    return k;
}

void call_end(Call *k) {
    free(k);
}

static Cell *in_cell(Call *k, const char *param) {
    const int i = find_param(k, param);
    return i >= 0 ? &k->cell[i] : NULL;
}

int call_set_int(Call *k, const char *param, int v) {
    Cell *x = in_cell(k, param);
    if (x) {
        x->i = v;
    }
    return x != NULL;
}

int call_set_float(Call *k, const char *param, float v) {
    Cell *x = in_cell(k, param);
    if (x) {
        x->f = v;
    }
    return x != NULL;
}

int call_set_string(Call *k, const char *param, const char *v) {
    const int i = find_param(k, param);
    return i >= 0 && param_of(k, i)->type == T_STRING && cell_from_text(k, i, v);
}

int call_run(Call *k, uint64_t owner) {
    if (owner) {
        k->owner_info[OWNER_ACTOR] = owner;
        k->ctx[1] = (uint64_t)(uintptr_t)k->owner_info;
        const uint64_t ctx = (uint64_t)(uintptr_t)k->ctx;
        memcpy(k->node + 8, &ctx, 8);
    }
    ((void (*)(uint8_t *))(uintptr_t)AT(host, k->c->run))(k->node);
    uint32_t status = 0;
    memcpy(&status, k->node + STATUS, 4);
    return !(status & FAILED);
}

static const Cell *out_cell(const Call *k, const char *param) {
    const int i = find_param(k, param);
    return i >= 0 ? &k->cell[i] : NULL;
}

int call_get_int(const Call *k, const char *param, int *v) {
    const Cell *x = out_cell(k, param);
    if (x) {
        *v = param_of(k, find_param(k, param))->type == T_BOOL ? x->b : x->i;
    }
    return x != NULL;
}

int call_get_float(const Call *k, const char *param, float *v) {
    const Cell *x = out_cell(k, param);
    if (x) {
        *v = x->f;
    }
    return x != NULL;
}

int call_get_vec3(const Call *k, const char *param, float v[3]) {
    const Cell *x = out_cell(k, param);
    if (x) {
        memcpy(v, x->v, sizeof x->v);
    }
    return x != NULL;
}

/* "Param=value ..." into the cells: 1, or 0 with why */
static int set_args(Call *k, const char *args, char *out, size_t n) {
    char copy[1024];
    snprintf(copy, sizeof copy, "%s", args ? args : "");
    for (char *save = NULL, *w = strtok_r(copy, " ", &save); w; w = strtok_r(NULL, " ", &save)) {
        char *eq = strchr(w, '=');
        if (eq) {
            *eq = 0;
        }
        const int i = eq ? find_param(k, w) : -1;
        if (i < 0 || !cell_from_text(k, i, eq + 1)) {
            snprintf(out, n, "%s: %s is not one of its parameters (or not its type)", k->c->name, w);
            return 0;
        }
    }
    return 1;
}

static void cell_text(const Call *k, int i, char *out, size_t n) {
    const Cell *x = &k->cell[i];
    switch (param_of(k, i)->type) {
        case T_BOOL:
            snprintf(out, n, "%d", x->b);
            break;
        case T_INT:
            snprintf(out, n, "%d", x->i);
            break;
        case T_FLOAT:
            snprintf(out, n, "%g", (double)x->f);
            break;
        case T_VEC3:
            snprintf(out, n, "%g,%g,%g", (double)x->v[0], (double)x->v[1], (double)x->v[2]);
            break;
        case T_PTR:
            snprintf(out, n, "%#llx", (unsigned long long)x->p);
            break;
        default:
            snprintf(out, n, "(%s)", param_of(k, i)->type == T_STRING ? "string" : "unknown");
            break;
    }
}

/* a run's state and outputs as lines */
static void outputs_text(const Call *k, int ok, char *out, size_t n) {
    uint32_t status = 0;
    memcpy(&status, k->node + STATUS, 4);
    size_t at = (size_t)snprintf(out, n, "%s: %s (status %#x)\n", k->c->name, ok ? "ran" : "failed", status);
    for (int i = 0; i < k->c->n && at < n; i++) {
        if (param_of(k, i)->dir == D_OUT) {
            char v[96];
            cell_text(k, i, v, sizeof v);
            at += (size_t)snprintf(out + at, n - at, "%s = %s\n", param_of(k, i)->name, v);
        }
    }
}

/* why a class is not run here (NULL: it is) */
static const char *refusal(const Class *c, int force) {
    if (strcmp(c->kind, "Execute") == 0) {
        return "an Execute node (the game runs those each frame): not run standalone";
    }
    if (!c->plain && !force) {
        return "it has member objects its constructor makes (not built by hand; force: run it anyway, at a risk)";
    }
    if (!c->typed && !force) {
        return "a parameter of a type not known (force: run it anyway)";
    }
    return NULL;
}

int node_run_text(const char *name, const char *args, uint64_t owner, char *out, size_t n, int force) {
    const Class *c = find_class(name ? name : "");
    const char *why = c ? refusal(c, force) : NULL;
    if (!c || why) {
        snprintf(out, n, "%s: %s", name ? name : "(null)", c ? why : "no such node (tools/hb nodes <regex>)");
        return 0;
    }
    Call *k = call_begin(name);
    if (!k || !set_args(k, args, out, n)) {
        call_end(k);
        return 0;
    }
    const int ok = call_run(k, owner);
    outputs_text(k, ok, out, n);
    call_end(k);
    return ok;
}

static size_t class_text(const Class *c, char *out, size_t n) {
    size_t at = (size_t)snprintf(
        out,
        n,
        "%s %s%s%s%s\n",
        c->name,
        c->kind,
        c->context ? ", reads its owner" : "",
        c->typed ? "" : ", a type not known",
        c->plain ? "" : ", member objects"
    );
    for (int i = 0; i < c->n && at < n; i++) {
        const Param *p = &params[c->first + i];
        at += (size_t)snprintf(
            out + at,
            n - at,
            "  %s %s %s%s%s\n",
            p->name,
            p->type < T_UNKNOWN ? TYPES[p->type] : "?",
            p->dir < D_UNKNOWN ? DIRS[p->dir] : "?",
            p->def[0] ? " = " : "",
            p->def
        );
    }
    return at;
}

int nodes_list(const char *regex, char *out, size_t n) {
    regex_t rx;
    out[0] = 0;
    if (regcomp(&rx, regex && *regex ? regex : ".", REG_EXTENDED | REG_NOSUB) != 0) {
        snprintf(out, n, "not an extended regex: %s", regex);
        return -1;
    }
    size_t at = 0;
    int count = 0;
    for (int i = 0; i < nclasses && at < n; i++) {
        if (regexec(&rx, classes[i].name, 0, NULL, 0) == 0) {
            at += class_text(&classes[i], out + at, n - at);
            count++;
        }
    }
    regfree(&rx);
    return count;
}
