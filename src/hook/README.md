# src/hook: the patching engine

The machine-code half of patching, without the loader's bookkeeping: how a hooked instruction moves out of the way,
how a hook site's chain of handlers runs with every register, how postfixes find their own return, how a replaced
function's first instruction moves into a trampoline; and searches over AArch64 code. The loader
([src/loader](../loader/README.md)) builds every hook and replacement with it; `make test` runs it under the
sanitizers (`tests/hook_test.c`, `tests/race_test.c`); `build/zn-re`, the static research tool (`src/re/re.c`), shares
the code searches.

What mods do with it: [docs/c/patching.md](../../docs/c/patching.md).

| File | What it does |
| --- | --- |
| `hook.h` | the engine's interface for the loader and the tests: stubs, trampolines, jumps, a site's record and chain, the common entry |
| `hook.c` | the engine: one instruction moved next to its stub (pc-relative ones rewritten: `adr`, `adrp`, branches, conditional branches, literal loads), the stub and the common entry that save every register into a `ZNContext` and run the site's chain (hooks and prefixes in order, a skip or a return), postfixes armed by swapping the return address (the real one kept by stack pointer), trampolines for replaced functions. Stubs, records and chains are never freed, so a commit only publishes a new chain |
| `scan.h` | the code searches' interface, shared by the loader's socket and `zn-re` |
| `scan.c` | the code searches: what a branch or an `adrp` pair reaches (for `xref`, `callers`, `func`), and byte patterns with `??` wildcards (`h->find`, `tools/zn code`, `scan`) |
