"""The references made from the game's own lists (data/game; tools/gen/game.py refreshes them), for reference.py.

docs/reference/nodes/     every script node by family: how to call it, whether it runs, each parameter
docs/reference/gamedata/  game data's schema: the structs and their fields, the values by kind
docs/reference/enums.md   the named enums (the game's, the nodes')
docs/reference/actors.md, items.md, locations.md, messages/   the romfs' catalogs
"""

from __future__ import annotations

import functools
import re
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path

from murmur import murmur3

ROOT = Path(__file__).resolve().parents[2]
GAME = ROOT / "data/game"
SPLIT = re.compile(r"[A-Z]+(?=[A-Z][a-z])|[A-Z]?[a-z0-9]+|[A-Z]+|[0-9]+")
KIND = re.compile(r"^(Seq)?(Query|OneShot|Execute)")  # an older nodes.txt's (no call column): the call from the name
FAMILY_PAGE = 30  # a family with this many nodes has a page of its own; the rest go by their first letter
MADE = "<!-- Made by tools/gen/reference.py from data/game ({src}): make docs. Not edited by hand. -->\n"
NAMESPACE = {"Query": "query", "OneShot": "oneshot", "Execute": "execute", "Trigger": "trigger", "Hold": "hold"}
WORKERS = {"Trigger", "Hold", "Operate"}  # no run of their own: their base slots run their work (nodes.c's modes)


@dataclass
class Param:
    """A node's parameter."""

    name: str
    type: str
    dir: str
    default: str = ""
    enum: str = ""


@dataclass
class Node:
    """A node class as nodes.txt has it."""

    name: str
    kind: str
    run: int
    context: bool
    plain: bool
    frames_slots: bool
    listens: bool
    deep: bool
    path: str = ""  # its call as nodes.txt has it (query.GetPlayerPos), "" for an older one
    params: list[Param] = field(default_factory=list)

    @property
    def seq(self) -> bool:
        """A sequence node (seq.*)."""
        return self.path.startswith("seq.") if self.path else self.name.startswith("Seq")

    @property
    def namespace(self) -> str:
        """Its call without its short name: query, seq.oneshot, trigger, hold."""
        if self.path:
            return self.path.rsplit(".", 1)[0]
        return f"{'seq.' if self.seq else ''}{NAMESPACE.get(self.kind, '-')}"

    @property
    def short(self) -> str:
        """Its name without Seq and its kind: game.query.<short>."""
        return self.path.rsplit(".", 1)[-1] if self.path else KIND.sub("", self.name)

    @property
    def family(self) -> str:
        """Its family: Seq, a worker's kind (Trigger, Hold, Operate), or the first word after its kind."""
        if self.seq or self.kind in WORKERS:
            return "Seq" if self.seq else self.kind
        words = SPLIT.findall(self.short)
        return words[0] if words else "Other"

    @property
    def call(self) -> str:
        """How a script calls it."""
        return f"game.{self.namespace}.{self.short}"

    @property
    def typed(self) -> bool:
        """Every parameter's type and direction known (as the SDK's invoker requires)."""
        return all(not p.type.startswith("?") and p.dir != "?" for p in self.params)

    def refusal(self) -> str:
        """Why the SDK's invoker refuses it, "" when it runs: src/sdk/nodes.c's own rules, in its order."""
        rules = (
            (self.kind == "Operate", "a logic graph's operator (a script's own arithmetic does it)"),
            (
                self.kind == "Trigger" and all(p.name != "IsDrive" for p in self.params),
                "a Trigger node without its IsDrive input",
            ),
            (
                self.kind not in {"Execute", *WORKERS} and not self.run,
                "no run of its own (it is driven by others' frames)",
            ),
            (self.kind in {"Execute", "Hold"} and not self.frames_slots, "no enter, update, leave or result slot"),
            (self.name in crashes(), "it crashes the game run by itself (checked live)"),
            (self.deep or self.listens, "it reads its AI instance's own fields or links listeners into its owner"),
            (not self.plain, "it has member objects its constructor makes"),
            (not self.typed, "a parameter of a type not known"),
        )
        return next((why for refused, why in rules if refused), "")


