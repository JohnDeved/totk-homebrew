#!/usr/bin/env python3.14
r"""The game's UI layouts, read and written.

BFLYT panes and materials, the SARC archives holding them (a .blarc), the zstd frames with the game's dictionaries, and
the resource size table's entries.

tools/re/layout.py <command> (Python 3.14: romfs.py). An archive is a RomFS path (UI/LayoutArchive/...), or a file.
  panes <archive> <layout>     a layout's panes as a tree: kind, name, size, place (hidden ones marked), a text pane's
                               text, a part's layout
  mats <archive> <layout>      a layout's materials: name, colours, textures
  layouts <archive> [regex]    the archive's layouts
"""

from __future__ import annotations

import argparse
import re
import struct
import sys
import zlib
from pathlib import Path

import romfs
from compression import zstd

PANES = (b"pan1", b"pic1", b"txt1", b"wnd1", b"bnd1", b"prt1", b"scr1", b"ali1")
PANE_SIZE = 0x54  # a pane section's common part (its header, flags, name, user data, translate, rotate, scale, size)
NAME, NAME_LEN = 0x0C, 24
TRANSLATE, SCALE, SIZE = 0x2C, 0x44, 0x4C
FLAG_VISIBLE, FLAG_INFLUENCED_ALPHA = 1, 2
USER_DATA_ENTRIES, USER_DATA_ENTRY, USER_DATA_FLOAT = 0x0C, 0x0C, 2  # usd1: entries, each's size, floats
ORIGIN_LEFT = 1  # the base position's horizontal part (0 centre, 1 left, 2 right)
SARC_KEY = 0x65
RESTBL_NAME = 160  # a name entry's text
RESTBL_SLACK = 260  # the game's entries are each file's size and this much (checked on every archive)


# ---- BFLYT ----
class Flyt:
    """A layout's sections, in order; panes found by name, children added, materials and textures appended."""

    def __init__(self, data: bytes) -> None:
        """Its sections, each a bytearray with its own header."""
        if data[:4] != b"FLYT":
            sys.exit("layout: not a BFLYT")
        self.head = bytearray(data[: struct.unpack_from("<H", data, 6)[0]])
        count = struct.unpack_from("<H", data, 0x10)[0]
        self.sections: list[bytearray] = []
        at = len(self.head)
        for _ in range(count):
            size = struct.unpack_from("<I", data, at + 4)[0]
            self.sections.append(bytearray(data[at : at + size]))
            at += size

    def build(self) -> bytes:
        """The layout's bytes, its header's size and count made anew."""
        body = b"".join(bytes(s) for s in self.sections)
        head = bytearray(self.head)
        struct.pack_into("<IH", head, 0x0C, len(head) + len(body), len(self.sections))
        return bytes(head) + body

    def section(self, kind: bytes) -> bytearray:
        """The first section of a kind."""
        return next(s for s in self.sections if s[:4] == kind)

    def find(self, name: str) -> int:
        """A pane's section's index by its name."""
        for i, s in enumerate(self.sections):
            if s[:4] in PANES and pane_name(s) == name:
                return i
        sys.exit(f"layout: no pane {name}")

    def pane(self, name: str) -> bytearray:
        """A pane's section by its name (changed in place)."""
        return self.sections[self.find(name)]

    def after_pane(self, i: int) -> int:
        """The index after a pane: after its user data and its children."""
        j = i + 1
        while j < len(self.sections) and self.sections[j][:4] == b"usd1":
            j += 1
        if j < len(self.sections) and self.sections[j][:4] == b"pas1":
            depth = 0
            while True:
                kind = self.sections[j][:4]
                depth += (kind == b"pas1") - (kind == b"pae1")
                j += 1
                if depth == 0:
                    break
        return j

    def add_child(self, parent: str, sections: list[bytearray]) -> None:
        """Sections (a pane, its user data, its children) as a parent's last child."""
        i = self.find(parent)
        j = i + 1
        while j < len(self.sections) and self.sections[j][:4] == b"usd1":
            j += 1
        if j < len(self.sections) and self.sections[j][:4] == b"pas1":
            end = self.after_pane(i) - 1  # the parent's pae1
            self.sections[end:end] = sections
        else:
            self.sections[j:j] = [section(b"pas1", b""), *sections, section(b"pae1", b"")]

    def add_after(self, sibling: str, sections: list[bytearray]) -> None:
        """Sections as the pane after a sibling."""
        j = self.after_pane(self.find(sibling))
        self.sections[j:j] = sections

    def textures(self) -> list[str]:
        """The texture names (txl1)."""
        return strings_of(self.section(b"txl1"))

    def add_texture(self, name: str) -> int:
        """A texture's index, added when it is not there yet."""
        names = self.textures()
        if name not in names:
            names.append(name)
            self.sections[self.sections.index(self.section(b"txl1"))] = string_section(b"txl1", names)
        return names.index(name)

    def materials(self) -> list[bytearray]:
        """The materials (mat1), each its bytes."""
        mat = self.section(b"mat1")
        count = struct.unpack_from("<H", mat, 8)[0]
        offs = [struct.unpack_from("<I", mat, 12 + 4 * i)[0] for i in range(count)]
        ends = [*offs[1:], len(mat)]
        return [bytearray(mat[o:e]) for o, e in zip(offs, ends, strict=True)]

    def set_materials(self, mats: list[bytearray]) -> None:
        """The materials written back."""
        table = 12 + 4 * len(mats)
        offs, at = [], table
        for m in mats:
            offs.append(at)
            at += len(m)
        body = struct.pack(f"<HH{len(mats)}I", len(mats), 0, *offs) + b"".join(bytes(m) for m in mats)
        old = self.section(b"mat1")
        self.sections[self.sections.index(old)] = section(b"mat1", body)

    def material_index(self, name: str) -> int:
        """A material's index by its name."""
        for i, m in enumerate(self.materials()):
            if m[:0x1C].split(b"\0")[0].decode().strip() == name:
                return i
        sys.exit(f"layout: no material {name}")

    def add_material(self, like: str, name: str, white: int) -> int:
        """A material copied from another (an untextured one: its colour is its white), renamed, its white set."""
        mats = self.materials()
        m = bytearray(mats[self.material_index(like)])
        m[:0x1C] = name.encode().ljust(0x1C, b"\0")
        struct.pack_into(">I", m, 0x28, white)
        mats.append(m)
        self.set_materials(mats)
        return len(mats) - 1


