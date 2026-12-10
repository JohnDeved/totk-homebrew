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
  PaDurGauge_00 (new)                    the game's enemy health bar (PaEnemyLife_00: a pill gauge on a dark plate),
                                         shown at once, its fill left-anchored, in three colours (the UI's cream;
                                         orange when low; the enemy bar's own red when critical)
  PaIconBtnLight_01 (an inventory cell)  Pa_DurGauge_00 (hidden), that bar, bottom left, mirroring the attack plate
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
import romfs

ARCHIVE = "UI/LayoutArchive/Common.Product.140.Nin_NX_NVN.blarc"
TABLE = "System/Resource/ResourceSizeTable.Product.143.Nin_NX_NVN.rsizetable"
DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK"
ORIGINALS = DATA / "zonai/romfs/originals"
DUR_LAYOUT = "PaPauseInfoParamDur_00"
ICON = "BonusIcon72_DiamondUp_00^w"  # the Durability Up bonus's icon
ARROW = 0xFFBE2800  # its arrow orange (the material's black: RGB the arrow's, alpha 0 the background's)

GAUGE_LAYOUT = "PaDurGauge_00"
CREAM, ORANGE, RED = 0xFFFCC6FF, 0xFFB040FF, 0xFF2209FF  # the game's text cream; low; the enemy bar's red
GAUGE_AT = (-40.0, -64.0)  # in a 148 px cell: bottom left, under the art, at the attack plate's bottom
GAUGE_SIZE = (64.0, 23.0)  # the enemy bar's plate
GAUGE_NAMES = {  # the enemy bar's panes, renamed
    "N_InOut_00": "N_DurInOut_00",
    "W_BaseSh_00": "W_DurBaseSh_00",
    "P_BaseWhite_00": "P_DurBaseWhite_00",
    "P_Base_00": "P_DurBase_00",
    "P_Gauge_00": "P_DurGauge_00",
    "N_TextVisible_00": "N_DurText_00",
}
PLATE_W = 100.0  # the durability box's plate ("23/40"; the attack box's is 64)


def gauge_layout(base: bytes) -> bytes:
    """PaDurGauge_00: the enemy health bar, shown at once (no In animation), its fill three, left-anchored."""
    flyt = layout.Flyt(base)
    for sec in flyt.sections:  # names of its own: the game binds animations to panes by name, parts' too
        if sec[:4] in layout.PANES and layout.pane_name(sec) in GAUGE_NAMES:
            layout.set_pane(sec, name=GAUGE_NAMES[layout.pane_name(sec)])
    layout.set_pane(flyt.pane("N_DurInOut_00"), alpha=0xFF)
    fill = flyt.pane("P_DurGauge_00")
    w, _ = struct.unpack_from("<2f", fill, layout.SIZE)
    layout.set_pane(fill, origin=layout.ORIGIN_LEFT, at=(-w / 2, 0))
    mats = flyt.materials()
    struct.pack_into(">I", mats[flyt.material_index("P_Gauge_00")], 0x28, CREAM)
    flyt.set_materials(mats)
    for i, colour in ((1, ORANGE), (2, RED)):
        m = flyt.add_material("P_Gauge_00", f"P_Gauge_0{i}", colour)
        p = layout.set_pane(bytearray(flyt.pane("P_DurGauge_00")), name=f"P_DurGauge_0{i}", visible=False)
        struct.pack_into("<H", p, 0x64, m)
        flyt.add_after(f"P_DurGauge_0{i - 1}", [p])
    return flyt.build()


def cell(flyt: layout.Flyt) -> None:
    """Pa_DurGauge_00 under the cell's content, hidden till the mod shows it: a part, PaDurGauge_00."""
    src = flyt.pane("Pa_SpIcon_00")  # a part of the cell's: its pane, no property overrides
    part = layout.section(
        b"prt1", bytes(src[8:0x54]) + struct.pack("<I2f", 0, 1.0, 1.0) + GAUGE_LAYOUT.encode() + b"\0"
    )
    layout.set_pane(part, name="Pa_DurGauge_00", visible=False, origin=0, at=GAUGE_AT, size=GAUGE_SIZE)
    part[8] |= layout.FLAG_INFLUENCED_ALPHA
    flyt.add_child("N_Invalid_02", [part])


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
    files[f"blyt/{GAUGE_LAYOUT}.bflyt"] = gauge_layout(files["blyt/PaEnemyLife_00.bflyt"])
    aligns[f"blyt/{GAUGE_LAYOUT}.bflyt"] = aligns["blyt/PaEnemyLife_00.bflyt"]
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
