// The check's TypeScript script: an enum, an interface, a generic class from lib/, a native from a handler. Sucrase
// takes the types out and turns the import into require, every line where it was.
import { label, Tally } from "./lib/tally";

enum Phase {
  Start,
  Counted,
}

interface Seen {
  phase: Phase;
  frames: number;
}

const seen: Seen = { phase: Phase.Start, frames: 0 };
const tally = new Tally<string>();

game.on("frame", (): void => {
  seen.frames++;
  if (seen.frames === 300 && seen.phase === Phase.Start) {
    seen.phase = Phase.Counted;
    tally.add("frames");
    const count: number = game.pouch.count("Item_Enemy_18");
    console.log(`${label("typed")}: frames ${seen.frames}, ${Phase[seen.phase]}, Item_Enemy_18 ${count}, ${tally.size}`);
  }
});