def node_of(f: list[str]) -> Node:
    """An N line's class (its fields split)."""
    slots = [int(x, 16) for x in f[8:12]] if len(f) >= 12 else [0, 0, 0, 0]  # noqa: PLR2004
    return Node(
        f[1],
        f[2],
        int(f[4], 16),
        f[5] == "1",
        f[6] == "1",
        all(slots),
        len(f) > 12 and f[12] == "1",  # noqa: PLR2004
        len(f) > 13 and f[13] == "1",  # noqa: PLR2004
        f[14] if len(f) > 14 and f[14] != "-" else "",  # noqa: PLR2004
    )


def read_nodes(path: Path = GAME / "nodes.txt") -> list[Node]:
    """nodes.txt's classes and their parameters."""
    nodes: list[Node] = []
    for line in path.read_text(encoding="utf-8").splitlines():
        f = line.split()
        if f[:1] == ["N"] and len(f) >= 7:  # noqa: PLR2004
            nodes.append(node_of(f))
        elif f[:1] == ["P"] and nodes and len(f) >= 5:  # noqa: PLR2004
            rest = f[5:]
            enum = next((w[5:] for w in rest if w.startswith("enum=")), "")
            default = next((w for w in rest if not w.startswith("enum=")), "")
            nodes[-1].params.append(Param(f[1], f[2], f[3], default, enum))
    return nodes


def read_enums(path: Path = GAME / "enums.txt") -> tuple[dict[str, list[tuple[str, int]]], dict[int, list[str]]]:
    """enums.txt: the named enums (E) and game data's enum members by value hash (G)."""
    named: dict[str, list[tuple[str, int]]] = {}
    by_hash: dict[int, list[str]] = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        f = line.split()
        if f[:1] == ["E"] and len(f) > 1:
            named[f[1]] = [(m.split("=")[0], int(m.split("=")[1])) for m in f[2:] if "=" in m]
        elif f[:1] == ["G"] and len(f) > 1:
            by_hash[int(f[1], 16)] = f[2:]
    return named, by_hash


# ---- nodes ----
@functools.cache
def crashes() -> frozenset[str]:
    """The classes src/sdk/nodes.c refuses by name: they crash the game run by themselves (its CRASHES list)."""
    m = re.search(r"CRASHES\[\] = \{([^}]*)\}", (ROOT / "src/sdk/nodes.c").read_text(encoding="utf-8"))
    return frozenset(re.findall(r'"(\w+)"', m[1])) if m else frozenset()


def node_page_of(n: Node, big: set[str]) -> str:
    """The page a node is on: its family's, or its family's first letter's."""
    return n.family if n.family in big else f"more-{n.family[0].upper()}"


def param_default(p: Param, enums: dict[str, list[tuple[str, int]]]) -> str:
    """A parameter's default as text (an enum's: its member's name)."""
    if p.enum and p.default.lstrip("-").isdigit():
        member = next((m for m, v in enums.get(p.enum, []) if v == int(p.default)), "")
        return f"`{member or p.default}`"
    return f"`{p.default}`" if p.default else ""


def node_md(n: Node, enums: dict[str, list[tuple[str, int]]]) -> list[str]:
    """One node's section."""
    why = n.refusal()
    owner = '; reads its owner (an actor: `"player"`)' if n.context else ""
    head = f"`{n.call}(params?, owner?)`" if not why else f"refused: {why}"
    rows = [f"### {n.name}", "", f"{n.kind}{owner}. {head}.", ""]
    if n.params:
        rows += ["| Parameter | Type | Direction | Default |", "| --- | --- | --- | --- |"]
        for p in n.params:
            kind = f"[{p.enum}](../enums.md#{p.enum.lower()})" if p.enum else p.type
            rows.append(f"| `{p.name}` | {kind} | {p.dir} | {param_default(p, enums)} |")
        rows.append("")
    return rows


