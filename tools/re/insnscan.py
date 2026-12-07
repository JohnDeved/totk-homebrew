#!/usr/bin/env python3
"""insnscan.py <main.patched.bin>: loads of ShieldParam's surf fields (ldrb #0x1b6/#0x1b8, ldr s #0x1ac/#0x1b0)."""
import sys
data = open(sys.argv[1], 'rb').read()
words = memoryview(data)[:len(data) & ~3].cast('I')
want = {}
for off in (0x1b6, 0x1b8):   # LDRB (immediate, unsigned offset): 0x39400000 | imm12 << 10
    want[(0x39400000 | off << 10) >> 10] = f'ldrb #{off:#x}'
for off in (0x1ac, 0x1b0):   # LDR (SIMD&FP, 32-bit, unsigned offset): 0xbd400000 | (off/4) << 10
    want[(0xbd400000 | (off // 4) << 10) >> 10] = f'ldr s #{off:#x}'
for i in range(len(words)):
    w = words[i]
    k = w >> 10
    if k in want: print(f'{i*4:#x}: {want[k]}  rn=x{(w >> 5) & 31} rt={w & 31}')
