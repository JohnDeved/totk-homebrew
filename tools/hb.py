#!/usr/bin/env python3
"""hb.py: build, install, check, benchmark and update the homebrew library.

  install [--app A] [--remove]   build, copy to LIB_HOME, name it in the app's Info.plist (LSEnvironment), sign again
  check --app A --out DIR [--lib L] [--prompts playstation] [--controls "south = a\\neast = b"]
                                 a scripted session with the library: every mod in, the free camera flying (and back)
  update [--bench] [--force] [--no-install] [--app A] [--backups DIR]
                                 upstream's latest into the app: backup, update_runtime.py, install, check (and bench);
                                 any failure puts the backup back; --no-install: try it, then put the backup back
  bench --a A --b B [--a-env K=V] [--b-env K=V]   A B B A on a fixed route; fails when B is slower than the noise"""
import argparse, datetime, json, math, os, plistlib, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path

ROOT, HOME = Path(__file__).resolve().parents[1], Path.home()
APP, UPSTREAM, WORK = Path('/Applications/Tears of the Kingdom.app'), HOME / 'Developer/MacNativeGames', HOME / 'Developer/TOTK_build'
DATA = HOME / 'Library/Application Support/MacNativeGames/TOTK'
LIB_HOME, BACKUPS, RUNS = DATA / 'homebrew/libtotk-homebrew.dylib', HOME / 'Developer/TOTK-backups', HOME / 'Developer/TOTK-sync-runs'
LSREGISTER = '/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister'
MODS = ['freecam', 'freecam_map', 'freecam_world', 'cart_surf', 'korok_map', 'korok_minimap', 'ps_prompts', 'bow_trigger']
run = lambda *a, **k: subprocess.run([str(x) for x in a], **k)
info = lambda app: plistlib.loads((Path(app) / 'Contents/Info.plist').read_bytes())
game_running = lambda: run('pgrep', '-q', '-f', 'build/totk-native|MacOS/TOTK').returncode == 0


def say(text, code=None):
    print(f'[hb] {text}', flush=True)
    if code is not None: sys.exit(code)


# ---- install ----
def set_lib(app, value):   # LSEnvironment DYLD_INSERT_LIBRARIES (None: out); signed again as upstream signs, when it changed
    path = Path(app) / 'Contents/Info.plist'; plist = plistlib.loads(path.read_bytes()); env = dict(plist.get('LSEnvironment') or {})
    if env.get('DYLD_INSERT_LIBRARIES') == value: return
    env.pop('DYLD_INSERT_LIBRARIES', None) if value is None else env.update(DYLD_INSERT_LIBRARIES=value)
    plist['LSEnvironment'] = env; path.write_bytes(plistlib.dumps(plist))
    run('codesign', '--force', '--sign', '-', f'-r=designated => identifier "{plist["CFBundleIdentifier"]}"', app, check=True, capture_output=True)
    if run('codesign', '--verify', '--strict', app, capture_output=True).returncode: say(f'{app}: the signature does not verify', 1)
    run(LSREGISTER, '-f', app)


def install(app, remove=False):
    if remove: set_lib(app, None); return say(f'{app}: the library is out')
    if run('make', cwd=ROOT).returncode: say('the library does not build', 1)
    LIB_HOME.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(ROOT / 'build/libtotk-homebrew.dylib', LIB_HOME.with_suffix('.new')); LIB_HOME.with_suffix('.new').replace(LIB_HOME)
    set_lib(app, str(LIB_HOME)); say(f'{app}: loads {LIB_HOME}')
    return LIB_HOME


