#!/usr/bin/env python3
"""The scripts' typings and the game's own reference (nodes): the parts made from the installed game's data.

tools/gen/docs.py [--nodes <nodes.txt>]  build/docs/nodes.md (default: the installed <data>/zonai/nodes.txt); make docs
tools/gen/docs.py --dts <dir> [--nodes ...] [--enums <enums.txt>] [--gamedata <gamedata.txt>]
  the scripts' typings: <dir>/game.d.ts (src/scripts/game.base.d.ts, then natives.def, events.def, the game's enums,
  nodes and game data names) and a tsconfig.json, so an editor (VS Code) completes and checks the scripts there
  (zn.py install: <data>/zonai/scripts). The pages made from the sources (natives.md and the rest): reference.py.
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK/zonai"
NODES, ENUMS, GAMEDATA = DATA / "nodes.txt", DATA / "enums.txt", DATA / "gamedata.txt"
TS_IN = {"i": "number", "f": "number", "d": "number", "s": "string", "p": "Actor", "u": "number", "v": "Vec3"}
TS_OUT = {
    "I": "number",
    "U": "number",
    "F": "number",
    "D": "number",
    "V": "Vec3",
    "S": "string",
    "L": "string",
    "T": "string",
}
TS_RETURN = {"i": "number", "p": "number", "v": "void"}
TS_NODE = {"bool": "boolean | number", "int": "number", "float": "number", "string": "string", "vec3": "Vec3"}
TS_PARAMS = {(t, d) for t in TS_NODE for d in ("in", "out")}  # the node parameters scripts set and read
GD_TYPES = {  # a gd native's path: the game data names of these types (the game data list's)
    "int": ("Int", "UInt", "IntArray"),
    "bool": ("Bool", "BoolExp", "BoolArray"),
    "float": ("Float", "FloatArray"),
    "string": ("String16", "String32", "String64", "String64Array"),
    "enum": ("Enum", "EnumArray"),
    "vec3": ("Vector3", "Vector3Array"),
}
BASE_DTS = ROOT / "src/scripts/game.base.d.ts"
EVENT = re.compile(
    r'EVENT\((\w+),\s*("(?:[^"\\]|\\.)*"),\s*("(?:[^"\\]|\\.)*"),\s*("(?:[^"\\]|\\.)*"),\s*((?:"(?:[^"\\]|\\.)*"\s*)+)\)'
)
BASE_TSCONFIG = ROOT / "src/scripts/tsconfig.base.json"  # the compiler options (the repo's folders extend it)
NATIVE = re.compile(
    r'NATIVE\((\w+), (\w+), ([^,]+), \(([^)]*)\),\s*"([^"]*)",\s*((?:"(?:[^"\\]|\\.)*"\s*)+)\)', re.DOTALL
)
SIG_PART = re.compile(r"\{\w+\}|.")  # a letter, or {Type}: an enum's int (its member names too)
LETTERS = {
    "i": "int",
    "f": "float",
    "s": "string",
    "p": "actor (a pointer; the socket and JavaScript take `player`)",
    "I": "int out",
    "F": "float out",
    "V": "float[3] out",
    "S": "char[64] out",
    "L": "char[256] out",
    "T": "char[4096] out",
    "v": "nothing",
}


def letter(part: str) -> str:
    """A parameter's signature letter in words ({Type}: an enum; v: a vec3 in, as a parameter)."""
    if part.startswith("{"):
        return f"{part[1:-1]} (a member's name, or its int)"
    return "float[3] (x,y,z; [x, y, z] in JavaScript)" if part == "v" else LETTERS.get(part, part)


