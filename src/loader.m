/* The loader: injected at start, never reloaded. It finds main, keeps the veneer space, the patch table (each offset's
   original bytes) and the named switches, and holds the stable dispatchers (the game's GetNpadStates imports, upstream's
   runtime_prompt_draw, the DualSense trigger calls, a key monitor, a 120 Hz tick) that call the current generation's
   handlers. The mods module is loaded as generation 1 at start and again on "reload <path>" (the command file): a
   fresh copy, staged, then committed as a diff (new words over old, the sites no longer patched get their originals
   back) and the handlers swapped. A reload that would drop a mod now in, or that fails to load, is refused. */
#import <AppKit/AppKit.h>
#import <GameController/GameController.h>
#import <objc/runtime.h>
#include "hb.h"
#include <dlfcn.h>
#include <libkern/OSCacheControl.h>
#include <mach-o/getsect.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/stat.h>
#include <unistd.h>

typedef struct { void (*fn)(HBContext *); uint64_t back, next; } HBHookRecord;
int hb_hook_build(uint32_t out[20], uint64_t stub, uint64_t pc, uint32_t w, HBHookRecord *rec, const void *entry);
int hb_replace_build(uint32_t stub_out[4], uint32_t tramp_out[8], uint64_t tramp, uint64_t func, uint32_t w, const void *with);
extern void hb_hook_entry(void);

enum { MAX = 64, TEXT = 0x2bbc000, VIEW = 0x44f4000, ARENA = 0x40000, PAD = 0x2bb9c00, PAD_END = 0x2bba000, TAIL = 0x44f26c0, TAIL_END = 0x44f4000 - 1088 };
static char dir[1100], logpath[1200]; static FILE *logfile; static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static uint8_t *main_; static mach_vm_address_t view, arena, arena_view; static size_t room, lo, hi;   /* the staging generation's part: veneers from lo up, stubs from hi down */

/* ---- the log: stderr and <data>/homebrew/homebrew.log (TOTK_HOMEBREW_LOG) ---- */
static void say(const char *fmt, ...) {
    char line[1024]; va_list ap; va_start(ap, fmt); vsnprintf(line, sizeof line, fmt, ap); va_end(ap);
    fprintf(stderr, "[homebrew] %s\n", line);
    if (logfile) { time_t t = time(NULL); char ts[16]; strftime(ts, sizeof ts, "%H:%M:%S", localtime(&t)); fprintf(logfile, "%s %s\n", ts, line); fflush(logfile); }
}

/* ---- the switches: named slots (stable addresses for veneers), each 1 when it and its parent are on ---- */
static struct { char key[40]; int parent, want, used; } sw_[MAX]; static uint32_t sw_on[MAX];
static char settings[1200];
static int sw_index(const char *key) {
    for (int i = 0; i < MAX; i++) if (sw_[i].used && !strcmp(sw_[i].key, key)) return i;
    for (int i = 0; i < MAX; i++) if (!sw_[i].used) { snprintf(sw_[i].key, sizeof sw_[i].key, "%s", key); sw_[i].used = 1; sw_[i].want = 1; sw_[i].parent = -1; return i; }
    return MAX - 1;
}
static void sw_derive(void) {
    for (int pass = 0; pass < 3; pass++) for (int i = 0; i < MAX; i++)
        __atomic_store_n(&sw_on[i], (uint32_t)(sw_[i].used && sw_[i].want && (sw_[i].parent < 0 || sw_on[sw_[i].parent])), __ATOMIC_SEQ_CST);
}
static void sw_save(void) {
    char line[1024] = ""; FILE *f = fopen(settings, "w");
    for (int i = 0; i < MAX; i++) if (sw_[i].used && !sw_[i].want) { if (*line) strlcat(line, "+", sizeof line); strlcat(line, sw_[i].key, sizeof line); }
    if (f) { fprintf(f, "%s\n", *line ? line : "none"); fclose(f); }
}
static void sw_set(const char *key, int on) { const int i = sw_index(key); sw_[i].want = !!on; sw_derive(); sw_save(); say("%s %s", key, on ? "on" : "off"); }

