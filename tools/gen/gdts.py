"""game.data's typings (types/game.d.ts' GameData): game data's schema as a tree of interfaces, each value typed.

The values are classed as src/scripts/gamedata.m classes them at runtime (its header has the rules): a struct is an
interface of its fields (GD$Pouch$Bow), an array of structs (one under another struct with a size) an array of it; a
top-level value has its own kind, a top-level IntArray is number[]; a struct's field holds one value per item when its
size is its items' (else "-": not reachable, left out). Enums are their members' names (enums.txt's G lines).
"""

from __future__ import annotations

import json
import re
from collections import defaultdict
from typing import TYPE_CHECKING

from murmur import murmur3

if TYPE_CHECKING:
    from pathlib import Path

TS = {
    "Int": "number",
    "UInt": "number",
    "Float": "number",
    "Bool": "boolean",
    "BoolExp": "boolean",
    "String16": "string",
    "String64": "string",
    "Vector3": "Vec3",
    "IntArray": "number[]",
}
WRITTEN = {"Int", "UInt", "Float", "Bool", "String16", "String64", "Enum"}  # game.gd's set_<kind>
IDENT = re.compile(r"[A-Za-z_$][\w$]*")
MOST_MEMBERS = 400  # an enum with more is typed string (a union that long helps no one)


def read(path: Path) -> dict[str, tuple[str, int]]:
    """gamedata.txt: path -> (kind, size)."""
    out = {}
    for line in path.read_text(encoding="utf-8").splitlines() if path.is_file() else ():
        f = line.split()
        if len(f) >= 2:  # noqa: PLR2004
            out[f[1]] = (f[0], int(f[2]) if len(f) > 2 else 0)  # noqa: PLR2004
    return out


def parent_of(path: str, raw: dict[str, tuple[str, int]]) -> str:
    """Its struct's path, "" for the top (a dotted top-level name too)."""
    parent = path.rsplit(".", 1)[0] if "." in path else ""
    return parent if raw.get(parent, ("", 0))[0] == "Struct" else ""


def items_above(path: str, raw: dict[str, tuple[str, int]]) -> int:
    """The sizes of its sized structs, multiplied."""
    items = 1
    while "." in path:
        path = path.rsplit(".", 1)[0]
        kind, size = raw.get(path, ("", 0))
        if kind == "Struct" and size:
            items *= size
    return items


def classed(path: str, raw: dict[str, tuple[str, int]]) -> tuple[str, int]:
    """Its kind and size as game.data reads it."""
    kind, size = raw[path]
    top = not parent_of(path, raw)
    if kind == "Struct":
        return kind, 0 if top else size
    if top or not kind.endswith("Array"):
        return kind, size if top else 0
    items = items_above(path, raw)
    return (kind.removesuffix("Array"), 0) if size and size % items == 0 and size // items <= 2 else ("-", 0)  # noqa: PLR2004


def iface(path: str) -> str:
    """A struct's interface name."""
    return "GD$" + re.sub(r"\W", "$", path)


def value_ts(path: str, kind: str, size: int, members: dict[int, list[str]]) -> str | None:
    """A value's type (None: left out)."""
    if kind == "Struct":
        return f"readonly {iface(path)}[]" if size else iface(path)
    if kind == "Enum":
        names = members.get(murmur3(path.encode()), [])
        return " | ".join(json.dumps(m) for m in names) if 0 < len(names) <= MOST_MEMBERS else "string"
    return TS.get(kind)


def gamedata_ts(path: Path, members: dict[int, list[str]]) -> list[str]:
    """The GameData interface, and an interface per struct."""
    raw = read(path)
    fields: dict[str, list[str]] = defaultdict(list)
    for p in sorted(raw):
        parent = parent_of(p, raw)
        kind, size = classed(p, raw)
        t = value_ts(p, kind, size, members)
        if t is None:
            continue
        name = p[len(parent) + 1 :] if parent else p
        key = name if IDENT.fullmatch(name) else json.dumps(name)
        ro = "" if kind in WRITTEN else "readonly "
        fields[parent].append(f"  {ro}{key}: {t};")
    rows = ["/** game.data: every named value (docs/reference/gamedata) */", "interface GameData {", *fields[""], "}"]
    rows += ["/** a top-level enum's members by its name: game.gd.set_enum's */", "interface GdEnumMembers {"]
    for p, (kind, _) in sorted(raw.items()):
        names = members.get(murmur3(p.encode()), []) if kind == "Enum" and not parent_of(p, raw) else []
        if 0 < len(names) <= MOST_MEMBERS:
            rows.append(f"  {json.dumps(p)}: {' | '.join(json.dumps(m) for m in names)};")
    rows.append("}")
    for p in sorted(p for p, (kind, _) in raw.items() if kind == "Struct"):  # each struct, its fields named or not
        rows += [f"/** game.data.{p} */", f"interface {iface(p)} {{", *fields[p], "}"]
    return rows