def nodes_pages(nodes: list[Node], enums: dict[str, list[tuple[str, int]]]) -> dict[str, str]:
    """docs/reference/nodes: the index and a page a family (or a letter of small ones)."""
    count: dict[str, int] = defaultdict(int)
    for n in nodes:
        count[n.family] += 1
    big = {f for f, c in count.items() if c >= FAMILY_PAGE}
    pages: dict[str, list[Node]] = defaultdict(list)
    for n in nodes:
        pages[node_page_of(n, big)].append(n)
    out = {}
    for page, members in pages.items():
        rows = [MADE.format(src="nodes.txt, enums.txt").rstrip(), "", f"# Script nodes: {page}", ""]
        rows += [f"{len(members)} nodes, by name. How to call them: [the nodes](README.md).", ""]
        for n in sorted(members, key=lambda x: x.name):
            rows += node_md(n, enums)
        out[f"docs/reference/nodes/{page}.md"] = "\n".join(rows).rstrip() + "\n"
    out["docs/reference/nodes/README.md"] = nodes_index(nodes, pages)
    return out


def nodes_index(nodes: list[Node], pages: dict[str, list[Node]]) -> str:
    """docs/reference/nodes/README.md."""
    by_kind: dict[str, list[int]] = defaultdict(lambda: [0, 0])
    for n in nodes:
        by_kind[n.kind][0] += 1
        by_kind[n.kind][1] += not n.refusal()
    rows = [
        MADE.format(src="nodes.txt").rstrip(),
        "",
        "# The game's script nodes",
        "",
        "The game's AI and event scripts are built of nodes: small classes that ask something (Query), do something",
        "once (OneShot) or over frames (Execute). The SDK builds and runs one by itself, on the game's main thread:",
        "",
        "```ts",
        'const here = game.query.GetResidentPlayerPos({}, "player"); // { Pos: [x, y, z], IsValid: true, ok: true }',
        'game.query.BSAGetActionVerbID({ ActionVerb: "Run" }); // an enum by member: { ID: 4, ok: true }',
        'game.execute.CctWaitUntilLanding({}, "player").then((s) => console.log(s.state));',
        "```",
        "",
        "In C: `sdk_nodes(h)` ([nodes](../../sdk/nodes.md)). A node that reads its owner needs an actor",
        "(`\"player\"`, or an actor's address). The `Seq` nodes (the event sequences') are `game.seq.query`,",
        "`oneshot`, `execute`. The logic graphs' Trigger nodes run once (`game.trigger.<Name>`: their work runs as",
        "their `IsDrive` input rises), their Hold nodes over frames till stopped (`game.hold.<Name>`, as",
        "`game.execute`). A refused node is one the invoker cannot build or run by itself; each page says why.",
        "",
        "| Kind | Nodes | Run by the SDK |",
        "| --- | --- | --- |",
        *(f"| {k} | {c[0]} | {c[1]} |" for k, c in sorted(by_kind.items())),
        "",
        "| Family | Nodes |",
        "| --- | --- |",
        *(
            f"| [{p}]({p}.md) | {len(m)} |"
            for p, m in sorted(pages.items(), key=lambda kv: (kv[0].startswith("more-"), kv[0]))
        ),
    ]
    return "\n".join(rows) + "\n"


# ---- game data ----
def read_schema(path: Path = GAME / "gamedata.txt") -> list[tuple[str, str, int | None]]:
    """gamedata.txt: (kind, path, size)."""
    out = []
    for line in path.read_text(encoding="utf-8").splitlines():
        f = line.split()
        if len(f) >= 2:  # noqa: PLR2004
            out.append((f[0], f[1], int(f[2]) if len(f) > 2 else None))  # noqa: PLR2004
    return out


def members_text(members: list[str]) -> str:
    """An enum's members, shortened past a dozen."""
    shown = ", ".join(f"`{m}`" for m in members[:12])
    return shown + (f" and {len(members) - 12} more" if len(members) > 12 else "")  # noqa: PLR2004


