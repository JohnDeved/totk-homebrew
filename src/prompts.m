/* PlayStation button prompts as the player's button icon mod draws them (HB_PS_PROMPTS). Upstream's live prompts redraw
   every button glyph as a generic keycap (runtime_prompt_draw, exported); over a button icon mod's PlayStation artwork
   that shows squashed ovals and a stick's tilt as "R3". The entry of runtime_prompt_draw jumps here. On a PlayStation
   pad, a glyph that names the same buttons with the player's layout as with the default one -- the buttons the icon
   mod's glyph already shows -- keeps the font's own glyph (0, upstream's "nothing to draw": the renderer leaves the
   game's pixels). A glyph whose one button the player moved gets the icon mod's art of the button it now names (below).
   Anything else (a moved pair or d-pad cross, art not seen yet) goes on to upstream's drawing unchanged.
   What it takes from upstream: the function (by its exported name; the arguments go on as they came) and the prompt
   device, the first field of the bindings it is handed. Which buttons a glyph names comes from the player's
   controls.txt and fixed copies of upstream's parsers (layout.c), so an upstream update needs no new build. Available
   when the mods folder has a button icon mod (Font/Font.Nin_NX_NVN.bfarc.zs). */
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>
#include "hb.h"
#include "layout.h"
#include "prompt_bindings.h"   /* PROMPT_PLAYSTATION (third_party/macnativegames) */
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <pthread.h>
#include <sys/stat.h>
#include <unistd.h>

