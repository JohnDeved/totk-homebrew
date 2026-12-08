/* Between sdk.dylib's files: the host, the node invoker (nodes.c), the natives (natives.c), the socket (sdk.c). */
#pragma once
#include "sdk.h"

extern const HBHost *host;

/* ---- natives.c: the natives as sdk_<area>_<name> ---- */
#define NATIVE(area, name, ret, params, sig, doc) \
    ret sdk_##area##_##name params; /* NOLINT(bugprone-macro-parentheses) */
#include "natives.def"
#undef NATIVE
void natives_init(const HBHost *h); /* the game's places the natives use, by name */

/* ---- store.c ---- */
int store_init(const HBHost *h);                   /* its memory (kept across reloads) */
void store_save_file(const char *path, int write); /* the game opened a save file */

/* ---- nodes.c ---- */
/* the schema (<data>/homebrew/nodes.txt, tools/nodes.py): the classes read, or -1 */
int nodes_load(const char *path);
/* a node by name run now (the game's main thread): args "Param=value ...", owner the actor (0 none); its outputs as
   "Param = value" lines into out (why not, when 0) */
int node_run_text(const char *name, const char *args, uint64_t owner, char *out, size_t n, int force);
/* the classes matching an extended regex, with their parameters, into out: how many */
int nodes_list(const char *regex, char *out, size_t n);

typedef struct Call Call;
/* a typed run: begin (0: no such node), set inputs, run, read outputs (each 0 when the name is not one of its) */
Call *call_begin(const char *name);
int call_set_int(Call *k, const char *param, int v);
int call_set_float(Call *k, const char *param, float v);
int call_set_string(Call *k, const char *param, const char *v);
int call_run(Call *k, uint64_t owner); /* 1 when it ran and did not report a failure */
int call_get_int(const Call *k, const char *param, int *v);
int call_get_float(const Call *k, const char *param, float *v);
int call_get_vec3(const Call *k, const char *param, float v[3]);
void call_end(Call *k);
