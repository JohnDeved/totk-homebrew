"""zn.py's commands and options."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import zonai
from zonai.bench import bench, bench_one
from zonai.check.run import check
from zonai.common import APP, BACKUPS, ROOT, RUNS, game_running, say
from zonai.game import session
from zonai.install import install
from zonai.new import new
from zonai.update import update


def parser() -> argparse.ArgumentParser:
    """The commands and their options."""
    ap = argparse.ArgumentParser(description=zonai.__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("install")
    p.add_argument("--app", type=Path, default=APP)
    p.add_argument("--remove", action="store_true")
    for name in ("check", "session"):  # a game on a test copy
        p = sub.add_parser(name)
        p.add_argument("--app", type=Path, required=True)
        p.add_argument("--out", type=Path, required=True)
        p.add_argument("--build", type=Path, default=ROOT / "build")
        if name == "session":
            p.add_argument("--mods", help='only these libraries, comma-separated ("": none)')
        if name == "check":
            p.add_argument("--prompts")
            p.add_argument("--controls")
            p.add_argument("--reload-test", action="store_true")
    p = sub.add_parser("update")
    p.add_argument("--app", type=Path, default=APP)
    p.add_argument("--bench", action="store_true")
    p.add_argument("--force", action="store_true")
    p.add_argument("--no-install", action="store_true")
    p.add_argument("--backups", type=Path, default=BACKUPS)
    p = sub.add_parser("new")
    p.add_argument("kind", choices=("mod", "script"))
    p.add_argument("name")
    p.add_argument("--scripts", type=Path, help="the scripts' folder (default: <data>/zonai/scripts)")
    p = sub.add_parser("bench")
    p.add_argument("--a", type=Path, required=True)
    p.add_argument("--b", type=Path, required=True)
    p.add_argument("--out", type=Path, default=RUNS / "bench")
    p.add_argument("--a-env", action="append", default=[])
    p.add_argument("--b-env", action="append", default=[])
    return ap


def main() -> None:
    """The command line (and the benchmark's child process)."""
    if sys.argv[1:2] == ["_bench_one"]:
        app, out, upstream = sys.argv[2:5]
        bench_one(app, out, upstream, sys.argv[5:])
        sys.exit(0)
    a = parser().parse_args()
    if a.cmd == "new":
        new(a.kind, a.name, a.scripts)
        return
    if a.cmd != "bench" and game_running():
        say("a game is running: close it first", 1)
    if a.cmd == "install":
        install(a.app, remove=a.remove)
    elif a.cmd == "check":
        r = check(a.app, a.out, a.build, a.prompts, a.controls, reload_test=a.reload_test)
        for k, v in r["checks"].items():
            print(f"{'ok  ' if v else 'FAIL'} {k}")
        say("passed" if r["passed"] else "FAILED", 0 if r["passed"] else 1)
    elif a.cmd == "session":
        session(a.app, a.out, a.build, a.mods)
    elif a.cmd == "update":
        update(a.app, a.backups, bench_too=a.bench, force=a.force, no_install=a.no_install)
    else:
        sys.exit(0 if bench(a.a, a.b, a.out, a.a_env, a.b_env) else 1)