def natives_md() -> str:
    """Every native: its C signature, its call from the socket and JavaScript, its description."""
    text = (ROOT / "include/zonai/natives.def").read_text(encoding="utf-8")
    rows = [
        "# The SDK's natives",
        "",
        "From `include/zonai/natives.def` (C: `sdk->area_name(...)`; socket: `tools/zn call",
        "area.name ...`; JavaScript: `game.area.name(...)`).",
        "",
    ]
    for area, name, ret, params, sig, doc in NATIVE.findall(text):
        description = "".join(re.findall(r'"((?:[^"\\]|\\.)*)"', doc)).replace('\\"', '"')
        arguments = ", ".join(letter(c) for c in SIG_PART.findall(sig.split(":", 1)[1])) or "none"
        rows += [
            f"## {area}.{name}",
            "",
            f"`{ret.strip()} {area}_{name}({params})`: {description}.",
            "",
            f"Arguments: {arguments}; returns {LETTERS.get(sig[0], sig[0])}.",
            "",
        ]
    return "\n".join(rows)


def nodes_md(nodes: Path) -> str:
    """Every node class with its kind, flags and parameters (tools/gen/nodes.py's output)."""
    rows = [
        "# The game's script nodes",
        "",
        f"From `{nodes.name}` (tools/gen/nodes.py). Run one: `tools/zn node <Name>",
        "Param=value ...`; JavaScript: `game.node(name, {...})`; C: `sdk->node_run(...)`.",
        "",
    ]
    for line in nodes.read_text(encoding="utf-8").splitlines():
        f = line.split()
        if f and f[0] == "N" and len(f) >= 7:  # noqa: PLR2004 (N name kind vtable run context plain)
            flags = [w for w, on in (("reads its owner", f[5] == "1"), ("member objects", f[6] == "0")) if on]
            rows += ["", f"## {f[1]}", "", f"{f[2]}{': ' + ', '.join(flags) if flags else ''}.", ""]
        elif f and f[0] == "P" and len(f) >= 5:  # noqa: PLR2004 (P name type dir offset [default])
            default = f" = `{f[5]}`" if len(f) > 5 else ""  # noqa: PLR2004
            rows.append(f"- `{f[1]}` {f[2]} {f[3]}{default}")
    return "\n".join(rows) + "\n"


# ---- the scripts' typings ----
def quoted(names: list[str]) -> str:
    """A TypeScript union of string literals (never for none)."""
    return " | ".join(f'"{n}"' for n in names) or "never"


def read_enums(path: Path) -> dict[str, list[tuple[str, int]]]:
    """The installed enums.txt's named enums."""
    out: dict[str, list[tuple[str, int]]] = {}
    for line in path.read_text(encoding="utf-8").splitlines() if path.is_file() else ():
        f = line.split()
        if f and f[0] == "E":
            out[f[1]] = [(m.split("=")[0], int(m.split("=")[1])) for m in f[2:] if "=" in m]
    return out


def enums_ts(enums: dict[str, list[tuple[str, int]]]) -> list[str]:
    """Each enum's member names (type <Name>Member) and game.enum's object (interface Enums)."""
    rows = [f"type {name}Member = {quoted([m for m, _ in members])};" for name, members in enums.items()]
    rows.append("interface Enums {")
    for name, members in enums.items():
        rows.append(f"  readonly {name}: {{ {' '.join(f'readonly {m}: {v};' for m, v in members)} }};")
    rows += [
        "  /** the member of an enum with this value */",
        "  name(type: keyof Enums, value: number): string | undefined;",
    ]
    return [*rows, "}"]


def gd_ts(gamedata: Path) -> list[str]:
    """The game data names by the gd natives' types (a path of another's: any string)."""
    by_type: dict[str, list[str]] = {}
    for line in gamedata.read_text(encoding="utf-8").splitlines() if gamedata.is_file() else ():
        kind, _, name = line.partition(" ")
        by_type.setdefault(kind, []).append(name)
    return [
        f"type Gd{t.capitalize()} = {quoted(sorted({n for k in kinds for n in by_type.get(k, [])}))} | AnyString;"
        for t, kinds in GD_TYPES.items()
    ]


