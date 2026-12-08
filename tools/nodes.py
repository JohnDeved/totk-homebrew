#!/usr/bin/env python3.14
r"""The game's script nodes for the SDK's node invoker: tools/nodes.py [-o nodes.txt] [--main main.patched.bin].

A node class (AI and sequence script, e.g. QueryGetPouchContentNumByActorName) has a vtable of 35 entries: slot 17
returns its name (a leaf: adrp x0 / add x0 / ret), slot 24 registers its parameters (each a name, then add x2, xN,
#offset, then bl to the registration function of its type and direction), slot 34 runs it. A parameter's slot in the
node holds a pointer to its value, tagged in bits 0..1 (the run reads *(T *)(slot & ~3)). The romfs's node definitions
(AI/NodeDefinition/Node.Product.*.aidefn.byml) add the inputs' defaults and enum types.

The output, a line each (derived from the game: written at install, not kept in git):
  N <name> <kind> <vtable> <run> <context: 1 when the run reads the node's +8 or +0x10, the owner's context> <plain>
    plain: 1 when its destructor (slot 2) is the nodes' common one: no member objects (an actor link, a buffer) that
    its constructor would make, so the invoker may build it by hand
  P <name> <type> <dir> <offset> [<default>]     type: bool int float string vec3 ptr ?<registration>; dir: in out fixed
                                                 (an enum's default, a name in the definitions, is left out: 0)
"""

from __future__ import annotations

import argparse
import re
import struct
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import romfs

MAIN = Path("/Applications/Tears of the Kingdom.app/Contents/Resources/totk/rewritten/v143/main.patched.bin")
AIDEFN = r"AI/NodeDefinition/Node\.Product\.\d+\.aidefn\.byml"
TEXT, DATA_END = 0x2BBC000, 0x3ADF000  # main's code, then its data (vtables)
NAME_SLOT, PARAMS_SLOT, RUN_SLOT, DTOR_SLOT = 17, 24, 34, 2  # of 35 (sead: 0, 1 its type info; 2, 3 destructors)
RET, ADRP_X0, ADD_X0 = 0xD65F03C0, 0x90000000, 0x91000000
BRANCH_MASK, B, BL = 0xFC000000, 0x14000000, 0x94000000
LDR_X0_MASK, LDR_X0 = 0xFFC003E0, 0xF9400000  # ldr xT, [x0, #imm]
MOV_MASK, MOV_X0 = 0xFFE0FFE0, 0xAA0003E0  # mov x0, xN
X0_WRITES = {0x11000000, 0x12800000, 0x52800000}  # add / movn / movz into x0 (under 0x7f800000)
X2 = 2  # the offset argument's register
KIND = re.compile(r"(SeqOneShot|SeqQuery|SeqExecute|OneShot|Query|Execute)[A-Za-z0-9_]+")
PARAM_NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_]{0,63}")
SCAN_END, CONTEXT_SCAN = 0x1000, 0x80  # how far slot 24 and a run are read
CONTEXT_OFFSETS = {8, 0x10}
REGISTRATION = {  # registration function -> (type, direction), from slot 24s whose types the definitions give
    0x28FE0: ("bool", "in"),
    0x130B0: ("bool", "out"),
    0x27EE0: ("bool", "fixed"),
    0x1CC244: ("int", "in"),
    0x19F448: ("int", "out"),
    0xBEBC: ("int", "fixed"),
    0x15A20: ("float", "in"),
    0x2D420: ("float", "out"),
    0x22900: ("float", "fixed"),
    0x23EA64: ("string", "in"),
    0x545650: ("string", "out"),
    0x225E4: ("string", "fixed"),
    0x1FA7D0: ("vec3", "in"),
    0x2D100: ("vec3", "out"),
    0xAE0010: ("vec3", "fixed"),
    0x1BDE1C: ("ptr", "in"),
    0x2CE50: ("ptr", "out"),
}


class Code:
    """main.patched.bin: its words (code) and pointers (data)."""

    def __init__(self, path: Path) -> None:
        """The file, and its code as words."""
        self.data = path.read_bytes()
        self.words = memoryview(self.data)[: TEXT - TEXT % 4].cast("I")

    def u64(self, at: int) -> int:
        """The 8 bytes at an offset."""
        return int(struct.unpack_from("<Q", self.data, at)[0])

    def cstr(self, at: int) -> str:
        """The C string at an offset ("" for none)."""
        end = self.data.find(b"\0", at, at + 200)
        return self.data[at:end].decode("latin1") if end > at else ""


def adrp(pc: int, w: int) -> int:
    """The page an adrp at pc makes."""
    imm = ((((w >> 5) & 0x7FFFF) << 2) | ((w >> 29) & 3)) << 12
    if imm & (1 << 32):
        imm -= 1 << 33
    return (pc & ~0xFFF) + imm


def bl_target(pc: int, w: int) -> int:
    """Where a bl at pc goes."""
    imm = w & 0x3FFFFFF
    if imm & (1 << 25):
        imm -= 1 << 26
    return pc + imm * 4