def section(kind: bytes, body: bytes) -> bytearray:
    """A section: its kind, its size (4-aligned), its body."""
    pad = (-len(body)) % 4
    return bytearray(kind + struct.pack("<I", 8 + len(body) + pad) + body + b"\0" * pad)


def strings_of(sec: bytes) -> list[str]:
    """A string table section's names (txl1, fnl1): offsets from the table's start."""
    count = struct.unpack_from("<H", sec, 8)[0]
    offs = [struct.unpack_from("<I", sec, 12 + 4 * i)[0] for i in range(count)]
    return [sec[12 + o : sec.index(0, 12 + o)].decode() for o in offs]


def string_section(kind: bytes, names: list[str]) -> bytearray:
    """A string table section made from names."""
    offs, blob = [], b""
    for n in names:
        offs.append(4 * len(names) + len(blob))
        blob += n.encode() + b"\0"
    return section(kind, struct.pack(f"<HH{len(names)}I", len(names), 0, *offs) + blob)


def pane_name(sec: bytes) -> str:
    """A pane section's name."""
    return sec[NAME : NAME + NAME_LEN].split(b"\0")[0].decode("latin1")


def set_pane(
    sec: bytearray,
    *,
    name: str | None = None,
    visible: bool | None = None,
    origin: int | None = None,
    alpha: int | None = None,
    at: tuple[float, float] | None = None,
    size: tuple[float, float] | None = None,
) -> bytearray:
    """A pane section's fields changed in place (and returned)."""
    if name is not None:
        sec[NAME : NAME + NAME_LEN] = name.encode().ljust(NAME_LEN, b"\0")
    if visible is not None:
        sec[8] = (sec[8] | FLAG_VISIBLE) if visible else (sec[8] & ~FLAG_VISIBLE)
    if origin is not None:
        sec[9] = origin
    if alpha is not None:
        sec[10] = alpha
    if at is not None:
        struct.pack_into("<2f", sec, TRANSLATE, *at)
    if size is not None:
        struct.pack_into("<2f", sec, SIZE, *size)
    return sec


