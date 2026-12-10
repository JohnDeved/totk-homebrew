"""The scripts (tests/scripts): natives, a node, a patch, game.later, errors, the hot reload."""

from __future__ import annotations

import json
import re
from typing import TYPE_CHECKING

from zonai.check.util import between, generation

if TYPE_CHECKING:
    from pathlib import Path

    from zonai.check.play import Play

SCRIPT_ROUND2 = re.compile(r"script check\.js: round2: enum 1, bows ([1-9]\d*), first Weapon_Bow_\w+")


SCRIPT_NATIVES = re.compile(
    r"script check\.js: natives: Item_Enemy_18 (\d+), node (\d+), player at -?\d+ -?\d+ -?\d+, "
    r"flag \d+, unknown undefined"
)


SCRIPT_FRAMES = re.compile(r"script check\.js: frames (\d+), prefixes (\d+)")


def scripts_phase(p: Play) -> None:
    """A script, then a module (lib/) edited while the game runs: the scripts library installed again each time."""
    for mark, name in (("scripts_edit", "check.js"), ("scripts_lib", "lib/tally.ts")):
        p.mark(mark)
        f = p.out / "settings/zonai/scripts" / name
        f.write_text(f.read_text(encoding="utf-8") + "// edited by the check\n", encoding="utf-8")
        p.wait(r"scripts: generation \d+ in", 10)  # the folder is looked at twice a second
    p.mark("scripts_end")


def script_checks(text: str) -> dict[str, bool]:
    """The JavaScript host (tests/scripts): natives, a node, a patch, game.later, errors, the hot reload."""
    natives = SCRIPT_NATIVES.search(text)
    frames = SCRIPT_FRAMES.findall(text.split("[zonai] mark scripts_edit", maxsplit=1)[0])
    edit = between(text, "scripts_edit", "scripts_lib")
    lib_edit = between(text, "scripts_lib", "scripts_end")
    g = generation(text, "scripts", "scripts_edit")
    return {
        "scripts: eighteen scripts in (JavaScript, TypeScript, the examples), eleven patches": (
            "scripts: 18 scripts, 11 patches" in text
        ),
        "scripts: ready (a native answering), stop before an install, game.keep across it": (
            "script input.ts: input: ready, installs 1, enum 1"
            in text.split("[zonai] mark scripts_edit", maxsplit=1)[0]
            and "input: stop, installs 1, unloading false" in edit
            and "script input.ts: input: ready, installs 2, enum 1" in edit
        ),
        "scripts: a script's error as its file and line": "scripts: broken.js:3: Error: game.player.pos: on the game's"
        in text,
        "scripts: natives, a node and game data from a handler": natives is not None and natives[1] == natives[2],
        "scripts: game.later ran": "script check.js: later ran" in text,
        "scripts: a patch on the game's thread, more often than frames": bool(frames)
        and int(frames[-1][1]) > int(frames[-1][0]) > 0,
        "scripts: an edited script installed again": "scripts: changed, installed again" in edit
        and f"scripts: generation {g + 1} in" in edit,
        "scripts: game.enum, game.pouch.items, a game data path": bool(SCRIPT_ROUND2.search(text)),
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
        and f"scripts: generation {g + 2} in" in lib_edit,
        "scripts: an Execute node's then, once it is done": bool(  # its result is the node's own (Link landed or not)
            re.search(r"script check\.js: node\.start (success|failure)", text)
        ),
    }


def script_event_checks(text: str) -> dict[str, bool]:
    """The scripts' events from what the sdk phase does: a count changed by 2 and back, the pause menu opened."""
    return {
        "scripts: pouch_changed +2 and -2": bool(re.search(r"pouch_changed Material Item_Enemy_18 (\d+) -> \d+", text))
        and len(re.findall(r"script check\.js: pouch_changed Material Item_Enemy_18 ", text)) >= 2,  # noqa: PLR2004
        "scripts: menu_open, menu_close": "script check.js: menu_open" in text
        and "script check.js: menu_close" in text,
    }


PORTS = (
    "cart_surf.ts",
    "bow_trigger.ts",
    "freecam.ts",
    "recipes.ts",
    "survival.ts",
    "lib/food.ts",
)  # examples/scripts the check runs
LOWLEVEL = re.compile(r"lowlevel: s16 s17 (\S+) (\S+) stored (\S+) (\S+) written back 1")
EFFECT = re.compile(r"dualsense: effect slope 0\.200 0\.900 (\d+\.\d+) (\d+\.\d+)")
RAMP_STEPS = 12


RAMP_TOP = r"dualsense: effect slope 0\.200 0\.900 0\.300 1\.000"  # a build-up's last step
OFF_FRAMES = 60  # a switch off this many frames: check.js (logging every 10) would have logged were it still running
RAMP_FRAMES = 45  # longer than bow_trigger's build-up (0.48 s): a step after the cut would show within it


