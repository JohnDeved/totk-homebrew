#!/usr/bin/env python3
"""update.py: bring the app up to date with upstream, the homebrew library with it. Nothing is merged: the app runs
upstream's own runtime, and the library (built in a second) goes in from outside.

    python3.14 tools/update.py [--bench] [--force] [--no-install] [--app ...] [--upstream ...]

  1. checks: no game running, the upstream checkout clean;
  2. fetches upstream and moves the checkout to origin/main (nothing new: stops, unless --force);
  3. backups of the app, the game data folder and the installed library (APFS clones in ~/Developer/TOTK-backups,
     the last three kept);
  4. the app gets that runtime (upstream's update_runtime.py) and the library (install.py: Info.plist, signature);
  5. check.py runs the app with the library in a session (every mod in, the free camera flying, the Korok map);
  6. --bench: bench.py, the backup (the app as it was) against the app, A B B A; slower than the noise fails.
A failure in steps 4 to 6 puts the backup back -- the app, its library and the upstream checkout as they were (the
updated app stays in the run folder for a look). --no-install does it all and then puts the backup back (an upstream
update tried, not kept). Close the game first."""
import argparse
import datetime
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import check
import install
from session import DATA

APP = Path('/Applications/Tears of the Kingdom.app')
UPSTREAM = Path.home() / 'Developer/MacNativeGames'
WORK = Path.home() / 'Developer/TOTK_build'
BACKUPS = Path.home() / 'Developer/TOTK-backups'
RUNS = Path.home() / 'Developer/TOTK-sync-runs'


def say(text):
    print(f'[update] {text}', flush=True)


def stop(text, code=1):
    say(text); sys.exit(code)


def git(upstream, *args):
    return subprocess.run(['git', '-C', str(upstream), *args], capture_output=True, text=True, check=True).stdout.strip()


def update_runtime(upstream, app, log):
    venv = upstream / 'games/totk/.venv'
    if not venv.exists() and (WORK / 'totk/.venv').exists():
        venv.symlink_to(WORK / 'totk/.venv')
    python = install.info(app).get('MNGBuildPython') or sys.executable
    with open(log, 'w') as f:
        return subprocess.run([python, str(upstream / 'update_runtime.py'), str(app), '--work', str(WORK)], cwd=upstream,
                              stdout=f, stderr=subprocess.STDOUT).returncode == 0


def backup(app, run_name, backups=BACKUPS):
    dest = backups / f'update-{run_name}'
    dest.mkdir(parents=True)
    subprocess.run(['cp', '-Rc', str(app), str(dest / app.name)], check=True)
    subprocess.run(['cp', '-Rc', str(DATA), str(dest / 'TOTK-data')], check=True)
    if install.LIB_HOME.exists():
        shutil.copy2(install.LIB_HOME, dest / install.LIB_HOME.name)
    for old in sorted(p for p in backups.iterdir() if p.name.startswith(('update-', 'sync-')))[:-3]:
        say(f'removing the old backup {old.name}'); shutil.rmtree(old, ignore_errors=True)
    return dest


def restore(app, dest, run, upstream, before):
    """The backup back in place: the app (the updated one kept in the run folder), its library, the checkout."""
    if app.exists():
        subprocess.run(['mv', str(app), str(run / ('updated ' + app.name))], check=True)
    subprocess.run(['cp', '-Rc', str(dest / app.name), str(app)], check=True)
    saved = dest / install.LIB_HOME.name
    if saved.exists():
        tmp = install.LIB_HOME.with_suffix('.dylib.new'); shutil.copy2(saved, tmp); tmp.replace(install.LIB_HOME)
    else:
        install.LIB_HOME.unlink(missing_ok=True)   # the app had none
    subprocess.run([install.LSREGISTER, '-f', str(app)], check=False)
    git(upstream, 'checkout', '-q', '--detach', before)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--app', type=Path, default=APP)
    ap.add_argument('--upstream', type=Path, default=UPSTREAM)
    ap.add_argument('--bench', action='store_true', help='benchmark the updated app against the backup')
    ap.add_argument('--force', action='store_true', help='go on when upstream has nothing new (the library changed)')
    ap.add_argument('--no-install', action='store_true', help='try the update, then put the backup back')
    ap.add_argument('--backups', type=Path, default=BACKUPS, help='where the backups go (the last three kept)')
    a = ap.parse_args()
    run_name = datetime.datetime.now().strftime('%Y%m%d-%H%M%S')
    run = RUNS / f'update-{run_name}'; run.mkdir(parents=True)
    say(f'run folder {run}')

    # 1. checks
    if install.game_running():
        stop('a game is running: close it first')
    if git(a.upstream, 'status', '--porcelain', '--untracked-files=no'):
        stop(f'{a.upstream} has changes of its own: it must be upstream as it is')

    # 2. upstream
    before = git(a.upstream, 'rev-parse', 'HEAD')
    say('fetching upstream'); git(a.upstream, 'fetch', '-q', 'origin')
    new = int(git(a.upstream, 'rev-list', '--count', 'HEAD..origin/main'))
    if not new and not a.force:
        stop('up to date with upstream: nothing to do (--force updates and checks anyway)', 0)
    git(a.upstream, 'checkout', '-q', '--detach', 'origin/main')
    head = git(a.upstream, 'rev-parse', '--short=7', 'HEAD')
    say(f'{new} upstream commits: the checkout is at {head}' if new else f'nothing new upstream (--force): {head}')

    # 3. backup
    had_lib = bool(install.info(a.app).get('LSEnvironment', {}).get(install.KEY))
    dest = backup(a.app, run_name, a.backups)
    say(f'backups: {dest}')

    def fail(text):
        restore(a.app, dest, run, a.upstream, before)
        stop(text + f'; the backup is back in place (the app, its library, the checkout at {before[:7]}); the updated app is in {run}')

    # 4. update and install
    say('updating the app (update_runtime.py)')
    if not update_runtime(a.upstream, a.app, run / 'update-app.log'):
        fail(f'the app\'s update failed ({run / "update-app.log"})')
    try:
        lib = install.install(a.app, a.upstream)
    except SystemExit as e:
        fail(str(e))

    # 5. check
    say('checking the mods in a session (about 3 minutes)')
    r = check.run(a.app, run / 'check', lib)
    if not r['passed']:
        fail('the check failed: ' + ', '.join(k for k, v in r['checks'].items() if not v) + f' ({run / "check/result.json"})')

    # 6. benchmark
    if a.bench:
        say('benchmark: the backup against the updated app, A B B A (about 25 minutes)')
        cmd = [sys.executable, str(HERE / 'bench.py'), '--a', str(dest / a.app.name), '--b', str(a.app), '--out', str(run / 'bench'),
               '--upstream', str(a.upstream), '--b-env', f'DYLD_INSERT_LIBRARIES={lib}']
        if had_lib and (dest / install.LIB_HOME.name).exists():
            cmd += ['--a-env', f'DYLD_INSERT_LIBRARIES={dest / install.LIB_HOME.name}']   # the library the app had
        if subprocess.run(cmd).returncode:
            fail(f'the benchmark did not pass ({run / "bench/result.json"})')

    if a.no_install:
        restore(a.app, dest, run, a.upstream, before)
        stop(f'checks passed with upstream {head}; --no-install: the backup is back in place', 0)
    say(f'done: the app runs upstream {head} with the homebrew library. The backup is {dest}')


if __name__ == '__main__':
    main()
