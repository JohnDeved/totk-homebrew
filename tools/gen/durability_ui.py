#!/usr/bin/env python3.14
r"""The durability mod's layouts: the game's own UI archive with panes added, as a RomFS mod.

mods/durability.c fills the panes in; the archive sits beside the player's other RomFS mods.

tools/gen/durability_ui.py <install|reload|remove|build> [--mods <dir>] (Python 3.14: romfs.py, layout.py, live.py)
  install   the archive UI/LayoutArchive/Common... rebuilt from the player's own (their mod's, else the game's) with the
            panes below, and the resource size table's entry for it set (System/Resource/...): both into the RomFS mods
            folder (default <data>/mods/v143), their originals kept in <data>/zonai/romfs/originals first
  reload    install, with the game running: its layouts also written into the game's copy of the archive in memory
            (tools/re/live.py); System > To Title Screen and Continue builds the inventory from them, no restart. A
            layout may grow by ROOM bytes (each has that much after it); past that, or for one new, restart the game
  remove    the originals back (the files the game had there before, or none)
  build     the archive and the table into --out (default build/durability_ui), nothing installed

The panes (each made from the layout's own, so the game's fonts, colours and look):
  PaDurWheel_00 (new)                    the stamina wheel itself (PaStaminaGauge_00): its first ring and its dark
                                         track alone, its panes and materials renamed, without its groups and
                                         animations (as the game's layouts without any), its own name, about 40%
                                         its size, in the UI's cream. Its ring is drawn by the game's own shader
                                         (CircleGaugeThreshold_00), filled to the pane's __CUS_Vec2_0
  PaIconBtnLight_01 (an inventory cell)  Pa_DurWheel_00 (hidden), that wheel; the mod places, fills and colours it
  PlayerStatus3D_00 (the HUD by Link)    Pa_DurHud_00 (hidden), that wheel again, under the stamina wheel inside its
                                         N_StaminaGauge_00 (which the game moves with Link): the mod shows it when the
                                         equipped weapon, bow or shield loses durability
  PaPauseInfoParamDur_00 (new)           the attack box (PaPauseInfoParam_00) with the Durability Up icon (its arrow
                                         orange) and a plate wide enough for "23/40" (T_OldNum_00)
  PaPouchContentInfo_00 (the details)    Pa_WeaponParam_02 (hidden), that box, after the attack box in its row
"""

from __future__ import annotations

import argparse
import hashlib
import shutil
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py, layout.py
import layout
import live
import romfs

ARCHIVE = "UI/LayoutArchive/Common.Product.140.Nin_NX_NVN.blarc"
TABLE = "System/Resource/ResourceSizeTable.Product.143.Nin_NX_NVN.rsizetable"
DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK"
ORIGINALS = DATA / "zonai/romfs/originals"
DUR_LAYOUT = "PaPauseInfoParamDur_00"
ICON = "BonusIcon72_DiamondUp_00^w"  # the Durability Up bonus's icon
ARROW = 0xFFBE2800  # its arrow orange (the material's black: RGB the arrow's, alpha 0 the background's)

WHEEL_LAYOUT = "PaDurWheel_00"
CREAM = 0xFFFCC6FF  # the game's text cream (orange when low and red when nearly broken are the mod's)
WHEEL_SCALE = 0.42  # the stamina ring (82 px) to a cell's (about 34 px)
WHEEL_SIZE = (82.0, 82.0)  # the stamina ring's
WHEEL_DROP = (  # the stamina wheel's panes not kept: its other rings, its glows, recovery, charge and birth effects
    "P_BaseGaugeWhite_00",
    "P_BaseGaugeWhite_01",
    "P_BaseGaugeWhite_02",
    "P_BaseGauge_01",
    "P_BaseGauge_02",
    "P_GaugeMain_01",
    "P_GaugeMain_02",
    "N_Recover_00",
    "N_Speed_00",
    "N_Glow_00",
    "N_GaugeCharge_00",
    "N_Born_00",
)
WHEEL_NAMES = {  # the kept panes (and their materials), renamed: the game binds animations by name, parts' panes too
    "N_InOut_00": "N_DwInOut_00",
    "N_Base_00": "N_DwBase_00",
    "P_BaseGauge_00": "P_DwTrack_00",
    "N_Gauge_00": "N_DwGauge_00",
    "N_Main_00": "N_DwMain_00",
    "P_GaugeMain_00": "P_DwFill_00",
}
LYT_NAME = 0x1C  # lyt1: the layout's own name (after its sizes)
FILL_DATA = {  # the fill's shader values (its pane's extended user data): full (Vec2_0.x, the mod's), capped at 1.01
    "__CUS_Vec2_0": (1.0, 0.0),
    "__CUS_Vec2_1": (0.0, 1.01),
}
ROOM = 4096  # bytes after each of the mod's layouts in the archive: room to grow when reloaded in memory
PLATE_W = 100.0  # the durability box's plate ("23/40"; the attack box's is 64)


