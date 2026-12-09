"""The reload tests and the developer socket: reloads while flying, refusals, keep / start / latest, unloads."""

from __future__ import annotations

import json
import re
import threading
import time
from typing import TYPE_CHECKING

from zonai.check.bow import bow_reload_phase
from zonai.check.scripts import lowlevel_phase, scripts_phase
from zonai.check.sdk import sdk_phase
from zonai.check.util import between, u32_read
from zonai.check.variants import CART_SITE, CART_WORD, build_variants
from zonai.game import ask_socket, send

if TYPE_CHECKING:
    from pathlib import Path

TRACE_HITS = 5  # the socket trace's hits


WATCH_LINES = 3  # the socket watch: the value, off, on


B_OPCODE = 5  # bits 31..26 of a branch (b)


CAMERA_WORD = 0xF9401108  # main+0x62882c: ldr x8, [x8, #0x10], the game's own


def socket_checks(out: Path) -> dict[str, bool]:
    """The developer socket's answers (socket.json): read, dis, window, trace, watch."""
    sk: dict[str, str] = json.loads((out / "socket.json").read_text()) if (out / "socket.json").exists() else {}
    trace = sk.get("trace main+0x62882c 5 5", "")
    m = re.search(r": (\d+) hits", trace)
    hits = int(m[1]) if m else 0
    return {
        "socket read: the hook's branch at main+0x628828": (
            ((u32_read(sk, "read main+0x628828 1 u32") >> 26) & 0x3F) == B_OPCODE
            and sk.get("read main+0x628828 1 u32", "").endswith("ok\n")
        ),
        "socket read through a pointer ([g_vr_cam+8])": sk.get("read [g_vr_cam+8] 32", "").endswith("ok\n"),
        "socket dis: the camera update's words": f"{CAMERA_WORD:08x}" in sk.get("dis main+0x62882c 4", ""),
        "socket window": bool(re.search(r"window \d+ ", sk.get("window", ""))),
        "socket trace: 5 hits with a backtrace, the site its own again": (
            hits >= TRACE_HITS and "  bt main+" in trace and u32_read(sk, "read main+0x62882c 1 u32") == CAMERA_WORD
        ),
        "socket help: each command's words, the loader's too": "read      <expr> [n]" in sk.get("help read", "")
        and "reload    <path.dylib>..." in sk.get("help", "")
        and sk.get("help", "").endswith("ok\n"),
        "socket watch: a switch going off and on": len(re.findall(r"\+\d+\.\d+ s ", sk.get("watch", "")))
        >= WATCH_LINES,
    }


def reload_checks(text: str, out: Path) -> dict[str, bool]:
    """The reload tests, each phase between its "mark" lines."""
    first = text.split("[zonai] mark twenty", maxsplit=1)[0]
    refused, unloaded, keep, land = (
        between(text, "refused", "added"),
        between(text, "unloaded", "old"),
        between(text, "keep", "land"),
        between(text, "land", "latest"),
    )
    latest, panel, added = between(text, "latest", "socket"), between(text, "panel"), between(text, "added", "unloaded")
    panel_lines = (
        "panel: open, page Mods",
        "panel: open, page Values",
        "state value freecam.speed = 14",
        "panel: open, page History",
        "panel: closed",
    )
    return {
        "one library reloaded while it flies (freecam generation 2, the others not)": (
            "[zonai] freecam: generation 2 in" in first
            and not re.search(r"\] (korok|cart_surf|prompts|bow|bow_fuse): generation 2 in", first)
        ),
        'the flight went on (one "on at")': first.count("freecam: on at") == 1,
        "20 forced reloads in a row: freecam generation 22": (
            "freecam: generation 22 in" in between(text, "twenty", "unchanged")
        ),
        "an unchanged library skipped": "korok: unchanged, skipped" in between(text, "unchanged", "refused"),
        "a broken cart_surf refused, its running veneer kept": (
            "cart_surf: generation 2 refused" in refused
            and bool(re.search(rf"main\+{CART_SITE:#x} (?!{CART_WORD:08x})[0-9a-f]{{8}}", refused))
            and f"main+{CART_SITE:#x}: the game" not in refused
        ),
        "a mod library added live, its hook running": "test_mod: generation 1 in" in added
        and "test_mod: hook ran" in added,
        "a mod out while its parent's install failed": "test_child out: its parent test_parent is out" in added,
        "unloaded: its site the game's own again": (
            "main+0x62882c: the game's own again" in unloaded and f"main+0x62882c {CAMERA_WORD:08x}" in unloaded
        ),
        "an old-ABI library refused": "old: refused (built for the loader before Zonai Hook (ABI 2)"
        in between(text, "old", "keep"),
        "keep / start round trip": (
            "korok: generation 2 kept as the start version" in keep
            and "korok: unchanged, skipped" in keep
            and (out / "mods/.previous/korok.dylib").is_file()
        ),
        "the free camera unloaded while flying lands first": (
            "freecam: off at" in land
            and "freecam: unloaded" in land
            and land.index("freecam: off at") < land.index("freecam: unloaded")
            and "freecam: generation 23 in" in land
        ),
        "the panel: mods, values (one changed), history": all(x in panel for x in panel_lines),
        "a reload from a path with a space": "freecam: generation 24 in" in latest
        and "dev builds/freecam.dylib" in latest,
        "latest: back to the dev build after the start version": (
            "freecam: generation 25 in, 3 of 3 mods (start version)" in latest and "freecam: generation 26 in" in latest
        ),
        **socket_checks(out),
        "map screenshot after the reloads": (out / "map2.png").is_file(),
    }


