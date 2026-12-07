#!/usr/bin/env python3
"""hb.py: install, check, benchmark and update the homebrew loader and its mod libraries. The running game itself:
make reload and tools/hb (the loader's developer socket); the player: the Homebrew panel (key 9) and menu.

  install [--app A] [--remove]   build; the loader and all libraries into <data>/homebrew (the start versions:
                                 homebrew/mods/<lib>.dylib), the loader in the app's Info.plist
  check --app A --out DIR [--build DIR] [--prompts playstation] [--controls "south = a\\neast = b"] [--reload-test]
                                 a scripted session with the libraries: every mod in, the free camera flying (and back);
                                 --reload-test: one library reloaded while it flies, 20 in a row, an unchanged one skipped,
                                 a refused one, a mod library added and unloaded, the free camera unloaded while flying,
                                 keep / start, a path with a space, latest, an old-ABI library refused, the panel and the
                                 menu, the developer socket (read, dis, trace, watch, window)
  update [--bench] [--force] [--no-install] [--app A] [--backups DIR]
                                 upstream's latest into the app: backup, update_runtime.py, install, check (and bench);
                                 any failure puts the backup back; --no-install: try it, then put the backup back
  bench --a A --b B [--a-env K=V] [--b-env K=V]   A B B A on a fixed route; fails when B is slower than the noise"""

import argparse, datetime, json, math, os, plistlib, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path

ROOT, HOME = Path(__file__).resolve().parents[1], Path.home()
APP, UPSTREAM, WORK = (
    Path("/Applications/Tears of the Kingdom.app"),
    HOME / "Developer/MacNativeGames",
    HOME / "Developer/TOTK_build",
)
DATA = HOME / "Library/Application Support/MacNativeGames/TOTK"
LIB_HOME, BACKUPS, RUNS = (
    DATA / "homebrew/libtotk-homebrew.dylib",
    HOME / "Developer/TOTK-backups",
    HOME / "Developer/TOTK-sync-runs",
)
MODS_HOME = DATA / "homebrew/mods"
OLD_MODULE = DATA / "homebrew/libtotk-homebrew-mods.dylib"  # the single module before the libraries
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
]
LIBS = ["bow", "cart_surf", "freecam", "korok", "prompts"]
run = lambda *a, **k: subprocess.run([str(x) for x in a], **k)
info = lambda app: plistlib.loads((Path(app) / "Contents/Info.plist").read_bytes())
game_running = lambda: run("pgrep", "-q", "-f", "build/totk-native|MacOS/TOTK").returncode == 0


def say(text, code=None):
    print(f"[hb] {text}", flush=True)
    if code is not None:
        sys.exit(code)


# ---- install ----
def set_lib(
    app, value
):  # LSEnvironment DYLD_INSERT_LIBRARIES (None: out); signed again as upstream signs, when it changed
    path = Path(app) / "Contents/Info.plist"
    plist = plistlib.loads(path.read_bytes())
    env = dict(plist.get("LSEnvironment") or {})
    if env.get("DYLD_INSERT_LIBRARIES") == value:
        return
    env.pop("DYLD_INSERT_LIBRARIES", None) if value is None else env.update(DYLD_INSERT_LIBRARIES=value)
    plist["LSEnvironment"] = env
    path.write_bytes(plistlib.dumps(plist))
    run(
        "codesign",
        "--force",
        "--sign",
        "-",
        f'-r=designated => identifier "{plist["CFBundleIdentifier"]}"',
        app,
        check=True,
        capture_output=True,
    )
    if run("codesign", "--verify", "--strict", app, capture_output=True).returncode:
        say(f"{app}: the signature does not verify", 1)
    run(LSREGISTER, "-f", app)


def place(src, dest):  # a new file renamed over the old: a running game keeps the one it mapped
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dest.with_suffix(".new"))
    dest.with_suffix(".new").replace(dest)


