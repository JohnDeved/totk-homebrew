/* The node invoker: the game's script nodes run by name, standalone. The schema (tools/gen/nodes.py's nodes.txt) gives
   each class's vtable, size, slots and parameters (name, type, direction, offset, default, enum). A node is built as
   the game's factory does (the vtable, +0x1e = 0xff), each parameter's slot pointing at a cell of its own (the node
   reads
   *(T *)(slot & ~3); outputs are written there); its slots get a CalcArg {ctx *, step rate, delta time} as the game's
   root gives them. An owner actor is given as the game's context: node+8 -> instance, instance+8 -> owner info, owner
   info+0x1f8 -> the actor (verified with OneShotModelSetVisible on the player). Query and OneShot nodes run once (slot
   34, on this thread: the game's main one); Execute nodes over frames (start: enter, slot 25; each frame: update, slot
   26, and the result, slot 15; leave, slot 27, when done or stopped), as the game's AI drives them. The result: status
   bits 31..30, 1 busy, 2 success, 3 failure. */
#include "nodes_int.h"

#include <regex.h>
#include <stdlib.h>
#include <string.h>

enum {
    CLASSES = 8192, /* 6,224 in 1.4.3 */
    PARAMS = 32768,
    NODE_BYTES = 0x400, /* a class's size when the schema has none */
    VPTR_FLAG = 0x1e,   /* the factory's 0xff */
    STATUS = 0x18,      /* the node's state word: its result in bits 31..30, bit 1 updated */
    RESULT_SHIFT = 30,
    RESULT_BUSY = 1,
    RESULT_SUCCESS = 2,
    RESULT_FAILURE = 3,
    ENTER_KEEP = 0x3ffffff4, /* the game's enter clears these */
    UPDATED = 2,
    RUNNING = 32,               /* Execute and Hold nodes running at once */
    MOST_FRAMES = 100 * 60 * 5, /* one stops after this many frames (5 minutes here) */
    BOUND = 1,                  /* an output slot's tag: written (a pointer output is only written when it is set) */
    OWNER_ACTOR = 0x1f8 / 8,    /* in the owner info, as words */
};

static Class *classes;
static Param *params;
static int nclasses, nparams;
static int *by_call; /* the classes' indices sorted by call */

static const char *const KINDS[] = {"Query", "OneShot", "Execute", "Trigger", "Hold", "Operate"};
static const uint8_t MODES[] = {M_RUN, M_RUN, M_FRAMES, M_TRIGGER, M_HELD, M_NEVER, M_NEVER};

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

/* "N <name> <kind> <vtable> <run> <context> <plain> [<size> <enter> <update> <leave> <result> <listens> <deep>
   [<call>]]" */
static int class_line(const char *line) {
    Class *c = &classes[nclasses];
    char f[11][24];
    if (nclasses == CLASSES) {
        return 0;
    }
    c->call[0] = 0;
    const int got = sscanf(
        line,
        "N %79s %11s %23s %23s %23s %23s %23s %23s %23s %23s %23s %23s %23s %95s",
        c->name,
        c->kind,
        f[0],
        f[1],
        f[2],
        f[3],
        f[4],
        f[5],
        f[6],
        f[7],
        f[8],
        f[9],
        f[10],
        c->call
    );
    if (got < 6) {
        return 0;
    }
    if (strcmp(c->call, "-") == 0) {
        c->call[0] = 0;
    }
    c->mode = MODES[word_index(c->kind, KINDS, sizeof KINDS / sizeof KINDS[0])];
    c->size = c->enter = c->update = c->leave = c->result = 0;
    c->vtable = strtoull(f[0], NULL, 16);
    c->run = strtoull(f[1], NULL, 16);
    c->context = f[2][0] == '1';
    c->plain = f[3][0] == '1';
    uint64_t *const slots[] = {&c->size, &c->enter, &c->update, &c->leave, &c->result};
    for (int i = 0; i < 5 && 4 + i < got - 2; i++) {
        *slots[i] = strtoull(f[4 + i], NULL, 16);
    }
    c->listens = got > 11 && f[9][0] == '1';
    c->deep = got > 12 && f[10][0] == '1';
    c->first = nparams;
    c->n = 0;
    c->typed = 1;
    nclasses++;
    return 1;
}

