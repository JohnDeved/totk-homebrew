"""Font compositions (.bfcpx, the game's Font archive's fcpx/): which characters each text font takes from which font.

A composition is a header (0x38 bytes: its size in points, its entries' count) and entries of 0x28 bytes, each a font
(a scft/*.bfotf by name) with its placement and scale and the character ranges it serves (none: every character the
ones before did not take); the first entry whose ranges hold a character draws it. Offsets count from 0x18. After the
entries: each entry's ranges (pairs of u32, first and last), then each entry's font name (NUL-ended, to 4 bytes), in
the entries' order. Read and written back, the game's files come out the same (checked on all nine, and the button
icon mod's).
"""

from __future__ import annotations

import struct
from dataclasses import dataclass

HEADER = 0x38
COUNT = 0x24  # the header's entry count
SIZE = 0x0C  # the file's size
BASE = 0x18  # offsets count from here
ENTRY = 0x28
NAME, RANGES, RANGE_N = 0x0C, 0x24, 0x20  # in an entry: its name's offset, its ranges' offset and count


class FcpxError(ValueError):
    """Not a composition these functions handle."""


@dataclass
class Entry:
    """A font in a composition: its own fields (placement, scale), its name and its character ranges."""

    fields: bytes  # the entry's 0x28 bytes (its offsets and count rewritten on writing)
    name: str
    ranges: list[tuple[int, int]]


def read(d: bytes) -> tuple[bytes, list[Entry]]:
    """A composition's header and entries."""
    if d[:4] != b"FCPX" or d[4:6] != b"\xff\xfe":
        msg = "not a little-endian FCPX"
        raise FcpxError(msg)
    n = struct.unpack_from("<I", d, COUNT)[0]
    entries = []
    for i in range(n):
        at = HEADER + ENTRY * i
        name_at, count, ranges_at = (struct.unpack_from("<I", d, at + o)[0] for o in (NAME, RANGE_N, RANGES))
        name_at += BASE
        name = d[name_at : d.index(0, name_at)].decode()
        r = BASE + ranges_at
        entries.append(Entry(d[at : at + ENTRY], name, [struct.unpack_from("<2I", d, r + 8 * k) for k in range(count)]))
    return d[:HEADER], entries


def write(header: bytes, entries: list[Entry]) -> bytes:
    """A composition's bytes."""
    ranges_at = HEADER + ENTRY * len(entries)
    names_at = ranges_at + sum(8 * len(e.ranges) for e in entries)
    body, ranges, names = b"", b"", b""
    for e in entries:
        f = bytearray(e.fields)
        name = e.name.encode() + b"\0"
        name += b"\0" * ((-len(name)) % 4)
        struct.pack_into("<I", f, NAME, names_at + len(names) - BASE)
        struct.pack_into("<I", f, RANGE_N, len(e.ranges))
        struct.pack_into("<I", f, RANGES, ranges_at + len(ranges) - BASE)
        body += bytes(f)
        ranges += b"".join(struct.pack("<2I", a, b) for a, b in e.ranges)
        names += name
    out = bytearray(header) + body + ranges + names
    struct.pack_into("<I", out, COUNT, len(entries))
    struct.pack_into("<I", out, SIZE, len(out))
    return bytes(out)
