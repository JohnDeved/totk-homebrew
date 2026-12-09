<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-P

72 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteParasailAction

Execute. `game.execute.ParasailAction(params?, owner?)`.

### ExecuteParasailPreCalcAction

Execute. `game.execute.ParasailPreCalcAction(params?, owner?)`.

### ExecutePauseCounter

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `DoPause` | bool | in | `0` |

### ExecutePhantomGanonMiasmaSphereSound

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SLinkKeyName` | string | in |  |

### ExecutePhiveControllerSetFreezeEnterOnLeaveOff

Execute. `game.execute.PhiveControllerSetFreezeEnterOnLeaveOff(params?, owner?)`.

### ExecutePlacementMotionSetForbidPullingOut

Execute. `game.execute.PlacementMotionSetForbidPullingOut(params?, owner?)`.

### ExecutePlayMaxEnergyExpansionDirecting

Execute. `game.execute.PlayMaxEnergyExpansionDirecting(params?, owner?)`.

### ExecutePlayWaitIfOnetimeAsEnd

Execute. `game.execute.PlayWaitIfOnetimeAsEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |

### ExecutePointLightEating

Execute. `game.execute.PointLightEating(params?, owner?)`.

### ExecutePointLightEnable

Execute. `game.execute.PointLightEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LightObjectIndex` | int | fixed |  |
| `IsEnable` | bool | in | `0` |

### ExecutePointLightFadeout

Execute. `game.execute.PointLightFadeout(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LightObjectIndex` | int | fixed |  |

### ExecutePosVibrateCheckerActivatorOnMoveCtrlSeq

Execute; reads its owner (an actor: `"player"`). `game.execute.PosVibrateCheckerActivatorOnMoveCtrlSeq(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in |  |

### ExecutePosVibrateCheckerClearResult

Execute. `game.execute.PosVibrateCheckerClearResult(params?, owner?)`.

### ExecutePosVibrateCheckerEnterOnLeaveOff

Execute. `game.execute.PosVibrateCheckerEnterOnLeaveOff(params?, owner?)`.

### ExecutePouchPlayerSetASBBParameter

Execute. `game.execute.PouchPlayerSetASBBParameter(params?, owner?)`.

### ExecutePouchPlayerStartEquipSound

Execute. `game.execute.PouchPlayerStartEquipSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |

### ExecutePrepopup

Execute. `game.execute.Prepopup(params?, owner?)`.

### ExecutePrologueBgmEntryCallArea

Execute. `game.execute.PrologueBgmEntryCallArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitSec` | float | fixed |  |
| `EntryName` | string | fixed |  |

### ExecutePrologueBgmProcedureArea

Execute. `game.execute.PrologueBgmProcedureArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitSec` | float | fixed |  |
| `ProcedureLevel` | int | fixed |  |

### ExecutePrologueBgmVolumeControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Track1VolumeMaxDistance` | float | fixed |  |
| `Track1VolumeMinDistance` | float | fixed |  |

### ExecutePushPerceiveDataListToMemory

