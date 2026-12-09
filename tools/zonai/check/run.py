"""zn.py check: a scripted session with the libraries, driven by the command and input files, then judged."""

from __future__ import annotations

import json
import shutil
import time
from typing import TYPE_CHECKING

from zonai.check.basic import basic_checks
from zonai.check.bow import bow_checks, bow_phase, bow_reload_checks
from zonai.check.reload import reload_checks, reload_more
from zonai.check.scripts import PORTS, lowlevel_checks, script_checks
from zonai.check.sdk import sdk_checks
from zonai.common import ROOT, Result, main_binary, run
from zonai.game import close, prepare, send, start_game, wait_for_load

if TYPE_CHECKING:
    from pathlib import Path


def drive(out: Path, *, reload_test: bool) -> None:
    """The map's prompts, the free camera flying (reloaded while it flies), then the reload tests."""
    inp, cmds = out / "input.txt", out / "commands.txt"
    time.sleep(45)
    send(inp, "key 48 150", 4)
    send(inp, f"shot {out / 'map.png'}", 3)
    send(inp, "key 48 150", 4)
    send(cmds, "freecam", 1.5)
    send(inp, "down 13")
    send(inp, "down 49", 4)
    if reload_test:
        send(cmds, f"reload! {out / 'mods/freecam.dylib'}", 3)  # one library, while it flies
    send(inp, "down 13")
    send(inp, "down 49", 4)
    send(inp, "up 13")
    send(inp, "up 49", 1)
    send(cmds, "freecam", 8)
    bow_phase(out, cmds)
    if reload_test:
        reload_more(out, cmds)
        send(inp, "key 48 150", 4)
        send(inp, f"shot {out / 'map2.png'}", 3)
        send(inp, "key 48 150", 4)


def check(
    app: Path,
    out: Path,
    build: Path = ROOT / "build",
    prompts: str | None = None,
    controls: str | None = None,
    *,
    reload_test: bool = False,
) -> Result:
    """A scripted session with the libraries (and the reload tests): its checks, also in out/result.json."""
    out = out.resolve()
    prepare(app, out, build, prompts, controls)
    enums_ok = run(ROOT / "tools/gen/enums.py", "check", "--main", main_binary(app)).returncode == 0
    scripts = out / "settings/zonai/scripts"  # the check's scripts and modules (tests/scripts)
    shutil.copytree(ROOT / "tests/scripts", scripts, dirs_exist_ok=True)
    for port in PORTS:  # the C mods ported to scripts, beside them
        shutil.copy2(ROOT / "examples/scripts" / port, scripts / port)
    log = out / "game.log"
    with log.open("w") as game_log:
        proc = start_game(app, out, game_log)
        loaded = wait_for_load(proc, log)
        try:
            if loaded:
                drive(out, reload_test=reload_test)
        finally:
            close(proc, out)
    text = log.read_text(encoding="utf-8", errors="replace")
    checks = basic_checks(text, out, loaded=loaded) | bow_checks(text, out)
    checks["enums: game_enums.h and game.h's offsets are the game's"] = enums_ok
    if reload_test:
        checks.update(reload_checks(text, out) | bow_reload_checks(text) | sdk_checks(text, out) | script_checks(text))
        checks.update(lowlevel_checks(text, out))
    result: Result = {"app": str(app), "passed": all(checks.values()), "checks": checks}
    (out / "result.json").write_text(json.dumps(result, indent=1) + "\n")
    return result
