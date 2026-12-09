"""The SDK: natives, nodes, game data, enums, events, the store, through the socket and the log."""

from __future__ import annotations

import json
import re
import sys
import time
from typing import TYPE_CHECKING

from zonai.check.bow import BOW_FUSED
from zonai.check.util import answer_number, between, counts
from zonai.common import ROOT, run
from zonai.game import ask_socket, press, send

if TYPE_CHECKING:
    from pathlib import Path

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
