"""The survival mod (examples/scripts/survival.ts, docs/game.md), switched on for its phase.

Its meters shown in the HUD; drained as by the game's minutes; filled by eating and drinking (as the pause menu's
pouch_eaten has it), by standing still in shallow water and by sleeping (the clock moved 8 hours); a low meter slowing
Link (his walk with the W key measured before and after) and an empty one taking a quarter heart; the meters kept
across the scripts' installs (game.keep) and with the save slot (game.store: the recipes' autosave writes the slot's
store file, so survival needs recipes).
"""

from __future__ import annotations

import json
import math
import re
from typing import TYPE_CHECKING

from zonai.check.util import between

if TYPE_CHECKING:
    from pathlib import Path

    from zonai.check.play import Play

LINE = "script survival.ts: survival: "
SPOT = "1793.2,116,319.1"  # a marsh's shallow water near the check save's start (0.34 m deep, found live)
WALK_FRAMES = 80  # W held 2 s (the session's keyboard), then still: at the check's 30 fps
DRAINED = {"hunger": 100 - 600 * 100 / 2880, "thirst": 100 - 600 * 100 / 2160, "rest": 100 - 600 * 100 / 4320}
SLOWER = 0.8  # a starving Link's walk at most this of a fed one's
HURT_S = 40  # an empty meter's quarter heart within this (every 30 s)
SIPPED = 47  # thirst from 40 after two sips at least (4 each)
HUD_TRIES = 10  # the HUD asked for once a second at most this often


def position(p: Play) -> list[float]:
    """The player's position (player.pos)."""
    m = re.search(r"^out = (-?[\d.]+) (-?[\d.]+) (-?[\d.]+)$", p.ask("call player.pos"), re.MULTILINE)
    return [float(x) for x in m.groups()] if m else []


def walk(p: Play) -> float:
    """How far Link walks (across) holding W for 2 s."""
    a = position(p)
    p.key("key 13 2000")
    p.frames(WALK_FRAMES)
    b = position(p)
    return math.dist((a[0], a[2]), (b[0], b[2])) if a and b else 0


def meters_line(p: Play, line: str, pattern: str) -> None:
    """A command, then the mod's line answering it."""
    p.cmd(line)
    p.wait(LINE + pattern, 10)


def sleep_8h(p: Play) -> None:
    """The clock moved 8 hours on (the recipes' time recipe): the mod takes the jump for sleep."""
    t = p.ask("node SeqQueryGetCurrentTime")
    hour = re.search(r"Hour = (\d+)", t)
    minute = re.search(r"Minute = (\d+)", t)
    if hour and minute:
        p.cmd(f"recipe time {(int(hour[1]) + 8) % 24} {minute[1]}")
        p.wait(LINE + "slept ", 15)


def survival_phase(p: Play) -> None:
    """The mod on; each of its meters' ways in and out; left on with fed meters for the recipes' autosave."""
    p.mark("survival")
    p.cmd("set survival.on 1")
    for m in ("hunger", "thirst", "rest"):
        meters_line(p, f"survival set {m} 100", "hunger")
    for _ in range(HUD_TRIES):  # a tick: the HUD's rows (none while the load's own event plays)
        p.frames(30)
        since = p.size()
        p.cmd("hud")
        p.wait(r"hud: ", 3, since)
        if p.found(r"hud: Hunger \d", since):
            break
    p.mark("survival_drain")
    meters_line(p, "survival drain 600", "hunger")
    p.mark("survival_eat")
    meters_line(p, "survival set hunger 50", "hunger 5")
    meters_line(p, "survival eat Item_Fruit_A", "ate Item_Fruit_A")
    meters_line(p, "survival set thirst 50", "hunger")
    meters_line(p, "survival eat Item_Material_05", "ate Item_Material_05")
    walks = {"fed": walk(p)}
    meters_line(p, "survival set hunger 5", "hunger 5")
    p.frames(40)  # the stick scaled (renewed each second)
    walks["starving"] = walk(p)
    meters_line(p, "survival set hunger 100", "hunger 100")
    p.mark("survival_water")
    meters_line(p, "survival set thirst 40", "hunger")
    p.ask(f"node OneshotWarpToTargetPosAndRot Position={SPOT} owner=player")
    p.wait("note: Drinking", 10)  # landed, standing still: a sip a second
    p.frames(90)
    meters_line(p, "survival", "hunger")
    p.mark("survival_hurt")
    meters_line(p, "survival set hunger 0", "hunger 0")  # hunger: in the water thirst comes back
    p.wait(LINE + "hurt: life", HURT_S)
    meters_line(p, "survival set hunger 100", "hunger 100")
    p.mark("survival_sleep")
    meters_line(p, "survival set rest 30", "hunger")
    sleep_8h(p)
    p.mark("survival_keep")
    meters_line(p, "survival set hunger 66", "hunger 66")
    p.cmd("again scripts")
    p.wait(r"scripts: generation \d+ in", 10)
    meters_line(p, "survival", "hunger")
    (p.out / "survival.json").write_text(json.dumps(walks) + "\n")
    p.mark("survival_end")