/* "P <name> <type> <dir> <offset> [<default>] [enum=<Name>]" (to the last class) */
static int param_line(const char *line) {
    if (!nclasses || nparams == PARAMS || classes[nclasses - 1].n == CELLS) {
        return 0;
    }
    Param *p = &params[nparams];
    char type[24];
    char dir[12];
    char off[16];
    char extra[2][56] = {"", ""};
    p->def[0] = p->en[0] = 0;
    if (sscanf(line, "P %47s %23s %11s %15s %55s %55s", p->name, type, dir, off, extra[0], extra[1]) < 4) {
        return 0;
    }
    for (int i = 0; i < 2; i++) {
        if (strncmp(extra[i], "enum=", 5) == 0) {
            snprintf(p->en, sizeof p->en, "%s", extra[i] + 5);
        } else if (extra[i][0]) {
            snprintf(p->def, sizeof p->def, "%s", extra[i]);
        }
    }
    p->type = (uint8_t)word_index(type, TYPES, T_UNKNOWN);
    p->dir = (uint8_t)word_index(dir, DIRS, D_UNKNOWN);
    p->off = (uint16_t)strtoul(off, NULL, 16);
    Class *c = &classes[nclasses - 1];
    c->typed &= p->type != T_UNKNOWN && p->dir != D_UNKNOWN && p->off + 8 <= (c->size ? c->size : NODE_BYTES);
    c->n++;
    nparams++;
    return 1;
}

static void index_calls(void);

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
    int dropped = 0;
    while (classes && params && fgets(line, sizeof line, f)) {
        if (line[0] == 'N') {
            dropped += !class_line(line);
        } else if (line[0] == 'P' && !param_line(line)) {
            dropped += nparams == PARAMS;
        }
    }
    (void)fclose(f);
    if (dropped) {
        ZN_LOG("nodes: %d lines of %s left out (%d classes, %d parameters at most)", dropped, path, CLASSES, PARAMS);
    }
    index_calls();
    return nclasses;
}

static int by_name(const void *key, const void *c) {
    return strcmp(key, ((const Class *)c)->name);
}

static int call_order(const void *a, const void *b) {
    return strcmp(classes[*(const int *)a].call, classes[*(const int *)b].call);
}

static int by_call_key(const void *key, const void *i) {
    return strcmp(key, classes[*(const int *)i].call);
}

/* by_call: the classes sorted by their calls, for a lookup by call (query.GetPlayerPos) */
static void index_calls(void) {
    free(by_call);
    by_call = classes ? calloc((size_t)nclasses + 1, sizeof *by_call) : NULL;
    for (int i = 0; by_call && i < nclasses; i++) {
        by_call[i] = i;
    }
    if (by_call) {
        qsort(by_call, (size_t)nclasses, sizeof *by_call, call_order);
    }
}

/* a class by its name (QueryGetPlayerPos) or its call (query.GetPlayerPos) */
const Class *find_class(const char *name) {
    if (!classes) {
        return NULL;
    }
    if (strchr(name, '.')) {
        const int *i = by_call ? bsearch(name, by_call, (size_t)nclasses, sizeof *by_call, by_call_key) : NULL;
        return i ? &classes[*i] : NULL;
    }
    return bsearch(name, classes, (size_t)nclasses, sizeof *classes, by_name);
}

int find_param(const Call *k, const char *name) {
    for (int i = 0; i < k->c->n; i++) {
        if (strcmp(params[k->c->first + i].name, name) == 0) {
            return i;
        }
    }
    return -1;
}

const Param *param_of(const Call *k, int i) {
    return &params[k->c->first + i];
}

const Param *class_param(const Class *c, int i) {
    return &params[c->first + i];
}

/* a cell set from text, as its type reads it: 1, or 0 when it does not */
int cell_from_text(Call *k, int i, const char *v) {
    Cell *x = &k->cell[i];
    char *end = NULL;
    switch (param_of(k, i)->type) {
        case T_BOOL:
            x->b = strcmp(v, "1") == 0 || strcmp(v, "true") == 0;
            return x->b || strcmp(v, "0") == 0 || strcmp(v, "false") == 0;
        case T_INT:
            if (param_of(k, i)->en[0]) { /* an enum: a member's name, or its value */
                int e = 0;
                const int ok = enum_arg(param_of(k, i)->en, v, &e);
                x->i = e;
                return ok;
            }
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
            return zn_vec3_text(v, x->v);
        case T_PTR:
            x->p = strtoull(v, &end, 16);
            return end != v && !*end;
        default:
            return 0;
    }
}

