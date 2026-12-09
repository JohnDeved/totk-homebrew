<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Pathfinding

48 nodes, by name. How to call them: [the nodes](README.md).

### ExecutePathfindingAddNonAvoidTarget

Execute. `game.execute.PathfindingAddNonAvoidTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetType` | int | fixed |  |
| `ActorLinkBase` | ptr | in |  |
| `NavMeshObjectIndex` | int | in | `0` |

### ExecutePathfindingAddNonAvoidTargetDog

Execute. `game.execute.PathfindingAddNonAvoidTargetDog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionDataList` | ptr | in |  |

### ExecutePathfindingAddNonAvoidTargetMessageActorLinkActor

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecutePathfindingAddNonAvoidTargetTargetActor

Execute. `game.execute.PathfindingAddNonAvoidTargetTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecutePathfindingEnemyMoveCtrlSeqLastCalc

Execute. `game.execute.PathfindingEnemyMoveCtrlSeqLastCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ManualCalcNavMeshCheckType` | bool | fixed |  |
| `NavMeshCheckTypeOnUsePath` | int | in |  |
| `IsUsePathfinding` | bool | in | `0` |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `IsDoingCyclePathfinding` | bool | in | `0` |

### ExecutePathfindingMoveCtrlSeqCalcLocalSteering

Execute; reads its owner (an actor: `"player"`). `game.execute.PathfindingMoveCtrlSeqCalcLocalSteering(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AdjustedActionVerbArg` | ptr | in |  |
| `IsUseNavMeshCharacterAvoidance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |

### ExecutePathfindingReduceCostOfRoad

Execute; reads its owner (an actor: `"player"`). `game.execute.PathfindingReduceCostOfRoad(params?, owner?)`.

### ExecutePathfindingRequestChangeSilhouetteModeToTargetActor

Execute. `game.execute.PathfindingRequestChangeSilhouetteModeToTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Mode` | int | in |  |

### ExecutePathfindingRequestPathIfGoalChanges

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckInterval` | float | fixed |  |
| `GoalPos` | vec3 | in |  |
| `RepathDistance` | float | in |  |

### ExecutePathfindingRequestPathWithAngleContinuouslyModule

Execute. `game.execute.PathfindingRequestPathWithAngleContinuouslyModule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleLimit` | float | fixed |  |
| `RadiusLimit` | float | fixed |  |
| `DirRandomMinRatio` | float | fixed |  |
| `ForwardDirDistCoefficient` | float | fixed |  |
| `RejectDistRatio` | float | fixed |  |
| `ContinueAddSearchAngle` | float | fixed |  |
| `ContinueReduceDistRatio` | float | fixed |  |
| `ContinueReduceRejectDistRatio` | float | fixed |  |
| `SearchNextPathRadius` | float | fixed |  |
| `TargetDir` | vec3 | in |  |
| `ResetSearchPathContinueCount` | bool | in |  |
| `SearchPathContinueCount` | int | out |  |

### ExecutePathfindingRequestPathWithLimitedAngle

Execute. `game.execute.PathfindingRequestPathWithLimitedAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredCenterDir` | vec3 | in |  |
| `DirRangeDeg` | float | in |  |
| `RadiusLimit` | float | in |  |
| `DirRandomRatio` | float | in |  |
| `ForwardDirDistCoefficient` | float | in |  |
| `RejectDistRatio` | float | in |  |

### ExecutePathfindingScaleCharacterRadius

Execute. `game.execute.PathfindingScaleCharacterRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### ExecutePathfindingSearchEscapePos

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `SearchRadius` | float | in |  |
| `EscapeDist` | float | in |  |
| `IsRepathRequest` | bool | in | `0` |
| `IsFinished` | bool | out |  |
| `ResultGoalPos` | vec3 | out |  |

### ExecutePathfindingSetDesiredSpeedPerSec

Execute; reads its owner (an actor: `"player"`). `game.execute.PathfindingSetDesiredSpeedPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PreferredSpeed` | float | in |  |
| `MaxSpeed` | float | in |  |

### ExecutePathfindingSetGoalReachedDistance

Execute. `game.execute.PathfindingSetGoalReachedDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | in |  |

### ExecutePathfindingUserHoldEnablePathfindingCycleToTargetMain

Execute. `game.execute.PathfindingUserHoldEnablePathfindingCycleToTargetMain(params?, owner?)`.

### OneShotPathfindingCancelRequestPath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingCancelRequestPath(params?, owner?)`.

### OneShotPathfindingRequestChangeCharacterRadius

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingRequestChangeCharacterRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |

### OneShotPathfindingRequestChangeSilhouetteMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingRequestChangeSilhouetteMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActor` | ptr | in |  |
| `SilhouetteMode` | int | in |  |

### OneShotPathfindingRequestChangeSilhouetteModeCombined

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingRequestChangeSilhouetteModeCombined(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReset` | bool | in | `0` |
| `SilhouetteMode` | int | in |  |

### OneShotPathfindingRequestPath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingRequestPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### OneShotPathfindingRequestPathWithLimitedAngle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingRequestPathWithLimitedAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredCenterDir` | vec3 | in |  |
| `DirRangeDeg` | float | in |  |
| `RadiusLimit` | float | in |  |
| `DirRandomRatio` | float | in |  |
| `ForwardDirDistCoefficient` | float | in |  |
| `RejectDistRatio` | float | in |  |

### OneShotPathfindingSetDesiredSpeedPerSec

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingSetDesiredSpeedPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PreferredSpeed` | float | in |  |
| `MaxSpeed` | float | in |  |

### OneShotPathfindingSetGoalReachedDistance

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathfindingSetGoalReachedDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | in |  |

### QueryPathfindingCalcDesiredDirToGoal

Query. `game.query.PathfindingCalcDesiredDirToGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | out |  |

### QueryPathfindingCalcGoalDifferenceLevel

Query. `game.query.PathfindingCalcGoalDifferenceLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalDiffLevel` | int | out |  |
| `GoalDiffXZSq` | float | out |  |
| `GoalDiffY` | float | out |  |

### QueryPathfindingCheckLineOfSighWithCharacterType

Query; reads its owner (an actor: `"player"`). `game.query.PathfindingCheckLineOfSighWithCharacterType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidActualGoalPos` | bool | out |  |
| `ActualGoalPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `CharacterType` | int | in |  |
| `GoalPos` | vec3 | in |  |
| `IsStartPos` | bool | in | `0` |
| `StartPos` | vec3 | in |  |

### QueryPathfindingCheckLineOfSight

Query. `game.query.PathfindingCheckLineOfSight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseStartPosition` | bool | in | `0` |
| `StartPosition` | vec3 | in |  |
| `GoalPosition` | vec3 | in |  |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidActualGoalPos` | bool | out |  |
| `ActualGoalPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPathfindingCheckLineOfSightBase

Query; reads its owner (an actor: `"player"`). `game.query.PathfindingCheckLineOfSightBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidActualGoalPos` | bool | out |  |
| `ActualGoalPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPathfindingCheckLineOfSightWithDir

Query. `game.query.PathfindingCheckLineOfSightWithDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Direction` | vec3 | in |  |
| `Distance` | float | in |  |
| `UseStartPos` | bool | in | `0` |
| `StartPos` | vec3 | in |  |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPathfindingCheckLineOfSightWithLimitedAngle

Query. `game.query.PathfindingCheckLineOfSightWithLimitedAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LOSResultMode` | int | fixed |  |
| `UseFinalPosForFurthestHitPos` | bool | fixed |  |
| `CenterDir` | vec3 | in |  |
| `DirRangeDeg` | float | in |  |
| `NumChecks` | int | in | `0` |
| `Dist` | float | in |  |
| `IsSelectNearestGoal` | bool | in | `0` |
| `ConsiderTerritory` | bool | in | `0` |
| `TerritoryUserRatioKey` | string | in |  |
| `CharacterType` | int | in |  |
| `UseStartPos` | bool | in | `0` |
| `StartPos` | vec3 | in |  |
| `FurthestHitPos` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `LOSResult` | bool | out |  |
| `IsAllSuccess` | bool | out |  |

### QueryPathfindingCheckLineOfSightWithLocalOffset

Query; reads its owner (an actor: `"player"`). `game.query.PathfindingCheckLineOfSightWithLocalOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidActualGoalPos` | bool | out |  |
| `ActualGoalPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `Angle` | float | in |  |
| `Length` | float | in |  |

### QueryPathfindingClampLinearSpeedByCheckCliffWithLOS

Query. `game.query.PathfindingClampLinearSpeedByCheckCliffWithLOS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearSpeedXZMps` | float | in |  |
| `LinearDirXZNormalized` | vec3 | in |  |
| `ClampedLinearSpeedMps` | float | out |  |
| `IsHitCliff` | bool | out |  |

### QueryPathfindingGetCurrentGoal

Query. `game.query.PathfindingGetCurrentGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `CurrentGoal` | vec3 | out |  |
| `IsValidOnNavMesh` | bool | out |  |
| `CurrentGoalOnNavMesh` | vec3 | out |  |

### QueryPathfindingGetCurrentNavMeshFaceTraversability

Query. `game.query.PathfindingGetCurrentNavMeshFaceTraversability(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Traversability` | int | out |  |

### QueryPathfindingGetDesiredSpeedPerSec

Query. `game.query.PathfindingGetDesiredSpeedPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PreferredSpeed` | float | out |  |
| `MaxSpeed` | float | out |  |

### QueryPathfindingGetDesiredVelocityPerSec

Query. `game.query.PathfindingGetDesiredVelocityPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredVelocityPerSec` | vec3 | out |  |

### QueryPathfindingGetGoalReachedDistance

Query. `game.query.PathfindingGetGoalReachedDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalReachedDistance` | float | out |  |

### QueryPathfindingGetState

Query. `game.query.PathfindingGetState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `State` | int | out |  |

### QueryPathfindingGetVelocityWithCheckDecel

Query. `game.query.PathfindingGetVelocityWithCheckDecel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckCliffDist` | float | fixed |  |
| `BaseSpeed` | vec3 | in |  |
| `AngleSpeed` | float | in |  |
| `OutputSpeed` | vec3 | out |  |
| `IsDecel` | bool | out |  |
| `IsDecelCliff` | bool | out |  |

### QueryPathfindingIsEndCloseFittingOnGoalReached

Query. `game.query.PathfindingIsEndCloseFittingOnGoalReached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnd` | bool | out |  |

### QueryPathfindingIsReachableGoalDiff

Query. `game.query.PathfindingIsReachableGoalDiff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | int | out |  |

### QueryPathfindingIsRequestingPath

Query. `game.query.PathfindingIsRequestingPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestingPath` | bool | out |  |

### QueryPathfindingIsRequestingPathNoError

Query. `game.query.PathfindingIsRequestingPathNoError(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestingPath` | bool | out |  |

### QueryPathfindingIsStateEqual

Query. `game.query.PathfindingIsStateEqual(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SrcState` | int | in |  |
| `Bool` | bool | out |  |

### QueryPathfindingIsTargetPosOnValidNavMesh

Query. `game.query.PathfindingIsTargetPosOnValidNavMesh(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `SearchRadius` | float | in |  |
| `Bool` | bool | out |  |
| `OutPoint` | vec3 | out |  |

### QueryPathfindingNestClampLinearVelByCheckCliffWithLOSConsiderTerritory

Query. `game.query.PathfindingNestClampLinearVelByCheckCliffWithLOSConsiderTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocityMps` | vec3 | in |  |
| `NestUserRatioKeyStr` | string | in |  |
| `ClampedLinearVelocityMps` | vec3 | out |  |
| `IsHitCliff` | bool | out |  |

### QueryPathfindingSearchNearestGroundFaceAsync

Query. `game.query.PathfindingSearchNearestGroundFaceAsync(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchPos` | vec3 | in |  |
| `SerchRadius` | float | in |  |
| `AreaThreshold` | float | in |  |
| `IsResultUpToDate` | bool | out |  |
| `IsFind` | bool | out |  |
| `FindPos` | vec3 | out |  |