typedef int (*prompt_draw_fn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static prompt_draw_fn prompt_original;   /* the trampoline: upstream's first four instructions, then the rest of it */

/* ---- the icon mod's own art for a remapped button ----
   Upstream copies the whole font atlas (or a HUD button texture) before it asks about each glyph, so at the call a
   glyph's cell holds the icon mod's art. The art of every single-button glyph is kept (whatever the prompt device; kept
   on disk too, for the icon mod file it came from), the right way up: atlas cells are stored bottom-up, and upstream
   turns a cell drawn here over afterwards, as it does its own drawing -- a HUD texture (its own whole texture, stride
   the width) is neither. A glyph whose one button the player moved (Select on Cross) then gets the art of the glyph that
   shows that button by default (Cross), scaled into its cell with CoreGraphics as upstream draws its own. Nothing is
   read or written unless the cell is a plausible glyph wholly inside one writable memory region. */
typedef struct { unsigned cp, w, h; uint8_t *px; } Art;
enum { ART_MAX = 128 };
static Art arts[ART_MAX]; static unsigned nart;
static pthread_mutex_t art_lock = PTHREAD_MUTEX_INITIALIZER;
static char art_path[1200]; static struct stat art_key; static int art_dirty, art_save_pending;

static int span_writable(const uint8_t *p, size_t bytes) {
    mach_vm_address_t a = (mach_vm_address_t)(uintptr_t)p; mach_vm_size_t size = 0;
    vm_region_basic_info_data_64_t info; mach_msg_type_number_t n = VM_REGION_BASIC_INFO_COUNT_64; mach_port_t obj;
    if (mach_vm_region(mach_task_self(), &a, &size, VM_REGION_BASIC_INFO_64, (vm_region_info_t)&info, &n, &obj) != KERN_SUCCESS) return 0;
    return a <= (uintptr_t)p && (uintptr_t)p + bytes <= a + size && (info.protection & VM_PROT_WRITE);
}
static int cell_ok(unsigned cp, const uint8_t *px, unsigned w, unsigned h, size_t stride) {
    return px && cp >= 0xe000 && cp < 0xf900 && w >= 4 && h >= 4 && w <= 512 && h <= 512 && stride >= w && stride <= 16384 &&
           span_writable(px, stride * (h - 1) + w);
}
static void art_save(void) {   /* the art file: magic, the icon mod file's size and time, then cp w h and the bytes of each */
    pthread_mutex_lock(&art_lock);
    char tmp[1210]; snprintf(tmp, sizeof tmp, "%s.new", art_path);
    FILE *f = art_dirty && *art_path ? fopen(tmp, "wb") : NULL;
    if (f) {
        const uint64_t head[4] = {0x3154524142484f54ull, (uint64_t)art_key.st_size, (uint64_t)art_key.st_mtimespec.tv_sec, nart};
        int ok = fwrite(head, sizeof head, 1, f) == 1;
        for (unsigned i = 0; ok && i < nart; i++) {
            const uint32_t e[3] = {arts[i].cp, arts[i].w, arts[i].h};
            ok = fwrite(e, sizeof e, 1, f) == 1 && fwrite(arts[i].px, (size_t)arts[i].w * arts[i].h, 1, f) == 1;
        }
        ok = fclose(f) == 0 && ok;
        if (ok && rename(tmp, art_path) == 0) art_dirty = 0; else unlink(tmp);
    }
    art_save_pending = 0;
    pthread_mutex_unlock(&art_lock);
}
static void art_load(void) {
    FILE *f = fopen(art_path, "rb"); uint64_t head[4];
    if (!f) return;
    if (fread(head, sizeof head, 1, f) == 1 && head[0] == 0x3154524142484f54ull && head[1] == (uint64_t)art_key.st_size &&
        head[2] == (uint64_t)art_key.st_mtimespec.tv_sec && head[3] <= ART_MAX) {
        for (unsigned i = 0; i < head[3]; i++) {
            uint32_t e[3];
            if (fread(e, sizeof e, 1, f) != 1 || e[1] < 4 || e[2] < 4 || e[1] > 512 || e[2] > 512) break;
            uint8_t *px = malloc((size_t)e[1] * e[2]);
            if (!px || fread(px, (size_t)e[1] * e[2], 1, f) != 1) { free(px); break; }
            arts[nart++] = (Art){e[0], e[1], e[2], px};
        }
    }
    fclose(f);
}
static void art_learn(unsigned cp, const uint8_t *px, unsigned w, unsigned h, size_t stride) {
    if (!hb_glyph_single(cp)) return;
    pthread_mutex_lock(&art_lock);
    unsigned i = 0;
    while (i < nart && !(arts[i].cp == cp && arts[i].w == w && arts[i].h == h)) i++;
    uint8_t *copy = i == nart && nart < ART_MAX ? malloc((size_t)w * h) : NULL;
    if (copy) {
        const int hud = stride == w;   /* a HUD texture: rows top first; an atlas cell: bottom-up */
        for (unsigned y = 0; y < h; y++) memcpy(copy + (size_t)y * w, px + (size_t)(hud ? y : h - 1 - y) * stride, w);
        arts[nart++] = (Art){cp, w, h, copy}; art_dirty = 1;
        if (!art_save_pending) {
            art_save_pending = 1;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{ art_save(); });
        }
    }
    pthread_mutex_unlock(&art_lock);
}
/* 1 when the glyph's one button moved and the art of that button's own glyph is known: drawn into the cell. */
static int art_draw_moved(unsigned cp, uint8_t *px, unsigned w, unsigned h, size_t stride) {
    const int button = hb_layout_glyph_button(cp);
    const unsigned source = button >= 0 ? hb_default_glyph_of(button) : 0;
    if (!source) return 0;
    pthread_mutex_lock(&art_lock);
    const Art *best = NULL;
    for (unsigned i = 0; i < nart; i++)
        if (arts[i].cp == source && (!best || (arts[i].w == w && arts[i].h == h) || (best->w != w && arts[i].w * arts[i].h > best->w * best->h))) best = &arts[i];
    int drawn = 0;
    if (best) @autoreleasepool {
        CGColorSpaceRef gray = CGColorSpaceCreateDeviceGray();
        CGContextRef ctx = CGBitmapContextCreate(px, w, h, 8, stride, gray, (CGBitmapInfo)kCGImageAlphaNone);
        CFDataRef data = CFDataCreate(NULL, best->px, (CFIndex)best->w * best->h);
        CGDataProviderRef provider = data ? CGDataProviderCreateWithCFData(data) : NULL;
        CGImageRef image = provider ? CGImageCreate(best->w, best->h, 8, 8, best->w, gray, (CGBitmapInfo)kCGImageAlphaNone, provider, NULL, true, kCGRenderingIntentDefault) : NULL;
        if (ctx && image) {
            CGContextSetGrayFillColor(ctx, 0, 1); CGContextFillRect(ctx, CGRectMake(0, 0, w, h));
            const CGFloat scale = fmin((CGFloat)w / best->w, (CGFloat)h / best->h), dw = best->w * scale, dh = best->h * scale;
            CGContextSetInterpolationQuality(ctx, kCGInterpolationHigh);
            CGContextDrawImage(ctx, CGRectMake((w - dw) / 2, (h - dh) / 2, dw, dh), image);
            drawn = 1;
        }
        if (image) CGImageRelease(image);
        if (provider) CGDataProviderRelease(provider);
        if (data) CFRelease(data);
        if (ctx) CGContextRelease(ctx);
        CGColorSpaceRelease(gray);
    }
    pthread_mutex_unlock(&art_lock);
    return drawn;
}

static int ps_hook(const void *bindings, unsigned cp, uint8_t *pixels, unsigned width, unsigned height, size_t stride) {
    if (bindings && hb_state(HB_PS_PROMPTS) > 0) {
        const int cell = cell_ok(cp, pixels, width, height, stride);
        if (cell) art_learn(cp, pixels, width, height, stride);
        int device; memcpy(&device, bindings, sizeof device);
        if (device == PROMPT_PLAYSTATION) {
            if (hb_layout_glyph_default(cp)) return 0;
            if (cell && art_draw_moved(cp, pixels, width, height, stride)) return 1;
        }
    }
    return prompt_original(bindings, cp, pixels, width, height, stride);
}