Call *call_begin(const char *name) {
    const Class *c = find_class(name);
    const size_t bytes = c && c->size > NODE_BYTES ? (size_t)c->size : NODE_BYTES;
    Call *k = c ? calloc(1, sizeof *k + bytes + 16) : NULL;
    if (!k) {
        return NULL;
    }
    k->c = c;
    k->node = (uint8_t *)(((uintptr_t)(k + 1) + 15) & ~(uintptr_t)15);
    k->arg.ctx = (uint64_t)(uintptr_t)k->calc_ctx;
    k->arg.step = 1.0F;
    k->arg.dt = 1.0F / 30.0F;
    k->arg.flag = 1;
    const uint64_t vt = (uint64_t)(uintptr_t)zn_host->main + c->vtable;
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

int call_set_string(Call *k, const char *param, const char *v) {
    const int i = find_param(k, param);
    return i >= 0 && param_of(k, i)->type == T_STRING && cell_from_text(k, i, v);
}

static void own(Call *k, uint64_t owner) {
    if (owner) {
        k->owner_info[OWNER_ACTOR] = owner;
        k->ctx[1] = (uint64_t)(uintptr_t)k->owner_info;
        const uint64_t ctx = (uint64_t)(uintptr_t)k->ctx;
        memcpy(k->node + 8, &ctx, 8);
    }
}

static uint32_t status_of(const Call *k) {
    uint32_t status = 0;
    memcpy(&status, k->node + STATUS, 4);
    return status;
}

/* slot fn of the node, (node, CalcArg *) */
static void slot_call(Call *k, uint64_t fn) {
    if (fn) {
        ZN_FN(void (*)(uint8_t *, CalcArg *), fn)(k->node, &k->arg);
    }
}

/* a Trigger once: entered with IsDrive down, updated with it up (the base runs its work, slot 35), left */
static int trigger_run(Call *k, uint64_t owner) {
    const int drive = find_param(k, "IsDrive");
    if (drive < 0) {
        return 0;
    }
    own(k, owner);
    k->cell[drive].b = 0;
    slot_call(k, k->c->enter);
    k->cell[drive].b = 1;
    slot_call(k, k->c->update);
    slot_call(k, k->c->leave);
    return 1;
}

int call_run(Call *k, uint64_t owner) {
    if (k->c->mode == M_TRIGGER) {
        return trigger_run(k, owner);
    }
    if (!k->c->run) {
        return 0;
    }
    own(k, owner);
    slot_call(k, k->c->run);
    return status_of(k) >> RESULT_SHIFT != RESULT_FAILURE;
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

int call_get_vec3(const Call *k, const char *param, float v[3]) {
    const Cell *x = out_cell(k, param);
    if (x) {
        memcpy(v, x->v, sizeof x->v);
    }
    return x != NULL;
}

/* why an argument is not taken (i: its parameter, -1 none) */
static void bad_arg(const Call *k, int i, const char *w, char *out, size_t n) {
    const char *en = i >= 0 ? param_of(k, i)->en : "";
    const char *why = en[0] ? "takes a member of " : "takes another type";
    snprintf(out, n, "%s: %s %s%s", k->c->name, w, i < 0 ? "is not one of its parameters" : why, en);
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
            bad_arg(k, i, w, out, n);
            return 0;
        }
    }
    return 1;
}

/* a string cell's text: where its pointer leads (an input's own copy, or the text an output points at in the game),
   read fault-safe into n bytes: 1 when there is text, 0 for none or a pointer that leads nowhere */
int cell_string(const Cell *x, char *out, size_t n) {
    const uint64_t at = (uint64_t)(uintptr_t)x->s;
    size_t i = 0;
    for (; at && i + 1 < n; i++) {
        if (!zn_host->read(at + i, &out[i], 1)) {
            break;
        }
        if (!out[i]) {
            return 1;
        }
    }
    out[i] = 0;
    return i > 0;
}

static void string_text(const Cell *x, char *out, size_t n) {
    if (!cell_string(x, out, n)) {
        snprintf(out, n, "(none)");
    }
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
        case T_STRING:
            string_text(x, out, n);
            break;
        default:
            snprintf(out, n, "(unknown)");
            break;
    }
}

