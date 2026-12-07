/* PlayStation button prompts as the player's button icon mod draws them (HB_PS_PROMPTS). Upstream's live prompts redraw
   every button glyph as a generic keycap (runtime_prompt_draw, exported); over a button icon mod's PlayStation artwork
   that shows squashed ovals and a stick's tilt as "R3". The entry of runtime_prompt_draw jumps here: a PlayStation glyph
   whose buttons are the ones the default controller layout gives it -- the ones the icon mod's glyph already shows --
   keeps the font's own glyph (0: the renderer leaves those pixels as the game drew them); a remapped one is drawn in the
   mod's proportions (a round disc, thin ✕ ○ □ △, rounded L1 / R1); anything else is upstream's.
   This is the mod that leans on upstream's internals: the bindings it is handed (PromptBindings) come from upstream's
   headers, so it runs only with the upstream commit the library was built against (TOTK_SOURCE_COMMIT); tools/update.py
   builds the library again with each upstream update. Available when the mods folder has a button icon mod
   (Font/Font.Nin_NX_NVN.bfarc.zs). */
#import <CoreText/CoreText.h>
#import <Foundation/Foundation.h>
#include "hb.h"
#include "prompt_bindings.h"
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <unistd.h>

#ifndef HB_UPSTREAM_COMMIT
#define HB_UPSTREAM_COMMIT "unknown"
#endif

