#!/usr/bin/env python3.14
r"""The game's files (read only): the RomFS inside the app (romfs.bin and runtime-index.bin), its zstd packs and BYML.

tools/hb romfs <command> (Python 3.14 for compression.zstd). A path without "/" is an actor: Pack/Actor/<name>.pack.zs.
  ls <regex>                          the paths matching
  members <path>                      a pack's members, with their sizes
  dump <path> [member regex]          a BYML file, or a pack's BYML members, as JSON
  grep <text> <path regex>            the files (and members) whose bytes hold the text
  get <path> [member] -o <file>       the raw (decompressed) bytes
"""

from __future__ import annotations

import argparse
import json
import re
import struct
import sys
from compression import zstd
from pathlib import Path
from typing import TYPE_CHECKING, BinaryIO

if TYPE_CHECKING:
    from collections.abc import Callable

ROMFS = Path("/Applications/Tears of the Kingdom.app/Contents/Resources/totk/extracted/v143/romfs")
Byml = dict[str, "Byml"] | list["Byml"] | str | int | float | bool | None
ARRAY, DICT = 0xC0, 0xC1  # BYML node types


def read_index(path: Path) -> dict[str, tuple[int, int]]:
    """runtime-index.bin: each file's offset and size in romfs.bin."""
    data = path.read_bytes()
    magic, count, strings = struct.unpack_from("<8sQQ", data, 0)
    if magic != b"TOTKRFS1":
        sys.exit(f"romfs: {path} is not a TOTKRFS1 index")
    files = {}
    for i in range(count):
        offset, size, name, length = struct.unpack_from("<QQII", data, 24 + i * 24)
        files[data[strings + name : strings + name + length - 1].decode()] = (offset, size)
    return files


def sarc_members(data: bytes) -> dict[str, tuple[int, int]]:
    """A SARC pack's members: their start and end."""
    if data[:4] != b"SARC":
        sys.exit("romfs: not a SARC pack")
    header, _size, start = struct.unpack_from("<HxxII", data, 4)
    count = struct.unpack_from("<H", data, header + 6)[0]
    names = header + 12 + count * 16 + 8
    out = {}
    for i in range(count):
        _, attribute, lo, hi = struct.unpack_from("<4I", data, header + 12 + i * 16)
        offset = names + (attribute & 0xFFFFFF) * 4
        out[data[offset : data.index(0, offset, start)].decode()] = (start + lo, start + hi)
    return out


class Byml8:
    """A little-endian BYML document."""

    def __init__(self, d: bytes) -> None:
        """Its key and string tables.

        Raises:
            ValueError: not a little-endian BYML.

        """
        if d[:2] != b"YB":
            msg = "not a little-endian BYML"
            raise ValueError(msg)
        self.d = d
        keys_off, strs_off, self.root = struct.unpack_from("<III", d, 4)
        self.keys, self.strs = self.table(keys_off), self.table(strs_off)

    def table(self, off: int) -> list[str]:
        """A string table."""
        if not off:
            return []
        n = struct.unpack_from("<I", self.d, off)[0] >> 8
        offs = struct.unpack_from(f"<{n}I", self.d, off + 4)
        return [self.d[off + o : self.d.index(b"\0", off + o)].decode("utf-8", "replace") for o in offs]

    def wide(self, kind: int, at: int) -> Byml:
        """A 64-bit value stored apart."""
        raw = self.d[at : at + 8]
        return struct.unpack({0xD4: "<q", 0xD5: "<Q", 0xD6: "<d"}[kind], raw)[0]  # type: ignore[no-any-return]

    def value(self, kind: int, raw: int) -> Byml:
        """One value by its type byte."""
        small: dict[int, Callable[[int], Byml]] = {
            0xA0: lambda r: self.strs[r],
            0xD0: bool,
            0xD1: lambda r: struct.unpack("<i", struct.pack("<I", r))[0],
            0xD2: lambda r: round(struct.unpack("<f", struct.pack("<I", r))[0], 6),
            0xD3: int,
            0xFF: lambda _r: None,
        }
        if kind in small:
            return small[kind](raw)
        if kind in {0xD4, 0xD5, 0xD6}:
            return self.wide(kind, raw)
        if kind in {ARRAY, DICT}:
            return self.node(raw)
        return f"<type {kind:#x}: {raw:#x}>"

    def node(self, off: int) -> Byml:
        """An array or a dictionary."""
        kind = self.d[off]
        n = struct.unpack_from("<I", self.d, off)[0] >> 8
        if kind == ARRAY:
            types = self.d[off + 4 : off + 4 + n]
            vals = off + 4 + ((n + 3) & ~3)
            return [self.value(types[i], struct.unpack_from("<I", self.d, vals + i * 4)[0]) for i in range(n)]
        if kind == DICT:
            out: dict[str, Byml] = {}
            for i in range(n):
                e = off + 4 + i * 8
                k = int.from_bytes(self.d[e : e + 3], "little")
                out[self.keys[k]] = self.value(self.d[e + 3], struct.unpack_from("<I", self.d, e + 4)[0])
            return out
        return f"<node {kind:#x}>"

    def document(self) -> Byml:
        """The root node."""
        return self.node(self.root) if self.root else None


