<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-J

7 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteJumpBoardSendMessageToPlayer

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactPlayer` | bool | in | `0` |
| `IsAcceptable` | bool | in | `0` |
| `IsRising` | bool | in | `0` |
| `IsContactMinelGolem` | bool | in | `0` |
| `MinelGolemTransceiverID` | ptr | in |  |
| `IsReady` | bool | out |  |
| `IsExtend` | bool | out |  |

### ExecuteJumpBoardShipSway

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VerticalWidth` | float | fixed |  |
| `CycleTotalFrame` | float | fixed |  |
| `IsEnableSwayingForGroundControl` | bool | fixed |  |

### ExecuteJumpFallReduceUpSpeed

Execute. `game.execute.JumpFallReduceUpSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReduceRatio` | float | fixed |  |

### ExecuteJumpToTarget

Execute. `game.execute.JumpToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FrontSpeedRatio` | float | fixed |  |
| `SideSpeedRatio` | float | fixed |  |
| `InitSpeed` | float | in |  |
| `TargetDir` | vec3 | in |  |
| `DirLeapRatio` | float | in |  |
| `JumpHeight` | float | in |  |

### OneShotJumpBoardConstraintSetSliderLimit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.JumpBoardConstraintSetSliderLimit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | in |  |
| `Max` | float | in |  |

### QueryJudgePermissionCheckInvibleKorok

Query. `game.query.JudgePermissionCheckInvibleKorok(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOKCheck` | bool | out |  |

### QueryJumpBoardInfo

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetAilasEntity` | int | fixed |  |
| `IsDebugDraw` | bool | fixed |  |
| `IsStart` | bool | out |  |
| `IsHit` | bool | out |  |
| `IsContactPlayer` | bool | out |  |
| `PlayerTransceiverID` | ptr | out |  |
| `JumpStrength` | float | out |  |
| `JumpSpeed` | float | out |  |
| `IsContactMinelGolem` | bool | out |  |
| `MinelGolemTransceiverID` | ptr | out |  |
