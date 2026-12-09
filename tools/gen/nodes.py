#!/usr/bin/env python3.14
r"""The game's script nodes for the SDK's node invoker: tools/gen/nodes.py [-o nodes.txt] [--main main.patched.bin].

A node class (AI and sequence script, e.g. QueryGetPouchContentNumByActorName) has a vtable of 34 or 35 entries: slot 17
returns its name (a leaf: adrp x0 / add x0 / ret), slot 24 registers its parameters (each a name, then add x2, xN,
#offset with xN the node, then bl to the registration function of its type and direction; a parent's parameters
through a call or tail call to its slot 24 first), slots 25, 26, 27 enter, update and leave it (each (node, CalcArg *)),
slot 15 its result (status >> 30: 0 none, 1 busy, 2 success, 3 failure), slot 34 a Query's or OneShot's run (their base
enter calls it through the vtable's +0x110). A parameter's slot in the node holds a pointer to its value, tagged in bits
0..1 (the run reads *(T *)(slot & ~3)). The class's size is its create function's (mov w0, #size; bl heap_new). The
romfs's node definitions (AI/NodeDefinition/Node.Product.*.aidefn.byml) add the inputs' defaults and enum types; an enum
input is an int (its member's value), its type named as tools/gen/enums.py names it.

The output, a line each (derived from the game: written at install, not kept in git):
  N <name> <kind> <vtable> <run> <context> <plain> <size> <enter> <update> <leave> <result> <listens> <deep>
    run: slot 34 (0: none, an Execute node: enter, update, leave); context: 1 when it reads the node's +8 or +0x10
    (the owner's context); plain: 1 when its destructor (slot 2) is the nodes' common one (no member objects its
    constructor would make: the invoker may build it by hand); size: its bytes (0: not found); listens: 1 when its
    slots 32, 33 are its own (it links listeners into its owner); deep: 1 when it reads its instance's fields beyond +8
  P <name> <type> <dir> <offset> [<default>] [enum=<Name>]   type: bool int float string vec3 ptr ?<registration>;
                                                 dir: in out fixed; an enum's default as its member's value
"""

from __future__ import annotations

import argparse
import re
import struct
import sys
from collections import Counter
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py
sys.path.insert(0, str(Path(__file__).resolve().parent))
import enums
import game_build
import romfs

MAIN = Path("/Applications/Tears of the Kingdom.app/Contents/Resources/totk/rewritten/v143/main.patched.bin")
AIDEFN = r"AI/NodeDefinition/Node\.Product\.\d+\.aidefn\.byml"
TEXT, DATA_END = game_build.TEXT_END, game_build.DATA_END  # main's code, then its data
NAME_SLOT, PARAMS_SLOT, RUN_SLOT, DTOR_SLOT = 17, 24, 34, 2  # of 35 (sead: 0, 1 its type info; 2, 3 destructors)
RESULT_SLOT, ENTER_SLOT, UPDATE_SLOT, LEAVE_SLOT, LISTEN_SLOTS = 15, 25, 26, 27, (32, 33)
RUN_LOAD = RUN_SLOT * 8  # a Query's or OneShot's base enter: ldr xT, [vtable, #0x110], its run
HEAP_NEW, DEPTH = 0x6A920, 4  # the create functions' allocation; parent slot 24s followed this deep
LDR_X_MASK, LDR_X = 0xFFC00000, 0xF9400000  # ldr xT, [xN, #imm]
MOVZ_W0_MASK, MOVZ_W0 = 0xFFE0001F, 0x52800000  # mov w0, #imm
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
    0xB5A9B0: ("int", "in"),  # an int input's variant (phive's layer enums)
}
REGISTERS = {*REGISTRATION, 0x6790C0}  # with the multi-link pointer input (not a type the invoker sets)


@dataclass
class Klass:
    """A node class's vtable and slots (main offsets; 0: none)."""

    vtable: int
    params: int
    run: int
    enter: int
    update: int
    leave: int
    result: int
    listens: tuple[int, int]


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


