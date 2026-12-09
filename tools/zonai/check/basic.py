"""The basic checks: every mod in, the free camera flying and letting go, the old data folder moved."""

from __future__ import annotations

import math
import re
from typing import TYPE_CHECKING

from zonai.common import ICON_FONT, MODS

if TYPE_CHECKING:
    from pathlib import Path

FAILURE = (
    r"(?m)^\[totk\] FAIL|fatal error|Assertion failed|not 1\.4\.3's (?!bd46f401)|no veneer space|no stub space"
    r"|no 1\.4\.3 main|outside an install"
)  # bd46f401: the refusal test's own


FLIGHT_M = 20  # the free camera's flight: at least this far


def basic_checks(text: str, out: Path, *, loaded: bool) -> dict[str, bool]:
    """The session: every mod in, the free camera flying and letting go, no failure, the map's screenshot."""
    expected = [m for m in MODS if m != "ps_prompts" or ICON_FONT.is_file()]
    on = re.search(r"freecam: on at (\S+) (\S+) (\S+)", text)
    off = re.search(r"freecam: off at (\S+) (\S+) (\S+)", text)
    flew = False
    if on and off:
        flew = math.dist(map(float, on.groups()), map(float, off.groups())) > FLIGHT_M
    libraries = len(list((out / "mods").glob("*.dylib")))
    n = len(expected)
    summary = f"[zonai] mods: {n} of {len(MODS)} in, {n} switched on, {libraries} libraries (started)"
    return {
        "the old data folder moved to Zonai Hook's (backed up)": (out / "migrated").read_text() == "1",
        "save loaded": loaded,
        **{f"{m} in": f"[zonai] {m} in" in text for m in expected},
        "summary": summary in text,
        "free camera drives the camera": "freecam: driving the gameplay camera" in text,
        "free camera flew > 20 m and let go": flew,
        "no failure line": not re.search(FAILURE, text),
        "upstream draws its own prompts through the hook": "prompts itself" in text,
        "map screenshot": (out / "map.png").is_file(),
    }
