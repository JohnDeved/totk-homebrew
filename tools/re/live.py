"""The running game's memory through the loader's developer socket, and an archive it holds, changed in place.

The game reads a RomFS archive (the UI's layouts: UI/LayoutArchive/Common...blarc) once, at its start, keeps it unpacked
in memory and builds its screens from it: the inventory's when a save is continued from the title screen (a save loaded
from the pause menu keeps the screens it has). So a layout written into that copy shows after System > To Title Screen
and Continue, without restarting the game (checked: a track's colour changed in memory showed after both).

A member is replaced in its own place: its new bytes must fit before the next member (tools/gen/durability_ui.py leaves
room after its own). A member the archive did not have at the game's start cannot be added.
"""

from __future__ import annotations

import os
import re
import socket
import struct
from pathlib import Path

SOCK = Path(os.environ.get("ZONAI_SOCK", Path.home() / "Library/Application Support/MacNativeGames/TOTK/zonai/dev.sock"))
READ_MOST = 4096  # bytes a read request answers
WRITE_WORDS = 20  # u64 values a write request carries (the socket takes 24 words)
LOOK_BACK = 0x100000  # how far before a member's name its archive's header may be
HEX_WORD = re.compile(r"(?:[0-9a-f]{2}){1,4}")  # a hex dump's word: up to four bytes
SARC_HEADER = struct.pack("<4sHH", b"SARC", 0x14, 0xFEFF)
SFAT_NODES = 0x14 + 0x0C  # the first node: name hash, attribute, start, end (from the data's start)
SFAT_NODE = 0x10


class LiveError(Exception):
    """The game is not there, or its memory is not as expected."""


def ask(line: str) -> str:
    """One request to the developer socket: its answer, without its closing "ok"."""
    if not SOCK.is_socket():
        raise LiveError(f"no game with the loader is running ({SOCK})")
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(120)
    try:
        s.connect(str(SOCK))
        s.sendall((line + "\n").encode())
        data = b""
        while chunk := s.recv(65536):
            data += chunk
    finally:
        s.close()
    text = data.decode(errors="replace")
    if not text.rstrip().endswith("ok"):
        raise LiveError(f"{line.split()[0]}: {text.strip()}")
    return text.rstrip()[:-2]


def read(addr: int, n: int) -> bytes:
    """Bytes of the game's memory."""
    out = b""
    while len(out) < n:
        k = min(READ_MOST, n - len(out))
        text = ask(f"read {addr + len(out):#x} {k} hex")
        got = b"".join(bytes.fromhex("".join(_dump_words(line))) for line in text.splitlines())
        if len(got) != k:
            raise LiveError(f"{addr + len(out):#x}: {len(got)} of {k} bytes readable")
        out += got
    return out


def _dump_words(line: str) -> list[str]:
    """A hex dump line's bytes (its last words: its place before them may be a name)."""
    words = []
    for w in reversed(line.split()):
        if not HEX_WORD.fullmatch(w):
            break
        words.insert(0, w)
    return words


def write(addr: int, data: bytes) -> None:
    """Bytes into the game's (writable, data) memory: eight at a time, the rest one by one."""
    words = len(data) // 8
    for i in range(0, words, WRITE_WORDS):
        chunk = struct.unpack_from(f"<{min(WRITE_WORDS, words - i)}Q", data, 8 * i)
        ask(f"write {addr + 8 * i:#x} u64 " + " ".join(f"{w:#x}" for w in chunk))
    tail = data[8 * words :]
    if tail:
        ask(f"write {addr + 8 * words:#x} u8 " + " ".join(str(b) for b in tail))


def find_text(text: str) -> list[int]:
    """Where a text is in the game's writable memory."""
    ask(f"find hex {text.encode().hex()}")
    return [int(line.split()[0], 16) for line in ask("places 0 64").splitlines() if line.strip().startswith("0x")]


class LiveArchive:
    """A SARC archive in the game's memory, found by one of its members' names."""

    def __init__(self, member: str) -> None:
        """The archive holding a member (its name in the archive's name table)."""
        for hit in find_text(member + "\0"):
            base = self._header_before(hit)
            if base is not None:
                self.base = base
                break
        else:
            raise LiveError(f"no archive with {member} in the game's memory")
        _, _, self.size, self.data = struct.unpack_from("<HHII", read(self.base + 4, 12))
        count = struct.unpack_from("<H", read(self.base + 0x14 + 6, 2))[0]
        head = read(self.base, self.data)
        names = SFAT_NODES + count * SFAT_NODE + 8
        self.members: dict[str, tuple[int, int, int]] = {}  # name: its SFAT node, its start, end (from data)
        for i in range(count):
            node = SFAT_NODES + i * SFAT_NODE
            _, attribute, lo, hi = struct.unpack_from("<4I", head, node)
            at = names + (attribute & 0xFFFFFF) * 4
            self.members[head[at : head.index(0, at)].decode()] = (node, lo, hi)
        starts = sorted(lo for _, lo, _ in self.members.values())
        self.room = {  # each member's room: up to the next one's start (or the archive's end)
            name: next((s for s in starts if s > lo), self.size - self.data) - lo
            for name, (_, lo, _) in self.members.items()
        }

    @staticmethod
    def _header_before(hit: int) -> int | None:
        """The archive header before a name in its name table, None for none."""
        at = hit
        while at > hit - LOOK_BACK:
            start = max(at - READ_MOST, hit - LOOK_BACK)
            try:
                chunk = read(start, at - start + len(SARC_HEADER))
            except LiveError:
                return None
            i = chunk.rfind(SARC_HEADER)
            if i >= 0:
                return start + i
            at = start
        return None

    def get(self, name: str) -> bytes:
        """A member's bytes as the game has them."""
        _, lo, hi = self.members[name]
        return read(self.base + self.data + lo, hi - lo)

    def put(self, name: str, data: bytes) -> None:
        """A member's bytes replaced in place (its end in the table too)."""
        if name not in self.members:
            raise LiveError(f"{name} was not in the archive at the game's start: restart the game")
        node, lo, _ = self.members[name]
        if len(data) > self.room[name]:
            raise LiveError(f"{name} grew past its room ({len(data)} > {self.room[name]} bytes): restart the game")
        write(self.base + self.data + lo, data)
        write(self.base + node + 12, struct.pack("<I", lo + len(data)))
        self.members[name] = (node, lo, lo + len(data))
