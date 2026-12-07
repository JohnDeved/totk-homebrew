/* The library's start: it finds the game's main module once upstream's loader has made it executable, puts the mods
   in (their veneers near main, then the branches to them, through a second writable view of main so the code stays
   executable the whole time), and keeps the switches: homebrew-mods.txt next to controls.txt (the mods switched off,
   joined by "+", or "none" -- the same file the fork used), the Homebrew menu in the menu bar, and for tests a command
   file (TOTK_HOMEBREW_INPUT: "freecam", "set <mod> 0|1", "state"). In any other process (the shader service, which
   inherits the environment) it does nothing. */
#import <AppKit/AppKit.h>
#include "hb.h"
#include <dlfcn.h>
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

#ifndef HB_UPSTREAM_COMMIT
#define HB_UPSTREAM_COMMIT "unknown"
#endif

const char *const hb_key[HB_MODS] = {"freecam", "freecam_map", "freecam_world", "cart_surf", "korok_map", "korok_minimap",
                                     "ps_prompts", "bow_trigger"};
static const char *const hb_env[HB_MODS] = {"TOTK_FREECAM", "TOTK_FREECAM_MAP", "TOTK_FREECAM_WORLD", "TOTK_CART_SURF",
                                            "TOTK_KOROK_MAP", "TOTK_KOROK_MINIMAP", "TOTK_PS_PROMPTS", "TOTK_BOW_TRIGGER"};
uint32_t g_hb_on[HB_MODS];
uint32_t g_hb_korok_minimap;
static int hb_want[HB_MODS], hb_in[HB_MODS], hb_na[HB_MODS];
static const char *hb_why[HB_MODS];
uint8_t *hb_main;

/* ---- the switches ---- */
static void hb_derive(void) {
    __atomic_store_n(&g_hb_korok_minimap, g_hb_on[HB_KOROK_MAP] && g_hb_on[HB_KOROK_MINIMAP], __ATOMIC_SEQ_CST);
}
int hb_state(int mod) {
    if (mod < 0 || mod >= HB_MODS || !hb_in[mod]) return -1;
    return (int)__atomic_load_n(&g_hb_on[mod], __ATOMIC_SEQ_CST);
}
const char *hb_note(int mod) {
    if (mod < 0 || mod >= HB_MODS) return "no such mod";
    return hb_in[mod] ? NULL : hb_why[mod] ? hb_why[mod] : "not in this session yet";
}
void hb_installed(int mod) {
    hb_in[mod] = 1; hb_why[mod] = NULL;
    __atomic_store_n(&g_hb_on[mod], (uint32_t)hb_want[mod], __ATOMIC_SEQ_CST);
    hb_derive();
}
void hb_unavailable(int mod, const char *why) { if (!hb_in[mod]) hb_why[mod] = why; }
int hb_not_applicable(int mod) { return hb_na[mod]; }
void hb_set_not_applicable(int mod, const char *why) { hb_na[mod] = 1; hb_why[mod] = why; }
int hb_env_off(int mod) {
    const char *e = getenv(hb_env[mod]);
    if (e && !strcmp(e, "0")) { hb_why[mod] = "left out of this session (an environment switch)"; return 1; }
    return 0;
}