def install(app, remove=False):
    if remove:
        set_lib(app, None)
        return say(f"{app}: the library is out")
    if run("make", cwd=ROOT).returncode:
        say("the library does not build", 1)
    place(ROOT / "build/libtotk-homebrew.dylib", LIB_HOME)
    for f in sorted((ROOT / "build/mods").glob("*.dylib")):
        place(f, MODS_HOME / f.name)
    OLD_MODULE.unlink(missing_ok=True)
    set_lib(app, str(LIB_HOME))
    say(f"{app}: loads {LIB_HOME} and the libraries in {MODS_HOME} at its next start")
    return LIB_HOME


def build_lib(src, out):  # a library from one mod file and the shared code (a variant for tests)
    files = [str(src)] + sorted(str(f) for f in (ROOT / "src/mods/lib").glob("*.c"))
    return (
        run(
            "xcrun",
            "clang",
            "-arch",
            "arm64",
            "-O2",
            "-Wall",
            "-Wextra",
            "-Werror",
            "-mmacosx-version-min=14.0",
            "-fvisibility=hidden",
            "-dynamiclib",
            "-Wl,-dead_strip",
            f"-I{ROOT / 'src/mods'}",
            *files,
            "-o",
            out,
        ).returncode
        == 0
        and run("codesign", "-s", "-", "-f", out, capture_output=True).returncode == 0
    )


