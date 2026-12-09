<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-V

10 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteVelocitySetter

Execute. `game.execute.VelocitySetter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Apply` | bool | in | `0` |
| `VelocityType` | int | in | `0` |
| `IsApplying` | bool | out |  |
| `IsNotApplying` | bool | out |  |

### OneShotValidateFoundTreasureMapTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ValidateFoundTreasureMapTarget(params?, owner?)`.

### OneShotVineEmitDisappearEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.VineEmitDisappearEffect(params?, owner?)`.

### QueryVFRCounter

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConsiderLOD` | bool | fixed |  |
| `Progress` | float | out |  |
| `Rest` | float | out |  |
| `isEnd` | bool | out |  |

### QueryVFRCounterF32Input

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConsiderLOD` | bool | fixed |  |
| `Progress` | float | out |  |
| `Rest` | float | out |  |
| `isEnd` | bool | out |  |
| `Num` | float | in |  |
| `Start` | float | in |  |

### QueryVFRCounterS32Input

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConsiderLOD` | bool | fixed |  |
| `Progress` | float | out |  |
| `Rest` | float | out |  |
| `isEnd` | bool | out |  |
| `Num` | int | in | `0` |
| `Start` | int | in | `0` |

### QueryVoidPtrToActorBaseLink

Query. `game.query.VoidPtrToActorBaseLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VoidPtr` | ptr | in |  |
| `ActorBaseLink` | ptr | out |  |

### QueryVoidPtrToMatrix33f

Query. `game.query.VoidPtrToMatrix33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VoidPtr` | ptr | in |  |
| `Mat33F` | ptr | out |  |

### QueryVolumeStatsIsTargetPosIndoor

Query. `game.query.VolumeStatsIsTargetPosIndoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryVolumeStatsRaycastDownwardSuccess

Query. `game.query.VolumeStatsRaycastDownwardSuccess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `RaycastLength` | float | in |  |
| `IsNotInterim` | bool | out |  |
| `IsHitToGround` | bool | out |  |
| `HitPos` | vec3 | out |  |
