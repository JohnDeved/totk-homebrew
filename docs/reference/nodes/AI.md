<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: AI

137 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteAIScheduleChangeGerudoQueenAttachGroundRayLength

Execute. `game.execute.AIScheduleChangeGerudoQueenAttachGroundRayLength(params?, owner?)`.

### ExecuteAIScheduleChangeMotionType

Execute. `game.execute.AIScheduleChangeMotionType(params?, owner?)`.

### ExecuteAIScheduleCheckRainySchedule

Execute; reads its owner (an actor: `"player"`). `game.execute.AIScheduleCheckRainySchedule(params?, owner?)`.

### ExecuteAIScheduleCheckStartChaseRange

Execute. `game.execute.AIScheduleCheckStartChaseRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### ExecuteAIScheduleControlASStart

Execute; reads its owner (an actor: `"player"`). `game.execute.AIScheduleControlASStart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |

### ExecuteAIScheduleFittingFlyMoveRoll

Execute. `game.execute.AIScheduleFittingFlyMoveRoll(params?, owner?)`.

### ExecuteAIScheduleIgnoreASEventDuringIdle

Execute. `game.execute.AIScheduleIgnoreASEventDuringIdle(params?, owner?)`.

### ExecuteAIScheduleSetEquipmentState

Execute. refused: it has member objects its constructor makes.

### ExecuteAIScheduleSetEquipmentStateOpeningZelda

Execute. refused: it has member objects its constructor makes.

### ExecuteAIScheduleSetIsArrived

Execute; reads its owner (an actor: `"player"`). `game.execute.AIScheduleSetIsArrived(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteAIScheduleSetNowRailTracePrevArrivePointTime

Execute. `game.execute.AIScheduleSetNowRailTracePrevArrivePointTime(params?, owner?)`.

### ExecuteAIScheduleSetRoamWaitTime

Execute. `game.execute.AIScheduleSetRoamWaitTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | float | in |  |

### ExecuteAIScheduleSetSettingParamToASBB

Execute. `game.execute.AIScheduleSetSettingParamToASBB(params?, owner?)`.

### ExecuteAIScheduleSetSpawnPosAndRotByGameParameter

Execute. `game.execute.AIScheduleSetSpawnPosAndRotByGameParameter(params?, owner?)`.

### ExecuteAIScheduleSetTerrorInfo

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `IsIrradiated` | bool | in | `0` |

### OneShotAIScheduleChangeArrivalAS

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangeArrivalAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |

### OneShotAIScheduleChangeEquipStateThreatend

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangeEquipStateThreatend(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentStateType` | int | in |  |

### OneShotAIScheduleChangeMotionTypeOnEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangeMotionTypeOnEvent(params?, owner?)`.

### OneShotAIScheduleChangePhysicsSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangePhysicsSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsModifyMotionType` | bool | fixed |  |
| `IsModifyMoveState` | bool | fixed |  |
| `MotionType` | int | in |  |
| `MoveState` | int | in |  |

### OneShotAIScheduleChangePhysicsSettingBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangePhysicsSettingBase(params?, owner?)`.

### OneShotAIScheduleChangePhysicsSettingPlug

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangePhysicsSettingPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MotionType` | int | in |  |
| `MoveState` | int | in |  |
| `IsModifyMotionType` | bool | in | `1` |
| `IsModifyMoveState` | bool | in | `1` |

### OneShotAIScheduleChangePosture

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangePosture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Posture` | int | in |  |

### OneShotAIScheduleChangeTargetInstanceName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleChangeTargetInstanceName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |

### OneShotAIScheduleControlPostPauseDisableModelMorph

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleControlPostPauseDisableModelMorph(params?, owner?)`.

### OneShotAIScheduleFlagDownDelaySetEmotionBeforeMoveAndSetEmotion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleFlagDownDelaySetEmotionBeforeMoveAndSetEmotion(params?, owner?)`.

### OneShotAIScheduleForceSetRecentTalkFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleForceSetRecentTalkFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAIScheduleOverWriteActionType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleOverWriteActionType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionType` | int | in |  |

### OneShotAIScheduleOverWriteEquipmentState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleOverWriteEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentStateType` | int | in |  |

### OneShotAIScheduleOverWriteMoveAS

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleOverWriteMoveAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `IsReset` | bool | in | `0` |

### OneShotAIScheduleRailCalcCurrentAndNextIndex

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleRailCalcCurrentAndNextIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOneWay` | bool | fixed |  |

### OneShotAIScheduleReflectSectionFlagChange

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleReflectSectionFlagChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReverse` | bool | fixed |  |
| `StartIndex` | int | in | `0` |
| `EndIndex` | int | in | `0` |

### OneShotAIScheduleRequestSetHaveTalked

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleRequestSetHaveTalked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `IsReflectWhenSleep` | bool | in | `0` |

### OneShotAIScheduleRequestSetRecentTalkFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleRequestSetRecentTalkFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `IsReflectWhenSleep` | bool | in | `0` |

### OneShotAIScheduleResetPostTalkWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleResetPostTalkWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitBehavior` | bool | fixed |  |
| `WaitMove` | bool | fixed |  |

### OneShotAIScheduleSelectSchedule

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSelectSchedule(params?, owner?)`.

### OneShotAIScheduleSetAIScheduleFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetAIScheduleFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | bool | in | `0` |
| `FlagType` | int | in |  |

### OneShotAIScheduleSetChaseState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetChaseState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetState` | int | in |  |

### OneShotAIScheduleSetDesiredGear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetDesiredGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | [Gear](../enums.md#gear) | in |  |
| `IsReset` | bool | in | `0` |

### OneShotAIScheduleSetFlyMoveFirstRailPointIndex

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetFlyMoveFirstRailPointIndex(params?, owner?)`.

### OneShotAIScheduleSetForceIsNotAlignmentWaitPosition

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetForceIsNotAlignmentWaitPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAIScheduleSetIsAIScheduleBSA

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetIsAIScheduleBSA(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | in | `0` |

### OneShotAIScheduleSetIsArriveTransformFixed

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetIsArriveTransformFixed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAIScheduleSetIsArrived

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetIsArrived(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAIScheduleSetIsFollowPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetIsFollowPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAIScheduleSetKeepTerrorTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetKeepTerrorTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetSecond` | float | in |  |

### OneShotAIScheduleSetLODProcessTerrorTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetLODProcessTerrorTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetSecond` | float | in |  |

### OneShotAIScheduleSetLookIKTargetForResponse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetLookIKTargetForResponse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |

### OneShotAIScheduleSetPostureOnAIScheduleBehavior

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetPostureOnAIScheduleBehavior(params?, owner?)`.

### OneShotAIScheduleSetRailtTraceCurrentPosAndCalcRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetRailtTraceCurrentPosAndCalcRate(params?, owner?)`.

### OneShotAIScheduleSetStartASMorphFrameZeroTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetStartASMorphFrameZeroTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetSecond` | float | in |  |

### OneShotAIScheduleSetTerrorLevel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetTerrorLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorLevel` | float | in |  |

### OneShotAIScheduleSetTerrorTargetPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetTerrorTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorTargetPos` | vec3 | in |  |

### OneShotAIScheduleSetTerrorType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleSetTerrorType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorType` | [TerrorEmitType](../enums.md#terroremittype) | in | `Invalid` |

### OneshotAIScheduleClearWaitMovePostTalkTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AIScheduleClearWaitMovePostTalkTimer(params?, owner?)`.

### QieryAIScheduleIsIgnoreAnimDrivenTurn

Query. `game.query.AIScheduleIsIgnoreAnimDrivenTurn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QieryAIScheduleIsRailMoveReverse

Query. `game.query.AIScheduleIsRailMoveReverse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReverse` | bool | out |  |

### QueryAIScheduleCalcChaseTargetPos

Query. `game.query.AIScheduleCalcChaseTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlayerPos` | vec3 | in |  |
| `ToPlayerDir` | vec3 | in |  |
| `ChaseDist` | float | in |  |
| `TargetDist` | float | in |  |
| `TargetPos` | vec3 | out |  |
| `IsAlterTargetPos` | bool | out |  |
| `IsInValidPlayerPos` | bool | out |  |

### QueryAIScheduleCalcFlyMoveReachHeight

Query. `game.query.AIScheduleCalcFlyMoveReachHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `height` | float | out |  |

### QueryAIScheduleCheckSitAndShelterFromRainWhenGetUp

Query. `game.query.AIScheduleCheckSitAndShelterFromRainWhenGetUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleGetAnchor

Query. `game.query.AIScheduleGetAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnchorType` | int | in |  |
| `InstanceName` | string | in |  |
| `ActionType` | int | in |  |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryAIScheduleGetArrivalASName

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetArrivalASName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetCanAwake

Query. `game.query.AIScheduleGetCanAwake(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CanAwake` | bool | out |  |

### QueryAIScheduleGetChaseReachAS

Query. `game.query.AIScheduleGetChaseReachAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetChaseState

Query. `game.query.AIScheduleGetChaseState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `State` | int | out |  |

### QueryAIScheduleGetDesiredGear

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetDesiredGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | int | out |  |

### QueryAIScheduleGetDistanceConsideredAsArrival

Query. `game.query.AIScheduleGetDistanceConsideredAsArrival(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | out |  |
| `PathFindingDistance` | float | out |  |

### QueryAIScheduleGetEquipmentState

Query. `game.query.AIScheduleGetEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquippmentState` | int | out |  |

### QueryAIScheduleGetEquipmentStateNoOverWrite

Query. `game.query.AIScheduleGetEquipmentStateNoOverWrite(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquippmentState` | int | out |  |

### QueryAIScheduleGetEventTurnTargetPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TurnType` | int | in |  |
| `TargetPos` | vec3 | out |  |
| `FaceTargetPos` | vec3 | out |  |
| `TargetActor` | ptr | out |  |

### QueryAIScheduleGetEventTurnType

Query. `game.query.AIScheduleGetEventTurnType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventTurnType` | int | out |  |

### QueryAIScheduleGetFeedBackType

Query. `game.query.AIScheduleGetFeedBackType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FeedbackTypeWhenWalk` | int | out |  |
| `FeedbackTypeWhenWait` | int | out |  |

### QueryAIScheduleGetFlyMoveClampVerticalImpulse

Query. `game.query.AIScheduleGetFlyMoveClampVerticalImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | float | out |  |

### QueryAIScheduleGetFlyMoveSpeedApproachRate

Query. `game.query.AIScheduleGetFlyMoveSpeedApproachRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | float | out |  |

### QueryAIScheduleGetFlyWaitDistance

Query. `game.query.AIScheduleGetFlyWaitDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | out |  |

### QueryAIScheduleGetGatherLookTargetPos

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetGatherLookTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryAIScheduleGetGreetType

Query. `game.query.AIScheduleGetGreetType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GreetType` | int | out |  |

### QueryAIScheduleGetIsAIScheduleBSA

Query. `game.query.AIScheduleGetIsAIScheduleBSA(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleGetIsAlignmentWaitPosition

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetIsAlignmentWaitPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAlignmentWaitPosition` | bool | out |  |

### QueryAIScheduleGetIsChase

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetIsChase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChase` | bool | out |  |

### QueryAIScheduleGetIsPlayerInChaseArea

Query. `game.query.AIScheduleGetIsPlayerInChaseArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayerInChaseArea` | bool | out |  |

### QueryAIScheduleGetIsThreatEndAnim

Query. `game.query.AIScheduleGetIsThreatEndAnim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleGetLastRailPointIndex

Query. `game.query.AIScheduleGetLastRailPointIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastRailPointIndex` | int | out |  |

### QueryAIScheduleGetLastTerrorLevel

Query. `game.query.AIScheduleGetLastTerrorLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastTerrorLevel` | float | out |  |

### QueryAIScheduleGetLastTerrorType

Query. `game.query.AIScheduleGetLastTerrorType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastTerrorType` | int | out |  |

### QueryAIScheduleGetMoveTargetPos

Query. `game.query.AIScheduleGetMoveTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `TargetRot` | ptr | out |  |

### QueryAIScheduleGetMovingASName

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetMovingASName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetNearAnchor

Query. `game.query.AIScheduleGetNearAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnchorType` | int | in |  |
| `InstanceName` | string | in |  |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryAIScheduleGetNotArrivalHeight

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetNotArrivalHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryAIScheduleGetPosture

Query. `game.query.AIScheduleGetPosture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnorePauseBrain` | bool | fixed |  |
| `Posture` | int | out |  |

### QueryAIScheduleGetRailCurrentIndex

Query. `game.query.AIScheduleGetRailCurrentIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `S32` | int | out |  |

### QueryAIScheduleGetRailPoint

Query. `game.query.AIScheduleGetRailPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReverse` | bool | in | `0` |
| `RailPointIndex` | int | in | `0` |
| `RailPointPos` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `WaitFrame` | float | out |  |
| `RailInstanceName` | string | out |  |

### QueryAIScheduleGetRailTraceTargetPos

Query. `game.query.AIScheduleGetRailTraceTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidRail` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryAIScheduleGetRailWaitAS

Query. `game.query.AIScheduleGetRailWaitAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetRoamWaitTime

Query. `game.query.AIScheduleGetRoamWaitTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | float | out |  |

### QueryAIScheduleGetSettingPostureTypeWhenWait

Query. `game.query.AIScheduleGetSettingPostureTypeWhenWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Posture` | int | out |  |

### QueryAIScheduleGetTakeOffHeightAndFrame

Query. `game.query.AIScheduleGetTakeOffHeightAndFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Height` | float | out |  |
| `Frame` | float | out |  |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetTargetAnchor

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetTargetAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryAIScheduleGetTerrorAffiliation

Query. `game.query.AIScheduleGetTerrorAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AffiliationType` | int | out |  |

### QueryAIScheduleGetTerrorLevel

Query. `game.query.AIScheduleGetTerrorLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorLevel` | float | out |  |

### QueryAIScheduleGetTerrorTargetPos

Query. `game.query.AIScheduleGetTerrorTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorTargetPos` | vec3 | out |  |

### QueryAIScheduleGetTerrorType

Query. `game.query.AIScheduleGetTerrorType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorType` | int | out |  |

### QueryAIScheduleGetTimer

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleGetTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitMovePostTalkTimer` | float | out |  |
| `WaitBehaviorPostTalkTimer` | float | out |  |
| `KeepTerrorTimer` | float | out |  |
| `WaitMovePostEventTimer` | float | out |  |

### QueryAIScheduleGetTurnASName

Query. `game.query.AIScheduleGetTurnASName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetVectorDegree180

Query. `game.query.AIScheduleGetVectorDegree180(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vec1` | vec3 | in |  |
| `Vec2` | vec3 | in |  |
| `Rad` | float | out |  |

### QueryAIScheduleGetWaitASPostThreatend

Query. `game.query.AIScheduleGetWaitASPostThreatend(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetWaitArrivalASName

Query. `game.query.AIScheduleGetWaitArrivalASName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryAIScheduleGetWaypointAnchor

Query. `game.query.AIScheduleGetWaypointAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryAIScheduleIsAIScheduleFlag

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsAIScheduleFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlagType` | int | in |  |
| `Bool` | bool | out |  |

### QueryAIScheduleIsArriveTransformFixed

Query. `game.query.AIScheduleIsArriveTransformFixed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsArrived

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsArrived(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckCanTransitionAIScheduleBehavior` | bool | fixed |  |
| `ContainRoaming` | bool | fixed |  |
| `IsArrived` | bool | out |  |

### QueryAIScheduleIsBattleEnemy

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsBattleEnemy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBattleEnemy` | bool | out |  |

### QueryAIScheduleIsChangeTalkCheck

Query. `game.query.AIScheduleIsChangeTalkCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsEscapeFromTerror

Query. `game.query.AIScheduleIsEscapeFromTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleIsEventContinueArrivalAS

Query. `game.query.AIScheduleIsEventContinueArrivalAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsExistRainAnchor

Query. `game.query.AIScheduleIsExistRainAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryAIScheduleIsFloatingWater

Query. `game.query.AIScheduleIsFloatingWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsFlyMove

Query. `game.query.AIScheduleIsFlyMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleIsFlying

Query. `game.query.AIScheduleIsFlying(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleIsForceArrived

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsForceArrived(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsGetUpWhenTalk

Query. `game.query.AIScheduleIsGetUpWhenTalk(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsInRailTraceRatePos

Query. `game.query.AIScheduleIsInRailTraceRatePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsMovingFromRainAnchorToDefaultAnchor

Query. `game.query.AIScheduleIsMovingFromRainAnchorToDefaultAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsMovingToWayPoint

Query. `game.query.AIScheduleIsMovingToWayPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsNeedCalcInLOD

Query. `game.query.AIScheduleIsNeedCalcInLOD(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsOverCurrentPointWaitFrame

Query. `game.query.AIScheduleIsOverCurrentPointWaitFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsOwnerSleepInBed

Query. `game.query.AIScheduleIsOwnerSleepInBed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSleepInBed` | bool | out |  |

### QueryAIScheduleIsOwnerSleeping

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsOwnerSleeping(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSleep` | bool | out |  |

### QueryAIScheduleIsRailMove

Query. `game.query.AIScheduleIsRailMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isRailMove` | bool | out |  |

### QueryAIScheduleIsRainyActionSchedule

Query; reads its owner (an actor: `"player"`). `game.query.AIScheduleIsRainyActionSchedule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContainSnow` | bool | in | `1` |
| `IsRainyActionSchedule` | bool | out |  |

### QueryAIScheduleIsSleepBedAndGround

Query. `game.query.AIScheduleIsSleepBedAndGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleIsTurnToTerror

Query. `game.query.AIScheduleIsTurnToTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryAIScheduleIsWaitWhenThreatLevel4

Query. `game.query.AIScheduleIsWaitWhenThreatLevel4(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAIScheduleJudgeEndTurn

Query. `game.query.AIScheduleJudgeEndTurn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryAIScheduleRailIsAdjustAndRotate

Query. `game.query.AIScheduleRailIsAdjustAndRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAdjust` | bool | out |  |
| `Rotate` | vec3 | out |  |

### QueryAIScheduleTryGetRatePos

Query. `game.query.AIScheduleTryGetRatePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryAIScheduleTurnToFriendlyActor

Query. `game.query.AIScheduleTurnToFriendlyActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTurn` | bool | out |  |
| `IsPlayAS` | bool | out |  |

### QueryAISchedulergetCurrentAISchedule

Query; reads its owner (an actor: `"player"`). `game.query.AISchedulergetCurrentAISchedule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionType` | int | out |  |
