#!/usr/bin/env python3.14
r"""The game's enums by name: tools/gen/enums.py <header|check|data|docs> (Python 3.14: romfs.py).

The game's main holds the member lists of its sead enums (SEAD_ENUM texts, parsed in place when it started: "Weapon\0
Bow\0 Arrow", "None\0= 0, Enemy\0= 1"), not their type names: data/enums.txt names the ones the mods use by their first
members, the node definitions (romfs AI/NodeDefinition) name those whose defaults fit one list only. The game data list
has its enums' members (RawValues; a value is its member's murmur3) and its arrays' sizes.
  header [-o include/zonai/game_enums.h]  C: data/enums.txt's enums, game-data hashes and sizes (make enums)
  check                             the header is the game's, each enums.txt line names one list, game.h's
                                    "@<site>" offsets are the ones its instruction there uses (data/names.txt)
  data -o <file>                    every enum with a name, for scripts (game.enum), the socket and the node invoker:
                                    "E <name> <member>=<value> ...", "G <game data value's hash> <member> ..."
  docs -o <file>                    the named enums as Markdown (make docs)
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import textwrap
from dataclasses import dataclass
from pathlib import Path
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from collections.abc import Callable

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py
sys.path.insert(0, str(Path(__file__).resolve().parent))
import game_build
import romfs
from gdnames import LIST as GD_LIST
from gdnames import murmur3

ROOT = Path(__file__).resolve().parents[2]
MAIN = Path("/Applications/Tears of the Kingdom.app/Contents/Resources/totk/rewritten/v143/main.patched.bin")
SPEC, HEADER, GAME_H, NAMES = (
    ROOT / p for p in ("data/enums.txt", "include/zonai/game_enums.h", "include/zonai/game.h", "data/names.txt")
)
AIDEFN = r"AI/NodeDefinition/Node\.Product\.\d+\.aidefn\.byml(\.zs)?"
TEXT, DATA_END = game_build.TEXT_END, game_build.DATA_END  # main's code, then its data
ID, NUM = rb"[A-Za-z_][A-Za-z0-9_]*", rb"-?(?:0x[0-9A-Fa-f]+|[0-9]+)"
SEAD_LIST = re.compile(
    rb"(?<=\x00)" + ID + rb"(?:\x00(?: |= ?" + NUM + rb", ?)" + ID + rb")+(?:\x00= ?" + NUM + rb")?(?=\x00)"
)
MEMBER = re.compile(r"([A-Za-z_]\w*)(?:\x00= ?(-?(?:0x[0-9A-Fa-f]+|\d+)))?")
SITE = re.compile(r"(\w+) = (0x[0-9a-fA-F]+|\d+)U?,.*@(\w+)(?:([+-])(0x[0-9a-fA-F]+|\d+))?")
WORD_LIMIT = 0xFFF
ADRP_MASK, ADRP, ADD_MASK_X, ADD_X = 0x9F000000, 0x90000000, 0xFFC00000, 0x91000000  # adrp; add xD, xN, #imm
RODATA_END, VTABLE_GAP, VTABLE_SLOTS = 0x3569000, 56, 4  # an accessor vtable: within 56 bytes before a list's text
NEAR_BEFORE, NEAR_AFTER = 16, 24  # the words around a vtable's use where its field's name is loaded
FIELD = re.compile(rb"[A-Za-z_]\w+")
LDR_STR_MASK, LDR_STR = 0x3B000000, 0x39000000  # ldr / str [xn, #imm12 << scale]
LDUR_MASK, LDUR = 0x3B200000, 0x38000000  # ldur / stur, pre- / post-index: imm9
ADD_MASK, ADD_IMM = 0x7F800000, 0x11000000  # add (immediate)
LLVM_BIN = "/opt/homebrew/opt/llvm/bin:/usr/local/opt/llvm/bin"
Members = list[tuple[str, int]]


@dataclass
class Enum:
    """A named enum: its members and values, where its list is, what it is."""

    name: str
    members: Members
    where: str
    about: str = ""


@dataclass
class Spec:
    """data/enums.txt: enums by first members (with their comments), game-data hashes, sizes."""

    enums: list[tuple[str, list[str], str]]
    hashes: list[str]
    sizes: list[str]


def sead_lists(main: bytes) -> list[tuple[int, Members]]:
    """The parsed sead enum texts in main's data: each one's offset and members (in order, or as their "= N" say)."""
    out = []
    for m in SEAD_LIST.finditer(main, TEXT, DATA_END):
        members, value = [], 0
        for name, given in MEMBER.findall(m.group().decode()):
            value = int(given, 0) if given else value
            members.append((name, value))
            value += 1
        out.append((m.start(), members))
    return out


def read_spec(path: Path) -> Spec:
    """data/enums.txt."""
    spec = Spec([], [], [])
    for line in path.read_text(encoding="utf-8").splitlines():
        text, _, about = line.partition("#")
        words = text.split()
        if len(words) > 2 and words[0] == "enum":  # noqa: PLR2004 (enum <Type> <member> ...)
            spec.enums.append((words[1], words[2:], about.strip()))
        elif words and words[0] == "hash":
            spec.hashes += words[1:]
        elif words and words[0] == "size":
            spec.sizes += words[1:]
    return spec


def one_list(
    lists: list[tuple[int, Members]], test: Callable[[list[str]], bool], what: str
) -> tuple[int, Members] | str:
    """The only list (by its members) passing test, or why there is none."""
    hits = [(at, ms) for at, ms in lists if test([n for n, _ in ms])]
    kinds = {tuple(ms) for _, ms in hits}
    if len(kinds) == 1:
        return hits[0]
    return f"{what}: {'no list' if not hits else f'{len(kinds)} lists'} in main"


def starting(first: list[str]) -> Callable[[list[str]], bool]:
    """A test: a list starting with these members."""
    return lambda members: members[: len(first)] == first


def named(lists: list[tuple[int, Members]], spec: Spec) -> tuple[list[Enum], list[str]]:
    """data/enums.txt's enums found in main, and its lines that name no list or several."""
    found, errors = [], []
    for name, first, about in spec.enums:
        hit = one_list(lists, starting(first), f"{name} ({' '.join(first)})")
        if isinstance(hit, str):
            errors.append(hit)
        else:
            found.append(Enum(name, hit[1], f"main+{hit[0]:#x}", about))
    return found, errors


