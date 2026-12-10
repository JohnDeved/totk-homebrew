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

A class is found by its shape: a vtable whose slot 5 is ai_node_bind, slot 17 a name leaf and slot 24 in code. Its
kind is its name's (Query..., OneShot..., Execute..., Seq...) or else its base enter's (slot 25, data/names.txt):
ai_query_on_enter Query, ai_oneshot_on_enter OneShot, the ai_seq_* ones sequence nodes, ai_trigger_on_enter Trigger
(its work, slot 35, runs when its IsDrive input rises), ai_hold_on_enter Hold (slots 34, 35, 36 while held),
ai_operate_on_enter Operate; selectors and modules (they drive child nodes) and the bases themselves are left out.
--classes [regex] lists every class of that shape with its base, kind, call and why one is left out.

The output, a line each (derived from the game: written at install; data/game/nodes.txt in git, make game-data):
  N <name> <kind> <vtable> <run> <context> <plain> <size> <enter> <update> <leave> <result> <listens> <deep> <call>
    kind: Query OneShot Execute Trigger Hold Operate; call: its scripts' name (query.GetPlayerPos, seq.oneshot.X)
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
KIND = re.compile(r"(SeqOneShot|SeqQuery|SeqExecute|OneShot|Query|Execute)[A-Za-z0-9_]+")  # a name's own kind first
IDENT = re.compile(r"[A-Za-z_][A-Za-z0-9_]{2,99}")
BIND_SLOT, WORK_SLOTS = 5, (34, 35, 36)  # ai_node_bind; a Trigger's, Hold's or Operate's work (each float *step)
ENTERS = {  # a base enter (data/names.txt) -> the kind of the classes on it (None: left out) and whether sequence ones
    "ai_query_on_enter": ("Query", False),
    "ai_oneshot_on_enter": ("OneShot", False),
    "ai_execute_on_enter": ("Execute", False),  # an Execute node's own enter mostly replaces it: its update the work
    "ai_seq_query_on_enter": ("Query", True),
    "ai_seq_oneshot_on_enter": ("OneShot", True),
    "ai_trigger_on_enter": ("Trigger", False),
    "ai_hold_on_enter": ("Hold", False),
    "ai_operate_on_enter": ("Operate", False),
    "ai_selector_on_enter": (None, False),
    "ai_seq_selector_on_enter": (None, True),
}
WORKERS = {"Trigger", "Hold", "Operate"}  # no run of their own: their base's enter, update and leave call the work
NAMESPACE = {"Query": "query", "OneShot": "oneshot", "Execute": "execute", "Trigger": "trigger", "Hold": "hold"}
NAMESPACE["Operate"] = "operate"
AIDEFN_LOGIC = r"Logic/NodeDefinition/Node\.Product\.\d+\.aidefn\.byml"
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
    work: tuple[int, ...] = ()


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
    """Every adrp x0 / add x0, x0 / ret whose string is an identifier (a class's name leaf): its address, the name."""
    leaves = {}
    for m in re.finditer(rb"\xc0\x03\x5f\xd6", code.data[:TEXT]):
        pc = m.start() - 8
        if pc % 4 or pc < 0:
            continue
        w0, w1 = code.words[pc // 4], code.words[pc // 4 + 1]
        if (w0 & 0x9F00001F) == ADRP_X0 and (w1 & 0xFFC003FF) == ADD_X0:
            s = adrp(pc, w0) + ((w1 >> 10) & 0xFFF)
            name = code.cstr(s) if 0 < s < len(code.data) else ""
            if IDENT.fullmatch(name):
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


def shaped(code: Code, leaves: dict[int, str], bind: int) -> dict[str, list[Klass]]:
    """Every node-shaped vtable (slot 5 ai_node_bind, slot 17 a name leaf, slot 24 in code) by its name."""
    out: dict[str, list[Klass]] = {}
    pointers = memoryview(code.data)[TEXT:DATA_END].cast("Q")
    for i, v in enumerate(pointers):
        if v not in leaves:
            continue
        base = TEXT + i * 8 - NAME_SLOT * 8
        slot = [code.u64(base + k * 8) for k in range(WORK_SLOTS[-1] + 1)]
        if slot[BIND_SLOT] != bind or not 0 < slot[PARAMS_SLOT] < TEXT:
            continue
        code_or_0 = [x if 0 < x < TEXT else 0 for x in slot]
        run = code_or_0[RUN_SLOT] if code_or_0[ENTER_SLOT] and loads(code, slot[ENTER_SLOT], RUN_LOAD) else 0
        out.setdefault(leaves[v], []).append(
            Klass(
                base,
                slot[PARAMS_SLOT],
                run,
                code_or_0[ENTER_SLOT],
                code_or_0[UPDATE_SLOT],
                code_or_0[LEAVE_SLOT],
                code_or_0[RESULT_SLOT],
                (slot[LISTEN_SLOTS[0]], slot[LISTEN_SLOTS[1]]),
                tuple(code_or_0[w] for w in WORK_SLOTS),
            )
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


@dataclass
class Found:
    """A node-shaped class: its kind, whether a sequence node, its call (scripts' name), or why it is left out."""

    name: str
    k: Klass
    base: str  # its base enter's name (data/names.txt), or its own enter's address
    kind: str | None
    seq: bool
    why: str = ""
    call: str = "-"


def is_ret(code: Code, fn: int) -> bool:
    """Whether a slot is empty: none, or a lone ret."""
    return not fn or code.words[fn // 4] == RET


def left_out(code: Code, f: Found, count: int, *, known: bool) -> str:
    """Why a class its name does not type is left out ("" when it is kept)."""
    if count > 1:
        return "two vtables of one name"
    if not known:
        return "no known base enter"
    if f.kind is None:
        return "a selector (it drives child nodes)"
    if f.name.endswith("Module"):
        return "a module (it drives child nodes)"
    if f.kind in WORKERS and all(is_ret(code, w) for w in f.k.work):
        return "a base class (no work of its own)"
    return ""


def classify(code: Code, found: dict[str, list[Klass]], enters: dict[int, tuple[str, str | None, bool]]) -> list[Found]:
    """Every shaped class by name: its kind its name's (as before) or else its base enter's."""
    out = []
    for name in sorted(found):
        k = found[name][-1]  # the last seen, as before
        base, kind, seq = enters.get(k.enter, (f"{k.enter:#x}", None, False))
        own = KIND.fullmatch(name)
        if own:
            out.append(Found(name, k, base, own.group(1).removeprefix("Seq"), own.group(1).startswith("Seq")))
            continue
        f = Found(name, k, base, kind, seq)
        f.why = left_out(code, f, len(found[name]), known=k.enter in enters)
        out.append(f)
    return out


def distance(a: str, b: str) -> int:
    """Edits from a to b (insert, delete, change, swap of two neighbours)."""
    d = [[i + j if not i * j else 0 for j in range(len(b) + 1)] for i in range(len(a) + 1)]
    for i in range(1, len(a) + 1):
        for j in range(1, len(b) + 1):
            d[i][j] = min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + (a[i - 1] != b[j - 1]))
            if i > 1 and j > 1 and a[i - 1] == b[j - 2] and a[i - 2] == b[j - 1]:
                d[i][j] = min(d[i][j], d[i - 2][j - 2] + 1)
    return d[len(a)][len(b)]


def short_name(rest: str, word: str) -> str:
    """The name without its kind word: as spelled (any next letter), or one edit off it before a capital; else all."""
    if rest.startswith(word) and len(rest) > len(word):
        return rest[len(word) :]
    best: tuple[int, int] | None = None
    for n in range(len(word) - 1, len(word) + 2):
        head = rest[:n]
        if n < len(rest) and rest[n].isupper() and head[:1].lower() == word[0].lower():
            d = distance(head.lower(), word.lower())
            best = (d, n) if d <= 1 and (best is None or d < best[0]) else best
    return rest[best[1] :] if best else rest


def call_of(f: Found, kind_word: dict[str, str]) -> str:
    """Its scripts' name: [seq.]<namespace>.<short> (query.GetPlayerPos)."""
    seq = f.seq or f.name.startswith("Seq")
    rest = f.name.removeprefix("Seq")
    short = short_name(rest, kind_word[f.kind or ""]) if f.kind in kind_word else rest
    return f"{'seq.' if seq else ''}{NAMESPACE.get(f.kind or '', '-')}.{short}"


def calls(kept: list[Found]) -> None:
    """Each kept class's call; two on one call: the one spelled as its kind keeps it, the other its full name."""
    words = {"Query": "Query", "OneShot": "OneShot", "Execute": "Execute", "Trigger": "Trigger", "Hold": "Hold"}
    words["Operate"] = "Operate"
    by_call: dict[str, list[Found]] = {}
    for f in kept:
        f.call = call_of(f, words)
        by_call.setdefault(f.call, []).append(f)
    for call, fs in by_call.items():
        if len(fs) > 1:
            spelled = [f for f in fs if f.name.removeprefix("Seq").startswith(words.get(f.kind or "", "?"))]
            keep = spelled[0] if spelled else fs[0]
            for f in fs:
                if f is not keep:
                    f.call = f"{call.rsplit('.', 1)[0]}.{f.name}"
            print(f"nodes: {call}: {', '.join(f.name for f in fs)} (kept by {keep.name})", file=sys.stderr)


def definitions() -> dict[str, romfs.Byml]:
    """The romfs's node definitions by name, the AI's and the logic graphs' (empty when the romfs is not there)."""
    try:
        rom = romfs.Rom()
    except (OSError, SystemExit):
        return {}
    out: dict[str, romfs.Byml] = {}
    for pattern in (AIDEFN_LOGIC, AIDEFN):  # the AI one's last: its entries win
        path = next((p for p in sorted(rom.files) if re.fullmatch(pattern + r"(\.zs)?", p)), None)
        doc = romfs.Byml8(rom.read(path)).document() if path else None
        nodes = doc.get("Nodes", doc) if isinstance(doc, dict) else None
        out |= dict(nodes) if isinstance(nodes, dict) else {}
    return out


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
    code: Code, kept: list[Found], defs: dict[str, romfs.Byml], kinds: dict[str, enums.Enum]
) -> tuple[list[str], int]:
    """The N and P lines of every kept class, and how many have every parameter typed."""
    dtors = Counter(code.u64(f.k.vtable + DTOR_SLOT * 8) for f in kept)
    base_dtor = dtors.most_common(1)[0][0] if dtors else 0
    listens = Counter(f.k.listens for f in kept).most_common(1)[0][0] if kept else (0, 0)
    size = sizes(code, {f.k.vtable for f in kept})
    lines, typed = [], 0
    for f in kept:
        k = f.k
        ps = params(code, k.params)
        plain = int(code.u64(k.vtable + DTOR_SLOT * 8) == base_dtor)
        worker = f.kind in WORKERS
        scanned = k.work if worker else (k.run, k.enter, k.update)  # a worker's base slots are common: its work's
        context = int(any(reads_context(code, fn) for fn in scanned))
        deep = int(any(reads_deep(code, fn) for fn in scanned))
        slots = " ".join(f"{x:#x}" for x in (k.enter, k.update, k.leave, k.result))
        run = 0 if worker else k.run
        lines.append(
            f"N {f.name} {f.kind} {k.vtable:#x} {run:#x} {context} {plain} {size.get(k.vtable, 0):#x} {slots} "
            f"{int(k.listens != listens)} {deep} {f.call}"
        )
        typed += all(reg in REGISTRATION for _, reg, _ in ps)
        lines += [param_line(pname, reg, off, defs.get(f.name, {}), kinds) for pname, reg, off in ps]
    return lines, typed


def enters_of(code: Code, places: dict[str, int]) -> dict[int, tuple[str, str | None, bool]]:
    """The base enters by address: (name, kind, sequence); one missing, or not calling its work, stops the run."""
    out = {}
    for name, (kind, seq) in ENTERS.items():
        if name not in places:
            sys.exit(f"nodes: {name} is not in data/names.txt (the base enters classify the node classes)")
        at = places[name]
        if kind in {"Query", "OneShot", "Trigger", "Hold"} and not loads(code, at, RUN_LOAD):
            sys.exit(f"nodes: {name} (main+{at:#x}) does not call slot 34: not this game's base enter")
        out[at] = (name, kind, seq)
    return out


def classes_text(found: list[Found], pattern: str) -> str:
    """--classes: each shaped class matching: name, vtable, base, kind, call, kept or why not."""
    rows = [
        f"{f.name} {f.k.vtable:#x} {f.base} {f.kind or '-'} {f.call} {f.why or 'kept'}"
        for f in found
        if re.search(pattern, f.name)
    ]
    return "".join(f"{r}\n" for r in rows)


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("-o", type=Path, help="the output (default: standard output)")
    ap.add_argument("--main", type=Path, default=MAIN)
    ap.add_argument("--classes", metavar="REGEX", help="list the node-shaped classes matching, kept or not, and stop")
    a = ap.parse_args()
    code = Code(a.main)
    places = game_build.names()
    found = classify(code, shaped(code, name_leaves(code), places["ai_node_bind"]), enters_of(code, places))
    kept = [f for f in found if not f.why]
    calls(kept)
    if a.classes is not None:
        sys.stdout.write(classes_text(found, a.classes))
        return
    left = Counter(f.why for f in found if f.why)
    print(f"nodes: {len(found)} node-shaped classes, {len(kept)} kept; left out: {dict(left)}", file=sys.stderr)
    defs = definitions()
    lists = enums.sead_lists(code.data)
    curated = {e.name: e.members for e in enums.named(lists, enums.read_spec(enums.SPEC))[0]}
    try:
        kinds = enums.node_kinds(enums.node_defaults(romfs.Rom()), lists, code.data)
    except (OSError, SystemExit):
        kinds = {}
    kinds = {k: e for k, e in kinds.items() if curated.get(e.name, e.members) == e.members}  # a curated name: its list
    lines, typed = schema(code, kept, defs, kinds)
    head = f"# {len(kept)} node classes from {a.main.name} (tools/gen/nodes.py; derived from the game)"
    text = "\n".join([head, *lines]) + "\n"
    if a.o:
        a.o.parent.mkdir(parents=True, exist_ok=True)
        a.o.write_text(text, encoding="utf-8")
        print(f"{len(kept)} classes ({typed} with every parameter typed), {len(defs)} definitions -> {a.o}")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
