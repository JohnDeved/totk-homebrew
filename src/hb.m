/* The start: once upstream's loader has made main executable, the mods go in (veneers near main, then the branches to
   them through a second, writable view of main, so the code stays executable throughout). The switches: the Homebrew
   menu and homebrew-mods.txt next to controls.txt (the mods switched off, joined by "+", or "none"). Tests: a command
   file (TOTK_HOMEBREW_INPUT: "freecam", "set <mod> 0|1", "state"). TOTK_HOMEBREW=0 leaves it all out. */
#import <AppKit/AppKit.h>
#include "hb.h"
#include <dlfcn.h>
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <unistd.h>

static const char *const KEY[HB_MODS] = {"freecam", "freecam_map", "freecam_world", "cart_surf", "korok_map", "korok_minimap", "ps_prompts", "bow_trigger"};
uint32_t g_hb_on[HB_MODS], g_hb_korok_minimap;
uint8_t *hb_main;
static int want[HB_MODS], in[HB_MODS];
static char settings[1100];   /* homebrew-mods.txt */

int hb_state(int mod) { return in[mod] ? (int)__atomic_load_n(&g_hb_on[mod], __ATOMIC_SEQ_CST) : -1; }
static void put_on(int mod, int on) {
    __atomic_store_n(&g_hb_on[mod], (uint32_t)on, __ATOMIC_SEQ_CST);
    __atomic_store_n(&g_hb_korok_minimap, g_hb_on[HB_KOROK_MAP] && g_hb_on[HB_KOROK_MINIMAP], __ATOMIC_SEQ_CST);
}
void hb_installed(int mod) { in[mod] = 1; put_on(mod, want[mod]); fprintf(stderr, "[homebrew] %s in\n", KEY[mod]); }
void hb_set(int mod, int on) {
    if (hb_state(mod) < 0) return;
    want[mod] = !!on; put_on(mod, !!on);
    if (mod == HB_FREECAM && !on) hb_freecam_set(0);   /* switched off while it flies: back to Link */
    char line[512] = "";
    for (int i = 0; i < HB_MODS; i++) if (!want[i]) { if (*line) strlcat(line, "+", sizeof line); strlcat(line, KEY[i], sizeof line); }
    FILE *f = fopen(settings, "w"); if (f) { fprintf(f, "%s\n", *line ? line : "none"); fclose(f); }
    fprintf(stderr, "[homebrew] %s %s\n", KEY[mod], on ? "on" : "off");
}
void *hb_upstream(const char *name) { return dlsym(RTLD_DEFAULT, name); }