def meters_after(text: str, mark: str, end: str, what: str = "") -> dict[str, float]:
    """The meters in the mod's last line (with what in it) between two marks."""
    lines = re.finditer(
        rf"{re.escape(LINE)}([^\n]*)hunger ([\d.]+), thirst ([\d.]+), rest ([\d.]+)", between(text, mark, end)
    )
    found = [m for m in lines if what in m[1]]
    return {name: float(found[-1][i + 2]) for i, name in enumerate(("hunger", "thirst", "rest"))} if found else {}


def stored(out: Path) -> bool:
    """The slot's store file (written with the save) holds the mod's meters."""
    files = (out / "settings/zonai/store").glob("slot_*.txt")
    return any(re.search(r"^survival\tmeters\t[\d.]+ [\d.]+ [\d.]+$", f.read_text(), re.MULTILINE) for f in files)


def survival_checks(text: str, out: Path) -> dict[str, bool]:
    """Each way the meters go, as the mod's lines and the HUD's tell."""
    s = between(text, "survival", "survival_end")
    drained = meters_after(text, "survival_drain", "survival_eat")
    apple = meters_after(text, "survival_eat", "survival_water", "ate Item_Fruit_A")
    milk = meters_after(text, "survival_eat", "survival_water", "ate Item_Material_05")
    water = meters_after(text, "survival_water", "survival_hurt")
    kept = meters_after(text, "survival_keep", "survival_end")
    walks = json.loads((out / "survival.json").read_text()) if (out / "survival.json").exists() else {}
    return {
        "survival: the meters in the HUD": bool(re.search(r"hud: Hunger 1\.00 100%", s))
        and "hud: Thirst" in s
        and "hud: Rest" in s,
        "survival: 600 of the game's minutes drain each meter by its rate": bool(drained)
        and all(abs(drained[m] - DRAINED[m]) < 1.5 for m in DRAINED),  # noqa: PLR2004 (a tick's drain or two)
        "survival: an apple eaten fills hunger by its 2 quarter hearts (5)": 54 <= apple.get("hunger", 0) <= 55.1,  # noqa: PLR2004
        "survival: milk drunk fills thirst (17.5)": 67 <= milk.get("thirst", 0) <= 67.6,  # noqa: PLR2004
        "survival: standing in shallow water fills thirst (a sip a second)": water.get("thirst", 0) >= SIPPED
        and "note: Drinking..." in s,
        "survival: a starving Link walks slower (the stick scaled)": walks.get("fed", 0) > 3  # noqa: PLR2004
        and walks.get("starving", 99) < walks.get("fed", 0) * SLOWER,
        "survival: an empty meter takes a quarter heart": bool(re.search(rf"{re.escape(LINE)}hurt: life (\d+) -> ", s)),
        "survival: 8 hours of sleep (the clock's jump) fill rest": bool(
            re.search(rf"{re.escape(LINE)}slept 8\.0 h: hunger [\d.]+, thirst [\d.]+, rest 100\.0", s)
        ),
        "survival: the meters kept across the scripts' installs": 65 < kept.get("hunger", 0) <= 66,  # noqa: PLR2004
        "survival: the meters kept with the save slot (the store's file)": stored(out),
    }
