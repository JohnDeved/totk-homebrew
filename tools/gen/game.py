#!/usr/bin/env python3.14
"""The game's own lists, refreshed: tools/gen/game.py [--app <app>] (make game-data; Python 3.14).

Into data/game (kept in git; the references and typings are made from it, make docs):
  nodes.txt      the script nodes (tools/gen/nodes.py, from the app's main)
  enums.txt      the named enums and game data enums (tools/gen/enums.py data)
  actors.txt, items.txt, messages.txt, locations.txt   the romfs' catalogs (tools/gen/catalogs.py)
  gamedata.txt   game data's schema with its names (tools/gen/gdschema.py; after the catalogs: their names help)
The app: a copy of the game app (its main); the romfs is the one tools/re/romfs.py reads.
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
GEN = ROOT / "tools/gen"
OUT = ROOT / "data/game"
APP = Path.home() / "Developer/TOTK-next/Tears of the Kingdom.app"


def main_binary(app: Path) -> Path:
    """The app's game code (main.patched.bin)."""
    root = app / "Contents/Resources/totk/rewritten"
    version = next(p.name for p in sorted(root.iterdir()) if p.is_dir())
    return root / version / "main.patched.bin"


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--app", type=Path, default=APP)
    a = ap.parse_args()
    main_bin = main_binary(a.app)
    steps: list[list[str | Path]] = [
        [GEN / "nodes.py", "--main", main_bin, "-o", OUT / "nodes.txt"],
        [GEN / "enums.py", "data", "-o", OUT / "enums.txt", "--main", main_bin],
        [GEN / "catalogs.py", OUT],
        [GEN / "gdschema.py", "-o", OUT / "gamedata.txt", "--main", main_bin],
    ]
    for step in steps:
        if subprocess.run([sys.executable, *map(str, step)], check=False).returncode:
            sys.exit(f"{Path(step[0]).name} failed")


if __name__ == "__main__":
    main()
