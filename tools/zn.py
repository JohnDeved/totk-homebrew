#!/usr/bin/env python3
r"""Install, check, benchmark and update Zonai Hook: its loader and mod libraries.

The running game itself: make reload and tools/zn (the loader's developer socket); the player: the Zonai Hook panel
(key 9) and menu.

  install [--app A] [--remove]   build; the loader and all libraries into <data>/zonai (the start versions:
                                 zonai/mods/<lib>.dylib), the loader in the app's Info.plist
  check --app A --out DIR [--build DIR] [--prompts playstation] [--controls "south = a\neast = b"] [--reload-test]
                                 a scripted session with the libraries: every mod in, the free camera flying (and back),
                                 a bow fused (its cost taken once, none over shots; the save needs a bow and materials);
                                 --reload-test: one library reloaded while it flies, 20 in a row, an unchanged one
                                 skipped, a refused one, a mod library added and unloaded, the free camera unloaded
                                 while flying, keep / start, a path with a space, latest, an old-ABI library refused,
                                 the panel, the developer socket (read, dis, trace, watch, window), the bow fuse
                                 reloaded, unloaded (its sites the game's own) and back (its fuse kept)
  session --app A --out DIR [--build DIR] [--mods LIB,...]
                                 a game for research on a copy of the save (3 h at most, 30 min idle): tools/zn
                                 (ZONAI_SOCK=DIR/settings/zonai/dev.sock), buttons with tools/zn pad
  update [--bench] [--force] [--no-install] [--app A] [--backups DIR]
                                 upstream's latest into the app: backup, update_runtime.py, install, check (and bench);
                                 any failure puts the backup back; --no-install: try it, then put the backup back
  bench --a A --b B [--a-env K=V] [--b-env K=V]   A B B A on a fixed route; fails when B is slower than the noise
"""

from __future__ import annotations

import argparse
import datetime
import importlib
import json
import math
import os
import plistlib
import re
import shutil
import socket
import subprocess
import sys
import tarfile
import tempfile
import threading
import time
from pathlib import Path
from typing import IO, TYPE_CHECKING, Any, TypedDict

if TYPE_CHECKING:
    from collections.abc import Iterable, Sequence

ROOT, HOME = Path(__file__).resolve().parents[1], Path.home()
APP = Path("/Applications/Tears of the Kingdom.app")
UPSTREAM, WORK = HOME / "Developer/MacNativeGames", HOME / "Developer/TOTK_build"
DATA = HOME / "Library/Application Support/MacNativeGames/TOTK"
LIB_HOME = DATA / "zonai/libzonai.dylib"
MODS_HOME = DATA / "zonai/mods"
BACKUPS, RUNS = HOME / "Developer/TOTK-backups", HOME / "Developer/TOTK-sync-runs"
LSREGISTER = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
MODS = [
    "freecam",
    "freecam_map",
    "freecam_world",
    "cart_surf",
    "korok_map",
    "korok_minimap",
    "ps_prompts",
    "bow_trigger",
    "bow_fuse",
    "sdk",
    "scripts",
]
ICON_FONT = DATA / "mods/v143/Font/Font.Nin_NX_NVN.bfarc.zs"  # the button icon mod (ps_prompts needs it)


class Result(TypedDict):
    """A check's outcome, as result.json has it."""

    app: str
    passed: bool
    checks: dict[str, bool]


def run(
    *args: object,
    check: bool = False,
    cwd: Path | None = None,
    quiet: bool = False,
    log: IO[str] | None = None,
) -> subprocess.CompletedProcess[str]:
    """A program and its arguments (each as text); quiet: its output kept in the result; log: its output there."""
    out = subprocess.PIPE if quiet else log
    return subprocess.run([str(x) for x in args], check=check, cwd=cwd, stdout=out, stderr=out, text=True)


def info(app: Path) -> dict[str, Any]:
    """The app's Info.plist."""
    plist: dict[str, Any] = plistlib.loads((app / "Contents/Info.plist").read_bytes())
    return plist


def game_running() -> bool:
    """A game (the app or a scripted session) is running."""
    return run("pgrep", "-q", "-f", "build/totk-native|MacOS/TOTK").returncode == 0


def say(text: str, code: int | None = None) -> None:
    """A line for the user; with a code, the end (that exit status)."""
    print(f"[zn] {text}", flush=True)
    if code is not None:
        sys.exit(code)


# ---- install ----
def set_lib(app: Path, value: str | None) -> None:
    """LSEnvironment DYLD_INSERT_LIBRARIES (None: out); signed again as upstream signs, when it changed."""
    path = app / "Contents/Info.plist"
    plist = plistlib.loads(path.read_bytes())
    env = dict(plist.get("LSEnvironment") or {})
    if env.get("DYLD_INSERT_LIBRARIES") == value:
        return
    if value is None:
        env.pop("DYLD_INSERT_LIBRARIES", None)
    else:
        env["DYLD_INSERT_LIBRARIES"] = value
    plist["LSEnvironment"] = env
    path.write_bytes(plistlib.dumps(plist))
    requirement = f'-r=designated => identifier "{plist["CFBundleIdentifier"]}"'
    run("codesign", "--force", "--sign", "-", requirement, app, check=True, quiet=True)
    if run("codesign", "--verify", "--strict", app, quiet=True).returncode:
        say(f"{app}: the signature does not verify", 1)
    run(LSREGISTER, "-f", app)


def place(src: Path, dest: Path) -> None:
    """A new file renamed over the old: a running game keeps the one it mapped."""
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dest.with_suffix(".new"))
    dest.with_suffix(".new").replace(dest)


BOW_ICONS = DATA / "zonai/bow_fuse/icons"  # bow_fuse's sources for the bows' captured icons
BOW_ICON_ACTORS = r"^(?!Armor_)(?!Weapon_(?!Bow_))"  # the bows and everything a bow can be fused with


def bow_icons() -> None:
    """The game's icons of bows and materials as PNGs, for bow_fuse (those missing; romfs.py, Python 3.14)."""
    if run(ROOT / "tools/zn", "romfs", "icons", BOW_ICONS, BOW_ICON_ACTORS, quiet=True).returncode:
        say("the bow_fuse icons were not made (fused bows show blank icons)")


sys.path.insert(0, str(ROOT / "tools/gen"))
from game_build import TEXT_END  # noqa: E402  main's code ends here (then its data)


def main_binary(app: Path) -> Path:
    """The app's game code (main.patched.bin: its file offsets are main's)."""
    root = app / "Contents/Resources/totk/rewritten"
    version = next(p.name for p in sorted(root.iterdir()) if p.is_dir())
    return root / version / "main.patched.bin"


