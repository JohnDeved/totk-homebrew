// What a script can do in the game, each checked live (docs/game.md, the check's recipes phase): run one with a
// command line (the command file, or tools/zn cmd "recipe ..."), its result in the log ("recipes: ...").
//   recipe where             where the player is and what they hold
//   recipe time <h> <m>      the time of day set (ExecuteWmSetTime), then read back (SeqQueryGetCurrentTime)
//   recipe warp <dx> <dy> <dz>   the player moved by that much (ExecuteActorForceSetPos, as the player)
//   recipe rupees <n>        n rupees more (game data: PlayerStatus.CurrentRupee; a write shows a frame on)
//   recipe give <item> <n>, recipe take <item> <n>   the pouch (Item_Fruit_A, Item_Enemy_18: docs/reference/items.md)
//   recipe spawn <actor>     an actor made in front of the player (docs/reference/actors.md)
//   recipe flag <name> <n>   a game data int set (DemonStatue_MeetCount: docs/reference/gamedata)
// Each runs on the game's main thread (a command is a handler). Left out, not verified: the weather (its node crashes
// the game), heal and damage (the player's life is the actor's: game data's is a copy), stamina.

const say = (text: string): void => console.log(`recipes: ${text}`);
const round = (v: readonly number[]): string => v.map((x) => x.toFixed(1)).join(" ");

function where(): void {
  const here = game.query.GetResidentPlayerPos(); // as game.player.pos(): [x, y, z]
  const held = (["Weapon", "Bow", "Shield"] as const).map((slot) => {
    const actor = game.player.equipped(slot);
    return `${slot} ${actor ? game.actor.name(actor) : "none"}`;
  });
  say(`where ${here.IsValid ? round(here.Pos) : "unknown"}, ${held.join(", ")}`);
}

function time(hour: number, minute: number): void {
  game.execute.WmSetTime({ TimeHour: hour, TimeMin: minute }).then((s) => {
    const now = game.seq.query.GetCurrentTime();
    say(`time ${s.state}, now ${now.Hour}:${String(now.Minute).padStart(2, "0")}`);
  });
}

function warp(by: [number, number, number]): void {
  const from = game.player.pos();
  if (!from) {
    say("warp: no player");
    return;
  }
  const to = game.vec.add(from, by);
  game.execute.ActorForceSetPos({ Destination: to }, "player").then((s) => {
    game.after(300, () => {
      const now = game.player.pos(); // the player is placed as the game's frame runs, then lands
      say(`warp ${s.state}, moved ${now ? game.vec.len(game.vec.sub(now, from)).toFixed(1) : "?"}`);
    });
  });
}

function rupees(more: number): void {
  const was = game.data.PlayerStatus.CurrentRupee;
  game.data.PlayerStatus.CurrentRupee = was + more;
  game.after(100, () => say(`rupees ${was} -> ${game.data.PlayerStatus.CurrentRupee}`)); // a write: a frame on
}

function pouch(give: boolean, item: string, n: number): void {
  const was = game.pouch.count(item);
  const ran = give ? game.pouch.add(item, n) : game.pouch.remove(item, n, "Use");
  game.after(100, () => say(`${give ? "give" : "take"} ${item} ${ran}: ${was} -> ${game.pouch.count(item)}`));
}

function spawn(actor: string): void {
  const p = game.player.pos();
  const at = p ? game.vec.add(p, [1.5, 1, 0]) : undefined;
  say(`spawn ${actor} ${at ? game.actor.spawn(actor, at) : "no player"}`);
  game.after(500, () => say(`spawned ${actor} found ${game.actor.find(actor) !== 0}`)); // made within frames
}

function flag(name: string, value: number): void {
  const was = game.gd.get_int(name); // any path; a named one is game.data.<name> too
  game.gd.set_int(name, value);
  game.after(100, () => say(`flag ${name} ${was} -> ${game.gd.get_int(name)}`));
}

game.on("command", (line) => {
  const [word, name, ...rest] = line.split(" ");
  if (word !== "recipe") {
    return;
  }
  const n = rest.map(Number);
  if (name === "where") {
    where();
  } else if (name === "time") {
    time(n[0] ?? 12, n[1] ?? 0);
  } else if (name === "warp") {
    warp([n[0] ?? 0, n[1] ?? 0, n[2] ?? 0]);
  } else if (name === "rupees") {
    rupees(n[0] ?? 100);
  } else if ((name === "give" || name === "take") && rest[0]) {
    pouch(name === "give", rest[0], Number(rest[1] ?? 1));
  } else if (name === "spawn" && rest[0]) {
    spawn(rest[0]);
  } else if (name === "flag" && rest[0]) {
    flag(rest[0], Number(rest[1] ?? 1));
  } else {
    say(`no recipe "${line}" (where, time, warp, rupees, give, take, spawn, flag)`);
  }
});
