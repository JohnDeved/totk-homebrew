<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-Q

2 nodes, by name. How to call them: [the nodes](README.md).

### OneshotQuadRupedSetGearPause

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadRupedSetGearPause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPause` | bool | in | `0` |

### QueryQuadrupedgetASInputControllerArg

Query. `game.query.QuadrupedgetASInputControllerArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GeatType` | int | out |  |
| `UseGear` | int | out |  |
| `IsEnableAutoGearDown` | bool | out |  |
| `MinGearAtGearDown` | int | out |  |
| `AutoStopAndTurnMode` | bool | out |  |
| `IsUpdated` | bool | out |  |
| `IsDesiredDir` | bool | out |  |
| `DesiredDir` | vec3 | out |  |
