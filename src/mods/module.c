/* The mods module: every MOD(...) in src/mods/ lands in the __DATA,hb_mods section; the loader asks for them here. */
#include "../hb.h"
#include <dlfcn.h>
#include <mach-o/getsect.h>
__attribute__((visibility("default"))) const HBMod *hb_module(int *n) {
    Dl_info d; unsigned long size = 0; dladdr((const void *)hb_module, &d);
    const HBMod *m = (const HBMod *)(const void *)getsectiondata(d.dli_fbase, "__DATA", "hb_mods", &size);
    *n = (int)(size / sizeof *m); return m;
}