def gamedata_pages(schema: list[tuple[str, str, int | None]], by_hash: dict[int, list[str]]) -> dict[str, str]:
    """docs/reference/gamedata: the structs with their fields, and the other values by kind."""
    structs = {p for k, p, _ in schema if k == "Struct"}
    in_struct, flat = [], defaultdict(list)
    for kind, path, size in schema:
        parent = path.rsplit(".", 1)[0] if "." in path else ""
        if parent in structs or kind == "Struct":
            in_struct.append((kind, path, size))
        else:
            flat[kind].append((path, size))
    pages = {"docs/reference/gamedata/structs.md": structs_page(in_struct, by_hash)}
    pages |= {f"docs/reference/gamedata/{kind}.md": kind_page(kind, values, by_hash) for kind, values in flat.items()}
    index = [MADE.format(src="gamedata.txt").rstrip(), "", "# Game data", ""]
    index += [
        f"The game data list's values named so far: {len(schema)}. A name is kept only when the game's own hashes",
        "confirm it (tools/gen/gdschema.py). How to read and write them: [game data by path](../../sdk/gamedata.md).",
        "",
        "| Page | Values |",
        "| --- | --- |",
        f"| [the structs and their fields](structs.md) | {len(in_struct)} |",
        *(f"| [{k}]({k}.md) | {len(v)} |" for k, v in sorted(flat.items())),
    ]
    pages["docs/reference/gamedata/README.md"] = "\n".join(index) + "\n"
    return pages


def structs_page(in_struct: list[tuple[str, str, int | None]], by_hash: dict[int, list[str]]) -> str:
    """structs.md: every struct and its fields, an array of structs marked [] with its size."""
    arrays = {p for k, p, s in in_struct if k == "Struct" and s}
    rows = [MADE.format(src="gamedata.txt, enums.txt").rstrip(), "", "# Game data: the structs", ""]
    rows += [
        "A field of an array of structs (one with a size) is read per item: `Pouch.Bow.Content[2].Life`, in scripts",
        "`game.data.Pouch.Bow.Content[2].Life`. The kinds are the game's own (an `IntArray` field of an array of",
        "structs holds one int per item).",
        "",
        "| Path | Kind | Size | Members |",
        "| --- | --- | --- | --- |",
    ]
    for kind, path, size in in_struct:
        shown = f"{path}[]" if path in arrays else path
        members = by_hash.get(murmur3(path.encode()), []) if kind.startswith("Enum") else []
        rows.append(f"| `{shown}` | {kind} | {size or ''} | {members_text(members)} |")
    return "\n".join(rows) + "\n"


def kind_page(kind: str, values: list[tuple[str, int | None]], by_hash: dict[int, list[str]]) -> str:
    """<Kind>.md: the values of a kind outside the structs (an enum's with its members)."""
    rows = [MADE.format(src="gamedata.txt").rstrip(), "", f"# Game data: {kind}", "", f"{len(values)} values.", ""]
    if kind.startswith("Enum"):
        rows += ["| Name | Members |", "| --- | --- |"]
        rows += [f"| `{p}` | {members_text(by_hash.get(murmur3(p.encode()), []))} |" for p, _ in values]
    else:
        rows += [f"- `{p}`" + (f" ({s})" if s else "") for p, s in values]
    return "\n".join(rows) + "\n"


# ---- the rest ----
def enums_page(named: dict[str, list[tuple[str, int]]], by_hash: dict[int, list[str]]) -> str:
    """docs/reference/enums.md."""
    rows = [MADE.format(src="enums.txt").rstrip(), "", "# The game's enums", ""]
    rows += [
        "Each takes its members' names where the API takes it (`game.enum.<Name>.<Member>`, a native's or node's",
        f"enum argument by name). Game data's own enums ({len(by_hash)}) are with their values:",
        "[game data](gamedata/README.md).",
        "",
    ]
    for name, members in sorted(named.items()):
        rows += [f"## {name}", "", ", ".join(f"`{m}` = {v}" for m, v in members), ""]
    return "\n".join(rows).rstrip() + "\n"


def lines(name: str) -> list[list[str]]:
    """A catalog's lines as words."""
    return [ln.split(" ") for ln in (GAME / name).read_text(encoding="utf-8").splitlines() if ln]


def grouped(title: str, intro: str, rows: list[tuple[str, str]], src: str) -> str:
    """A catalog page: its names by group."""
    groups: dict[str, list[str]] = defaultdict(list)
    for group, entry in rows:
        groups[group].append(entry)
    out = [MADE.format(src=src).rstrip(), "", f"# {title}", "", intro, ""]
    for g, entries in sorted(groups.items()):
        out += [f"## {g}", "", ", ".join(entries), ""]
    return "\n".join(out).rstrip() + "\n"


