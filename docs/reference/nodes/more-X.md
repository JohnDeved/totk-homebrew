<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-X

15 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteXLinkSearchAndEmitAndFade

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpdatePosAndScale` | bool | fixed |  |
| `UpdateMatrix` | bool | fixed |  |
| `XLinkKeyName` | string | in |  |
| `ELinkCall` | bool | in | `1` |
| `SLinkCall` | bool | in | `1` |
| `Pos` | vec3 | in |  |
| `Scale` | vec3 | in |  |
| `Matrix` | ptr | in |  |

### ExecuteXLinkSetPosAndScale

Execute. `game.execute.XLinkSetPosAndScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XLinkHandle` | ptr | in |  |
| `Scale` | vec3 | in |  |
| `Pos` | vec3 | in |  |

### ExecuteXLinkXlinkSearchAndEmit

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseElink` | bool | fixed |  |
| `IsUseSlink` | bool | fixed |  |
| `IsCalcUpdate` | bool | fixed |  |
| `IsFadeOnLeave` | bool | fixed |  |
| `String` | string | in | `0` |
| `HandleElink` | ptr | out |  |
| `HandleSlink` | ptr | out |  |

### OneShotXLinkCancelSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkCancelSleep(params?, owner?)`.

### OneShotXLinkFade

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandleSet` | ptr | in |  |

### OneShotXLinkFadeByKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkFadeByKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in |  |
| `IsELink` | bool | in | `1` |
| `IsSLink` | bool | in | `1` |
| `IsKill` | bool | in | `0` |

### OneShotXLinkRequestChangeAction

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkRequestChangeAction(params?, owner?)`.

### OneShotXLinkSearchAndEmit

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XLinkKeyName` | string | in |  |
| `ELinkCall` | bool | in | `1` |
| `SLinkCall` | bool | in | `1` |
| `HandleSet` | ptr | out |  |

### OneShotXLinkSearchAndSetProperty

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSearchAndSetProperty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PropertyName` | string | in |  |
| `Value` | bool | in | `0` |

### OneShotXLinkSetMtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSetMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandleSet` | ptr | in |  |
| `Mat34F` | ptr | in |  |
| `Scale` | vec3 | in |  |

### OneShotXLinkSetMtxUp

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSetMtxUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandleSet` | ptr | in |  |
| `Up` | vec3 | in |  |
| `Pos` | vec3 | in |  |
| `Scale` | vec3 | in |  |

### OneShotXLinkSetPosAndScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSetPosAndScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandleSet` | ptr | in |  |
| `Scale` | vec3 | in |  |
| `Vector` | vec3 | in |  |

### OneShotXLinkSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSleep(params?, owner?)`.

### OneshotXLinkSetPropertyS32

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.XLinkSetPropertyS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Value` | int | in | `0` |

### QueryXYZVectorToXZVector

Query. `game.query.XYZVectorToXZVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | vec3 | in |  |
| `Output` | vec3 | out |  |
