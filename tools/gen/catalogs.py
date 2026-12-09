#!/usr/bin/env python3.14
"""The game's catalogs from the romfs: tools/gen/catalogs.py <out dir> (Python 3.14: romfs.py).

Writes, each sorted and one entry a line (data/game/, kept in git; make game-data):
  actors.txt     "<actor> <Category> <ClassName>"       every actor (RSDB ActorInfo)
  items.txt      "<item> <PouchCategory> <PouchUseType> <its English name>"  what the pouch holds (PouchActorInfo,
                 the name from ActorMsg/PouchContent)
  messages.txt   "<file> <label>"                         every message's file (msg.text's) and label, no text
  locations.txt  "<location> <Category>"                  the world's named places (RSDB Location)
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py
import romfs

ACTORS = r"RSDB/ActorInfo\.Product\.\d+\.rstbl\.byml\.zs"
ITEMS = r"RSDB/PouchActorInfo\.Product\.\d+\.rstbl\.byml\.zs"
LOCATIONS = r"RSDB/Location\.Product\.\d+\.rstbl\.byml\.zs"
MESSAGES = r"Mals/USen\.Product\.\d+\.sarc\.zs"  # US English: every language has the same files and labels
POUCH_NAMES = "ActorMsg/PouchContent.msbt"


def table(rom: romfs.Rom, pattern: str) -> list[dict[str, romfs.Byml]]:
    """An RSDB table's rows (the first file matching)."""
    path = next(p for p in sorted(rom.files) if re.fullmatch(pattern, p))
    rows = romfs.Byml8(rom.read(path)).document()
    return [r for r in rows if isinstance(r, dict)] if isinstance(rows, list) else []


def word(v: romfs.Byml) -> str:
    """A table cell as one word ("-" for none)."""
    s = str(v) if v is not None else ""
    return re.sub(r"\s+", "_", s) or "-"


def actors(rom: romfs.Rom) -> list[str]:
    """Every actor: its name, category and class."""
    rows = table(rom, ACTORS)
    names = ((r.get("ActorName") or r.get("__RowId"), r) for r in rows)
    return sorted({f"{name} {word(r.get('Category'))} {word(r.get('ClassName'))}" for name, r in names if name})


def messages(rom: romfs.Rom) -> dict[str, dict[str, str]]:
    """Every message file (its member path without .msbt) and its labels, with their texts."""
    path = next(p for p in sorted(rom.files) if re.fullmatch(MESSAGES, p))
    outer = rom.read(path)
    out: dict[str, dict[str, str]] = {}
    for member, (lo, hi) in sarc_sorted(outer):
        if member.endswith(".msbt"):
            out[member.removesuffix(".msbt")] = romfs.msbt(outer[lo:hi])
    return out


def sarc_sorted(data: bytes) -> list[tuple[str, tuple[int, int]]]:
    """A SARC's members by name."""
    return sorted(romfs.sarc_members(data).items())


def items(rom: romfs.Rom, names: dict[str, str]) -> list[str]:
    """What the pouch holds: name, category, use, English name; by category, then the pouch's own order."""
    rows = table(rom, ITEMS)
    rows.sort(key=lambda r: (str(r.get("PouchCategory")), int(str(r.get("PouchSortKey") or 0)), str(r.get("__RowId"))))
    out = []
    for r in rows:
        name = str(r["__RowId"])
        english = names.get(f"{name}_Name", "").replace("\n", " ").strip()
        out.append(f"{name} {word(r.get('PouchCategory'))} {word(r.get('PouchUseType'))} {english}".rstrip())
    return out


def locations(rom: romfs.Rom) -> list[str]:
    """The world's named places: "Work/Location/AagetoMt.game__location__Location.gyml" -> AagetoMt."""
    out = set()
    for r in table(rom, LOCATIONS):
        name = re.sub(r"\..*$", "", str(r.get("__RowId", "")).rsplit("/", 1)[-1])
        if name:
            out.add(f"{name} {word(r.get('Category'))}")
    return sorted(out)


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("out", type=Path, help="the folder (data/game)")
    a = ap.parse_args()
    rom = romfs.Rom()
    msgs = messages(rom)
    files = {
        "actors.txt": actors(rom),
        "items.txt": items(rom, msgs.get(POUCH_NAMES.removesuffix(".msbt"), {})),
        "messages.txt": [f"{f} {label}" for f in sorted(msgs) for label in sorted(msgs[f])],
        "locations.txt": locations(rom),
    }
    a.out.mkdir(parents=True, exist_ok=True)
    for name, lines in files.items():
        (a.out / name).write_text("".join(f"{line}\n" for line in lines), encoding="utf-8")
        print(f"{len(lines)} -> {a.out / name}")


if __name__ == "__main__":
    main()
