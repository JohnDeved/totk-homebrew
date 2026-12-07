# Reverse-engineering helpers

What the mods' findings were made with (1.4.3: file offset == main offset in the rewritten `main.patched.bin`, in the
work folder's `totk/rewritten/v143/`). Run them with the build venv's Python (capstone): `~/Developer/TOTK_build/venv/bin/python`.

| Tool | What |
| --- | --- |
| `dis.py <bin> <hex start> <count>` | disassemble main at an offset |
| `callers.py <bin> <hex target>...` | every `bl` / `b` to the targets |
| `xref.py <bin> <string>...` | `adrp` + `add` / `ldr` references to strings |
| `insnscan.py <bin>` | the loads of ShieldParam's surf fields (the cart-surfing search) |
| `romfs_tool.py` | read-only explorer of the app's RomFS |
| `dbg_session.py [out]` | a test session that stays up for interactive diagnostics (a copy of the player's save) |
| `peek.py <session dir>` | read guest memory through a running session's input file |
| `winid/` | the game window's id, so `screencapture -l <id>` takes only the game (never a plain `screencapture`): `xcrun swiftc -O winid/main.swift -o winid/winid` |
