#!/usr/bin/env python3.14
r"""The durability mod's layouts: the game's own UI archive with panes added, as a RomFS mod.

mods/durability.c fills the panes in; the archive sits beside the player's other RomFS mods.

tools/gen/durability_ui.py <install|remove|build> [--mods <dir>] (Python 3.14: romfs.py, layout.py)
  install   the archive UI/LayoutArchive/Common... rebuilt from the player's own (their mod's, else the game's) with the
            panes below, and the resource size table's entry for it set (System/Resource/...): both into the RomFS mods
            folder (default <data>/mods/v143), their originals kept in <data>/zonai/romfs/originals first
  remove    the originals back (the files the game had there before, or none)
  build     the archive and the table into --out (default build/durability_ui), nothing installed

The panes (each made from the layout's own, so the game's fonts, colours and look):
  PaIconBtnLight_01 (an inventory cell)  N_Durability_00 (hidden), bottom left: a dark track and three fills (cream,
                                         orange when low, red when critical) left-anchored, scaled to what is left
  PaPauseInfoParamDur_00 (new)           the attack box (PaPauseInfoParam_00) with the Durability Up icon and a plate
                                         wide enough for "23/40" (T_OldNum_00)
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
import romfs

ARCHIVE = "UI/LayoutArchive/Common.Product.140.Nin_NX_NVN.blarc"
TABLE = "System/Resource/ResourceSizeTable.Product.143.Nin_NX_NVN.rsizetable"
DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK"
ORIGINALS = DATA / "zonai/romfs/originals"
DUR_LAYOUT = "PaPauseInfoParamDur_00"
ICON = "BonusIcon72_DiamondUp_00^w"  # the Durability Up bonus's icon

CREAM, ORANGE, RED = 0xFFFCC6FF, 0xFFB040FF, 0xFF4A3AFF  # the game's text cream; low; critical
GAUGE_X, GAUGE_Y, GAUGE_W, GAUGE_H = -36.0, -55.0, 56.0, 6.0  # in a 148 px cell: left of the attack plate
TRACK_ALPHA = 0x48  # a faint cream: the gauge's empty part shows on the dark cell
PLATE_W = 100.0  # the durability box's plate ("23/40"; the attack box's is 64)


def cell(flyt: layout.Flyt) -> None:
    """The gauge: N_Durability_00 under the cell's content, hidden till the mod shows it."""
    track = flyt.add_material("W_FrameBornOut_00C", "D_Track_00", CREAM)
    fills = [flyt.add_material("W_FrameBornOut_00C", f"D_Fill_0{i}", c) for i, c in enumerate((CREAM, ORANGE, RED))]
    group = layout.set_pane(
        bytearray(flyt.pane("N_Param_00")), name="N_Durability_00", visible=False, origin=0, at=(GAUGE_X, GAUGE_Y)
    )
    layout.set_pane(group, size=(GAUGE_W, GAUGE_H))
    group[8] |= layout.FLAG_INFLUENCED_ALPHA
    left = -GAUGE_W / 2
    panes = [picture(flyt, "P_DurTrack_00", track, (0, 0), 0, TRACK_ALPHA, visible=True)]
    panes += [
        picture(flyt, f"P_DurFill_0{i}", m, (left, 0), layout.ORIGIN_LEFT, 0xFF, visible=i == 0)
        for i, m in enumerate(fills)
    ]
    flyt.add_child("N_Invalid_02", [group, layout.section(b"pas1", b""), *panes, layout.section(b"pae1", b"")])


def picture(
    flyt: layout.Flyt, name: str, material: int, at: tuple[float, float], origin: int, alpha: int, *, visible: bool
) -> bytearray:
    """A picture pane made from the cell's base picture (its texture coordinates): untextured, the gauge's size."""
    p = bytearray(flyt.pane("P_Base_00"))
    layout.set_pane(p, name=name, visible=visible, origin=origin, alpha=alpha, at=at, size=(GAUGE_W, GAUGE_H))
    p[8] |= layout.FLAG_INFLUENCED_ALPHA
    struct.pack_into("<3f2f", p, 0x38, 0, 0, 0, 1, 1)  # no rotation, scale 1
    p[0x54:0x64] = b"\xff" * 16  # white vertex colours: the material's colour as it is
    struct.pack_into("<H", p, 0x64, material)
    return p


def durability_box(base: bytes) -> bytes:
    """PaPauseInfoParamDur_00: the attack box with the Durability Up icon and a wider plate."""
    flyt = layout.Flyt(base)
    icon = flyt.add_texture(ICON)
    mats = flyt.materials()
    m = mats[flyt.material_index("P_Icon_00")]
    struct.pack_into("<H", m, 0x2C, icon)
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
    files[f"blyt/{DUR_LAYOUT}.bflyt"] = durability_box(files["blyt/PaPauseInfoParam_00.bflyt"])
    aligns[f"blyt/{DUR_LAYOUT}.bflyt"] = aligns["blyt/PaPauseInfoParam_00.bflyt"]
    d = layout.Flyt(files["blyt/PaPouchContentInfo_00.bflyt"])
    details(d)
    files["blyt/PaPouchContentInfo_00.bflyt"] = d.build()
    out = layout.sarc_write(files, aligns, start)
    return out, layout.restbl_set(table, ARCHIVE, len(out) + layout.RESTBL_SLACK), len(out)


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


def install(mods: Path) -> None:
    """The panes into the mods folder (its originals kept first)."""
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
    ap.add_argument("command", choices=["install", "remove", "build"])
    ap.add_argument("--mods", type=Path, default=DATA / "mods/v143")
    ap.add_argument("--out", type=Path, default=Path(__file__).resolve().parents[2] / "build/durability_ui")
    a = ap.parse_args()
    if a.command == "install":
        install(a.mods)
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
