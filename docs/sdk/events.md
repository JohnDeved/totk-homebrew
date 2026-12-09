# Events

<!-- Made by tools/gen/reference.py from include/zonai/events.def: edit that, then make docs. -->

The SDK (`sdk.dylib`) sends these. A C mod takes one with `h->on_event(name, fn)` (`fn(name, data, size)`), a
script with `game.on(name, fn)` (also `"frame"`, each frame). A handler runs on the thread named: keep it
short, and hand game calls to the game's main thread (`game.later`, `h->on_game_thread`) when it is another.

| Event | When | Thread | Data (C) | Script handler |
| --- | --- | --- | --- | --- |
| `save_write` | the game opens a save file to write it (save:/slot_NN/progress.sav, save:/option.sav, ...) | the game's, as it opens the file | the save file's path (C text) | `(path: string) => void` |
| `save_read` | the game opens a save file to read it: a slot loading | the game's, as it opens the file | the save file's path (C text) | `(path: string) => void` |
| `store_loaded` | a slot's per-save store read back (its progress.sav loaded): the mods take their kept values from here | the game's, reading the slot | the slot (int) | `(slot: number) => void` |
| `pouch_changed` | a pouch item's count set or added to (StockNum) | the one writing the count | JSON {"category", "index", "item", "old", "new"} (C text) | `(e: { category: PouchCategoryMember; index: number; item: string; old: number; new: number }) => void` |
| `menu_open` | the pause menu's item pages shown | the game's main thread | none | `() => void` |
| `menu_close` | the pause menu's item pages gone (a few frames) | the game's main thread | none | `() => void` |