# ---- check: a scripted session (a copy of the newest save, the app's shader cache, the library injected) ----
def check(app, out, lib=LIB_HOME, prompts=None, controls=None):
    out = Path(out).resolve(); shutil.rmtree(out, ignore_errors=True); (out / 'settings').mkdir(parents=True)
    root = Path(app) / 'Contents/Resources/totk'
    (out / 'settings/homebrew-mods.txt').write_text('none\n')
    if prompts: (out / 'settings/prompt-icons.txt').write_text(prompts + '\n')
    if controls: (out / 'settings/controls.txt').write_text(controls.replace('\\n', '\n') + '\n')
    shutil.copytree(DATA / 'profile', out / 'profile', symlinks=True)
    chain = next(p for p in (root / 'build/shader-cache').iterdir() if p.name.startswith('rt-'))
    run('cp', '-Rc', chain, out / 'cache', check=True)
    inp, cmds, log = out / 'input.txt', out / 'commands.txt', out / 'game.log'
    inp.write_text(''); cmds.write_text('')
    env = dict(os.environ, TOTK_PROFILE_DIR=out / 'profile', TOTK_SHADER_CACHE=out / 'cache', TOTK_GAME_SLOT_DIR=DATA / 'game-slot',
               TOTK_ROMFS_PROOF_DIR=DATA, TOTK_SHARED_FONTS='extracted/firmware/shared-fonts', TOTK_INPUT_FILE=inp,
               TOTK_SHADER_CONTRIB=out / 'contrib.txt', TOTK_SLOT_OWNER='homebrew', TOTK_SLOT_PURPOSE='homebrew check', TOTK_AUTOLOAD=1,
               TOTK_GPU_ALLOW_SUBMIT=1, TOTK_GPU_WIDEN=1, TOTK_GPU_BLOCKRT=1, TOTK_GPU_MIDCLEAR=1, TOTK_RENDER_RES='1920x1080',
               TOTK_OUTPUT_RES='1920x1080', TOTK_IGNORE_USER_INPUT=1, TOTK_CONTROLS=out / 'settings/controls.txt',
               TOTK_ROMFS_MODS=DATA / 'mods/v143', TOTK_HOMEBREW_INPUT=cmds, DYLD_INSERT_LIBRARIES=lib)
    env.pop('TOTK_SURVEY', None)
    version = next(p.name for p in sorted((root / 'rewritten').iterdir()) if p.is_dir())
    proc = subprocess.Popen([root / 'build/totk-native', f'rewritten/{version}', 'boot'], cwd=root, env={k: str(v) for k, v in env.items()},
                            stdout=open(log, 'w'), stderr=subprocess.STDOUT, start_new_session=True)
    def send(f, line, wait=0.0):
        with open(f, 'a') as h: h.write(line + '\n')
        time.sleep(wait)
    end = time.time() + 900
    while time.time() < end and proc.poll() is None and '[autoload] load started' not in log.read_text(errors='replace'): time.sleep(1)
    loaded = '[autoload] load started' in log.read_text(errors='replace')
    try:
        if loaded:
            time.sleep(45)
            send(inp, 'key 48 150', 4); send(inp, f'shot {out / "map.png"}', 3); send(inp, 'key 48 150', 4)   # the map's prompts
            send(cmds, 'freecam', 1.5); send(inp, 'down 13'); send(inp, 'down 49', 8); send(inp, 'up 13'); send(inp, 'up 49', 1)
            send(cmds, 'freecam', 8)
    finally:
        if proc.poll() is None:
            send(inp, 'close')
            try: proc.wait(30)
            except subprocess.TimeoutExpired: proc.kill()
    text = log.read_text(errors='replace')
    expected = [m for m in MODS if m != 'ps_prompts' or (DATA / 'mods/v143/Font/Font.Nin_NX_NVN.bfarc.zs').is_file()]
    on, off = re.search(r'\[freecam\] on at (\S+) (\S+) (\S+)', text), re.search(r'(?m)^\[freecam\] off at (\S+) (\S+) (\S+)', text)
    checks = {'save loaded': loaded, **{f'{m} in': f'[homebrew] {m} in' in text for m in expected},
              'summary': f'[homebrew] {len(expected)} of 8 mods in this session, {len(expected)} switched on' in text,
              'free camera drives the camera': 'driving the gameplay camera' in text,
              'free camera flew > 20 m and let go': bool(on and off) and math.dist(map(float, on.groups()), map(float, off.groups())) > 20,
              'no failure line': not re.search(r'(?m)^\[totk\] FAIL|fatal error|Assertion failed|not 1\.4\.3\'s|no veneer space|no 1\.4\.3 main', text),
              'map screenshot': (out / 'map.png').is_file()}
    result = dict(app=str(app), passed=all(checks.values()), checks=checks)
    (out / 'result.json').write_text(json.dumps(result, indent=1) + '\n')
    return result


