"""zn.py new: a mod (mods/<name>.c) or a script (<data>/zonai/scripts/<name>.ts) from a template that works as is."""

from __future__ import annotations

import re
from pathlib import Path

from zonai.common import DATA, ROOT, say

TEMPLATES = Path(__file__).resolve().parent / "templates"


def new(kind: str, name: str, scripts: Path | None = None) -> Path:
    """The new file's path, written from templates/<kind>; refused for a name taken or not a C identifier."""
    if not re.fullmatch(r"[a-z][a-z0-9_]{0,30}", name):
        say(f"{name}: a name is lower case letters, digits and _ (a C identifier, 31 at most)", 1)
    if kind == "mod":
        dest = ROOT / "mods" / f"{name}.c"
        template = TEMPLATES / "mod.c"
    else:
        dest = (scripts or DATA / "zonai/scripts") / f"{name}.ts"
        template = TEMPLATES / "script.ts"
    if dest.exists() or (kind == "script" and dest.with_suffix(".js").exists()):
        say(f"{dest}: there is one already", 1)
    title = name.replace("_", " ").capitalize()
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(template.read_text().replace("{{name}}", name).replace("{{title}}", title))
    next_step = "make && make reload (the game running)" if kind == "mod" else "the game runs it now (save it to rerun)"
    say(f"{dest}: written; {next_step}")
    return dest