/* ---- main, its writable view, the veneer space (from the bottom; hook stubs from the top) ---- */
static int region(mach_vm_address_t *a, mach_vm_size_t *size, vm_prot_t *prot) {
    vm_region_basic_info_data_64_t info; mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64; mach_port_t obj;
    if (mach_vm_region(mach_task_self(), a, size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj)) return 0;
    *prot = info.protection; return 1;
}
static uint32_t word(uint64_t off) { uint32_t w; memcpy(&w, main_ + off, 4); return w; }
static uint8_t *find_main(void) {   /* the executable region with 1.4.3's words at two of three patch sites */
    mach_vm_address_t a = 0; mach_vm_size_t size; vm_prot_t prot;
    for (; region(&a, &size, &prot); a += size) {
        const uint8_t *p = (const uint8_t *)(uintptr_t)a; uint32_t w[3];
        if (prot != (VM_PROT_READ | VM_PROT_EXECUTE) || size < TEXT) continue;
        memcpy(&w[0], p + 0x20fc7fc, 4); memcpy(&w[1], p + 0x2b5050, 4); memcpy(&w[2], p + 0x91a954, 4);
        if ((w[0] == 0x35000308u) + (w[1] == 0xbd46f400u) + (w[2] == 0x6db82bebu) >= 2) return (uint8_t *)(uintptr_t)a;
    }
    return NULL;
}
static mach_vm_address_t alias(mach_vm_address_t at, mach_vm_size_t size) {
    mach_vm_address_t v = 0; vm_prot_t cur, max;
    if (mach_vm_remap(mach_task_self(), &v, size, 0, VM_FLAGS_ANYWHERE, mach_task_self(), at, FALSE, &cur, &max, VM_INHERIT_NONE) ||
        mach_vm_protect(mach_task_self(), v, size, FALSE, VM_PROT_READ | VM_PROT_WRITE)) return 0;
    return v;
}
static int make_space(void) {   /* a free gap where every instruction of main's code is within a branch's reach, else main's zero padding */
    const uint64_t lo = (uint64_t)(uintptr_t)main_, reach = (1ull << 27) - 0x1000, first = lo + TEXT > reach ? lo + TEXT - reach : 0, last = lo + reach - ARENA;
    mach_vm_address_t a, gap = first; mach_vm_size_t size = 0; vm_prot_t prot;
    if (!(view = alias(lo, VIEW))) return 0;
    for (a = first;; gap = a = a + size) {
        const int more = region(&a, &size, &prot);
        mach_vm_address_t at = ((gap > first ? gap : first) + 0xffff) & ~(mach_vm_address_t)0xffff;
        if (at + ARENA <= (more ? a : last + ARENA) && at <= last && !mach_vm_allocate(mach_task_self(), &at, ARENA, VM_FLAGS_FIXED)) {
            mach_vm_protect(mach_task_self(), at, ARENA, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
            arena = at; arena_view = alias(at, ARENA); room = ARENA; return arena_view != 0;
        }
        if (!more || a > last) break;
    }
    /* else the longest zero run in the image's tail (after its file, before upstream's own block at the top) or the code's
       padding: upstream's patches are in before us, so their words are not zero */
    size_t best = 0, at0 = 0;
    for (size_t s = TAIL; s < TAIL_END; ) { size_t e = s; while (e < TAIL_END && !word(e)) e += 4; if (e - s > best) { best = e - s; at0 = s; } s = e + 4; }
    if (best < 1024) { at0 = PAD; best = 0; while (PAD + best < PAD_END && !word(PAD + best)) best += 4; }
    arena = lo + ((at0 + 15) & ~(size_t)15); arena_view = view + (arena - lo); room = (best - ((arena - lo) - at0)) & ~(size_t)15;
    return room >= 1024;
}
static uint64_t space_from(int from_top, size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (lo + bytes > hi) { say("no veneer space left (a restart gives it back)"); return 0; }
    if (from_top) hi -= bytes; else lo += bytes;
    return arena + (from_top ? hi : lo - bytes);
}
static void put(uint64_t at, const void *bytes, size_t n) { memcpy((void *)(uintptr_t)(arena_view + (at - arena)), bytes, n); sys_icache_invalidate((void *)(uintptr_t)at, n); }

/* ---- the patch table and the generations ---- */
typedef struct { uint64_t off; size_t n; uint8_t bytes[8]; } Patch;
static struct { uint64_t off; size_t n; uint8_t original[8]; int live; } table[256]; static int ntable;
typedef void (*PadFn)(int, int, HBNpad *); typedef void (*KeyFn)(int); typedef void (*TickFn)(const HBPad *, int);
typedef int (*PromptFn)(int, unsigned); typedef int (*SlopeFn)(void *, float, float, float, float, HBSlope); typedef void (*OffFn)(void *); typedef void (*CmdFn)(const char *);
typedef struct Gen {
    int n, half, nmods, in[MAX], npatch, npad, nkey, ntick, nprompt, nslope, noff, ncmd, bad; const HBMod *mods[MAX]; Patch patches[256];
    PadFn pad[16]; KeyFn key[16]; TickFn tick[16]; PromptFn prompt[16]; SlopeFn slope[16]; OffFn off[16]; CmdFn cmd[16];
} Gen;
static _Atomic(Gen *) active; static Gen *staging;
static void write_main(uint64_t off, const uint8_t *bytes, size_t n) {   /* whole as it lands */
    void *v = (uint8_t *)(uintptr_t)view + off; uint64_t x = 0; memcpy(&x, bytes, n);
    if (n == 8) __atomic_store_n((uint64_t *)v, x, __ATOMIC_SEQ_CST); else __atomic_store_n((uint32_t *)v, (uint32_t)x, __ATOMIC_SEQ_CST);
    sys_icache_invalidate(main_ + off, n);
}
static void commit(Gen *g) {
    for (int i = 0; i < ntable; i++) table[i].live = 0;
    for (int p = 0; p < g->npatch; p++) {
        int i = 0; while (i < ntable && table[i].off != g->patches[p].off) i++;
        if (i == ntable && ntable < 256) { table[i].off = g->patches[p].off; table[i].n = g->patches[p].n; memcpy(table[i].original, main_ + table[i].off, table[i].n); ntable++; }
        table[i].live = 1; write_main(g->patches[p].off, g->patches[p].bytes, g->patches[p].n);
    }
    for (int i = 0; i < ntable; i++) if (!table[i].live && memcmp(main_ + table[i].off, table[i].original, table[i].n)) { write_main(table[i].off, table[i].original, table[i].n); say("main+%#llx: the game's own again", (unsigned long long)table[i].off); }
    atomic_store(&active, g);
}

/* ---- the host's building blocks (staged into the generation being installed) ---- */
static int h_expect(uint64_t off, uint32_t want) {
    if (word(off) == want) return 1;
    for (int i = 0; i < ntable; i++) if (table[i].off == off && table[i].n == 4) { uint32_t o; memcpy(&o, table[i].original, 4); if (o == want) return 1; }   /* ours: fine */
    say("main+%#llx is %08x, not 1.4.3's %08x", (unsigned long long)off, word(off), want); return 0;
}
static uint64_t h_space(size_t bytes) { return space_from(0, bytes); }
static void h_patch(uint64_t off, const void *bytes, size_t n) {
    if (staging->npatch < 256 && (n == 4 || n == 8)) { Patch *p = &staging->patches[staging->npatch++]; p->off = off; p->n = n; memcpy(p->bytes, bytes, n); }
}
static int h_jump(uint64_t site, uint64_t to);
static uint32_t original_word(uint64_t off) { for (int i = 0; i < ntable; i++) if (table[i].off == off) { uint32_t o; memcpy(&o, table[i].original, 4); return o; } return word(off); }
static int h_hook(uint64_t site, void (*fn)(HBContext *)) {
    uint32_t out[20]; HBHookRecord *rec = calloc(1, sizeof *rec); const uint64_t stub = space_from(1, 80);
    if (!rec || !stub) return 0;
    rec->fn = fn;
    if (!hb_hook_build(out, stub, (uint64_t)(uintptr_t)main_ + site, original_word(site), rec, (const void *)hb_hook_entry)) { say("main+%#llx: its instruction cannot move", (unsigned long long)site); return 0; }
    put(stub, out, 80); return h_jump(site, stub);
}
static int h_jump(uint64_t site, uint64_t to) {   /* a branch from main+site to `to`, when it reaches */
    const int64_t d = (int64_t)(to - ((uint64_t)(uintptr_t)main_ + site));
    if (d < -(1ll << 27) || d >= (1ll << 27)) { say("main+%#llx: %#llx out of a branch's reach", (unsigned long long)site, (unsigned long long)to); return 0; }
    const uint32_t b = a64_b((uint64_t)(uintptr_t)main_ + site, to); h_patch(site, &b, 4); return 1;
}
static void *h_replace(uint64_t func, const void *with) {
    uint32_t stub_w[4], tramp_w[8]; const uint64_t stub = space_from(1, 16), tramp = space_from(1, 32);
    if (!stub || !tramp || !hb_replace_build(stub_w, tramp_w, tramp, (uint64_t)(uintptr_t)main_ + func, original_word(func), with)) return NULL;
    put(stub, stub_w, 16); put(tramp, tramp_w, 32);
    return h_jump(func, stub) ? (void *)(uintptr_t)tramp : NULL;
}
static struct { char key[48]; size_t size; void *p; } kept[MAX];
static void *h_keep(const char *key, size_t size) {
    for (int i = 0; i < MAX; i++) if (kept[i].p && !strcmp(kept[i].key, key) && kept[i].size == size) return kept[i].p;
    for (int i = 0; i < MAX; i++) if (!kept[i].p) { snprintf(kept[i].key, sizeof kept[i].key, "%s", key); kept[i].size = size; return kept[i].p = calloc(1, size); }
    return NULL;
}
static uint32_t *h_sw(const char *key) { return &sw_on[sw_index(key)]; }
static double h_value(const char *key, double fallback) {
    char path[1200], line[256], k[128]; double v; snprintf(path, sizeof path, "%s/homebrew-values.txt", dir);
    FILE *f = fopen(path, "r");
    while (f && fgets(line, sizeof line, f)) if (sscanf(line, " %127[^= ] = %lf", k, &v) == 2 && !strcmp(k, key)) { fallback = v; break; }
    if (f) fclose(f);
    return fallback;
}
static int h_read(uint64_t a, void *out, size_t n) { mach_vm_size_t got = 0; return !mach_vm_read_overwrite(mach_task_self(), a, n, (mach_vm_address_t)(uintptr_t)out, &got) && got == n; }
static void *h_upstream(const char *name) { return dlsym(RTLD_DEFAULT, name); }
static int (*game_input_fn)(void);
static int h_game_input(void) { return !game_input_fn || game_input_fn(); }
#define ON(name, field, type) static void h_##name(type fn) { if (staging->n##field < 16) staging->field[staging->n##field++] = fn; }
ON(on_pad, pad, PadFn) ON(on_key, key, KeyFn) ON(on_tick, tick, TickFn) ON(on_prompt, prompt, PromptFn) ON(on_slope, slope, SlopeFn) ON(on_off, off, OffFn) ON(on_cmd, cmd, CmdFn)
static uint32_t h_word(uint64_t off) { return word(off); }
static HBHost host;

/* ---- the reload note: a line over the game picture, as upstream's own screenshot note (shared/runtime/screenshot.h's
   screenshot_note: bottom centre, green, red when refused, fading after 3 s). A newer note replaces one still shown. ---- */
static void note(NSString *text, BOOL bad, int tries) {
    dispatch_async(dispatch_get_main_queue(), ^{
        static NSView *shown; NSWindow *w = nil; Class game = NSClassFromString(@"TOTKInputView");
        for (NSWindow *x in NSApp.windows) if (game && [x.contentView isKindOfClass:game]) w = x;
        if (!w || !w.visible) {   /* at start: the game window comes later */
            if (tries > 0) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ note(text, bad, tries - 1); });
            return;
        }
        [shown removeFromSuperview];
        NSTextField *line = [NSTextField labelWithString:text];
        line.font = [NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightMedium];
        line.lineBreakMode = bad ? NSLineBreakByWordWrapping : NSLineBreakByTruncatingMiddle; line.maximumNumberOfLines = bad ? 3 : 1;
        line.textColor = bad ? [NSColor colorWithCalibratedRed:1 green:0.45 blue:0.4 alpha:1] : [NSColor colorWithCalibratedRed:80 / 255.0 green:1 blue:120 / 255.0 alpha:1];
        NSView *content = w.contentView; const CGFloat room = fmax(160, content.bounds.size.width - 40);
        const NSSize want = [line sizeThatFits:NSMakeSize(bad ? room - 28 : CGFLOAT_MAX, CGFLOAT_MAX)];
        const CGFloat width = fmin(ceil(want.width) + 28, room), height = ceil(want.height) + 14;
        NSView *box = [[NSView alloc] initWithFrame:NSMakeRect(floor((content.bounds.size.width - width) / 2), 24, width, height)];
        box.wantsLayer = YES; box.autoresizingMask = NSViewMinXMargin | NSViewMaxXMargin | NSViewMaxYMargin;
        box.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0.04 alpha:0.78].CGColor; box.layer.cornerRadius = 8;
        box.layer.borderWidth = 1; box.layer.borderColor = [NSColor colorWithCalibratedWhite:1 alpha:0.14].CGColor;
        line.frame = NSMakeRect(14, 7, width - 28, ceil(want.height));
        [box addSubview:line]; [content addSubview:box positioned:NSWindowAbove relativeTo:nil]; shown = box;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
            [NSAnimationContext runAnimationGroup:^(NSAnimationContext *c) { c.duration = 0.4; box.animator.alphaValue = 0; } completionHandler:^{ [box removeFromSuperview]; }];
        });
    });
}

