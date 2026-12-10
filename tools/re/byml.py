"""BYML documents read and written with their value types kept (romfs.py's Byml8 reads them as plain JSON values).

A document is containers (dict, list) of Leaf values, each with its BYML type byte: a file read and written back is
the same file (checked on the game's control guide table). Little-endian ("YB") documents of versions 2 to 7 with
strings, bools, ints, floats, unsigned ints and nulls; 64-bit values, binary data and hash dictionaries are refused.
"""

from __future__ import annotations

import struct
from dataclasses import dataclass

STRING, BOOL, INT, FLOAT, UINT, NULL = 0xA0, 0xD0, 0xD1, 0xD2, 0xD3, 0xFF
ARRAY, DICT, STRINGS = 0xC0, 0xC1, 0xC2
PACK = {BOOL: "<I", INT: "<i", FLOAT: "<f", UINT: "<I", NULL: "<I"}
HEADER = 0x10  # "YB", version, the key table's, string table's and root's offsets


@dataclass(frozen=True)
class Leaf:
    """A value and its BYML type byte."""

    kind: int
    value: str | int | float | bool | None


Node = dict[str, "Node"] | list["Node"] | Leaf


class BymlError(ValueError):
    """Not a document these functions handle."""


def read(d: bytes) -> tuple[Node, int]:
    """A document's root and its version."""
    if d[:2] != b"YB":
        msg = "not a little-endian BYML"
        raise BymlError(msg)
    version = struct.unpack_from("<H", d, 2)[0]
    keys_at, strings_at, root = struct.unpack_from("<3I", d, 4)
    keys, strings = _table(d, keys_at), _table(d, strings_at)

    def value(kind: int, raw: int) -> Node:
        if kind in {ARRAY, DICT}:
            return node(raw)
        if kind == STRING:
            return Leaf(kind, strings[raw])
        if kind not in PACK:
            msg = f"type {kind:#x} not handled"
            raise BymlError(msg)
        v = struct.unpack(PACK[kind], struct.pack("<I", raw))[0]
        return Leaf(kind, bool(v) if kind == BOOL else None if kind == NULL else v)

    def node(at: int) -> Node:
        kind, n = d[at], struct.unpack_from("<I", d, at)[0] >> 8
        if kind == ARRAY:
            types, values = d[at + 4 : at + 4 + n], at + 4 + ((n + 3) & ~3)
            return [value(types[i], struct.unpack_from("<I", d, values + 4 * i)[0]) for i in range(n)]
        if kind == DICT:
            out: dict[str, Node] = {}
            for i in range(n):
                word, raw = struct.unpack_from("<2I", d, at + 4 + 8 * i)
                out[keys[word & 0xFFFFFF]] = value(word >> 24, raw)
            return out
        msg = f"node {kind:#x} not handled"
        raise BymlError(msg)

    return node(root), version


def _table(d: bytes, at: int) -> list[str]:
    if not at:
        return []
    n = struct.unpack_from("<I", d, at)[0] >> 8
    offs = struct.unpack_from(f"<{n}I", d, at + 4)
    return [d[at + o : d.index(0, at + o)].decode() for o in offs]


def _collect(node: Node, keys: set[str], strings: set[str]) -> None:
    if isinstance(node, dict):
        keys.update(node)
        for v in node.values():
            _collect(v, keys, strings)
    elif isinstance(node, list):
        for v in node:
            _collect(v, keys, strings)
    elif node.kind == STRING:
        strings.add(str(node.value))


def _string_table(names: list[str]) -> bytes:
    offs, blob = [], b""
    start = 4 + 4 * (len(names) + 1)
    for n in names:
        offs.append(start + len(blob))
        blob += n.encode() + b"\0"
    offs.append(start + len(blob))
    out = struct.pack("<I", STRINGS | (len(names) << 8)) + struct.pack(f"<{len(offs)}I", *offs) + blob
    return out + b"\0" * ((-len(out)) % 4)


def write(root: Node, version: int) -> bytes:
    """A document: its key and string tables sorted, its containers each before their children, in order."""
    keys_set: set[str] = set()
    strings_set: set[str] = set()
    _collect(root, keys_set, strings_set)
    keys = sorted(keys_set, key=str.encode)
    strings = sorted(strings_set, key=str.encode)
    key_index = {k: i for i, k in enumerate(keys)}
    string_index = {s: i for i, s in enumerate(strings)}
    key_table, string_table = _string_table(keys), _string_table(strings)
    out = bytearray(HEADER) + key_table + string_table
    struct.pack_into(
        "<2sH3I", out, 0, b"YB", version, HEADER, HEADER + len(key_table), HEADER + len(key_table) + len(string_table)
    )

    def raw(v: Node) -> tuple[int, int, Node | None]:
        """A value's type byte, its word (0 for a container, set once placed) and the container to place."""
        if isinstance(v, dict):
            return DICT, 0, v
        if isinstance(v, list):
            return ARRAY, 0, v
        if v.kind == STRING:
            return STRING, string_index[str(v.value)], None
        word = struct.unpack("<I", struct.pack(PACK[v.kind], 0 if v.value is None else v.value))[0]
        return v.kind, word, None

    def place(node: dict[str, Node] | list[Node]) -> int:
        at = len(out)
        if isinstance(node, list):
            items = [raw(v) for v in node]
            types = bytes(k for k, _, _ in items)
            out.extend(struct.pack("<I", ARRAY | (len(node) << 8)) + types + b"\0" * ((-len(types)) % 4))
            words_at = len(out)
            out.extend(b"\0" * (4 * len(items)))
            for i, (_, word, child) in enumerate(items):
                struct.pack_into("<I", out, words_at + 4 * i, place(child) if child is not None else word)
            return at
        entries = sorted(node.items(), key=lambda kv: key_index[kv[0]])
        out.extend(struct.pack("<I", DICT | (len(entries) << 8)) + b"\0" * (8 * len(entries)))
        for i, (k, v) in enumerate(entries):
            kind, word, child = raw(v)
            word = place(child) if child is not None else word
            struct.pack_into("<2I", out, at + 4 + 8 * i, key_index[k] | (kind << 24), word)
        return at

    if not isinstance(root, (dict, list)):
        msg = "the root is not a container"
        raise BymlError(msg)
    place(root)
    return bytes(out)
