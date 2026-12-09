#!/usr/bin/env python3
"""Zonai Hook's tool: install, check, sessions, benchmarks, updates, new mods and scripts (tools/zonai; zn.py -h)."""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from zonai.cli import main

if __name__ == "__main__":
    main()