/* ---- loading a generation ---- */
static void menu_build(void);
static void load(const char *path) {
    static int gens; char copy[1300]; struct stat st;
    snprintf(copy, sizeof copy, "%s/gen/gen-%d.dylib", dir, ++gens);
    if (stat(path, &st)) { say("reload: no %s", path); note([NSString stringWithFormat:@"Homebrew reload failed: no %s", path], YES, 0); return; }
    NSError *e = nil; [NSFileManager.defaultManager removeItemAtPath:@(copy) error:nil];
    if (![NSFileManager.defaultManager copyItemAtPath:@(path) toPath:@(copy) error:&e]) { say("reload: no copy (%s)", e.localizedDescription.UTF8String); return; }
    void *lib = dlopen(copy, RTLD_NOW | RTLD_LOCAL); const HBMod *(*module)(int *) = lib ? dlsym(lib, "hb_module") : NULL;
    if (!module) { const char *why = lib ? "no hb_module" : dlerror(); say("reload refused: %s", why); note([NSString stringWithFormat:@"Homebrew reload failed: %s", why], YES, 0); return; }
    Gen *g = calloc(1, sizeof *g), *old = atomic_load(&active); int n = 0; const HBMod *m = module(&n);
    g->n = gens; g->nmods = n < MAX ? n : MAX;
    for (int i = 0; i < g->nmods; i++) g->mods[i] = &m[i];
    for (int i = 0; i < g->nmods; i++) for (int j = i + 1; j < g->nmods; j++) if (g->mods[j]->order < g->mods[i]->order) { const HBMod *t = g->mods[i]; g->mods[i] = g->mods[j]; g->mods[j] = t; }
    pthread_mutex_lock(&lock);
    staging = g;
    /* two halves of the veneer space: a generation writes into the one the active generation does not use (the one of the
       generation before it, unreached since); too little space for halves: one run, until a restart */
    const size_t half = (room / 2) & ~(size_t)15;
    if (room >= 4096) { g->half = old ? !old->half : 0; lo = (size_t)g->half * half; hi = lo + half; }
    else if (!old) { lo = 0; hi = room; }
    for (int i = 0; i < g->nmods; i++) {
        const int s = sw_index(g->mods[i]->key); sw_[s].parent = g->mods[i]->parent ? sw_index(g->mods[i]->parent) : -1;
    }
    sw_derive();
    NSMutableArray *lost = [NSMutableArray array], *added = [NSMutableArray array], *gone = [NSMutableArray array], *out = [NSMutableArray array];
    for (int i = 0; i < g->nmods; i++) {
        g->in[i] = g->mods[i]->install(&host);
        if (g->in[i]) say("%s in", g->mods[i]->key); else [out addObject:@(g->mods[i]->key)];
        int was = 0; for (int j = 0; old && j < old->nmods; j++) was |= !strcmp(old->mods[j]->key, g->mods[i]->key);
        for (int j = 0; old && !g->in[i] && j < old->nmods; j++) if (old->in[j] && !strcmp(old->mods[j]->key, g->mods[i]->key)) { g->bad = 1; [lost addObject:@(g->mods[i]->key)]; }
        if (old && !was) [added addObject:@(g->mods[i]->key)];
    }
    for (int j = 0; old && j < old->nmods; j++) {   /* a mod in now and gone from the new module: on purpose (its file removed) */
        int found = 0; for (int i = 0; i < g->nmods; i++) found |= !strcmp(old->mods[j]->key, g->mods[i]->key);
        if (!found && old->in[j]) { say("%s: not in the new module", old->mods[j]->key); [gone addObject:@(old->mods[j]->key)]; }
    }
    staging = NULL;
    if (g->bad) {
        pthread_mutex_unlock(&lock); say("generation %d refused: a mod in now would be out (the log above says why); generation %d stays", g->n, old ? old->n : 0);
        note([NSString stringWithFormat:@"Homebrew reload refused: %@ would be out · generation %d stays", [lost componentsJoinedByString:@", "], old ? old->n : 0], YES, 0);
        return;
    }
    commit(g);
    pthread_mutex_unlock(&lock);
    int in = 0, on = 0; for (int i = 0; i < g->nmods; i++) { in += g->in[i]; on += g->in[i] && sw_on[sw_index(g->mods[i]->key)]; }
    say("generation %d: %d of %d mods in, %d switched on", g->n, in, g->nmods, on);
    NSMutableString *t = [NSMutableString stringWithFormat:@"Homebrew %@ generation %d · %d of %d mods in", old ? @"reloaded:" : @"started:", g->n, in, g->nmods];
    if (added.count) [t appendFormat:@" · new: %@", [added componentsJoinedByString:@", "]];
    if (gone.count) [t appendFormat:@" · removed: %@", [gone componentsJoinedByString:@", "]];
    if (out.count) [t appendFormat:@" · out: %@", [out componentsJoinedByString:@", "]];
    if (old || out.count) note(t, out.count > 0, old ? 0 : 60);   /* at start only when a mod is out */
    dispatch_async(dispatch_get_main_queue(), ^{ menu_build(); });
}