def wheel_layout(base: bytes) -> bytes:
    """PaDurWheel_00: the stamina wheel's first ring on its track, renamed, scaled, centred, its fill cream."""
    flyt = layout.Flyt(base)
    for name in WHEEL_DROP:
        i = flyt.find(name)
        del flyt.sections[i : flyt.after_pane(i)]
    kinds = [bytes(sec[:4]) for sec in flyt.sections]
    del flyt.sections[kinds.index(b"grs1") : kinds.index(b"gre1") + 1]  # its groups (RootGroup alone kept)
    at = flyt.sections.index(flyt.section(b"lyt1"))
    if flyt.sections[at + 1][:4] == b"usd1":  # its animations' list: the game loads each for every copy (its groups
        del flyt.sections[at + 1]  # gone, it closed the game); the game's own layouts without animations have none
    flyt.sections[at] = layout.section(b"lyt1", bytes(flyt.sections[at][8:LYT_NAME]) + WHEEL_LAYOUT.encode() + b"\0")
    mats = flyt.materials()
    for old, new in WHEEL_NAMES.items():
        sec = flyt.pane(old)
        layout.set_pane(sec, name=new, visible=True)
        if sec[:4] == b"pic1":
            mats[struct.unpack_from("<H", sec, 0x64)[0]][:0x1C] = new.encode().ljust(0x1C, b"\0")
    fill = mats[struct.unpack_from("<H", flyt.pane("P_DwFill_00"), 0x64)[0]]
    struct.pack_into(">II", fill, 0x24, CREAM & ~0xFF, CREAM)  # black (its alpha clear) and white: the ring's colour
    flyt.set_materials(mats)
    data = flyt.sections[flyt.find("P_DwFill_00") + 1]
    for name, values in FILL_DATA.items():
        layout.set_user_floats(data, name, values)
    struct.pack_into("<2f", flyt.pane("N_DwInOut_00"), layout.SCALE, WHEEL_SCALE, WHEEL_SCALE)
    return flyt.build()


def wheel_part(like: bytearray, name: str, at: tuple[float, float]) -> bytearray:
    """A part pane holding the wheel (PaDurWheel_00), hidden till the mod shows it.

    Made like another part's pane, without property overrides; its alpha is its children's.
    """
    part = layout.section(
        b"prt1", bytes(like[8:0x54]) + struct.pack("<I2f", 0, 1.0, 1.0) + WHEEL_LAYOUT.encode() + b"\0"
    )
    size = (WHEEL_SIZE[0] * WHEEL_SCALE, WHEEL_SIZE[1] * WHEEL_SCALE)
    layout.set_pane(part, name=name, visible=False, origin=0, at=at, size=size)
    part[8] |= layout.FLAG_INFLUENCED_ALPHA
    return part


def cell(flyt: layout.Flyt) -> None:
    """Pa_DurWheel_00 under the cell's content."""
    flyt.add_child("N_Invalid_02", [wheel_part(flyt.pane("Pa_SpIcon_00"), "Pa_DurWheel_00", (-52.0, -52.0))])


def hud(flyt: layout.Flyt) -> None:
    """Pa_DurHud_00 in the stamina wheel's pane, before (under) the stamina wheel, clear till the mod fades it in."""
    part = layout.set_pane(wheel_part(flyt.pane("Pa_StaminaGauge_00"), "Pa_DurHud_00", (0.0, 0.0)), alpha=0)
    at = flyt.find("Pa_StaminaGauge_00")
    flyt.sections[at:at] = [part]