class Rom:
    """The app's RomFS and the zstd dictionaries its packs use."""

    def __init__(self, root: Path = ROMFS) -> None:
        """The index, the image and the dictionaries."""
        self.files = read_index(root / "runtime-index.bin")
        self.image: BinaryIO = (root / "romfs.bin").open("rb")
        self.dicts: dict[int, zstd.ZstdDict] = {}
        pack = zstd.decompress(self.raw("Pack/ZsDic.pack.zs"))
        for lo, hi in sarc_members(pack).values():
            d = zstd.ZstdDict(pack[lo:hi])
            self.dicts[d.dict_id] = d

    def raw(self, path: str) -> bytes:
        """A file's bytes as stored."""
        offset, size = self.files[path]
        self.image.seek(offset)
        return self.image.read(size)

    def read(self, path: str) -> bytes:
        """A file's bytes, decompressed."""
        data = self.raw(path)
        if not path.endswith(".zs"):
            return data
        info = zstd.get_frame_info(data)
        return (
            zstd.decompress(data, zstd_dict=self.dicts[info.dictionary_id])
            if info.dictionary_id
            else zstd.decompress(data)
        )


def resolve(rom: Rom, path: str) -> str:
    """A path, or an actor's pack for a bare name."""
    p = path if "/" in path else f"Pack/Actor/{path}.pack.zs"
    if p not in rom.files:
        sys.exit(f"romfs: no {p}")
    return p


def dump(rom: Rom, path: str, member: str) -> None:
    """A BYML file, or a pack's BYML members matching, as JSON."""
    data = rom.read(path)
    if data[:4] != b"SARC":
        print(json.dumps(Byml8(data).document(), indent=1, ensure_ascii=False))
        return
    rx = re.compile(member)
    for m, (lo, hi) in sorted(sarc_members(data).items()):
        if rx.search(m) and data[lo : lo + 2] == b"YB":
            print(f"### {m}")
            print(json.dumps(Byml8(data[lo:hi]).document(), indent=1, ensure_ascii=False))


def grep(rom: Rom, text: str, path_rx: str) -> None:
    """The files (and pack members) holding the text."""
    needle, rx = text.encode(), re.compile(path_rx)
    for p in sorted(rom.files):
        if not rx.search(p):
            continue
        try:
            data = rom.read(p)
        except (zstd.ZstdError, KeyError) as e:
            print(f"! {p}: {e}", file=sys.stderr)
            continue
        if needle not in data:
            continue
        if data[:4] == b"SARC":
            hits = sorted(m for m, (lo, hi) in sarc_members(data).items() if needle in data[lo:hi])
            print(f"{p}: {', '.join(hits)}")
        else:
            print(p)


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("cmd", choices=["ls", "members", "dump", "grep", "get"])
    ap.add_argument("args", nargs="*")
    ap.add_argument("-o", type=Path)
    a = ap.parse_args()
    rom = Rom()
    if a.cmd == "ls":
        rx = re.compile(a.args[0] if a.args else ".")
        print("\n".join(p for p in sorted(rom.files) if rx.search(p)))
    elif a.cmd == "members":
        for m, (lo, hi) in sorted(sarc_members(rom.read(resolve(rom, a.args[0]))).items()):
            print(f"{hi - lo:8d} {m}")
    elif a.cmd == "dump":
        dump(rom, resolve(rom, a.args[0]), a.args[1] if len(a.args) > 1 else ".")
    elif a.cmd == "grep":
        grep(rom, a.args[0], a.args[1] if len(a.args) > 1 else ".")
    else:
        data = rom.read(resolve(rom, a.args[0]))
        if len(a.args) > 1:
            lo, hi = sarc_members(data)[a.args[1]]
            data = data[lo:hi]
        a.o.write_bytes(data)
        print(f"{len(data)} bytes -> {a.o}")


if __name__ == "__main__":
    main()
