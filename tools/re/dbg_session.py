#!/usr/bin/env python3
"""Start a TotK test session that stays running for interactive diagnostics (a copy of the player's profile and shader
cache, autoload, the input file for commands). Prints the folder; then:
  echo '<command>' >> <folder>/input.txt      (key/down/up/shot/bpregs/peek/watchw/... see runtime/input.c)
  grep ... <folder>/game.log
  echo close >> <folder>/input.txt            (ends it)
"""
import os, shutil, subprocess, sys
from pathlib import Path

DATA = Path.home() / 'Library/Application Support/MacNativeGames/TOTK'
out = Path(sys.argv[1] if len(sys.argv) > 1 else Path.home() / 'Developer/TOTK-sync-runs/dbg-session').resolve()
extra = [a for a in sys.argv[2:] if not a.startswith(('PROFILE=', 'APP='))]   # PROFILE=<folder>: start from that profile copy
# APP=<some .app>: run that app's game (a test copy) instead of the installed one
APP = next((Path(a[4:]).expanduser() for a in sys.argv[2:] if a.startswith('APP=')),
           Path('/Applications/Tears of the Kingdom.app')) / 'Contents/Resources/totk'
source = next((Path(a[8:]).expanduser() for a in sys.argv[2:] if a.startswith('PROFILE=')), DATA / 'profile')
shutil.rmtree(out, ignore_errors=True); out.mkdir(parents=True)
shutil.copytree(source, out / 'profile', symlinks=True)
chain = next(p.name for p in (APP / 'build/shader-cache').iterdir() if p.name.startswith('rt-'))
subprocess.run(['cp', '-Rc', str(APP / 'build/shader-cache' / chain), str(out / 'cache')], check=True)
(out / 'input.txt').write_text('')
env = dict(os.environ)
env.pop('TOTK_SURVEY', None)
env.update(TOTK_PROFILE_DIR=str(out / 'profile'), TOTK_SHADER_CACHE=str(out / 'cache'), TOTK_GAME_SLOT_DIR=str(DATA / 'game-slot'),
           TOTK_ROMFS_PROOF_DIR=str(DATA), TOTK_SHARED_FONTS='extracted/firmware/shared-fonts', TOTK_INPUT_FILE=str(out / 'input.txt'),
           TOTK_SHADER_CONTRIB=str(out / 'contrib.txt'), TOTK_SLOT_OWNER='claude', TOTK_SLOT_PURPOSE='shield surf diagnostics',
           TOTK_AUTOLOAD='1', TOTK_GPU_ALLOW_SUBMIT='1', TOTK_GPU_WIDEN='1', TOTK_GPU_BLOCKRT='1', TOTK_GPU_MIDCLEAR='1',
           TOTK_RENDER_RES='1920x1080', TOTK_OUTPUT_RES='1920x1080')
env.update(dict(e.split('=', 1) for e in extra))
version = next(p.name for p in sorted((APP / 'rewritten').iterdir()) if p.is_dir())
proc = subprocess.Popen([str(APP / 'build/totk-native'), f'rewritten/{version}', 'boot'], cwd=APP, env=env,
                        stdout=open(out / 'game.log', 'w'), stderr=subprocess.STDOUT, start_new_session=True)
(out / 'pid').write_text(str(proc.pid))
print(out, proc.pid)
