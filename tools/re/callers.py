#!/usr/bin/env python3
"""callers.py <main.patched.bin> <hex target>...: every BL/B to the targets (file offset == main offset)."""
import sys
data = open(sys.argv[1], 'rb').read()
targets = {int(t, 16) for t in sys.argv[2:]}
words = memoryview(data)[:len(data) & ~3].cast('I')
for i in range(len(words)):
    w = words[i]
    op = w & 0xfc000000
    if op not in (0x94000000, 0x14000000): continue
    imm = w & 0x3ffffff
    if imm & (1 << 25): imm -= 1 << 26
    t = i * 4 + imm * 4
    if t in targets: print(f'{"bl" if op == 0x94000000 else "b "} {t:#x} from {i*4:#x}')