def set_user_floats(sec: bytearray, name: str, values: tuple[float, ...]) -> None:
    """An extended user data entry's floats (a usd1 section's, by its name) changed in place: as many as it holds."""
    if sec[:4] != b"usd1":
        sys.exit("layout: not extended user data")
    for i in range(struct.unpack_from("<H", sec, 8)[0]):
        at = USER_DATA_ENTRIES + USER_DATA_ENTRY * i
        name_at, data_at, count, kind = struct.unpack_from("<IIHB", sec, at)
        if sec[at + name_at : sec.index(0, at + name_at)].decode() == name:
            if kind != USER_DATA_FLOAT or count != len(values):
                sys.exit(f"layout: {name} holds {count} of kind {kind}, not {len(values)} floats")
            struct.pack_into(f"<{count}f", sec, at + data_at, *values)
            return
    sys.exit(f"layout: no user data {name}")


def tree(flyt: Flyt) -> list[str]:
    """The panes as an indented tree."""
    out, depth = [], 0
    for s in flyt.sections:
        kind = bytes(s[:4])
        depth += (kind == b"pas1") - (kind == b"pae1")
        if kind in PANES:
            w, h = struct.unpack_from("<2f", s, SIZE)
            x, y = struct.unpack_from("<2f", s, TRANSLATE)
            extra = ""
            if kind == b"txt1":
                count, off = struct.unpack_from("<H", s, 0x54)[0], struct.unpack_from("<I", s, 0x64)[0]
                extra = repr(s[off : off + count].decode("utf-16-le", "replace").rstrip("\0")) if off else ""
            elif kind == b"prt1":
                props = struct.unpack_from("<I", s, 0x54)[0]
                names = re.findall(rb"[A-Za-z0-9_]{3,}", bytes(s[0x60 + 0x28 * props :]))
                extra = "part " + (names[0].decode() if names else "?")
            hidden = "" if s[8] & FLAG_VISIBLE else " (hidden)"
            place = f"{w:.0f}x{h:.0f} at {x:.0f},{y:.0f}{hidden}"
            out.append(f"{'  ' * depth}{kind[:3].decode()} {pane_name(s)} {place} {extra}")
    return out


def material_lines(flyt: Flyt) -> list[str]:
    """The materials: name, colours, textures."""
    tex = flyt.textures()
    out = []
    for i, m in enumerate(flyt.materials()):
        flags = struct.unpack_from("<I", m, 0x1C)[0]
        names = [tex[struct.unpack_from("<H", m, 0x2C + 4 * j)[0]] for j in range(flags & 3)]
        name = m[:0x1C].split(b"\0")[0].decode()
        out.append(f"{i} {name} black {m[0x24:0x28].hex()} white {m[0x28:0x2C].hex()} {names}")
    return out


# ---- SARC ----
def sarc_hash(name: str) -> int:
    """A member's name hash (the archive's key 0x65)."""
    h = 0
    for c in name.encode():
        h = (h * SARC_KEY + c) & 0xFFFFFFFF
    return h


def sarc_read(data: bytes) -> tuple[dict[str, bytes], dict[str, int], int]:
    """An archive's members, each one's alignment (as its offset shows), the data's start alignment."""
    members = romfs.sarc_members(data)
    start = struct.unpack_from("<I", data, 0x0C)[0]
    files = {n: data[lo:hi] for n, (lo, hi) in members.items()}
    aligns = {n: alignment(lo - start) for n, (lo, _) in members.items()}
    return files, aligns, alignment(start)


def alignment(offset: int) -> int:
    """The largest power of two (up to 0x2000) dividing an offset."""
    a = 1
    while a < 0x2000 and offset % (a * 2) == 0:  # noqa: PLR2004
        a *= 2
    return a


