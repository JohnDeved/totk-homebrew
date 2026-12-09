"""The game's name hash, MurmurHash3 x86_32 (game data, the game's string ids): murmur3(b"Name"). Python 3.9."""

from __future__ import annotations

MASK = 0xFFFFFFFF
C1, C2, TAIL = 0xCC9E2D51, 0x1B873593, 0xE6546B64
FINAL1, FINAL2 = 0x85EBCA6B, 0xC2B2AE35


def rotl(x: int, r: int) -> int:
    """32-bit rotate left."""
    return ((x << r) | (x >> (32 - r))) & MASK


def murmur3(data: bytes, seed: int = 0) -> int:
    """MurmurHash3 x86_32: the game's name hash."""
    h = seed
    n = len(data) // 4
    for i in range(n):
        k = rotl(int.from_bytes(data[4 * i : 4 * i + 4], "little") * C1 & MASK, 15) * C2 & MASK
        h = (rotl(h ^ k, 13) * 5 + TAIL) & MASK
    k = int.from_bytes(data[4 * n :], "little")
    if len(data) % 4:
        h ^= rotl(k * C1 & MASK, 15) * C2 & MASK
    h ^= len(data)
    h = (h ^ (h >> 16)) * FINAL1 & MASK
    h = (h ^ (h >> 13)) * FINAL2 & MASK
    return h ^ (h >> 16)