# ---- check: a scripted session (a copy of the newest save, the app's shader cache, the libraries injected) ----
def check(app, out, build=ROOT / "build", prompts=None, controls=None, reload_test=False):
    out = Path(out).resolve()
    shutil.rmtree(out, ignore_errors=True)
    (out / "settings").mkdir(parents=True)
    root = Path(app) / "Contents/Resources/totk"
    (out / "settings/homebrew-mods.txt").write_text("none\n")
    if prompts:
        (out / "settings/prompt-icons.txt").write_text(prompts + "\n")
    if controls:
        (out / "settings/controls.txt").write_text(controls.replace("\\n", "\n") + "\n")
    shutil.copytree(DATA / "profile", out / "profile", symlinks=True)
    shutil.copytree(Path(build) / "mods", out / "mods")  # the start versions (keep writes here)
    shutil.copy2(
        Path(build) / "libtotk-homebrew.dylib", out / "libtotk-homebrew.dylib"
    )  # its own copy: a build meanwhile never touches the running one
    chain = next(p for p in (root / "build/shader-cache").iterdir() if p.name.startswith("rt-"))
    run("cp", "-Rc", chain, out / "cache", check=True)
    inp, cmds, log = out / "input.txt", out / "commands.txt", out / "game.log"
    inp.write_text("")
    cmds.write_text("")
    env = dict(
        os.environ,
        TOTK_PROFILE_DIR=out / "profile",
        TOTK_SHADER_CACHE=out / "cache",
        TOTK_GAME_SLOT_DIR=DATA / "game-slot",
        TOTK_ROMFS_PROOF_DIR=DATA,
        TOTK_SHARED_FONTS="extracted/firmware/shared-fonts",
        TOTK_INPUT_FILE=inp,
        TOTK_SHADER_CONTRIB=out / "contrib.txt",
        TOTK_SLOT_OWNER="homebrew",
        TOTK_SLOT_PURPOSE="homebrew check",
        TOTK_AUTOLOAD=1,
        TOTK_GPU_ALLOW_SUBMIT=1,
        TOTK_GPU_WIDEN=1,
        TOTK_GPU_BLOCKRT=1,
        TOTK_GPU_MIDCLEAR=1,
        TOTK_RENDER_RES="1920x1080",
        TOTK_OUTPUT_RES="1920x1080",
        TOTK_IGNORE_USER_INPUT=1,
        TOTK_CONTROLS=out / "settings/controls.txt",
        TOTK_ROMFS_MODS=DATA / "mods/v143",
        TOTK_HOMEBREW_INPUT=cmds,
        TOTK_HOMEBREW_LOG=out / "homebrew.log",
        DYLD_INSERT_LIBRARIES=out / "libtotk-homebrew.dylib",
        TOTK_HOMEBREW_MODS=out / "mods",
    )
    env.pop("TOTK_SURVEY", None)
    version = next(p.name for p in sorted((root / "rewritten").iterdir()) if p.is_dir())
    proc = subprocess.Popen(
        [root / "build/totk-native", f"rewritten/{version}", "boot"],
        cwd=root,
        env={k: str(v) for k, v in env.items()},
        stdout=open(log, "w"),
        stderr=subprocess.STDOUT,
        start_new_session=True,
    )

    def send(f, line, wait=0.0):
        with open(f, "a") as h:
            h.write(line + "\n")
        time.sleep(wait)

    end = time.time() + 900
    while (
        time.time() < end and proc.poll() is None and "[autoload] load started" not in log.read_text(errors="replace")
    ):
        time.sleep(1)
    loaded = "[autoload] load started" in log.read_text(errors="replace")
    try:
        if loaded:
            time.sleep(45)
            send(inp, "key 48 150", 4)
            send(inp, f"shot {out / 'map.png'}", 3)
            send(inp, "key 48 150", 4)  # the map's prompts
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
            if reload_test:
                reload_more(out, lambda line, wait=0.0: send(cmds, line, wait))
                send(inp, "key 48 150", 4)
                send(inp, f"shot {out / 'map2.png'}", 3)
                send(inp, "key 48 150", 4)
    finally:
        if proc.poll() is None:
            send(inp, "close")
            try:
                proc.wait(30)
            except subprocess.TimeoutExpired:
                proc.kill()
    text = log.read_text(errors="replace")
    expected = [m for m in MODS if m != "ps_prompts" or (DATA / "mods/v143/Font/Font.Nin_NX_NVN.bfarc.zs").is_file()]
    on, off = re.search(r"freecam on at (\S+) (\S+) (\S+)", text), re.search(r"freecam off at (\S+) (\S+) (\S+)", text)
    checks = {
        "save loaded": loaded,
        **{f"{m} in": f"[homebrew] {m} in" in text for m in expected},
        "summary": f"[homebrew] mods: {len(expected)} of 8 in, {len(expected)} switched on, 5 libraries (started)"
        in text,
        "free camera drives the camera": "freecam driving the gameplay camera" in text,
        "free camera flew > 20 m and let go": bool(on and off)
        and math.dist(map(float, on.groups()), map(float, off.groups())) > 20,
        "no failure line": not re.search(
            r"(?m)^\[totk\] FAIL|fatal error|Assertion failed|not 1\.4\.3\'s (?!bd46f401)|no veneer space|no stub space|no 1\.4\.3 main|outside an install",
            text,
        ),
        "upstream draws its own prompts through the hook": "prompts itself" in text,
        "map screenshot": (out / "map.png").is_file(),
    }
    if reload_test:
        part = (
            lambda a, b=None: text.split(f"[homebrew] mark {a}")[-1].split(f"[homebrew] mark {b}")[0]
            if f"[homebrew] mark {a}" in text
            else ""
        )
        first = text.split("[homebrew] mark twenty")[0]
        s3, s5, s7, s8, s9 = (
            part("refused", "added"),
            part("unloaded", "old"),
            part("keep", "land"),
            part("land", "latest"),
            part("panel"),
        )
        s10 = part("latest", "socket")
        sk = json.loads((out / "socket.json").read_text()) if (out / "socket.json").exists() else {}
        word = (
            lambda q: int(re.search(r"\((\d+)\)", sk.get(q, "")).group(1))
            if re.search(r"\((\d+)\)", sk.get(q, ""))
            else -1
        )  # a u32 read: "0x... (decimal)"
        checks.update(
            {
                "one library reloaded while it flies (freecam generation 2, the others not)": "[homebrew] freecam: generation 2 in"
                in first
                and not re.search(r"\] (korok|cart_surf|prompts|bow): generation 2 in", first),
                'the flight went on (one "on at")': first.count("freecam on at") == 1,
                "20 forced reloads in a row: freecam generation 22": "freecam: generation 22 in"
                in part("twenty", "unchanged"),
                "an unchanged library skipped": "korok: unchanged, skipped" in part("unchanged", "refused"),
                "a broken cart_surf refused, its running veneer kept": "cart_surf: generation 2 refused" in s3
                and bool(re.search(r"main\+0x2b5050 (?!bd46f400)[0-9a-f]{8}", s3))
                and "main+0x2b5050: the game" not in s3,
                "a mod library added live, its hook running": "test_mod: generation 1 in" in part("added", "unloaded")
                and "test_mod: hook ran" in part("added", "unloaded"),
                "unloaded: its site the game's own again": "main+0x62882c: the game's own again" in s5
                and "main+0x62882c f9401108" in s5,
                "an old-ABI library refused": "old: refused (built for another loader ABI)" in part("old", "keep"),
                "keep / start round trip": "korok: generation 2 kept as the start version" in s7
                and "korok: unchanged, skipped" in s7
                and (out / "mods/.previous/korok.dylib").is_file(),
                "the free camera unloaded while flying lands first": "freecam off at" in s8
                and "freecam: unloaded" in s8
                and s8.index("freecam off at") < s8.index("freecam: unloaded")
                and "freecam: generation 23 in" in s8,
                "the panel: mods, values (one changed), history": all(
                    x in s9
                    for x in (
                        "panel: open, page Mods",
                        "panel: open, page Values",
                        "state value freecam.speed = 14",
                        "panel: open, page History",
                        "panel: closed",
                    )
                ),
                "the menu: generations with their badges": bool(
                    re.search(r"menu: Generation \d+ · \d\d:\d\d \((start|dev)\)", s9)
                ),
                "a reload from a path with a space": "freecam: generation 24 in" in s10
                and "dev builds/freecam.dylib" in s10,
                "latest: back to the dev build after the start version": "freecam: generation 25 in, 3 of 3 mods (start version)"
                in s10
                and "freecam: generation 26 in" in s10,
                "socket read: the hook's branch at main+0x628828": ((word("read main+0x628828 1 u32") >> 26) & 0x3F)
                == 5
                and sk.get("read main+0x628828 1 u32", "").endswith("ok\n"),
                "socket read through a pointer ([g_vr_cam+8])": sk.get("read [g_vr_cam+8] 32", "").endswith("ok\n"),
                "socket dis: the camera update's words": "f9401108" in sk.get("dis main+0x62882c 4", ""),
                "socket window": bool(re.search(r"window \d+ ", sk.get("window", ""))),
                "socket trace: 5 hits with a backtrace, the site its own again": int(
                    (re.search(r": (\d+) hits", sk.get("trace main+0x62882c 5 5", "")) or ["", "0"])[1]
                )
                >= 5
                and "  bt main+" in sk.get("trace main+0x62882c 5 5", "")
                and word("read main+0x62882c 1 u32") == 0xF9401108,
                "socket watch: a switch going off and on": len(
                    re.findall(r"\+\d+\.\d+ s sw|\+\d+\.\d+ s ", sk.get("watch", ""))
                )
                >= 3,
                "map screenshot after the reloads": (out / "map2.png").is_file(),
            }
        )
    result = dict(app=str(app), passed=all(checks.values()), checks=checks)
    (out / "result.json").write_text(json.dumps(result, indent=1) + "\n")
    return result