# ---- bench: four orbits over towns and a flight over Hyrule Field (start heights measured), upstream's bench_run.py ----
def route():
    look = lambda e, a: [round(c / math.dist(a, e), 5) for c in (a[0] - e[0], a[1] - e[1], a[2] - e[2])]
    key = lambda t, eye, fwd: dict(time=t, pos=[round(v, 2) for v in eye], forward=fwd, up=[0, 1, 0], fov=round(math.radians(50), 5))
    def orbit(name, c, r, h):
        eyes = [(math.radians(360 * i / 8), i) for i in range(9)]
        return dict(name=name, player_start=list(c), keyframes=[key(40 * i / 8, e, look(e, [c[0], c[1] + 10, c[2]])) for a, i in eyes
                    for e in [[c[0] + r * math.cos(a), c[1] + h, c[2] + r * math.sin(a)]]])
    def fly(name, s, a, b, h):
        return dict(name=name, player_start=list(s), keyframes=[key(40 * u, e, look(e, [e[0] + b[0] - a[0], s[1], e[2] + b[1] - a[1]]))
                    for u in [i / 8 for i in range(9)] for e in [[a[0] + (b[0] - a[0]) * u, s[1] + h, a[1] + (b[1] - a[1]) * u]]])
    return [orbit('Kakariko', (1817.0, 218.4, 988.0), 150, 55), orbit('Korok Forest', (411.0, 249.8, -2171.0), 130, 70),
            orbit('Hateno', (3545.0, 252.9, 2090.0), 180, 60), orbit('Plains', (865.0, 115.5, 811.1), 140, 45),
            fly('Hyrule Field', (339.0, 145.8, 1095.0), (339.0, 1095.0), (60.0, 760.0), 45)]


def bench_one(app, out, env, upstream):   # in a child process: bench_run exits on failure
    sys.path.insert(0, str(Path(upstream) / 'games/totk/scripts')); import bench_run
    bench_run.SCENE_HOUR.update({'Hateno': 15, 'Hyrule Field': 10, 'Plains': 12}); bench_run.find_clock = lambda s, attempts=8: None
    f = tempfile.NamedTemporaryFile('w', suffix='.json', delete=False); json.dump(route(), f); f.close()
    sys.argv = ['bench_run.py', '--app', app, '--out', out, '--route-file', f.name, '--scenes', 'all', '--save', 'own', '--env', 'TOTK_UNCAPPED_HZ=240',
                '--env', f'TOTK_ROMFS_MODS={DATA / "mods/v143"}', '--env', 'TOTK_IGNORE_USER_INPUT=1'] + [x for e in env for x in ('--env', e)]
    bench_run.main()


def bench(a, b, out, a_env=(), b_env=(), upstream=UPSTREAM):
    out = Path(out); out.mkdir(parents=True, exist_ok=True); total = {'A': [], 'B': []}
    for label, app, env in [('A1', a, a_env), ('B1', b, b_env), ('B2', b, b_env), ('A2', a, a_env)]:
        say(f'benchmark {label}: {app}')
        if run(sys.executable, __file__, '_bench_one', app, out / label, upstream, *env).returncode: say(f'benchmark {label} failed ({out / label})', 2)
        total[label[0]].append(next(r for r in json.loads((out / label / 'report.json').read_text()) if r['segment'] == 'Total'))
    avg = lambda side, k: sum(r[k] for r in total[side]) / len(total[side])
    passed = avg('B', 'avg_fps') >= 0.92 * avg('A', 'avg_fps') and avg('B', 'low_1') >= 0.8 * avg('A', 'low_1')
    say(f"route: A {avg('A', 'avg_fps'):.1f} FPS (1% low {avg('A', 'low_1'):.1f}), B {avg('B', 'avg_fps'):.1f} (1% low {avg('B', 'low_1'):.1f}): "
        f"{'passed' if passed else 'B is slower than the noise allows'}")
    return passed


