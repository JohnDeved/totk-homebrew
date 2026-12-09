// The check's save and pouch events: game_loaded (the bows then, and again three seconds later: the same, so the pouch
// was whole), pouch_item (a bow's life as the bow phase shoots), pouch_tag (the sdk phase's tag moving with its bow).
const bowNames = (): string => game.pouch.items(game.enum.PouchCategory.Bow).map((b: PouchItem) => b.name).join(",");

game.on("store_loaded", (slot) => console.log(`pouch: store_loaded ${slot}`));

game.on("game_loaded", (slot) => {
  const then = bowNames();
  console.log(`pouch: game_loaded ${slot} bows ${then}`);
  game.after(3000, () => console.log(`pouch: bows later ${bowNames() === then ? "the same" : `now ${bowNames()}`}`));
});

game.on("pouch_item", (e) => console.log(`pouch: item ${e.category} ${e.index} ${e.field} ${e.old} -> ${e.new}`));

game.on("pouch_tag", (e) => console.log(`pouch: tag ${e.category} ${e.mod} ${e.value} ${e.index} -> ${e.to}`));