def ask_socket(path, line, wait=30):  # one request to the developer socket, its whole answer
    import socket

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


def reload_more(out, send):  # each phase after a "mark" line in the log
    var = Path(out) / "variants"
    for d in ("bad", "test", "old", "dev"):
        (var / d).mkdir(parents=True, exist_ok=True)
    (var / "bad/cart_surf.c").write_text(
        (ROOT / "src/mods/cart_surf.c").read_text().replace("0xbd46f400u)", "0xbd46f401u)")
    )
    (var / "test/test_mod.c").write_text(
        '#include "../hb.h"\nstatic const HBHost *H; static unsigned n;\n'
        'static void each(HBContext *c) { (void)c; if (++n % 300 == 1) H->log("test_mod: hook ran %u times", n); }\n'
        'MOD(test_mod, 90, "test_mod", "Test mod", "Test", NULL) { H = h; return h->hook(0x62882c, each); }\n'
    )
    (var / "old/old.c").write_text(
        '__attribute__((visibility("default"))) const int hb_abi = 1;\n'
        '__attribute__((visibility("default"))) const void *hb_module(int *n) { *n = 0; return 0; }\n'
    )
    built = (
        build_lib(var / "bad/cart_surf.c", var / "bad/cart_surf.dylib")
        and build_lib(var / "test/test_mod.c", var / "test/test_mod.dylib")
        and run(
            "xcrun", "clang", "-arch", "arm64", "-dynamiclib", var / "old/old.c", "-o", var / "old/old.dylib"
        ).returncode
        == 0
    )
    if not built:
        say("the test variants do not build")
    shutil.copy2(Path(out) / "mods/korok.dylib", var / "dev/korok-1.dylib")
    (var / "dev builds").mkdir(exist_ok=True)  # a path with a space; a build unlike the start version (another byte)
    (var / "dev builds/freecam.c").write_text(
        (ROOT / "src/mods/freecam.c").read_text() + '__attribute__((used)) static const char variant[] = "dev";\n'
    )
    if not build_lib(var / "dev builds/freecam.c", var / "dev builds/freecam.dylib"):
        say("the dev build does not build")
    mods = Path(out) / "mods"
    send("mark twenty")
    [send(f"reload! {mods / 'freecam.dylib'}") for _ in range(20)]
    time.sleep(8)
    send("mark unchanged")
    send(f"reload {mods / 'korok.dylib'}", 2)
    send("mark refused")
    send(f"reload {var / 'bad/cart_surf.dylib'}", 2)
    send("word 2b5050", 1)
    send("mark added")
    send(f"reload {var / 'test/test_mod.dylib'}", 6)
    send("mark unloaded")
    send("unload test_mod", 2)
    send("word 62882c", 1)
    send("mark old")
    send(f"reload {var / 'old/old.dylib'}", 1)
    send("mark keep")
    send(f"reload! {var / 'dev/korok-1.dylib'}", 2)
    send("keep korok", 1)
    send("start korok", 2)
    send("mark land")
    send("freecam", 3)
    send("unload freecam", 3)
    send("start freecam", 3)
    send("mark latest")
    send(f"reload {var / 'dev builds/freecam.dylib'}", 3)
    send("start freecam", 3)
    send("latest freecam", 3)
    send("mark socket")
    sock = Path(out) / "settings/homebrew/dev.sock"
    answers = {}
    for q in (
        "read main+0x628828 1 u32",
        "read [g_vr_cam+8] 32",
        "dis main+0x62882c 4",
        "window",
        "trace main+0x62882c 5 5",
        "read main+0x62882c 1 u32",
    ):
        answers[q] = ask_socket(sock, q)

    def watched():
        answers["watch"] = ask_socket(sock, "watch sw:cart_surf u32 4 60")

    import threading

    t = threading.Thread(target=watched)
    t.start()
    time.sleep(1)
    send("set cart_surf 0", 1)
    send("set cart_surf 1", 3)
    t.join()
    (Path(out) / "socket.json").write_text(json.dumps(answers, indent=1) + "\n")
    send("mark panel")
    send("panel open", 2)
    send("panel down", 1)
    send("panel down", 1)
    send("panel page 1", 2)
    send("panel down", 1)
    send("panel right", 1)
    send("state", 1)
    send("panel page 2", 2)
    send("panel close", 1)
    send("menu", 1)