const char *hb_settings_dir(void) {
    static char dir[1024];
    const char *c = getenv("TOTK_CONTROLS");
    if (c && *c) {
        snprintf(dir, sizeof dir, "%s", c);
        char *slash = strrchr(dir, '/');
        if (slash) { *slash = 0; return dir; }
    }
    snprintf(dir, sizeof dir, "%s/Library/Application Support/MacNativeGames/TOTK", getenv("HOME") ? getenv("HOME") : "");
    return dir;
}
static void hb_load(void) {
    for (int i = 0; i < HB_MODS; i++) hb_want[i] = 1;
    char path[1100]; snprintf(path, sizeof path, "%s/homebrew-mods.txt", hb_settings_dir());
    FILE *f = fopen(path, "r");
    if (!f) return;
    char line[512] = "";
    if (fgets(line, sizeof line, f)) {
        line[strcspn(line, "\r\n")] = 0;
        for (char *save = NULL, *w = strtok_r(line, "+ ", &save); w; w = strtok_r(NULL, "+ ", &save))
            for (int i = 0; i < HB_MODS; i++) if (!strcmp(w, hb_key[i])) hb_want[i] = 0;
    }
    fclose(f);
}
static void hb_save(void) {
    char path[1100], line[512] = ""; snprintf(path, sizeof path, "%s/homebrew-mods.txt", hb_settings_dir());
    for (int i = 0; i < HB_MODS; i++)
        if (!hb_want[i]) { if (*line) strlcat(line, "+", sizeof line); strlcat(line, hb_key[i], sizeof line); }
    FILE *f = fopen(path, "w");
    if (f) { fprintf(f, "%s\n", *line ? line : "none"); fclose(f); }
}
void hb_set(int mod, int on) {
    if (hb_state(mod) < 0) return;
    hb_want[mod] = !!on;
    __atomic_store_n(&g_hb_on[mod], (uint32_t)!!on, __ATOMIC_SEQ_CST);
    hb_derive();
    if (mod == HB_FREECAM && !on) hb_freecam_set(0);   /* switched off while it flies: back to Link */
    hb_save();
    fprintf(stderr, "[homebrew] %s %s\n", hb_key[mod], on ? "on" : "off");
}

/* ---- main ---- */
static mach_vm_address_t hb_alias;    /* main's writable second view, [main, main + hb_alias_size) */
static mach_vm_size_t hb_alias_size;
enum { HB_MAIN_TEXT = 0x2bbc000, HB_MAIN_VIEW = 0x3990000 };   /* 1.4.3: main's code (executable), what the view covers (the import slots) */

uint32_t hb_word(uint64_t off) { uint32_t w; memcpy(&w, hb_main + off, 4); return w; }
int hb_expect(int mod, const char *what, uint64_t off, uint32_t want) {
    const uint32_t got = hb_word(off);
    if (got == want) return 1;
    fprintf(stderr, "[homebrew] %s: main+%#llx is %08x, not 1.4.3's %08x (another patch has it, or not 1.4.3); off\n", what,
            (unsigned long long)off, got, want);
    hb_unavailable(mod, "the game's code there is taken or not 1.4.3's");
    return 0;
}
/* The 1.4.3 main a region starts, by words the mods patch (two of three still the game's: one may be someone's patch). */
static int hb_is_main(const uint8_t *p) {
    static const struct { uint32_t off, word; } marks[] = {{0x20fc7fc, 0x35000308u}, {0x2b5050, 0xbd46f400u}, {0x91a954, 0x6db82bebu}};
    int hits = 0;
    for (unsigned i = 0; i < 3; i++) { uint32_t w; memcpy(&w, p + marks[i].off, 4); hits += w == marks[i].word; }
    return hits >= 2;
}
static uint8_t *hb_find_main(void) {
    mach_vm_address_t a = 0; mach_vm_size_t size = 0;
    for (;;) {
        vm_region_basic_info_data_64_t info; mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64; mach_port_t obj;
        if (mach_vm_region(mach_task_self(), &a, &size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj) != KERN_SUCCESS) return NULL;
        if (info.protection == (VM_PROT_READ | VM_PROT_EXECUTE) && size >= HB_MAIN_TEXT && hb_is_main((const uint8_t *)(uintptr_t)a))
            return (uint8_t *)(uintptr_t)a;
        a += size;
    }
}
static int hb_make_alias(void) {
    vm_prot_t cur, max; mach_vm_address_t alias = 0;
    kern_return_t kr = mach_vm_remap(mach_task_self(), &alias, HB_MAIN_VIEW, 0, VM_FLAGS_ANYWHERE, mach_task_self(),
                                     (mach_vm_address_t)(uintptr_t)hb_main, FALSE, &cur, &max, VM_INHERIT_NONE);
    if (kr == KERN_SUCCESS && mach_vm_protect(mach_task_self(), alias, HB_MAIN_VIEW, FALSE, VM_PROT_READ | VM_PROT_WRITE) != KERN_SUCCESS) {
        mach_vm_deallocate(mach_task_self(), alias, HB_MAIN_VIEW); kr = KERN_PROTECTION_FAILURE;
    }
    if (kr != KERN_SUCCESS) { fprintf(stderr, "[homebrew] no writable view of main (%d): no mods\n", kr); return 0; }
    hb_alias = alias; hb_alias_size = HB_MAIN_VIEW;
    return 1;
}

