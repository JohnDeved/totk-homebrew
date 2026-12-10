<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-F

96 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteF32BBCalcBase

Execute. `game.execute.F32BBCalcBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBName` | string | fixed |  |
| `BBType` | int | fixed |  |

### ExecuteFallFloorMonumentMove

Execute. refused: it has member objects its constructor makes.

### ExecuteFallFloorMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUpExternal` | bool | in | `0` |
| `BootUpExternalStartFall` | bool | in | `0` |
| `IsOn` | bool | out |  |

### ExecuteFallFloorStabilize

Execute. `game.execute.FallFloorStabilize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### ExecuteFallenBoxControl

Execute. `game.execute.FallenBoxControl(params?, owner?)`.

### ExecuteFastWheelModelControl

Execute. `game.execute.FastWheelModelControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WheelBoneName` | string | fixed |  |
| `IsUseSuspension` | bool | fixed |  |
| `WheelEntityAlias` | int | in |  |

### ExecuteFastWheelModelControlAttached

Execute. `game.execute.FastWheelModelControlAttached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WheelBoneName` | string | fixed |  |

### ExecuteFastWheelMotion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |

### ExecuteFastWheelMotionControl

Execute. `game.execute.FastWheelMotionControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseORParam` | bool | fixed |  |
| `IsActive` | bool | in | `0` |
| `TargetLinearVelocity` | float | in |  |
| `MotorForceMax` | float | in |  |
| `MotorForceMaxSlip` | float | in |  |
| `WheelRadius` | float | in |  |
| `WheelEntityAlias` | int | in |  |
| `RotateSpeed` | float | out |  |
| `SteeringSpeed` | float | out |  |

### ExecuteFastWheelSoundControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleErrorGravity` | float | fixed |  |
| `IsEnableJudgeForward` | bool | fixed |  |
| `AngleErrorForward` | float | fixed |  |
| `IsEnableJudgeUp` | bool | fixed |  |
| `AngleErrorUp` | float | fixed |  |
| `IsOn` | bool | in | `0` |
| `RotateSpeed` | float | in |  |
| `SteeringSpeed` | float | in |  |

### ExecuteFigureCreateActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLaunchEvent` | bool | out |  |

### ExecuteFireBossBattleRoomDoorMotionTypeControl

Execute. `game.execute.FireBossBattleRoomDoorMotionTypeControl(params?, owner?)`.

### ExecuteFishActionSeq

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteFishBSAUtility

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThresholdToUpdatePosition` | float | fixed |  |
| `IsFishFromLinkHouse` | bool | fixed |  |
| `ASSpeed` | float | out |  |

### ExecuteFishGetHalfScaleYFromMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HalfScaleY` | float | out |  |

### ExecuteFishInterruptDeathAction

Execute. `game.execute.FishInterruptDeathAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaterEffectSpeedRate` | float | fixed |  |
| `InWaterDepth` | float | fixed |  |
| `ReduceInWaterLinearVelRate` | float | fixed |  |
| `ReduceOnGroundLinearVelRate` | float | fixed |  |
| `ReduceAngulerVelRate` | float | fixed |  |
| `DeathFloatDepth` | float | fixed |  |
| `FloatRadius` | float | fixed |  |
| `FloatCycleTime` | float | fixed |  |
| `ChangeDepthSpeed` | float | fixed |  |

### ExecuteFishInterruptFallAction

Execute; reads its owner (an actor: `"player"`). `game.execute.FishInterruptFallAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableWaterDepth` | float | fixed |  |
| `FallResponseTime` | float | fixed |  |

### ExecuteFishInterruptFrozenAndCombustAction

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocityReduceRatio` | float | fixed |  |
| `AngularVelocityReduceRatio` | float | fixed |  |

### ExecuteFishInterruptStruggleAction

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxSlideAng` | float | fixed |  |
| `RotSpeed` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `UpdateFrameNormal` | float | fixed |  |
| `UpdateFrameCountAfterNoMove` | float | fixed |  |
| `UpdateTargetUpDirMinAngle` | float | fixed |  |
| `UpdateTargetUpDirRatio` | float | fixed |  |