def catalog_pages() -> dict[str, str]:
    """Actors, items, locations, messages."""
    actors = [(f[1], f"`{f[0]}`") for f in lines("actors.txt") if len(f) >= 2]  # noqa: PLR2004
    items = lines("items.txt")
    locations = [(f[1], f"`{f[0]}`") for f in lines("locations.txt") if len(f) >= 2]  # noqa: PLR2004
    pages = {
        "docs/reference/actors.md": grouped(
            "Actors",
            f"Every actor of the game ({len(actors)}), by its category: `actor.spawn`, `actor.find` take these names.",
            actors,
            "actors.txt",
        ),
        "docs/reference/locations.md": grouped(
            "Locations", f"The world's named places ({len(locations)}), by category.", locations, "locations.txt"
        ),
    }
    rows = [MADE.format(src="items.txt").rstrip(), "", "# Items", ""]
    rows += [f"What the pouch holds ({len(items)}), by category: the pouch natives take these names.", ""]
    by_cat: dict[str, list[list[str]]] = defaultdict(list)
    for f in items:
        by_cat[f[1]].append(f)
    for cat, entries in sorted(by_cat.items()):
        rows += [f"## {cat}", "", "| Item | Name | Use |", "| --- | --- | --- |"]
        rows += [f"| `{f[0]}` | {' '.join(f[3:])} | {f[2]} |" for f in entries]
        rows.append("")
    pages["docs/reference/items.md"] = "\n".join(rows).rstrip() + "\n"
    pages |= messages_pages()
    return pages


def paired(name: str) -> dict[str, list[str]]:
    """A two-column catalog (data/game/<name>) as its first column's values, each with its seconds, in order."""
    out: dict[str, list[str]] = defaultdict(list)
    for f in lines(name):
        if len(f) >= 2:  # noqa: PLR2004
            out[f[0]].append(f[1])
    return out


def messages_pages() -> dict[str, str]:
    """docs/reference/messages: a page a group (the files' first folder), each file with its labels."""
    files = paired("messages.txt")
    groups: dict[str, list[str]] = defaultdict(list)
    for name in files:
        groups[name.split("/")[0]].append(name)
    pages = {}
    for g, names in groups.items():
        rows = [MADE.format(src="messages.txt").rstrip(), "", f"# Messages: {g}", ""]
        rows += ["`game.msg.text(file, label)` gives a message in the game's language.", ""]
        for name in sorted(names):
            rows += [f"## {name}", "", ", ".join(f"`{label}`" for label in files[name]), ""]
        pages[f"docs/reference/messages/{g}.md"] = "\n".join(rows).rstrip() + "\n"
    index = [MADE.format(src="messages.txt").rstrip(), "", "# Messages", ""]
    index += [f"{sum(len(v) for v in files.values())} labels in {len(files)} files. No text: the game has it.", ""]
    index += [
        "| Group | Files |",
        "| --- | --- |",
        *(f"| [{g}]({g}.md) | {len(n)} |" for g, n in sorted(groups.items())),
    ]
    pages["docs/reference/messages/README.md"] = "\n".join(index) + "\n"
    return pages


EVENT_KIND_PAGE = 50  # a kind of event with this many has a page of its own; the rest share other.md
ACTOR_PAGE = 15  # an actor with this many actions and queries in the flowcharts has a page of its own