/* the outputs as "Param = value" lines after a first line (head) */
static void outputs_text(const Call *k, const char *head, char *out, size_t n) {
    size_t at = (size_t)snprintf(out, n, "%s (status %#x)\n", head, status_of(k));
    for (int i = 0; i < k->c->n && at < n; i++) {
        if (param_of(k, i)->dir == D_OUT) {
            char v[96];
            cell_text(k, i, v, sizeof v);
            at += (size_t)snprintf(out + at, n - at, "%s = %s\n", param_of(k, i)->name, v);
        }
    }
}

/* why a class is not run here (NULL: it is); over frames: an Execute node's */
/* classes that pass every rule below and still crash the game when run standalone (checked live; tools/gen/gamedocs.py
   reads this list for the reference and the typings): the weather one a few seconds after its run, in the game's own
   frame; the player's position one in its run (a sequence node: it wants the event system around it) */
static const char *const CRASHES[] = {"OneShotWmSetWeatherForFlowchart", "SeqOneShotSetPlayerPos"};

static int crashes(const Class *c) {
    for (size_t i = 0; i < sizeof CRASHES / sizeof CRASHES[0]; i++) {
        if (strcmp(c->name, CRASHES[i]) == 0) {
            return 1;
        }
    }
    return 0;
}

/* why a class's build keeps the invoker from running it (force: run it anyway), NULL when it does not */
static const char *built_refusal(const Class *c) {
    if (crashes(c)) {
        return "it crashes the game run by itself (checked live; force: run it anyway)";
    }
    if (c->deep || c->listens) {
        return "it reads its AI instance's own fields or links listeners into its owner (not in the invoker's context)";
    }
    if (!c->plain) {
        return "it has member objects its constructor makes (not built by hand; force: run it anyway, at a risk)";
    }
    return c->typed ? NULL : "a parameter of a type not known (force: run it anyway)";
}

static int has_param(const Class *c, const char *name) {
    for (int i = 0; i < c->n; i++) {
        if (strcmp(class_param(c, i)->name, name) == 0) {
            return 1;
        }
    }
    return 0;
}

/* why a class does not run that way (once, or over frames), its kind's rules; NULL when it does */
static const char *mode_refusal(const Class *c, int frames) {
    switch (c->mode) {
        case M_NEVER:
            return "a logic graph's operator (a script's own arithmetic does it)";
        case M_HELD:
            return frames ? NULL : "a Hold node (held over frames till stopped: node.start)";
        case M_TRIGGER:
            if (frames) {
                return "a Trigger node (it runs once: node.run)";
            }
            return has_param(c, "IsDrive") ? NULL : "a Trigger node without its IsDrive input";
        default:
            return !frames && !c->run ? "an Execute node (no one run: node.start runs it over frames)" : NULL;
    }
}

const char *refusal(const Class *c, int frames, int force) {
    const char *why = mode_refusal(c, frames);
    if (why) {
        return why;
    }
    if (frames && (!c->enter || !c->update || !c->leave || !c->result)) {
        return "no enter, update, leave or result slot in the schema";
    }
    return force ? NULL : built_refusal(c);
}

int node_run_text(const char *name, const char *args, uint64_t owner, char *out, size_t n, int force) {
    const Class *c = find_class(name ? name : "");
    const char *why = c ? refusal(c, 0, force) : NULL;
    if (!c || why) {
        snprintf(out, n, "%s: %s", name ? name : "(null)", c ? why : "no such node (tools/zn nodes <regex>)");
        return 0;
    }
    Call *k = call_begin(name);
    if (!k || !set_args(k, args, out, n)) {
        call_end(k);
        return 0;
    }
    const int ok = call_run(k, owner);
    char head[128];
    snprintf(head, sizeof head, "%s: %s", k->c->name, ok ? "ran" : "failed");
    outputs_text(k, head, out, n);
    call_end(k);
    return ok;
}

/* ---- Execute nodes over frames (the game's main thread: start, state, stop and each frame's update) ---- */
typedef struct {
    Call *k;
    int id, frames, result, done; /* done: 1 finished, 2 stopped, 3 its owner gone, 4 too long */
    uint64_t owner;
    char owner_name[SDK_NAME];
    char why[160]; /* a refused one's */
} Running;

static Running running[RUNNING];
static int last_id;

static const char *const RESULTS[] = {"none", "busy", "success", "failure"};
static const char *const ENDS[] = {"", "done", "stopped", "its owner gone", "too long"};

