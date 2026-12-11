#!/usr/bin/env python3.14
r"""The bow fuse's hint in the game's own control guide: "Fuse to Bow ZL" beside its aiming hint, as a RomFS mod.

mods/bow_fuse.c fuses on ZL while a material is on the arrow; the game's control guide tells the player so, as it tells
its own controls. Aiming with a bow, the guide builds its set SelectArrowAttachment: one hint, "Select material to
attach  Up", in its first slot (CtrlGuide_00's Pa_Guide_00: a PaGuideKeySmoke_00 part, its text in the text font, its
button in a text box of the button font, which a button icon mod replaces). After the guide builds that set, the mod
fills the next slot as the guide fills its own (its button ZL, its text this message) and has the row aligned again:
the guide then draws "Fuse to Bow  ZL" itself, the button the guide's own (the icon mod's glyph).

The message is LayoutMsg/CtrlGuide_00's 0090 (a new label: the game's go up to 0072), in each language.

Tried and left out: the hint's ZL in the aiming hint's own text (its text font has no button glyphs: "-" with the icon
mod's glyphs kept); the text font given the button font's characters (tools/re/fcpx.py: the game closed as it started);
a second entry in the guide's table, UI/CtrlGuideSetTable (the game closed as a save loaded).

tools/gen/bow_fuse_ui.py <install|remove|build> [--mods <dir>] (Python 3.14: romfs_mod.py, msbt.py)
  install   each language's message pack (Mals/<language>...sarc.zs) into the RomFS mods folder (default
            <data>/mods/v143), each built on the player's own (a text mod's, else the game's), originals kept, size
            table entries set (romfs_mod.py); the game reads them at its start
  remove    the originals back (the files the mods folder had before, or none) and their size table entries
  build     the packs into --out (default build/bow_fuse_ui), nothing installed
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py, layout.py, msbt.py
import layout
import msbt
import romfs
import romfs_mod

LABEL = "0090"  # the hint's message in LayoutMsg/CtrlGuide_00 (mods/bow_fuse.c gives it the guide)
MESSAGES = "LayoutMsg/CtrlGuide_00.msbt"
TEXTS = {  # each language's "Fuse to Bow", with the game's name for Fuse
    "USen": "Fuse to Bow",
    "EUen": "Fuse to Bow",
    "EUde": "Synthese mit Bogen",
    "EUfr": "Amalgamer à l'arc",
    "USfr": "Amalgamer à l'arc",
    "EUes": "Combinar con el arco",
    "USes": "Combinar con el arco",
    "EUit": "Compositor sull'arco",
    "EUnl": "Hechten aan boog",
    "EUru": "Чаромонтаж на лук",
    "USpt": "Fundir ao arco",
    "JPja": "弓にスクラビルド",
    "KRko": "활에 스크래빌드",
    "CNzh": "余料建造到弓上",
    "TWzh": "餘料建造到弓上",
}


def packs(rom: romfs.Rom) -> list[str]:
    """The game's message packs, one a language."""
    return sorted(p for p in rom.files if p.startswith("Mals/") and p.endswith(".sarc.zs"))


def pack(path: str, data: bytes) -> bytes:
    """A message pack with the hint's message, in its language."""
    files, aligns, start = layout.sarc_read(data)
    m = msbt.read(files[MESSAGES])
    m.add(LABEL, msbt.utf16(TEXTS.get(Path(path).name[:4], TEXTS["USen"])))
    files[MESSAGES] = msbt.write(m)
    return layout.sarc_write(files, aligns, start)


def is_ours(path: str, data: bytes) -> bool:
    """Whether a pack already has the hint's message."""
    del path
    files = layout.sarc_read(data)[0]
    return MESSAGES in files and LABEL in msbt.read(files[MESSAGES]).labels()


def built(mod: romfs_mod.RomfsMod, paths: list[str]) -> dict[str, tuple[bytes, int]]:
    """Each file with the hint, and its zstd dictionary."""
    out = {}
    for path in paths:
        data, dictionary = mod.source(path)
        out[path] = (pack(path, data), dictionary)
    return out


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["install", "remove", "build"])
    ap.add_argument("--mods", type=Path, default=romfs_mod.MODS)
    ap.add_argument("--out", type=Path, default=Path(__file__).resolve().parents[2] / "build/bow_fuse_ui")
    a = ap.parse_args()
    rom = romfs.Rom()
    mod = romfs_mod.RomfsMod(rom, a.mods, is_ours)
    paths = packs(rom)
    if a.command == "remove":
        mod.remove(paths)
        print(f"bow_fuse_ui: {a.mods}'s originals back ({len(paths)} files)")
        return
    if a.command == "install":
        mod.keep(paths)
    files = built(mod, paths)
    for path, (data, dictionary) in files.items():
        if a.command == "install":
            mod.put(path, data, dictionary)
        else:
            dest = a.out / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(mod.encode(path, data, dictionary))
    if a.command == "install":
        mod.sizes({path: len(data) for path, (data, _) in files.items()})
    print(f"bow_fuse_ui: {len(files)} files {'into ' + str(a.mods) if a.command == 'install' else 'in ' + str(a.out)}")


if __name__ == "__main__":
    main()
