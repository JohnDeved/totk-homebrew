#!/usr/bin/env python3
"""The SDK's reference, generated: build/docs/natives.md (natives.def) and build/docs/nodes.md (a nodes.txt).

tools/gen/docs.py [--nodes <nodes.txt>]  (default: the installed one, <data>/homebrew/nodes.txt; make docs)
tools/gen/docs.py --dts <dir> [--nodes ...] [--enums <enums.txt>] [--gamedata <gamedata.txt>]
  the scripts' typings: <dir>/game.d.ts (natives.def, the game's enums, nodes and game data names) and a
  jsconfig.json, so an editor (VS Code) completes and checks the scripts there (hb.py install: <data>/homebrew/scripts)
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK/homebrew"
NODES, ENUMS, GAMEDATA = DATA / "nodes.txt", DATA / "enums.txt", DATA / "gamedata.txt"
TS_IN = {"i": "number", "f": "number", "s": "string", "p": "Actor", "v": "Vec3"}
TS_OUT = {"I": "number", "F": "number", "V": "Vec3", "S": "string", "L": "string", "T": "string"}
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
JSCONFIG = """{
  "compilerOptions": { "checkJs": true, "noEmit": true, "target": "ES2022", "lib": ["ES2022"] },
  "include": ["*.js", "game.d.ts"]
}
"""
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
    text = (ROOT / "include/homebrew/natives.def").read_text(encoding="utf-8")
    rows = [
        "# The SDK's natives",
        "",
        "From `include/homebrew/natives.def` (C: `sdk->area_name(...)`; socket: `tools/hb call",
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
        f"From `{nodes.name}` (tools/gen/nodes.py). Run one: `tools/hb node <Name>",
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


GAME_TS = """interface PouchItem { index: number; name: string; count: number; effect?: string; value?: number }
interface PatchContext {
  /** a register x0..x30 */
  x(i: number): number;
  setX(i: number, v: number): void;
  /** a prefix: return v at once (the function is not run) */
  ret(v: number): void;
  /** a postfix: the function's argument i */
  arg(i: number): number;
}
interface NodeState<N extends keyof ExecuteNodes> {
  state: string;
  done: boolean;
  head: string;
  outputs: Partial<ExecuteNodes[N]["out"]>;
}
interface Running<N extends keyof ExecuteNodes> {
  id: number;
  readonly state: string;
  readonly done: boolean;
  readonly outputs: Partial<ExecuteNodes[N]["out"]>;
  stop(): number;
  then(fn: (s: NodeState<N>) => void): void;
}
interface NodeFn {
  /** a Query or OneShot node run once: its outputs (throws why not) */
  <N extends keyof OneShotNodes>(name: N, params?: OneShotNodes[N]["in"], owner?: Actor): OneShotNodes[N]["out"];
  /** an Execute node over frames */
  start<N extends keyof ExecuteNodes>(name: N, params?: ExecuteNodes[N]["in"], owner?: Actor): Running<N>;
}
interface Events {
  frame: () => void;
  save_write: (path: string) => void;
  save_read: (path: string) => void;
  store_loaded: (slot: number) => void;
  pouch_changed: (e: { category: PouchCategoryMember; index: number; item: string; old: number; new: number }) => void;
  menu_open: () => void;
  menu_close: () => void;
}
"""


def dts(nodes: Path, enums_path: Path, gamedata: Path) -> str:
    """game.d.ts."""
    enums = read_enums(enums_path)
    if "PouchCategory" not in enums:
        enums["PouchCategory"] = []
    areas: dict[str, list[str]] = {}
    for native in NATIVE.findall((ROOT / "include/homebrew/natives.def").read_text(encoding="utf-8")):
        if native[0] != "node":
            areas.setdefault(native[0], []).append(native_ts(native, enums))
    rows = [
        "// The scripts' API (tools/gen/docs.py --dts: natives.def, the game's enums, nodes and game data names).",
        "type Vec3 = [number, number, number];",
        '/** an actor: its address, or "player" */',
        'type Actor = number | "player";',
        "type AnyString = string & {};",
        *enums_ts(enums),
        *gd_ts(gamedata),
        *nodes_ts(nodes, enums),
        GAME_TS,
        "interface Game {",
    ]
    for area, methods in areas.items():
        extra = (
            [
                "    /** the pouch's items: [{index, name, count, effect?, value?}] */",
                "    items(category: PouchCategoryMember | number): PouchItem[];",
            ]
            if area == "pouch"
            else []
        )
        rows += [f"  {area}: {{", *methods, *extra, "  };"]
    rows += [
        "  node: NodeFn;",
        "  /** the game's enums: game.enum.PouchCategory.Bow */",
        "  enum: Enums;",
        "  /** at a script's top level: fn on each event */",
        "  on<E extends keyof Events>(event: E, fn: Events[E]): boolean;",
        "  /** fn on the game's main thread at its next frame */",
        "  later(fn: () => void): void;",
        "  /** a live number in the Homebrew panel (as <script>.<key>): a function reading it */",
        "  value(key: string, title: string, lo: number, hi: number, fallback: number): () => number;",
        "  patch: {",
        "    hook(place: string, fn: (ctx: PatchContext) => void): boolean;",
        "    prefix(place: string, fn: (ctx: PatchContext) => void): boolean;",
        "    postfix(place: string, fn: (ctx: PatchContext) => void): boolean;",
        "  };",
        "  note(text: string, bad?: boolean): void;",
        "}",
        "declare const game: Game;",
        "declare const console: { log(...parts: unknown[]): void };",
    ]
    return "\n".join(rows) + "\n"


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--nodes", type=Path, default=NODES)
    ap.add_argument("--enums", type=Path, default=ENUMS)
    ap.add_argument("--gamedata", type=Path, default=GAMEDATA)
    ap.add_argument("--dts", type=Path, help="the scripts' folder: game.d.ts and jsconfig.json there")
    a = ap.parse_args()
    if a.dts:
        a.dts.mkdir(parents=True, exist_ok=True)
        (a.dts / "game.d.ts").write_text(dts(a.nodes, a.enums, a.gamedata), encoding="utf-8")
        (a.dts / "jsconfig.json").write_text(JSCONFIG, encoding="utf-8")
        print(f"game.d.ts, jsconfig.json -> {a.dts}")
        return
    out = ROOT / "build/docs"
    out.mkdir(parents=True, exist_ok=True)
    (out / "natives.md").write_text(natives_md() + "\n", encoding="utf-8")
    written = ["natives.md"]
    if a.nodes.is_file():
        (out / "nodes.md").write_text(nodes_md(a.nodes), encoding="utf-8")
        written.append("nodes.md")
    print(f"{', '.join(written)} -> {out}")


if __name__ == "__main__":
    main()
