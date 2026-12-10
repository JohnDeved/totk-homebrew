<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-T

111 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteTakeSelectOwnedHorse

Execute. `game.execute.TakeSelectOwnedHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseHarness` | bool | in | `0` |
| `IsAutoIgnition` | bool | in | `0` |

### ExecuteTalkWithInstanceNameLabel

Execute. `game.execute.TalkWithInstanceNameLabel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MstxtName` | string | in |  |

### ExecuteTarASPlaySelectedModel

Execute. `game.execute.TarASPlaySelectedModel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetStartEndFrame` | bool | fixed |  |
| `StartFrame` | int | fixed |  |
| `EndFrame` | int | fixed |  |
| `ModelAccessKey` | string | in |  |
| `AnimFileName` | string | in |  |
| `BoneName` | string | in |  |

### ExecuteTarMessageSendToCreator

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CenterPos` | vec3 | in |  |

### ExecuteTeleportBeyondNpc

Execute. `game.execute.TeleportBeyondNpc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExecuteTeleport` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |

### ExecuteTeleportTargetFrontInAir

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistMin` | float | in |  |
| `DistMax` | float | in |  |
| `FrontAngle` | float | in |  |
| `HeightOffset` | float | in |  |
| `TerritoryArea` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteTempDisableMiasmaShader

Execute. `game.execute.TempDisableMiasmaShader(params?, owner?)`.

### ExecuteTerminalRequestTobyLift

Execute. `game.execute.TerminalRequestTobyLift(params?, owner?)`.

### ExecuteTerrainAdjustLoD

Execute. `game.execute.TerrainAdjustLoD(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scene` | ptr | in |  |
| `BaseDistance` | float | in |  |
| `NearestLimitDistance` | float | in |  |
| `ApplyGround` | bool | in | `0` |
| `ApplyWater` | bool | in | `0` |

### ExecuteTerrainCalcCenter

Execute. `game.execute.TerrainCalcCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrainScene` | ptr | in |  |
| `Position` | vec3 | in |  |

### ExecuteTerrainPinResource

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneName` | ptr | in |  |
| `Position` | vec3 | in |  |
| `Level` | int | in | `0` |

### ExecuteThinFilmBoardHitStepRate

Execute. `game.execute.ThinFilmBoardHitStepRate(params?, owner?)`.

### ExecuteThinFilmBoardSpecialDamage

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollectContactIceMeltFactorFrame` | float | fixed |  |
| `BrokenCountPerFlame` | int | fixed |  |
| `InstaKillFlame` | bool | fixed |  |

### ExecuteTiltingDoll

Execute. refused: it has member objects its constructor makes.

### ExecuteTimerBarrelBombAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReqDetonatePos` | bool | in | `0` |
| `DetonatePos` | vec3 | in |  |

### ExecuteTimerBarrelBombReceiveMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimerStartBlackBoardName` | string | fixed |  |

### ExecuteTimerBombEmitSound

Execute. `game.execute.TimerBombEmitSound(params?, owner?)`.

### ExecuteTobyCheckIfStuckOnGround

Execute. refused: it has member objects its constructor makes.

### ExecuteTobyControlMoveSpeed

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveSpeed` | float | fixed |  |
| `ApplyBlackBoardNameF32` | string | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteTobyRequestLiftFromChild

Execute. `game.execute.TobyRequestLiftFromChild(params?, owner?)`.

### ExecuteTobySwitchMeleeCombatDifficult

Execute; reads its owner (an actor: `"player"`). `game.execute.TobySwitchMeleeCombatDifficult(params?, owner?)`.

### ExecuteTravelerCancelStopCountingWaitFrame

Execute; reads its owner (an actor: `"player"`). `game.execute.TravelerCancelStopCountingWaitFrame(params?, owner?)`.

### ExecuteTravelerFrontChecker

Execute. refused: it has member objects its constructor makes.

### ExecuteTravelerStopCountingWaitFrame

Execute; reads its owner (an actor: `"player"`). `game.execute.TravelerStopCountingWaitFrame(params?, owner?)`.

### ExecuteTraverseAround

Execute. `game.execute.TraverseAround(params?, owner?)`.

### ExecuteTreeFruitTransceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestedFall` | bool | out |  |
| `ReceiveGotHit` | bool | out |  |

