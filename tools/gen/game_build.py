"""The game build's constants (src/game_build.h) for the Python tools: main's layout, by the header's names."""

from __future__ import annotations

import re
from pathlib import Path

HEADER = Path(__file__).resolve().parents[2] / "src/game_build.h"


def constants() -> dict[str, int]:
    """MAIN_TEXT_END and the rest, as numbers (a "NAME - n" one from an earlier one)."""
    out: dict[str, int] = {}
    for name, value in re.findall(r"^\s*(MAIN_\w+) = ([^,]+),", HEADER.read_text(encoding="utf-8"), re.MULTILINE):
        base, _, minus = value.partition(" - ")
        out[name] = (out[base] if base in out else int(base, 0)) - (int(minus, 0) if minus else 0)
    return out


_C = constants()
TEXT_END, DATA_END = _C["MAIN_TEXT_END"], _C["MAIN_DATA_END"]