/* ---- veneer space: one block within a branch's reach of every site the mods patch ----
   First choice: a free gap in the address space near main (the runtime's own mappings fill most of it, but gaps stay).
   Else the zero words after main's code (its page's padding, executable with it): upstream's patches are in before the
   library looks, so words of theirs there are not zero and are left alone; written through the second view. */
enum { HB_ARENA = 0x10000, HB_SITE_LOW = 0x2b5050, HB_SITE_HIGH = 0x20fc85c, HB_PAD = 0x2bb9c00, HB_PAD_END = 0x2bba000 };
static uint8_t *hb_arena; static size_t hb_arena_used, hb_arena_size; static int hb_arena_in_main;
static int hb_make_arena(void) {
    const uint64_t lo = (uint64_t)(uintptr_t)hb_main, reach = (1ull << 27) - 0x1000;
    const uint64_t first = lo + HB_SITE_HIGH > reach ? lo + HB_SITE_HIGH - reach : 0, last = lo + HB_SITE_LOW + reach - HB_ARENA;
    mach_vm_address_t a = first, gap = first; mach_vm_size_t size = 0;
    for (;;) {   /* the gaps between regions, from the lowest place every site reaches */
        vm_region_basic_info_data_64_t info; mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64; mach_port_t obj;
        const int more = mach_vm_region(mach_task_self(), &a, &size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj) == KERN_SUCCESS;
        const mach_vm_address_t gap_end = more ? a : last + HB_ARENA;
        mach_vm_address_t at = (gap + 0xffff) & ~(mach_vm_address_t)0xffff;
        if (at < first) at = (first + 0xffff) & ~(mach_vm_address_t)0xffff;
        if (at + HB_ARENA <= gap_end && at <= last && mach_vm_allocate(mach_task_self(), &at, HB_ARENA, VM_FLAGS_FIXED) == KERN_SUCCESS) {
            hb_arena = (uint8_t *)(uintptr_t)at; hb_arena_size = HB_ARENA; return 1;
        }
        if (!more || a > last) break;
        gap = a + size; a = gap;
    }
    size_t zeros = 0;   /* the padding after main's code, as far as it is still zero */
    while (HB_PAD + zeros < HB_PAD_END && hb_word(HB_PAD + zeros) == 0) zeros += 4;
    if (zeros >= 256) {
        hb_arena = hb_main + HB_PAD; hb_arena_size = zeros & ~(size_t)15; hb_arena_in_main = 1;
        fprintf(stderr, "[homebrew] no free gap near main: veneers in the %zu zero bytes after its code\n", hb_arena_size);
        return 1;
    }
    fprintf(stderr, "[homebrew] no room for veneers within reach of main (%p): no mods\n", (void *)hb_main);
    return 0;
}
uint64_t hb_veneer(size_t bytes, const char *who) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (!hb_arena || hb_arena_used + bytes > hb_arena_size) { fprintf(stderr, "[homebrew] %s: no veneer space\n", who); return 0; }
    const uint64_t at = (uint64_t)(uintptr_t)(hb_arena + hb_arena_used); hb_arena_used += bytes;
    return at;
}
void hb_veneer_put(uint64_t at, const void *words, size_t bytes) {
    if (hb_arena_in_main) memcpy((uint8_t *)(uintptr_t)hb_alias + (at - (uint64_t)(uintptr_t)hb_main), words, bytes);
    else memcpy((void *)(uintptr_t)at, words, bytes);
}