/* ---- the stable dispatchers ---- */
typedef int (*npad_fn)(HBNpad *, int, const uint32_t *);
static npad_fn npad_orig[5];
static int npad(int i, HBNpad *o, int max, const uint32_t *id) {
    const int n = npad_orig[i](o, max, id); Gen *g = atomic_load(&active);
    for (int k = 0; g && k < g->npad; k++) g->pad[k](i, n, o);
    return n;
}
#define NPAD(i) static int npad##i(HBNpad *o, int max, const uint32_t *id) { return npad(i, o, max, id); }
NPAD(0) NPAD(1) NPAD(2) NPAD(3) NPAD(4)
typedef int (*draw_fn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static draw_fn draw_original;
static int draw(const void *b, unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    int device = 0; Gen *g = atomic_load(&active); if (b) memcpy(&device, b, sizeof device);
    for (int k = 0; g && k < g->nprompt; k++) { const int r = g->prompt[k](device, cp); if (r >= 0) return r; }
    static atomic_int told; if (!atomic_exchange(&told, 1)) say("prompts: upstream draws device %d's prompts itself", device);
    return draw_original(b, cp, px, w, h, stride);
}
static void (*slope_imp)(id, SEL, float, float, float, float); static void (*off_imp)(id, SEL);
static void slope_call(void *t, float s, float e, float lo, float hi) { slope_imp((__bridge id)t, @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:), s, e, lo, hi); }
static void slope(id self, SEL cmd, float s, float e, float lo, float hi) {
    Gen *g = atomic_load(&active);
    for (int k = 0; g && k < g->nslope; k++) if (g->slope[k]((__bridge void *)self, s, e, lo, hi, slope_call)) return;
    slope_imp(self, cmd, s, e, lo, hi);
}
static void off(id self, SEL cmd) { Gen *g = atomic_load(&active); for (int k = 0; g && k < g->noff; k++) g->off[k]((__bridge void *)self); off_imp(self, cmd); }
static void install_dispatchers(void) {
    static const uint64_t slot[5] = {0x398b590, 0x398b598, 0x398b5a0, 0x398b5a8, 0x398b5b0};   /* GetNpadStates: JoyDual FullKey JoyLeft JoyRight Handheld */
    static const npad_fn wrap[5] = {npad0, npad1, npad2, npad3, npad4};
    for (int i = 0; i < 5; i++) {
        uint64_t p; memcpy(&p, main_ + slot[i], 8); npad_orig[i] = (npad_fn)(uintptr_t)p;
        if (p) { const uint64_t w = (uint64_t)(uintptr_t)wrap[i]; write_main(slot[i], (const uint8_t *)&w, 8); }
    }
    /* upstream's prompt drawing: its first word becomes a branch to a stub in a page mapped within a branch of it (the
       trampoline goes on at +4, so only that word may change); the page of its code a private copy */
    uint8_t *target = dlsym(RTLD_DEFAULT, "runtime_prompt_draw"); uint32_t stub_w[4], tramp_w[8];
    const uint64_t t = (uint64_t)(uintptr_t)target;
    uint8_t *near = target ? mmap((void *)(uintptr_t)(t & ~0x3fffull), 0x4000, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0) : MAP_FAILED;
    const uint64_t stub = (uint64_t)(uintptr_t)near, reach = (stub > t ? stub - t : t - stub) < (1ull << 27) - 64;
    uint32_t w = 0; if (target) memcpy(&w, target, 4);
    if (near != MAP_FAILED && reach && hb_replace_build(stub_w, tramp_w, stub + 16, t, w, (const void *)draw)) {
        memcpy(near, stub_w, 16); memcpy(near + 16, tramp_w, 32); mprotect(near, 0x4000, PROT_READ | PROT_EXEC); sys_icache_invalidate(near, 48);
        draw_original = (draw_fn)(uintptr_t)(stub + 16);
        const uint32_t b = a64_b(t, stub); const mach_vm_address_t page = t & ~(mach_vm_address_t)(getpagesize() - 1);
        if (!mach_vm_protect(mach_task_self(), page, getpagesize(), FALSE, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY)) {
            __atomic_store_n((uint32_t *)(uintptr_t)target, b, __ATOMIC_RELEASE);
            mach_vm_protect(mach_task_self(), page, getpagesize(), FALSE, VM_PROT_READ | VM_PROT_EXECUTE); sys_icache_invalidate(target, 4);
        }
    } else if (target) {
        if (near != MAP_FAILED) munmap(near, 0x4000);
        say("loader: upstream's prompt drawing left alone (%s)", near == MAP_FAILED ? "no page" : !reach ? "no page within a branch" : "its first instruction cannot move");
    }
    game_input_fn = dlsym(RTLD_DEFAULT, "runtime_gamepad_game_input");
}

