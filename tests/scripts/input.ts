// The check's input and lifecycle: "ready" with a native answering, game.keep counting the installs, "stop" before the
// next one; the key, tick and command events; the controller taken and read with its analog triggers.
const kept = game.keep("state", { installs: 0 });
kept.installs++;

game.on("ready", () => {
  const bow = game.enums.value("PouchCategory", "Bow"); // an SDK native: 0 at a script's top level at the game's start
  console.log(`input: ready, installs ${kept.installs}, enum ${bow}`);
});

game.on("stop", () => console.log(`input: stop, installs ${kept.installs}`));

game.on("key", (code) => console.log(`input: key ${code}${code === game.keys.DIGIT_0 ? " (0)" : ""}`));

game.on("tick", (pads) => {
  for (const pad of pads) {
    if (pad.touchpad === 1 || pad.lt > 0 || pad.rt > 0) {
      console.log(`input: tick${pad.touchpad === 1 ? " tap" : ""} lt ${pad.lt.toFixed(2)} rt ${pad.rt.toFixed(2)}`);
    }
  }
});

game.on("command", (line) => {
  if (line === "input take") {
    game.pad.take(true);
    console.log("input: taken");
  } else if (line === "input read") {
    const p = game.pad.read();
    const a = p.held & game.buttons.A ? "A" : "-";
    console.log(`input: read taken ${p.taken} held ${a} lt ${p.lt.toFixed(2)} rt ${p.rt.toFixed(2)}`);
  } else if (line === "input give") {
    game.pad.take(false);
    console.log("input: given back");
  }
});
