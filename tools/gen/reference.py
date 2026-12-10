#!/usr/bin/env python3
"""The reference pages made from the sources, kept in docs/ (make docs; make lint checks they are current).

  docs/c/host-api.md         include/zonai/zonai.h: the host table, the types, the helpers
  docs/c/game-objects.md     include/zonai/game.h: the game's objects by name, the readers
  docs/sdk/natives.md        include/zonai/natives.def (docs.py's natives_md)
  docs/sdk/events.md         include/zonai/events.def
  docs/reference/places.md   data/names.txt
  docs/reference/socket.md   the command tables (src/loader/commands.m, src/loader/dev/socket.m)
  src/scripts/game_offsets.inc  game.h's names for scripts (game.offsets)
  src/scripts/zonai_inputs.inc  zonai.h's buttons and keys for scripts (game.buttons, game.keys)

tools/gen/reference.py [--check]: --check writes nothing; it fails when a page is not current, a switch (ZN_MOD) is not
in docs/using.md, a folder's README.md does not name one of its files, or a relative link in the docs leads nowhere.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gamedocs

import docs

ROOT = Path(__file__).resolve().parents[2]
MADE = "<!-- Made by tools/gen/reference.py from {src}: edit that, then make docs. -->\n"
READMES = [
    "src/loader",
    "src/sdk",
    "src/scripts",
    "src/hook",
    "src/lib",
    "mods",
    "tools",
    "include/zonai",
    "tests",
    "data",
    "data/game",
    "examples/scripts",
]
MOD_SOURCES = ("mods/*.c", "src/sdk/*.c", "src/scripts/*.m")
COMMENT = re.compile(r"/\*(.*?)\*/", re.DOTALL)
# the helpers' own parts, not for the mods: ZN_PLACES' and ZN_LOCKED's pieces, zn_sites' one site
INTERNAL = re.compile(r"ZN_PLACE_(AT|FN|NAME|SET|ONE)_[XF]\b|zn_(lock|unlock|unlocked|site|place_fn|resolve)\(\)")


def text(rel: str) -> str:
    """A file of the repository."""
    return (ROOT / rel).read_text(encoding="utf-8")


def squash(s: str) -> str:
    """A comment or a declaration on one line."""
    return re.sub(r"\s+", " ", s).strip()


def cell(s: str) -> str:
    """Text for a table cell."""
    return squash(s).replace("|", "\\|")


def items(src: str) -> list[tuple[str, str]]:
    """A header's top-level items: (the comment just above it or after it on its line, the item's code)."""
    out: list[tuple[str, str]] = []
    pending = ""
    lines = src.splitlines()
    i = 0
    while i < len(lines):
        line = lines[i]
        if not line.strip():
            pending = ""
            i += 1
            continue
        if line.lstrip().startswith("/*"):
            block = [line]
            while "*/" not in block[-1]:
                i += 1
                block.append(lines[i])
            pending = squash(" ".join(block))[2:-2].strip()
            i += 1
            continue
        block = [line]
        depth = line.count("{") - line.count("}")
        cont = line.rstrip().endswith("\\")
        while i + 1 < len(lines) and (depth > 0 or cont or not re.search(r"[;}]\s*(/\*.*\*/)?\s*$", block[-1])):
            if line.startswith("#") and not cont:
                break
            i += 1
            block.append(lines[i])
            depth += lines[i].count("{") - lines[i].count("}")
            cont = lines[i].rstrip().endswith("\\")
        code = "\n".join(block)
        trailing = COMMENT.findall(block[-1].split(";")[-1] if ";" in block[-1] else "")
        out.append((pending or squash(" ".join(trailing)), code))
        pending = ""
        i += 1
    return out


def members(src: str, struct: str) -> list[tuple[str, str, str]]:
    """A struct's members: (name, declaration, what it is)."""
    body = src[src.index(f"typedef struct {struct} {{") : src.index(f"}} {struct};")]
    body = body[body.index("{") + 1 :]
    out = []
    pending = ""
    decl: list[str] = []
    for line in body.splitlines():
        s = line.strip()
        if not s:
            continue
        if not decl and s.startswith("/*"):
            pending = s
            continue
        if not decl and pending and not pending.endswith("*/"):
            pending += " " + s
            continue
        decl.append(s)
        joined = " ".join(decl)
        code = COMMENT.sub("", joined)
        if code.count("(") == code.count(")") and code.rstrip().endswith(";"):
            what = squash(" ".join(COMMENT.findall(joined))) or squash(pending)[2:-2]
            m = re.search(r"\(\s*\*\s*(\w+)\s*\)", code) or re.search(r"(\w+)\s*(\[[^\]]*\])?\s*;\s*$", code)
            out.append((m.group(1) if m else "?", squash(code).replace("( ", "(").replace(" )", ")"), what.strip()))
            decl, pending = [], ""
    return out