# ---- update ----
def update(app, bench_too, force, no_install, backups):
    git = lambda *a: run('git', '-C', UPSTREAM, *a, capture_output=True, text=True, check=True).stdout.strip()
    name = datetime.datetime.now().strftime('%Y%m%d-%H%M%S'); runs = RUNS / f'update-{name}'; runs.mkdir(parents=True)
    if game_running(): say('a game is running: close it first', 1)
    if git('status', '--porcelain', '--untracked-files=no'): say(f'{UPSTREAM} has changes of its own', 1)
    before = git('rev-parse', 'HEAD'); git('fetch', '-q', 'origin'); new = int(git('rev-list', '--count', 'HEAD..origin/main'))
    if not new and not force: say('up to date with upstream (--force updates and checks anyway)', 0)
    git('checkout', '-q', '--detach', 'origin/main'); head = git('rev-parse', '--short=7', 'HEAD'); say(f'{new} upstream commits: {head}')
    dest = backups / f'update-{name}'; dest.mkdir(parents=True); had_lib = 'DYLD_INSERT_LIBRARIES' in (info(app).get('LSEnvironment') or {})
    run('cp', '-Rc', app, dest / app.name, check=True); run('cp', '-Rc', DATA, dest / 'TOTK-data', check=True)
    if LIB_HOME.exists(): shutil.copy2(LIB_HOME, dest / LIB_HOME.name)
    for old in sorted(p for p in backups.iterdir() if p.name.startswith(('update-', 'sync-')))[:-3]: shutil.rmtree(old, ignore_errors=True)
    def restore(text, code=1):
        if app.exists(): run('mv', app, runs / f'updated {app.name}', check=True)
        run('cp', '-Rc', dest / app.name, app, check=True)
        shutil.copy2(dest / LIB_HOME.name, LIB_HOME) if (dest / LIB_HOME.name).exists() else LIB_HOME.unlink(missing_ok=True)
        run(LSREGISTER, '-f', app); git('checkout', '-q', '--detach', before)
        say(f'{text}; the backup is back in place ({dest})', code)
    venv = UPSTREAM / 'games/totk/.venv'
    if not venv.exists(): venv.symlink_to(WORK / 'totk/.venv')
    with open(runs / 'update-app.log', 'w') as f:
        if run(info(app).get('MNGBuildPython') or sys.executable, UPSTREAM / 'update_runtime.py', app, '--work', WORK, cwd=UPSTREAM, stdout=f, stderr=f).returncode:
            restore(f'the app\'s update failed ({runs / "update-app.log"})')
    lib = install(app)
    r = check(app, runs / 'check', lib)
    if not r['passed']: restore('the check failed: ' + ', '.join(k for k, v in r['checks'].items() if not v))
    a_env = [f'DYLD_INSERT_LIBRARIES={dest / LIB_HOME.name}'] if had_lib and (dest / LIB_HOME.name).exists() else []
    if bench_too and not bench(dest / app.name, app, runs / 'bench', a_env, [f'DYLD_INSERT_LIBRARIES={lib}']): restore('the benchmark did not pass')
    if no_install: restore(f'upstream {head} passed; --no-install', 0)
    say(f'done: upstream {head} with the library; the backup is {dest}')


if __name__ == '__main__':
    if sys.argv[1:2] == ['_bench_one']: bench_one(*sys.argv[2:5], sys.argv[5:]); sys.exit(0)
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter); sub = ap.add_subparsers(dest='cmd', required=True)
    for cmd, opts in {'install': '--app --remove!', 'check': '--app* --out* --lib --prompts --controls', 'update': '--app --bench! --force! --no-install! --backups',
                      'bench': '--a* --b* --out --a-env+ --b-env+'}.items():
        p = sub.add_parser(cmd)
        for o in opts.split():
            name = o.rstrip('*!+'); dflt = {'--app': APP, '--lib': LIB_HOME, '--backups': BACKUPS, '--out': RUNS / 'bench'}.get(name)
            if o.endswith('!'): p.add_argument(name, action='store_true')
            elif o.endswith('+'): p.add_argument(name, action='append', default=[])
            else: p.add_argument(name, required=o.endswith('*'), default=None if o.endswith('*') else dflt, type=Path if name in ('--app', '--out', '--lib', '--backups', '--a', '--b') else str)
    a = ap.parse_args()
    if a.cmd != 'bench' and game_running(): say('a game is running: close it first', 1)
    if a.cmd == 'install': install(a.app, a.remove)
    elif a.cmd == 'check':
        r = check(a.app, a.out, a.lib, a.prompts, a.controls)
        for k, v in r['checks'].items(): print(f"{'ok  ' if v else 'FAIL'} {k}")
        say('passed' if r['passed'] else 'FAILED', 0 if r['passed'] else 1)
    elif a.cmd == 'update': update(a.app, a.bench, a.force, a.no_install, a.backups)
    else: sys.exit(0 if bench(a.a, a.b, a.out, a.a_env, a.b_env) else 1)
