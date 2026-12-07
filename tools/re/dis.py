#!/usr/bin/env python3
"""dis.py <main.patched.bin> <hex start> <count>: disassemble main at an offset (file offset == main offset)."""
import sys, capstone
data = open(sys.argv[1], 'rb').read()
start, count = int(sys.argv[2], 16), int(sys.argv[3])
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_ARM)
for ins in md.disasm(data[start:start + count * 4], start):
    print(f'{ins.address:#09x}: {ins.mnemonic:8s} {ins.op_str}')
