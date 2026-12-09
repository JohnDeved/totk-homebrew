"""The scripts' patch power: tests/scripts/patch.ts, driven by its commands.

Skip, sp, flags, w; natives from a patch on the game's thread; a handle switched off and on; game.call; game.mem's
other types and a word patch.
"""

from __future__ import annotations

from typing import TYPE_CHECKING

from zonai.check.util import between

if TYPE_CHECKING:
    from zonai.check.play import Play

OFF_FRAMES = 30  # the patch's place runs every frame: none of them may reach its JavaScript while it is off


def patches_phase(p: Play) -> None:
    """Each "patch ..." command, then its line in the log."""
    p.mark("patches")
    for line, seen in (
        ("patch skip", "patch: skipped"),
        ("patch threads", "patch: in a patch"),
        ("patch off", "patch: off at"),
    ):
        p.cmd(line)
        p.wait(seen, 5)
    p.frames(OFF_FRAMES)
    for line, seen in (
        ("patch calls", "patch: calls while off"),
        ("patch call", "patch: call "),
        ("patch mem", "patch: mem "),
    ):
        p.cmd(line)
        p.wait(seen, 5)
    p.mark("patches_end")


def patches_checks(text: str) -> dict[str, bool]:
    """The patches phase's log."""
    part = between(text, "patches", "patches_end")
    return {
        "scripts: a hook skips its instruction (s17 kept), reads sp, the flags, a w register": (
            "patch: skip asked, sp aligned, flags true, w true" in part and "patch: skipped, s17 kept" in part
        ),
        "scripts: in a patch a native of the game's threads runs, a main-thread one is refused": (
            "patch: in a patch, pouch.remove 0, pouch.count refused" in part
        ),
        "scripts: a patch switched off reaches no JavaScript (its handle), then on": (
            "patch: calls while off 0, enabled false, left false" in part
        ),
        "scripts: game.call (the game's name hash is gd.hash's), refused at a script's top level": (
            "patch: call same, at the top level refused" in part
        ),
        "scripts: game.mem's read, i32, cstr and write; a word patch; game.upstream": (
            "patch: mem read true i32 true cstr Player write true, word patch true, upstream true" in part
        ),
    }


def talk_checks(text: str) -> dict[str, bool]:
    """Scripts and libraries talking (the sdk phase: svc_a and svc_b loaded, "patch emit")."""
    return {
        "scripts and libraries talk: game.emit to a C library, a library's event to a script": (
            "svc_a: event svc_ping: from a script" in text and "patch: svc_ping hello" in text
        ),
        "scripts talk: game.emit and game.on between two, game.shared": 'input: check_ping {"from":"patch.ts"}' in text
        and "input: shared from patch.ts" in text,
    }
