"""A running check: the command and input files, the socket, and waits on the loader's log instead of fixed sleeps."""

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

    def ask(self, line: str) -> str:
        """One request to the developer socket: its whole answer."""
        self.at = self.size()
        return ask_socket(self.sock, line)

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

    def pad(self, plan: str, settle: float = 0.5) -> None:
        """Buttons held for the game ("zr 1.2 then zr+up 1.6 ..."), waiting out the plan and then settle seconds."""
        self.ask(f"pad {plan}")
        time.sleep(sum(float(step.split()[-1]) for step in plan.split(" then ")) + settle)

    def keepalive(self) -> None:
        """An input no one uses (F13): upstream closes a scripted game after 180 s without one."""
        send(self.inp, "key 105 10")

    def shot(self, name: str, limit: float = 10) -> bool:
        """A screenshot of the game into out/name, once it is written."""
        path = self.out / name
        self.key(f"shot {path}")
        end = time.time() + limit
        while time.time() < end and not path.is_file():
            time.sleep(POLL_S)
        time.sleep(0.3)  # its last bytes
        return path.is_file()
