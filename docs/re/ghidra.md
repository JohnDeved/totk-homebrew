# Ghidra

Ghidra turns the game's code into C. Zonai Hook keeps a Ghidra project of `main.patched.bin` with the places of
`data/names.txt` named, and `tools/zn decomp` prints a function from it. This page covers what to install, the two
ways to make the project, how the names get into it, and `decomp`. The rest of the research:
[the RE workflow](workflow.md), [the tools](tools.md).

## What it needs

- Ghidra 12, with its `analyzeHeadless` on the `PATH`.
- A `ghidra` command on the `PATH` that drives a Ghidra project from the shell: the ghidra-cli tool, whose
  `ghidra decompile`, `ghidra script run` and `ghidra stop` the Makefile and `tools/zn` use. It works through a
  bridge, a Ghidra it keeps running for the project.
- `jq`, which `tools/zn decomp` uses to print the answer.

## Making the project

```sh
make ghidra            # build/ghidra/totk.gpr: a few minutes
make ghidra-analyze    # Ghidra's own analysis too: hours, swapped in when done
```

**`make ghidra`** imports main into `build/ghidra` (the project `totk`) with `analyzeHeadless`, without Ghidra's own
analysis: the file raw at address 0 (so Ghidra's addresses are main's offsets), as AArch64 little-endian, with 10 GB
for Ghidra (`GHIDRA_HEADLESS_MAXMEM`). Then `tools/re/ghidra/TotkSetup.java` runs on it, with `data/names.txt`:

- main is cut into its segments, `text` (to `0x2bbc000`, `MAIN_TEXT_END`), `rodata` (to `0x3569000`), `data` (data
  and bss, to `0x3adf000`) and `tail` (upstream's), each with its permissions;
- each import stub is made a function named after the symbol it is bound to (main's own dynamic section);
- every `bl` target in the code is disassembled and made a function;
- the names of `data/names.txt` are applied (`TotkNames.java`).

Its log is `build/ghidra/setup.log`. The project is made once: `make ghidra` does nothing while
`build/ghidra/totk.gpr` exists.

**`make ghidra-analyze`** makes a second project in `build/ghidra-full`, the same setup (as a pre-script) followed by
Ghidra's full auto-analysis on 6 CPUs, logged to `build/ghidra-full/analyze.log`. It takes hours. When it is done it
stops the `ghidra` tool's bridge on the first project (`ghidra stop`) and puts the new one in its place as
`build/ghidra`; until then `decomp` uses the first.

`APP=<path to the app>` points either target at another copy of the game (`make ghidra APP=...`); the default is
`/Applications/Tears of the Kingdom.app`.

## Names

`TotkNames.java` reads `data/names.txt` (`main+0x<offset> <name>  # what`): a function that starts at the offset is
renamed, any other address gets a label. `make ghidra` applies them once; after that, `tools/zn decomp` applies them
again whenever `data/names.txt` is newer than `build/ghidra/names.stamp` (or there is no stamp yet). So
`tools/zn name main+0x... <name>` shows up in the next `decomp`.

Names flow one way. A function renamed in Ghidra stays in Ghidra; to keep a name, and to let the mods and the other
tools use it, give it with `tools/zn name`.

## decomp

```sh
tools/zn decomp <target> [--here]
tools/zn decomp OneShotAddOrRemovePouchContent_execute
tools/zn decomp main+0x24f6b18
```

A target is `main+0x...`, `0x...` or a name from `data/names.txt`. `decomp`:

1. runs `make ghidra` first when there is no project;
2. applies the names when `data/names.txt` changed;
3. decompiles Ghidra's function holding the target (`ghidra decompile`);
4. when Ghidra has no function there, makes one (`tools/re/ghidra/TotkFunction.java`: the code disassembled, then a
   function made) and decompiles that. It starts the function where `zn-re` guesses the function starts (the closer of
   the last call target and the last prologue before the target), or, with `--here`, at the target itself: for code
   that `zn-re`'s guess gets wrong, such as a function only reached through a vtable.

The answer is each function as `// <name> at 0x<address>`, then its C.

`build/ghidra/totk.gpr` is an ordinary Ghidra project, made by `analyzeHeadless`.