def durability_box(base: bytes) -> bytes:
    """PaPauseInfoParamDur_00: the attack box with the Durability Up icon and a wider plate."""
    flyt = layout.Flyt(base)
    icon = flyt.add_texture(ICON)
    mats = flyt.materials()
    m = mats[flyt.material_index("P_Icon_00")]
    struct.pack_into("<H", m, 0x2C, icon)
    struct.pack_into(">I", m, 0x24, ARROW)  # the mask's dark part: the arrow, its alpha the background's (clear)
    flyt.set_materials(mats)
    grow = PLATE_W - 64
    for name in ("P_Base_00", "T_OldNum_00", "A_AlignAll_00"):
        p = flyt.pane(name)
        w, h = struct.unpack_from("<2f", p, layout.SIZE)
        layout.set_pane(p, size=(w + grow, h))
    a = flyt.pane("A_AlignAll_00")
    x, y = struct.unpack_from("<2f", a, layout.TRANSLATE)
    layout.set_pane(a, at=(x + grow / 2, y))
    return flyt.build()


def details(flyt: layout.Flyt) -> None:
    """Pa_WeaponParam_02 (the durability box, hidden till the mod shows it) after the attack box."""
    i = flyt.find("Pa_WeaponParam_00")
    j = flyt.after_pane(i)
    part = bytearray(flyt.sections[i])
    count = struct.unpack_from("<I", part, 0x54)[0]
    names_at = 0x60 + 0x28 * count
    body = bytes(part[8:names_at]) + DUR_LAYOUT.encode() + b"\0"
    part = layout.section(b"prt1", body)
    w, h = struct.unpack_from("<2f", part, layout.SIZE)
    layout.set_pane(part, name="Pa_WeaponParam_02", visible=False, size=(w + PLATE_W - 64, h))
    flyt.add_after("Pa_WeaponParam_00", [part, *[bytearray(s) for s in flyt.sections[i + 1 : j]]])


def build(archive: bytes, table: bytes) -> tuple[bytes, bytes, int]:
    """The archive with the panes (decompressed in), its zstd frame and the size table with its entry set."""
    files, aligns, start = layout.sarc_read(archive)
    c = layout.Flyt(files["blyt/PaIconBtnLight_01.bflyt"])
    cell(c)
    files["blyt/PaIconBtnLight_01.bflyt"] = c.build()
    h = layout.Flyt(files["blyt/PlayerStatus3D_00.bflyt"])
    hud(h)
    files["blyt/PlayerStatus3D_00.bflyt"] = h.build()
    files[f"blyt/{WHEEL_LAYOUT}.bflyt"] = wheel_layout(files["blyt/PaStaminaGauge_00.bflyt"])
    aligns[f"blyt/{WHEEL_LAYOUT}.bflyt"] = aligns["blyt/PaStaminaGauge_00.bflyt"]
    files[f"blyt/{DUR_LAYOUT}.bflyt"] = durability_box(files["blyt/PaPauseInfoParam_00.bflyt"])
    aligns[f"blyt/{DUR_LAYOUT}.bflyt"] = aligns["blyt/PaPauseInfoParam_00.bflyt"]
    d = layout.Flyt(files["blyt/PaPouchContentInfo_00.bflyt"])
    details(d)
    files["blyt/PaPouchContentInfo_00.bflyt"] = d.build()
    out = layout.sarc_write(files, aligns, start, dict.fromkeys(OURS, ROOM))
    return out, layout.restbl_set(table, ARCHIVE, len(out) + layout.RESTBL_SLACK), len(out)


OURS = (  # the archive's members the mod changes or adds
    f"blyt/{WHEEL_LAYOUT}.bflyt",
    f"blyt/{DUR_LAYOUT}.bflyt",
    "blyt/PaIconBtnLight_01.bflyt",
    "blyt/PaPouchContentInfo_00.bflyt",
    "blyt/PlayerStatus3D_00.bflyt",
)


def sources(rom: romfs.Rom, mods: Path) -> tuple[bytes, int, bytes, int]:
    """The archive and the size table to start from: the kept originals, else the mods folder's, else the game's."""
    out: list[tuple[bytes, int]] = []
    for path in (ARCHIVE, TABLE):
        kept, there = ORIGINALS / f"{path}.zs", mods / f"{path}.zs"
        if kept.is_file():
            raw = kept.read_bytes()
        elif there.is_file() and not has_ours(rom, there, path):
            raw = there.read_bytes()
        else:
            raw = rom.raw(f"{path}.zs")
        out.append(layout.unzstd(rom, raw))
    (archive, adict), (table, tdict) = out
    return archive, adict, table, tdict


