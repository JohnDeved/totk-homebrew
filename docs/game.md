# What a mod can do in the game

Everything a script or a C mod can reach, where it is documented, and recipes for common things, each checked live
in the check's save (`zn.py check --only recipes`).

## What there is

| Part | What it reaches | Scripts | C | Reference |
| --- | --- | --- | --- | --- |
| Script nodes | the game's own building blocks: about 4,800 queries, one-shot actions and actions over frames (the player, actors, the world, the camera, events) | `game.query.<Name>`, `game.oneshot`, `game.execute`, `game.seq` | `sdk_nodes` | [nodes](reference/nodes/README.md), [nodes as calls](sdk/nodes.md) |
| Game data | the game's state: flags, counters, the pouch, the player's status, the map's progress (17,150 named values) | `game.data.<Path>` | `sdk->gd_get_*`, `gd_set_*` | [game data](reference/gamedata/README.md), [game data by path](sdk/gamedata.md) |
| Natives | the SDK's own calls: the pouch, the player, actors, messages, the store, icons, the pause menu | `game.<area>.<name>` | `sdk_use` | [natives](sdk/natives.md) |
| Events | the save written and read, the pouch changing, the pause menu, a game loaded | `game.on` | `h->on_event` | [events](sdk/events.md) |
| Patches | the game's code itself, at a named place: before, after or instead of a function or an instruction | `game.patch` | `h->prefix`, `h->hook`, ... | [patching](c/patching.md), [places](reference/places.md) |
| Memory | the game's objects by their named offsets | `game.mem`, `game.offsets` | `game.h` | [the game's objects](c/game-objects.md) |
| Input | the controller, the keyboard, the DualSense's triggers | `game.pad`, `game.on("key")`, `game.dualsense` | `h->pad_read`, ... | [the scripts' API](js/api.md#input), [services](c/services.md) |
| The game's names | every actor, pouch item, message file and label, location and enum | the typings complete them | | [actors](reference/actors.md), [items](reference/items.md), [messages](reference/messages/README.md), [locations](reference/locations.md), [enums](reference/enums.md) |

## Recipes

`examples/scripts/recipes.ts` runs each of these on a command (`recipe where`, `recipe time 7 30`, ...). They run on
the game's main thread: in a script, in a handler; in C, in a frame handler or `h->on_game_thread`. C's `sdk` is
`sdk_use(h)`, `n` is `sdk_nodes(h)`.

### Where the player is, and what they hold

```ts
const here = game.query.GetResidentPlayerPos(); // { Pos: [x, y, z], IsValid, ok }; or game.player.pos()
const sword = game.player.equipped("Weapon"); // an actor, 0 for none: Bow, Shield, ... (DynamicEquipmentSlot)
console.log(here.Pos, sword ? game.actor.name(sword) : "none"); // "Weapon_Sword_057"
```

```c
float pos[3];
char name[SDK_NAME];
const uint64_t sword = sdk->player_equipped(0); /* DynamicEquipmentSlot: Weapon 0, Bow 3, Shield 4 */
if (sdk->player_pos(pos) && sword && sdk->actor_name(sword, name)) { ... }
```

### The time of day

An Execute node: it sets the time over its frames, then reports success.

```ts
game.execute.WmSetTime({ TimeHour: 7, TimeMin: 30 }).then(() => {
  const now = game.seq.query.GetCurrentTime(); // { Hour: 7, Minute: 30, ... }
});
```

```c
ZNNode *k = n->begin("ExecuteWmSetTime");
const int id = k && n->set_int(k, "TimeHour", 7) && n->set_int(k, "TimeMin", 30) ? n->start(k, 0) : 0;
/* sdk->node_state(id, out) says when it is done */
```

### Moving the player

`ExecuteActorForceSetPos` places its owner at `Destination`; the player is placed as the game's frame runs, then
lands.

```ts
const from = game.player.pos();
if (from) game.execute.ActorForceSetPos({ Destination: game.vec.add(from, [20, 5, 0]) }, "player");
```

```c
ZNNode *k = n->begin("ExecuteActorForceSetPos");
const float to[3] = {x + 20, y + 5, z};
if (k && n->set_vec3(k, "Destination", to)) {
    (void)n->start(k, sdk->player_actor());
}
```

### Rupees

The player's rupees are game data. A write shows a frame on.

```ts
game.data.PlayerStatus.CurrentRupee += 100;
```

```c
int rupees = 0;
if (sdk->gd_get_int("PlayerStatus.CurrentRupee", &rupees)) {
    (void)sdk->gd_set_int("PlayerStatus.CurrentRupee", rupees + 100);
}
```

### Items in the pouch

Through the game's own pouch: the count, the screen and `pouch_changed` follow. Item names:
[items](reference/items.md).

```ts
game.pouch.add("Item_Fruit_A", 3);
game.pouch.remove("Item_Fruit_A", 3, "Use"); // a reason (PouchReason): true when there were enough
```

```c
(void)sdk->pouch_add("Item_Fruit_A", 3);
(void)sdk->pouch_remove("Item_Fruit_A", 3, POUCH_REASON_USE);
```

### An actor in the world

The game makes it within frames; `actor.find` finds it by name then. Actor names: [actors](reference/actors.md).

```ts
const p = game.player.pos();
if (p) game.actor.spawn("Item_Fruit_A", game.vec.add(p, [1.5, 1, 0]));
```

```c
float p[3];
if (sdk->player_pos(p)) {
    const float at[3] = {p[0] + 1.5F, p[1] + 1, p[2]};
    (void)sdk->actor_spawn("Item_Fruit_A", at);
}
```

### A flag

Any game data value by its name; a write shows a frame on.

```ts
game.data.DemonStatue_MeetCount = 7; // typed: a number
game.gd.set_int("DemonStatue_MeetCount", 7); // the same by path, for a name the typings do not have
```

```c
(void)sdk->gd_set_int("DemonStatue_MeetCount", 7);
```

### Not here, and why

| Wanted | What was found |
| --- | --- |
| the weather | `OneShotWmSetWeatherForFlowchart` crashes the game a few seconds after it runs (the SDK refuses it) |
| heal and damage | the player's life is the actor's: `PlayerStatus.Life` is a copy the game writes back every frame, and the nodes setting it (`OneShotSetLife`) are refused (member objects) |
| stamina | `PlayerStatus.Stamina` is a copy too; `OneShotPlayerAddStaminaOnce` runs, but a change could not be seen in the check |
| moving the player with `SeqOneShotSetPlayerPos` | it crashes the game (a sequence node: it wants the event system around it); the SDK refuses it |

A node the SDK does not refuse can still need the game's AI or event system around it: try one in a research session
first (`tools/zn.py session`), as these were.