def node_defaults(rom: romfs.Rom) -> dict[str, set[str]]:
    """The node definitions' input types (not const ones) with the member names their defaults give."""
    path = next((p for p in sorted(rom.files) if re.fullmatch(AIDEFN, p)), None)
    doc = romfs.Byml8(rom.read(path)).document() if path else {}
    defaults: dict[str, set[str]] = {}
    for node in doc.values() if isinstance(doc, dict) else ():
        inputs = node.get("Inputs") if isinstance(node, dict) else None
        for kind, params in inputs.items() if isinstance(inputs, dict) else ():
            for p in params.values() if isinstance(params, dict) and not kind.startswith("const ") else ():
                v = p.get("default") if isinstance(p, dict) else None
                if isinstance(v, str) and re.fullmatch(r"[A-Za-z_]\w*", v):
                    defaults.setdefault(kind, set()).add(v)
    return defaults


def adrp_target(words: memoryview, i: int) -> int | None:
    """Where an adrp at word i and the add on its register (within 4 words) point, or None."""
    w = words[i]
    imm = ((((w >> 5) & 0x7FFFF) << 2) | ((w >> 29) & 3)) << 12
    page = ((i * 4) & ~0xFFF) + (imm - (1 << 33) if imm & (1 << 32) else imm)
    for j in range(1, 5):
        v = words[i + j] if i + j < len(words) else 0
        if (v & ADD_MASK_X) == ADD_X and ((v >> 5) & 31) == (w & 31):
            return page + ((v >> 10) & WORD_LIMIT)
    return None


def u64(main: bytes, at: int) -> int:
    """The 8 bytes at an offset."""
    return int.from_bytes(main[at : at + 8], "little")


