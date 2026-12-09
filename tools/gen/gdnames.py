#!/usr/bin/env python3.14
"""Game data's names: tools/gen/gdnames.py [-o gamedata.txt] (Python 3.14: romfs.py).

The game data list (romfs GameData/GameDataList.Product.*.byml) has each value's type and the murmur3 hash of its name,
not the name. The names are the strings of the game's scripts and settings (AI, Logic, Event, Sequence, ... in the
romfs) whose hash is in the list. A line each: "<type> <name>", sorted by type and name (for game.gd.get_int(name),
tools/hb call gd.get_int <name>). Short or odd strings that hash into the list by chance are left out.
"""

from __future__ import annotations

import argparse
import operator
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py
sys.path.insert(0, str(Path(__file__).resolve().parent))
import romfs

LIST = r"GameData/GameDataList\.Product\.\d+\.byml\.zs"
SOURCES = re.compile(r"(AI|AISchedule|AS|Component|Event|Game|GameParameter|Logic|Sequence|System)/")
STRING = re.compile(rb"[A-Za-z][A-Za-z0-9_.\[\]]{4,95}")
NAME = re.compile(r"[A-Za-z][A-Za-z0-9]*(?:[._][A-Za-z0-9]+)+|[A-Z][a-z]+(?:[A-Z][a-z0-9]+){2,}")  # words joined
MASK = 0xFFFFFFFF
C1, C2, TAIL = 0xCC9E2D51, 0x1B873593, 0xE6546B64
FINAL1, FINAL2 = 0x85EBCA6B, 0xC2B2AE35


def rotl(x: int, r: int) -> int:
    """32-bit rotate left."""
    return ((x << r) | (x >> (32 - r))) & MASK


def murmur3(data: bytes, seed: int = 0) -> int:
    """MurmurHash3 x86_32: the game's name hash."""
    h = seed
    n = len(data) // 4
    for i in range(n):
        k = rotl(int.from_bytes(data[4 * i : 4 * i + 4], "little") * C1 & MASK, 15) * C2 & MASK
        h = (rotl(h ^ k, 13) * 5 + TAIL) & MASK
    k = int.from_bytes(data[4 * n :], "little")
    if len(data) % 4:
        h ^= rotl(k * C1 & MASK, 15) * C2 & MASK
    h ^= len(data)
    h = (h ^ (h >> 16)) * FINAL1 & MASK
    h = (h ^ (h >> 13)) * FINAL2 & MASK
    return h ^ (h >> 16)


def hashes(rom: romfs.Rom) -> dict[int, str]:
    """The game data list: each value's name hash and its type."""
    path = next(p for p in sorted(rom.files) if re.fullmatch(LIST, p))
    doc = romfs.Byml8(rom.read(path)).document()
    data = doc.get("Data") if isinstance(doc, dict) else None
    out: dict[int, str] = {}
    for kind, entries in data.items() if isinstance(data, dict) else ():
        for e in entries if isinstance(entries, list) else ():
            h = e.get("Hash") if isinstance(e, dict) else None
            if isinstance(h, int):
                out[h] = kind
    return out


def names(rom: romfs.Rom, want: dict[int, str]) -> dict[str, str]:
    """The scripts' strings whose hash is a game data value's: name -> type."""
    seen: set[bytes] = set()
    found: dict[str, str] = {}
    for path in sorted(rom.files):
        if not SOURCES.match(path):
            continue
        for m in STRING.finditer(rom.read(path)):
            s = m.group()
            if s not in seen:
                seen.add(s)
                kind = want.get(murmur3(s))
                if kind and NAME.fullmatch(s.decode()):
                    found[s.decode()] = kind
    return found


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("-o", type=Path, help="the output (default: standard output)")
    a = ap.parse_args()
    rom = romfs.Rom()
    want = hashes(rom)
    found = names(rom, want)
    text = "".join(f"{kind} {name}\n" for name, kind in sorted(found.items(), key=operator.itemgetter(1, 0)))
    if a.o:
        a.o.parent.mkdir(parents=True, exist_ok=True)
        a.o.write_text(text, encoding="utf-8")
        print(f"{len(found)} of {len(want)} game data names -> {a.o}")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