# ---- bench: four orbits over towns and a flight over Hyrule Field (start heights measured), upstream's bench_run.py ----
def route():
    look = lambda e, a: [round(c / math.dist(a, e), 5) for c in (a[0] - e[0], a[1] - e[1], a[2] - e[2])]
    key = lambda t, eye, fwd: dict(
        time=t, pos=[round(v, 2) for v in eye], forward=fwd, up=[0, 1, 0], fov=round(math.radians(50), 5)
    )

    def orbit(name, c, r, h):
        eyes = [(math.radians(360 * i / 8), i) for i in range(9)]
        return dict(
            name=name,
            player_start=list(c),
            keyframes=[
                key(40 * i / 8, e, look(e, [c[0], c[1] + 10, c[2]]))
                for a, i in eyes
                for e in [[c[0] + r * math.cos(a), c[1] + h, c[2] + r * math.sin(a)]]
            ],
        )

    def fly(name, s, a, b, h):
        return dict(
            name=name,
            player_start=list(s),
            keyframes=[
                key(40 * u, e, look(e, [e[0] + b[0] - a[0], s[1], e[2] + b[1] - a[1]]))
                for u in [i / 8 for i in range(9)]
                for e in [[a[0] + (b[0] - a[0]) * u, s[1] + h, a[1] + (b[1] - a[1]) * u]]
            ],
        )

    return [
        orbit("Kakariko", (1817.0, 218.4, 988.0), 150, 55),
        orbit("Korok Forest", (411.0, 249.8, -2171.0), 130, 70),
        orbit("Hateno", (3545.0, 252.9, 2090.0), 180, 60),
        orbit("Plains", (865.0, 115.5, 811.1), 140, 45),
        fly("Hyrule Field", (339.0, 145.8, 1095.0), (339.0, 1095.0), (60.0, 760.0), 45),
    ]


