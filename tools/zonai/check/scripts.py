"""The scripts (tests/scripts): natives, a node, a patch, game.later, errors, the hot reload."""

from __future__ import annotations

import re
import time
from typing import TYPE_CHECKING

from zonai.check.util import between
from zonai.game import send

if TYPE_CHECKING:
    from pathlib import Path

SCRIPT_ROUND2 = re.compile(r"script check\.js: round2: enum 1, bows ([1-9]\d*), first Weapon_Bow_\w+")


SCRIPT_NATIVES = re.compile(
    r"script check\.js: natives: Item_Enemy_18 (\d+), node (\d+), player at -?\d+ -?\d+ -?\d+, "
    r"flag \d+, unknown undefined"
)


SCRIPT_FRAMES = re.compile(r"script check\.js: frames (\d+), prefixes (\d+)")


def scripts_phase(out: Path, cmds: Path) -> None:
    """A script, then a module (lib/) edited while the game runs: the scripts library installed again each time."""
    for mark, name in (("scripts_edit", "check.js"), ("scripts_lib", "lib/tally.ts")):
        send(cmds, f"mark {mark}", 1)  # logged before the edit is seen (the folder is looked at twice a second)
        f = out / "settings/zonai/scripts" / name
        f.write_text(f.read_text(encoding="utf-8") + "// edited by the check\n", encoding="utf-8")
        time.sleep(4)
    send(cmds, "mark scripts_end")


def script_checks(text: str) -> dict[str, bool]:
    """The JavaScript host (tests/scripts): natives, a node, a patch, game.later, errors, the hot reload."""
    natives = SCRIPT_NATIVES.search(text)
    frames = SCRIPT_FRAMES.findall(text.split("[zonai] mark scripts_edit", maxsplit=1)[0])
    edit = between(text, "scripts_edit", "scripts_lib")
    lib_edit = between(text, "scripts_lib", "scripts_end")
    return {
        "scripts: six scripts in (JavaScript and TypeScript), a patch": "scripts: 6 scripts, 1 patch" in text,
        "scripts: a script's error as its file and line": "scripts: broken.js:3: Error: game.player.pos: on the game's"
        in text,
        "scripts: natives, a node and game data from a handler": natives is not None and natives[1] == natives[2],
        "scripts: game.later ran": "script check.js: later ran" in text,
        "scripts: a patch on the game's thread, more often than frames": bool(frames)
        and int(frames[-1][1]) > int(frames[-1][0]) > 0,
        "scripts: an edited script installed again": "scripts: changed, installed again" in edit
        and "scripts: generation 2 in" in edit,
        "scripts: game.enum, game.pouch.items, a game data path": bool(SCRIPT_ROUND2.search(text)),
        "scripts: pouch_changed +2 and -2": bool(re.search(r"pouch_changed Material Item_Enemy_18 (\d+) -> \d+", text))
        and len(re.findall(r"script check\.js: pouch_changed Material Item_Enemy_18 ", text)) >= 2,  # noqa: PLR2004
        "scripts: menu_open, menu_close": "script check.js: menu_open" in text
        and "script check.js: menu_close" in text,
        "scripts: a native with several outs as an object": bool(
            re.search(r"script check\.js: round3: item Weapon_Bow_\w+ \d+ \w+", text)
        ),
        "scripts: TypeScript: an enum, an interface, a class from lib/, a native": bool(
            re.search(r"script typed\.ts: typed ok: frames 300, Counted, Item_Enemy_18 \d+, 1", text)
        ),
        "scripts: a .js file importing a module": "script modular.js: modular ok" in text,
        "scripts: a TypeScript error at its own line": "scripts: thrown.ts:12: Error: thrown on line 12" in text,
        "scripts: a TypeScript syntax error noted at its line, the file left out": bool(
            re.search(r"scripts: syntax\.ts:3: ", text)
        ),
        "scripts: two scripts of one name: the second left out": "clash.ts: left out, another script is named clash"
        in text
        and "clash.ts ran" not in text,
        "scripts: an edited module installed again": "scripts: changed, installed again" in lib_edit
        and "scripts: generation 3 in" in lib_edit,
        "scripts: an Execute node's then, once it is done": bool(  # its result is the node's own (Link landed or not)
            re.search(r"script check\.js: node\.start (success|failure)", text)
        ),
    }