def events_pages() -> dict[str, str]:
    """docs/reference/events: the named events by kind, the resident ones first."""
    rows = [f for f in lines("events.txt") if len(f) >= 4]  # noqa: PLR2004
    count = Counter(f[1] for f in rows)
    by_kind: dict[str, list[list[str]]] = defaultdict(list)
    for f in rows:
        by_kind[f[1] if count[f[1]] >= EVENT_KIND_PAGE else "other"].append(f)
    pages = {}
    for kind, entries in by_kind.items():
        page = [MADE.format(src="events.txt").rstrip(), "", f"# Events: {kind}", ""]
        page += [f"{len(entries)} events. `game.event.request(name)` starts one ([events](README.md)).", ""]
        page += ["| Event | Kind | Flowchart | Entry |", "| --- | --- | --- | --- |"]
        page += [f"| `{f[0]}` | {f[1]} | {f[2]} | {f[3]} |" for f in entries]
        pages[f"docs/reference/events/{kind}.md"] = "\n".join(page) + "\n"
    resident = [f[0] for f in rows if f[4:] == ["resident"]]
    index = [MADE.format(src="events.txt").rstrip(), "", "# Events", ""]
    index += [
        f"The game's named events ({len(rows)}, `RSDB/EventSetting`): talks, cutscenes, system demos. Each plays an",
        "entry point of an event flowchart; [what the flowcharts' actors do](../event-actions/README.md) has their",
        "actions. A script starts one with `game.event.request(name)` (`game.seq.oneshot.RequestEvent`): it takes",
        "control of the game, and one that waits for the player (a message) waits till they go on.",
        "`game.event.playing()` and `game.event.played(name)` ask about them ([what a mod can do](../../game.md)).",
        "",
        f"Resident (always loaded): {', '.join(f'`{r}`' for r in resident)}.",
        "",
        "| Kind | Events |",
        "| --- | --- |",
        *(f"| [{k}]({k}.md) | {len(v)} |" for k, v in sorted(by_kind.items(), key=lambda kv: -len(kv[1]))),
    ]
    pages["docs/reference/events/README.md"] = "\n".join(index) + "\n"
    return pages


def event_actions_pages() -> dict[str, str]:
    """docs/reference/event-actions: each actor's actions and queries in the flowcharts, with their parameters."""
    by_actor: dict[str, list[list[str]]] = defaultdict(list)
    for f in lines("event_actions.txt"):
        if len(f) >= 4:  # noqa: PLR2004
            by_actor[f[0]].append(f)
    big = {a for a, v in by_actor.items() if len(v) >= ACTOR_PAGE}
    pages: dict[str, list[str]] = defaultdict(list)
    for actor, entries in sorted(by_actor.items()):
        page = actor if actor in big else "others"
        rows = pages[page]
        rows += [f"## {actor}", "", "| Kind | Name | Uses | Parameters |", "| --- | --- | --- | --- |"]
        rows += [f"| {f[1]} | `{f[2]}` | {f[3]} | {' '.join(f'`{p}`' for p in f[4:])} |" for f in entries]
        rows.append("")
    out = {}
    for page, rows in pages.items():
        head = [MADE.format(src="event_actions.txt").rstrip(), "", f"# Event actions: {page}", ""]
        out[f"docs/reference/event-actions/{page}.md"] = "\n".join(head + rows).rstrip() + "\n"
    index = [MADE.format(src="event_actions.txt").rstrip(), "", "# Event actions", ""]
    index += [
        "What the event flowcharts (`Event/EventFlow`, the current copy of each) have their actors do (actions) and",
        "ask (queries), how often, with the parameters the flows give them. The actions are graphs of the script nodes",
        "([nodes](../nodes/README.md)), run inside an event; the nodes themselves run by themselves.",
        "",
        "| Actor | Actions and queries |",
        "| --- | --- |",
        *(
            f"| [{a}]({a if a in big else 'others'}.md) | {len(v)} |"
            for a, v in sorted(by_actor.items(), key=lambda kv: -len(kv[1]))
            if a in big
        ),
        (
            f"| [the other {len(by_actor) - len(big)} actors](others.md) | "
            f"{sum(len(v) for a, v in by_actor.items() if a not in big)} |"
        ),
    ]
    out["docs/reference/event-actions/README.md"] = "\n".join(index) + "\n"
    return out


def table_page(src: str, title: str, about: str, head: list[str], rows: list[list[str]]) -> str:
    """A page of one table: its title, a line about it, the rows (the first cell as code)."""
    page = [MADE.format(src=src).rstrip(), "", f"# {title}", "", about, ""]
    page += ["| " + " | ".join(head) + " |", "|" + " --- |" * len(head)]
    page += ["| " + " | ".join([f"`{r[0]}`", *(c or "" for c in r[1:])]) + " |" for r in rows]
    return "\n".join(page) + "\n"


