// Where Link is: a note every so many seconds (a value in the Homebrew panel), and one when he goes below the
// surface (y under 0: the Depths). Copy into <data>/homebrew/scripts/ while the game runs.
const seconds = game.value("seconds", "Where: a note every (s)", 5, 600, 60);
let last = 0;
let below = false;

game.on("frame", () => {
  const now = Date.now() / 1000;
  const pos = game.player.pos();
  if (!pos) {
    return;
  }
  if (now - last >= seconds()) {
    last = now;
    game.note(`Link at ${pos.map((v) => v.toFixed(0)).join(", ")}`);
  }
  if (pos[1] < 0 !== below) {
    below = pos[1] < 0;
    game.note(below ? "Below the surface" : "Back on the surface");
  }
});