/* ---- writes into main, after the veneers are executable ---- */
static struct { uint64_t off; uint8_t bytes[8]; size_t n; } hb_later[64];
static unsigned hb_nlater;
void hb_main_later(uint64_t off, const void *bytes, size_t n) {
    if (hb_nlater >= 64 || n > 8 || off + n > hb_alias_size) { fprintf(stderr, "[homebrew] main+%#llx: not written\n", (unsigned long long)off); return; }
    hb_later[hb_nlater].off = off; memcpy(hb_later[hb_nlater].bytes, bytes, n); hb_later[hb_nlater].n = n; hb_nlater++;
}
static void hb_commit(void) {
    if (hb_arena_used) {
        if (!hb_arena_in_main) mach_vm_protect(mach_task_self(), (mach_vm_address_t)(uintptr_t)hb_arena, HB_ARENA, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
        sys_icache_invalidate(hb_arena, hb_arena_used);
    }
    for (unsigned i = 0; i < hb_nlater; i++) {   /* a word or a slot at a time: each write is whole when it lands */
        uint8_t *view = (uint8_t *)(uintptr_t)hb_alias + hb_later[i].off;
        if (hb_later[i].n == 8) __atomic_store_n((uint64_t *)(void *)view, *(uint64_t *)(void *)hb_later[i].bytes, __ATOMIC_SEQ_CST);
        else __atomic_store_n((uint32_t *)(void *)view, *(uint32_t *)(void *)hb_later[i].bytes, __ATOMIC_SEQ_CST);
        sys_icache_invalidate(hb_main + hb_later[i].off, hb_later[i].n);
    }
}

void *hb_upstream(const char *name) { return dlsym(RTLD_DEFAULT, name); }

/* ---- the test command file ---- */
static void hb_command(char *line) {
    line[strcspn(line, "\r\n")] = 0;
    char key[64]; int v;
    if (!strcmp(line, "freecam")) hb_freecam_toggle();
    else if (sscanf(line, "set %63s %d", key, &v) == 2) {
        int found = 0;
        for (int i = 0; i < HB_MODS; i++) if (!strcmp(key, hb_key[i])) { found = 1; hb_set(i, v); }
        if (!found) fprintf(stderr, "[homebrew] command file: no mod %s\n", key);
    } else if (!strcmp(line, "state")) {
        for (int i = 0; i < HB_MODS; i++) fprintf(stderr, "[homebrew] state %s %d%s%s\n", hb_key[i], hb_state(i), hb_note(i) ? " " : "", hb_note(i) ? hb_note(i) : "");
    } else if (*line) fprintf(stderr, "[homebrew] command file: \"%s\"?\n", line);
}
static void *hb_commands(void *arg) {
    const char *path = arg; long at = 0;
    for (;;) {
        FILE *f = fopen(path, "r");
        if (f) {
            fseek(f, at, SEEK_SET); char line[256];
            while (fgets(line, sizeof line, f)) { if (!strchr(line, '\n')) break; at = ftell(f); hb_command(line); }
            fclose(f);
        }
        usleep(100000);
    }
    return NULL;
}

/* ---- the start ---- */
static void *hb_install(void *arg) {
    (void)arg;
    for (int i = 0; i < 6000 && !(hb_main = hb_find_main()); i++) usleep(20000);   /* the loader makes it executable within seconds */
    if (!hb_main) { fprintf(stderr, "[homebrew] no Tears of the Kingdom 1.4.3 main in this process: no mods\n"); return NULL; }
    for (int i = 0; i < HB_MODS; i++) hb_why[i] = "not in this session";
    hb_load();
    if (!hb_make_alias() || !hb_make_arena()) return NULL;
    fprintf(stderr, "[homebrew] main at %p, veneers at %p (totk-homebrew, built against upstream %s)\n", (void *)hb_main, (void *)hb_arena,
            HB_UPSTREAM_COMMIT);
    hb_freecam_install();
    hb_game_mods_install();
    hb_prompts_install();
    hb_triggers_install();
    hb_commit();
    int on = 0, in = 0, total = 0;
    for (int i = 0; i < HB_MODS; i++) { total += !hb_na[i]; in += hb_in[i]; on += hb_in[i] && g_hb_on[i]; }
    fprintf(stderr, "[homebrew] %d of %d mods in this session, %d switched on (the Homebrew menu; homebrew-mods.txt)\n", in, total, on);
    dispatch_async(dispatch_get_main_queue(), ^{ hb_freecam_input_start(); hb_menu_start(); });
    const char *cmd = getenv("TOTK_HOMEBREW_INPUT");
    if (cmd && *cmd) { pthread_t t; pthread_create(&t, NULL, hb_commands, strdup(cmd)); pthread_detach(t); }
    return NULL;
}
__attribute__((constructor)) static void hb_start(void) {
    if (!dlsym(RTLD_DEFAULT, "runtime_prompt_draw") || !dlsym(RTLD_DEFAULT, "runtime_setting_word")) return;   /* not the game */
    const char *off = getenv("TOTK_HOMEBREW");
    if (off && !strcmp(off, "0")) { fprintf(stderr, "[homebrew] off (TOTK_HOMEBREW=0)\n"); return; }
    hb_triggers_swizzle();
    pthread_t t; pthread_create(&t, NULL, hb_install, NULL); pthread_detach(t);
}

/* ---- the Homebrew menu ---- */
static NSString *hb_title(int mod) {
    switch (mod) {
        case HB_FREECAM: return @"Free camera (key 0 / touchpad)";
        case HB_FREECAM_MAP: return @"Minimap follows the camera";
        case HB_FREECAM_WORLD: return @"World loads around the camera";
        case HB_KOROK_MAP: return @"Every Korok on the map (found ones checked)";
        case HB_KOROK_MINIMAP: return @"On the minimap too";
        case HB_CART_SURF: return @"No shield wear surfing on carts, sleds, ice";
        case HB_PS_PROMPTS: return @"PlayStation buttons as the icon mod draws them";
        case HB_BOW_TRIGGER: return @"R2's bowstring builds up as Link draws (no kick)";
    }
    return @"?";
}
static int hb_parent(int mod) {
    return mod == HB_FREECAM_MAP || mod == HB_FREECAM_WORLD ? HB_FREECAM : mod == HB_KOROK_MINIMAP ? HB_KOROK_MAP : -1;
}
@interface HBMenu : NSObject <NSMenuDelegate>
@end
@implementation HBMenu
- (void)toggle:(NSMenuItem *)item { const int mod = (int)item.tag; hb_set(mod, hb_state(mod) <= 0); }
- (void)menuNeedsUpdate:(NSMenu *)menu {
    for (NSMenuItem *item in menu.itemArray) {
        if (item.action != @selector(toggle:)) continue;
        const int mod = (int)item.tag, state = hb_state(mod), parent = hb_parent(mod);
        item.state = state > 0 ? NSControlStateValueOn : NSControlStateValueOff;
        item.enabled = state >= 0 && (parent < 0 || hb_state(parent) > 0);
        item.toolTip = state < 0 ? [NSString stringWithFormat:@"Not available: %s", hb_note(mod) ? hb_note(mod) : "?"] : nil;
    }
}
- (BOOL)validateMenuItem:(NSMenuItem *)item {
    if (item.action != @selector(toggle:)) return YES;
    const int mod = (int)item.tag, parent = hb_parent(mod);
    return hb_state(mod) >= 0 && (parent < 0 || hb_state(parent) > 0);
}
@end
static HBMenu *hbMenu;
void hb_menu_start(void) {
    NSMenu *bar = NSApp.mainMenu;
    if (!bar) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ hb_menu_start(); }); return; }
    hbMenu = [HBMenu new];
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Homebrew"]; menu.delegate = hbMenu; menu.autoenablesItems = YES;
    static const struct { const char *section; int mods[4]; } sections[] = {
        {"Free camera", {HB_FREECAM, HB_FREECAM_MAP, HB_FREECAM_WORLD, -1}}, {"Koroks", {HB_KOROK_MAP, HB_KOROK_MINIMAP, -1}},
        {"Shield surfing", {HB_CART_SURF, -1}}, {"Button prompts (Input › Button prompts on Auto or PlayStation)", {HB_PS_PROMPTS, -1}},
        {"DualSense (Input › DualSense bow trigger on)", {HB_BOW_TRIGGER, -1}}};
    for (unsigned s = 0; s < sizeof sections / sizeof *sections; s++) {
        if (s) [menu addItem:NSMenuItem.separatorItem];
        [menu addItem:[NSMenuItem sectionHeaderWithTitle:@(sections[s].section)]];
        for (int j = 0; j < 4 && sections[s].mods[j] >= 0; j++) {
            const int mod = sections[s].mods[j];
            NSMenuItem *item = [[NSMenuItem alloc] initWithTitle:hb_title(mod) action:@selector(toggle:) keyEquivalent:@""];
            item.target = hbMenu; item.tag = mod; item.indentationLevel = hb_parent(mod) >= 0 ? 1 : 0;
            [menu addItem:item];
        }
    }
    NSMenuItem *top = [[NSMenuItem alloc] initWithTitle:@"Homebrew" action:nil keyEquivalent:@""];
    top.submenu = menu;
    [bar addItem:top];
    fprintf(stderr, "[homebrew] the Homebrew menu is in the menu bar\n");
}