/* ---- main, its writable view, the veneer space ---- */
enum { TEXT = 0x2bbc000, VIEW = 0x3990000, ARENA = 0x10000, SITE_LOW = 0x2b5050, SITE_HIGH = 0x20fc85c, PAD = 0x2bb9c00, PAD_END = 0x2bba000 };
static mach_vm_address_t view;
static uint8_t *arena; static size_t used, room; static int arena_in_main;
uint32_t hb_word(uint64_t off) { uint32_t w; memcpy(&w, hb_main + off, 4); return w; }
static int region(mach_vm_address_t *a, mach_vm_size_t *size, vm_prot_t *prot) {
    vm_region_basic_info_data_64_t info; mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64; mach_port_t obj;
    if (mach_vm_region(mach_task_self(), a, size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj) != KERN_SUCCESS) return 0;
    *prot = info.protection; return 1;
}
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
static int make_space(void) {
    vm_prot_t cur, max; mach_vm_address_t a;
    if (mach_vm_remap(mach_task_self(), &view, VIEW, 0, VM_FLAGS_ANYWHERE, mach_task_self(), (mach_vm_address_t)(uintptr_t)hb_main, FALSE, &cur, &max, VM_INHERIT_NONE) ||
        mach_vm_protect(mach_task_self(), view, VIEW, FALSE, VM_PROT_READ | VM_PROT_WRITE)) return 0;
    /* first choice: a free gap where a branch from every site reaches; else the zero words after main's code (upstream's
       patches are in before the library looks, so their words there are not zero) */
    const uint64_t lo = (uint64_t)(uintptr_t)hb_main, reach = (1ull << 27) - 0x1000;
    const uint64_t first = lo + SITE_HIGH > reach ? lo + SITE_HIGH - reach : 0, last = lo + SITE_LOW + reach - ARENA;
    mach_vm_address_t gap = first; mach_vm_size_t size = 0; vm_prot_t prot;
    for (a = first;; gap = a = a + size) {
        const int more = region(&a, &size, &prot);
        mach_vm_address_t at = ((gap > first ? gap : first) + 0xffff) & ~(mach_vm_address_t)0xffff;
        if (at + ARENA <= (more ? a : last + ARENA) && at <= last && !mach_vm_allocate(mach_task_self(), &at, ARENA, VM_FLAGS_FIXED)) {
            arena = (uint8_t *)(uintptr_t)at; room = ARENA; return 1;
        }
        if (!more || a > last) break;
    }
    while (PAD + room < PAD_END && !hb_word(PAD + room)) room += 4;
    arena = hb_main + PAD; arena_in_main = 1; room &= ~(size_t)15;
    return room >= 256;
}
uint64_t hb_veneer(size_t bytes) {
    bytes = (bytes + 15) & ~(size_t)15;
    if (used + bytes > room) { fprintf(stderr, "[homebrew] no veneer space\n"); return 0; }
    used += bytes; return (uint64_t)(uintptr_t)(arena + used - bytes);
}
void hb_veneer_put(uint64_t at, const void *words, size_t bytes) {
    memcpy(arena_in_main ? (uint8_t *)(uintptr_t)view + (at - (uint64_t)(uintptr_t)hb_main) : (uint8_t *)(uintptr_t)at, words, bytes);
}
static struct { uint64_t off; uint64_t bytes; size_t n; } later[64]; static unsigned nlater;
void hb_main_later(uint64_t off, const void *bytes, size_t n) {
    if (nlater < 64 && n <= 8) { later[nlater].off = off; later[nlater].bytes = 0; memcpy(&later[nlater].bytes, bytes, n); later[nlater++].n = n; }
}
static void commit(void) {   /* the veneers executable, then each write whole as it lands */
    if (!arena_in_main) mach_vm_protect(mach_task_self(), (mach_vm_address_t)(uintptr_t)arena, ARENA, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
    sys_icache_invalidate(arena, used);
    for (unsigned i = 0; i < nlater; i++) {
        void *v = (uint8_t *)(uintptr_t)view + later[i].off;
        if (later[i].n == 8) __atomic_store_n((uint64_t *)v, later[i].bytes, __ATOMIC_SEQ_CST);
        else __atomic_store_n((uint32_t *)v, (uint32_t)later[i].bytes, __ATOMIC_SEQ_CST);
        sys_icache_invalidate(hb_main + later[i].off, later[i].n);
    }
}

/* ---- the start ---- */
static void *commands(void *path) {
    long at = 0; char line[256], key[64]; int v;
    for (FILE *f; ; usleep(100000)) {
        if (!(f = fopen(path, "r"))) continue;
        for (fseek(f, at, SEEK_SET); fgets(line, sizeof line, f) && strchr(line, '\n');) {
            at = ftell(f); line[strcspn(line, "\r\n")] = 0;
            if (!strcmp(line, "freecam")) hb_freecam_toggle();
            else if (sscanf(line, "set %63s %d", key, &v) == 2) { for (int i = 0; i < HB_MODS; i++) if (!strcmp(key, KEY[i])) hb_set(i, v); }
            else if (!strcmp(line, "state")) for (int i = 0; i < HB_MODS; i++) fprintf(stderr, "[homebrew] state %s %d\n", KEY[i], hb_state(i));
        }
        fclose(f);
    }
    return NULL;
}
static void menu_start(void);
static void *install(void *arg) {
    (void)arg;
    for (int i = 0; i < 6000 && !(hb_main = find_main()); i++) usleep(20000);   /* the loader makes it executable within seconds */
    const char *c = getenv("TOTK_CONTROLS"); char *slash;
    if (c && *c) snprintf(settings, sizeof settings, "%s", c);
    else snprintf(settings, sizeof settings, "%s/Library/Application Support/MacNativeGames/TOTK/controls.txt", getenv("HOME"));
    if ((slash = strrchr(settings, '/'))) strcpy(slash + 1, "homebrew-mods.txt");
    for (int i = 0; i < HB_MODS; i++) want[i] = 1;
    FILE *f = fopen(settings, "r"); char line[512] = "", *save = NULL;
    if (f) { if (fgets(line, sizeof line, f)) line[strcspn(line, "\r\n")] = 0; fclose(f); }
    for (char *w = strtok_r(line, "+ ", &save); w; w = strtok_r(NULL, "+ ", &save)) for (int i = 0; i < HB_MODS; i++) if (!strcmp(w, KEY[i])) want[i] = 0;
    if (!hb_main || !make_space()) { fprintf(stderr, "[homebrew] no 1.4.3 main, or no room near it: no mods\n"); return NULL; }
    hb_mods_install(); hb_host_install(); commit();
    int n = 0, on = 0; for (int i = 0; i < HB_MODS; i++) { n += in[i]; on += in[i] && g_hb_on[i]; }
    fprintf(stderr, "[homebrew] %d of %d mods in this session, %d switched on\n", n, HB_MODS, on);
    dispatch_async(dispatch_get_main_queue(), ^{ hb_host_start(); menu_start(); });
    if ((c = getenv("TOTK_HOMEBREW_INPUT")) && *c) { pthread_t t; pthread_create(&t, NULL, commands, strdup(c)); pthread_detach(t); }
    return NULL;
}
__attribute__((constructor)) static void start(void) {
    const char *off = getenv("TOTK_HOMEBREW");
    if (!dlsym(RTLD_DEFAULT, "runtime_prompt_draw") || (off && !strcmp(off, "0"))) return;   /* not the game, or left out */
    hb_host_swizzle();
    pthread_t t; pthread_create(&t, NULL, install, NULL); pthread_detach(t);
}

/* ---- the Homebrew menu: sections, sub-items greyed while their parent is off ---- */
static const struct { const char *title; int mod, parent; } ITEMS[] = {
    {"Free camera", -1, -1}, {"Free camera (key 0 / touchpad)", HB_FREECAM, -1}, {"Minimap follows the camera", HB_FREECAM_MAP, HB_FREECAM},
    {"World loads around the camera", HB_FREECAM_WORLD, HB_FREECAM}, {"Koroks", -1, -1},
    {"Every Korok on the map (found ones checked)", HB_KOROK_MAP, -1}, {"On the minimap too", HB_KOROK_MINIMAP, HB_KOROK_MAP},
    {"Shield surfing", -1, -1}, {"No shield wear surfing on carts, sleds, ice", HB_CART_SURF, -1},
    {"Button prompts (Input › Button prompts on Auto or PlayStation)", -1, -1}, {"PlayStation buttons as the icon mod draws them", HB_PS_PROMPTS, -1},
    {"DualSense (Input › DualSense bow trigger on)", -1, -1}, {"R2's bowstring builds up as Link draws (no kick)", HB_BOW_TRIGGER, -1}};
@interface HBMenu : NSObject
@end
@implementation HBMenu
- (void)toggle:(NSMenuItem *)item { hb_set((int)item.tag, hb_state((int)item.tag) <= 0); }
- (BOOL)validateMenuItem:(NSMenuItem *)item {
    const int i = [item.representedObject intValue], mod = ITEMS[i].mod, parent = ITEMS[i].parent;
    item.state = hb_state(mod) > 0 ? NSControlStateValueOn : NSControlStateValueOff;
    return hb_state(mod) >= 0 && (parent < 0 || hb_state(parent) > 0);
}
@end
static HBMenu *target;
static void menu_start(void) {
    if (!NSApp.mainMenu) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ menu_start(); }); return; }
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Homebrew"]; target = [HBMenu new];
    for (int i = 0; i < (int)(sizeof ITEMS / sizeof *ITEMS); i++) {
        if (ITEMS[i].mod < 0) { if (i) [menu addItem:NSMenuItem.separatorItem]; [menu addItem:[NSMenuItem sectionHeaderWithTitle:@(ITEMS[i].title)]]; continue; }
        NSMenuItem *item = [[NSMenuItem alloc] initWithTitle:@(ITEMS[i].title) action:@selector(toggle:) keyEquivalent:@""];
        item.target = target; item.tag = ITEMS[i].mod; item.representedObject = @(i); item.indentationLevel = ITEMS[i].parent >= 0;
        [menu addItem:item];
    }
    NSMenuItem *top = [[NSMenuItem alloc] initWithTitle:@"Homebrew" action:nil keyEquivalent:@""]; top.submenu = menu; [NSApp.mainMenu addItem:top];
    fprintf(stderr, "[homebrew] menu\n");
}
