/* PlayStation button prompts as the player's button icon mod draws them (HB_PS_PROMPTS). Upstream's live prompts redraw
   every button glyph as a generic keycap (runtime_prompt_draw, exported); over a button icon mod's PlayStation artwork
   that shows squashed ovals and a stick's tilt as "R3". The entry of runtime_prompt_draw jumps here: on a PlayStation
   pad, a glyph that names the same buttons with the player's layout as with the default one -- the buttons the icon
   mod's glyph already shows -- keeps the font's own glyph (0, upstream's "nothing to draw": the renderer leaves the
   game's pixels); everything else, a remapped button's glyph included, goes on to upstream's drawing unchanged.
   What it takes from upstream: the function (by its exported name; the arguments go on as they came) and the prompt
   device, the first field of the bindings it is handed. Which buttons a glyph names comes from the player's
   controls.txt and fixed copies of upstream's parsers (layout.c), so an upstream update needs no new build; and since it
   never draws, a changed signature could at worst keep a glyph the game's own. Available when the mods folder has a
   button icon mod (Font/Font.Nin_NX_NVN.bfarc.zs). */
#import <Foundation/Foundation.h>
#include "hb.h"
#include "layout.h"
#include "prompt_bindings.h"   /* PROMPT_PLAYSTATION (third_party/macnativegames) */
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <unistd.h>

typedef int (*prompt_draw_fn)(const void *, unsigned, uint8_t *, unsigned, unsigned, size_t);
static prompt_draw_fn prompt_original;   /* the trampoline: upstream's first four instructions, then the rest of it */

static int ps_hook(const void *bindings, unsigned cp, uint8_t *pixels, unsigned width, unsigned height, size_t stride) {
    if (bindings && hb_state(HB_PS_PROMPTS) > 0) {
        int device; memcpy(&device, bindings, sizeof device);
        if (device == PROMPT_PLAYSTATION && hb_layout_glyph_default(cp)) return 0;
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
