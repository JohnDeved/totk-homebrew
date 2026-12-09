"""The libraries the reload tests load: a broken cart_surf, a test mod, an old-ABI one, a freecam from elsewhere."""

from __future__ import annotations

import shutil
from typing import TYPE_CHECKING

from zonai.common import ROOT, run, say
from zonai.install import build_lib

if TYPE_CHECKING:
    from pathlib import Path

TEST_MOD = """#include <zonai/zonai.h>
static const ZNHost *H; static unsigned n;
static void each(ZNContext *c) { (void)c; if (++n % 300 == 1) H->log("test_mod: hook ran %u times", n); }
ZN_MOD(test_mod, 90, "test_mod", "Test mod", "Test", NULL) { H = h; return h->hook(0x62882c, each); }
ZN_MOD(test_parent, 91, "test_parent", "Test parent (its install fails)", "Test", NULL) { return 0; }
ZN_MOD(test_child, 92, "test_child", "Test child", "Test", "test_parent") { return 1; }
"""


OLD_ABI = """__attribute__((visibility("default"))) const int hb_abi = 2;  /* built before Zonai Hook */
__attribute__((visibility("default"))) const void *hb_module(int *n) { *n = 0; return 0; }
"""


CART_EXPECT = (
    'ZN_AFTER("shield_surf_wear_load"'  # cart_surf's first site: broken (a name not in the mapping) for the refusal
)


CART_SITE, CART_WORD = 0x2B5054, 0xBD0057E0  # its after hook's place (the game's str s0, [sp, #0x54] there)


def build_variants(out: Path) -> Path:
    """The reload tests' libraries.

    A broken cart_surf, a test mod, an old-ABI one, a korok and a freecam from elsewhere (the freecam another byte, in
    a folder with a space).
    """
    var = out / "variants"
    for d in ("bad", "test", "old", "dev", "dev builds", "sdk"):
        (var / d).mkdir(parents=True, exist_ok=True)
    cart = (ROOT / "mods/cart_surf.c").read_text()
    if CART_EXPECT not in cart:
        say(f"cart_surf.c has no {CART_EXPECT}: the refusal test needs it", 1)
    (var / "bad/cart_surf.c").write_text(cart.replace(CART_EXPECT, CART_EXPECT.replace("_load", "_gone")))
    (var / "test/test_mod.c").write_text(TEST_MOD)
    (var / "old/old.c").write_text(OLD_ABI)
    freecam = (ROOT / "mods/freecam.c").read_text() + '__attribute__((used)) static const char variant[] = "dev";\n'
    (var / "dev builds/freecam.c").write_text(freecam)
    shutil.copy2(out / "mods/korok.dylib", var / "dev/korok-1.dylib")
    old = run("xcrun", "clang", "-arch", "arm64", "-dynamiclib", var / "old/old.c", "-o", var / "old/old.dylib")
    built = [
        build_lib(var / "bad/cart_surf.c", var / "bad/cart_surf.dylib"),
        build_lib(var / "test/test_mod.c", var / "test/test_mod.dylib"),
        build_lib(var / "dev builds/freecam.c", var / "dev builds/freecam.dylib"),
        build_lib(ROOT / "tests/mods/svc_a.c", var / "sdk/svc_a.dylib"),
        build_lib(ROOT / "tests/mods/svc_b.c", var / "sdk/svc_b.dylib"),
        old.returncode == 0,
    ]
    if not all(built):
        say("the test variants do not build")
    return var