def loads(code: Code, fn: int, offset: int, most: int = 16) -> bool:
    """Whether fn loads [xN, #offset] (64-bit) within its first instructions."""
    for pc in range(fn, fn + most * 4, 4):
        w = code.words[pc // 4]
        if w == RET:
            return False
        if (w & LDR_X_MASK) == LDR_X and ((w >> 10) & 0xFFF) * 8 == offset:
            return True
    return False


def vtables(code: Code, leaves: dict[int, str]) -> dict[str, Klass]:
    """Each class's vtable (slot 17 its name leaf, slot 24 in code) and slots."""
    out = {}
    pointers = memoryview(code.data)[TEXT:DATA_END].cast("Q")
    for i, v in enumerate(pointers):
        if v in leaves:
            base = TEXT + i * 8 - NAME_SLOT * 8
            slot = [code.u64(base + k * 8) for k in range(RUN_SLOT + 1)]
            if not 0 < slot[PARAMS_SLOT] < TEXT:
                continue
            code_or_0 = [x if 0 < x < TEXT else 0 for x in slot]
            run = code_or_0[RUN_SLOT] if code_or_0[ENTER_SLOT] and loads(code, slot[ENTER_SLOT], RUN_LOAD) else 0
            out[leaves[v]] = Klass(
                base,
                slot[PARAMS_SLOT],
                run,
                code_or_0[ENTER_SLOT],
                code_or_0[UPDATE_SLOT],
                code_or_0[LEAVE_SLOT],
                code_or_0[RESULT_SLOT],
                (slot[LISTEN_SLOTS[0]], slot[LISTEN_SLOTS[1]]),
            )
    return out


def sizes(code: Code, bases: set[int]) -> dict[int, int]:
    """Each vtable's class size: its create function's (adrp / add of the vtable after mov w0, #size; bl heap_new)."""
    out: dict[int, int] = {}
    words = code.words
    for i in range(len(words) - 4):
        w = words[i]
        if (w & 0x9F000000) != ADRP_X0:
            continue
        page = adrp(i * 4, w)
        if not TEXT <= page < DATA_END:
            continue
        for j in range(1, 4):
            v = words[i + j]
            if (v & 0xFFC00000) == ADD_X0 and ((v >> 5) & 31) == (w & 31):
                target = page + ((v >> 10) & 0xFFF)
                if target in bases and target not in out and (size := created(code, i * 4)):
                    out[target] = size
                break
    return out


def created(code: Code, pc: int) -> int:
    """The size a bl heap_new before pc allocates (mov w0, #size before it), or 0."""
    for k in range(pc - 4, max(pc - 4 * 24, 0), -4):
        w = code.words[k // 4]
        if (w & BRANCH_MASK) == BL and bl_target(k, w) == HEAP_NEW:
            for m in range(k - 4, max(k - 4 * 8, 0), -4):
                u = code.words[m // 4]
                if (u & MOVZ_W0_MASK) == MOVZ_W0:
                    return (u >> 5) & 0xFFFF
            return 0
    return 0


def registers(code: Code, fn: int) -> bool:
    """Whether fn calls a registration function (a parent's slot 24)."""
    for pc in range(fn, fn + 0x400, 4):
        w = code.words[pc // 4]
        if w == RET:
            return False
        if (w & BRANCH_MASK) == BL and bl_target(pc, w) in REGISTERS:
            return True
    return False


@dataclass
class Scan:
    """Slot 24's registers as it is read: adrp pages, the node's registers, the pending name and offset."""

    pages: dict[int, int]
    node: set[int]
    name: str | None = None
    off: int | None = None


def operand(code: Code, scan: Scan, pc: int, w: int) -> None:
    """A mov, adrp or add: the node's registers, a name's page, the name, the offset (node+imm only)."""
    if (w & MOV_MASK) == MOV_X0 and (w >> 16) & 31 in scan.node:  # mov xD, xN
        scan.node.add(w & 31)
    elif (w & 0x9F000000) == ADRP_X0:
        scan.pages[w & 31] = adrp(pc, w)
    elif (w & 0xFFC00000) == ADD_X0:
        rd, rn, imm = w & 31, (w >> 5) & 31, (w >> 10) & 0xFFF
        if rd == X2:
            scan.off = imm if rn in scan.node else None  # not a stack local's sp+imm
        elif rn in scan.pages and PARAM_NAME.fullmatch(s := code.cstr(scan.pages[rn] + imm)):
            scan.name = s


def called(code: Code, scan: Scan, target: int, depth: int, *, first: bool) -> list[tuple[str, int, int]]:
    """A bl: the parameter it registers, or (before any) a parent slot 24's parameters."""
    if scan.name and scan.off is not None:
        return [(scan.name, target, scan.off)]
    parent = first and depth < DEPTH and 0 < target < TEXT and target not in REGISTERS
    return params(code, target, depth + 1) if parent and registers(code, target) else []


def params(code: Code, fn: int, depth: int = 0) -> list[tuple[str, int, int]]:
    """Slot 24's parameters (a parent's first): (name, registration function, offset), in order."""
    out: list[tuple[str, int, int]] = []
    scan = Scan({}, {0})
    for pc in range(fn, fn + SCAN_END, 4):
        w = code.words[pc // 4]
        if w == RET:
            break
        if (w & BRANCH_MASK) == B:  # a tail call: at the start, the parent's slot 24
            target = bl_target(pc, w)
            out += params(code, target, depth + 1) if pc == fn and depth < DEPTH and 0 < target < TEXT else []
            break
        if (w & BRANCH_MASK) == BL:
            out += called(code, scan, bl_target(pc, w), depth, first=not out)
            scan.name, scan.off = None, None
        else:
            operand(code, scan, pc, w)
    return out


def reads_context(code: Code, fn: int) -> bool:
    """Whether a function reads [x0, #8] or [x0, #0x10] (the owner's context) before x0 changes (a rough test)."""
    for pc in range(fn, fn + CONTEXT_SCAN, 4) if fn else ():
        w = code.words[pc // 4]
        if (w & LDR_X0_MASK) == LDR_X0 and ((w >> 10) & 0xFFF) * 8 in CONTEXT_OFFSETS:
            return True
        if (w & 31) == 0 and ((w & 0x7F800000) in X0_WRITES or (w & MOV_MASK) == MOV_X0):
            return False
    return False


def reads_deep(code: Code, fn: int) -> bool:
    """Whether a function reads its AI instance ([x0, #8]) beyond +8 early on (not in the invoker's context)."""
    instance: set[int] = set()
    for pc in range(fn, fn + 2 * CONTEXT_SCAN, 4) if fn else ():
        w = code.words[pc // 4]
        if w == RET:
            break
        if (w & LDR_X_MASK) == LDR_X:
            rt, rn, imm = w & 31, (w >> 5) & 31, ((w >> 10) & 0xFFF) * 8
            if rn in instance and imm != 8:  # noqa: PLR2004 (the owner info: the context has it)
                return True
            instance.discard(rt)
            if rn == 0 and imm == 8:  # noqa: PLR2004
                instance.add(rt)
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


def input_kind(defn: romfs.Byml, name: str) -> tuple[str, object]:
    """An input's type in the definitions and its default (("", None) when it is not there)."""
    inputs = defn.get("Inputs") if isinstance(defn, dict) else None
    for kind, group in inputs.items() if isinstance(inputs, dict) else ():
        entry = group.get(name) if isinstance(group, dict) else None
        if isinstance(entry, dict):
            return kind, entry.get("default")
    return "", None


def param_line(name: str, reg: int, off: int, defn: romfs.Byml, kinds: dict[str, enums.Enum]) -> str:
    """A P line: the type and direction of its registration, its default, its enum."""
    t, d = REGISTRATION.get(reg, (f"?{reg:#x}", "?"))
    value = default(defn, name, t)
    kind, raw = input_kind(defn, name)
    e = kinds.get(kind) if t == "int" else None
    if e:
        members = dict(e.members)
        value = str(members[raw]) if isinstance(raw, str) and raw in members else value
        return f"P {name} {t} {d} {off:#x}{' ' + value if value else ''} enum={e.name}"
    return f"P {name} {t} {d} {off:#x}{' ' + value if value else ''}"


def schema(
    code: Code, classes: dict[str, Klass], defs: dict[str, romfs.Byml], kinds: dict[str, enums.Enum]
) -> tuple[list[str], int]:
    """The N and P lines of every class, and how many have every parameter typed."""
    dtors = Counter(code.u64(k.vtable + DTOR_SLOT * 8) for k in classes.values())
    base_dtor = dtors.most_common(1)[0][0] if dtors else 0
    listens = Counter(k.listens for k in classes.values()).most_common(1)[0][0] if classes else (0, 0)
    size = sizes(code, {k.vtable for k in classes.values()})
    lines, typed = [], 0
    for name in sorted(classes):
        k = classes[name]
        ps = params(code, k.params)
        plain = int(code.u64(k.vtable + DTOR_SLOT * 8) == base_dtor)
        context = int(any(reads_context(code, fn) for fn in (k.run, k.enter, k.update)))
        deep = int(any(reads_deep(code, fn) for fn in (k.run, k.enter, k.update)))
        slots = " ".join(f"{x:#x}" for x in (k.enter, k.update, k.leave, k.result))
        lines.append(
            f"N {name} {kind_of(name)} {k.vtable:#x} {k.run:#x} {context} {plain} {size.get(k.vtable, 0):#x} {slots} "
            f"{int(k.listens != listens)} {deep}"
        )
        typed += all(reg in REGISTRATION for _, reg, _ in ps)
        lines += [param_line(pname, reg, off, defs.get(name, {}), kinds) for pname, reg, off in ps]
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
    lists = enums.sead_lists(code.data)
    curated = {e.name: e.members for e in enums.named(lists, enums.read_spec(enums.SPEC))[0]}
    try:
        kinds = enums.node_kinds(enums.node_defaults(romfs.Rom()), lists, code.data)
    except (OSError, SystemExit):
        kinds = {}
    kinds = {k: e for k, e in kinds.items() if curated.get(e.name, e.members) == e.members}  # a curated name: its list
    lines, typed = schema(code, classes, defs, kinds)
    head = (
        f"# {len(classes)} node classes from {a.main.name} (tools/gen/nodes.py; derived from the game, not kept in git)"
    )
    text = "\n".join([head, *lines]) + "\n"
    if a.o:
        a.o.parent.mkdir(parents=True, exist_ok=True)
        a.o.write_text(text, encoding="utf-8")
        print(f"{len(classes)} classes ({typed} with every parameter typed), {len(defs)} definitions -> {a.o}")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