### ExecuteTreeTrunkCrackSE

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `IsLog` | bool | in | `0` |
| `XLinkKeyName_OneShot` | string | in |  |
| `XLinkKeyName_Continuous` | string | in |  |

### ExecuteTrolleyControlVelocity

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `NearestPos` | vec3 | in |  |
| `NearestTangent` | vec3 | in |  |
| `IsEnableNearestGoal` | bool | in | `0` |
| `NearestGoalPos` | vec3 | in |  |
| `IsReceivedShockwaveImpulse` | bool | in | `0` |

### ExecuteTrolleyPlayOnRailSound

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VelocityThreshold` | float | fixed |  |
| `NearestTangent` | vec3 | in |  |

### ExecuteTrolleySetDividedImpulse

Execute. `game.execute.TrolleySetDividedImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NearestPos` | vec3 | in |  |
| `NearestTangent` | vec3 | in |  |
| `IsReceivedShockwaveImpulse` | bool | out |  |

### ExecuteTrySetTargetFromPerep

Execute. `game.execute.TrySetTargetFromPerep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### ExecuteTulinDoChange

Execute; reads its owner (an actor: `"player"`). `game.execute.TulinDoChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `DoActionType` | int | in |  |

### ExecuteTulinSageSkillWind

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Length` | float | in |  |
| `Radius` | float | in |  |
| `RadiusPlayer` | float | in |  |
| `Speed` | float | in |  |
| `Frame` | float | in |  |
| `IsWindActive` | bool | in | `0` |