/* An instruction that reads the pc (a branch, adr / adrp, a literal load) cannot move to the trampoline. */
static int pc_relative(uint32_t w) {
    return (w & 0x7c000000u) == 0x14000000u || (w & 0x1f000000u) == 0x10000000u || (w & 0x3b000000u) == 0x18000000u ||
           (w & 0x7e000000u) == 0x34000000u || (w & 0x7e000000u) == 0x36000000u || (w & 0xff000010u) == 0x54000000u;
}
/* main executable's code: a private copy of the page, written, executable again. */
static int text_write(uint8_t *at, const void *bytes, size_t n) {
    const mach_vm_address_t page = (mach_vm_address_t)(uintptr_t)at & ~(mach_vm_address_t)(getpagesize() - 1);
    const mach_vm_size_t size = (mach_vm_size_t)(at + n - (uint8_t *)(uintptr_t)page);
    if (mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY) != KERN_SUCCESS) return 0;
    memcpy(at, bytes, n);
    mach_vm_protect(mach_task_self(), page, size, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
    sys_icache_invalidate(at, n);
    return 1;
}

void hb_prompts_install(void) {
    if (hb_env_off(HB_PS_PROMPTS)) { fprintf(stderr, "[homebrew] PlayStation prompts: off (TOTK_PS_PROMPTS=0)\n"); return; }
    const char *mods = getenv("TOTK_ROMFS_MODS"); char path[4096];
    if (!mods || !*mods || !strcmp(mods, "0") || snprintf(path, sizeof path, "%s/Font/Font.Nin_NX_NVN.bfarc.zs", mods) >= (int)sizeof path || access(path, R_OK)) {
        hb_set_not_applicable(HB_PS_PROMPTS, "no button icon mod in the mods folder");
        fprintf(stderr, "[homebrew] PlayStation prompts: no button icon mod (Font/Font.Nin_NX_NVN.bfarc.zs) in the mods folder; the live prompts draw their own\n");
        return;
    }
    if (stat(path, &art_key) == 0) {   /* the art kept for this icon mod file */
        snprintf(art_path, sizeof art_path, "%s/Library/Application Support/MacNativeGames/TOTK/homebrew/prompt-art.bin", getenv("HOME") ? getenv("HOME") : "");
        art_load();
    }
    uint8_t *target = hb_upstream("runtime_prompt_draw");
    if (!target) { hb_unavailable(HB_PS_PROMPTS, "this upstream has no runtime_prompt_draw"); return; }
    uint32_t head[4]; memcpy(head, target, sizeof head);
    for (int i = 0; i < 4; i++) if (pc_relative(head[i])) {
        fprintf(stderr, "[homebrew] PlayStation prompts: runtime_prompt_draw starts with a pc-relative instruction (%08x); off\n", head[i]);
        hb_unavailable(HB_PS_PROMPTS, "upstream's prompt code changed shape"); return;
    }
    mach_vm_address_t tramp = 0;
    if (mach_vm_allocate(mach_task_self(), &tramp, 0x4000, VM_FLAGS_ANYWHERE) != KERN_SUCCESS) { hb_unavailable(HB_PS_PROMPTS, "no memory"); return; }
    uint32_t t[8] = {head[0], head[1], head[2], head[3], 0x58000050u /* ldr x16, #8 */, 0xd61f0200u /* br x16 */, 0, 0};
    { const uint64_t back = (uint64_t)(uintptr_t)(target + 16); memcpy(&t[6], &back, 8); }
    memcpy((void *)(uintptr_t)tramp, t, sizeof t);
    mach_vm_protect(mach_task_self(), tramp, 0x4000, FALSE, VM_PROT_READ | VM_PROT_EXECUTE);
    sys_icache_invalidate((void *)(uintptr_t)tramp, sizeof t);
    prompt_original = (prompt_draw_fn)(uintptr_t)tramp;
    uint32_t jump[4] = {0x58000050u /* ldr x16, #8 */, 0xd61f0200u /* br x16 */, 0, 0};
    const uint64_t to = (uint64_t)(uintptr_t)ps_hook; memcpy(&jump[2], &to, 8);
    if (!text_write(target, jump, sizeof jump)) { hb_unavailable(HB_PS_PROMPTS, "upstream's code could not be written"); return; }
    hb_installed(HB_PS_PROMPTS);
    fprintf(stderr, "[homebrew] PlayStation prompts: the icon mod's own buttons where the live prompts would draw PlayStation ones (runtime_prompt_draw hooked)\n");
}
