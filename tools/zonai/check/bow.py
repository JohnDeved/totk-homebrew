"""The bow fuse: fused from the menu, its cost once, its arrows, its icon; reloaded and unloaded with its fuse kept."""

from __future__ import annotations

import re
import time
from typing import TYPE_CHECKING

from zonai.check.util import between
from zonai.game import ask_socket, send

if TYPE_CHECKING:
    from pathlib import Path

BOW_STATUS = re.compile(r"bow's material (\S+) \((\d+) in the pouch\), on the arrow (\S+) ")


BOW_SITES = {  # bow_fuse's hooks and replaced functions: the game's own words
    0x4DAA94: 0xD10143FF,
    0x1D1FDF8: 0x97C10B58,
    0x1D1FA58: 0x940DEF3F,
    0x1D1FFD4: 0x940DE1B7,
    0x1C95A2C: 0x94100B21,
    0x16FAC0: 0x340007E3,
    0x6E8E88: 0xD10103FF,
    0x6E76D0: 0xD10143FF,
    0x19F9D4: 0xD10103FF,
    0x2A9E5AC: 0xA9BC7BFD,
    0x9EEE70: 0xD10103FF,
    0x1B02F8: 0xD10103FF,
    0x2093E7C: 0xD10443FF,
    0x2093FC4: 0x97FFFCC6,
    0x2114184: 0x350031D5,
    0x2177088: 0x35000208,
    0x217830C: 0xD61F0140,
    0x20AB6C8: 0xD10203FF,
    0x20D4E40: 0x97AB3D20,
    0xCE22C0: 0x97FB0800,
    0x2176BE0: 0xA9BA7BFD,
    0x217B5FC: 0xFC1C0FE8,
}


BOW_SHARED = (
    0x57592C  # the save file's open: bow_fuse's and the SDK's hook (chained), the SDK's alone once bow_fuse is out
)


BOW_FUSED = re.compile(r"bow_fuse: (\S+) \(place (\d+)\) fused with (\S+), icon (-?\d+)")


BOW_PLACE = re.compile(r"bow_fuse: place (\d+) \S+ life -?\d+( equipped)?(, fused with (\S+))?")


def bow_pad(out: Path, plan: str, wait: float) -> None:
    """Buttons held for the game (the socket's pad), then a wait."""
    ask_socket(out / "settings/zonai/dev.sock", f"pad {plan}")
    time.sleep(wait)


def bow_status(out: Path, cmds: Path) -> None:
    """The bow's state ("bowfuse": logged on the game's thread while aiming)."""
    bow_pad(out, "zr 1.8 then zr+b 0.3 then b 0.3", 1.2)
    send(cmds, "bowfuse", 2)


def bow_phase(out: Path, cmds: Path) -> None:
    """Bow fuse: the menu's material fused with ZL (cost 2), then two shots, a put-away and a draw ended unused."""
    send(cmds, "mark fuse")
    send(cmds, "value bow_fuse.cost 2", 1)
    bow_pad(out, "zr 1.2 then zr+up 1.6 then zr 1.5 then zr+zl 0.3 then zr 0.8 then zr+b 0.3 then b 0.3", 8)
    bow_status(out, cmds)
    send(cmds, "mark shots")
    bow_pad(out, "zr 1.5 then none 1.5 then zr 1.5 then none 1.5", 7)
    bow_pad(out, "zr 1.5 then zr+b 0.3 then b 0.3", 3)
    bow_pad(out, "zr 1.2 then zr+up 1.6 then zr+up 0.8 then none 2.5 then zr+b 0.3 then b 0.3", 8)
    bow_status(out, cmds)
    send(cmds, "mark bowdone", 1)


def bow_reload_phase(out: Path, cmds: Path) -> None:
    """Bow fuse reloaded (the fuse kept), unloaded (its sites' words), back from its start version (the fuse kept)."""
    send(cmds, "mark bowreload")
    send(cmds, f"reload! {out / 'mods/bow_fuse.dylib'}", 3)
    bow_status(out, cmds)
    send(cmds, "mark bowunload")
    send(cmds, "unload bow_fuse", 2)
    for site in BOW_SITES:
        send(cmds, f"word {site:x}", 0.5)
    send(cmds, "patches", 1)
    send(cmds, "mark bowstart")
    send(cmds, "start bow_fuse", 3)
    bow_status(out, cmds)
    send(cmds, "mark bowend", 1)


def fused_material(text: str) -> str:
    """The material the bow phase fused ("" for none)."""
    fused = BOW_FUSED.search(between(text, "fuse", "shots"))
    return fused.group(3) if fused else ""


def only_equipped_fused(text: str) -> bool:
    """The status after the fuse: one bow fused, the equipped one (its place in the pouch, not its kind)."""
    places = BOW_PLACE.findall(between(text, "fuse", "shots"))
    fused = [p for p in places if p[3]]
    return len(fused) == 1 and fused[0][1] == " equipped" and len(places) > 1


def icon_made(text: str, out: Path) -> bool:
    """The fused bow's captured icon written where the pause menu loads it."""
    fused = BOW_FUSED.search(between(text, "fuse", "shots"))
    if fused is None:
        return False
    return (out / f"profile/cache/0/icon/Bow_{int(fused.group(4)):03d}.png").is_file()


def bow_checks(text: str, out: Path) -> dict[str, bool]:
    """Bow fuse: one bow fused, its cost taken once, its icon made, then none for its arrows."""
    before = BOW_STATUS.findall(between(text, "fuse", "shots"))
    after = BOW_STATUS.findall(between(text, "shots", "bowdone"))
    material = fused_material(text)
    return {
        "bow fuse: ZL fuses the menu's material, its cost taken": bool(material),
        "bow fuse: that bow fused (its place), not its kind": only_equipped_fused(text),
        "bow fuse: its captured icon made": icon_made(text, out),
        "bow fuse: the bow's arrows carry it": bool(after) and after[-1][0] == material and after[-1][2] == material,
        "bow fuse: none taken over two shots, a put-away and an unused draw": (
            bool(before) and bool(after) and before[-1][0] == material and before[-1][1] == after[-1][1]
        ),
    }


def bow_reload_checks(text: str) -> dict[str, bool]:
    """Bow fuse across a reload, an unload and its start version."""
    material = fused_material(text)
    reloaded = BOW_STATUS.findall(between(text, "bowreload", "bowunload"))
    unloaded = between(text, "bowunload", "bowstart")
    started = between(text, "bowstart", "bowend")
    back = BOW_STATUS.findall(started)
    return {
        "bow fuse: a forced reload keeps the bow's material": (
            "bow_fuse: generation 2 in" in between(text, "bowreload", "bowunload")
            and bool(material)
            and bool(reloaded)
            and reloaded[-1][0] == material
        ),
        "bow fuse unloaded: its sites the game's own again": all(
            f"main+{site:#x}: the game's own again" in unloaded and f"main+{site:#x} {word:08x}" in unloaded
            for site, word in BOW_SITES.items()
        ),
        "bow fuse unloaded: the save file's open hooked by the SDK alone": (
            f"patches main+{BOW_SHARED:#x} hook: sdk/sdk\n" in unloaded.replace("\r", "")
        ),
        "bow fuse back from its start version, the bow's material kept": (
            "bow_fuse: generation 3 in" in started and bool(material) and bool(back) and back[-1][0] == material
        ),
    }
