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


def between(text: str, a: str, b: str | None = None) -> str:
    """The log between the lines "mark a" and "mark b" (the reload tests' phases)."""
    if f"[zonai] mark {a}" not in text:
        return ""
    return text.rsplit(f"[zonai] mark {a}", maxsplit=1)[-1].split(f"[zonai] mark {b}", maxsplit=1)[0]


def u32_read(answers: dict[str, str], q: str) -> int:
    """A socket read of one u32: "0x... (decimal)"."""
    m = re.search(r"\((\d+)\)", answers.get(q, ""))
    return int(m.group(1)) if m else -1
