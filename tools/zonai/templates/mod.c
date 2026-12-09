/* {{name}}: what it does, in a sentence or two: the game's places it patches and what it changes there.
   zn.py new mod wrote this. make builds it (build/mods/{{name}}.dylib); make reload swaps it into the running game.
   docs/c/getting-started.md walks through it; docs/c/patching.md has hooks, sites and registers. */
#include <zonai/game.h>

#include <stdatomic.h>
#include <string.h>

static const uint32_t *on;      /* the switch "{{name}}" (the Zonai Hook panel, zonai-mods.txt) */
static _Atomic uint64_t frames; /* frames seen while on */

/* the game's main thread, once a frame */
static void frame(void) {
    if (*on) {
        atomic_fetch_add(&frames, 1);
    }
}

/* a line of the command file (<data>/zonai/commands.txt) the loader did not take: "{{name}}" logs the count */
static void command(const char *line) {
    if (strcmp(line, "{{name}}") == 0) {
        ZN_LOG("%llu frames while on", (unsigned long long)atomic_load(&frames));
    }
}

/* Patching the game: name the places (data/names.txt) and list the sites, then return ZN_SITES(SITES):
     static void after_add(ZNContext *c) { ZN_LOG("added %llu", (unsigned long long)c->x[1]); }
     static const ZNSite SITES[] = {ZN_AFTER("pouch_add", after_add)}; */

ZN_MOD({{name}}, 90, "{{name}}", "{{title}}", "{{title}}", NULL) {
    on = h->sw("{{name}}");
    h->on_frame(frame);
    h->on_command(command);
    return 1;
}