/* ---- the command file: reload, set, state, word, find / refine; the rest goes to the mods ---- */
static uint64_t *hits; static size_t nhits;
static void find(const char *kind, double v, int refine) {   /* a value's places in writable memory (fault-safe) */
    const int f32 = !strcmp(kind, "f32"); const float fv = (float)v; const uint32_t uv = (uint32_t)v; uint8_t buf[65536]; size_t n = 0;
    uint64_t *next = malloc(sizeof *next * 100000);
    if (refine) { for (size_t i = 0; i < nhits && n < 100000; i++) { uint32_t x; if (h_read(hits[i], &x, 4) && (f32 ? !memcmp(&x, &fv, 4) : x == uv)) next[n++] = hits[i]; } }
    else for (mach_vm_address_t a = 0, size; ; a += size) {
        vm_prot_t prot; if (!region(&a, &size, &prot)) break;
        if ((prot & (VM_PROT_READ | VM_PROT_WRITE)) != (VM_PROT_READ | VM_PROT_WRITE) || size > (1ull << 32)) continue;
        for (mach_vm_address_t p = a; p < a + size && n < 100000; p += sizeof buf)
            if (h_read(p, buf, a + size - p < sizeof buf ? a + size - p : sizeof buf))
                for (size_t k = 0; k + 4 <= sizeof buf && k + 4 <= a + size - p; k += 4) if (f32 ? !memcmp(buf + k, &fv, 4) : !memcmp(buf + k, &uv, 4)) next[n++] = p + k;
    }
    free(hits); hits = next; nhits = n;
    say("find: %zu places", n);
    for (size_t i = 0; i < n && i < 20; i++) say("  %#llx%s", (unsigned long long)hits[i], hits[i] >= (uint64_t)(uintptr_t)main_ && hits[i] < (uint64_t)(uintptr_t)main_ + VIEW ? " (main)" : "");
}
static void command(char *line) {
    char a[1100], b[64]; double v; unsigned long long off; static char kind[8] = "u32";
    line[strcspn(line, "\r\n")] = 0;
    if (sscanf(line, "reload %1099s", a) == 1) load(a);
    else if (sscanf(line, "set %63s %lf", b, &v) == 2) sw_set(b, v != 0);
    else if (!strcmp(line, "state")) { for (int i = 0; i < MAX; i++) if (sw_[i].used) say("state %s want %d on %u", sw_[i].key, sw_[i].want, sw_on[i]); }
    else if (sscanf(line, "word %llx", &off) == 1) say("main+%#llx %08x", off, word(off));
    else if (sscanf(line, "find %7s %lf", kind, &v) == 2) find(kind, v, 0);
    else if (sscanf(line, "refine %lf", &v) == 1) find(kind, v, 1);
    else { Gen *g = atomic_load(&active); for (int k = 0; g && k < g->ncmd; k++) g->cmd[k](line); }
}
static void *commands(void *path) {
    struct stat st; long at = stat(path, &st) ? 0 : (long)st.st_size; char line[1200];   /* from the end: old lines are done */
    for (FILE *f; ; usleep(100000)) {
        if (!(f = fopen(path, "r"))) continue;
        for (fseek(f, at, SEEK_SET); fgets(line, sizeof line, f) && strchr(line, '\n');) { at = ftell(f); command(line); }
        fclose(f);
    }
    return NULL;
}

