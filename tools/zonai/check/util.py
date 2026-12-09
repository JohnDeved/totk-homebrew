"""Reading the session's log and the socket's answers."""

from __future__ import annotations

import re


def counts(text: str, pattern: str) -> list[int]:
    """Every count a log line pattern (with one number group) gave, in order."""
    return [int(n) for n in re.findall(pattern, text)]


def answer_number(answer: str, key: str = "=") -> int | None:
    """The first "<key> <integer>" line's number in a socket answer, or None."""
    m = re.search(rf"^{re.escape(key)} (-?\d+)$", answer, re.MULTILINE)
    return int(m.group(1)) if m else None


def mark_line(name: str) -> str:
    """A mark's whole line in the game's log (a pattern: "mark panel" is not "mark panel_end")."""
    return rf"\[zonai\] mark {re.escape(name)}\r?\n"


def between(text: str, a: str, b: str | None = None) -> str:
    """The log between the lines "mark a" (its last) and "mark b" (the first after it; None: the end)."""
    starts = list(re.finditer(mark_line(a), text))
    if not starts:
        return ""
    rest = text[starts[-1].end() :]
    end = re.search(mark_line(b), rest) if b else None
    return rest[: end.start()] if end else rest


def u32_read(answers: dict[str, str], q: str) -> int:
    """A socket read of one u32: "0x... (decimal)"."""
    m = re.search(r"\((\d+)\)", answers.get(q, ""))
    return int(m.group(1)) if m else -1


def generation(text: str, lib: str, mark: str) -> int:
    """A library's generation before a mark (1: its start version), so a phase's checks count from there."""
    first = re.search(mark_line(mark), text)
    before = text[: first.start()] if first else text
    numbers = re.findall(rf"\] {re.escape(lib)}: generation (\d+) in", before)
    return int(numbers[-1]) if numbers else 1
