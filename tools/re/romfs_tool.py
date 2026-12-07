#!/usr/bin/env python3
"""Read-only explorer for the MacNativeGames TotK RomFS (romfs.bin + runtime-index.bin inside the app).

  romfs_tool.py ls <regex>                      RomFS paths matching
  romfs_tool.py members <path>                  members of a (zstd) SARC pack
  romfs_tool.py dump <path> [member-regex]      a BYML file, or the BYML members of a pack, as JSON
  romfs_tool.py grep <text> <path-regex>        packs/files whose decompressed bytes contain <text>, and the members
  romfs_tool.py get <path> [member] -o <file>   raw (decompressed) bytes of a file or member
"""
import argparse, json, re, struct, sys
from compression import zstd
from pathlib import Path

APP = Path('/Applications/Tears of the Kingdom.app/Contents/Resources/totk/extracted/v143/romfs')


def read_index(path):
    data = path.read_bytes()
    magic, count, strings = struct.unpack_from('<8sQQ', data, 0)
    assert magic == b'TOTKRFS1'
    files = {}
    for i in range(count):
        offset, size, name, length = struct.unpack_from('<QQII', data, 24 + i * 24)
        files[data[strings + name:strings + name + length - 1].decode()] = (offset, size)
    return files


def sarc_members(data):
    assert data[:4] == b'SARC'
    header, size, start = struct.unpack_from('<HxxII', data, 4)
    count = struct.unpack_from('<H', data, header + 6)[0]; names = header + 12 + count * 16
    assert data[names:names + 4] == b'SFNT'; names += 8
    out = {}
    for i in range(count):
        _, attribute, lo, hi = struct.unpack_from('<4I', data, header + 12 + i * 16)
        offset = names + (attribute & 0xffffff) * 4
        out[data[offset:data.index(0, offset, start)].decode()] = (start + lo, start + hi)
    return out


def byml(d):
    if d[:2] != b'YB':
        raise ValueError('not a little-endian BYML')
    keys_off, strs_off, root_off = struct.unpack_from('<III', d, 4)

    def table(off):
        if not off:
            return []
        n = struct.unpack_from('<I', d, off)[0] >> 8
        offs = struct.unpack_from(f'<{n}I', d, off + 4)
        return [d[off + o:d.index(b'\0', off + o)].decode('utf-8', 'replace') for o in offs]

    keys, strs = table(keys_off), table(strs_off)

    def value(kind, raw):
        if kind == 0xA0: return strs[raw]
        if kind == 0xD0: return bool(raw)
        if kind == 0xD1: return struct.unpack('<i', struct.pack('<I', raw))[0]
        if kind == 0xD2: return round(struct.unpack('<f', struct.pack('<I', raw))[0], 6)
        if kind == 0xD3: return raw
        if kind in (0xD4, 0xD5, 0xD6):
            v = struct.unpack_from('<Q', d, raw)[0]
            return struct.unpack('<q' if kind == 0xD4 else '<d', struct.pack('<Q', v))[0] if kind != 0xD5 else v
        if kind in (0xC0, 0xC1): return node(raw)
        if kind == 0xFF: return None
        return f'<type {kind:#x}: {raw:#x}>'

    def node(off):
        kind = d[off]
        n = struct.unpack_from('<I', d, off)[0] >> 8
        if kind == 0xC0:
            types = d[off + 4:off + 4 + n]
            vals = off + 4 + ((n + 3) & ~3)
            return [value(types[i], struct.unpack_from('<I', d, vals + i * 4)[0]) for i in range(n)]
        if kind == 0xC1:
            out = {}
            for i in range(n):
                e = off + 4 + i * 8
                k = int.from_bytes(d[e:e + 3], 'little')
                out[keys[k]] = value(d[e + 3], struct.unpack_from('<I', d, e + 4)[0])
            return out
        return f'<node {kind:#x}>'

    return node(root_off) if root_off else None


class Rom:
    def __init__(self, root=APP):
        self.files = read_index(root / 'runtime-index.bin')
        self.image = open(root / 'romfs.bin', 'rb')
        self.dicts = {}
        for name, (lo, hi) in sarc_members(pack := zstd.decompress(self.raw('Pack/ZsDic.pack.zs'))).items():
            dct = zstd.ZstdDict(pack[lo:hi]); self.dicts[dct.dict_id] = dct

    def raw(self, path):
        offset, size = self.files[path]
        self.image.seek(offset)
        return self.image.read(size)

    def read(self, path):
        data = self.raw(path)
        if path.endswith('.zs'):
            info = zstd.get_frame_info(data)
            data = zstd.decompress(data, zstd_dict=self.dicts.get(info.dictionary_id)) if info.dictionary_id else zstd.decompress(data)
        return data


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cmd'); ap.add_argument('args', nargs='*'); ap.add_argument('-o')
    a = ap.parse_args()
    rom = Rom()
    if a.cmd == 'ls':
        rx = re.compile(a.args[0])
        for p in sorted(rom.files):
            if rx.search(p): print(p)
    elif a.cmd == 'members':
        for m, (lo, hi) in sorted(sarc_members(rom.read(a.args[0])).items()): print(f'{hi - lo:8d} {m}')
    elif a.cmd == 'dump':
        data = rom.read(a.args[0])
        if data[:4] == b'SARC':
            rx = re.compile(a.args[1] if len(a.args) > 1 else '.')
            for m, (lo, hi) in sorted(sarc_members(data).items()):
                if rx.search(m) and data[lo:lo + 2] == b'YB':
                    print(f'### {m}'); print(json.dumps(byml(data[lo:hi]), indent=1, ensure_ascii=False))
        else:
            print(json.dumps(byml(data), indent=1, ensure_ascii=False))
    elif a.cmd == 'grep':
        needle, rx = a.args[0].encode(), re.compile(a.args[1])
        for p in sorted(rom.files):
            if not rx.search(p): continue
            try: data = rom.read(p)
            except Exception as e: print(f'! {p}: {e}', file=sys.stderr); continue
            if needle not in data: continue
            if data[:4] == b'SARC':
                hits = [m for m, (lo, hi) in sarc_members(data).items() if needle in data[lo:hi]]
                print(f'{p}: {", ".join(sorted(hits))}')
            else:
                print(p)
    elif a.cmd == 'get':
        data = rom.read(a.args[0])
        if len(a.args) > 1:
            lo, hi = sarc_members(data)[a.args[1]]; data = data[lo:hi]
        Path(a.o).write_bytes(data)
        print(f'{len(data)} bytes -> {a.o}')


if __name__ == '__main__':
    main()