/* ---- the start ---- */
static void input_start(void);
static void *start_thread(void *arg) {
    (void)arg;
    for (int i = 0; i < 6000 && !(main_ = find_main()); i++) usleep(20000);   /* the loader makes it executable within seconds */
    const char *c = getenv("TOTK_CONTROLS"), *home = getenv("HOME"), *e; char *slash;
    if (c && *c) snprintf(dir, sizeof dir, "%s", c); else snprintf(dir, sizeof dir, "%s/Library/Application Support/MacNativeGames/TOTK/x", home ? home : "");
    if ((slash = strrchr(dir, '/'))) *slash = 0;
    snprintf(settings, sizeof settings, "%s/homebrew-mods.txt", dir);
    char hb[1200], gen[1300], module[1300], cmds[1300]; snprintf(hb, sizeof hb, "%s/homebrew", dir); snprintf(gen, sizeof gen, "%s/gen", hb);
    mkdir(hb, 0755); [NSFileManager.defaultManager removeItemAtPath:@(gen) error:nil]; mkdir(gen, 0755);
    strlcpy(dir, hb, sizeof dir);   /* from here: <data>/homebrew */
    snprintf(logpath, sizeof logpath, "%s", (e = getenv("TOTK_HOMEBREW_LOG")) && *e ? e : [@(hb) stringByAppendingPathComponent:@"homebrew.log"].UTF8String);
    logfile = fopen(logpath, "a");
    FILE *f = fopen(settings, "r"); char line[1024] = "", *save = NULL;
    if (f) { if (fgets(line, sizeof line, f)) line[strcspn(line, "\r\n")] = 0; fclose(f); }
    for (char *w = strtok_r(line, "+ ", &save); w; w = strtok_r(NULL, "+ ", &save)) if (strcmp(w, "none")) sw_[sw_index(w)].want = 0;
    if (!main_ || !make_space()) { say("no 1.4.3 main, or no room near it: no mods"); return NULL; }
    host.main = main_;
    say("loader: main at %p, veneer space at %#llx (%zu bytes)", (void *)main_, (unsigned long long)arena, room);
    install_dispatchers();
    snprintf(module, sizeof module, "%s", (e = getenv("TOTK_HOMEBREW_MODULE")) && *e ? e : [@(hb) stringByAppendingPathComponent:@"libtotk-homebrew-mods.dylib"].UTF8String);
    load(module);
    dispatch_async(dispatch_get_main_queue(), ^{ input_start(); });
    snprintf(cmds, sizeof cmds, "%s", (e = getenv("TOTK_HOMEBREW_INPUT")) && *e ? e : [@(hb) stringByAppendingPathComponent:@"commands.txt"].UTF8String);
    pthread_t t; pthread_create(&t, NULL, commands, strdup(cmds)); pthread_detach(t);
    return NULL;
}
__attribute__((constructor)) static void start(void) {
    const char *offenv = getenv("TOTK_HOMEBREW");
    if (!dlsym(RTLD_DEFAULT, "runtime_prompt_draw") || (offenv && !strcmp(offenv, "0"))) return;   /* not the game, or left out */
    host = (HBHost){0, h_word, h_expect, h_space, put, h_patch, h_jump, h_hook, h_replace, h_keep, h_sw, h_value, h_read, h_upstream, say, h_game_input,
                    h_on_pad, h_on_key, h_on_tick, h_on_prompt, h_on_slope, h_on_off, h_on_cmd};
    Class tc = NSClassFromString(@"GCDualSenseAdaptiveTrigger");   /* before upstream attaches a DualSense */
    Method sm = class_getInstanceMethod(tc, @selector(setModeSlopeFeedbackWithStartPosition:endPosition:startStrength:endStrength:)), om = class_getInstanceMethod(tc, @selector(setModeOff));
    if (sm && om) { slope_imp = (void *)method_setImplementation(sm, (IMP)slope); off_imp = (void *)method_setImplementation(om, (IMP)off); }
    pthread_t t; pthread_create(&t, NULL, start_thread, NULL); pthread_detach(t);
}

