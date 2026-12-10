<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-U

32 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteUltraHandConnectionEffect

Execute. refused: it has member objects its constructor makes.

### ExecuteUltraHandConnectionEffect2

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteUnitePairActorHolder

Execute. `game.execute.UnitePairActorHolder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### ExecuteUnloadFile

Execute. `game.execute.UnloadFile(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ResBinder` | ptr | in |  |

### ExecuteUpdateEnableWeatherFIshCondition

Execute. `game.execute.UpdateEnableWeatherFIshCondition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteUpdateGlideArmorAnm

Execute. `game.execute.UpdateGlideArmorAnm(params?, owner?)`.

### ExecuteUpdateHomingItemAnm

Execute. `game.execute.UpdateHomingItemAnm(params?, owner?)`.

### ExecuteUpdateMoriblinMoveAttackLookPos

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookIKControllerSettingName` | string | in |  |
| `LookIKParameterVariationName` | string | in |  |
| `IsLastSpearAttack` | bool | in | `0` |

### ExecuteUpdateMoriblinMoveAttackMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitFrame` | float | fixed |  |
| `WaitFrameRand` | float | fixed |  |
| `TargetForwardSpeed` | float | in |  |
| `AngularVelocityReduceRatio` | float | in |  |
| `CloseDist` | float | in |  |
| `IsLoopCancel` | bool | out |  |

### ExecuteUpdateOrderPosAtNotGroup

Execute. `game.execute.UpdateOrderPosAtNotGroup(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `IsNarrow` | bool | in | `0` |

### ExecuteUpdateSocialEnemyPatrol

Execute. `game.execute.UpdateSocialEnemyPatrol(params?, owner?)`.

### ExecuteUpdateStatusOnMovingPlatform

Execute. refused: it has member objects its constructor makes.

### ExecuteUpdateTorchSubtype

Execute; reads its owner (an actor: `"player"`). `game.execute.UpdateTorchSubtype(params?, owner?)`.

### ExecuteUtilityAssassinRiderCalc

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RideFormName` | string | in |  |
| `IsEscapeType` | bool | in | `0` |
| `IsUpdateTerritory` | bool | in | `0` |
| `IsObstaleCheck` | bool | in | `0` |
| `IntegratorKey` | string | in |  |
| `Integrater` | ptr | out |  |

### OneShotUnloadScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UnloadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsUnloadRequest` | bool | in | `0` |

### OneShotUnregisterCreepMover

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UnregisterCreepMover(params?, owner?)`.

### OneShotUnregisterWithMapIcon

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotUpdateAdventureMemoryGameData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UpdateAdventureMemoryGameData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenCondition` | int | in |  |

### OneShotUpgradeHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UpgradeHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `-1` |
| `StatusHash` | ptr | in |  |

### OneShotUpgradePouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UpgradePouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | string | in |  |
| `Index` | int | in | `0` |

### OneShotUseSmallKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UseSmallKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneshotUpdateHorseInnMemberReward

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.UpdateHorseInnMemberReward(params?, owner?)`.

### QueryUMiiGetRace

Query. `game.query.UMiiGetRace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Race` | int | out |  |

### QueryUMiiGetSexAge

Query. `game.query.UMiiGetSexAge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SexAge` | int | out |  |

### QueryUpgradeSelectResult

Query. `game.query.UpgradeSelectResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | int | out |  |

### QueryUseNavMeshCheckWhenJamp

Query. `game.query.UseNavMeshCheckWhenJamp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchRadius` | float | in |  |
| `Bool` | bool | out |  |

### QueryUserPerceptionCalcUserPerceptionForwardDirXZ

Query. `game.query.UserPerceptionCalcUserPerceptionForwardDirXZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardDirXZ` | vec3 | out |  |

### QueryUserPerceptionGetDirZ

Query. `game.query.UserPerceptionGetDirZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryUserPerceptionIsInsideSphere

Query. `game.query.UserPerceptionIsInsideSphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInside` | bool | out |  |

### QueryUserPerceptionIsInsideSphereAnyPos

Query. `game.query.UserPerceptionIsInsideSphereAnyPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInside` | bool | out |  |
| `Vector` | vec3 | in |  |

### QueryUserPerceptionIsInsideSphereByInput

Query. `game.query.UserPerceptionIsInsideSphereByInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInside` | bool | out |  |
| `Radius` | float | in |  |
| `Center` | vec3 | in |  |

### QueryUserPerceptionIsInsideXZPoint

Query. `game.query.UserPerceptionIsInsideXZPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Point` | vec3 | in |  |
| `IsInside` | bool | out |  |
