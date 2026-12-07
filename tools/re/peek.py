#!/usr/bin/env python3
"""peek.py <session dir>: helpers to read guest memory through a running session's input file (peek / peekm)."""
import re, sys, time
from pathlib import Path

class Peek:
    def __init__(self, session):
        self.s = Path(session); self.log = self.s / 'game.log'; self.inp = self.s / 'input.txt'
        self.main = None
    def _send(self, line, pattern, timeout=5):
        start = self.log.stat().st_size
        with open(self.inp, 'a') as f: f.write(line + '\n')
        end = time.time() + timeout
        while time.time() < end:
            with open(self.log, errors='replace') as f:
                f.seek(start); text = f.read()
            m = re.findall(pattern, text)
            if m: return m
            time.sleep(0.1)
        return []
    def words(self, addr, n=8):
        """n 8-byte words at addr (main+X values resolved to absolute when the main base is known)."""
        out = []
        lines = self._send(f'peek {addr:x} {n * 8}', r'\[vr\] peek 0x([0-9a-f]+): ([^\n]*)', 5)
        for a, rest in lines:
            for tok in rest.split():
                if tok.startswith('0x'): out.append(int(tok, 16))
                elif tok.startswith('main+0x'): out.append((self.main or 0) + int(tok[5:], 16))
                elif tok.startswith('"'): out.append(None)
                else:
                    try: out.append(int(tok))
                    except ValueError: out.append(None)
        return out[:n]
    def ptr(self, addr): w = self.words(addr, 1); return w[0] if w else None

def peekm_ptr(p, off):
    """the 8-byte value at main+off (peekm)."""
    r = p._send(f'peekm {off:x} 8', r'\[vr\] peek[m]? (?:main\+)?0x%x: ([^\n]*)' % off, 5)
    if not r:
        r = p._send(f'peekm {off:x} 8', r'\[vr\] peek[^\n]*: ([^\n]*)', 5)
    tok = r[0].split()[0] if r else None
    return int(tok, 16) if tok and tok.startswith('0x') else None