def ts_param(part: str, area: str, name: str, cname: str, enums: dict[str, list[tuple[str, int]]]) -> str:
    """A native's parameter's TypeScript type."""
    if part.startswith("{"):
        t = part[1:-1]
        return f"{t}Member | number" if t in enums else "string | number"
    if area == "gd" and cname == "path":
        kind = next((t for t in GD_TYPES if t in name), "")
        return f"Gd{kind.capitalize()}" if kind else "string"
    return TS_IN.get(part, "unknown")


def native_ts(native: tuple[str, ...], enums: dict[str, list[tuple[str, int]]]) -> str:
    """A native as a TypeScript method (an out: the result, undefined when the native says 0)."""
    area, name, _ret, params, sig, doc = native
    description = "".join(re.findall(r'"((?:[^"\\]|\\.)*)"', doc)).replace('\\"', '"').replace("*/", "* /")
    cnames = [re.findall(r"\w+", p)[-1] for p in params.split(",") if re.findall(r"\w+", p)]
    parts = SIG_PART.findall(sig.split(":", 1)[1])
    ins = [
        f"{cname}: {ts_param(part, area, name, cname, enums)}"
        for part, cname in zip(parts, cnames)
        if part not in TS_OUT
    ]
    outs = [(cname, TS_OUT[part]) for part, cname in zip(parts, cnames) if part in TS_OUT]
    if len(outs) > 1:  # an object by the outs' names
        result = "{ " + "; ".join(f"{cname}: {t}" for cname, t in outs) + " } | undefined"
    else:
        result = f"{outs[0][1]} | undefined" if outs else TS_RETURN.get(sig[0], "number")
    return f"    /** {description} */\n    {name}({', '.join(ins)}): {result};"


def node_classes(nodes: Path, enums: dict[str, list[tuple[str, int]]]) -> dict[str, tuple[str, list[str], list[str]]]:
    """Each class's kind (OneShot: a Query or OneShot; Execute) and its inputs' and outputs' TypeScript fields."""
    classes: dict[str, tuple[str, list[str], list[str]]] = {}
    current = ""
    for line in nodes.read_text(encoding="utf-8").splitlines() if nodes.is_file() else ():
        f = line.split()
        if f and f[0] == "N" and len(f) >= 7:  # noqa: PLR2004
            current = f[1]
            classes[current] = ("Execute" if f[2] == "Execute" else "OneShot", [], [])
        elif f and f[0] == "P" and current and len(f) >= 5 and (f[2], f[3]) in TS_PARAMS:  # noqa: PLR2004
            _, ins, outs = classes[current]
            (outs if f[3] == "out" else ins).append(node_field(f, enums))
    return classes


def node_field(f: list[str], enums: dict[str, list[tuple[str, int]]]) -> str:
    """An in or out P line's TypeScript field: an output's (number, or a string's), an input's (optional)."""
    if f[3] == "out":
        return f"{f[1]}: {'string' if f[2] in {'string', 'vec3'} else 'number'}"
    en = next((x[5:] for x in f[5:] if x.startswith("enum=")), "")
    t = f"{en}Member | number" if en in enums else TS_NODE[f[2]]
    return f"{f[1]}?: {t}"


def nodes_ts(nodes: Path, enums: dict[str, list[tuple[str, int]]]) -> list[str]:
    """The node classes: interface OneShotNodes (Query, OneShot) and ExecuteNodes, each {in, out}."""
    classes = node_classes(nodes, enums)
    rows = []
    for kind in ("OneShot", "Execute"):
        rows.append(f"interface {kind}Nodes {{")
        rows += [
            f"  {name}: {{ in: {{ {'; '.join(ins)} }}; out: {{ {'; '.join(outs)} }} }};"
            for name, (k, ins, outs) in classes.items()
            if k == kind
        ]
        rows.append("}")
    return rows


def unquote(s: str) -> str:
    """C string literals as their text."""
    return "".join(p.encode().decode("unicode_escape") for p in re.findall(r'"((?:[^"\\]|\\.)*)"', s))