def socket_phase(out: Path, cmds: Path) -> None:
    """The developer socket: read, dis, window, trace, then a watch while a switch goes off and on."""
    sock = out / "settings/zonai/dev.sock"
    questions = (
        "read main+0x628828 1 u32",
        "read [g_vr_cam+8] 32",
        "dis main+0x62882c 4",
        "window",
        "trace main+0x62882c 5 5",
        "read main+0x62882c 1 u32",
        "help read",
        "help",
    )
    answers = {q: ask_socket(sock, q) for q in questions}

    def watched() -> None:
        answers["watch"] = ask_socket(sock, "watch sw:cart_surf u32 4 60")

    t = threading.Thread(target=watched)
    t.start()
    time.sleep(1)
    send(cmds, "set cart_surf 0", 1)
    send(cmds, "set cart_surf 1", 3)
    t.join()
    (out / "socket.json").write_text(json.dumps(answers, indent=1) + "\n")


def reload_more(out: Path, cmds: Path) -> None:
    """Each phase after a "mark" line in the log."""
    var, mods = build_variants(out), out / "mods"
    send(cmds, "mark twenty")
    for _ in range(20):
        send(cmds, f"reload! {mods / 'freecam.dylib'}")
    time.sleep(8)
    phases = [
        ("unchanged", [(f"reload {mods / 'korok.dylib'}", 2)]),
        ("refused", [(f"reload {var / 'bad/cart_surf.dylib'}", 2), (f"word {CART_SITE:x}", 1)]),
        ("added", [(f"reload {var / 'test/test_mod.dylib'}", 6)]),
        ("unloaded", [("unload test_mod", 2), ("word 62882c", 1)]),
        ("old", [(f"reload {var / 'old/old.dylib'}", 1)]),
        ("keep", [(f"reload! {var / 'dev/korok-1.dylib'}", 2), ("keep korok", 1), ("start korok", 2)]),
        ("land", [("freecam", 3), ("unload freecam", 3), ("start freecam", 3)]),
        ("latest", [(f"reload {var / 'dev builds/freecam.dylib'}", 3), ("start freecam", 3), ("latest freecam", 3)]),
    ]
    for mark, lines in phases:
        send(cmds, f"mark {mark}")
        for line, wait in lines:
            send(cmds, line, wait)
    bow_reload_phase(out, cmds)
    send(cmds, "mark socket")
    socket_phase(out, cmds)
    sdk_phase(out, cmds, var)
    scripts_phase(out, cmds)
    lowlevel_phase(out, cmds)
    send(cmds, "mark panel")
    for line, wait in [
        ("panel open", 2),
        ("panel down", 1),
        ("panel down", 1),
        ("panel page 1", 2),
        ("panel down", 1),
        ("panel down", 1),
        ("panel right", 1),
        ("state", 1),
        ("panel page 2", 2),
        ("panel close", 1),
    ]:
        send(cmds, line, wait)