/* a free place: an empty one, or the oldest finished (NULL: all run) */
static Running *place(void) {
    Running *oldest = NULL;
    for (int i = 0; i < RUNNING; i++) {
        Running *r = &running[i];
        if (!r->id) {
            return r;
        }
        if (r->done && (!oldest || r->id < oldest->id)) {
            oldest = r;
        }
    }
    if (oldest) {
        call_end(oldest->k);
        memset(oldest, 0, sizeof *oldest);
    }
    return oldest;
}

static Running *running_of(int id) {
    for (int i = 0; id > 0 && i < RUNNING; i++) {
        if (running[i].id == id) {
            return &running[i];
        }
    }
    return NULL;
}

/* leave (slot 27) once, its end noted */
static void finish(Running *r, int end) {
    if (!r->done) {
        slot_call(r->k, r->k->c->leave);
        r->done = end;
    }
}

/* the owner still the one it was (the player, or the actor of that name) */
static int owner_here(const Running *r) {
    return !r->owner || sdk_actor_find(r->owner_name) == r->owner;
}

/* a built Execute node started (it is the running list's from here): its id; refused (why in r): its id too */
int start_call(Call *k, uint64_t owner) {
    Running *r = place();
    if (!r) {
        call_end(k);
        return 0;
    }
    r->id = ++last_id;
    r->k = k;
    r->owner = owner;
    if (owner) {
        (void)sdk_actor_name(owner, r->owner_name);
    }
    own(k, owner);
    uint32_t status = status_of(k) & ENTER_KEEP;
    memcpy(k->node + STATUS, &status, 4);
    slot_call(k, k->c->enter);
    return r->id;
}

int node_start(const char *name, const char *args, uint64_t owner, int force) {
    const Class *c = find_class(name ? name : "");
    const char *why = c ? refusal(c, 1, force) : "no such node (tools/zn nodes <regex>)";
    Call *k = why ? NULL : call_begin(name);
    char bad[96] = "";
    if (why || !k || !set_args(k, args, bad, sizeof bad)) {
        Running *r = place();
        call_end(k);
        if (!r) {
            return 0;
        }
        r->id = ++last_id;
        snprintf(r->why, sizeof r->why, "%s: %s", name ? name : "(null)", why ? why : bad);
        r->done = 2;
        return r->id;
    }
    return start_call(k, owner);
}

void nodes_frame(void) {
    for (int i = 0; i < RUNNING; i++) {
        Running *r = &running[i];
        if (!r->id || r->done || !r->k) {
            continue;
        }
        if (!owner_here(r)) {
            r->done = 3; /* not left: its owner is gone */
            continue;
        }
        slot_call(r->k, r->k->c->update);
        r->frames++;
        if (r->k->c->mode == M_HELD) {
            continue; /* held till stopped: no result of its own */
        }
        const uint32_t result = ZN_FN(uint32_t (*)(uint8_t *), r->k->c->result)(r->k->node) & 3U;
        const uint32_t status = (status_of(r->k) & ((1U << RESULT_SHIFT) - 1)) | (result << RESULT_SHIFT) | UPDATED;
        memcpy(r->k->node + STATUS, &status, 4);
        r->result = (int)result;
        if (result == RESULT_SUCCESS || result == RESULT_FAILURE) {
            finish(r, 1);
        } else if (r->frames >= MOST_FRAMES) {
            finish(r, 4);
        }
    }
}

/* how a started node runs now: its end, held, or its result */
static const char *state_word(const Running *r) {
    if (r->done && r->done != 1) {
        return ENDS[r->done];
    }
    return r->k->c->mode == M_HELD ? "held" : RESULTS[r->result & 3];
}

int node_state(int id, char *out, size_t n) {
    const Running *r = running_of(id);
    if (!r) {
        snprintf(out, n, "no node %d running or kept", id);
        return 0;
    }
    if (!r->k) {
        snprintf(out, n, "refused: %s\n", r->why);
        return 1;
    }
    char head[192];
    snprintf(
        head,
        sizeof head,
        "%s: %s%s%s after %d frames",
        r->k->c->name,
        state_word(r),
        r->done == 1 ? ", " : "",
        r->done == 1 ? ENDS[1] : "",
        r->frames
    );
    outputs_text(r->k, head, out, n);
    return 1;
}

int node_stop(int id) {
    Running *r = running_of(id);
    if (!r) {
        return 0;
    }
    if (r->k && r->done != 3) {
        finish(r, 2);
    }
    call_end(r->k);
    memset(r, 0, sizeof *r);
    return 1;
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
