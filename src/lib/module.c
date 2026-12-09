/* Linked into every mod library: its ABI, its host (hb_host), and its MOD(...) registrations (the __DATA,hb_mods
   section of this image). */
#include <homebrew/hb.h>

#include <dlfcn.h>
#include <mach-o/getsect.h>
__attribute__((visibility("default"))) const int hb_abi = HB_ABI;
const HBHost *hb_host; /* set by MOD before an install runs */

__attribute__((visibility("default"))) const HBMod *hb_module(int *n) {
    Dl_info d;
    unsigned long size = 0;
    dladdr((const void *)hb_module, &d);
    const HBMod *m = (const HBMod *)(const void *)getsectiondata(d.dli_fbase, "__DATA", "hb_mods", &size);
    *n = (int)(size / sizeof *m);
    return m;
}