def accessors(main: bytes, lists: list[tuple[int, Members]]) -> dict[int, int]:
    """Each list's accessor vtable (just before its text: code pointers, 4 at least), by slot address: its list."""
    out: dict[int, int] = {}
    for li, (at, _) in enumerate(lists):
        p = at - 8
        while p > at - VTABLE_GAP and u64(main, p) == 0:
            p -= 8
        end, slots = p, 0
        while 0 < u64(main, p) < TEXT:
            slots += 1
            p -= 8
        if slots >= VTABLE_SLOTS:
            out |= dict.fromkeys(range(p + 8, end + 8, 8), li)
    return out


def field_names(main: bytes, lists: list[tuple[int, Members]]) -> dict[int, set[str]]:
    """Each list's field names: identifiers loaded near each use of its accessor vtable ("TargetActionVerb").

    The game's reflection names a field where it uses the field's enum; its accessor vtable sits before the list's text.
    """
    vtables = accessors(main, lists)
    words = memoryview(main)[: TEXT - TEXT % 4].cast("I")
    uses: dict[int, list[int]] = {}
    for i in range(len(words) - 5):
        if (words[i] & ADRP_MASK) == ADRP and (t := adrp_target(words, i)) in vtables:
            uses.setdefault(vtables[t], []).append(i)
    found: dict[int, set[str]] = {}
    for li, at in uses.items():
        for i in at:
            for q in range(max(i - NEAR_BEFORE, 0), min(i + NEAR_AFTER, len(words) - 5)):
                t = adrp_target(words, q) if (words[q] & ADRP_MASK) == ADRP else None
                end = main.find(b"\0", t, t + 80) if t and TEXT <= t < RODATA_END else -1
                if t and end > t and FIELD.fullmatch(main[t:end]):
                    found.setdefault(li, set()).add(main[t:end].decode())
    return found


def type_list(values: set[str], name: str, lists: list[tuple[int, Members]], fields: dict[int, set[str]]) -> int:
    """A type's list: by its field names and defaults, else by its defaults alone (two at least); -1 for none."""
    by_field = {tuple(lists[li][1]): li for li, fs in fields.items() if name in fs and holds(lists[li], values)}
    by_values = {tuple(ms): li for li, (_, ms) in enumerate(lists) if len(values) > 1 and holds(lists[li], values)}
    hit = by_field if len(by_field) == 1 else by_values
    return next(iter(hit.values())) if len(hit) == 1 else -1


def node_kinds(defaults: dict[str, set[str]], lists: list[tuple[int, Members]], main: bytes) -> dict[str, Enum]:
    """The node definitions' enum types, each type's named enum (its list: type_list).

    Of types on one list, those its field names name (as such, or as their end: TargetActionVerb) win.
    """
    fields = field_names(main, lists)
    short = {k: k.rsplit("::", 1)[-1] for k in defaults}
    on_list: dict[int, list[str]] = {}
    for kind, values in defaults.items():
        li = type_list(values, short[kind], lists, fields)
        if li >= 0:
            on_list.setdefault(li, []).append(kind)
    out = {}
    names = list(short.values())
    for li, kinds in on_list.items():
        named = [k for k in kinds if any(f.endswith(short[k]) for f in fields.get(li, ()))]
        for kind in sorted(named or kinds):
            name = short[kind] if names.count(short[kind]) == 1 else kind.replace("::", "_")
            out[kind] = Enum(name, lists[li][1], f"main+{lists[li][0]:#x}", f"the node definitions' {kind}")
    return out


def holds(entry: tuple[int, Members], values: set[str]) -> bool:
    """Whether a list has all of these members."""
    return values <= {n for n, _ in entry[1]}


def from_nodes(rom: romfs.Rom, lists: list[tuple[int, Members]], main: bytes, taken: set[str]) -> list[Enum]:
    """The node definitions' named enums whose names data/enums.txt's do not take."""
    return [e for e in node_kinds(node_defaults(rom), lists, main).values() if e.name not in taken]


def game_data(rom: romfs.Rom) -> dict[str, list[dict[str, romfs.Byml]]]:
    """The game data list's values by type."""
    path = next(p for p in sorted(rom.files) if re.fullmatch(GD_LIST, p))
    doc = romfs.Byml8(rom.read(path)).document()
    data = doc.get("Data") if isinstance(doc, dict) else None
    out: dict[str, list[dict[str, romfs.Byml]]] = {}
    for kind, entries in data.items() if isinstance(data, dict) else ():
        out[kind] = [e for e in entries if isinstance(e, dict)] if isinstance(entries, list) else []
    return out