def events() -> list[tuple[str, str, str, str, str]]:
    """include/zonai/events.def: (name, C data, TypeScript handler, thread, what)."""
    found = EVENT.findall((ROOT / "include/zonai/events.def").read_text(encoding="utf-8"))
    return [(m[0], unquote(m[1]), unquote(m[2]), unquote(m[3]), unquote(m[4])) for m in found]


def events_ts() -> list[str]:
    """The SDK's events for game.on (merged into the base file's Events)."""
    return ["interface Events {", *(f"  /** {w} ({t}) */\n  {n}: {ts};" for n, _c, ts, t, w in events()), "}"]


GAME_H = ROOT / "include/zonai/game.h"
OFFSET = re.compile(r"^\s*([A-Z][A-Z0-9_]+)\s*=\s*([^,]+?),?\s*(?:/\*\s*(.*?)\s*\*/)?\s*$")


def offsets() -> list[tuple[str, str]]:
    """game.h's named offsets and constants (its anonymous enums): (name, what it is)."""
    out: list[tuple[str, str]] = []
    lines = GAME_H.read_text(encoding="utf-8").splitlines()
    inside = False
    for i, line in enumerate(lines):
        if line.startswith("enum {"):
            inside = True
        elif line.startswith("};"):
            inside = False
        elif inside and (m := OFFSET.match(line if not line.rstrip().endswith("=") else line + lines[i + 1])):
            out.append((m[1], re.sub(r"\s+", " ", m[3] or "")))
    return out


def offsets_inc() -> str:
    """src/scripts/game_offsets.inc: game.h's names for scripts (game.offsets); the compiler checks each one."""
    rows = [f'{{"{n}", {n}}},' for n, _ in offsets()]
    return (
        "/* Made by tools/gen/docs.py from include/zonai/game.h (make docs): game.offsets in scripts. */\n"
        + "\n".join(rows)
        + "\n"
    )


ZONAI_H = ROOT / "include/zonai/zonai.h"
INPUT_NAME = re.compile(r"^\s*ZN_(BUTTON|KEY)_(\w+)\s*=")


GD_EXTRA = [  # the prelude's gd.fake: a number or a boolean too
    "    fake(path: string, value: string | number | boolean): number;",
]
MEM_EXTRA = [  # game.mem beside the natives (src/scripts/reach.m)
    "    /** signed: undefined where nothing can be read */",
    "    i8(address: number): number | undefined;",
    "    i16(address: number): number | undefined;",
    "    i32(address: number): number | undefined;",
    "    i64(address: number): number | undefined;",
    "    /** the C string a pointer at ptrAt leads to (most bytes, 256) */",
    "    cstr(ptrAt: number, most?: number): string | undefined;",
    "    vec3(address: number): Vec3 | undefined;",
    "    set_vec3(address: number, v: Vec3): boolean;",
    "    /** n bytes (64 KB at most) */",
    "    read(address: number, n: number): Uint8Array | undefined;",
    "    write(address: number, bytes: ArrayLike<number>): boolean;",
]


def inputs() -> dict[str, list[str]]:
    """zonai.h's button bits and Mac key codes: their names without ZN_BUTTON_ / ZN_KEY_."""
    out: dict[str, list[str]] = {"BUTTON": [], "KEY": []}
    for line in ZONAI_H.read_text(encoding="utf-8").splitlines():
        if m := INPUT_NAME.match(line):
            out[m[1]].append(m[2])
    return out


def inputs_inc() -> str:
    """src/scripts/zonai_inputs.inc: zonai.h's buttons and keys for scripts (game.buttons, game.keys)."""
    names = inputs()
    rows = [f"BUTTON({n})" for n in names["BUTTON"]] + [f"KEY({n})" for n in names["KEY"]]
    return (
        "/* Made by tools/gen/docs.py from include/zonai/zonai.h (make docs): game.buttons, game.keys in scripts. */\n"
        + "\n".join(rows)
        + "\n"
    )