typedef int (*prompt_draw_fn)(const PromptBindings *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static prompt_draw_fn prompt_original;   /* the trampoline: upstream's first four instructions, then the rest of it */

static int ps_is_default(const PromptBindings *b, unsigned cp, const PromptIcon *icon) {
    PromptBindings def = *b; uint8_t modes[CONTROLLER_BUTTONS];
    controller_map_default(def.controller, modes);
    PromptIcon want;
    if (!prompt_resolve(&def, cp, &want) || want.count != icon->count) return 0;
    for (unsigned i = 0; i < icon->count; i++) if (want.input[i] != icon->input[i]) return 0;
    return 1;
}
static void ps_label(CGContextRef ctx, CGRect box, NSString *label) {
    CTFontRef font = CTFontCreateWithName(CFSTR("Helvetica-Bold"), box.size.height * .5, NULL);
    NSDictionary *attrs = @{(__bridge id)kCTFontAttributeName: (__bridge id)font,
                            (__bridge id)kCTForegroundColorAttributeName: (__bridge id)CGColorGetConstantColor(kCGColorBlack)};
    CTLineRef line = CTLineCreateWithAttributedString((__bridge CFAttributedStringRef)[[NSAttributedString alloc] initWithString:label attributes:attrs]);
    CGRect ink = CTLineGetBoundsWithOptions(line, kCTLineBoundsUseGlyphPathBounds);
    CGFloat scale = ink.size.width > 0 && ink.size.height > 0 ? fmin(box.size.width * .64 / ink.size.width, box.size.height * .46 / ink.size.height) : 1;
    CGContextSaveGState(ctx);
    CGContextTranslateCTM(ctx, CGRectGetMidX(box) - (ink.origin.x + ink.size.width / 2) * scale, CGRectGetMidY(box) - (ink.origin.y + ink.size.height / 2) * scale);
    CGContextScaleCTM(ctx, scale, scale); CGContextSetTextPosition(ctx, 0, 0); CTLineDraw(line, ctx);
    CGContextRestoreGState(ctx); CFRelease(line); CFRelease(font);
}
static void ps_button(CGContextRef ctx, CGRect cell, int input) {
    static NSString *const labels[] = {@"", @"", @"", @"", @"L3", @"R3", @"L1", @"R1", @"L2", @"R2", @"≡", @"▣", @"←", @"↑", @"→", @"↓", @"Pad"};
    const CGFloat d = fmin(cell.size.width, cell.size.height), cx = CGRectGetMidX(cell), cy = CGRectGetMidY(cell);
    CGContextSetGrayFillColor(ctx, 1, 1);
    if ((input >= 6 && input <= 9) || input == 16) {
        const CGFloat h = d * .8, w = fmin(cell.size.width, h * 1.6);
        CGRect r = CGRectMake(cx - w / 2, cy - h / 2, w, h);
        CGPathRef path = CGPathCreateWithRoundedRect(r, h * .3, h * .3, NULL);
        CGContextAddPath(ctx, path); CGContextFillPath(ctx); CGPathRelease(path);
        ps_label(ctx, r, labels[input]);
        return;
    }
    CGContextFillEllipseInRect(ctx, CGRectMake(cx - d / 2, cy - d / 2, d, d));
    const CGFloat s = d * .24;
    CGContextSetGrayStrokeColor(ctx, 0, 1); CGContextSetLineWidth(ctx, d * .085);
    CGContextSetLineCap(ctx, kCGLineCapRound); CGContextSetLineJoin(ctx, kCGLineJoinRound);
    switch (input) {
        case 0:
            CGContextMoveToPoint(ctx, cx - s, cy - s); CGContextAddLineToPoint(ctx, cx + s, cy + s);
            CGContextMoveToPoint(ctx, cx - s, cy + s); CGContextAddLineToPoint(ctx, cx + s, cy - s); CGContextStrokePath(ctx); break;
        case 1: CGContextStrokeEllipseInRect(ctx, CGRectMake(cx - s, cy - s, 2 * s, 2 * s)); break;
        case 2: CGContextStrokeRect(ctx, CGRectMake(cx - s * .9, cy - s * .9, 1.8 * s, 1.8 * s)); break;
        case 3:
            CGContextMoveToPoint(ctx, cx, cy + s * 1.05); CGContextAddLineToPoint(ctx, cx + s * 1.05, cy - s * .75);
            CGContextAddLineToPoint(ctx, cx - s * 1.05, cy - s * .75); CGContextClosePath(ctx); CGContextStrokePath(ctx); break;
        default:
            if (input >= 0 && input < (int)(sizeof labels / sizeof *labels)) ps_label(ctx, CGRectMake(cx - d / 2, cy - d / 2, d, d), labels[input]);
    }
}
/* -1 upstream's; 0 keep the game's glyph; 1 drawn here. */
static int ps_draw(const PromptBindings *b, unsigned cp, uint8_t *pixels, unsigned width, unsigned height, size_t stride) {
    PromptIcon icon;
    if (!pixels || !width || !height || stride < width || !prompt_resolve(b, cp, &icon)) return -1;
    if (icon.device != PROMPT_PLAYSTATION) return -1;
    if (ps_is_default(b, cp, &icon)) return 0;
    @autoreleasepool {
        CGColorSpaceRef gray = CGColorSpaceCreateDeviceGray();
        CGContextRef ctx = CGBitmapContextCreate(pixels, width, height, 8, stride, gray, (CGBitmapInfo)kCGImageAlphaNone);
        CGColorSpaceRelease(gray);
        if (!ctx) return -1;
        CGContextSetGrayFillColor(ctx, 0, 1); CGContextFillRect(ctx, CGRectMake(0, 0, width, height));
        const CGFloat margin = fmax(1, fmin(width, height) * .04);
        const CGRect box = CGRectInset(CGRectMake(0, 0, width, height), margin, margin);
        for (unsigned i = 0; i < icon.count; i++) {
            CGRect cell = box;
            if (icon.count == 2) { cell.size.width = box.size.width * .47; cell.origin.x += i * box.size.width * .53; }
            if (icon.count == 4) {
                const CGFloat w = box.size.width / 3, h = box.size.height / 2;
                cell = CGRectMake(box.origin.x + (i ? i - 1 : 1) * w, box.origin.y + (i ? 0 : h), w * .92, h * .92);
            }
            ps_button(ctx, cell, icon.input[i]);
        }
        CGContextRelease(ctx);
    }
    return 1;
}
static int ps_hook(const PromptBindings *b, unsigned cp, uint8_t *pixels, unsigned width, unsigned height, size_t stride) {
    if (hb_state(HB_PS_PROMPTS) > 0) { const int r = ps_draw(b, cp, pixels, width, height, stride); if (r >= 0) return r; }
    return prompt_original(b, cp, pixels, width, height, stride);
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
    const char *app = getenv("TOTK_SOURCE_COMMIT");
    if (app && *app && strncmp(app, HB_UPSTREAM_COMMIT, 7)) {
        fprintf(stderr, "[homebrew] PlayStation prompts: built against upstream %s, the app runs %s; off until the library is built again (tools/update.py)\n", HB_UPSTREAM_COMMIT, app);
        hb_unavailable(HB_PS_PROMPTS, "the library was built for another upstream; update it"); return;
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
