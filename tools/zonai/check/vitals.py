"""The player's life and stamina (player.life, set_life, stamina, set_stamina) and the HUD (game.hud; the hud command).

Life set through the natives and read back by the game's own query (QueryActorLife) and its game data copy, a frame
on; the stamina set and read back within its max; a script's HUD rows (tests/scripts/hud.ts) listed by the loader's
hud command, then taken out. The player's life and stamina are put back as they were.
"""

from __future__ import annotations

import json
import re
from typing import TYPE_CHECKING

from zonai.check.util import answer_number, between

if TYPE_CHECKING:
    from pathlib import Path

    from zonai.check.play import Play

LIFE_SET, STAMINA_SET = 12, 700.0
OUTS = 2  # player.life's and player.stamina's
STAMINA_SLACK = 150  # what it regenerates between the set and the read (about 250 a second)


def outs(answer: str) -> list[float]:
    """A native's outs, in order (the socket's "out = ..." lines)."""
    return [float(x) for x in re.findall(r"^out = (-?[\d.]+)$", answer, re.MULTILINE)]


def vitals_phase(p: Play) -> None:
    """Life and stamina set and read back, then the HUD's rows from a script."""
    p.mark("vitals")
    got = {"life": p.ask("call player.life")}
    was = answer_number(got["life"], "out =")
    got["set"] = p.ask(f"call player.set_life {LIFE_SET}")
    p.frames(2)  # game data's copy: a frame on
    got["actor"], got["gd"] = p.ask("node QueryActorLife owner=player"), p.ask("call gd.get_int PlayerStatus.Life")
    got["over"] = p.ask("call player.set_life 9999")
    got["max"] = p.ask("call player.life")
    got["below"] = p.ask("call player.set_life -1")
    if was is not None:
        p.ask(f"call player.set_life {was}")
    got["stamina set"] = p.ask(f"call player.set_stamina {STAMINA_SET}")
    got["stamina"] = p.ask("call player.stamina")
    p.ask("call player.set_stamina 100000")  # full again
    (p.out / "vitals.json").write_text(json.dumps(got, indent=1) + "\n")
    p.cmd("hudtest set")
    p.wait("hudtest: set", 5)
    p.cmd("hud")
    p.wait("hud: Plain - no bar", 5)
    p.cmd("hudtest clear")
    p.wait("hudtest: cleared", 5)
    p.cmd("hud")
    p.wait("hud: no rows", 5)
    p.mark("vitals_end")


def vitals_checks(text: str, out: Path) -> dict[str, bool]:
    """Life and stamina as set, the game's own reads agreeing; the HUD's rows listed, then gone."""
    v: dict[str, str] = json.loads((out / "vitals.json").read_text()) if (out / "vitals.json").exists() else {}
    life, top, stamina = outs(v.get("life", "")), outs(v.get("max", "")), outs(v.get("stamina", ""))
    h = between(text, "vitals", "vitals_end")
    cleared = h[h.find("hudtest: cleared") :]
    return {
        "vitals: player.life reads the life and its max (the actor's own)": len(life) == OUTS
        and 0 < life[0] <= life[1],
        "vitals: player.set_life, read back by the game's QueryActorLife and its game data a frame on": v.get(
            "set", ""
        ).startswith("= 1")
        and f"Now = {LIFE_SET}" in v.get("actor", "")
        and f"out = {LIFE_SET}" in v.get("gd", ""),
        "vitals: player.set_life at most the max, none below 0": len(top) == OUTS
        and top[0] == top[1]
        and v.get("below", "").startswith("= 0"),
        "vitals: player.set_stamina, read back": len(stamina) == OUTS
        and STAMINA_SET <= stamina[0] < STAMINA_SET + STAMINA_SLACK,
        "vitals: a script's HUD rows listed (a bar, a plain text)": "hud: Test 0.50 50%" in h
        and "hud: Plain - no bar" in h,
        "vitals: the script's HUD rows taken out": "hud: no rows" in cleared,
    }