def lowlevel_phase(p: Play) -> None:
    """A script's switch off and on, the Scripts and SDK switches off and on, the DualSense ports on a stand-in."""
    p.keepalive()
    answers = {"state": p.ask("state"), "patches": p.ask("patches")}
    for mark, line, seen in (
        ("lowlevel_off", "set lowlevel.on 0", "lowlevel: switch false"),
        ("lowlevel_on", "set lowlevel.on 1", "lowlevel: switch true"),
    ):
        p.mark(mark)
        p.cmd(line)
        p.wait(seen, 5)  # the script logs its switch as it changes
    p.cmd("value check.every 10")  # check.js's frames line every 10 frames from here
    for name in ("scripts", "sdk"):  # off: no script runs (the SDK's: the scripts stop with it); on: they run again
        p.mark(f"{name}_off")
        p.cmd(f"set {name} 0")
        p.wait(rf"\b{name} off\b", 10)
        p.frames(2)  # a frame already running when it went off
        p.mark(f"{name}_quiet")
        p.frames(OFF_FRAMES)
        p.mark(f"{name}_on")
        p.cmd(f"set {name} 1")
        p.wait("script check.js: frames", 10)
    p.cmd("value check.every 200")
    p.mark("menu_unfuse")  # the pause menu closed earlier: an unfuse now must not redraw it
    answers["unfuse"] = p.ask("call pouch.destroy_attachment Bow 4")  # an unfused bow: before, it redrew too
    answers["after_unfuse"] = p.ask("read main+0x628828 1 u32")
    p.keepalive()
    p.mark("ds_ramp")
    answers["slope"] = p.ask("dualsense slope 0.2 0.9 0.3 1.0")
    p.wait(RAMP_TOP, 5)
    p.mark("ds_cut")
    p.ask("dualsense slope 0.2 0.9 0.3 1.0")
    p.frames(2)
    answers["off"] = p.ask("dualsense off")
    p.frames(RAMP_FRAMES)  # no step after the cut
    p.mark("ds_c")
    p.cmd("set bow_trigger.on 0")  # the script's switch: the C mod takes it
    p.sync()
    p.ask("dualsense slope 0.2 0.9 0.3 1.0")
    p.wait(RAMP_TOP, 5)
    p.mark("ds_end")
    p.cmd("set bow_trigger.on 1")
    p.sync()
    (p.out / "lowlevel.json").write_text(json.dumps(answers, indent=1) + "\n")


def ramp(text: str) -> list[tuple[float, float]]:
    """The stand-in trigger's effects in text: (lo, hi) each."""
    return [(float(lo), float(hi)) for lo, hi in EFFECT.findall(text)]


def built_up(steps: list[tuple[float, float]]) -> bool:
    """Twelve effects rising to the game's own (0.3, 1.0)."""
    return (
        len(steps) == RAMP_STEPS
        and steps == sorted(steps)
        and steps[0][1] < 0.05  # noqa: PLR2004  smoothstep's first twelfth: 2 %
        and steps[-1] == (0.3, 1.0)
    )


def switch_checks(text: str, sk: dict[str, str]) -> dict[str, bool]:
    """A script's switch, the Scripts and SDK switches, an unfuse with the menu closed, the install's errors."""
    off = between(text, "lowlevel_off", "lowlevel_on")
    went = {n: "[zonai] " + n + " off" in between(text, f"{n}_off", f"{n}_quiet") for n in ("scripts", "sdk")}
    scripts_off, sdk_off = between(text, "scripts_quiet", "scripts_on"), between(text, "sdk_quiet", "sdk_on")
    return {
        "scripts: a script's switch in the panel, off and on": "lowlevel.on: in, on" in sk.get("state", "")
        and "lowlevel: switch false" in off
        and "lowlevel: switch true" in between(text, "lowlevel_on", "scripts_off"),
        "scripts: the Scripts switch stops every script, and back": went["scripts"]
        and "[zonai] mark scripts_on" in text
        and "script check.js: frames" not in scripts_off
        and "lowlevel: switch" not in scripts_off
        and "script check.js: frames" in between(text, "scripts_on", "sdk_off"),
        "scripts: the SDK switched off stops the scripts too": went["sdk"]
        and "[zonai] mark sdk_on" in text
        and "script check.js: frames" not in sdk_off
        and "script check.js: frames" in between(text, "sdk_on", "menu_unfuse"),
        "an unfuse with the pause menu closed (the SDK's destroy): the game goes on": sk.get("unfuse", "").endswith(
            "ok\n"
        )
        and sk.get("after_unfuse", "").endswith("ok\n"),
        "scripts: the install's errors noted again once it is in": bool(re.search(r"note: \d+ script errors?: ", text)),
    }


def lowlevel_checks(text: str, out: Path) -> dict[str, bool]:
    """The ports' building blocks (tests/scripts/lowlevel.ts) and the ports (cart_surf.ts, bow_trigger.ts)."""
    sk: dict[str, str] = json.loads((out / "lowlevel.json").read_text()) if (out / "lowlevel.json").exists() else {}
    seen = LOWLEVEL.search(text)
    timer = re.search(r"lowlevel: timer after (\d+) ms", text)
    patches = sk.get("patches", "")
    return switch_checks(text, sk) | {
        "scripts: an after patch's float registers, as the game then stores them (game.mem, game.offsets)": bool(seen)
        and seen is not None
        and (float(seen[1]), float(seen[2])) == (float(seen[3]), float(seen[4]))
        and float(seen[1]) != 0,
        "scripts: game.mem fault-safe where nothing is mapped": "lowlevel: unmapped read undefined write 0" in text,
        "scripts: game.after on time, game.cancel": bool(timer)
        and timer is not None
        and 250 <= int(timer[1]) <= 400  # noqa: PLR2004
        and "a cancelled timer ran" not in text,
        "scripts: cart_surf.ts' after sites chained with the C mod's": all(
            re.search(rf"patches main\+{site} hook: (?=.*cart_surf/cart_surf)(?=.*scripts/scripts)", patches)
            for site in ("0x2b5054", "0x30195c")
        ),
        "scripts: bow_trigger.ts builds the trigger's effect up in 12 steps": built_up(
            ramp(between(text, "ds_ramp", "ds_cut"))
        ),
        "scripts: the trigger turned off ends the build-up": len(ramp(between(text, "ds_cut", "ds_c"))) < RAMP_STEPS
        and "dualsense: effect off" in between(text, "ds_cut", "ds_c"),
        "the C bow_trigger takes the effect with the script's switch off": built_up(
            ramp(between(text, "ds_c", "ds_end"))
        ),
    }
