/* The host's building blocks a mod installs with: only while it installs (the lock held; on the start thread for the
   start versions at the game's start, else the command thread). */

#include "loader/internal.h"

/* ---- the host's building blocks: only while a mod installs ---- */
/* a switch beside the library's mods (scripts' game.switch): its row in the panel, its parent at the commit */
uint32_t *h_add_switch(const char *key, const char *title) {
    if (!installing("add_switch") || !key || !*key || strlen(key) >= 40 || !title) {
        return &sw_none;
    }
    for (int k = 0; k < staging->nsw; k++) {
        if (strcmp(staging->sw_keys[k], key) == 0) {
            return h_sw(key);
        }
    }
    if (staging->nsw == 8) {
        say("add_switch %s: 8 switches a library at most", key);
        return &sw_none;
    }
    snprintf(staging->sw_keys[staging->nsw], sizeof staging->sw_keys[0], "%s", key);
    snprintf(staging->sw_titles[staging->nsw++], sizeof staging->sw_titles[0], "%s", title);
    return h_sw(key);
}

int installing(const char *what) {
    if (staging) {
        return 1;
    }
    say("%s outside an install: ignored", what);
    return 0;
}

uint32_t h_word(uint64_t off) {
    return off + 4 <= VIEW ? word(off) : 0;
}

int h_expect(uint64_t off, uint32_t want) {
    if (!installing("expect") || off % 4 || off + 4 > VIEW) {
        return 0;
    }
    const char *o = owner_of(off, 4);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)off, o);
        return 0;
    }
    const uint32_t w = original_word(off);
    if (w == want) {
        return 1;
    }
    say("main+%#llx is %08x, not 1.4.3's %08x", (unsigned long long)off, w, want);
    return 0;
}

static int stage_patch(uint64_t off, const void *bytes, size_t n) {
    if (!installing("patch")) {
        return 0;
    }
    if (!off || (n != 4 && n != 8) || off % n || off + n > VIEW) { /* 0: sym's "not found" */
        say("main+%#llx: a patch must be 4 or 8 bytes, aligned", (unsigned long long)off);
        conflict = 1;
        return 0;
    }
    const char *o = owner_of(off, n);
    if (o) {
        say("main+%#llx: %s's site", (unsigned long long)off, o);
        conflict = 1;
        return 0;
    }
    for (int i = 0; i < nhook_sites + nrepl_sites; i++) {
        const int in = i < nhook_sites ? hook_sites[i].patched : repl_sites[i - nhook_sites].patched;
        const uint64_t at = i < nhook_sites ? hook_sites[i].site : repl_sites[i - nhook_sites].func;
        if (in && overlaps(off, n, at, 4)) {
            say("main+%#llx: a hooked site (hook, prefix, postfix or replace it instead)", (unsigned long long)off);
            conflict = 1;
            return 0;
        }
    }
    if (staging->npatch == PATCHES) {
        say("too many patches");
        conflict = 1;
        return 0;
    }
    Patch *p = &staging->patches[staging->npatch++];
    p->off = off;
    p->n = n;
    p->mod = staging_mod;
    memcpy(p->bytes, bytes, n);
    return 1;
}

void h_patch(uint64_t off, const void *bytes, size_t n) {
    stage_patch(off, bytes, n);
}

/* a branch from main+site to `to`, when it reaches */
int h_jump(uint64_t site, uint64_t to) {
    const int64_t d = (int64_t)(to - ((uint64_t)(uintptr_t)main_base + site));
    if (d < -(1LL << 27) || d >= (1LL << 27)) {
        say("main+%#llx: %#llx out of a branch's reach", (unsigned long long)site, (unsigned long long)to);
        conflict = 1;
        return 0;
    }
    const uint32_t b = a64_b((uint64_t)(uintptr_t)main_base + site, to);
    return stage_patch(site, &b, 4);
}
