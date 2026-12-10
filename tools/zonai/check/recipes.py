"""The recipes (examples/scripts/recipes.ts, docs/game.md): what a script can do in the game, run in the check's save.

Each recipe is a command; its line in the log is read back: the player's place and what they hold, the time of day set
and read, the player moved, rupees added, an item given and taken, an actor spawned, a flag set, the player's life and
stamina set, the weather held (the game's weather and its icon), an instant tip's screen open, the battle music forced,
a fall under low gravity and normal gravity, and the game's autosave writing the slot.
"""

from __future__ import annotations

import re
from typing import TYPE_CHECKING

from zonai.check.util import between

if TYPE_CHECKING:
    from zonai.check.play import Play

RECIPES = (  # (the command, what its line in the log says once it is done)
    ("recipe where", r"recipes: where "),
    ("recipe time 7 30", r"recipes: time \w+"),
    ("recipe warp 20 5 0", r"recipes: warp \w+"),
    ("recipe rupees 100", r"recipes: rupees "),
    ("recipe give Item_Fruit_A 3", r"recipes: give "),
    ("recipe take Item_Fruit_A 3", r"recipes: take "),
    ("recipe spawn Item_Fruit_A", r"recipes: spawned "),
    ("recipe flag DemonStatue_MeetCount 7", r"recipes: flag "),
    ("recipe life 12", r"recipes: life "),
    ("recipe life 44", r"recipes: life "),
    ("recipe stamina 700", r"recipes: stamina "),
    ("recipe stamina 1400", r"recipes: stamina "),
    ("recipe event DmF_SY_ScopeEnd", r"recipes: event "),  # a short system event: it ends by itself (10 s at most)
    ("recipe weather Rain", r"recipes: weather Rain: "),
    ("recipe weather off", r"recipes: weather off"),
    ("recipe tips 1", r"recipes: tips "),
    ("recipe music on", r"recipes: music on: "),
    ("recipe music off", r"recipes: music off: "),
    ("recipe gravity 0.2", r"recipes: gravity 0\.2"),
    ("recipe fall", r"recipes: fell "),
    ("recipe gravity off", r"recipes: gravity off"),
    ("recipe fall", r"recipes: fell "),
)
LINE = "script recipes.ts: recipes: "
SAVE_TRIES, SAVE_FRAMES, SAVE_STEP = 8, 300, 30  # an autosave asked every 10 s (30 fps), 80 s at most


def recipes_phase(p: Play) -> None:
    """Each recipe, then its line; the autosave last."""
    p.mark("recipes")
    for line, done in RECIPES:
        p.cmd(line)
        p.wait(done, 15)
    save_recipe(p)
    p.mark("recipes_end")


def save_recipe(p: Play) -> None:
    """The game's autosave: it drops a request within about a minute of a load, so it is asked again till written."""
    for _ in range(SAVE_TRIES):
        p.cmd("recipe save")
        for _ in range(SAVE_FRAMES // SAVE_STEP):
            p.frames(SAVE_STEP)
            if p.found(r"recipes: saved "):
                return
    p.timeouts.append("recipes: saved")


def changed(text: str, what: str) -> tuple[int, int] | None:
    """A recipe's "<was> -> <now>"."""
    m = re.search(rf"{re.escape(LINE + what)}(?:\S+ )*?(-?\d+) -> (-?\d+)", text)
    return (int(m[1]), int(m[2])) if m else None


def recipes_checks(text: str) -> dict[str, bool]:
    """Each recipe did what it says."""
    r = between(text, "recipes", "recipes_end")
    rupees, give, take = changed(r, "rupees "), changed(r, "give "), changed(r, "take ")
    moved = re.search(rf"{re.escape(LINE)}warp success, moved (\d+\.\d)", r)
    return {
        "recipes: where the player is and what they hold (weapon, bow, shield)": bool(
            re.search(
                rf"{re.escape(LINE)}where -?\d+\.\d -?\d+\.\d -?\d+\.\d, Weapon \w+, Bow Weapon_Bow_\w+, Shield", r
            )
        ),
        "recipes: the time of day set and read back": bool(re.search(rf"{re.escape(LINE)}time success, now 7:3\d", r)),
        "recipes: the player moved by 20 and landed (ExecuteActorForceSetPos)": moved is not None
        and 15 < float(moved[1]) < 40,  # noqa: PLR2004 (20 across, 5 up, then the fall to the ground)
        "recipes: 100 rupees added (game data), seen a frame on": rupees is not None and rupees[1] - rupees[0] == 100,  # noqa: PLR2004
        "recipes: an item given and taken (the pouch)": give is not None
        and take is not None
        and give[1] - give[0] == 3  # noqa: PLR2004
        and take[0] - take[1] == 3,  # noqa: PLR2004
        "recipes: an actor spawned in front of the player": f"{LINE}spawn Item_Fruit_A 1" in r
        and f"{LINE}spawned Item_Fruit_A found true" in r,
        "recipes: a flag set and read back": bool(
            re.search(rf"{re.escape(LINE)}flag DemonStatue_MeetCount -?\d+ -> 7", r)
        ),
        "recipes: the player's life set and read back (the actor's own)": bool(
            re.search(rf"{re.escape(LINE)}life \d+ -> 12 of \d+", r)
        ),
        "recipes: the player's stamina set and read back": bool(
            re.search(rf"{re.escape(LINE)}stamina \d+ -> 7\d\d", r)
        ),
        **held_checks(r),
    }


def held_checks(r: str) -> dict[str, bool]:
    """The recipes on the logic graphs' nodes: weather, tips, music, gravity, the autosave."""
    falls = [float(m) for m in re.findall(rf"{re.escape(LINE)}fell (-?\d+\.\d) m", r)]
    return {
        "recipes: the weather held (Rain: the game's weather and its icon), then let go": (
            f"{LINE}weather Rain: the game's 2, its icon Rainy" in r and f"{LINE}weather off" in r
        ),
        "recipes: an instant tip on screen (its screen open)": f"{LINE}tips true, shown true" in r,
        "recipes: the battle music forced (the game in battle), then let go": f"{LINE}music on: in battle 1" in r
        and f"{LINE}music off: " in r,
        "recipes: gravity scaled (a fall under 0.2 under half of one after)": len(falls) == 2  # noqa: PLR2004
        and 0 < falls[0] < falls[1] / 2,
        "recipes: an event by its name started, played and over": bool(
            re.search(rf"{re.escape(LINE)}event DmF_SY_ScopeEnd true: played (true|false) -> true, playing false", r)
        ),
        "recipes: the game's autosave writes the slot": bool(re.search(rf"{re.escape(LINE)}saved save:/slot_\d+/", r)),
    }