### ExecuteTulinUtilUniqueProc

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InAirFollow` | bool | in | `0` |

### ExecuteTwoStepApproach

Execute. `game.execute.TwoStepApproach(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ApproachRate` | float | fixed |  |
| `DeltaClampMin` | float | fixed |  |
| `DeltaClampMax` | float | fixed |  |
| `Input` | float | in |  |
| `Output` | float | out |  |

### OneShotTobyCheckPatrolArea

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TobyCheckPatrolArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PatrolTurningType` | int | in |  |
| `TopCenterPos` | vec3 | in |  |
| `BottomCenterPos` | vec3 | in |  |
| `Radius` | float | in |  |

### OneShotTobyTrySetChildInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TobyTrySetChildInfo(params?, owner?)`.

### OneShotTobyTrySetPatrolAnchor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TobyTrySetPatrolAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableWarningWhenFailed` | bool | fixed |  |

### OneShotTradeCameMasterMedal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TradeCameMasterMedal(params?, owner?)`.

### OneShotTravelerClearWaitFrame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TravelerClearWaitFrame(params?, owner?)`.

### OneShotTravelerResetNumPathPointArrival

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TravelerResetNumPathPointArrival(params?, owner?)`.

### OneShotTravelerSetIsInHurry

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TravelerSetIsInHurry(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotTravelerSetPostureOnAIScheduleBehavior

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TravelerSetPostureOnAIScheduleBehavior(params?, owner?)`.

### OneShotTreasureBoxRemoveBondAtOpen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TreasureBoxRemoveBondAtOpen(params?, owner?)`.

### OneShotTriggerTBoxPauseMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TriggerTBoxPauseMask(params?, owner?)`.

### OneShotTryRigidbodyAddToWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TryRigidbodyAddToWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerName` | string | in |  |
| `Name` | string | in |  |

### OneShotTryRigidbodyRemoveFromWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TryRigidbodyRemoveFromWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerName` | string | in |  |
| `Name` | string | in |  |

### OneshotTrySetBoolToASBlackboard

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TrySetBoolToASBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `Bool` | bool | in | `0` |

### OneshotTrySetF32ToASBlackboard

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TrySetF32ToASBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `F32` | float | in |  |

### QueryTalkMainChallengeComplate

Query. `game.query.TalkMainChallengeComplate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MainChallengeTopic` | int | out |  |

### QueryTerrainGetGroundHeight

Query. `game.query.TerrainGetGroundHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `IsSuccess` | bool | out |  |
| `Height` | float | out |  |

### QueryTerrainGetTextureIndex

Query. `game.query.TerrainGetTextureIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `TextureIndex` | int | out |  |

### QueryTerrainGetWaterDepth

Query. `game.query.TerrainGetWaterDepth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `WaterDepth` | float | out |  |

### QueryTerrainIsInDeepHale

Query. `game.query.TerrainIsInDeepHale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShowDebugInfo` | bool | fixed |  |
| `Position` | vec3 | in |  |
| `RayNum` | int | in | `4` |
| `Bool` | bool | out |  |

### QueryTestGetPlayerActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | out |  |

### QueryTimeDivision

Query. `game.query.TimeDivision(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimeDivision` | int | out |  |

### QueryTimerConvertFrameToMinuteAndSecondAndMilliSecond

Query. `game.query.TimerConvertFrameToMinuteAndSecondAndMilliSecond(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimerValue` | float | in |  |
| `Minute` | int | out |  |
| `Second` | int | out |  |
| `MilliSecond` | int | out |  |

### QueryTobyGetFlyAroundPos

Query. `game.query.TobyGetFlyAroundPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDrawPath` | bool | fixed |  |
| `DebugDrawFrame` | int | fixed |  |
| `DistanceToOuterCircle` | float | fixed |  |
| `OuterCircleRadius` | float | fixed |  |
| `RandomOffsetMinXZ` | float | fixed |  |
| `RandomOffsetMaxXZ` | float | fixed |  |
| `RandomOffsetMinY` | float | fixed |  |
| `RandomOffsetMaxY` | float | fixed |  |
| `UpperRowMoveRate` | float | fixed |  |
| `CenterPos` | vec3 | in |  |
| `NextIndex` | int | in | `0` |
| `IsLeft` | bool | in | `1` |
| `Vector` | vec3 | out |  |
| `OneFigureEightPointNum` | int | out |  |

### QueryTobyGetPatrolCenterPos

Query. `game.query.TobyGetPatrolCenterPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `CenterPos` | vec3 | out |  |

### QueryTobyGetPosOffGround

Query. `game.query.TobyGetPosOffGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayCastLength` | float | fixed |  |
| `Position` | vec3 | in |  |
| `IsHit` | bool | out |  |

### QueryTobyGetTopSurfacePosOfTarget

Query. `game.query.TobyGetTopSurfacePosOfTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CastRayDistance` | float | fixed |  |
| `IsEnableDebugDraw` | bool | fixed |  |
| `TargetCenterOfMass` | vec3 | in |  |
| `Vector` | vec3 | out |  |
| `IsEnableSurfacePos` | bool | out |  |

### QueryTobyHasLiftableTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableDebugDraw` | bool | fixed |  |
| `HitCheckFrame` | float | fixed |  |
| `CheckActorLinkDistance` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `IsTargetCoopEnemy` | bool | in | `0` |
| `IsValid` | bool | out |  |
| `LiftableActor` | ptr | out |  |

### QueryTobyIsTargetPosIndoor

Query. `game.query.TobyIsTargetPosIndoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayCastLength` | float | fixed |  |
| `IndoorDistance` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `IsIndoor` | bool | out |  |

### QueryTobyMovementPosture

Query. `game.query.TobyMovementPosture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XZRotateMaxAngularVel` | float | fixed |  |
| `YRotateMaxAngularVel` | float | fixed |  |
| `MaxTiltAngle` | float | fixed |  |
| `TiltStrength` | float | fixed |  |
| `IsDebugDraw` | bool | fixed |  |
| `IsDelayRotateRoll` | bool | fixed |  |
| `EnableHovering` | bool | fixed |  |
| `HoveringSwitchDeg` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `FrontDir` | vec3 | out |  |
| `UpDir` | vec3 | out |  |
| `MoveUpDir` | vec3 | out |  |
| `TargetDistance` | float | out |  |
| `PitchRate` | float | out |  |
| `RollRate` | float | out |  |
| `IsUpDirNeautral` | bool | out |  |
| `IsHovering` | bool | out |  |

### QueryTobyPassableStraightDir

Query. `game.query.TobyPassableStraightDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLength` | float | fixed |  |
| `IsCalcXZ` | bool | fixed |  |
| `StepPitchDeg` | float | fixed |  |
| `StepRollDeg` | float | fixed |  |
| `PitchDegRange` | float | fixed |  |
| `RollDegRange` | float | fixed |  |
| `EndPosMinHeight` | float | fixed |  |
| `IsSearchFar` | bool | fixed |  |
| `IsCheckIndoor` | bool | fixed |  |
| `ShouldConsiderSlopeSplit` | int | fixed |  |
| `IsDebugDrawOnlyPassableLine` | bool | fixed |  |
| `IsDebugDrawAll` | bool | fixed |  |
| `CheckDir` | vec3 | in |  |
| `StartPos` | vec3 | in |  |
| `IsPassable` | bool | out |  |
| `PassableDir` | vec3 | out |  |
| `PassableEndPos` | vec3 | out |  |
| `IsUserPerception` | bool | out |  |

### QueryTobyRotatePostureForWallJump

Query. `game.query.TobyRotatePostureForWallJump(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitRot` | ptr | in |  |
| `TargetFrontDir` | vec3 | in |  |
| `TargetUpDir` | vec3 | in |  |
| `Rate` | float | in |  |
| `ForwardDir` | vec3 | out |  |
| `UpDir` | vec3 | out |  |

### QueryTobyShouldLiftEnemyCoopFirst

Query. `game.query.TobyShouldLiftEnemyCoopFirst(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryTotalPriceDiffOfSoar

Query. `game.query.TotalPriceDiffOfSoar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataFlag` | string | in |  |
| `TotalPriceDiff` | int | out |  |

### QueryTravelerDirection

Query. `game.query.TravelerDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForwardDirection` | bool | out |  |

### QueryTravelerGetNumPathPointArrival

Query; reads its owner (an actor: `"player"`). `game.query.TravelerGetNumPathPointArrival(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NumPathPointArrival` | int | out |  |

### QueryTravelerGetTargetAnchor

Query. `game.query.TravelerGetTargetAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `DestinationType` | int | out |  |
| `IsExist` | bool | out |  |

### QueryTravelerGetType

Query. `game.query.TravelerGetType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | out |  |

### QueryTravelerGetWaitArrivalASNameSetForCheckPoint

Query. `game.query.TravelerGetWaitArrivalASNameSetForCheckPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | out |  |

### QueryTravelerIsAfterTurningAround

Query; reads its owner (an actor: `"player"`). `game.query.TravelerIsAfterTurningAround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryTravelerIsArrivedRestArea

Query. `game.query.TravelerIsArrivedRestArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsArrived` | bool | out |  |

### QueryTravelerIsInHurry

Query. `game.query.TravelerIsInHurry(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInHurry` | bool | out |  |

### QueryTravelerIsRidingHorseRunningAway

Query; reads its owner (an actor: `"player"`). `game.query.TravelerIsRidingHorseRunningAway(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryTravelerIsTurnedActorInRestArea

Query. `game.query.TravelerIsTurnedActorInRestArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryTravelerMovingBetweenCheckPoint

Query. `game.query.TravelerMovingBetweenCheckPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardCheckPointName` | string | in |  |
| `BackCheckPointName` | string | in |  |
| `Bool` | bool | out |  |

### QueryTravelerPrevCheckPoint

Query. `game.query.TravelerPrevCheckPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckPointName` | string | in |  |
| `Bool` | bool | out |  |

### QueryTravelerShouldMoveToRestArea

Query. `game.query.TravelerShouldMoveToRestArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryTryGetDirMovePos

Query. `game.query.TryGetDirMovePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dir` | vec3 | in |  |
| `DistMin` | float | in |  |
| `DistMax` | float | in |  |
| `MovePos` | vec3 | out |  |
| `IsGetMovePos` | bool | out |  |

### QueryTryGetRandomMovePos

Query. `game.query.TryGetRandomMovePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistMin` | float | in |  |
| `DistMax` | float | in |  |
| `MovePos` | vec3 | out |  |
| `IsGetMovePos` | bool | out |  |

### QueryTulinAirOrGroundCheck

Query; reads its owner (an actor: `"player"`). `game.query.TulinAirOrGroundCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryTulinSageSkillRequest

Query. `game.query.TulinSageSkillRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryTulinUpDownAsName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpAsName` | string | in |  |
| `DownAsName` | string | in |  |
| `WaitAsName` | string | in |  |
| `UpDownMove` | vec3 | in |  |
| `Frame` | float | in |  |
| `StopThreshold` | float | in |  |
| `String` | string | out |  |
| `IsAsChangeTiming` | bool | out |  |

### QueryTurnToTargetEndPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | int | in |  |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `WorldPos` | vec3 | in |  |
| `PosOffset` | vec3 | in |  |
| `Direction` | float | in |  |
| `IsConfront` | bool | in | `1` |
| `OffsetBase` | int | in |  |
| `TargetPos` | vec3 | out |  |
| `FaceTargetPos` | vec3 | out |  |
| `TargetActor` | ptr | out |  |
| `IsSuccess` | bool | out |  |

### TriggerBlackBoardSetBoolFalse

Trigger. `game.trigger.BlackBoardSetBoolFalse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |

### TriggerBlackBoardSetBoolTrue

Trigger. `game.trigger.BlackBoardSetBoolTrue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |

### TriggerBlackboardSetToBase

Trigger. `game.trigger.BlackboardSetToBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |

### TriggerChallengeSetStep

Trigger. `game.trigger.ChallengeSetStep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |

### TriggerChallengeSetStepNoEventPause

Trigger. `game.trigger.ChallengeSetStepNoEventPause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `NoEventPause` | bool | fixed |  |

### TriggerGameDataAddInt

Trigger. `game.trigger.GameDataAddInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GameDataNameInt` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `AddValue` | int | in | `1` |

### TriggerGameDataSetBoolFalse

Trigger. `game.trigger.GameDataSetBoolFalse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GameDataNameBool` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |

### TriggerGameDataSetBoolTrue

Trigger. `game.trigger.GameDataSetBoolTrue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GameDataNameBool` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |

### TriggerGameDataSetBoolTrueWithRelocate

Trigger. `game.trigger.GameDataSetBoolTrueWithRelocate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GameDataNameBool` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `Position` | vec3 | in |  |
| `Height` | float | in |  |
| `Radius` | float | in |  |
| `ForceDelete` | bool | in | `0` |
| `Blank` | int | in | `0` |

### TriggerGameDataSetIntSum

Trigger. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GameDataNameInt` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `SetValue` | ?0xa498c0 | ? |  |

### TriggerGeneralCreateRandomF32

Trigger. `game.trigger.GeneralCreateRandomF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `F32` | float | out |  |

### TriggerGeneralRequestBattleBgmOutro

Trigger. `game.trigger.GeneralRequestBattleBgmOutro(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `OutroType` | int | in |  |

### TriggerGeneralSetBgmLocalPropertyS32

Trigger. `game.trigger.GeneralSetBgmLocalPropertyS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `BgmName` | string | in |  |
| `PropertyName` | string | in |  |
| `Value` | int | in | `0` |

### TriggerGeneralSetBgmPropertyS32

Trigger. `game.trigger.GeneralSetBgmPropertyS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `PropertyName` | string | in |  |
| `Value` | int | in | `0` |

### TriggerGeneralStartReadRiddle

Trigger. `game.trigger.GeneralStartReadRiddle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |

### TriggerGetPlayBaseBreakEventIntervalFrame

Trigger. `game.trigger.GetPlayBaseBreakEventIntervalFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `DictKey` | string | in |  |
| `IntervalFrame` | float | out |  |

### TriggerRequestAutoSave

Trigger. `game.trigger.RequestAutoSave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |

### TriggerRequestHintVoice

Trigger. `game.trigger.RequestHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `MessageID` | string | in |  |

### TriggerRequestOpenInstantTips

Trigger. `game.trigger.RequestOpenInstantTips(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `InstantTipsType` | int | in |  |

### TriggerRequestSetLocationalLightParam

Trigger. `game.trigger.RequestSetLocationalLightParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `LocationalLightName` | string | in |  |
| `Color` | vec3 | in |  |
| `Intensity` | float | in |  |

### TriggerResetGraphics

Trigger. `game.trigger.ResetGraphics(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `ResetSkyOcclsuion` | bool | in | `0` |
| `ResetEnvMap` | bool | in | `0` |

### TriggerSoundForceSpotBgmIndoorVolume

Trigger. `game.trigger.SoundForceSpotBgmIndoorVolume(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `Bool` | bool | in | `0` |

### TriggerSoundSetBgmEndReverb

Trigger. `game.trigger.SoundSetBgmEndReverb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `BgmName` | string | in |  |

### TriggerWmOverwriteWeatherForecast

Trigger. `game.trigger.WmOverwriteWeatherForecast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `WeatherType` | int | in |  |
| `Duration` | int | in |  |