def host_api_md() -> str:
    """docs/c/host-api.md."""
    src = text("include/zonai/zonai.h")
    rows = [
        "# The host API (`<zonai/zonai.h>`)",
        "",
        MADE.format(src="include/zonai/zonai.h"),
        "Every mod library gets the loader's table, `ZNHost`, in its install (`ZN_MOD`'s `h`, and `zn_host` for",
        "the helpers). The table is only ever appended to: `ZN_HAS(h, member)` tells whether the running loader has",
        "a call.",
        "How to use them: [getting started](getting-started.md), [patching](patching.md), [services](services.md).",
        "",
        "## ZNHost",
        "",
        "| Member | Declaration | What it does |",
        "| --- | --- | --- |",
    ]
    rows += [f"| `{n}` | `{cell(d)}` | {cell(w)} |" for n, d, w in members(src, "ZNHost")]
    rows += ["", "## Types, registration and helpers", ""]
    for what, code in items(src):
        name = item_name(code)
        if not name or name == "ZNHost" or code.startswith(("#pragma", "#include")) or INTERNAL.match(name):
            continue
        rows += [f"### `{name}`", "", what or "", "", "```c", signature(code), "```", ""]
    return "\n".join(rows).rstrip() + "\n"


def item_name(code: str) -> str:
    """What an item declares: a macro, a function, a type, or an enum's first constant."""
    c = COMMENT.sub("", code).strip()
    m = re.match(r"#define\s+(\w+(?:\([^)]*\))?)", c)
    if m:
        return m.group(1)
    m = re.search(r"\}\s*(\w+)\s*;\s*$", c)
    if m:
        return m.group(1)
    if c.startswith("enum"):
        first = re.search(r"\{\s*(\w+)", c)
        return f"enum {{{first.group(1)}, ...}}" if first else "enum"
    m = re.match(r"(?:static\s+inline\s+)?[\w\s\*]*?(\w+)\s*\(", c)
    if m and not c.startswith("typedef"):
        return m.group(1) + "()"
    m = re.match(r"typedef\s.*?\(\s*\*\s*(\w+)\s*\)", c) or re.match(r"extern\s.*?(\w+)\s*;", c)
    return m.group(1) if m else ""


def signature(code: str) -> str:
    """An item as shown: a function's first line, everything else whole (no NOLINT notes)."""
    c = re.sub(r"\s*/\*\s*NOLINT[^*]*\*/", "", code)
    c = re.sub(r"\s*//\s*NOLINT.*", "", c)
    if re.match(r"static\s+inline", c):
        return c[: c.index("{")].strip() + ";"
    return c.rstrip()


def game_objects_md() -> str:
    """docs/c/game-objects.md."""
    src = text("include/zonai/game.h")
    head = COMMENT.search(src)
    rows = [
        "# The game's objects (`<zonai/game.h>`)",
        "",
        MADE.format(src="include/zonai/game.h"),
        squash(head.group(1)) if head else "",
        "",
    ]
    for block in re.split(r"\n(?=/\* ---- )", src[head.end() if head else 0 :]):
        title = re.match(r"/\* ---- (.*?) ---- \*/", block)
        if not title:
            continue
        rows += [f"## {title.group(1)[0].upper()}{title.group(1)[1:]}", ""]
        for what, code in items(block[title.end() :]):
            if what:
                rows += [what, ""]
            rows += ["```c", signature(code), "```", ""]
    return "\n".join(rows).rstrip() + "\n"


