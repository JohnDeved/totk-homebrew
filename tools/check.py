#!/usr/bin/env python3
"""check.py: the homebrew library on an app, in a scripted session (session.py).

    python3.14 tools/check.py --app "<Tears of the Kingdom.app>" --out <folder> [--lib build/libtotk-homebrew.dylib] [--off mod,...]

Loads the newest save with the library injected (DYLD_INSERT_LIBRARIES; the installed app gets it from its Info.plist
instead), then: the HUD; the map zoomed in and moved left (Koroks, found ones checked); the free camera on (the command
file), a climb and a fast flight through the game's own controller input, a look down, off again; with the free camera
flying Link must not move. Checks the log: every mod's start line, the summary, the free camera taking and letting go of
the gameplay camera, no failure line. Screenshots stay in the folder; result.json too. Exit 0 when every check passed."""
import argparse
import json
import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from session import DATA, Session, game_running

ROOT = Path(__file__).resolve().parents[1]
MODS = ['freecam', 'freecam_map', 'freecam_world', 'cart_surf', 'korok_map', 'korok_minimap', 'ps_prompts', 'bow_trigger']
STARTUP = {
    'freecam': r'\[freecam\] ready: camera hook',
    'freecam_map': r'\[freecam\] the minimap follows the free camera',
    'freecam_world': r'\[freecam\] the world loads around the free camera',
    'cart_surf': r'1\.4\.3 cart surfing: no shield wear',
    'korok_map': r'1\.4\.3 Korok map: every Korok on the map',
    'korok_minimap': r'1\.4\.3 Korok map: on the minimap too',
    'bow_trigger': r"\[homebrew\] bow trigger: the DualSense's R2 bowstring builds up",
}
PS_PROMPTS = r"\[homebrew\] PlayStation prompts: the icon mod's own buttons"
FAILURE = r'(?m)^\[totk\] FAIL|fatal error|Assertion failed|\[homebrew\] .*(no writable view|no room for veneers|no veneer space|not written)'


def run(app, out, lib, off=(), prompts=None, env_extra=None, layout_text=None):
    out = Path(out).resolve()
    controls = out.parent / (out.name + '-settings')
    controls.mkdir(parents=True, exist_ok=True)
    (controls / 'homebrew-mods.txt').write_text(('+'.join(off) if off else 'none') + '\n')
    if prompts:
        (controls / 'prompt-icons.txt').write_text(prompts + '\n')
    layout = controls / 'controls.txt'
    if layout_text:
        layout.write_text(layout_text.replace('\\n', '\n') + '\n')
    elif layout.exists():
        layout.unlink()
    commands = out.parent / (out.name + '-commands.txt')
    commands.write_text('')
    env = {'DYLD_INSERT_LIBRARIES': str(Path(lib).resolve()), 'TOTK_HOMEBREW_INPUT': str(commands)} if lib else {'TOTK_HOMEBREW_INPUT': str(commands)}
    env.update(env_extra or {})
    s = Session(app, out, env=env, purpose='homebrew library check', controls_dir=controls)
    def hb(line):
        with commands.open('a') as f:
            f.write(line + '\n')
    checks, shots = {}, []
    try:
        checks['save loaded'] = s.loaded()
        if checks['save loaded']:
            def shot(name, wait=2.0):
                path = out / f'{name}.png'; s.send(f'shot {path}', wait); shots.append(path)
            shot('01-hud')
            s.send('key 48 150', 4); shot('02-map')                                       # the map
            s.send('key 126 1500', 3); s.send('key 126 1200', 3); s.send('key 0 4000', 6)  # zoomed in, moved left
            shot('03-koroks')
            s.send('key 48 150', 4)                                                       # map closed
            hb('freecam'); time.sleep(1.5); s.send('key 126 300', 1)                      # free camera on, look up
            s.send('down 13'); s.send('down 49', 8); s.send('up 13'); s.send('up 49', 1)  # forward and up (W, Space)
            s.send('key 125 1000', 12); shot('04-flying')                                # look down
            hb('freecam'); time.sleep(10); shot('05-back')                                # back to Link
            hb('state'); time.sleep(1)
    finally:
        s.close()
        time.sleep(2)
    log = s.text()
    for mod in STARTUP:
        checks[f'{mod} installed'] = bool(re.search(STARTUP[mod], log))
    icon_mod = (DATA / 'mods/v143/Font/Font.Nin_NX_NVN.bfarc.zs').is_file()
    if icon_mod:
        checks['ps_prompts installed'] = bool(re.search(PS_PROMPTS, log))
    m = re.search(r'\[homebrew\] (\d+) of (\d+) mods in this session, (\d+) switched on', log)
    expected = [mod for mod in MODS if mod != 'ps_prompts' or icon_mod]
    checks['homebrew summary'] = bool(m) and int(m.group(1)) == int(m.group(2)) == len(expected) and \
        int(m.group(3)) == len([mod for mod in expected if mod not in off])
    if 'freecam' in off:
        checks['free camera stays off'] = 'switched off in the Homebrew menu' in log and '[freecam] on at' not in log
    else:
        checks['free camera on'] = '[freecam] on at' in log
        checks['free camera drives the camera'] = 'driving the gameplay camera' in log
        on = re.search(r'\[freecam\] on at (\S+) (\S+) (\S+),', log); gone = re.search(r'(?m)^\[freecam\] off at (\S+) (\S+) (\S+)', log)
        checks['free camera off'] = bool(gone)
        checks['free camera flew (> 20 m)'] = bool(on and gone) and \
            sum((float(a) - float(b)) ** 2 for a, b in zip(on.groups(), gone.groups())) ** 0.5 > 20
    checks['no failure line'] = not re.search(FAILURE, log)
    checks['screenshots'] = all(p.is_file() and p.stat().st_size > 10000 for p in shots) if shots else False
    result = dict(app=str(app), lib=str(lib), off=list(off), passed=all(checks.values()), checks=checks, screenshots=[str(p) for p in shots])
    (out / 'result.json').write_text(json.dumps(result, indent=1) + '\n')
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--app', required=True)
    ap.add_argument('--out', required=True)
    ap.add_argument('--lib', default=str(ROOT / 'build/libtotk-homebrew.dylib'), help='injected for the session; "" when the app has it already')
    ap.add_argument('--off', default='', help='mods switched off at start: ' + ', '.join(MODS))
    ap.add_argument('--prompts', help="the session's button prompts (prompt-icons.txt: playstation, keyboard ...)")
    ap.add_argument('--env', action='append', default=[], help='NAME=value for the session (repeatable)')
    ap.add_argument('--controls', help='the session\'s controls.txt text (\\n between lines), e.g. "south = b\\neast = a"')
    a = ap.parse_args()
    off = [m for m in a.off.split(',') if m]
    for m in off:
        if m not in MODS:
            raise SystemExit(f'--off: no mod {m}')
    if game_running():
        raise SystemExit('a game is running: close it first (the check needs the game slot)')
    r = run(a.app, a.out, a.lib, off, a.prompts, dict(e.split('=', 1) for e in a.env), a.controls)
    for k, v in r['checks'].items():
        print(f"{'ok  ' if v else 'FAIL'} {k}")
    print('passed' if r['passed'] else 'FAILED', '-', Path(a.out) / 'result.json')
    sys.exit(0 if r['passed'] else 1)


if __name__ == '__main__':
    main()