def gd_names(data: dict[str, list[dict[str, romfs.Byml]]], spec: Spec) -> tuple[list[str], list[str]]:
    """The C lines for data/enums.txt's hashes and sizes, and the names the game data does not have."""
    hashes: set[int] = set()
    sizes: dict[int, int] = {}
    for entries in data.values():
        for e in entries:
            h, size, fields = e.get("Hash"), e.get("Size"), e.get("DefaultValue")
            if not isinstance(h, int):
                continue
            hashes.add(h)
            for f in fields if isinstance(fields, list) else ():
                field = f.get("Hash") if isinstance(f, dict) else None
                if isinstance(field, int):
                    hashes.add(field)
            if isinstance(size, int):
                sizes[h] = size
    lines, errors = (
        ["/* game-data names (murmur3: the game data getters' hash; unsigned: above INT_MAX) */", "enum {"],
        [],
    )
    for name in spec.hashes:
        h = murmur3(name.encode())
        lines.append(f'    GD_HASH_{c_name(name)} = {h:#010x}U, /* "{name}" */')
        errors += [] if h in hashes else [f"hash {name}: not a game data name"]
    lines += ["};", "", "/* game-data arrays' sizes */", "enum {"]
    for name in spec.sizes:
        size = sizes.get(murmur3(name.encode()))
        lines.append(f"    GD_SIZE_{c_name(name)} = {size}, /* {name} */")
        errors += [] if size is not None else [f"size {name}: not a game data array"]
    return [*lines, "};"], errors


def c_name(name: str) -> str:
    """ScraBuild -> SCRA_BUILD, Pouch.Bow.Content -> POUCH_BOW_CONTENT."""
    name = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", name)
    name = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1_\2", name)
    return re.sub(r"\W+", "_", name).upper()


def header(enums: list[Enum], gd: list[str]) -> str:
    """include/zonai/game_enums.h."""
    rows = [
        "/* The game's enums and game-data names the mods use: made by tools/gen/enums.py (make enums) from",
        "   data/enums.txt, the game's main (its sead enum lists) and its game data list. Not edited by hand: zn.py",
        "   check compares it with the game. */",
        "#pragma once",
    ]
    for e in enums:
        comment = textwrap.wrap(f"/* {e.about} ({e.where}) */", width=120, subsequent_indent="   ")
        rows += ["", *comment, f"enum {e.name} {{"]
        rows += [f"    {c_name(e.name)}_{c_name(n)} = {v}," for n, v in e.members]
        rows.append("};")
    rows += ["", *gd]
    return "\n".join(rows) + "\n"


def formatted(text: str, path: Path) -> str:
    """The text as clang-format (Homebrew's LLVM, the project's .clang-format) has it, when it is there."""
    tool = shutil.which("clang-format", path=LLVM_BIN)
    if not tool:
        return text
    done = subprocess.run([tool, f"--assume-filename={path}"], input=text, capture_output=True, text=True, check=False)
    return done.stdout if done.returncode == 0 else text


def site_errors(main: bytes) -> list[str]:
    """game.h's "@<site>[+-off]" offsets that are not the immediate of the instruction there."""
    sites = {}
    for line in NAMES.read_text(encoding="utf-8").splitlines():
        m = re.match(r"main\+0x([0-9a-f]+) (\S+)", line)
        if m:
            sites[m.group(2)] = int(m.group(1), 16)
    errors = []
    for line in GAME_H.read_text(encoding="utf-8").splitlines() if GAME_H.is_file() else ():
        m = SITE.search(line)
        if not m:
            continue
        name, value, site, sign, delta = m.groups()
        at = sites.get(site)
        if at is None:
            errors.append(f"game.h {name}: no site {site} in data/names.txt")
            continue
        at += (-1 if sign == "-" else 1) * int(delta, 0) if delta else 0
        word = int.from_bytes(main[at : at + 4], "little")
        if immediate(word) != int(value, 0):
            errors.append(f"game.h {name} = {value}: main+{at:#x} ({word:#010x}) uses {immediate(word)}")
    return errors