def events_md() -> str:
    """docs/sdk/events.md."""
    rows = [
        "# Events",
        "",
        MADE.format(src="include/zonai/events.def"),
        "The SDK (`sdk.dylib`) sends these. A C mod takes one with `h->on_event(name, fn)` (`fn(name, data, size)`), a",
        'script with `game.on(name, fn)` (also `"frame"`, each frame). A handler runs on the thread named: keep it',
        "short, and hand game calls to the game's main thread (`game.later`, `h->on_game_thread`) when it is another.",
        "",
        "| Event | When | Thread | Data (C) | Script handler |",
        "| --- | --- | --- | --- | --- |",
    ]
    rows += [f"| `{n}` | {cell(w)} | {cell(t)} | {cell(c)} | `{cell(ts)}` |" for n, c, ts, t, w in docs.events()]
    return "\n".join(rows) + "\n"


def places_md() -> str:
    """docs/reference/places.md."""
    rows = [
        "# Places in the game's main",
        "",
        MADE.format(src="data/names.txt"),
        'The names mods use for places in the game\'s code (`h->sym(name)`, `ZN_PLACES`, `ZN_HOOK("name", fn)`, a',
        "script's `game.patch.prefix(\"name\", fn)`), each checked against the game's word there when the loader",
        "reads it. A new one: `tools/zn name main+0x... <name> [what]`; how they are found:",
        "[the RE workflow](../re/workflow.md).",
        "",
    ]
    for line in text("data/names.txt").splitlines():
        if line.startswith("# ") and not line.startswith("# Names"):
            if rows[-1].startswith("|"):
                rows.append("")
            rows += [f"## {line[2:]}", "", "| Offset | Name | What |", "| --- | --- | --- |"]
        m = re.match(r"(main\+0x[0-9a-f]+)\s+(\w+)\s*(?:#\s*(.*))?$", line)
        if m:
            rows.append(f"| `{m[1]}` | `{m[2]}` | {cell(m[3] or '')} |")
    return "\n".join(rows) + "\n"


TABLE_ROW = re.compile(r'\{\s*"([^"]+)",\s*(?:\d+,\s*)?\w+,\s*"((?:[^"\\]|\\.)*)",\s*"((?:[^"\\]|\\.)*)",?\s*\}')


def socket_md() -> str:
    """docs/reference/socket.md."""
    rows = [
        "# The developer socket",
        "",
        MADE.format(src="src/loader/commands.m and src/loader/dev/socket.m"),
        "`tools/zn <command> ...` sends one line to the loader's socket (`<data>/zonai/dev.sock`; `ZONAI_SOCK` for a",
        "session's) and prints the answer; `tools/zn help [command]` asks the game itself. The same commands work in",
        "the command file (`<data>/zonai/commands.txt`, a line each). An expression: numbers, `main`, an upstream",
        "export, `sw:<switch>`, `value:<key>`, `+` / `-`, `[x]` (the 8 bytes at x). tools/zn's own commands (the",
        "game's main without the game: `dis --static`, `strings`, `xref --static`, `callers`, `func`, `decomp`,",
        "`name`, `romfs`): [the RE tools](../re/tools.md).",
        "",
        "## The loader's commands (on its command thread)",
        "",
        "| Command | Words | What it does |",
        "| --- | --- | --- |",
    ]
    rows += [
        f"| `{v}` | `{cell(u)}` | {cell(w)} |" if u else f"| `{v}` | | {cell(w)} |"
        for v, u, w in TABLE_ROW.findall(text("src/loader/commands.m"))
    ]
    rows += [
        "",
        "## The socket's tools (on the socket's thread)",
        "",
        "| Command | Words | What it does |",
        "| --- | --- | --- |",
    ]
    rows += [
        f"| `{v}` | `{cell(u)}` | {cell(w)} |" if u else f"| `{v}` | | {cell(w)} |"
        for v, u, w in TABLE_ROW.findall(text("src/loader/dev/socket.m"))
    ]
    rows += [
        "",
        "## A library's own",
        "",
        "A library answers the words it registers (`h->on_request(word, fn)`); the SDK's: `call <area.name> [args]`,",
        "`natives`, `node <Name> [Param=value ...]`, `nodes <regex>`, `enums [<start> | <Name>]`, `events`",
        "([natives](../sdk/natives.md), [events](../sdk/events.md)).",
    ]
    return "\n".join(rows) + "\n"