def more_catalog_pages() -> dict[str, str]:
    """Animation commands (by sequence, a page a first letter), screens, rumbles, challenges, loading tips."""
    by_seq = paired("animations.txt")
    letters: dict[str, list[str]] = defaultdict(list)
    for seq in sorted(by_seq):
        letters[seq[0].upper()].append(seq)
    pages = {}
    for letter, seqs in letters.items():
        rows = [MADE.format(src="animations.txt").rstrip(), "", f"# Animation commands: {letter}", ""]
        for seq in seqs:
            rows += [f"## {seq}", "", ", ".join(f"`{c}`" for c in by_seq[seq]), ""]
        pages[f"docs/reference/animations/{letter}.md"] = "\n".join(rows).rstrip() + "\n"
    index = [MADE.format(src="animations.txt").rstrip(), "", "# Animation commands", ""]
    index += [
        (
            f"The animation sequences (`AS/*.asb`, {len(by_seq)}) and their commands "
            f"({sum(len(v) for v in by_seq.values())}): the names the nodes' `ASCommand` and `ASName` inputs take"
        ),
        "(`game.execute.ASPlay`, the event actions' `EventPlayerPlayASForFlowchart`...).",
        "",
        "| Sequences | Count |",
        "| --- | --- |",
        *(f"| [{k}]({k}.md) | {len(v)} |" for k, v in sorted(letters.items())),
    ]
    pages["docs/reference/animations/README.md"] = "\n".join(index) + "\n"
    challenges = [[f[0], f[1], f[2], " ".join(f"`{s}`" for s in f[3:])] for f in lines("challenges.txt") if len(f) >= 3]  # noqa: PLR2004
    pages |= {
        "docs/reference/screens.md": table_page(
            "screens.txt",
            "UI screens",
            "The UI's screens (`RSDB/UIScreen`): the names the nodes' `ScreenName` inputs take "
            "(`game.seq.query.IsScreenClosed`).",
            ["Screen", "Class"],
            lines("screens.txt"),
        ),
        "docs/reference/rumbles.md": table_page(
            "rumbles.txt",
            "Rumbles",
            "The controller's rumble patterns (`RSDB/RumbleCall`).",
            ["Rumble", "File", "Gain"],
            lines("rumbles.txt"),
        ),
        "docs/reference/challenges.md": table_page(
            "challenges.txt",
            "Challenges",
            "The quests (`RSDB/Challenge`): who asks, where, and their steps (`ChallengeName`, `StepName` inputs).",
            ["Challenge", "Asked by", "Where", "Steps"],
            challenges,
        ),
        "docs/reference/food.md": table_page(
            "food.txt",
            "Food",
            "What eating or drinking an item from the pause menu gives (`RSDB/PouchActorInfo`): its recovery in "
            "quarter hearts, how it is taken, its effect, the effect's level and seconds. A dish's (`Item_Cook_*`) are "
            "its own, "
            "at its place in the pouch (`Pouch.Food.Content[i].LifeRecover`, `Effect`): `pouch_eaten` gives them. "
            "Scripts: `examples/scripts/lib/food.ts`.",
            ["Item", "Quarter hearts", "Use", "Effect", "Level", "Seconds"],
            lines("food.txt"),
        ),
        "docs/reference/tips.md": table_page(
            "tips.txt",
            "Loading tips",
            "The loading screen's tips (`RSDB/LoadingTips`) and when each shows.",
            ["Tip", "Shown when"],
            lines("tips.txt"),
        ),
    }
    return pages


def pages() -> dict[str, str]:
    """Every page made from data/game, by its path (none when data/game is not there)."""
    if not (GAME / "nodes.txt").is_file():
        return {}
    named, by_hash = read_enums()
    out = nodes_pages(read_nodes(), named)
    out |= gamedata_pages(read_schema(), by_hash)
    out["docs/reference/enums.md"] = enums_page(named, by_hash)
    out |= catalog_pages()
    out |= events_pages() | event_actions_pages() | more_catalog_pages()
    return out
