// The pouch in a script: the bows when a save loads (game.enum, game.pouch.items), and a note with the item's own name
// (game.msg.text) when a count changes (pouch_changed). Copy into <data>/zonai/scripts/ while the game runs.
game.on("store_loaded", () => {
  game.later(() => {
    const bows = game.pouch.items(game.enum.PouchCategory.Bow);
    const equipped = game.pouch.equipped("Bow");
    console.log(
      `${bows.length} bows:`,
      bows.map((b: PouchItem) => `${b.name} (${b.count})${b.index === equipped ? " equipped" : ""}`).join(", "),
    );
  });
});

game.on("pouch_changed", (e) => {
  const name = game.msg.text("ActorMsg/PouchContent", `${e.item}_Name`) || e.item;
  game.note(`${name}: ${e.old} -> ${e.new}`);
});
