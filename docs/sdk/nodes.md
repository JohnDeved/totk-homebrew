# Script nodes as calls

The game's AI and event scripts are built of nodes: small classes that ask something (Query), do something once
(OneShot) or over frames (Execute). The logic graphs add Trigger nodes (their work runs once, as their `IsDrive` input
rises) and Hold nodes (held over frames till stopped). The SDK builds one by itself and runs it on the game's main thread, with its
inputs set and its outputs read in their own types. Every node, with its parameters and whether the SDK can run it,
is in [the node reference](../reference/nodes/README.md). Scripts call the same nodes as functions
(`game.query.GetResidentPlayerPos()`: [the script API](../js/api.md#script-nodes)).

## From C

The surface `"nodes"` (`include/zonai/sdk.h`): a node is begun by its class's full name, given its inputs, run, read
and ended.

```c
#include <zonai/sdk.h>

static const ZNHost *host;

static void where(void *arg) { /* on the game's main thread: h->on_game_thread(where, NULL), or a frame handler */
    (void)arg;
    const ZNNodes *n = sdk_nodes(host);
    ZNNode *k = n ? n->begin("QueryGetResidentPlayerPos") : NULL;
    float pos[3];
    int valid = 0;
    if (k && n->run(k, 0) > 0 && n->get_vec3(k, "Pos", pos) && n->get_bool(k, "IsValid", &valid) && valid) {
        host->log("the player is at %.0f %.0f %.0f", (double)pos[0], (double)pos[1], (double)pos[2]);
    } else {
        host->log("no position: %s", n ? n->why() : "no SDK");
    }
    if (n) {
        n->end(k);
    }
}
```

`tests/mods/svc_a.c` (`svc node`) does this, and reads a string output too.

| Entry | What it does |
| --- | --- |
| `begin(name)` | a node of that class (its name, `QueryGetResidentPlayerPos`, or its call, `query.GetResidentPlayerPos`, `trigger.GameDataAddInt`), its inputs at their defaults; `NULL` for no such class |
| `set_int`, `set_bool`, `set_float`, `set_vec3`, `set_string`, `set_ptr` `(k, param, v)` | an input by its name, in its own type: 0 for no such input or another type. A string is copied, 127 bytes at most (spaces too) |
| `set_text(k, param, text)` | any input as text: an enum's member name (`"Run"`), a number, `"1,2,3"` for a vec3 |
| `run(k, owner)` | a Query, OneShot or Trigger node run once: 1, -1 when the node reported a failure (its outputs as it left them), 0 refused |
| `start(k, owner)` | an Execute node started over frames, or a Hold node held till stopped: its id (`sdk->node_state`, `node_stop`), 0 refused. The call is the runner's from then on, started or refused: no `end` |
| `get_int`, `get_bool`, `get_float`, `get_vec3`, `get_string`, `get_ptr` `(k, param, out)` | an output by its name, in its own type: 0 for no such parameter or another type. A string is read where the node's output points, into `SDK_NAME` (64) bytes |
| `end(k)` | the node freed (`NULL` is fine) |
| `why()` | the calling thread's last refusal: `QueryGetResidentPlayerPos: Pos is of another type` |
| `params(name, out, most)` | a class's parameters (`ZNNodeParam`: name, enum, type `ZN_NODE_*`, direction `ZN_NODE_IN`, `OUT`, `FIXED`); -1 for no such class. Any thread |

`owner` is the actor the node runs as (0: none). A node that reads its owner needs one: its reference page says
"reads its owner". `begin` to `end` belong on the game's main thread, in one go; `params` and `why` work on any.
While `sdk.dylib` is out (a reload), every entry answers 0 and `begin` gives `NULL`.

## Refused nodes

The SDK builds a node as the game's factory does and gives it a context of its own, so some classes cannot run by
themselves. `run` and `start` refuse, and `why()` says which:

| Why | What it means |
| --- | --- |
| an Execute node (no one run) | it runs over frames only: `start` it |
| no enter, update, leave or result slot | an Execute node the schema could not read fully |
| it reads its AI instance's own fields or links listeners into its owner | it needs the game's AI around it |
| it has member objects its constructor makes | it is not built by hand (the socket's `node ... force` runs it anyway, at a risk) |
| a parameter of a type not known | one of its parameters has no type in the schema |
| a Hold node run once, a Trigger node started | a Hold runs till stopped (`start`), a Trigger once (`run`) |
| a logic graph's operator | an Operate node: arithmetic a script does itself |
| it crashes the game run by itself | refused by name (`nodes.c`'s `CRASHES`): checked live, the rules above cannot see why (`OneShotWmSetWeatherForFlowchart` a few seconds after its run, `SeqOneShotSetPlayerPos` in its run) |

The rules see how a class is built, not what it does: a node they let through can still need the game's AI or event
system around it. Try a node new to you in a research session first (`tools/zn.py session`: a copy of the save, the
game light), and see [the recipes](../game.md#recipes) for the ones checked.

About 4,800 of the 5,863 classes run; the typings (`game.d.ts`) leave the others out.

## By text

The older text path stays: `sdk->node_run(name, "Param=value ...", owner, out)` and `sdk->node_start(...)`
([natives](natives.md)), and `tools/zn node <Name> Param=value ...` from a shell. Its values are words, so a string
cannot hold a space; it answers its outputs as `Param = value` lines. The calls above are the same invoker without the
text.