def write_names(app: Path, dest: Path) -> None:
    """data/names.txt for the loader's sym: each code entry with its word in this game's main (checked at load)."""
    code = main_binary(app).read_bytes()
    lines = ["# data/names.txt as zn.py wrote it: main+0x<offset> <name> [<the word there in this game's main>]"]
    for line in (ROOT / "data/names.txt").read_text().splitlines():
        m = re.match(r"main\+0x([0-9a-f]+) (\S+)", line)
        if m:
            off = int(m.group(1), 16)
            word = f" {int.from_bytes(code[off : off + 4], 'little'):#010x}" if off < TEXT_END else ""
            lines.append(f"main+{off:#x} {m.group(2)}{word}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text("\n".join(lines) + "\n", encoding="utf-8")


def write_nodes(app: Path, dest: Path) -> None:
    """The game's script nodes for the SDK's node invoker (tools/gen/nodes.py, Python 3.14)."""
    if run(ROOT / "tools/gen/nodes.py", "--main", main_binary(app), "-o", dest, quiet=True).returncode:
        say("the node schema was not made (the SDK's node natives fail)")


def write_gamedata(dest: Path) -> None:
    """Game data's names for scripts and tools/zn call gd.* (tools/gen/gdnames.py, once: half a minute)."""
    if not dest.is_file() and run(ROOT / "tools/gen/gdnames.py", "-o", dest, quiet=True).returncode:
        say("the game data names were not made (gamedata.txt)")


def write_enums(app: Path, dest: Path) -> bool:
    """The game's named enums for scripts and the socket (tools/gen/enums.py); whether the mods' names are its own."""
    if run(ROOT / "tools/gen/enums.py", "data", "-o", dest, "--main", main_binary(app), quiet=True).returncode:
        say("the enums were not made (enums.txt: no enum names in scripts and the socket)")
    return run(ROOT / "tools/gen/enums.py", "check", "--main", main_binary(app)).returncode == 0


def write_typings(scripts: Path) -> None:
    """The scripts' typings for an editor: game.d.ts and jsconfig.json in their folder (tools/gen/docs.py --dts)."""
    home = scripts.parent
    args = ["--nodes", home / "nodes.txt", "--enums", home / "enums.txt", "--gamedata", home / "gamedata.txt"]
    if run(sys.executable, ROOT / "tools/gen/docs.py", "--dts", scripts, *args, quiet=True).returncode:
        say("the scripts' typings were not made (game.d.ts)")


OLD_HOME, OLD_SETTINGS = "homebrew", ("homebrew-mods.txt", "homebrew-values.txt")  # the names before Zonai Hook


def merge(src: Path, dest: Path) -> None:
    """Src's files into dest where dest has none (dest's own win), src emptied."""
    dest.mkdir(parents=True, exist_ok=True)
    for item in src.iterdir():
        target = dest / item.name
        if item.is_dir() and not item.is_symlink() and target.is_dir():
            merge(item, target)
        elif not target.exists():
            item.rename(target)
    shutil.rmtree(src)


def migrate(data: Path) -> bool:
    """totk-homebrew's folder and settings to Zonai Hook's names, once, backed up first; whether there was one.

    <data>/homebrew (the store, scripts, icons) into <data>/zonai, its settings renamed, all of it first in
    <data>/backups/homebrew-<time>.tar.gz.
    """
    old, new = data / OLD_HOME, data / "zonai"
    if not old.is_dir():
        return False
    backups = data / "backups"
    backups.mkdir(exist_ok=True)
    tar = backups / f"homebrew-{time.strftime('%Y%m%d-%H%M%S')}.tar.gz"
    with tarfile.open(tar, "w:gz") as t:
        for name in (OLD_HOME, *OLD_SETTINGS):
            if (data / name).exists():
                t.add(data / name, arcname=name)
    merge(old, new)
    for name in OLD_SETTINGS:
        if (data / name).is_file():
            (data / name).replace(data / name.replace(OLD_HOME, "zonai"))
    for stale in [*new.glob("libtotk-homebrew*.dylib"), new / "homebrew.log"]:
        stale.unlink(missing_ok=True)
    say(f"{old} -> {new}: Zonai Hook's names (the old folder and settings backed up in {tar})")
    return True


def install(app: Path, *, remove: bool = False) -> None:
    """The loader and every library as the start versions, the loader in the app's Info.plist (remove: out)."""
    if remove:
        set_lib(app, None)
        say(f"{app}: the library is out")
        return
    if run("make", cwd=ROOT).returncode:
        say("the library does not build", 1)
    migrate(DATA)
    place(ROOT / "build/libzonai.dylib", LIB_HOME)
    for f in sorted((ROOT / "build/mods").glob("*.dylib")):
        place(f, MODS_HOME / f.name)
    bow_icons()
    write_names(app, DATA / "zonai/names.txt")
    write_nodes(app, DATA / "zonai/nodes.txt")
    write_gamedata(DATA / "zonai/gamedata.txt")
    if not write_enums(app, DATA / "zonai/enums.txt"):
        say("include/zonai/game_enums.h or game.h is not this game's (above): the mods may read the wrong places")
    write_typings(DATA / "zonai/scripts")
    set_lib(app, str(LIB_HOME))
    say(f"{app}: loads {LIB_HOME} and the libraries in {MODS_HOME} at its next start")


def build_lib(src: Path, out: Path) -> bool:
    """A library from one mod file and the shared code (a variant for tests)."""
    files = [str(src), *sorted(str(f) for f in (ROOT / "src/lib").glob("*.c"))]
    flags = ["-arch", "arm64", "-O2", "-Wall", "-Wextra", "-Werror", "-mmacosx-version-min=14.0", "-fvisibility=hidden"]
    flags.append(f'-DZN_LIB="{out.stem}"')  # its log lines' name
    built = run(
        "xcrun",
        "clang",
        *flags,
        "-dynamiclib",
        "-Wl,-dead_strip",
        f"-I{ROOT / 'include'}",
        f"-I{ROOT / 'src'}",
        *files,
        "-o",
        out,
    )
    return built.returncode == 0 and run("codesign", "-s", "-", "-f", out, quiet=True).returncode == 0


# ---- check: a scripted session (a copy of the newest save, the app's shader cache, the libraries injected) ----
def prepare(app: Path, out: Path, build: Path, prompts: str | None, controls: str | None) -> None:
    """The session's folder: settings, a copy of the profile, the start versions, the loader, the shader cache."""
    shutil.rmtree(out, ignore_errors=True)
    (out / "settings/homebrew/store").mkdir(parents=True)  # totk-homebrew's layout: migrate() moves it
    (out / "settings/homebrew-mods.txt").write_text("none\n")
    (out / "settings" / MIGRATED_SLOT).write_text(MIGRATED_LINE)
    migrate(out / "settings")
    (out / "migrated").write_text(str(int(migrated(out / "settings"))))  # before the session changes the settings
    if prompts:
        (out / "settings/prompt-icons.txt").write_text(prompts + "\n")
    if controls:
        (out / "settings/controls.txt").write_text(controls.replace("\\n", "\n") + "\n")
    shutil.copytree(DATA / "profile", out / "profile", symlinks=True)
    shutil.copytree(build / "mods", out / "mods")  # the start versions (keep writes here)
    bow_icons()
    write_names(app, out / "settings/zonai/names.txt")
    write_nodes(app, out / "settings/zonai/nodes.txt")
    write_enums(app, out / "settings/zonai/enums.txt")
    # its own copy of the loader: a build meanwhile never touches the running one
    shutil.copy2(build / "libzonai.dylib", out / "libzonai.dylib")
    root = app / "Contents/Resources/totk"
    chain = next(p for p in (root / "build/shader-cache").iterdir() if p.name.startswith("rt-"))
    run("cp", "-Rc", chain, out / "cache", check=True)
    for name in ("input.txt", "commands.txt"):
        (out / name).write_text("")


def session_env(out: Path) -> dict[str, str]:
    """The scripted session's environment: its own folders, a fixed resolution, scripted input only."""
    env: dict[str, object] = {
        **os.environ,
        "TOTK_PROFILE_DIR": out / "profile",
        "TOTK_SHADER_CACHE": out / "cache",
        "TOTK_GAME_SLOT_DIR": DATA / "game-slot",
        "TOTK_ROMFS_PROOF_DIR": DATA,
        "TOTK_SHARED_FONTS": "extracted/firmware/shared-fonts",
        "TOTK_INPUT_FILE": out / "input.txt",
        "TOTK_SHADER_CONTRIB": out / "contrib.txt",
        "TOTK_SLOT_OWNER": "zonai",
        "TOTK_SLOT_PURPOSE": "zonai check",
        "TOTK_AUTOLOAD": 1,
        "TOTK_GPU_ALLOW_SUBMIT": 1,
        "TOTK_GPU_WIDEN": 1,
        "TOTK_GPU_BLOCKRT": 1,
        "TOTK_GPU_MIDCLEAR": 1,
        "TOTK_RENDER_RES": "1920x1080",
        "TOTK_OUTPUT_RES": "1920x1080",
        "TOTK_IGNORE_USER_INPUT": 1,
        "TOTK_CONTROLS": out / "settings/controls.txt",
        "TOTK_ROMFS_MODS": DATA / "mods/v143",
        "ZONAI_INPUT": out / "commands.txt",
        "ZONAI_LOG": out / "zonai.log",
        "DYLD_INSERT_LIBRARIES": out / "libzonai.dylib",
        "ZONAI_MODS": out / "mods",
    }
    env.pop("TOTK_SURVEY", None)
    return {k: str(v) for k, v in env.items()}


def send(path: Path, line: str, wait: float = 0.0) -> None:
    """A line for the game's input file or the loader's command file, then a wait."""
    with path.open("a", encoding="utf-8") as f:
        f.write(line + "\n")
    time.sleep(wait)


def wait_for_load(proc: subprocess.Popen[bytes], log: Path, limit: float = 900) -> bool:
    """The save loading (within limit seconds)."""
    end = time.time() + limit
    while (
        time.time() < end
        and proc.poll() is None
        and "[autoload] load started" not in log.read_text(encoding="utf-8", errors="replace")
    ):
        time.sleep(1)
    return "[autoload] load started" in log.read_text(encoding="utf-8", errors="replace")


def drive(out: Path, *, reload_test: bool) -> None:
    """The map's prompts, the free camera flying (reloaded while it flies), then the reload tests."""
    inp, cmds = out / "input.txt", out / "commands.txt"
    time.sleep(45)
    send(inp, "key 48 150", 4)
    send(inp, f"shot {out / 'map.png'}", 3)
    send(inp, "key 48 150", 4)
    send(cmds, "freecam", 1.5)
    send(inp, "down 13")
    send(inp, "down 49", 4)
    if reload_test:
        send(cmds, f"reload! {out / 'mods/freecam.dylib'}", 3)  # one library, while it flies
    send(inp, "down 13")
    send(inp, "down 49", 4)
    send(inp, "up 13")
    send(inp, "up 49", 1)
    send(cmds, "freecam", 8)
    bow_phase(out, cmds)
    if reload_test:
        reload_more(out, cmds)
        send(inp, "key 48 150", 4)
        send(inp, f"shot {out / 'map2.png'}", 3)
        send(inp, "key 48 150", 4)


def close(proc: subprocess.Popen[bytes], out: Path) -> None:
    """The game asked to close; killed after 30 s."""
    if proc.poll() is None:
        send(out / "input.txt", "close")
        try:
            proc.wait(30)
        except subprocess.TimeoutExpired:
            proc.kill()


FAILURE = (
    r"(?m)^\[totk\] FAIL|fatal error|Assertion failed|not 1\.4\.3's (?!bd46f401)|no veneer space|no stub space"
    r"|no 1\.4\.3 main|outside an install"
)  # bd46f401: the refusal test's own
FLIGHT_M = 20  # the free camera's flight: at least this far
TRACE_HITS = 5  # the socket trace's hits
WATCH_LINES = 3  # the socket watch: the value, off, on
B_OPCODE = 5  # bits 31..26 of a branch (b)
CAMERA_WORD = 0xF9401108  # main+0x62882c: ldr x8, [x8, #0x10], the game's own


MIGRATED_SLOT, MIGRATED_LINE = "homebrew/store/slot_99.txt", "check\tmigrated\t1\n"


def migrated(settings: Path) -> bool:
    """The session's folder, made in totk-homebrew's layout, moved to Zonai Hook's (backed up)."""
    slot = settings / MIGRATED_SLOT.replace(OLD_HOME, "zonai")
    return (
        not (settings / OLD_HOME).exists()
        and (settings / "zonai-mods.txt").read_text() == "none\n"
        and slot.is_file()
        and slot.read_text() == MIGRATED_LINE
        and any((settings / "backups").glob("homebrew-*.tar.gz"))
    )


def basic_checks(text: str, out: Path, *, loaded: bool) -> dict[str, bool]:
    """The session: every mod in, the free camera flying and letting go, no failure, the map's screenshot."""
    expected = [m for m in MODS if m != "ps_prompts" or ICON_FONT.is_file()]
    on = re.search(r"freecam: on at (\S+) (\S+) (\S+)", text)
    off = re.search(r"freecam: off at (\S+) (\S+) (\S+)", text)
    flew = False
    if on and off:
        flew = math.dist(map(float, on.groups()), map(float, off.groups())) > FLIGHT_M
    libraries = len(list((out / "mods").glob("*.dylib")))
    n = len(expected)
    summary = f"[zonai] mods: {n} of {len(MODS)} in, {n} switched on, {libraries} libraries (started)"
    return {
        "the old data folder moved to Zonai Hook's (backed up)": (out / "migrated").read_text() == "1",
        "save loaded": loaded,
        **{f"{m} in": f"[zonai] {m} in" in text for m in expected},
        "summary": summary in text,
        "free camera drives the camera": "freecam: driving the gameplay camera" in text,
        "free camera flew > 20 m and let go": flew,
        "no failure line": not re.search(FAILURE, text),
        "upstream draws its own prompts through the hook": "prompts itself" in text,
        "map screenshot": (out / "map.png").is_file(),
    }


BOW_STATUS = re.compile(r"bow's material (\S+) \((\d+) in the pouch\), on the arrow (\S+) ")
BOW_SITES = {  # bow_fuse's hooks and replaced functions: the game's own words
    0x4DAA94: 0xD10143FF,
    0x1D1FDF8: 0x97C10B58,
    0x1D1FA58: 0x940DEF3F,
    0x1D1FFD4: 0x940DE1B7,
    0x1C95A2C: 0x94100B21,
    0x16FAC0: 0x340007E3,
    0x6E8E88: 0xD10103FF,
    0x6E76D0: 0xD10143FF,
    0x19F9D4: 0xD10103FF,
    0x2A9E5AC: 0xA9BC7BFD,
    0x9EEE70: 0xD10103FF,
    0x1B02F8: 0xD10103FF,
    0x2093E7C: 0xD10443FF,
    0x2093FC4: 0x97FFFCC6,
    0x2114184: 0x350031D5,
    0x2177088: 0x35000208,
    0x217830C: 0xD61F0140,
    0x20AB6C8: 0xD10203FF,
    0x20D4E40: 0x97AB3D20,
    0xCE22C0: 0x97FB0800,
    0x2176BE0: 0xA9BA7BFD,
    0x217B5FC: 0xFC1C0FE8,
}
BOW_SHARED = (
    0x57592C  # the save file's open: bow_fuse's and the SDK's hook (chained), the SDK's alone once bow_fuse is out
)
BOW_FUSED = re.compile(r"bow_fuse: (\S+) \(place (\d+)\) fused with (\S+), icon (-?\d+)")
BOW_PLACE = re.compile(r"bow_fuse: place (\d+) \S+ life -?\d+( equipped)?(, fused with (\S+))?")


def bow_pad(out: Path, plan: str, wait: float) -> None:
    """Buttons held for the game (the socket's pad), then a wait."""
    ask_socket(out / "settings/zonai/dev.sock", f"pad {plan}")
    time.sleep(wait)


def bow_status(out: Path, cmds: Path) -> None:
    """The bow's state ("bowfuse": logged on the game's thread while aiming)."""
    bow_pad(out, "zr 1.8 then zr+b 0.3 then b 0.3", 1.2)
    send(cmds, "bowfuse", 2)


def bow_phase(out: Path, cmds: Path) -> None:
    """Bow fuse: the menu's material fused with ZL (cost 2), then two shots, a put-away and a draw ended unused."""
    send(cmds, "mark fuse")
    send(cmds, "value bow_fuse.cost 2", 1)
    bow_pad(out, "zr 1.2 then zr+up 1.6 then zr 1.5 then zr+zl 0.3 then zr 0.8 then zr+b 0.3 then b 0.3", 8)
    bow_status(out, cmds)
    send(cmds, "mark shots")
    bow_pad(out, "zr 1.5 then none 1.5 then zr 1.5 then none 1.5", 7)
    bow_pad(out, "zr 1.5 then zr+b 0.3 then b 0.3", 3)
    bow_pad(out, "zr 1.2 then zr+up 1.6 then zr+up 0.8 then none 2.5 then zr+b 0.3 then b 0.3", 8)
    bow_status(out, cmds)
    send(cmds, "mark bowdone", 1)


def bow_reload_phase(out: Path, cmds: Path) -> None:
    """Bow fuse reloaded (the fuse kept), unloaded (its sites' words), back from its start version (the fuse kept)."""
    send(cmds, "mark bowreload")
    send(cmds, f"reload! {out / 'mods/bow_fuse.dylib'}", 3)
    bow_status(out, cmds)
    send(cmds, "mark bowunload")
    send(cmds, "unload bow_fuse", 2)
    for site in BOW_SITES:
        send(cmds, f"word {site:x}", 0.5)
    send(cmds, "patches", 1)
    send(cmds, "mark bowstart")
    send(cmds, "start bow_fuse", 3)
    bow_status(out, cmds)
    send(cmds, "mark bowend", 1)


FRAME_FN, FRAME_WORD = 0x2DAA20, 0xD10103FF  # framework_proc_frame: svc_a's prefix, svc_b's postfix
FRAMES_A_SECOND = range(20, 401)  # the frame handler's count between two counts a second apart (the game: ~100/s)


def sdk_phase(out: Path, cmds: Path, var: Path) -> None:
    """The loader's services between two test libraries: svc_a provides, svc_b uses; both on one function."""
    sock = out / "settings/zonai/dev.sock"
    send(cmds, "mark sdk_in")
    send(cmds, f"reload {var / 'sdk/svc_a.dylib'} {var / 'sdk/svc_b.dylib'}", 3)
    for line in ("svc queue", "svc call", "svc ping", "patches", "svc count"):
        send(cmds, line, 1)
    answers = {}
    for q in ("svc hello", *SDK_QUESTIONS, *SDK2_QUESTIONS, *SDK3_QUESTIONS):
        answers[q] = ask_socket(sock, q)
        if "pouch.add" in q:
            time.sleep(0.2)  # the game commits the change by the next frame (a count in the same frame: the old one)
    answers |= sdk2_answers(out, sock, answers)
    (out / "sdk.json").write_text(json.dumps(answers, indent=1) + "\n")
    flag = answer_number(answers[f"call gd.get_int {SDK_FLAG}"], "out =")
    if flag is not None:  # the flag as it was
        ask_socket(sock, f"call gd.set_int {SDK_FLAG} {flag}")
    send(cmds, "svc count", 1)  # two counts a second apart: the frame handler's rate
    send(cmds, "svc count", 1)
    send(cmds, "mark sdk_a_out")
    send(cmds, "unload svc_a", 2)
    for line, wait in (("svc call", 1), ("svc count", 2), ("svc count", 1), (f"word {FRAME_FN:x}", 1)):
        send(cmds, line, wait)
    send(cmds, "mark sdk_b_out")
    send(cmds, "unload svc_b", 2)
    send(cmds, f"word {FRAME_FN:x}", 1)
    send(cmds, "mark sdk_end")


SDK_ITEM, SDK_FLAG = "Item_Enemy_18", "DemonStatue_MeetCount"  # in the check's save: Keese Wings, an int flag
SDK_QUESTIONS = (  # sdk.dylib's natives and nodes, in this order (each runs on the game's main thread)
    f"call pouch.count {SDK_ITEM}",
    f"node QueryGetPouchContentNumByActorName ActorName={SDK_ITEM}",
    f"call pouch.add {SDK_ITEM} 2",
    f"call pouch.count {SDK_ITEM} ",  # (a trailing space: another key) after +2
    f"call pouch.add {SDK_ITEM} -2",
    f"call pouch.count {SDK_ITEM}  ",  # after -2
    f"call gd.get_int {SDK_FLAG}",
    f"call gd.set_int {SDK_FLAG} 41",
    f"call gd.get_int {SDK_FLAG} ",
    "call gd.get_int NoSuchFlag_hb",
    "call actor.name player",
    "call player.pos",
    "node QueryTestGetPlayerActor",
    "natives",
)


SCRIPT_ROUND2 = re.compile(r"script check\.js: round2: enum 1, bows ([1-9]\d*), first Weapon_Bow_\w+")
SCRIPT_NATIVES = re.compile(
    r"script check\.js: natives: Item_Enemy_18 (\d+), node (\d+), player at -?\d+ -?\d+ -?\d+, "
    r"flag \d+, unknown undefined"
)
SCRIPT_FRAMES = re.compile(r"script check\.js: frames (\d+), prefixes (\d+)")


def scripts_phase(out: Path, cmds: Path) -> None:
    """A script edited while the game runs: the scripts library installed again."""
    send(cmds, "mark scripts_edit")
    js = out / "settings/zonai/scripts/check.js"
    js.write_text(js.read_text(encoding="utf-8") + "// edited by the check\n", encoding="utf-8")
    time.sleep(4)
    send(cmds, "mark scripts_end")


def script_checks(text: str) -> dict[str, bool]:
    """The JavaScript host (tests/scripts): natives, a node, a patch, game.later, errors, the hot reload."""
    natives = SCRIPT_NATIVES.search(text)
    frames = SCRIPT_FRAMES.findall(text.split("[zonai] mark scripts_edit", maxsplit=1)[0])
    edit = between(text, "scripts_edit", "scripts_end")
    return {
        "scripts: two scripts in, a patch": "scripts: 2 scripts, 1 patch" in text,
        "scripts: a script's error as its file and line": "scripts: broken.js:3: Error: game.player.pos: on the game's"
        in text,
        "scripts: natives, a node and game data from a handler": natives is not None and natives[1] == natives[2],
        "scripts: game.later ran": "script check.js: later ran" in text,
        "scripts: a patch on the game's thread, more often than frames": bool(frames)
        and int(frames[-1][1]) > int(frames[-1][0]) > 0,
        "scripts: an edited script installed again": "scripts: changed, installed again" in edit
        and "scripts: generation 2 in" in edit,
        "scripts: game.enum, game.pouch.items, a game data path": bool(SCRIPT_ROUND2.search(text)),
        "scripts: pouch_changed +2 and -2": bool(re.search(r"pouch_changed Material Item_Enemy_18 (\d+) -> \d+", text))
        and len(re.findall(r"script check\.js: pouch_changed Material Item_Enemy_18 ", text)) >= 2,  # noqa: PLR2004
        "scripts: menu_open, menu_close": "script check.js: menu_open" in text
        and "script check.js: menu_close" in text,
        "scripts: a native with several outs as an object": bool(
            re.search(r"script check\.js: round3: item Weapon_Bow_\w+ \d+ \w+", text)
        ),
        "scripts: an Execute node's then, once it is done": bool(  # its result is the node's own (Link landed or not)
            re.search(r"script check\.js: node\.start (success|failure)", text)
        ),
    }


def counts(text: str, pattern: str) -> list[int]:
    """Every count a log line pattern (with one number group) gave, in order."""
    return [int(n) for n in re.findall(pattern, text)]


def answer_number(answer: str, key: str = "=") -> int | None:
    """The first "<key> <integer>" line's number in a socket answer, or None."""
    m = re.search(rf"^{re.escape(key)} (-?\d+)$", answer, re.MULTILINE)
    return int(m.group(1)) if m else None


SDK2_QUESTIONS = (  # round 2: paths, enums, text, nodes over frames
    "call pouch.list Bow",
    "call gd.get_string Pouch.Bow.Content[0].Name",
    "call gd.size Pouch.Bow.Content",
    "call gd.get_enum Pouch.Bow.Content[0].Effect.Type",
    "call enums.value PouchCategory Bow",
    "enums PouchCategory",
    "node QueryBSAGetActionVerbID ActionVerb=Run",
    "call msg.text ActorMsg/PouchContent Item_Enemy_18_Name",
    f"call pouch.remove {SDK_ITEM} 9999 Use",
    'call node.start ExecuteCctWaitUntilLanding "" player',
)


SDK3_QUESTIONS = (  # round 3: the natives the mods use
    "call pouch.item Bow 0",
    "call pouch.list Material",
    f"call pouch.index Material {SDK_ITEM}",
    f"call pouch.count_now {SDK_ITEM}",
    "call player.equip_user",
    "call gd.record Pouch.Bow.Content[0].Name",
)


def sdk3_checks(sk: dict[str, str]) -> dict[str, bool]:
    """Round 3's natives (SDK3_QUESTIONS), against round 2's answers."""
    a = [sk.get(q, "") for q in SDK3_QUESTIONS]
    first_bow = re.search(r"^0 (\S+) (\d+)", sk.get("call pouch.list Bow", ""), re.MULTILINE)
    item_index = re.search(rf"^(\d+) {SDK_ITEM} ", a[1], re.MULTILINE)
    count = answer_number(sk.get(f"call pouch.count {SDK_ITEM}", ""))
    return {
        "sdk pouch.item: the first bow's name and count, as pouch.list has them": bool(first_bow)
        and f"out = {first_bow[1] if first_bow else '?'}\nout = {first_bow[2] if first_bow else '?'}\n" in a[0],
        "sdk pouch.index: an item's place, as pouch.list has it": bool(item_index)
        and answer_number(a[2]) == int(item_index[1] if item_index else -2),
        "sdk pouch.count_now: the committed count": count is not None and answer_number(a[3]) == count,
        "sdk player.equip_user and gd.record: found": bool(re.match(r"= 0x[0-9a-f]{6,}", a[4]))
        and bool(re.match(r"= 0x[0-9a-f]{6,}", a[5])),
    }


def press(sock: Path, button: str, wait: float) -> str:
    """A button for the game (tools/zn pad), then the events' state after wait."""
    ask_socket(sock, f"pad {button} 0.25")
    time.sleep(wait)
    return ask_socket(sock, "events")


def sdk2_answers(out: Path, sock: Path, answers: dict[str, str]) -> dict[str, str]:
    """The answers that need others': a started node's state, a spawn, the pause menu, the store, a message."""
    got: dict[str, str] = {}
    started = answer_number(answers['call node.start ExecuteCctWaitUntilLanding "" player'])
    time.sleep(1)
    got["node.state"] = ask_socket(sock, f"call node.state {started}") if started else ""
    pos = re.search(r"^out = (-?[\d.]+) (-?[\d.]+) (-?[\d.]+)$", answers.get("call player.pos", ""), re.MULTILINE)
    if pos:
        x, y, z = (float(v) for v in pos.groups())
        got["actor.spawn"] = ask_socket(sock, f"call actor.spawn Item_Fruit_A {x + 1.5:.2f},{y + 1:.2f},{z:.2f}")
        time.sleep(2)
        got["actor.find"] = ask_socket(sock, "call actor.find Item_Fruit_A")
    got["menu open"] = press(sock, "plus", 2.5)
    window = re.search(r"window (\d+)", ask_socket(sock, "window"))
    if window:  # what the game showed (the pause menu, or why not)
        run("screencapture", "-x", "-o", "-l", window[1], out / "menu.png", quiet=True)
    got["menu closed"] = press(sock, "plus", 2.5)
    for _ in range(3):  # out of the menu, whatever it showed
        if "pause menu: open" in got["menu closed"]:
            got["menu closed"] = press(sock, "b", 1.5)
    zonai = out / "zonai.log"
    fused = BOW_FUSED.findall(zonai.read_text(encoding="utf-8", errors="replace")) if zonai.exists() else []
    if fused:
        got["store"] = ask_socket(sock, f"call store.get bow_fuse fuse.{fused[-1][1]}") + f"material {fused[-1][2]}"
    msg = run(
        sys.executable if sys.version_info >= (3, 14) else "python3.14",
        ROOT / "tools/re/romfs.py",
        "msg",
        "^Item_Enemy_18_Name$",
        quiet=True,
    )
    got["romfs msg"] = msg.stdout if msg.returncode == 0 else ""
    return got


def sdk2_checks(sk: dict[str, str]) -> dict[str, bool]:
    """Round 2's natives (SDK2_QUESTIONS and sdk2_answers)."""
    a = [sk.get(q, "") for q in SDK2_QUESTIONS]
    first_bow = re.search(r"^0 (\S+) ", a[0], re.MULTILINE)
    text = re.search(r"= (.+)$", sk.get("romfs msg", ""), re.MULTILINE)
    store = sk.get("store", "")
    return {
        "sdk paths: Pouch.Bow.Content[0].Name is pouch.list Bow's first": bool(first_bow)
        and f"out = {first_bow[1] if first_bow else '?'}\n" in a[1],
        "sdk paths: the bows' array size (14) and an enum by its member's name": a[2].startswith("= 14")
        and bool(re.search(r"^out = \w+$", a[3], re.MULTILINE)),
        "sdk enums: a member's value, an enum's members": "out = 1" in a[4] and "Bow = 1" in a[5],
        "sdk nodes: an enum input by its member's name (Run: 4)": "ID = 4" in a[6],
        "sdk text: a message as the romfs has it": bool(text) and f"\n{text[1] if text else '?'}\n" in a[7],
        "sdk pouch: more than there is not taken": a[8].startswith("= 0"),
        "sdk nodes: an Execute node over frames, run to its end (its result the node's own)": bool(
            re.search(r": (success|failure), done after \d+ frames", sk.get("node.state", ""))
        ),
        "sdk actors: one spawned by the player, found by its name": sk.get("actor.spawn", "").startswith("= 1")
        and bool(re.match(r"= 0x[0-9a-f]+", sk.get("actor.find", ""))),
        "sdk events: the pause menu open, then closed": "pause menu: open" in sk.get("menu open", "")
        and "pause menu: closed" in sk.get("menu closed", ""),
        "bow fuse: its fuse in the SDK's store": bool(store)
        and store.split("material ")[-1] in store.split("material ")[0],
    }


def native_checks(sk: dict[str, str]) -> dict[str, bool]:
    """sdk.dylib's natives and node runs (sdk_phase's SDK_QUESTIONS)."""
    a = [sk.get(q, "") for q in SDK_QUESTIONS]
    count, node_num = answer_number(a[0]), answer_number(a[1], "Num =")
    after_add, after_remove = answer_number(a[3]), answer_number(a[5])
    flag_set = answer_number(a[8], "out =")
    return (
        {
            "sdk natives: pouch.count is the game's own node's answer": count is not None and count == node_num,
            "sdk natives: pouch.add +2, then -2": (
                count is not None and after_add == count + 2 and after_remove == count and a[2].startswith("= 1")
            ),
            "sdk natives: a game data int set and read back": a[7].startswith("= 1") and flag_set == 41,  # noqa: PLR2004
            "sdk natives: a game data name the game does not have is not found": a[9].startswith("= 0"),
            "sdk natives: the player's actor by name": "out = Player" in a[10],
            "sdk natives: the player's position": bool(
                re.search(r"^out = -?[\d.]+ -?[\d.]+ -?[\d.]+$", a[11], re.MULTILINE)
            ),
            "sdk nodes: a class with member objects is refused": "member objects" in a[12]
            and a[12].startswith("error"),
            "sdk natives: listed": "pouch.count(const char *item)" in a[13],
        }
        | sdk2_checks(sk)
        | sdk3_checks(sk)
    )


def sdk_checks(text: str, out: Path) -> dict[str, bool]:
    """The loader's services (sdk_phase)."""
    on, a_out, b_out = (
        between(text, "sdk_in", "sdk_a_out"),
        between(text, "sdk_a_out", "sdk_b_out"),
        between(text, "sdk_b_out", "sdk_end"),
    )
    sk: dict[str, str] = json.loads((out / "sdk.json").read_text()) if (out / "sdk.json").exists() else {}
    frames = counts(on, r"svc_a: frames (\d+),")
    prefixes, postfixes = counts(on, r"svc_a: frames \d+, prefixes (\d+)"), counts(on, r"svc_b: postfixes (\d+)")
    later = counts(a_out, r"svc_b: postfixes (\d+)")
    return {
        "sdk: sym and find agree on the frame function": f"svc_a: sym main+{FRAME_FN:#x}, find main+{FRAME_FN:#x}"
        in on,
        "sdk: game-thread work ran in order on the frame's thread": on.find("svc_a: work one ran on the frame's thread")
        < on.find("svc_a: work two ran on the frame's thread")
        and "svc_a: work one ran on the frame's thread" in on,
        "sdk: a frame handler about once a frame": len(frames) > 1 and frames[-1] - frames[-2] in FRAMES_A_SECOND,
        "sdk: a surface call to another library": "svc_b: test.add(2, 3) = 5" in on,
        "sdk: an event to another library": "svc_a: event svc_ping: hello" in on,
        "sdk: a socket request answered by a library": sk.get("svc hello", "").startswith("svc_a: svc hello: frames ")
        and sk.get("svc hello", "").endswith("ok\n"),
        "sdk: two libraries chained on one function (prefix, postfix)": (
            f"patches main+{FRAME_FN:#x} hook: svc_a/svc_a, svc_b/svc_b (postfix)" in on
            and bool(prefixes)
            and prefixes[-1] > 0
            and bool(postfixes)
            and postfixes[-1] > 0
        ),
        "sdk: the provider out, its surface answers 0 and the other's postfix goes on": (
            "svc_b: test.add(2, 3) = 0" in a_out
            and len(later) > 1
            and later[-1] > later[0]
            and f"main+{FRAME_FN:#x} {FRAME_WORD:08x}" not in a_out
        ),
        "sdk: both out, the function the game's own again": f"main+{FRAME_FN:#x} {FRAME_WORD:08x}" in b_out,
        **native_checks(sk),
    }


def fused_material(text: str) -> str:
    """The material the bow phase fused ("" for none)."""
    fused = BOW_FUSED.search(between(text, "fuse", "shots"))
    return fused.group(3) if fused else ""


def only_equipped_fused(text: str) -> bool:
    """The status after the fuse: one bow fused, the equipped one (its place in the pouch, not its kind)."""
    places = BOW_PLACE.findall(between(text, "fuse", "shots"))
    fused = [p for p in places if p[3]]
    return len(fused) == 1 and fused[0][1] == " equipped" and len(places) > 1


def icon_made(text: str, out: Path) -> bool:
    """The fused bow's captured icon written where the pause menu loads it."""
    fused = BOW_FUSED.search(between(text, "fuse", "shots"))
    if fused is None:
        return False
    return (out / f"profile/cache/0/icon/Bow_{int(fused.group(4)):03d}.png").is_file()


def bow_checks(text: str, out: Path) -> dict[str, bool]:
    """Bow fuse: one bow fused, its cost taken once, its icon made, then none for its arrows."""
    before = BOW_STATUS.findall(between(text, "fuse", "shots"))
    after = BOW_STATUS.findall(between(text, "shots", "bowdone"))
    material = fused_material(text)
    return {
        "bow fuse: ZL fuses the menu's material, its cost taken": bool(material),
        "bow fuse: that bow fused (its place), not its kind": only_equipped_fused(text),
        "bow fuse: its captured icon made": icon_made(text, out),
        "bow fuse: the bow's arrows carry it": bool(after) and after[-1][0] == material and after[-1][2] == material,
        "bow fuse: none taken over two shots, a put-away and an unused draw": (
            bool(before) and bool(after) and before[-1][0] == material and before[-1][1] == after[-1][1]
        ),
    }


def bow_reload_checks(text: str) -> dict[str, bool]:
    """Bow fuse across a reload, an unload and its start version."""
    material = fused_material(text)
    reloaded = BOW_STATUS.findall(between(text, "bowreload", "bowunload"))
    unloaded = between(text, "bowunload", "bowstart")
    started = between(text, "bowstart", "bowend")
    back = BOW_STATUS.findall(started)
    return {
        "bow fuse: a forced reload keeps the bow's material": (
            "bow_fuse: generation 2 in" in between(text, "bowreload", "bowunload")
            and bool(material)
            and bool(reloaded)
            and reloaded[-1][0] == material
        ),
        "bow fuse unloaded: its sites the game's own again": all(
            f"main+{site:#x}: the game's own again" in unloaded and f"main+{site:#x} {word:08x}" in unloaded
            for site, word in BOW_SITES.items()
        ),
        "bow fuse unloaded: the save file's open hooked by the SDK alone": (
            f"patches main+{BOW_SHARED:#x} hook: sdk/sdk\n" in unloaded.replace("\r", "")
        ),
        "bow fuse back from its start version, the bow's material kept": (
            "bow_fuse: generation 3 in" in started and bool(material) and bool(back) and back[-1][0] == material
        ),
    }


def between(text: str, a: str, b: str | None = None) -> str:
    """The log between the lines "mark a" and "mark b" (the reload tests' phases)."""
    if f"[zonai] mark {a}" not in text:
        return ""
    return text.rsplit(f"[zonai] mark {a}", maxsplit=1)[-1].split(f"[zonai] mark {b}", maxsplit=1)[0]


def u32_read(answers: dict[str, str], q: str) -> int:
    """A socket read of one u32: "0x... (decimal)"."""
    m = re.search(r"\((\d+)\)", answers.get(q, ""))
    return int(m.group(1)) if m else -1


def socket_checks(out: Path) -> dict[str, bool]:
    """The developer socket's answers (socket.json): read, dis, window, trace, watch."""
    sk: dict[str, str] = json.loads((out / "socket.json").read_text()) if (out / "socket.json").exists() else {}
    trace = sk.get("trace main+0x62882c 5 5", "")
    m = re.search(r": (\d+) hits", trace)
    hits = int(m[1]) if m else 0
    return {
        "socket read: the hook's branch at main+0x628828": (
            ((u32_read(sk, "read main+0x628828 1 u32") >> 26) & 0x3F) == B_OPCODE
            and sk.get("read main+0x628828 1 u32", "").endswith("ok\n")
        ),
        "socket read through a pointer ([g_vr_cam+8])": sk.get("read [g_vr_cam+8] 32", "").endswith("ok\n"),
        "socket dis: the camera update's words": f"{CAMERA_WORD:08x}" in sk.get("dis main+0x62882c 4", ""),
        "socket window": bool(re.search(r"window \d+ ", sk.get("window", ""))),
        "socket trace: 5 hits with a backtrace, the site its own again": (
            hits >= TRACE_HITS and "  bt main+" in trace and u32_read(sk, "read main+0x62882c 1 u32") == CAMERA_WORD
        ),
        "socket watch: a switch going off and on": len(re.findall(r"\+\d+\.\d+ s ", sk.get("watch", "")))
        >= WATCH_LINES,
    }


def reload_checks(text: str, out: Path) -> dict[str, bool]:
    """The reload tests, each phase between its "mark" lines."""
    first = text.split("[zonai] mark twenty", maxsplit=1)[0]
    refused, unloaded, keep, land = (
        between(text, "refused", "added"),
        between(text, "unloaded", "old"),
        between(text, "keep", "land"),
        between(text, "land", "latest"),
    )
    latest, panel, added = between(text, "latest", "socket"), between(text, "panel"), between(text, "added", "unloaded")
    panel_lines = (
        "panel: open, page Mods",
        "panel: open, page Values",
        "state value freecam.speed = 14",
        "panel: open, page History",
        "panel: closed",
    )
    return {
        "one library reloaded while it flies (freecam generation 2, the others not)": (
            "[zonai] freecam: generation 2 in" in first
            and not re.search(r"\] (korok|cart_surf|prompts|bow|bow_fuse): generation 2 in", first)
        ),
        'the flight went on (one "on at")': first.count("freecam: on at") == 1,
        "20 forced reloads in a row: freecam generation 22": (
            "freecam: generation 22 in" in between(text, "twenty", "unchanged")
        ),
        "an unchanged library skipped": "korok: unchanged, skipped" in between(text, "unchanged", "refused"),
        "a broken cart_surf refused, its running veneer kept": (
            "cart_surf: generation 2 refused" in refused
            and bool(re.search(rf"main\+{CART_SITE:#x} (?!{CART_WORD:08x})[0-9a-f]{{8}}", refused))
            and f"main+{CART_SITE:#x}: the game" not in refused
        ),
        "a mod library added live, its hook running": "test_mod: generation 1 in" in added
        and "test_mod: hook ran" in added,
        "unloaded: its site the game's own again": (
            "main+0x62882c: the game's own again" in unloaded and f"main+0x62882c {CAMERA_WORD:08x}" in unloaded
        ),
        "an old-ABI library refused": "old: refused (built for the loader before Zonai Hook (ABI 2)"
        in between(text, "old", "keep"),
        "keep / start round trip": (
            "korok: generation 2 kept as the start version" in keep
            and "korok: unchanged, skipped" in keep
            and (out / "mods/.previous/korok.dylib").is_file()
        ),
        "the free camera unloaded while flying lands first": (
            "freecam: off at" in land
            and "freecam: unloaded" in land
            and land.index("freecam: off at") < land.index("freecam: unloaded")
            and "freecam: generation 23 in" in land
        ),
        "the panel: mods, values (one changed), history": all(x in panel for x in panel_lines),
        "a reload from a path with a space": "freecam: generation 24 in" in latest
        and "dev builds/freecam.dylib" in latest,
        "latest: back to the dev build after the start version": (
            "freecam: generation 25 in, 3 of 3 mods (start version)" in latest and "freecam: generation 26 in" in latest
        ),
        **socket_checks(out),
        "map screenshot after the reloads": (out / "map2.png").is_file(),
    }


def start_game(app: Path, out: Path, game_log: IO[str], extra: dict[str, str] | None = None) -> subprocess.Popen[bytes]:
    """The app's game on the session's folder (extra: more environment), its output into game_log."""
    root = app / "Contents/Resources/totk"
    version = next(p.name for p in sorted((root / "rewritten").iterdir()) if p.is_dir())
    return subprocess.Popen(
        [root / "build/totk-native", f"rewritten/{version}", "boot"],
        cwd=root,
        env={**session_env(out), **(extra or {})},
        stdout=game_log,
        stderr=subprocess.STDOUT,
        start_new_session=True,
    )


# a research game's limits: upstream closes a scripted game after its expected time (+60 s) or when idle (no line in its
# input file; the socket's commands do not count)
RESEARCH_LIMITS = {"TOTK_SLOT_EXPECT_S": "10800", "TOTK_AGENT_IDLE_S": "1800"}


def session(app: Path, out: Path, build: Path, mods: str | None = None) -> None:
    """A game for research that stays up until it closes: tools/zn on its socket, buttons with tools/zn pad.

    mods: only these libraries (comma-separated, e.g. "bow_fuse"; "" none), so their hooks leave trace stubs free.
    """
    out = out.resolve()
    prepare(app, out, build, None, None)
    limits = dict(RESEARCH_LIMITS)
    if mods is not None:
        keep = {m for m in mods.split(",") if m}
        for lib in (out / "mods").glob("*.dylib"):
            if lib.stem not in keep:
                lib.unlink()
        limits["ZONAI_STUBS"] = "4096"  # the small space's stubs for traces (about 50 sites)
    log = out / "game.log"
    with log.open("w") as game_log:
        proc = start_game(app, out, game_log, limits)
        if not wait_for_load(proc, log):
            close(proc, out)
            say("the save did not load", 1)
        say(f"up: export ZONAI_SOCK={out / 'settings/zonai/dev.sock'}; tools/zn pad zr+up 2 (buttons)")
        layout = re.search(r"guest layout: (.*)", log.read_text(encoding="utf-8", errors="replace"))
        say(f"the game's memory: {layout.group(1) if layout else 'not logged'} (tools/zn find ... in <from> <size>)")
        say(f'quit: printf "close\\n" >> {out / "input.txt"}')
        proc.wait()


def check(
    app: Path,
    out: Path,
    build: Path = ROOT / "build",
    prompts: str | None = None,
    controls: str | None = None,
    *,
    reload_test: bool = False,
) -> Result:
    """A scripted session with the libraries (and the reload tests): its checks, also in out/result.json."""
    out = out.resolve()
    prepare(app, out, build, prompts, controls)
    enums_ok = run(ROOT / "tools/gen/enums.py", "check", "--main", main_binary(app)).returncode == 0
    scripts = out / "settings/zonai/scripts"  # the check's scripts (tests/scripts): one works, one fails
    scripts.mkdir(parents=True, exist_ok=True)
    for js in (ROOT / "tests/scripts").glob("*.js"):
        shutil.copy2(js, scripts / js.name)
    log = out / "game.log"
    with log.open("w") as game_log:
        proc = start_game(app, out, game_log)
        loaded = wait_for_load(proc, log)
        try:
            if loaded:
                drive(out, reload_test=reload_test)
        finally:
            close(proc, out)
    text = log.read_text(encoding="utf-8", errors="replace")
    checks = basic_checks(text, out, loaded=loaded) | bow_checks(text, out)
    checks["enums: game_enums.h and game.h's offsets are the game's"] = enums_ok
    if reload_test:
        checks.update(reload_checks(text, out) | bow_reload_checks(text) | sdk_checks(text, out) | script_checks(text))
    result: Result = {"app": str(app), "passed": all(checks.values()), "checks": checks}
    (out / "result.json").write_text(json.dumps(result, indent=1) + "\n")
    return result


def ask_socket(path: Path, line: str, wait: float = 30) -> str:
    """One request to the developer socket: its whole answer."""
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(wait)
    try:
        s.connect(str(path))
        s.sendall((line + "\n").encode())
        data = b""
        while chunk := s.recv(65536):
            data += chunk
        return data.decode(errors="replace")
    except OSError as e:
        return f"error: {e}"
    finally:
        s.close()


TEST_MOD = """#include <zonai/zonai.h>
static const ZNHost *H; static unsigned n;
static void each(ZNContext *c) { (void)c; if (++n % 300 == 1) H->log("test_mod: hook ran %u times", n); }
ZN_MOD(test_mod, 90, "test_mod", "Test mod", "Test", NULL) { H = h; return h->hook(0x62882c, each); }
"""
OLD_ABI = """__attribute__((visibility("default"))) const int hb_abi = 2;  /* built before Zonai Hook */
__attribute__((visibility("default"))) const void *hb_module(int *n) { *n = 0; return 0; }
"""
CART_EXPECT = (
    'ZN_AFTER("shield_surf_wear_load"'  # cart_surf's first site: broken (a name not in the mapping) for the refusal
)
CART_SITE, CART_WORD = 0x2B5054, 0xBD0057E0  # its after hook's place (the game's str s0, [sp, #0x54] there)


def build_variants(out: Path) -> Path:
    """The reload tests' libraries.

    A broken cart_surf, a test mod, an old-ABI one, a korok and a freecam from elsewhere (the freecam another byte, in
    a folder with a space).
    """
    var = out / "variants"
    for d in ("bad", "test", "old", "dev", "dev builds", "sdk"):
        (var / d).mkdir(parents=True, exist_ok=True)
    cart = (ROOT / "mods/cart_surf.c").read_text()
    if CART_EXPECT not in cart:
        say(f"cart_surf.c has no {CART_EXPECT}: the refusal test needs it", 1)
    (var / "bad/cart_surf.c").write_text(cart.replace(CART_EXPECT, CART_EXPECT.replace("_load", "_gone")))
    (var / "test/test_mod.c").write_text(TEST_MOD)
    (var / "old/old.c").write_text(OLD_ABI)
    freecam = (ROOT / "mods/freecam.c").read_text() + '__attribute__((used)) static const char variant[] = "dev";\n'
    (var / "dev builds/freecam.c").write_text(freecam)
    shutil.copy2(out / "mods/korok.dylib", var / "dev/korok-1.dylib")
    old = run("xcrun", "clang", "-arch", "arm64", "-dynamiclib", var / "old/old.c", "-o", var / "old/old.dylib")
    built = [
        build_lib(var / "bad/cart_surf.c", var / "bad/cart_surf.dylib"),
        build_lib(var / "test/test_mod.c", var / "test/test_mod.dylib"),
        build_lib(var / "dev builds/freecam.c", var / "dev builds/freecam.dylib"),
        build_lib(ROOT / "tests/mods/svc_a.c", var / "sdk/svc_a.dylib"),
        build_lib(ROOT / "tests/mods/svc_b.c", var / "sdk/svc_b.dylib"),
        old.returncode == 0,
    ]
    if not all(built):
        say("the test variants do not build")
    return var


def socket_phase(out: Path, cmds: Path) -> None:
    """The developer socket: read, dis, window, trace, then a watch while a switch goes off and on."""
    sock = out / "settings/zonai/dev.sock"
    questions = (
        "read main+0x628828 1 u32",
        "read [g_vr_cam+8] 32",
        "dis main+0x62882c 4",
        "window",
        "trace main+0x62882c 5 5",
        "read main+0x62882c 1 u32",
    )
    answers = {q: ask_socket(sock, q) for q in questions}

    def watched() -> None:
        answers["watch"] = ask_socket(sock, "watch sw:cart_surf u32 4 60")

    t = threading.Thread(target=watched)
    t.start()
    time.sleep(1)
    send(cmds, "set cart_surf 0", 1)
    send(cmds, "set cart_surf 1", 3)
    t.join()
    (out / "socket.json").write_text(json.dumps(answers, indent=1) + "\n")


def reload_more(out: Path, cmds: Path) -> None:
    """Each phase after a "mark" line in the log."""
    var, mods = build_variants(out), out / "mods"
    send(cmds, "mark twenty")
    for _ in range(20):
        send(cmds, f"reload! {mods / 'freecam.dylib'}")
    time.sleep(8)
    phases = [
        ("unchanged", [(f"reload {mods / 'korok.dylib'}", 2)]),
        ("refused", [(f"reload {var / 'bad/cart_surf.dylib'}", 2), (f"word {CART_SITE:x}", 1)]),
        ("added", [(f"reload {var / 'test/test_mod.dylib'}", 6)]),
        ("unloaded", [("unload test_mod", 2), ("word 62882c", 1)]),
        ("old", [(f"reload {var / 'old/old.dylib'}", 1)]),
        ("keep", [(f"reload! {var / 'dev/korok-1.dylib'}", 2), ("keep korok", 1), ("start korok", 2)]),
        ("land", [("freecam", 3), ("unload freecam", 3), ("start freecam", 3)]),
        ("latest", [(f"reload {var / 'dev builds/freecam.dylib'}", 3), ("start freecam", 3), ("latest freecam", 3)]),
    ]
    for mark, lines in phases:
        send(cmds, f"mark {mark}")
        for line, wait in lines:
            send(cmds, line, wait)
    bow_reload_phase(out, cmds)
    send(cmds, "mark socket")
    socket_phase(out, cmds)
    sdk_phase(out, cmds, var)
    scripts_phase(out, cmds)
    send(cmds, "mark panel")
    for line, wait in [
        ("panel open", 2),
        ("panel down", 1),
        ("panel down", 1),
        ("panel page 1", 2),
        ("panel down", 1),
        ("panel down", 1),
        ("panel right", 1),
        ("state", 1),
        ("panel page 2", 2),
        ("panel close", 1),
    ]:
        send(cmds, line, wait)


# ---- bench: four orbits over towns, a flight over Hyrule Field (start heights measured); upstream's bench_run.py ----
Point = tuple[float, float, float]
Frame = dict[str, object]
Scene = dict[str, object]


def look(eye: Sequence[float], at: Sequence[float]) -> list[float]:
    """The unit vector from eye to at."""
    return [round(c / math.dist(at, eye), 5) for c in (at[0] - eye[0], at[1] - eye[1], at[2] - eye[2])]


def keyframe(t: float, eye: Sequence[float], fwd: list[float]) -> Frame:
    """bench_run's keyframe: at t seconds, the camera at eye looking along fwd (50 degrees)."""
    return {
        "time": t,
        "pos": [round(v, 2) for v in eye],
        "forward": fwd,
        "up": [0, 1, 0],
        "fov": round(math.radians(50), 5),
    }


def orbit(name: str, c: Point, r: float, h: float) -> Scene:
    """Once around c (radius r, h above it) in 40 s, looking 10 m above it."""
    eyes = [
        [c[0] + r * math.cos(math.radians(45 * i)), c[1] + h, c[2] + r * math.sin(math.radians(45 * i))]
        for i in range(9)
    ]
    frames = [keyframe(40 * i / 8, e, look(e, [c[0], c[1] + 10, c[2]])) for i, e in enumerate(eyes)]
    return {"name": name, "player_start": list(c), "keyframes": frames}


def fly(name: str, s: Point, a: tuple[float, float], b: tuple[float, float], h: float) -> Scene:
    """From a to b (x, z) in 40 s, h above the start s, looking ahead."""
    frames: list[Frame] = []
    for u in [i / 8 for i in range(9)]:
        e = [a[0] + (b[0] - a[0]) * u, s[1] + h, a[1] + (b[1] - a[1]) * u]
        frames.append(keyframe(40 * u, e, look(e, [e[0] + b[0] - a[0], s[1], e[2] + b[1] - a[1]])))
    return {"name": name, "player_start": list(s), "keyframes": frames}


def route() -> list[Scene]:
    """The benchmark's scenes."""
    return [
        orbit("Kakariko", (1817.0, 218.4, 988.0), 150, 55),
        orbit("Korok Forest", (411.0, 249.8, -2171.0), 130, 70),
        orbit("Hateno", (3545.0, 252.9, 2090.0), 180, 60),
        orbit("Plains", (865.0, 115.5, 811.1), 140, 45),
        fly("Hyrule Field", (339.0, 145.8, 1095.0), (339.0, 1095.0), (60.0, 760.0), 45),
    ]


def bench_one(app: str, out: str, upstream: str, env: Iterable[str]) -> None:
    """In a child process (bench_run exits on failure): its scene hours ours, its clock finder (1.2.1's) off."""
    sys.path.insert(0, str(Path(upstream) / "games/totk/scripts"))
    bench_run: Any = importlib.import_module("bench_run")  # upstream's, from its checkout

    def no_clock(*_args: object, **_kwargs: object) -> None:
        return None

    bench_run.SCENE_HOUR.update({"Hateno": 15, "Hyrule Field": 10, "Plains": 12})
    bench_run.find_clock = no_clock
    with tempfile.NamedTemporaryFile("w", encoding="utf-8", suffix=".json", delete=False) as f:
        json.dump(route(), f)
    base_env = ["TOTK_UNCAPPED_HZ=240", f"TOTK_ROMFS_MODS={DATA / 'mods/v143'}", "TOTK_IGNORE_USER_INPUT=1"]
    sys.argv = ["bench_run.py", "--app", app, "--out", out, "--route-file", f.name, "--scenes", "all", "--save", "own"]
    sys.argv += [x for e in [*base_env, *env] for x in ("--env", e)]
    bench_run.main()


A_FPS, A_LOW = 0.92, 0.8  # B passes with at least these parts of A's average and 1 % low frame rates


def bench(
    a: Path,
    b: Path,
    out: Path,
    a_env: Sequence[str] = (),
    b_env: Sequence[str] = (),
    upstream: Path = UPSTREAM,
) -> bool:
    """A B B A on the route: B passes unless it is slower than the noise allows."""
    out.mkdir(parents=True, exist_ok=True)
    total: dict[str, list[dict[str, float]]] = {"A": [], "B": []}
    for label, app, env in [("A1", a, a_env), ("B1", b, b_env), ("B2", b, b_env), ("A2", a, a_env)]:
        say(f"benchmark {label}: {app}")
        if run(sys.executable, __file__, "_bench_one", app, out / label, upstream, *env).returncode:
            say(f"benchmark {label} failed ({out / label})", 2)
        report = json.loads((out / label / "report.json").read_text())
        total[label[0]].append(next(r for r in report if r["segment"] == "Total"))

    def avg(side: str, key: str) -> float:
        return sum(r[key] for r in total[side]) / len(total[side])

    passed = avg("B", "avg_fps") >= A_FPS * avg("A", "avg_fps") and avg("B", "low_1") >= A_LOW * avg("A", "low_1")
    side_a = f"A {avg('A', 'avg_fps'):.1f} FPS (1% low {avg('A', 'low_1'):.1f})"
    side_b = f"B {avg('B', 'avg_fps'):.1f} (1% low {avg('B', 'low_1'):.1f})"
    say(f"route: {side_a}, {side_b}: {'passed' if passed else 'B is slower than the noise allows'}")
    return passed


# ---- update ----
def git(*args: str) -> str:
    """A git command in upstream's checkout: its output."""
    return run("git", "-C", UPSTREAM, *args, quiet=True, check=True).stdout.strip()


def backup(app: Path, dest: Path, backups: Path) -> None:
    """The app, the data, the loader and the libraries; only the last three backups kept."""
    dest.mkdir(parents=True)
    run("cp", "-Rc", app, dest / app.name, check=True)
    run("cp", "-Rc", DATA, dest / "TOTK-data", check=True)
    if LIB_HOME.exists():
        shutil.copy2(LIB_HOME, dest / LIB_HOME.name)
    if MODS_HOME.exists():
        shutil.copytree(MODS_HOME, dest / "mods")
    for old in sorted(p for p in backups.iterdir() if p.name.startswith(("update-", "sync-")))[:-3]:
        shutil.rmtree(old, ignore_errors=True)


def restore(app: Path, dest: Path, runs: Path, before: str, text: str, code: int = 1) -> None:
    """The backup back in place (the updated app kept in the run's folder), upstream's checkout as it was."""
    if app.exists():
        run("mv", app, runs / f"updated {app.name}", check=True)
    run("cp", "-Rc", dest / app.name, app, check=True)
    if (dest / LIB_HOME.name).exists():
        shutil.copy2(dest / LIB_HOME.name, LIB_HOME)
    else:
        LIB_HOME.unlink(missing_ok=True)
    shutil.rmtree(MODS_HOME, ignore_errors=True)
    if (dest / "mods").exists():
        shutil.copytree(dest / "mods", MODS_HOME)
    run(LSREGISTER, "-f", app)
    git("checkout", "-q", "--detach", before)
    say(f"{text}; the backup is back in place ({dest})", code)


def update_runtime(app: Path, runs: Path) -> bool:
    """Upstream's update_runtime.py on the app (its output in the run's update-app.log)."""
    venv = UPSTREAM / "games/totk/.venv"
    if not venv.exists():
        venv.symlink_to(WORK / "totk/.venv")
    python = info(app).get("MNGBuildPython") or sys.executable
    with (runs / "update-app.log").open("w") as f:
        return run(python, UPSTREAM / "update_runtime.py", app, "--work", WORK, cwd=UPSTREAM, log=f).returncode == 0


def update(app: Path, backups: Path, *, bench_too: bool, force: bool, no_install: bool) -> None:
    """Upstream's latest into the app: backup, update, install, check (and bench); a failure puts the backup back."""
    name = datetime.datetime.now().astimezone().strftime("%Y%m%d-%H%M%S")
    runs, dest = RUNS / f"update-{name}", backups / f"update-{name}"
    runs.mkdir(parents=True)
    if game_running():
        say("a game is running: close it first", 1)
    if git("status", "--porcelain", "--untracked-files=no"):
        say(f"{UPSTREAM} has changes of its own", 1)
    before = git("rev-parse", "HEAD")
    git("fetch", "-q", "origin")
    new = int(git("rev-list", "--count", "HEAD..origin/main"))
    if not new and not force:
        say("up to date with upstream (--force updates and checks anyway)", 0)
    git("checkout", "-q", "--detach", "origin/main")
    head = git("rev-parse", "--short=7", "HEAD")
    say(f"{new} upstream commits: {head}")
    had_lib = "DYLD_INSERT_LIBRARIES" in (info(app).get("LSEnvironment") or {})
    backup(app, dest, backups)
    if not update_runtime(app, runs):
        restore(app, dest, runs, before, f"the app's update failed ({runs / 'update-app.log'})")
    install(app)
    r = check(app, runs / "check", LIB_HOME.parent)
    if not r["passed"]:
        restore(app, dest, runs, before, "the check failed: " + ", ".join(k for k, v in r["checks"].items() if not v))
    a_env: list[str] = []
    if had_lib and (dest / LIB_HOME.name).exists():
        a_env = [f"DYLD_INSERT_LIBRARIES={dest / LIB_HOME.name}", f"ZONAI_MODS={dest / 'mods'}"]
    b_env = [f"DYLD_INSERT_LIBRARIES={LIB_HOME}", f"ZONAI_MODS={MODS_HOME}"]
    if bench_too and not bench(dest / app.name, app, runs / "bench", a_env, b_env):
        restore(app, dest, runs, before, "the benchmark did not pass")
    if no_install:
        restore(app, dest, runs, before, f"upstream {head} passed; --no-install", 0)
    say(f"done: upstream {head} with the library; the backup is {dest}")


def parser() -> argparse.ArgumentParser:
    """The commands and their options."""
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("install")
    p.add_argument("--app", type=Path, default=APP)
    p.add_argument("--remove", action="store_true")
    for name in ("check", "session"):  # a game on a test copy
        p = sub.add_parser(name)
        p.add_argument("--app", type=Path, required=True)
        p.add_argument("--out", type=Path, required=True)
        p.add_argument("--build", type=Path, default=ROOT / "build")
        if name == "session":
            p.add_argument("--mods", help='only these libraries, comma-separated ("": none)')
        if name == "check":
            p.add_argument("--prompts")
            p.add_argument("--controls")
            p.add_argument("--reload-test", action="store_true")
    p = sub.add_parser("update")
    p.add_argument("--app", type=Path, default=APP)
    p.add_argument("--bench", action="store_true")
    p.add_argument("--force", action="store_true")
    p.add_argument("--no-install", action="store_true")
    p.add_argument("--backups", type=Path, default=BACKUPS)
    p = sub.add_parser("bench")
    p.add_argument("--a", type=Path, required=True)
    p.add_argument("--b", type=Path, required=True)
    p.add_argument("--out", type=Path, default=RUNS / "bench")
    p.add_argument("--a-env", action="append", default=[])
    p.add_argument("--b-env", action="append", default=[])
    return ap


def main() -> None:
    """The command line (and the benchmark's child process)."""
    if sys.argv[1:2] == ["_bench_one"]:
        app, out, upstream = sys.argv[2:5]
        bench_one(app, out, upstream, sys.argv[5:])
        sys.exit(0)
    a = parser().parse_args()
    if a.cmd != "bench" and game_running():
        say("a game is running: close it first", 1)
    if a.cmd == "install":
        install(a.app, remove=a.remove)
    elif a.cmd == "check":
        r = check(a.app, a.out, a.build, a.prompts, a.controls, reload_test=a.reload_test)
        for k, v in r["checks"].items():
            print(f"{'ok  ' if v else 'FAIL'} {k}")
        say("passed" if r["passed"] else "FAILED", 0 if r["passed"] else 1)
    elif a.cmd == "session":
        session(a.app, a.out, a.build, a.mods)
    elif a.cmd == "update":
        update(a.app, a.backups, bench_too=a.bench, force=a.force, no_install=a.no_install)
    else:
        sys.exit(0 if bench(a.a, a.b, a.out, a.a_env, a.b_env) else 1)


if __name__ == "__main__":
    main()