def bench_one(app, out, env, upstream):  # in a child process: bench_run exits on failure
    sys.path.insert(0, str(Path(upstream) / "games/totk/scripts"))
    import bench_run

    bench_run.SCENE_HOUR.update({"Hateno": 15, "Hyrule Field": 10, "Plains": 12})
    bench_run.find_clock = lambda s, attempts=8: None
    f = tempfile.NamedTemporaryFile("w", suffix=".json", delete=False)
    json.dump(route(), f)
    f.close()
    sys.argv = [
        "bench_run.py",
        "--app",
        app,
        "--out",
        out,
        "--route-file",
        f.name,
        "--scenes",
        "all",
        "--save",
        "own",
        "--env",
        "TOTK_UNCAPPED_HZ=240",
        "--env",
        f"TOTK_ROMFS_MODS={DATA / 'mods/v143'}",
        "--env",
        "TOTK_IGNORE_USER_INPUT=1",
    ] + [x for e in env for x in ("--env", e)]
    bench_run.main()


def bench(a, b, out, a_env=(), b_env=(), upstream=UPSTREAM):
    out = Path(out)
    out.mkdir(parents=True, exist_ok=True)
    total = {"A": [], "B": []}
    for label, app, env in [("A1", a, a_env), ("B1", b, b_env), ("B2", b, b_env), ("A2", a, a_env)]:
        say(f"benchmark {label}: {app}")
        if run(sys.executable, __file__, "_bench_one", app, out / label, upstream, *env).returncode:
            say(f"benchmark {label} failed ({out / label})", 2)
        total[label[0]].append(
            next(r for r in json.loads((out / label / "report.json").read_text()) if r["segment"] == "Total")
        )
    avg = lambda side, k: sum(r[k] for r in total[side]) / len(total[side])
    passed = avg("B", "avg_fps") >= 0.92 * avg("A", "avg_fps") and avg("B", "low_1") >= 0.8 * avg("A", "low_1")
    say(
        f"route: A {avg('A', 'avg_fps'):.1f} FPS (1% low {avg('A', 'low_1'):.1f}), B {avg('B', 'avg_fps'):.1f} (1% low {avg('B', 'low_1'):.1f}): "
        f"{'passed' if passed else 'B is slower than the noise allows'}"
    )
    return passed


