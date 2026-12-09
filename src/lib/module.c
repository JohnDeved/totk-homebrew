/* Linked into every mod library: its ABI, its host (zn_host), and its ZN_MOD(...) registrations (the __DATA,zn_mods
   section of this image). */
#include <zonai/zonai.h>

#include <dlfcn.h>
#include <mach-o/getsect.h>
__attribute__((visibility("default"))) const int zn_abi = ZN_ABI;
const ZNHost *zn_host; /* set by MOD before an install runs */

__attribute__((visibility("default"))) const ZNMod *zn_module(int *n) {
    Dl_info d;
    unsigned long size = 0;
    dladdr((const void *)zn_module, &d);
    const ZNMod *m = (const ZNMod *)(const void *)getsectiondata(d.dli_fbase, "__DATA", "zn_mods", &size);
    *n = (int)(size / sizeof *m);
    return m;
}