def name_leaves(code: Code) -> dict[int, str]:
    """Every adrp x0 / add x0, x0 / ret whose string is a node class name: its address and the name."""
    leaves = {}
    for m in re.finditer(rb"\xc0\x03\x5f\xd6", code.data[:TEXT]):
        pc = m.start() - 8
        if pc % 4 or pc < 0:
            continue
        w0, w1 = code.words[pc // 4], code.words[pc // 4 + 1]
        if (w0 & 0x9F00001F) == ADRP_X0 and (w1 & 0xFFC003FF) == ADD_X0:
            s = adrp(pc, w0) + ((w1 >> 10) & 0xFFF)
            name = code.cstr(s) if 0 < s < len(code.data) else ""
            if KIND.fullmatch(name):
                leaves[pc] = name
    return leaves


def vtables(code: Code, leaves: dict[int, str]) -> dict[str, tuple[int, int, int]]:
    """Each class's vtable (slot 17 its name leaf), slot 24 and slot 34 (both in code)."""
    out = {}
    pointers = memoryview(code.data)[TEXT:DATA_END].cast("Q")
    for i, v in enumerate(pointers):
        if v in leaves:
            base = TEXT + i * 8 - NAME_SLOT * 8
            params, run = code.u64(base + PARAMS_SLOT * 8), code.u64(base + RUN_SLOT * 8)
            if 0 < params < TEXT and 0 < run < TEXT:
                out[leaves[v]] = (base, params, run)
    return out


def params(code: Code, fn: int) -> list[tuple[str, int, int]]:
    """Slot 24's parameters: (name, registration function, offset), in order."""
    out: list[tuple[str, int, int]] = []
    pages: dict[int, int] = {}
    name: str | None = None
    off: int | None = None
    for pc in range(fn, fn + SCAN_END, 4):
        w = code.words[pc // 4]
        if w == RET or ((w & BRANCH_MASK) == B and pc > fn):  # ret, or a tail call
            break
        if (w & 0x9F000000) == ADRP_X0:
            pages[w & 31] = adrp(pc, w)
        elif (w & 0xFFC00000) == ADD_X0:
            rd, rn, imm = w & 31, (w >> 5) & 31, (w >> 10) & 0xFFF
            if rd == X2:
                off = imm
            elif rn in pages and PARAM_NAME.fullmatch(s := code.cstr(pages[rn] + imm)):
                name = s
        elif (w & BRANCH_MASK) == BL:
            if name and off is not None:
                out.append((name, bl_target(pc, w), off))
            name, off = None, None
    return out


def reads_context(code: Code, fn: int) -> bool:
    """Whether a run reads [x0, #8] or [x0, #0x10] (the owner's context) before x0 changes (a rough test)."""
    for pc in range(fn, fn + CONTEXT_SCAN, 4):
        w = code.words[pc // 4]
        if (w & LDR_X0_MASK) == LDR_X0 and ((w >> 10) & 0xFFF) * 8 in CONTEXT_OFFSETS:
            return True
        if (w & 31) == 0 and ((w & 0x7F800000) in X0_WRITES or (w & MOV_MASK) == MOV_X0):
            return False
    return False


def definitions() -> dict[str, romfs.Byml]:
    """The romfs's node definitions by name (empty when the romfs is not there)."""
    try:
        rom = romfs.Rom()
    except (OSError, SystemExit):
        return {}
    path = next((p for p in sorted(rom.files) if re.fullmatch(AIDEFN + r"(\.zs)?", p)), None)
    doc = romfs.Byml8(rom.read(path)).document() if path else None
    nodes = doc.get("Nodes", doc) if isinstance(doc, dict) else None
    return dict(nodes) if isinstance(nodes, dict) else {}


def default(defn: romfs.Byml, name: str, kind: str) -> str:
    """An input's default in the definitions as text ("" for none; an enum's, given by its name, is not known here)."""
    inputs = defn.get("Inputs") if isinstance(defn, dict) else None
    for group in inputs.values() if isinstance(inputs, dict) else ():
        entry = group.get(name) if isinstance(group, dict) else None
        if isinstance(entry, dict):
            v = entry.get("default")
            if isinstance(v, bool):
                return "1" if v else "0"
            if isinstance(v, (int, float)) and kind in {"int", "float", "bool"}:
                return str(v)
            if isinstance(v, str) and v and kind == "string" and " " not in v:
                return v
    return ""


def kind_of(name: str) -> str:
    """Query, OneShot, Execute (Seq... as the same)."""
    m = KIND.fullmatch(name)
    return m.group(1).removeprefix("Seq") if m else "?"


def schema(code: Code, classes: dict[str, tuple[int, int, int]], defs: dict[str, romfs.Byml]) -> tuple[list[str], int]:
    """The N and P lines of every class, and how many have every parameter typed."""
    dtors = Counter(code.u64(vt + DTOR_SLOT * 8) for vt, _, _ in classes.values())
    base_dtor = dtors.most_common(1)[0][0] if dtors else 0
    lines, typed = [], 0
    for name in sorted(classes):
        vtable, params_fn, run = classes[name]
        ps = params(code, params_fn)
        plain = int(code.u64(vtable + DTOR_SLOT * 8) == base_dtor)
        lines.append(f"N {name} {kind_of(name)} {vtable:#x} {run:#x} {int(reads_context(code, run))} {plain}")
        typed += all(reg in REGISTRATION for _, reg, _ in ps)
        for pname, reg, off in ps:
            t, d = REGISTRATION.get(reg, (f"?{reg:#x}", "?"))
            value = default(defs.get(name, {}), pname, t)
            lines.append(f"P {pname} {t} {d} {off:#x}{' ' + value if value else ''}")
    return lines, typed


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("-o", type=Path, help="the output (default: standard output)")
    ap.add_argument("--main", type=Path, default=MAIN)
    a = ap.parse_args()
    code = Code(a.main)
    classes = vtables(code, name_leaves(code))
    defs = definitions()
    lines, typed = schema(code, classes, defs)
    head = f"# {len(classes)} node classes from {a.main.name} (tools/nodes.py; derived from the game, not kept in git)"
    text = "\n".join([head, *lines]) + "\n"
    if a.o:
        a.o.parent.mkdir(parents=True, exist_ok=True)
        a.o.write_text(text, encoding="utf-8")
        print(f"{len(classes)} classes ({typed} with every parameter typed), {len(defs)} definitions -> {a.o}")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
