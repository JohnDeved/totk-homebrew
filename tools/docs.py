#!/usr/bin/env python3
"""The SDK's reference, generated: build/docs/natives.md (src/sdk/natives.def) and build/docs/nodes.md (a nodes.txt).

tools/docs.py [--nodes <nodes.txt>]  (default: the installed one, <data>/homebrew/nodes.txt; make docs)
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NODES = Path.home() / "Library/Application Support/MacNativeGames/TOTK/homebrew/nodes.txt"
NATIVE = re.compile(
    r'NATIVE\((\w+), (\w+), ([^,]+), \(([^)]*)\), "([^"]*)",\s*((?:"(?:[^"\\]|\\.)*"\s*)+)\)', re.DOTALL
)
LETTERS = {
    "i": "int",
    "f": "float",
    "s": "string",
    "p": "actor (a pointer; the socket and JavaScript take `player`)",
    "I": "int out",
    "F": "float out",
    "V": "float[3] out",
    "S": "char[64] out",
    "L": "char[256] out",
    "T": "char[4096] out",
    "v": "nothing",
}


def natives_md() -> str:
    """Every native: its C signature, its call from the socket and JavaScript, its description."""
    text = (ROOT / "src/sdk/natives.def").read_text(encoding="utf-8")
    rows = [
        "# The SDK's natives",
        "",
        "From `src/sdk/natives.def` (C: `sdk->area_name(...)`; socket: `tools/hb call",
        "area.name ...`; JavaScript: `game.area.name(...)`).",
        "",
    ]
    for area, name, ret, params, sig, doc in NATIVE.findall(text):
        description = "".join(re.findall(r'"((?:[^"\\]|\\.)*)"', doc)).replace('\\"', '"')
        arguments = ", ".join(LETTERS.get(c, c) for c in sig.split(":", 1)[1]) or "none"
        rows += [
            f"## {area}.{name}",
            "",
            f"`{ret.strip()} {area}_{name}({params})`: {description}.",
            "",
            f"Arguments: {arguments}; returns {LETTERS.get(sig[0], sig[0])}.",
            "",
        ]
    return "\n".join(rows)


def nodes_md(nodes: Path) -> str:
    """Every node class with its kind, flags and parameters (tools/nodes.py's output)."""
    rows = [
        "# The game's script nodes",
        "",
        f"From `{nodes.name}` (tools/nodes.py). Run one: `tools/hb node <Name>",
        "Param=value ...`; JavaScript: `game.node(name, {...})`; C: `sdk->node_run(...)`.",
        "",
    ]
    for line in nodes.read_text(encoding="utf-8").splitlines():
        f = line.split()
        if f and f[0] == "N" and len(f) >= 7:  # noqa: PLR2004 (N name kind vtable run context plain)
            flags = [w for w, on in (("reads its owner", f[5] == "1"), ("member objects", f[6] == "0")) if on]
            rows += ["", f"## {f[1]}", "", f"{f[2]}{': ' + ', '.join(flags) if flags else ''}.", ""]
        elif f and f[0] == "P" and len(f) >= 5:  # noqa: PLR2004 (P name type dir offset [default])
            default = f" = `{f[5]}`" if len(f) > 5 else ""  # noqa: PLR2004
            rows.append(f"- `{f[1]}` {f[2]} {f[3]}{default}")
    return "\n".join(rows) + "\n"


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--nodes", type=Path, default=NODES)
    a = ap.parse_args()
    out = ROOT / "build/docs"
    out.mkdir(parents=True, exist_ok=True)
    (out / "natives.md").write_text(natives_md() + "\n", encoding="utf-8")
    written = ["natives.md"]
    if a.nodes.is_file():
        (out / "nodes.md").write_text(nodes_md(a.nodes), encoding="utf-8")
        written.append("nodes.md")
    print(f"{', '.join(written)} -> {out}")


if __name__ == "__main__":
    main()