# ---- update ----
def update(app, bench_too, force, no_install, backups):
    git = lambda *a: run("git", "-C", UPSTREAM, *a, capture_output=True, text=True, check=True).stdout.strip()
    name = datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
    runs = RUNS / f"update-{name}"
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
    dest = backups / f"update-{name}"
    dest.mkdir(parents=True)
    had_lib = "DYLD_INSERT_LIBRARIES" in (info(app).get("LSEnvironment") or {})
    run("cp", "-Rc", app, dest / app.name, check=True)
    run("cp", "-Rc", DATA, dest / "TOTK-data", check=True)
    if LIB_HOME.exists():
        shutil.copy2(LIB_HOME, dest / LIB_HOME.name)
    if MODS_HOME.exists():
        shutil.copytree(MODS_HOME, dest / "mods")
    for old in sorted(p for p in backups.iterdir() if p.name.startswith(("update-", "sync-")))[:-3]:
        shutil.rmtree(old, ignore_errors=True)

    def restore(text, code=1):
        if app.exists():
            run("mv", app, runs / f"updated {app.name}", check=True)
        run("cp", "-Rc", dest / app.name, app, check=True)
        shutil.copy2(dest / LIB_HOME.name, LIB_HOME) if (dest / LIB_HOME.name).exists() else LIB_HOME.unlink(
            missing_ok=True
        )
        shutil.rmtree(MODS_HOME, ignore_errors=True)
        if (dest / "mods").exists():
            shutil.copytree(dest / "mods", MODS_HOME)
        run(LSREGISTER, "-f", app)
        git("checkout", "-q", "--detach", before)
        say(f"{text}; the backup is back in place ({dest})", code)

    venv = UPSTREAM / "games/totk/.venv"
    if not venv.exists():
        venv.symlink_to(WORK / "totk/.venv")
    with open(runs / "update-app.log", "w") as f:
        if run(
            info(app).get("MNGBuildPython") or sys.executable,
            UPSTREAM / "update_runtime.py",
            app,
            "--work",
            WORK,
            cwd=UPSTREAM,
            stdout=f,
            stderr=f,
        ).returncode:
            restore(f"the app's update failed ({runs / 'update-app.log'})")
    lib = install(app)
    r = check(app, runs / "check", LIB_HOME.parent)
    if not r["passed"]:
        restore("the check failed: " + ", ".join(k for k, v in r["checks"].items() if not v))
    a_env = (
        [f"DYLD_INSERT_LIBRARIES={dest / LIB_HOME.name}", f"TOTK_HOMEBREW_MODS={dest / 'mods'}"]
        if had_lib and (dest / LIB_HOME.name).exists()
        else []
    )
    if bench_too and not bench(
        dest / app.name, app, runs / "bench", a_env, [f"DYLD_INSERT_LIBRARIES={lib}", f"TOTK_HOMEBREW_MODS={MODS_HOME}"]
    ):
        restore("the benchmark did not pass")
    if no_install:
        restore(f"upstream {head} passed; --no-install", 0)
    say(f"done: upstream {head} with the library; the backup is {dest}")


if __name__ == "__main__":
    if sys.argv[1:2] == ["_bench_one"]:
        bench_one(*sys.argv[2:5], sys.argv[5:])
        sys.exit(0)
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    for cmd, opts in {
        "install": "--app --remove!",
        "check": "--app* --out* --build --prompts --controls --reload-test!",
        "update": "--app --bench! --force! --no-install! --backups",
        "bench": "--a* --b* --out --a-env+ --b-env+",
    }.items():
        p = sub.add_parser(cmd)
        for o in opts.split():
            name = o.rstrip("*!+")
            dflt = {
                "--app": APP,
                "--build": ROOT / "build",
                "--backups": BACKUPS,
                "--out": RUNS / "bench",
                "-n": "30",
            }.get(name)
            if o.endswith("!"):
                p.add_argument(name, action="store_true")
            elif o.endswith("+"):
                p.add_argument(name, action="append", default=[])
            elif not name.startswith("-"):
                p.add_argument(name.rstrip("?"), nargs="*" if name.endswith("?") else "+")
            else:
                p.add_argument(
                    name,
                    required=o.endswith("*"),
                    default=None if o.endswith("*") else dflt,
                    type=Path if name in ("--app", "--out", "--build", "--backups", "--a", "--b", "--dylib") else str,
                )
    a = ap.parse_args()
    if a.cmd != "bench" and game_running():
        say("a game is running: close it first", 1)
    if a.cmd == "install":
        install(a.app, a.remove)
    elif a.cmd == "check":
        r = check(a.app, a.out, a.build, a.prompts, a.controls, a.reload_test)
        for k, v in r["checks"].items():
            print(f"{'ok  ' if v else 'FAIL'} {k}")
        say("passed" if r["passed"] else "FAILED", 0 if r["passed"] else 1)
    elif a.cmd == "update":
        update(a.app, a.bench, a.force, a.no_install, a.backups)
    else:
        sys.exit(0 if bench(a.a, a.b, a.out, a.a_env, a.b_env) else 1)
