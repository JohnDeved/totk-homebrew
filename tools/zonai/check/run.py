"""zn.py check: a scripted session with the libraries, driven by the command and input files, then judged."""

from __future__ import annotations

import json
import re
import shutil
import time
from typing import TYPE_CHECKING

from zonai.check.basic import basic_checks, flight_checks, map_checks
from zonai.check.bow import bow_checks, bow_phase, bow_reload_checks, bow_reload_phase
from zonai.check.play import Play
from zonai.check.reload import (
    flying_reload_checks,
    panel_checks,
    panel_phase,
    reload_checks,
    reload_phase,
    socket_checks,
    socket_phase,
)
from zonai.check.scripts import (
    PORTS,
    lowlevel_checks,
    lowlevel_phase,
    script_checks,
    script_event_checks,
    scripts_phase,
)
from zonai.check.sdk import sdk_checks, sdk_phase
from zonai.check.variants import build_variants
from zonai.common import ROOT, Result, main_binary, run, say
from zonai.game import close, prepare, start_game, wait_for_load

if TYPE_CHECKING:
    from pathlib import Path

# the phases in the order they run; --only picks some (bowreload needs bow's fuse: bow runs too)
PHASES = ("map", "freecam", "bow", "reload", "bowreload", "socket", "sdk", "scripts", "lowlevel", "panel", "map2")
QUICK = ("map", "freecam", "bow")  # without --reload-test or --only
NEEDS = {"bowreload": "bow"}
VARIANTS = {"reload", "sdk"}  # the phases that load the test libraries (built before the game starts)

WORLD_LIMIT_S = 180  # the world in after the load started, at most
WORLD_SETTLE_S = 4  # then this long before the first input (the load's fade)


def phases_for(only: str | None) -> list[str]:
    """The phases to run, in order: only's (with what they need; "all": every one), else the quick ones."""
    if only == "all":
        return list(PHASES)
    if only:
        wanted = {w.strip() for w in only.split(",") if w.strip()}
        unknown = wanted - set(PHASES)
        if unknown:
            say(f"no phase {', '.join(sorted(unknown))} (phases: {', '.join(PHASES)})", 1)
        wanted |= {NEEDS[w] for w in wanted if w in NEEDS}
        return [p for p in PHASES if p in wanted]
    return list(QUICK)


def wait_for_world(p: Play) -> bool:
    """The world in: the player somewhere (the socket's player.pos), then the load's fade."""
    end = time.time() + WORLD_LIMIT_S
    while time.time() < end:
        pos = re.search(r"^out = (-?[\d.]+) (-?[\d.]+) (-?[\d.]+)$", p.ask("call player.pos"), re.MULTILINE)
        if pos and any(float(v) for v in pos.groups()):
            time.sleep(WORLD_SETTLE_S)
            return True
        time.sleep(1)
    return False


def map_phase(p: Play, name: str) -> None:
    """The map opened (its button prompts drawn), a screenshot, the map closed."""
    p.key("key 48 150", 2.5)
    p.shot(name)
    p.key("key 48 150", 2)


def freecam_phase(p: Play) -> None:
    """The free camera flown (its library reloaded while it flies), then let go."""
    p.mark("flight")
    p.cmd("freecam")
    p.wait("freecam: driving the gameplay camera", 10)
    p.key("down 13")
    p.key("down 49", 3)
    p.cmd(f"reload! {p.out / 'mods/freecam.dylib'}")  # one library, while it flies
    p.sync()
    p.key("down 13")
    p.key("down 49", 3)
    p.key("up 13")
    p.key("up 49", 0.5)
    p.cmd("freecam")
    p.wait("freecam: off at", 10)
    p.mark("landed")


def drive(p: Play, phases: list[str], var: Path) -> None:
    """Each phase in order, timed."""
    steps = {
        "map": lambda: map_phase(p, "map.png"),
        "freecam": lambda: freecam_phase(p),
        "bow": lambda: bow_phase(p),
        "reload": lambda: reload_phase(p, var),
        "bowreload": lambda: bow_reload_phase(p),
        "socket": lambda: socket_phase(p),
        "sdk": lambda: sdk_phase(p, var),
        "scripts": lambda: scripts_phase(p),
        "lowlevel": lambda: lowlevel_phase(p),
        "panel": lambda: panel_phase(p),
        "map2": lambda: map_phase(p, "map2.png"),
    }
    for name in phases:
        p.keepalive()
        t0 = time.time()
        steps[name]()
        p.timings[name] = round(time.time() - t0, 1)


def judge(text: str, out: Path, phases: list[str]) -> dict[str, bool]:
    """The checks of the phases that ran."""
    by_phase = {
        "map": lambda: map_checks(text, out),
        "freecam": lambda: flight_checks(text) | flying_reload_checks(text),
        "bow": lambda: bow_checks(text, out),
        "reload": lambda: reload_checks(text, out),
        "bowreload": lambda: bow_reload_checks(text),
        "socket": lambda: socket_checks(out),
        "sdk": lambda: sdk_checks(text, out) | script_event_checks(text),
        "scripts": lambda: script_checks(text),
        "lowlevel": lambda: lowlevel_checks(text, out),
        "panel": lambda: panel_checks(text),
        "map2": lambda: {"map screenshot after the other phases": (out / "map2.png").is_file()},
    }
    checks: dict[str, bool] = {}
    for name in phases:
        checks |= by_phase[name]()
    return checks


def check(
    app: Path,
    out: Path,
    build: Path = ROOT / "build",
    prompts: str | None = None,
    controls: str | None = None,
    *,
    only: str | None = None,
    full: bool = False,
) -> Result:
    """A scripted session with the libraries and some phases: its checks, in out/result.json.

    only: the phases, comma-separated ("all": every one; None: map, freecam, bow). full: the game as the player runs it
    (1080p, uncapped); else small and at 30 fps, which is all the checks need.
    """
    out = out.resolve()
    phases = phases_for(only)
    prepare(app, out, build, prompts, controls)
    var = build_variants(out) if VARIANTS & set(phases) else out / "variants"  # before the game: its time is dear
    enums_ok = run(ROOT / "tools/gen/enums.py", "check", "--main", main_binary(app)).returncode == 0
    scripts = out / "settings/zonai/scripts"  # the check's scripts and modules (tests/scripts)
    shutil.copytree(ROOT / "tests/scripts", scripts, dirs_exist_ok=True)
    for port in PORTS:  # the C mods ported to scripts, beside them
        shutil.copy2(ROOT / "examples/scripts" / port, scripts / port)
    log = out / "game.log"
    p = Play(out)
    t0 = time.time()
    world = False
    with log.open("w") as game_log:
        proc = start_game(app, out, game_log, light=not full)
        loaded = wait_for_load(proc, log)
        p.timings["load"] = round(time.time() - t0, 1)
        try:
            world = loaded and wait_for_world(p)
            p.timings["world"] = round(time.time() - t0, 1)
            if world:
                drive(p, phases, var)
        finally:
            close(proc, out)
    p.timings["total"] = round(time.time() - t0, 1)
    text = log.read_text(encoding="utf-8", errors="replace")
    checks = basic_checks(text, out, loaded=loaded) | {"the world in (the player found)": world}
    checks["enums: game_enums.h and game.h's offsets are the game's"] = enums_ok
    checks |= judge(text, out, phases)
    result: Result = {
        "app": str(app),
        "passed": all(checks.values()),
        "checks": checks,
        "phases": phases,
        "seconds": p.timings,
        "waits_ran_out": p.timeouts,
    }
    (out / "result.json").write_text(json.dumps(result, indent=1) + "\n")
    return result