def has_ours(rom: romfs.Rom, src: Path, path: str) -> bool:
    """Whether a file already is this mod's (the archive holding the durability box)."""
    if path != ARCHIVE:
        return False
    data = layout.unzstd(rom, src.read_bytes())[0]
    return f"blyt/{DUR_LAYOUT}.bflyt" in romfs.sarc_members(data)


def keep_originals(rom: romfs.Rom, mods: Path) -> None:
    """The mods folder's two files (or a note that there were none) kept, once, before anything is written."""
    for path in (ARCHIVE, TABLE):
        kept, there = ORIGINALS / f"{path}.zs", mods / f"{path}.zs"
        none = kept.with_suffix(".none")
        if kept.is_file() or none.is_file():
            continue
        kept.parent.mkdir(parents=True, exist_ok=True)
        if there.is_file():
            if has_ours(rom, there, path):
                sys.exit(f"durability_ui: {there} already has the mod's panes, and its original is not kept")
            shutil.copy2(there, kept)
        else:
            none.write_text("the mods folder had none\n")


def manifest_update(mods: Path, path: str, data: bytes) -> None:
    """The mods folder's manifest.tsv (when there is one): the file's size and sha256."""
    man = mods / "manifest.tsv"
    if not man.is_file():
        return
    lines = man.read_text().splitlines()
    for i, line in enumerate(lines):
        f = line.split("\t")
        if f[0] == f"{path}.zs":
            f[1], f[2] = str(len(data)), hashlib.sha256(data).hexdigest()
            lines[i] = "\t".join(f)
    man.write_text("\n".join(lines) + "\n")


def install(mods: Path) -> bytes:
    """The panes into the mods folder (its originals kept first): the archive written."""
    rom = romfs.Rom()
    keep_originals(rom, mods)
    archive, adict, table, tdict = sources(rom, mods)
    out, new_table, size = build(archive, table)
    for path, data, d in ((ARCHIVE, out, adict), (TABLE, new_table, tdict)):
        raw = layout.tozstd(rom, data, d)
        dest = mods / f"{path}.zs"
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.with_suffix(".new").write_bytes(raw)
        dest.with_suffix(".new").replace(dest)
        manifest_update(mods, path, raw)
    print(f"durability_ui: {mods / ARCHIVE}.zs ({size} bytes), its size table entry {size + layout.RESTBL_SLACK}")
    return out


def reload(mods: Path) -> None:
    """Installed, and the changed layouts written into the running game's archive."""
    files = layout.sarc_read(install(mods))[0]
    try:
        held = live.LiveArchive(f"blyt/{WHEEL_LAYOUT}.bflyt")
        changed = [name for name in OURS if held.get(name) != files[name]]
        for name in changed:
            held.put(name, files[name])
    except live.LiveError as e:
        sys.exit(f"durability_ui: {e}")
    if not changed:
        print("durability_ui: the running game has these layouts already")
        return
    print(f"durability_ui: in the running game: {', '.join(n[5:-6] for n in changed)}")
    print("durability_ui: they show after System > To Title Screen, then Continue")


def remove(mods: Path) -> None:
    """The originals back."""
    for path in (ARCHIVE, TABLE):
        kept, dest = ORIGINALS / f"{path}.zs", mods / f"{path}.zs"
        if kept.is_file():
            shutil.copy2(kept, dest)
            manifest_update(mods, path, dest.read_bytes())
        elif kept.with_suffix(".none").is_file():
            dest.unlink(missing_ok=True)
    print(f"durability_ui: {mods}'s originals back")


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["install", "reload", "remove", "build"])
    ap.add_argument("--mods", type=Path, default=DATA / "mods/v143")
    ap.add_argument("--out", type=Path, default=Path(__file__).resolve().parents[2] / "build/durability_ui")
    a = ap.parse_args()
    if a.command == "install":
        install(a.mods)
    elif a.command == "reload":
        reload(a.mods)
    elif a.command == "remove":
        remove(a.mods)
    else:
        rom = romfs.Rom()
        archive, adict, table, tdict = sources(rom, a.mods)
        out, new_table, size = build(archive, table)
        a.out.mkdir(parents=True, exist_ok=True)
        (a.out / "Common.blarc").write_bytes(out)
        (a.out / "Common.blarc.zs").write_bytes(layout.tozstd(rom, out, adict))
        (a.out / "rsizetable.zs").write_bytes(layout.tozstd(rom, new_table, tdict))
        print(f"durability_ui: built in {a.out} ({size} bytes)")


if __name__ == "__main__":
    main()
