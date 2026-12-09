"""A running check: the command and input files, the socket, and waits on the game instead of fixed sleeps.

Three kinds of wait, none of them a guess at a time: a line in the loader's log after the last send (wait, sync: the
loader has run every command before a mark), an event a library emitted after a sequence number (the socket's await:
the SDK's game_loaded, menu_open, pouch_changed, ...; the pad's pad_done), and the game's own frames (frames).
"""

from __future__ import annotations

import re
import time
from typing import TYPE_CHECKING

from zonai.game import ask_socket, send

if TYPE_CHECKING:
    from pathlib import Path

POLL_S = 0.1  # how often a wait looks at the log


class Play:
    """The session's files. A send notes where the log was; a wait looks for a line logged after it."""

    def __init__(self, out: Path) -> None:
        """The session in out (its files made by prepare)."""
        self.out = out
        self.cmds, self.inp = out / "commands.txt", out / "input.txt"
        self.sock = out / "settings/zonai/dev.sock"
        self.log = out / "zonai.log"
        self.at = 0  # the log's size at the last send: waits look after it
        self.syncs = 0
        self.timeouts: list[str] = []  # the waits that ran out (in result.json: a slow or broken step)
        self.timings: dict[str, float] = {}  # seconds per phase (in result.json)

    def size(self) -> int:
        """The loader's log's size now."""
        try:
            return self.log.stat().st_size
        except OSError:
            return 0

    def cmd(self, line: str, wait: float = 0) -> None:
        """A line for the loader's command file (then wait seconds)."""
        self.at = self.size()
        send(self.cmds, line, wait)

    def key(self, line: str, wait: float = 0) -> None:
        """A line for the game's input file: keys, a screenshot (then wait seconds)."""
        self.at = self.size()
        send(self.inp, line, wait)

    def ask(self, line: str, limit: float = 30) -> str:
        """One request to the developer socket: its whole answer."""
        self.at = self.size()
        return ask_socket(self.sock, line, limit)

    def seq(self) -> int:
        """The newest event's sequence number: an await after it sees only what comes next."""
        m = re.search(r"^seq (\d+)", self.ask("await"), re.MULTILINE)
        return int(m[1]) if m else 0

    def event(self, name: str, after: int, limit: float = 10, *, note: bool = True) -> str:
        """The first event of that name after the sequence number after: its data, or "" (noted) within limit.

        An event without data answers "-".
        """
        answer = ask_socket(self.sock, f"await {name} {limit} after {after}", limit + 5)
        m = re.search(rf"^event {re.escape(name)} \d+ ?(.*)$", answer, re.MULTILINE)
        if not m and note:
            self.timeouts.append(f"event {name}")
        return (m[1] or "-") if m else ""

    def act(self, name: str, line: str, limit: float = 10) -> str:
        """A socket request, then the event it brings (its data, or "")."""
        after = self.seq()
        self.ask(line)
        return self.event(name, after, limit)

    def frames(self, n: int) -> None:
        """Once n more of the game's frames have run."""
        if not self.ask(f"frames {n} {max(5.0, n / 10)}").rstrip().endswith("ok"):
            self.timeouts.append(f"{n} frames")

    def found(self, pattern: str, since: int | None = None) -> re.Match[str] | None:
        """The first match of pattern in the log after since (default: the last send)."""
        with self.log.open("rb") as f:
            f.seek(self.at if since is None else since)
            return re.search(pattern, f.read().decode("utf-8", errors="replace"), re.MULTILINE)

    def wait(self, pattern: str, limit: float = 20, since: int | None = None) -> bool:
        """A line matching pattern logged after the last send (or since), within limit seconds."""
        end = time.time() + limit
        while time.time() < end:
            if self.log.exists() and self.found(pattern, since):
                return True
            time.sleep(POLL_S)
        self.timeouts.append(pattern)
        return False

    def sync(self, limit: float = 30) -> bool:
        """Every command sent so far run: the loader runs them in order, a mark logs when its turn comes."""
        self.syncs += 1
        token = f"~{self.syncs}"
        self.cmd(f"mark {token}")
        return self.wait(rf"mark {re.escape(token)}$", limit)

    def mark(self, name: str) -> None:
        """A phase's mark in the log (checks read the log between marks), run before what follows."""
        self.cmd(f"mark {name}")
        self.sync()

    def pad(self, plan: str) -> None:
        """Buttons held for the game ("zr 1.2 then zr+up 1.6 ..."), until the plan is over (its pad_done)."""
        length = sum(float(step.split()[-1]) for step in plan.split(" then "))
        self.act("pad_done", f"pad {plan}", length + 10)

    def keepalive(self) -> None:
        """An input no one uses (F13): upstream closes a scripted game after 180 s without one."""
        send(self.inp, "key 105 10")

    def until(self, ask: str, pattern: str, limit: float = 10) -> str:
        """A socket request asked again until its answer matches pattern (each frame or so): the last answer."""
        end = time.time() + limit
        answer = self.ask(ask)
        while not re.search(pattern, answer, re.MULTILINE) and time.time() < end:
            self.frames(2)
            answer = self.ask(ask)
        if not re.search(pattern, answer, re.MULTILINE):
            self.timeouts.append(f"{ask}: {pattern}")
        return answer
