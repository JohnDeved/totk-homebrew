"""The recipes (examples/scripts/recipes.ts, docs/game.md): what a script can do in the game, run in the check's save.

Each recipe is a command; its line in the log is read back: the player's place and what they hold, the time of day set
and read, the player moved, rupees added, an item given and taken, an actor spawned, a flag set.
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
)
LINE = "script recipes.ts: recipes: "


def recipes_phase(p: Play) -> None:
    """Each recipe, then its line."""
    p.mark("recipes")
    for line, done in RECIPES:
        p.cmd(line)
        p.wait(done, 10)
    p.mark("recipes_end")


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
    }
