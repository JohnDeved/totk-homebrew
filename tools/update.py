#!/usr/bin/env python3
"""update.py: bring the app up to date with upstream, the homebrew library with it. Nothing is merged: the app runs
upstream's own runtime, and the library (built in seconds) goes in from outside.

    python3.14 tools/update.py [--bench] [--force] [--no-install] [--app ...] [--test-app ...] [--upstream ...]

  1. checks: no game running, the upstream checkout clean;
  2. fetches upstream and moves the checkout to origin/main (nothing new: stops, unless --force);
  3. the test copy (an APFS clone of the app, made when missing) gets that runtime (upstream's update_runtime.py);
  4. the library is built (it needs nothing of upstream: a second);
  5. check.py runs the test copy with the library in a session (every mod in, the free camera flying, the Korok map);
  6. --bench: bench.py, the app as it is against the test copy with the library, A B B A; slower than the noise stops;
  7. backups of the app, the game data folder and the installed library (APFS clones, the last three kept);
     the app updated (update_runtime.py) and the library installed (install.py: Info.plist, signature);
     --no-install stops before this step.
A failure before step 7 changes nothing of the app (the checkout goes back to where it was). Close the game first.
To go back: move the app aside and copy a backup back (cp -Rc <backup>/"Tears of the Kingdom.app" /Applications/)."""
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

ROOT = HERE.parent
APP = Path('/Applications/Tears of the Kingdom.app')
TEST_APP = Path.home() / 'Developer/TOTK-next/Tears of the Kingdom.app'
UPSTREAM = Path.home() / 'Developer/MacNativeGames-upstream'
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


def backup(app, run_name):
    dest = BACKUPS / f'update-{run_name}'
    dest.mkdir(parents=True)
    subprocess.run(['cp', '-Rc', str(app), str(dest / app.name)], check=True)
    subprocess.run(['cp', '-Rc', str(DATA), str(dest / 'TOTK-data')], check=True)
    if install.LIB_HOME.exists():
        shutil.copy2(install.LIB_HOME, dest / install.LIB_HOME.name)
    for old in sorted(p for p in BACKUPS.iterdir() if p.name.startswith(('update-', 'sync-')))[:-3]:
        say(f'removing the old backup {old.name}'); shutil.rmtree(old, ignore_errors=True)
    return dest


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--app', type=Path, default=APP)
    ap.add_argument('--test-app', type=Path, default=TEST_APP)
    ap.add_argument('--upstream', type=Path, default=UPSTREAM)
    ap.add_argument('--bench', action='store_true', help='benchmark the test copy against the app first')
    ap.add_argument('--force', action='store_true', help='go on when upstream has nothing new (the library changed)')
    ap.add_argument('--no-install', action='store_true')
    a = ap.parse_args()
    run_name = datetime.datetime.now().strftime('%Y%m%d-%H%M%S')
    run = RUNS / f'update-{run_name}'; run.mkdir(parents=True)
    say(f'run folder {run}')

    # 1. checks
    if install.game_running():
        stop('a game is running: close it first')
    if git(a.upstream, 'status', '--porcelain', '--untracked-files=no'):
        stop(f'{a.upstream} has changes of its own: it must be upstream as it is')
    if a.test_app.resolve() == a.app.resolve():
        stop('--test-app must be its own app')

    # 2. upstream
    before = git(a.upstream, 'rev-parse', 'HEAD')
    say('fetching upstream'); git(a.upstream, 'fetch', '-q', 'origin')
    new = int(git(a.upstream, 'rev-list', '--count', 'HEAD..origin/main'))
    if not new and not a.force:
        stop('up to date with upstream: nothing to do (--force updates and checks anyway)', 0)
    git(a.upstream, 'checkout', '-q', '--detach', 'origin/main')
    head = git(a.upstream, 'rev-parse', '--short=7', 'HEAD')
    say(f'{new} upstream commits: the checkout is at {head}' if new else f'nothing new upstream (--force): {head}')

    def fail(text):
        git(a.upstream, 'checkout', '-q', '--detach', before)
        stop(text + f'; the upstream checkout is back at {before[:7]}, the app unchanged')

    # 3. the test copy
    if not a.test_app.exists():
        say(f'making the test copy {a.test_app} (an APFS clone)')
        a.test_app.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(['cp', '-Rc', str(a.app), str(a.test_app)], check=True)
        install.set_entry(a.test_app, None) and install.sign(a.test_app)   # the test copy gets the library per session
    say('updating the test copy (update_runtime.py)')
    if not update_runtime(a.upstream, a.test_app, run / 'update-test.log'):
        fail(f'the test copy\'s update failed ({run / "update-test.log"})')

    # 4. the library
    say('building the library')
    try:
        lib = install.build(a.upstream)
    except SystemExit as e:
        fail(str(e))

    # 5. check
    say('checking the mods in a session on the test copy (about 3 minutes)')
    r = check.run(a.test_app, run / 'check', lib)
    if not r['passed']:
        fail('the check failed: ' + ', '.join(k for k, v in r['checks'].items() if not v) + f' ({run / "check/result.json"})')

    # 6. benchmark
    if a.bench:
        say('benchmark: the app against the test copy with the library, A B B A (about 25 minutes)')
        cmd = [sys.executable, str(HERE / 'bench.py'), '--a', str(a.app), '--b', str(a.test_app), '--out', str(run / 'bench'),
               '--upstream', str(a.upstream), '--b-env', f'DYLD_INSERT_LIBRARIES={lib}']
        if install.info(a.app).get('LSEnvironment', {}).get(install.KEY):
            cmd += ['--a-env', f'DYLD_INSERT_LIBRARIES={install.LIB_HOME}']   # the app's own library, as it starts
        if subprocess.run(cmd).returncode:
            fail(f'the benchmark did not pass ({run / "bench/result.json"})')

    if a.no_install:
        stop(f'checks passed; --no-install: the app is unchanged (the upstream checkout stays at {head})', 0)

    # 7. backup, update, install
    dest = backup(a.app, run_name)
    say(f'backups: {dest}')
    say('updating the app (update_runtime.py)')
    if not update_runtime(a.upstream, a.app, run / 'update-app.log'):
        stop(f'the app\'s update failed ({run / "update-app.log"}); update_runtime.py put the old one back if it could; the backup is {dest}')
    install.install(a.app, a.upstream, lib)
    say(f'done: the app runs upstream {head} with the homebrew library. To go back: move the app aside and '
        f'cp -Rc "{dest / a.app.name}" /Applications/')


if __name__ == '__main__':
    main()
