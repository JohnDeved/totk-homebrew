"""A generator's RomFS mod beside the player's others: its files built on theirs, their originals kept, sizes set.

The files go to the RomFS mods folder (<data>/mods/v143), each built on what was there: the kept original, else the
mods folder's own (another mod's), else the game's. Before a file is first written, the mods folder's copy is kept in
<data>/zonai/romfs/originals (or a note that there was none); removing puts it back. The runtime loads only the files
manifest.tsv names (each with its size, sha256 and its original's): each written file gets its line, and a file the
mods folder had not loses it on removal. The resource size table is shared by every mod: only the written files'
entries change (each file's new size and the game's own slack for it), and removing sets those entries back.
"""

from __future__ import annotations

import hashlib
import shutil
import sys
from collections.abc import Callable
from pathlib import Path
from typing import TYPE_CHECKING

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "re"))  # romfs.py, layout.py
import layout

if TYPE_CHECKING:
    import romfs

DATA = Path.home() / "Library/Application Support/MacNativeGames/TOTK"
MODS = DATA / "mods/v143"
ORIGINALS = DATA / "zonai/romfs/originals"
TABLE = "System/Resource/ResourceSizeTable.Product.143.Nin_NX_NVN.rsizetable.zs"
MANIFEST_HEAD = "# path\tsize\tsha256\toriginal_sha256"

Ours = Callable[[str, bytes], bool]  # whether a file (its path, its bytes) already is this mod's


def table_name(path: str) -> str:
    """A file's name in the resource size table: its path without .zs."""
    return path.removesuffix(".zs")


class RomfsMod:
    """Files of one mod in the mods folder."""

    def __init__(self, rom: romfs.Rom, mods: Path, ours: Ours) -> None:
        """The mods folder and how to tell this mod's files."""
        self.rom, self.mods, self.ours = rom, mods, ours

    def decode(self, path: str, raw: bytes) -> tuple[bytes, int]:
        """A stored file's bytes and its zstd dictionary (0: none or not compressed)."""
        return layout.unzstd(self.rom, raw) if path.endswith(".zs") else (raw, 0)

    def encode(self, path: str, data: bytes, dictionary: int) -> bytes:
        """Bytes as the file stores them."""
        return layout.tozstd(self.rom, data, dictionary) if path.endswith(".zs") else data

    def source(self, path: str) -> tuple[bytes, int]:
        """The file to build on: the kept original, else the mods folder's (not this mod's), else the game's."""
        kept, there = ORIGINALS / path, self.mods / path
        if kept.is_file():
            return self.decode(path, kept.read_bytes())
        if there.is_file() and not kept.with_suffix(".none").is_file():  # none kept: the mods folder's is this one's
            data, d = self.decode(path, there.read_bytes())
            if not self.ours(path, data):
                return data, d
        return self.decode(path, self.rom.raw(path))

    def keep(self, paths: list[str]) -> None:
        """The mods folder's files (or a note that there were none) kept, once, before anything is written."""
        for path in paths:
            kept, there = ORIGINALS / path, self.mods / path
            none = kept.with_suffix(".none")
            if kept.is_file() or none.is_file():
                continue
            kept.parent.mkdir(parents=True, exist_ok=True)
            if there.is_file():
                if path != TABLE and self.ours(path, self.decode(path, there.read_bytes())[0]):
                    sys.exit(f"romfs_mod: {there} already is this mod's, and its original is not kept")
                shutil.copy2(there, kept)
            else:
                none.write_text("the mods folder had none\n")

    def put(self, path: str, data: bytes, dictionary: int) -> None:
        """A file into the mods folder (written whole, then moved in place), its manifest line updated."""
        raw = self.encode(path, data, dictionary)
        dest = self.mods / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        tmp = dest.with_name(dest.name + ".new")
        tmp.write_bytes(raw)
        tmp.replace(dest)
        self.manifest(path, raw)

    def manifest(self, path: str, raw: bytes | None) -> None:
        """A file's line in the mods folder's manifest.tsv (raw None: the line taken out).

        The manifest alone makes the runtime's RomFS overlay: a file without a line is not loaded. A line holds the
        file's size and sha256, and its original's (the game's stored file's; "-" for a file the game lacks).
        """
        man = self.mods / "manifest.tsv"
        lines = man.read_text().splitlines() if man.is_file() else [MANIFEST_HEAD]
        kept = [line for line in lines if line.split("\t")[0] != path]
        if raw is not None:
            original = hashlib.sha256(self.rom.raw(path)).hexdigest() if path in self.rom.files else "-"
            kept.append("\t".join([path, str(len(raw)), hashlib.sha256(raw).hexdigest(), original]))
        man.write_text("\n".join(kept) + "\n")

    def _table(self) -> tuple[bytes, int]:
        there = self.mods / TABLE
        return self.decode(TABLE, there.read_bytes() if there.is_file() else self.rom.raw(TABLE))

    def sizes(self, new: dict[str, int]) -> None:
        """The size table's entries for files of new sizes: each the new size and the game's own slack for it."""
        self.keep([TABLE])
        table, d = self._table()
        game = self.decode(TABLE, self.rom.raw(TABLE))[0]
        for path, size in new.items():
            entry = layout.restbl_get(game, table_name(path))
            if entry is None:
                continue
            slack = entry - len(self.decode(path, self.rom.raw(path))[0])
            now = layout.restbl_get(table, table_name(path)) or 0
            table = layout.restbl_set(table, table_name(path), max(size + slack, now))  # another mod's larger kept
        self.put(TABLE, table, d)

    def remove(self, paths: list[str]) -> None:
        """The files' originals back, and their size table entries as the original table had them."""
        for path in paths:
            kept, dest = ORIGINALS / path, self.mods / path
            if kept.is_file():
                shutil.copy2(kept, dest)
                self.manifest(path, dest.read_bytes())
            elif kept.with_suffix(".none").is_file():
                dest.unlink(missing_ok=True)
                self.manifest(path, None)
        if not (self.mods / TABLE).is_file():
            return
        table, d = self._table()
        kept = ORIGINALS / TABLE
        before = self.decode(TABLE, kept.read_bytes() if kept.is_file() else self.rom.raw(TABLE))[0]
        for path in paths:
            entry = layout.restbl_get(before, table_name(path))
            if entry is not None:
                table = layout.restbl_set(table, table_name(path), entry)
        self.put(TABLE, table, d)
