#!/usr/bin/env python3
"""install.py: put the homebrew library into an app (or take it out).

    python3.14 tools/install.py [--app "/Applications/Tears of the Kingdom.app"] [--upstream <checkout>] [--remove]

Builds the library against the upstream checkout the app's runtime comes from (make UPSTREAM=...), copies it to
~/Library/Application Support/MacNativeGames/TOTK/homebrew/libtotk-homebrew.dylib (outside the app, so an app update
keeps it), names it in the app's Info.plist (LSEnvironment DYLD_INSERT_LIBRARIES: macOS loads it into the game when
the app starts), signs the app again as upstream's builder does (ad hoc, designated requirement the bundle id, so
privacy grants stay) and has Launch Services read it again. --remove takes the entry out (the file stays)."""
import argparse
import plistlib
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
APP = Path('/Applications/Tears of the Kingdom.app')
UPSTREAM = Path.home() / 'Developer/MacNativeGames-upstream'
LIB_HOME = Path.home() / 'Library/Application Support/MacNativeGames/TOTK/homebrew/libtotk-homebrew.dylib'
LSREGISTER = '/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister'
KEY = 'DYLD_INSERT_LIBRARIES'


def say(text):
    print(f'[install] {text}', flush=True)


def build(upstream):
    r = subprocess.run(['make', f'UPSTREAM={upstream}'], cwd=ROOT, capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(f'[install] the library does not build against {upstream}:\n{r.stdout}{r.stderr}')
    return ROOT / 'build/libtotk-homebrew.dylib'


def info(app):
    return plistlib.loads((Path(app) / 'Contents/Info.plist').read_bytes())


def sign(app):
    bid = info(app).get('CFBundleIdentifier')
    req = [f'-r=designated => identifier "{bid}"'] if bid else []
    subprocess.run(['codesign', '--force', '--sign', '-', *req, str(app)], check=True, capture_output=True)
    if subprocess.run(['codesign', '--verify', '--strict', str(app)], capture_output=True).returncode:
        raise SystemExit(f'[install] {app}: the signature does not verify after signing')
    subprocess.run([LSREGISTER, '-f', str(app)], check=False)


def set_entry(app, value):
    """LSEnvironment DYLD_INSERT_LIBRARIES = value (None: removed); the other entries stay. 1 when it changed."""
    path = Path(app) / 'Contents/Info.plist'
    plist = plistlib.loads(path.read_bytes())
    env = dict(plist.get('LSEnvironment') or {})
    if env.get(KEY) == value or (value is None and KEY not in env):
        return 0
    if value is None:
        env.pop(KEY)
    else:
        env[KEY] = value
    plist['LSEnvironment'] = env
    path.write_bytes(plistlib.dumps(plist))
    return 1


def install(app, upstream, lib=None):
    """The library built (or lib), copied to LIB_HOME, named in the app; returns the copied path."""
    lib = Path(lib) if lib else build(upstream)
    commit = info(app).get('MNGSourceCommit', '')
    head = subprocess.run(['git', '-C', str(upstream), 'rev-parse', '--short=7', 'HEAD'], capture_output=True, text=True).stdout.strip()
    if commit and head and not commit.startswith(head) and not head.startswith(commit[:7]):
        say(f'note: the app runs upstream {commit[:7]}, the library is built against {head}: the PlayStation prompts stay off until they match')
    LIB_HOME.parent.mkdir(parents=True, exist_ok=True)
    tmp = LIB_HOME.with_suffix('.dylib.new')
    shutil.copy2(lib, tmp)
    tmp.replace(LIB_HOME)   # a running game keeps the file it loaded
    if set_entry(app, str(LIB_HOME)):
        sign(app)
        say(f'{app}: loads {LIB_HOME} at start (Info.plist LSEnvironment, signed again)')
    else:
        say(f'{app}: already loads {LIB_HOME}; the library file is new')
    return LIB_HOME


def remove(app):
    if set_entry(app, None):
        sign(app)
        say(f'{app}: no longer loads the homebrew library (the file stays at {LIB_HOME})')
    else:
        say(f'{app}: it did not load the library')


def game_running():
    return subprocess.run(['pgrep', '-q', '-f', 'build/totk-native|MacOS/TOTK'], check=False).returncode == 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--app', type=Path, default=APP)
    ap.add_argument('--upstream', type=Path, default=UPSTREAM)
    ap.add_argument('--remove', action='store_true')
    a = ap.parse_args()
    if game_running():
        sys.exit('[install] a game is running: close it first')
    remove(a.app) if a.remove else install(a.app, a.upstream)


if __name__ == '__main__':
    main()