def immediate(word: int) -> int | None:
    """The offset an ldr / str (unsigned, unscaled, pre- / post-index) or the immediate an add (immediate) uses."""
    if word & LDR_STR_MASK == LDR_STR:
        size, simd, opc = word >> 30, (word >> 26) & 1, (word >> 22) & 3
        return ((word >> 10) & WORD_LIMIT) << (size | ((opc & 2) << 1) if simd else size)
    if word & LDUR_MASK == LDUR:
        imm = (word >> 12) & 0x1FF
        return imm - 0x200 if imm & 0x100 else imm
    if word & ADD_MASK == ADD_IMM:
        return ((word >> 10) & WORD_LIMIT) << (12 if word & 0x400000 else 0)
    return None


def data_lines(enums: list[Enum], data: dict[str, list[dict[str, romfs.Byml]]]) -> list[str]:
    """The runtime's enums file: the named enums, then the game data's (by each value's hash)."""
    lines = [
        (
            "# the game's enums with a name (tools/gen/enums.py data): E <name> <member>=<value> ...; G <a game data "
            "value's hash> <its members> ... (each member's value its murmur3)"
        )
    ]
    lines += [f"E {e.name} {' '.join(f'{n}={v}' for n, v in e.members)}" for e in enums]
    for kind in ("Enum", "EnumArray"):
        for e in data.get(kind, []):
            raw, h = e.get("RawValues"), e.get("Hash")
            if isinstance(raw, list) and isinstance(h, int):
                lines.append(f"G {h:#010x} {' '.join(str(r) for r in raw)}")
    return lines


def docs(enums: list[Enum]) -> str:
    """The named enums as Markdown."""
    rows = [
        "# The game's enums",
        "",
        "From the game's main and romfs (tools/gen/enums.py). C: `include/zonai/game_enums.h`;",
        "JavaScript: `game.enum.<Name>.<Member>`; the socket and node parameters take member names.",
        "",
    ]
    for e in enums:
        rows += [f"## {e.name}", "", f"{e.about} ({e.where}).", "", ", ".join(f"`{n}` {v}" for n, v in e.members), ""]
    return "\n".join(rows)


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["header", "check", "data", "docs"])
    ap.add_argument("-o", type=Path, help="the output (header: include/zonai/game_enums.h)")
    ap.add_argument("--main", type=Path, default=MAIN, help="the game's main.patched.bin")
    a = ap.parse_args()
    if a.command in {"data", "docs"} and not a.o:
        ap.error(f"{a.command}: -o <file>")
    main_bytes = a.main.read_bytes()
    lists = sead_lists(main_bytes)
    rom = romfs.Rom()
    spec = read_spec(SPEC)
    enums, errors = named(lists, spec)
    data = game_data(rom)
    gd, gd_errors = gd_names(data, spec)
    errors += gd_errors
    if a.command == "header" and not errors:
        out = a.o or HEADER
        out.write_text(formatted(header(enums, gd), HEADER), encoding="utf-8")
        print(f"{len(enums)} enums, {len(spec.hashes) + len(spec.sizes)} game-data names -> {out}")
    elif a.command == "check":
        want = re.sub(r"\s+", "", header(enums, gd))
        errors += (
            []
            if re.sub(r"\s+", "", HEADER.read_text(encoding="utf-8")) == want
            else [f"{HEADER.relative_to(ROOT)} is not the game's: make enums"]
        )
        errors += site_errors(main_bytes)
    elif a.command in {"data", "docs"} and not errors:
        everything = enums + from_nodes(rom, lists, main_bytes, {e.name for e in enums})
        a.o.parent.mkdir(parents=True, exist_ok=True)
        text = "\n".join(data_lines(everything, data)) + "\n" if a.command == "data" else docs(everything)
        a.o.write_text(text, encoding="utf-8")
        print(f"{len(everything)} named enums ({len(lists)} lists in main) -> {a.o}")
    for e in errors:
        print(f"enums: {e}", file=sys.stderr)
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