Execute. `game.execute.PushPerceiveDataListToMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |

### ExecutePuzzleBlockSnapping

Execute. `game.execute.PuzzleBlockSnapping(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotPathFindingNavMeshCharacterSetGoalReachedDistance

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathFindingNavMeshCharacterSetGoalReachedDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |

### OneShotPathFindingSetVertexPullingDistance

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PathFindingSetVertexPullingDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInfinity` | bool | in | `0` |

### OneShotPauseMgrRequestPause

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PauseMgrRequestPause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseType` | string | in |  |

### OneShotPauseMgrRequestReleasePause

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PauseMgrRequestReleasePause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseType` | string | in |  |

### OneShotPerceptionsetSetIsReceiveResidentEmitters

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionsetSetIsReceiveResidentEmitters(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotPerciveDataToMemory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerciveDataToMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `perciveData` | ptr | in |  |
| `memoryType` | [MemoryType](../enums.md#memorytype) | in | `EatItem` |

### OneShotPhantomGanonMiasmaCreateEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhantomGanonMiasmaCreateEnd(params?, owner?)`.

### OneShotPhantomGanonMiasmaForbid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhantomGanonMiasmaForbid(params?, owner?)`.

### OneShotPhiveControllerSetFreeze

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhiveControllerSetFreeze(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotPhiveRigidBodyChangeEnableHitRayCast

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhiveRigidBodyChangeEnableHitRayCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHitRayCast` | bool | in | `1` |

### OneShotPlacementMgrRequestUpdateRendering

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PlacementMgrRequestUpdateRendering(params?, owner?)`.

### OneShotPlacementMotionChangeMotionTypeBuried

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PlacementMotionChangeMotionTypeBuried(params?, owner?)`.

### OneShotPlacementMotionForceCancelFixedPlacement

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PlacementMotionForceCancelFixedPlacement(params?, owner?)`.

### OneShotPointLightSetEnableForEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PointLightSetEnableForEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotPouchContentPushToPouchOwnInEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PouchContentPushToPouchOwnInEvent(params?, owner?)`.

### OneShotPouchContentRequestAttentionOffInEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PouchContentRequestAttentionOffInEvent(params?, owner?)`.

### OneShotPouchContentReserveNotPushToPouchProcessInEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PouchContentReserveNotPushToPouchProcessInEvent(params?, owner?)`.

### OneShotPrapreShooterActorSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PrapreShooterActorSleep(params?, owner?)`.

### OneShotPrapreShooterSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PrapreShooterSleep(params?, owner?)`.

### OneShotPreActorSetForceDisableNavMesh

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PreActorSetForceDisableNavMesh(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in | `0` |

### OneShotPrepareCueToOpeningNext

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PrepareCueToOpeningNext(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SampleOffset` | int | in | `0` |
| `FadeTime` | float | in |  |
| `StopDelay` | float | in |  |

### OneShotPrepareShooterSleepByNameHashAndIndex

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PrepareShooterSleepByNameHashAndIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ShootableIndex` | int | in | `0` |

### QueryPathFindingCalcPathLength

Query. `game.query.PathFindingCalcPathLength(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LengthBreak` | float | in |  |
| `F32` | float | out |  |

### QueryPathFindingGetCurrentNavMeshFaceMaterial

Query. `game.query.PathFindingGetCurrentNavMeshFaceMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `NavMeshFaceMaterial` | int | out |  |

### QueryPathFindingIsAvoiding

Query. `game.query.PathFindingIsAvoiding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckAvoidingAngle` | float | in |  |
| `Bool` | bool | out |  |

### QueryPathFindingIsFoundSurface

Query. `game.query.PathFindingIsFoundSurface(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPathFindingIsPathTerminated

Query. `game.query.PathFindingIsPathTerminated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPathToName

Query. `game.query.PathToName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in | `0` |

### QueryPhantomGanonGetBattleInfo

Query. `game.query.PhantomGanonGetBattleInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAlive0` | bool | out |  |
| `IsAlive1` | bool | out |  |
| `IsAlive2` | bool | out |  |
| `IsAlive3` | bool | out |  |
| `IsAlive4` | bool | out |  |
| `IsRestOne` | bool | out |  |
| `IsAllDead` | bool | out |  |

### QueryPhantomGanonGetBattleInfoDead

Query. `game.query.PhantomGanonGetBattleInfoDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDeadAll` | bool | out |  |

### QueryPhantomGanonIsChangeWeapon

Query. `game.query.PhantomGanonIsChangeWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWeaponChange` | bool | out |  |
| `IsWeaponChangeToLargeSword` | bool | out |  |
| `IsWeaponChangeToSpear` | bool | out |  |

### QueryPhantomGanonMiasmaCreate

Query. `game.query.PhantomGanonMiasmaCreate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMiasmaCreate` | bool | out |  |
| `IsAnyoneMiasmaCreate` | bool | out |  |

### QueryPictureBookRegisteredEnemyNum

Query. `game.query.PictureBookRegisteredEnemyNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RegisteredNum` | int | out |  |

### QueryPlacementMotionIsBeingBriedPlacement

Query. `game.query.PlacementMotionIsBeingBriedPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPlacementMotionIsBeingFixedPlacement

Query. `game.query.PlacementMotionIsBeingFixedPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPlacementMotionIsBuriedInSandPile

Query. `game.query.PlacementMotionIsBuriedInSandPile(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPlacementMotionIsResourceBriedPlacement

Query. `game.query.PlacementMotionIsResourceBriedPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPostDamageProcess

Query. `game.query.PostDamageProcess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConfuse` | bool | in | `0` |
| `IsDamageAfterDeath` | bool | out |  |

### QueryPouchContentGetRequestedTargetProcess

Query. `game.query.PouchContentGetRequestedTargetProcess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetProcess` | int | out |  |

### QueryPouchContentGetSpecialDeal

Query. `game.query.PouchContentGetSpecialDeal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpecialDeal` | int | out |  |

### QueryPouchContentGetSpecialDealFromActorInfo

Query. `game.query.PouchContentGetSpecialDealFromActorInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `SpecialDeal` | int | out |  |

### QueryPouchContentIsNotPushToPouchInEvent

Query. `game.query.PouchContentIsNotPushToPouchInEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReserved` | bool | out |  |

### QueryPouchMgrIsEnablePushToPouch

Query. `game.query.PouchMgrIsEnablePushToPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Num` | int | in | `1` |
| `IsCheckPushAll` | bool | in | `0` |
| `IsEnable` | bool | out |  |

### QueryPouchMgrIsEnablePushToPouchForCooking

Query. `game.query.PouchMgrIsEnablePushToPouchForCooking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Number` | int | in | `1` |
| `IsEnable` | bool | out |  |

### QueryPreActorGetActorInfoByHash

Query. `game.query.PreActorGetActorInfoByHash(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U32` | ptr | in |  |
| `String` | string | out |  |

### QueryPreActorIsBancActor

Query; reads its owner (an actor: `"player"`). `game.query.PreActorIsBancActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPreActorIsDynamicActor

Query. `game.query.PreActorIsDynamicActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPreActorPosAndRot

Query. `game.query.PreActorPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |
| `Mat33F` | ptr | out |  |

### QueryPreviousMessageDialogChoiceNo

Query. `game.query.PreviousMessageDialogChoiceNo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChoiceNo` | int | out |  |

### QueryProjectPositionOntoPlane

Query. `game.query.ProjectPositionOntoPlane(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Normal` | vec3 | in |  |
| `PlanePoint` | vec3 | in |  |
| `ProjectionPos` | vec3 | in |  |
| `ProjectedPos` | vec3 | out |  |
