<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-Z

14 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteZeldaCatchBgmReportProgress

Execute. `game.execute.ZeldaCatchBgmReportProgress(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ProgressRate` | float | in |  |
| `VecFromTracker` | vec3 | in |  |

### ExecuteZeldaCatchMove

Execute. `game.execute.ZeldaCatchMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `pos` | vec3 | in |  |

### ExecuteZombieBullet

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxRangeScale` | float | in |  |
| `MaxDiffuseScale` | float | in |  |
| `ScaleTime` | float | in |  |
| `DebugDraw` | bool | in | `0` |
| `XLinkKey` | string | in | `Attack` |

### ExecuteZombieCrawlMoveSpeedControl

Execute. `game.execute.ZombieCrawlMoveSpeedControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CrawlSpeed` | float | in |  |
| `IsUseSpeed` | bool | out |  |
| `Speed` | vec3 | out |  |

### ExecuteZombieDefenseAreaDelete

Execute. `game.execute.ZombieDefenseAreaDelete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | out |  |
| `IsArea` | bool | out |  |
| `Box` | ptr | out |  |

### ExecuteZombieDefenseMoveCheck

Execute. `game.execute.ZombieDefenseMoveCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SavedTargetPos` | vec3 | in |  |
| `IsOnRail` | bool | in | `0` |
| `ArgPointer` | ptr | in |  |

### ExecuteZombieNest

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsParent` | bool | fixed |  |
| `IsSleep` | bool | fixed |  |
| `ActorName` | string | in |  |
| `OverwriteParam` | ptr | in |  |
| `Position` | vec3 | in |  |
| `CreateNum` | int | in | `0` |
| `ControlMax` | int | in | `0` |
| `DeleteActorOnOwnerDelete` | bool | in | `0` |
| `DeleteActorOnLeave` | bool | in | `0` |
| `IsCreating` | bool | out |  |
| `CreatedNum` | int | out |  |
| `CreateOrder` | bool | in | `0` |
| `RandomRadius` | float | in |  |
| `Creatable` | bool | out |  |

### ExecuteZombieNestControl

Execute. `game.execute.ZombieNestControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSplitTimingExe` | bool | fixed |  |
| `IsAlwaysChildExecute` | bool | fixed |  |
| `IsCreating_Normal` | bool | in | `0` |
| `IsCreating_Changed` | bool | in | `0` |
| `IsCreatable_Normal` | bool | in | `0` |
| `IsCreatable_Changed` | bool | in | `0` |
| `IsCreateState` | bool | out |  |
| `IsCreateNormal` | bool | out |  |
| `IsCreateChange` | bool | out |  |
| `IsPreCreateOnEventNormal` | bool | out |  |
| `IsPreCreateOnEventChange` | bool | out |  |
| `IsSpecialTiming` | bool | out |  |
| `CreateNum` | int | out |  |
| `BoneIndex01` | int | out |  |
| `BoneIndex02` | int | out |  |
| `BoneIndex03` | int | out |  |

### ExecuteZombieSpawnControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsParent` | bool | fixed |  |
| `IsSleep` | bool | fixed |  |
| `ActorName` | string | in |  |
| `OverwriteParam` | ptr | in |  |
| `Position` | vec3 | in |  |
| `CreateNum` | int | in | `0` |
| `ControlMax` | int | in | `0` |
| `DeleteActorOnOwnerDelete` | bool | in | `0` |
| `DeleteActorOnLeave` | bool | in | `0` |
| `IsCreating` | bool | out |  |
| `CreatedNum` | int | out |  |
| `CreateOrder` | bool | in | `0` |
| `RandomRadius` | float | in |  |
| `Creatable` | bool | out |  |

### ExecuteZombieSpawnFall

Execute. `game.execute.ZombieSpawnFall(params?, owner?)`.

### ExecuteZombieStuckWeapon

Execute. refused: it has member objects its constructor makes.

### QueryZeldaCatchCalcTargetPos

Query. `game.query.ZeldaCatchCalcTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FallSpeed` | float | in |  |
| `MinDisToTracker` | float | in |  |
| `CurrentDisToTracker` | float | in |  |
| `CurrentDifferenceDisToTracker` | float | in |  |
| `TrackerPos` | vec3 | in |  |
| `IsDecelationMode` | bool | in | `0` |
| `TargetPos` | vec3 | out |  |
| `CurrentFallDIs` | float | out |  |
| `DisToTracker` | float | out |  |

### QueryZeldaCatchTestGetPlayerPos

Query. `game.query.ZeldaCatchTestGetPlayerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `NextPos` | vec3 | out |  |

### QueryZombieIsEnableStuckWeapon

Query. `game.query.ZombieIsEnableStuckWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |
