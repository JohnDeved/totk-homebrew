#!/usr/bin/env python3.14
r"""The bow fuse's hint in the game's own control guide: "Fuse to Bow ZL" while aiming with a bow, as a RomFS mod.

mods/bow_fuse.c fuses on ZL while a material is on the arrow; this tells the player so, where the game tells its own
controls. Aiming with a bow, its control guide shows "Select material to attach  Up" (LayoutMsg/CtrlGuide_00's 0067, in
its special slot: the text, then the button). That message becomes "Fuse to Bow  ZL   Select material  Up": this hint
first, in the same order (its words, then its button), the game's after it. The button is the font's glyph for ZL
(U+E046, as the game's StaticMsg/GuideKeyIcon gives the guide its ZL), so it is drawn as the guide's own buttons are,
for the player's controller. The guide shows 33 characters at most (checked live): each language's line is made to
fit, the game's words kept where they can be.

The guide's text font (fcpx/NormalS_00: Symbol, then NTLG) has no button glyphs; the guide draws its own buttons in a
text box of the button font (fcpx/External_00, which a button icon mod replaces). So with the icon mod's glyphs kept
(mods/prompts.c, a PlayStation pad) the ZL here showed "-": the prompts mod has upstream draw its keycap for ZL.
Giving NormalS_00 the button characters from External.bfotf (an entry in its composition, tools/re/fcpx.py) closed the
game as it started, with the whole range U+E040..U+E06F and with the guide's own characters alike: not used.

tools/gen/bow_fuse_ui.py <install|remove|build> [--mods <dir>] (Python 3.14: romfs_mod.py, msbt.py)
  install   each language's message pack (Mals/<language>...sarc.zs) into the RomFS mods folder (default
            <data>/mods/v143), each built on the player's own (a text mod's, else the game's), originals kept, size
            table entries set (romfs_mod.py); the game reads them at its start
  remove    the originals back (the files the mods folder had before, or none) and their size table entries
  build     the packs into --out (default build/bow_fuse_ui), nothing installed

A second entry in the guide's own table (UI/CtrlGuideSetTable, the set SelectArrowAttachment) closes the game as a
save loads: the hint goes in the message instead.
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

KEY = "\ue046"  # the font's ZL glyph (StaticMsg/GuideKeyIcon's ZL): mods/bow_fuse.c's button
LABEL = "0067"  # CtrlGuide_00's "Select material to attach", the aiming hint
MESSAGES = "LayoutMsg/CtrlGuide_00.msbt"
MOST = 33  # characters the guide shows of a hint (more are cut)
BEFORE_KEY = "  "  # the words to their button, as wide as the guide's own
GAPS = ("   ", "  ", " ")  # this hint to the game's: the widest that fits
TEXTS = {  # each language's hint, and the game's own words for it when they must be shorter (None: as they are)
    "USen": ("Fuse to Bow", "Select material"),
    "EUen": ("Fuse to Bow", "Select material"),
    "EUde": ("Synthese", None),
    "EUfr": ("À l'arc", None),
    "USfr": ("À l'arc", None),
    "EUes": ("Al arco", None),
    "USes": ("Al arco", None),
    "EUit": ("All'arco", None),
    "EUnl": ("Aan boog", None),
    "EUru": ("К луку", None),  # noqa: RUF001 -- Russian, its first letter Cyrillic
    "USpt": ("Ao arco", None),
    "JPja": ("弓にスクラビルド", None),
    "KRko": ("활에 스크래빌드", None),
    "CNzh": ("余料建造到弓上", None),
    "TWzh": ("餘料建造到弓上", None),
}


def line(language: str, game: str) -> str:
    """A language's hint line: this hint, then the game's, at most MOST characters."""
    words, short = TEXTS.get(language, TEXTS["USen"])
    for gap in GAPS:
        text = f"{words}{BEFORE_KEY}{KEY}{gap}{short or game}"
        if len(text) <= MOST:
            return text
    sys.exit(f"bow_fuse_ui: {language}'s hint is longer than the guide shows ({len(text)} > {MOST}): {text!r}")


def packs(rom: romfs.Rom) -> list[str]:
    """The game's message packs, one a language."""
    return sorted(p for p in rom.files if p.startswith("Mals/") and p.endswith(".sarc.zs"))


def pack(path: str, data: bytes) -> bytes:
    """A message pack whose aiming hint has the bow fuse's first, in its language (once)."""
    files, aligns, start = layout.sarc_read(data)
    m = msbt.read(files[MESSAGES])
    game = m.text(LABEL).decode("utf-16-le").removesuffix("\0")
    if KEY not in game:
        m.add(LABEL, msbt.utf16(line(Path(path).name[:4], game)))
    files[MESSAGES] = msbt.write(m)
    return layout.sarc_write(files, aligns, start)


def is_ours(path: str, data: bytes) -> bool:
    """Whether a pack already has the hint."""
    del path
    files = layout.sarc_read(data)[0]
    return MESSAGES in files and KEY.encode("utf-16-le") in msbt.read(files[MESSAGES]).text(LABEL)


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
