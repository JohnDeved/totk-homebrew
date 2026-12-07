#!/usr/bin/env python3
"""Find ADRP+ADD/LDR references to given strings in main.patched.bin (file offset == main offset)."""
import sys, struct, re
path = sys.argv[1]; names = sys.argv[2:]
data = open(path, 'rb').read()
targets = {}
for n in names:
    for m in re.finditer(re.escape(b'\0' + n.encode() + b'\0'), data):
        targets[m.start() + 1] = n
print({hex(k): v for k, v in targets.items()})
pages = {}
for t in targets: pages.setdefault(t & ~0xfff, []).append(t)
words = memoryview(data)[:len(data) & ~3].cast('I')
n = len(words)
for i in range(n):
    w = words[i]
    if (w & 0x9f000000) != 0x90000000: continue
    rd = w & 31
    imm = ((w >> 29) & 3) | (((w >> 5) & 0x7ffff) << 2)
    if imm & (1 << 20): imm -= 1 << 21
    page = ((i * 4) & ~0xfff) + (imm << 12)
    if page not in pages: continue
    for j in range(i + 1, min(i + 12, n)):
        v = words[j]
        if (v & 0xff800000) == 0x91000000 and ((v >> 5) & 31) == rd:   # add xd, xn, #imm12
            lo = (v >> 10) & 0xfff
            if page + lo in targets: print(f'{targets[page + lo]}: adrp at {i*4:#x}, add at {j*4:#x}')
            break