def typings() -> dict[str, str]:
    """The scripts' typings from data/game and the API's sources: types/game.d.ts (the install copies it)."""
    if not docs.NODES.is_file():
        return {}
    return {"types/game.d.ts": docs.dts(docs.NODES, docs.ENUMS, docs.GAMEDATA)}


def pages() -> dict[str, str]:
    """Every page this makes, by its path in the repository."""
    return (
        {
            "docs/c/host-api.md": host_api_md(),
            "docs/c/game-objects.md": game_objects_md(),
            "docs/sdk/natives.md": docs.natives_md() + "\n",
            "docs/sdk/events.md": events_md(),
            "docs/reference/places.md": places_md(),
            "docs/reference/socket.md": socket_md(),
            "src/scripts/game_offsets.inc": docs.offsets_inc(),
            "src/scripts/zonai_inputs.inc": docs.inputs_inc(),
            "examples/scripts/lib/food.ts": docs.food_ts(),
        }
        | gamedocs.pages()
        | typings()
    )


def mod_keys() -> list[str]:
    """Every switch the libraries register (their ZN_MOD keys)."""
    keys = []
    for pattern in MOD_SOURCES:
        for f in sorted(ROOT.glob(pattern)):
            keys += re.findall(r'^ZN_MOD\(\s*\w+,\s*\d+,\s*"(\w+)"', f.read_text(encoding="utf-8"), re.MULTILINE)
    return keys


def readme_misses(folder: str) -> list[str]:
    """The files under a folder its README.md does not name (a subfolder with a README of its own aside)."""
    base = ROOT / folder
    readme = (base / "README.md").read_text(encoding="utf-8") if (base / "README.md").is_file() else ""
    own = [p for p in base.rglob("README.md") if p.parent != base]
    out = []
    for f in sorted(base.rglob("*")):
        if not f.is_file() or f.name == "README.md" or f.name.startswith(".") or "__pycache__" in f.parts:
            continue
        if any(o.parent in f.parents for o in own):
            continue
        if f.name not in readme and f.relative_to(base).as_posix() not in readme:
            out.append(f"{folder}/README.md does not name {f.relative_to(ROOT)}")
    return out


def broken_links() -> list[str]:
    """Relative links in the docs and READMEs that lead nowhere."""
    out = []
    files = [ROOT / "README.md", *sorted((ROOT / "docs").rglob("*.md")), *(ROOT / r / "README.md" for r in READMES)]
    for md in files:
        if not md.is_file():
            continue
        for target in re.findall(r"\]\(([^)\s]+)\)", md.read_text(encoding="utf-8")):
            path = target.split("#")[0]
            if not path or re.match(r"[a-z]+:", path):
                continue
            if not (md.parent / path).exists():
                out.append(f"{md.relative_to(ROOT)}: {target} leads nowhere")
    return out


def check() -> list[str]:
    """What is not as it should be."""
    errors = [f"{p} is not current: make docs" for p, t in pages().items() if not (ROOT / p).is_file() or text(p) != t]
    using = (ROOT / "docs/using.md").read_text(encoding="utf-8") if (ROOT / "docs/using.md").is_file() else ""
    errors += [f"docs/using.md does not name the switch {k}" for k in mod_keys() if f"`{k}`" not in using]
    for folder in READMES:
        errors += readme_misses(folder)
    return errors + broken_links()


def main() -> None:
    """The command line."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--check", action="store_true", help="write nothing; fail when the docs are not current")
    a = ap.parse_args()
    if a.check:
        errors = check()
        for e in errors:
            print(e)
        sys.exit(1 if errors else 0)
    for path, page in pages().items():
        (ROOT / path).parent.mkdir(parents=True, exist_ok=True)
        (ROOT / path).write_text(page, encoding="utf-8")
    print(f"{', '.join(pages())}")


if __name__ == "__main__":
    main()
