// The check's game data as properties (game.data), driven by "data check": a bow's life as gd.get_int reads it, the
// bows' array (its length the list's 14, its names as game.pouch.items has them), a flag written in a handler and read
// back a frame on (the game applies writes as its frame commits them; then put back), an enum field by its member's
// name written back as it was, a struct's fields listed, an unknown name undefined, and a struct written refused.
const FLAG = "DemonStatue_MeetCount";

function check(): void {
  const bows = game.data.Pouch.Bow.Content;
  const life = bows[0].Life === game.gd.get_int("Pouch.Bow.Content[0].Life");
  const names = bows.map((b) => b.Name).filter((n) => n !== "").length;
  const was = game.data[FLAG];
  game.data[FLAG] = was + 1;
  game.later(() => {
    const seen = game.data[FLAG] === was + 1 && game.gd.get_int(FLAG) === was + 1;
    game.data[FLAG] = was;
    game.after(100, () => console.log(`data: written ${seen}, put back ${game.data[FLAG] === was}`)); // frames on
  });
  const effect = bows[0].Effect.Type;
  bows[0].Effect.Type = effect;
  const kept = bows[0].Effect.Type === effect && effect === game.gd.get_enum("Pouch.Bow.Content[0].Effect.Type");
  const keys = Object.keys(game.data.Pouch.Bow).includes("Content");
  const unknown = (game.data as unknown as Record<string, unknown>).NoSuchFlag_hb;
  let refused = "no";
  try {
    (game.data.Pouch as unknown as Record<string, unknown>).Bow = 1;
  } catch {
    refused = "threw";
  }
  console.log(
    `data: life same ${life}, length ${bows.length}, names ${names} = ${game.pouch.items("Bow").length}, ` +
      `enum ${effect} kept ${kept}, keys ${keys}, ` +
      `unknown ${unknown}, struct write ${refused}`,
  );
}

game.on("command", (line) => {
  if (line === "data check") {
    check();
  }
});