/* ---- main thread: keys, the controllers' tick, the Homebrew menu ---- */
static void input_start(void) {
    const char *ignore = getenv("TOTK_IGNORE_USER_INPUT");
    if (ignore && atoi(ignore)) return;   /* scripted sessions: the command file */
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown handler:^NSEvent *(NSEvent *ev) {
        Gen *g = atomic_load(&active);
        if (!ev.ARepeat && ![NSApp.keyWindow.firstResponder isKindOfClass:NSText.class]) for (int k = 0; g && k < g->nkey; k++) g->key[k](ev.keyCode);
        return ev;
    }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120 repeats:YES block:^(NSTimer *t) {
        HBPad pads[8]; int n = 0; Gen *g = atomic_load(&active); (void)t;
        for (GCController *c in GCController.controllers) {
            GCExtendedGamepad *p = c.extendedGamepad;
            if (!p || n == 8) continue;
            GCControllerButtonInput *touch = [p isKindOfClass:GCDualSenseGamepad.class] ? ((GCDualSenseGamepad *)p).touchpadButton :
                                             [p isKindOfClass:GCDualShockGamepad.class] ? ((GCDualShockGamepad *)p).touchpadButton : nil;
            pads[n++] = (HBPad){(__bridge const void *)c, touch ? (int)touch.isPressed : -1, p.leftTrigger.value, p.rightTrigger.value};
        }
        for (int k = 0; g && k < g->ntick; k++) g->tick[k](pads, n);
    }];
}
@interface HBMenu : NSObject
@end
@implementation HBMenu
- (void)toggle:(NSMenuItem *)item { const char *key = [item.representedObject UTF8String]; sw_set(key, !sw_[sw_index(key)].want); }
- (BOOL)validateMenuItem:(NSMenuItem *)item {
    const int i = sw_index([item.representedObject UTF8String]); item.state = sw_[i].want ? NSControlStateValueOn : NSControlStateValueOff;
    return item.tag && (sw_[i].parent < 0 || sw_on[sw_[i].parent]);
}
@end
static void menu_build(void) {
    static HBMenu *target; static NSMenuItem *top; Gen *g = atomic_load(&active);
    if (!NSApp.mainMenu || !g) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ menu_build(); }); return; }
    if (!target) { target = [HBMenu new]; top = [[NSMenuItem alloc] initWithTitle:@"Homebrew" action:nil keyEquivalent:@""]; [NSApp.mainMenu addItem:top]; }
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Homebrew"]; const char *section = NULL;
    for (int i = 0; i < g->nmods; i++) {
        const HBMod *m = g->mods[i];
        if (!section || strcmp(section, m->section)) { if (section) [menu addItem:NSMenuItem.separatorItem]; [menu addItem:[NSMenuItem sectionHeaderWithTitle:@(m->section)]]; section = m->section; }
        NSMenuItem *item = [[NSMenuItem alloc] initWithTitle:@(m->title) action:@selector(toggle:) keyEquivalent:@""];
        item.target = target; item.representedObject = @(m->key); item.tag = g->in[i]; item.indentationLevel = m->parent != NULL;
        [menu addItem:item];
    }
    top.submenu = menu;
}