def sarc_write(
    files: dict[str, bytes], aligns: dict[str, int], start_align: int, room: dict[str, int] | None = None
) -> bytes:
    """An archive: its members sorted by their name hash, each data aligned as it was (a new one: 8).

    room: zero bytes after a member (a copy of the archive in the game's memory can take it grown: tools/re/live.py).
    """
    names = sorted(files, key=sarc_hash)
    name_blob, name_offs = b"", {}
    for n in names:
        name_offs[n] = len(name_blob)
        raw = n.encode() + b"\0"
        name_blob += raw + b"\0" * ((-len(raw)) % 4)
    head = 0x14 + 0x0C + 16 * len(names) + 8 + len(name_blob)
    start = head + (-head) % start_align
    data, nodes = b"", []
    for n in names:
        a = aligns.get(n, 8)
        data += b"\0" * ((-len(data)) % a)
        attribute = 0x01000000 | (name_offs[n] // 4)
        nodes.append(struct.pack("<4I", sarc_hash(n), attribute, len(data), len(data) + len(files[n])))
        data += files[n] + b"\0" * (room or {}).get(n, 0)
    sfat = b"SFAT" + struct.pack("<HHI", 0x0C, len(names), SARC_KEY) + b"".join(nodes)
    sfnt = b"SFNT" + struct.pack("<HH", 8, 0) + name_blob
    body = sfat + sfnt
    total = start + len(data)
    header = b"SARC" + struct.pack("<HHIIHH", 0x14, 0xFEFF, total, start, 0x0100, 0)
    return header + body + b"\0" * (start - 0x14 - len(body)) + data


# ---- zstd and the resource size table ----
def unzstd(rom: romfs.Rom, raw: bytes) -> tuple[bytes, int]:
    """A zstd frame's bytes and the dictionary it used (0: none)."""
    info = zstd.get_frame_info(raw)
    d = info.dictionary_id
    return (zstd.decompress(raw, zstd_dict=rom.dicts[d]) if d else zstd.decompress(raw)), d


def tozstd(rom: romfs.Rom, data: bytes, dictionary: int) -> bytes:
    """Bytes as a zstd frame with one of the game's dictionaries (0: none)."""
    options = {zstd.CompressionParameter.compression_level: 19}
    if dictionary:
        return zstd.compress(data, options=options, zstd_dict=rom.dicts[dictionary])
    return zstd.compress(data, options=options)


def restbl_set(table: bytes, path: str, size: int) -> bytes:
    """The resource size table with a file's entry (by its CRC32, else by its name) set to size."""
    t = bytearray(table)
    _ver, strsize, ncrc, nname = struct.unpack_from("<IIII", t, 6)
    crc = zlib.crc32(path.encode()) & 0xFFFFFFFF
    for i in range(ncrc):
        if struct.unpack_from("<I", t, 22 + 8 * i)[0] == crc:
            struct.pack_into("<I", t, 22 + 8 * i + 4, size)
            return bytes(t)
    names = 22 + 8 * ncrc
    for i in range(nname):
        at = names + i * (strsize + 4)
        if t[at : at + strsize].split(b"\0")[0].decode() == path:
            struct.pack_into("<I", t, at + strsize, size)
            return bytes(t)
    sys.exit(f"layout: {path} is not in the resource size table")


def restbl_get(table: bytes, path: str) -> int | None:
    """A file's entry in the resource size table, None when it has none."""
    _ver, strsize, ncrc, nname = struct.unpack_from("<IIII", table, 6)
    crc = zlib.crc32(path.encode()) & 0xFFFFFFFF
    for i in range(ncrc):
        c, s = struct.unpack_from("<II", table, 22 + 8 * i)
        if c == crc:
            return int(s)
    names = 22 + 8 * ncrc
    for i in range(nname):
        at = names + i * (strsize + 4)
        if table[at : at + strsize].split(b"\0")[0].decode() == path:
            return int(struct.unpack_from("<I", table, at + strsize)[0])
    return None


# ---- the command line ----
def archive_bytes(rom: romfs.Rom, where: str) -> bytes:
    """An archive's bytes, decompressed: a file, or a RomFS path."""
    p = Path(where)
    raw = p.read_bytes() if p.is_file() else rom.raw(where)
    return unzstd(rom, raw)[0] if raw[:4] == b"\x28\xb5\x2f\xfd" else raw


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["panes", "mats", "layouts"])
    ap.add_argument("archive")
    ap.add_argument("layout", nargs="?", default="")
    a = ap.parse_args()
    rom = romfs.Rom()
    files = sarc_read(archive_bytes(rom, a.archive))[0]
    if a.command == "layouts":
        print("\n".join(n for n in files if n.startswith("blyt/") and re.search(a.layout, n)))
        return
    flyt = Flyt(files[f"blyt/{a.layout}.bflyt"])
    print("\n".join(tree(flyt) if a.command == "panes" else material_lines(flyt)))


if __name__ == "__main__":
    main()