### ExecuteFishIsHitLightChemical

Execute; reads its owner (an actor: `"player"`). `game.execute.FishIsHitLightChemical(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InterruptedActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |

### ExecuteFishJumpAction

Execute; reads its owner (an actor: `"player"`). `game.execute.FishJumpAction(params?, owner?)`.

### ExecuteFishNoInterruptActionSeq

Execute; reads its owner (an actor: `"player"`). `game.execute.FishNoInterruptActionSeq(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeStateFrame` | float | fixed |  |
| `DepthInWater` | float | fixed |  |
| `DepthReturnInWater` | float | fixed |  |
| `SinkRateInWater` | float | fixed |  |
| `SinkRateIReturnInWater` | float | fixed |  |

### ExecuteFishSwimAction

Execute; reads its owner (an actor: `"player"`). `game.execute.FishSwimAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceUseFrontDir` | bool | fixed |  |
| `IsForceAgainsStream` | bool | fixed |  |
| `IsAllowPitchRotation` | bool | fixed |  |
| `FinRadius` | float | fixed |  |
| `AllowMoveWaterDepth` | float | fixed |  |
| `ForceTurnLimitSpeed` | float | fixed |  |
| `AngleSpeed` | float | fixed |  |
| `TargetSpeed` | float | fixed |  |
| `SpeedAddRate` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetDir` | vec3 | in |  |

### ExecuteFishUpdateRotateFrontDir

Execute. `game.execute.FishUpdateRotateFrontDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAllowPitchRotation` | bool | in | `0` |
| `FrontDir` | vec3 | in |  |

### ExecuteFishWaitAction

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceAgainsStream` | bool | fixed |  |
| `ForceTurnLimitSpeed` | float | fixed |  |
| `AngReduceRatio` | float | fixed |  |
| `LinearVelReduceRatio` | float | fixed |  |
| `WaitTime` | float | fixed |  |
| `WaitTimeRand` | float | fixed |  |
| `ChaceFrontRate` | float | fixed |  |
| `ChaceAngSpeedMax` | float | fixed |  |

### ExecuteFittingModelToSlopeSetDisableTemp

Execute. `game.execute.FittingModelToSlopeSetDisableTemp(params?, owner?)`.

### ExecuteFittingModelToSlopeSetEnableTemp

Execute. `game.execute.FittingModelToSlopeSetEnableTemp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DisableLerp` | bool | in | `0` |

### ExecuteFittingModelToSlopeSetLerpRatioTemp

Execute. `game.execute.FittingModelToSlopeSetLerpRatioTemp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OverwriteLerpRatio` | float | in |  |

### ExecuteFlameThrowerDynamicCuttingControl

Execute. `game.execute.FlameThrowerDynamicCuttingControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWorking` | bool | in | `0` |

### ExecuteFlashLightAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWorking` | bool | in | `0` |

### ExecuteFloatingStoneControl

Execute. `game.execute.FloatingStoneControl(params?, owner?)`.

### ExecuteFloatingStoneMotion

Execute. `game.execute.FloatingStoneMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChangeState` | bool | in | `0` |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |

### ExecuteFloatingWater

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VelocityReduceRate` | float | fixed |  |
| `VelocityStable` | float | fixed |  |
| `StickFinishDistance` | float | fixed |  |
| `StickStartSpeed` | float | fixed |  |
| `StickEndSpeed` | float | fixed |  |
| `BounceEnableDistance` | float | fixed |  |
| `BounceEnableSpeed` | float | fixed |  |
| `BounceEnableFrame` | int | fixed |  |
| `BounceMaxVelocity` | float | fixed |  |
| `IsOnEmission` | bool | out |  |
| `LeftLife` | float | out |  |

### ExecuteFloatingWaterControlNormalVelocity

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VelocityReduceRate` | float | fixed |  |
| `VelocityStable` | float | fixed |  |
| `StickFinishDistance` | float | fixed |  |
| `StickStartSpeed` | float | fixed |  |
| `StickEndSpeed` | float | fixed |  |
| `NeedBounce` | bool | in | `0` |
| `BounceVelocity` | vec3 | in |  |

### ExecuteFloatingWaterFollowMainRigidBody

Execute. `game.execute.FloatingWaterFollowMainRigidBody(params?, owner?)`.

### ExecuteFloorMagnet

Execute. `game.execute.FloorMagnet(params?, owner?)`.

### ExecuteFollowModelBindTargetWarp

Execute. `game.execute.FollowModelBindTargetWarp(params?, owner?)`.

### ExecuteForceUpdateGeneralCounterInLOD

Execute. `game.execute.ForceUpdateGeneralCounterInLOD(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | in |  |

### ExecuteForceUpdateTerritoryPos

Execute. `game.execute.ForceUpdateTerritoryPos(params?, owner?)`.

### ExecuteForestGiantControllPullOutTreeLOD

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteForestGiantDACActorGameModelControllerSetParent

Execute. `game.execute.ForestGiantDACActorGameModelControllerSetParent(params?, owner?)`.

### ExecuteForestGiantDubleGroundPunchSetHandIK

Execute. `game.execute.ForestGiantDubleGroundPunchSetHandIK(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AimPosIndex` | int | in | `-1` |
| `IsControlRightHandIK` | bool | in | `0` |
| `IsControlLeftHandIK` | bool | in | `0` |

### ExecuteForestGiantEquipTreeWithLeaveToTrunk

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteForestGiantHornAttackControlHandIK

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTriggerControlRightHandIK` | bool | in | `0` |
| `IsControlRightHandIK` | bool | in | `0` |
| `IsTriggerControlLeftHandIK` | bool | in | `0` |
| `IsControlLeftHandIK` | bool | in | `0` |

### ExecuteForestGiantRagdollAnimationRatio

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |

### ExecuteForestGiantRequestChangeSilhouetteModeEquipTreeWeapon

Execute. refused: it has member objects its constructor makes.

### ExecuteForestGiantSetAdjusdtArmPullOutTree

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPickUp` | bool | fixed |  |
| `TreePos` | vec3 | in |  |
| `TreeRot` | ptr | in |  |
| `AnimGrabPos` | vec3 | in |  |
| `ControlHandIK` | bool | in | `0` |
| `TreeActorLink` | ptr | in |  |

### ExecuteFreezeBoardScalingControl

Execute. `game.execute.FreezeBoardScalingControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftScale` | float | fixed |  |
| `CurrentScale` | float | out |  |

### ExecuteFrogSwimBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | fixed |  |
| `RotSpeed` | float | fixed |  |
| `FinRadius` | float | fixed |  |
| `FinRotate` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteFruitCreatorTreant

Execute. `game.execute.FruitCreatorTreant(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagName` | string | in |  |
| `IsCreatorTreant` | bool | out |  |

### ExecuteFruitTreeControl

Execute. refused: it has member objects its constructor makes.

### OneShotFallTarBulletSetParentLODDisableCounter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FallTarBulletSetParentLODDisableCounter(params?, owner?)`.

### OneShotFigureLoad

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FigureLoad(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RecordIndex` | int | in |  |

### OneShotFittingModelToSlopeChangeEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FittingModelToSlopeChangeEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `DisableLerp` | bool | in | `0` |

### OneShotFlightMoveMgrRegisterActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FlightMoveMgrRegisterActor(params?, owner?)`.

### OneShotFlightMoveMgrRequestPathExtinction

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FlightMoveMgrRequestPathExtinction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PathType` | int | in |  |

### OneShotFlightMoveMgrRequestPathGeneration

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FlightMoveMgrRequestPathGeneration(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeed` | float | fixed |  |
| `RollAngleSpeed` | float | fixed |  |
| `PitchAngleSpeed` | float | fixed |  |
| `MinHeightFromTerrain` | float | fixed |  |
| `TargetPositionType` | int | fixed |  |
| `PathType` | int | fixed |  |
| `ActorType` | int | fixed |  |
| `TargetSlot` | int | fixed |  |
| `RollMaxAngle` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetDir` | vec3 | in |  |
| `StartPos` | vec3 | in |  |
| `StartDir` | vec3 | in |  |

### OneShotFlintSpark

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FlintSpark(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootPos` | vec3 | in |  |
| `Radius` | float | in |  |
| `Life` | float | in |  |

### OneShotForceOutLocationUIIfNecessary

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForceOutLocationUIIfNecessary(params?, owner?)`.

### OneShotForceResetTerrorAISchedule

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForceResetTerrorAISchedule(params?, owner?)`.

### OneShotForceUpdateSkyOcclusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForceUpdateSkyOcclusion(params?, owner?)`.

### OneShotForestGiantChangePartialEquipWeapon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForestGiantChangePartialEquipWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableRightHand` | bool | in | `0` |
| `EnableLeftHand` | bool | in | `0` |

### OneShotForestGiantChangePartialGuardWeakPoint

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForestGiantChangePartialGuardWeakPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `EquipWeapon` | int | in |  |

### OneShotForestGiantOverwriteBrainVerbAttribute

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ForestGiantOverwriteBrainVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in | `None` |
| `BrainVerbAttribute` | int | in |  |
| `IsEnable` | bool | in | `0` |

### OneshotFishHomePosInitialize

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.FishHomePosInitialize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomePos` | vec3 | out |  |

### QueryF32InRange

Query. `game.query.F32InRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `A` | float | in |  |
| `B` | float | in |  |
| `Input` | float | in |  |
| `Bool` | bool | out |  |

### QueryF32OutputBoundValue

Query. `game.query.F32OutputBoundValue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoundValue` | float | fixed |  |
| `Output` | float | out |  |

### QueryFigureTotalOfThreeSides

Query. `game.query.FigureTotalOfThreeSides(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `TotalOfThreeSides` | float | out |  |

### QueryFindActorPositionByName

Query. `game.query.FindActorPositionByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `WarpTargetKind` | int | in |  |
| `Position` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryFindDragonWarpDestinationAnchor

Query. `game.query.FindDragonWarpDestinationAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExists` | bool | out |  |

### QueryFindGoronRideOffPos

Query. `game.query.FindGoronRideOffPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ret` | bool | out |  |
| `RideOffPos` | vec3 | out |  |

### QueryFindNearestTraversableFace

Query. `game.query.FindNearestTraversableFace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchTargetPos` | vec3 | in |  |
| `SearchRadius` | float | in |  |
| `IsFound` | bool | out |  |
| `Point` | vec3 | out |  |

### QueryFindPosOnRailToTeleportBeyondNpc

Query. `game.query.FindPosOnRailToTeleportBeyondNpc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailStartPos` | vec3 | in |  |
| `RailEndPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryFishMoveToTargetAdjustedCollisionFeedbackDir

Query. `game.query.FishMoveToTargetAdjustedCollisionFeedbackDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseMoveAwayFromPos` | bool | in | `0` |
| `IgnoreYComponentThreshold` | float | in |  |
| `RemainDistScale` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `MoveAwayFromPos` | vec3 | in |  |
| `IsNotAdjust` | bool | out |  |
| `AdjustTargetPos` | vec3 | out |  |

### QueryFishWanderMoveTargetPos

Query. `game.query.FishWanderMoveTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInit` | bool | fixed |  |
| `IsReverse` | bool | fixed |  |
| `Speed` | float | fixed |  |
| `RadiusX` | float | fixed |  |
| `RadiusZ` | float | fixed |  |
| `MinRandRadiusRate` | float | fixed |  |
| `MaxRandRadiusRate` | float | fixed |  |
| `AddAngleRateX` | float | fixed |  |
| `AddAngleRateZ` | float | fixed |  |
| `CenterPos` | vec3 | fixed |  |
| `ActFrontDir` | vec3 | in |  |
| `RandAngle` | float | in |  |
| `NowTargetAngleX` | float | in |  |
| `NowTargetAngleZ` | float | in |  |
| `CalcTargetAngleX` | float | out |  |
| `CalcTargetAngleZ` | float | out |  |
| `TargetPos` | vec3 | out |  |

### QueryFlightMoveMgrGetPath

Query. `game.query.FlightMoveMgrGetPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PathType` | int | fixed |  |
| `NodeIndex` | int | in | `0` |
| `Position` | vec3 | out |  |
| `IsCalc` | bool | out |  |
| `IsEnableAccess` | bool | out |  |
| `NodeNum` | int | out |  |
| `IsFailed` | bool | out |  |

### QueryFloatingWaterGetBounceVelocityFromGround

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerSetName` | string | fixed |  |
| `RigidBodySensorName` | string | fixed |  |
| `BounceEnableDistance` | float | fixed |  |
| `BounceEnableSpeed` | float | fixed |  |
| `BounceEnableFrame` | int | fixed |  |
| `BounceMaxVelocity` | float | in |  |
| `CurrentLinearVelocity` | vec3 | in |  |
| `LinearVelocity` | vec3 | out |  |
| `IsHit` | bool | out |  |

### QueryFloatingWaterIsHitTar

Query. `game.query.FloatingWaterIsHitTar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryFollowTargetDrowned

Query. `game.query.FollowTargetDrowned(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryFollowTargetFellIntoAbyss

Query. `game.query.FollowTargetFellIntoAbyss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryFollowTargetGuiltyActionCeilingClipper

Query. `game.query.FollowTargetGuiltyActionCeilingClipper(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryForbidTulinSageSkill

Query. `game.query.ForbidTulinSageSkill(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSubstanceBody` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryForestGiantCalcNeckLaceDropMtx

Query. `game.query.ForestGiantCalcNeckLaceDropMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneIndex` | int | in | `0` |
| `DropMtx` | ptr | out |  |

### QueryForestGiantCalcShootableOffset

Query. `game.query.ForestGiantCalcShootableOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `OffsetPos` | vec3 | out |  |
| `OffsetMtx` | ptr | out |  |

### QueryForestGiantDACIsCreatedDataActors

Query. `game.query.ForestGiantDACIsCreatedDataActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryForestGiantIsContactHeadWhenSleep

Query. `game.query.ForestGiantIsContactHeadWhenSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `IsContact` | bool | out |  |

### QueryForestGiantIsDropDamagedNecklaceActor

Query. `game.query.ForestGiantIsDropDamagedNecklaceActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryForestGiantIsPerceptionDataPullOutTreeWeapon

Query. `game.query.ForestGiantIsPerceptionDataPullOutTreeWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryForestGiantSeniorCalcDubleGroundPunchViewPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AimPosIndex` | int | in | `-1` |
| `ViewPos` | vec3 | out |  |

### QueryFormatStringFromConstU32

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U32` | ptr | in |  |
| `Formatter` | string | in | `%u` |
| `String` | string | out |  |

### QueryFormatStringFromConstU64

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U64` | ptr | in |  |
| `Formatter` | string | in | `%lu` |
| `String` | string | out |  |

### QueryFormatStringFromFloat

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `Formatter` | string | in | `%f` |
| `String` | string | out |  |

### QueryFormatStringFromInt

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |
| `Formatter` | string | in | `%d` |
| `String` | string | out |  |

### QueryFrogSwitchInWaterState

Query. `game.query.FrogSwitchInWaterState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInWaterPrevFrame` | bool | in | `0` |
| `IsInWater` | bool | out |  |

### QueryFrogUpdateTargetPosInRotateAction

Query. `game.query.FrogUpdateTargetPosInRotateAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveDist` | float | in |  |
| `TerritoryRadius` | float | in |  |
| `TerritoryRadiusRand` | float | in |  |
| `RotRand` | float | in |  |
| `TargetPos` | vec3 | out |  |

### QueryFrogUpdateTargetPosInUnderWater

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetMoveCount` | int | in | `0` |
| `CurrentMoveCount` | int | in | `0` |
| `DirAngleRand` | float | in |  |
| `TargetPos` | vec3 | out |  |