def inputs_ts() -> list[str]:
    """game.buttons' and game.keys' typings."""
    names = inputs()
    return [
        "/** zonai.h's controller buttons: game.pad.read()'s held and pressed bits, game.pad.holdBack's */",
        "interface GameButtons {",
        *(f"  readonly {n}: number;" for n in names["BUTTON"]),
        "}",
        "/** zonai.h's Mac key codes: game.on(\"key\")'s */",
        "interface GameKeys {",
        *(f"  readonly {n}: number;" for n in names["KEY"]),
        "}",
    ]


def offsets_ts() -> list[str]:
    """game.offsets' typings: each name with game.h's comment."""
    rows = [
        "/** game.h's named offsets and constants (include/zonai/game.h; docs/c/game-objects.md) */",
        "interface GameOffsets {",
    ]
    for name, what in offsets():
        rows += [f"  /** {what} */" if what else "", f"  readonly {name}: number;"]
    return [r for r in rows if r] + ["}"]


def dts(nodes: Path, enums_path: Path, gamedata: Path) -> str:
    """game.d.ts."""
    enums = read_enums(enums_path)
    if "PouchCategory" not in enums:
        enums["PouchCategory"] = []
    areas: dict[str, list[str]] = {}
    for native in NATIVE.findall((ROOT / "include/zonai/natives.def").read_text(encoding="utf-8")):
        if native[0] != "node":
            areas.setdefault(native[0], []).append(native_ts(native, enums))
    rows = [
        BASE_DTS.read_text(encoding="utf-8").rstrip("\n"),
        "// ---- generated (tools/gen/docs.py --dts: natives.def, the game's enums, nodes and game data names) ----",
        *enums_ts(enums),
        *gd_ts(gamedata),
        *nodes_ts(nodes, enums),
        *events_ts(),
        *offsets_ts(),
        *inputs_ts(),
        "interface Game {",
    ]
    for area, methods in areas.items():
        extra = (
            [
                "    /** the pouch's items: [{index, name, count, effect?, value?}] */",
                "    items(category: PouchCategoryMember | number): PouchItem[];",
            ]
            if area == "pouch"
            else MEM_EXTRA
            if area == "mem"
            else GD_EXTRA
            if area == "gd"
            else []
        )
        rows += [f"  {area}: {{", *methods, *extra, "  };"]
    rows.append("}")
    return "\n".join(rows) + "\n"


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--nodes", type=Path, default=NODES)
    ap.add_argument("--enums", type=Path, default=ENUMS)
    ap.add_argument("--gamedata", type=Path, default=GAMEDATA)
    ap.add_argument("--dts", type=Path, help="the scripts' folder: game.d.ts and tsconfig.json there")
    a = ap.parse_args()
    if a.dts:
        a.dts.mkdir(parents=True, exist_ok=True)
        (a.dts / "game.d.ts").write_text(dts(a.nodes, a.enums, a.gamedata), encoding="utf-8")
        tsconfig = {**json.loads(BASE_TSCONFIG.read_text(encoding="utf-8")), "include": ["*.ts", "*.js", "lib/**/*"]}
        (a.dts / "tsconfig.json").write_text(json.dumps(tsconfig, indent=2) + "\n", encoding="utf-8")
        (a.dts / "jsconfig.json").unlink(missing_ok=True)  # before TypeScript: tsconfig.json covers .js files too
        print(f"game.d.ts, tsconfig.json -> {a.dts}")
        return
    if not a.nodes.is_file():
        print(f"{a.nodes}: none (zn.py install makes it): no nodes.md")
        return
    out = ROOT / "build/docs"
    out.mkdir(parents=True, exist_ok=True)
    (out / "nodes.md").write_text(nodes_md(a.nodes), encoding="utf-8")
    print(f"nodes.md -> {out}")


if __name__ == "__main__":
    main()
