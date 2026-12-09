"""Input: toggles, the scripts' key, tick and command events, the controller taken and read with its triggers.

Key 0 and a touchpad tap come from the socket's stand-ins (key, tick); the scripts' side is tests/scripts/input.ts.
"""

from __future__ import annotations

from typing import TYPE_CHECKING

from zonai.check.util import between

if TYPE_CHECKING:
    from zonai.check.play import Play


def input_phase(p: Play) -> None:
    """The free camera toggled by key 0 and by a tap, the scripts' events, their take and read of the controller."""
    p.mark("input")
    for how in ("key 29", "tick tap"):  # 29: the 0 key; the stand-in controller's touchpad
        p.ask(how)
        p.wait("freecam: on at", 5)
        p.ask(how)
        p.wait("freecam: off at", 5)
    p.ask("tick lt=0.50 rt=0.25")
    p.wait("input: tick lt 0.50", 5)
    p.cmd("input take")
    p.wait("input: taken", 5)
    after = p.seq()
    p.ask("pad a 1 lt=0.3 rt=0.8")
    p.frames(6)  # the game reads the controller: the take sees A
    p.cmd("input read")
    p.wait("input: read", 5)
    p.event("pad_done", after, 5)
    p.cmd("input give")
    p.wait("input: given back", 5)
    p.cmd("input timing")  # the cost of a native call from a script (logged; phase 5 made calls cheaper)
    p.wait("input: 2000 native calls", 20)
    p.mark("input_end")


def input_checks(text: str) -> dict[str, bool]:
    """The input phase's log."""
    part = between(text, "input", "input_end")
    return {
        "on_toggle: key 0 and a touchpad tap toggle the free camera": part.count("freecam: on at") == 2  # noqa: PLR2004
        and part.count("freecam: off at") == 2,  # noqa: PLR2004
        "scripts: the key, tick and command events": "input: key 29 (0)" in part
        and "input: tick tap" in part
        and "input: tick lt 0.50 rt 0.25" in part,
        "scripts: the controller taken and read, with its analog triggers (pad_now)": (
            "input: read taken true held A lt 0.30 rt 0.80" in part
        ),
    }
