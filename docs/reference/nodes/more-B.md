<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-B

76 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteBBCalcBase

Execute. `game.execute.BBCalcBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBName` | string | fixed |  |
| `BBType` | int | fixed |  |

### ExecuteBackseatKorokLight

Execute. `game.execute.BackseatKorokLight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlacementType` | int | in |  |
| `AppearDist` | float | in |  |
| `WaitFlyASName` | string | in |  |
| `AppearFlyASName` | string | in |  |
| `DisappearFlyASName` | string | in |  |
| `WaitGroundASName` | string | in |  |
| `AppearGroundASName` | string | in |  |
| `DisappearGroundASName` | string | in |  |

### ExecuteBalloonEnvelopeBaseForOunce

Execute. `game.execute.BalloonEnvelopeBaseForOunce(params?, owner?)`.

### ExecuteBalloonEnvelopeControl

Execute. `game.execute.BalloonEnvelopeControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MassEstimateLerpRatio` | float | fixed |  |
| `TargetVelocityMps` | float | in |  |
| `TargetVelocityMpsDeltaLimitIncrease` | float | in |  |
| `TargetVelocityMpsDeltaLimitDecrease` | float | in |  |
| `HeightMaxBegin` | float | in |  |
| `HeightMaxEnd` | float | in |  |
| `MassMax` | float | in |  |

### ExecuteBalloonEnvelopeMotionControl

Execute. `game.execute.BalloonEnvelopeMotionControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RaiseIntensityLevel1Threshold` | float | fixed |  |
| `RaiseIntensityLevel2Threshold` | float | fixed |  |
| `RaiseIntensityLevel3Threshold` | float | fixed |  |
| `DecreaseAccelBottomHeight` | float | fixed |  |
| `NoAccelHeight` | float | fixed |  |
| `Level0RaiseAccelRate` | float | fixed |  |
| `Level1RaiseAccelRate` | float | fixed |  |
| `Level2RaiseAccelRate` | float | fixed |  |
| `Level3RaiseAccelRate` | float | fixed |  |
| `Level0TargetRaiseVelocityRate` | float | fixed |  |
| `Level1TargetRaiseVelocityRate` | float | fixed |  |
| `Level2TargetRaiseVelocityRate` | float | fixed |  |
| `Level3TargetRaiseVelocityRate` | float | fixed |  |
| `RaiseIntensity` | float | in |  |
| `RaiseRatioChaseRatioUp` | float | in |  |
| `RaiseRatioChaseRatioDown` | float | in |  |
| `RiseAccel` | float | in |  |
| `RaiseVelocityMax` | float | in |  |
| `RaiseVelocityMin` | float | in |  |
| `LowerVelocityMax` | float | in |  |
| `LowerVelocityMin` | float | in |  |
| `HorizontalResistance` | float | in |  |
| `IsRaising` | bool | out |  |
| `RaiseIntensityLevel` | int | out |  |

### ExecuteBalloonEnvelopeMotionControl2

Execute; reads its owner (an actor: `"player"`). `game.execute.BalloonEnvelopeMotionControl2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinSmallIntensityRaiseVelocity` | float | fixed |  |
| `MaxSmallIntensityRaiseVelocity` | float | fixed |  |
| `MinNormalIntensityRaiseVelocity` | float | fixed |  |
| `MaxNormalIntensityRaiseVelocity` | float | fixed |  |
| `MinBoostIntensityRaiseVelocity` | float | fixed |  |
| `MaxBoostIntensityRaiseVelocity` | float | fixed |  |
| `RaiseMass` | float | fixed |  |
| `RaiseInertiaScale` | float | fixed |  |
| `SmallHeatMinIntensity` | float | fixed |  |
| `SmallHeatMaxIntensity` | float | fixed |  |
| `NormalHeatMinIntensity` | float | fixed |  |
| `NormalHeatMaxIntensity` | float | fixed |  |
| `BoostHeatMinIntensity` | float | fixed |  |
| `SmallHeatSigmoidCoeff` | float | fixed |  |
| `NormalHeatSigmoidCoeff` | float | fixed |  |
| `BoostHeatSigmoidCoeff` | float | fixed |  |
| `HeatNumSmall` | int | in | `0` |
| `HeatNumNormal` | int | in | `0` |
| `HeatNumStrongBoost` | int | in | `0` |
| `IsRaising` | bool | out |  |
| `RaiseIntensity` | float | out |  |

### ExecuteBalloonManageLifeAndChildRope

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BalloonLifeTime` | float | fixed |  |
| `MassScale` | float | fixed |  |
| `RopeMassScale` | float | fixed |  |
| `MaxImpulseMass` | float | fixed |  |
| `DebugDraw` | bool | fixed |  |
| `IsConnectRope` | bool | in | `0` |
| `IsBindObject` | bool | in | `0` |
| `ForceScale` | float | in |  |
| `RemainingLifeSec` | float | out |  |

### ExecuteBalloonSwellSound

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFloating` | bool | in | `0` |
| `SwellRate` | float | in |  |
| `IsOverwriteSwellRate` | bool | in | `0` |

### ExecuteBarrelBombAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReqDetonatePos` | bool | in | `0` |
| `DetonatePos` | vec3 | in |  |

### ExecuteBasedOnLookAtCamera

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorLink` | ptr | in |  |
| `LookAtActorBone` | string | in |  |
| `LookAtActorBoneApplyY` | bool | in | `0` |
| `LookAtOffset` | vec3 | in |  |
| `IdealDistance` | float | in |  |
| `ToleranceDistance` | float | in |  |
| `LookAtVectorXZ` | int | in |  |
| `ToleranceXZAngle` | float | in |  |
| `LookAtVectorY` | int | in |  |
| `ToleranceYUpwardAngle` | float | in |  |
| `ToleranceYDownwardAngle` | float | in |  |
| `MoveTime` | int | in | `0` |
| `StartAccelerateRate` | float | in |  |
| `EndRecelerateRate` | float | in |  |
| `IsLinearMove` | bool | in | `0` |

### ExecuteBasketBallBasket

Execute. `game.execute.BasketBallBasket(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayable` | bool | in | `0` |

### ExecuteBasketBallControl

Execute. refused: it has member objects its constructor makes.

### ExecuteBasketBallWindmillWheel

Execute. `game.execute.BasketBallWindmillWheel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LaunchNum` | int | in | `0` |

### ExecuteBatteryUpdateAS

Execute; reads its owner (an actor: `"player"`). `game.execute.BatteryUpdateAS(params?, owner?)`.

### ExecuteBeamDevice

Execute. `game.execute.BeamDevice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStatic` | bool | fixed |  |
| `IsIR` | bool | fixed |  |
| `IsEnableFire` | bool | in | `0` |
| `IsOn` | bool | in | `0` |
| `HitPlayer` | bool | out |  |

### ExecuteBeeDamageReaction

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |
| `IsTargetAlive` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `TimeToAction` | float | in |  |
| `AddYSpeed` | float | in |  |

### ExecuteBeeHomeAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteBeeHomeShootBeeControl

Execute. `game.execute.BeeHomeShootBeeControl(params?, owner?)`.

### ExecuteBeeSwarmAttack

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorizontalFinRadius` | float | fixed |  |
| `AttackHorizontalFinRadius` | float | fixed |  |
| `VerticalFinRadius` | float | fixed |  |
| `AttackVerticalFinRadius` | float | fixed |  |
| `TargetXZSpeed` | float | fixed |  |
| `AttackTargetXZSpeed` | float | fixed |  |
| `TargetRiseSpeed` | float | fixed |  |
| `TargetDownSpeed` | float | fixed |  |
| `TargetRotSpeed` | float | fixed |  |
| `WallHitTimeOver` | float | fixed |  |
| `AttackTargetPos` | vec3 | in |  |

### ExecuteBehaviorCutGrass

Execute. `game.execute.BehaviorCutGrass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CutRange` | float | in |  |
| `Intensity` | float | in |  |

### ExecuteBirdFleeModule

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetUpperAngle` | float | fixed |  |
| `StartReduceHeight` | float | fixed |  |
| `IsPlayTakeOffAS` | bool | fixed |  |
| `RotSpd` | float | fixed |  |
| `FinRotate` | float | fixed |  |
| `IsFollowGround` | bool | fixed |  |
| `PosReduceRatio` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `RotMinSpeedRatio` | float | fixed |  |

### ExecuteBokoblinBossSetupOrders

Execute. `game.execute.BokoblinBossSetupOrders(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `BossOrderType` | int | in |  |
| `IsNarrow` | bool | in | `0` |

### ExecuteBokoblinUtilitySimultaneous

Execute. `game.execute.BokoblinUtilitySimultaneous(params?, owner?)`.

### ExecuteBoneEnemyCommonCalcSpeedFromRagdoll

Execute. `game.execute.BoneEnemyCommonCalcSpeedFromRagdoll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PosBaseRigidBodyIdx` | int | in | `0` |

### ExecuteBoneEnemyCommonRagdollAnimationRatio

Execute. `game.execute.BoneEnemyCommonRagdollAnimationRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetZero` | bool | fixed |  |
| `SetOne` | bool | fixed |  |
| `ZeroToOne` | bool | fixed |  |
| `CurFrame` | float | in |  |
| `MaxFrame` | float | in |  |

### ExecuteBoneEnemyCommonUpdateCCGravityScale

Execute. `game.execute.BoneEnemyCommonUpdateCCGravityScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StepRateScale` | float | fixed |  |

### ExecuteBoneEnemyCommonUpdateRagdollRigidBodyParam

Execute. `game.execute.BoneEnemyCommonUpdateRagdollRigidBodyParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetAngulerVelocityUniteState` | bool | fixed |  |
| `SetLenearVel` | bool | in | `0` |
| `PosBaseRigidBodyIdx` | int | in | `0` |

### ExecuteBoneEnemyCommonragdollSetBodyReactionFactor

Execute. `game.execute.BoneEnemyCommonragdollSetBodyReactionFactor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetZero` | bool | fixed |  |
| `SetMinusOne` | bool | fixed |  |
| `SetOne` | bool | fixed |  |
| `RigidToResource` | bool | fixed |  |
| `ResourceToRigid` | bool | fixed |  |
| `ResourceToAnime` | bool | fixed |  |
| `SetAll` | bool | fixed |  |
| `IsStalPreUnite` | bool | fixed |  |
| `IsSlowPreUnite` | bool | fixed |  |
| `ControlRagdollRigidBodyName` | string | in |  |
| `CurFrame` | float | in |  |
| `MaxFrame` | float | in |  |

### ExecuteBoneHeadEnemyReduceVelocity

Execute. `game.execute.BoneHeadEnemyReduceVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocityReduceRatio` | float | in |  |
| `AngularVelocityReduceRatio` | float | in |  |

### ExecuteBossLifeGaugeRecoverFirstStepForTransformDemo

Execute. `game.execute.BossLifeGaugeRecoverFirstStepForTransformDemo(params?, owner?)`.

### ExecuteBossLifeGaugeRecoverSecondStepForTransformDemo

Execute. `game.execute.BossLifeGaugeRecoverSecondStepForTransformDemo(params?, owner?)`.

### ExecuteBossRequestSetBossBattleSavePos

Execute. `game.execute.BossRequestSetBossBattleSavePos(params?, owner?)`.

### ExecuteBossUpdateFollowOrders

Execute. `game.execute.BossUpdateFollowOrders(params?, owner?)`.

### OnShotBokoblinBasketItemDropAll

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotBalloonMessageRequestClose

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotBasketBallDeleteBalls

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BasketBallDeleteBalls(params?, owner?)`.

### OneShotBatteryRequestIncreaseAnm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BatteryRequestIncreaseAnm(params?, owner?)`.

### OneShotBatteryRequestIncreaseStAnm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BatteryRequestIncreaseStAnm(params?, owner?)`.

### OneShotBatterySetUpIncrease

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BatterySetUpIncrease(params?, owner?)`.

### OneShotBecomePreActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BecomePreActor(params?, owner?)`.

### OneShotBeeSubActorInitializePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BeeSubActorInitializePos(params?, owner?)`.

### OneShotBeforehandLoadEventRequestRegister

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BeforehandLoadEventRequestRegister(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |

### OneShotBindModelScene

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BindModelScene(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ModelScene` | int | in |  |

### OneShotBloomLightBall

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BloomLightBall(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestPos` | vec3 | in |  |

### OneShotBoneEnemyArmCommonRegistDropAndLimitterCountMgr

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyArmCommonRegistDropAndLimitterCountMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRegist` | bool | fixed |  |

### OneShotBoneEnemyCommonSetBoneConstraintsEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyCommonSetBoneConstraintsEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WithVer` | bool | fixed |  |
| `SetZeroVel` | bool | fixed |  |
| `Enable` | bool | in | `1` |
| `WithoutRigidBodyName` | string | in |  |

### OneShotBoneEnemyCommonSetCctRigidBodyContactLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyCommonSetCctRigidBodyContactLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | in | `0` |
| `IsIgnoreObject` | bool | in | `0` |

### OneShotBoneEnemyCommonSetChemicalRigidBodyInvincible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyCommonSetChemicalRigidBodyInvincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInvincible` | bool | in | `0` |

### OneShotBoneEnemyCommonSetPartsForceNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyCommonSetPartsForceNoHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | fixed |  |
| `ControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |

### OneShotBoneEnemyCommonSetRagdollRigidBodyContactLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyCommonSetRagdollRigidBodyContactLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | in | `0` |
| `IsRagdollSetting` | bool | in | `0` |

### OneShotBoneEnemyConnectActorHolderFromTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyConnectActorHolderFromTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `TargetInfo` | ptr | in |  |

### OneShotBoneEnemyHeadCommonForceDispLifeGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyHeadCommonForceDispLifeGauge(params?, owner?)`.

### OneShotBoneEnemyHeadCommonSetEntityRigidBodyContactLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BoneEnemyHeadCommonSetEntityRigidBodyContactLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | in | `0` |

### OneShotBossEventCallbackRegist

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotBossHealRitoWeakPointCover

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BossHealRitoWeakPointCover(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |

### OneShotBrainPerceptionEmitterSetEnableOrDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BrainPerceptionEmitterSetEnableOrDisable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotBuffTemporaryDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BuffTemporaryDisable(params?, owner?)`.

### OneShotBuyWithEventFor3DShop

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneshotBecomeSpeaker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BecomeSpeaker(params?, owner?)`.

### QueryBancGetCurrentNormalizedBancName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `NormalizedBancName` | string | out |  |

### QueryBancGetCurrentSmallDungeonName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSmallDungeon` | bool | out |  |
| `SmallDungeonName` | string | out |  |

### QueryBancLoadMgrIsStable

Query. `game.query.BancLoadMgrIsStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBancStartPosByName

Query. `game.query.BancStartPosByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BancParamName` | string | in |  |
| `StartPosName` | string | in |  |
| `Position` | vec3 | in |  |
| `Rot` | vec3 | in |  |

### QueryBeeHomeReciver

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `BeeHomeStatus` | int | out |  |
| `BeeHomePos` | vec3 | out |  |
| `PerceptionID` | ptr | out |  |

### QueryBeeIsChemicalHit

Query. `game.query.BeeIsChemicalHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDieInContactWithFire` | bool | in | `0` |
| `IsChemicalHit` | bool | out |  |
| `ActionVerb` | int | out |  |

### QueryBeeIsHitGround

Query. `game.query.BeeIsHitGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDir` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryBeeIsReachableRayCheck

Query. `game.query.BeeIsReachableRayCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |

### QueryBeePerceptionCompareConditionAffiliation

Query. `game.query.BeePerceptionCompareConditionAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |
| `UserAffiliation` | int | in |  |
| `IsScrapMeleeWeapon` | bool | in | `0` |

### QueryBeeSwarmFlyMoveAnglerVel

Query. `game.query.BeeSwarmFlyMoveAnglerVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUpFront` | bool | fixed |  |
| `RotRatio` | float | fixed |  |
| `RotSpd` | float | fixed |  |
| `RadSpeed` | float | in |  |
| `TargetDir` | vec3 | in |  |
| `GrUpVel` | vec3 | in |  |
| `AnglerVel` | vec3 | out |  |

### QueryBeeSwarmFlyMoveLinerVel

Query. `game.query.BeeSwarmFlyMoveLinerVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotRatio` | float | fixed |  |
| `RotSpd` | float | fixed |  |
| `Speed` | float | fixed |  |
| `FrontDir` | vec3 | in |  |
| `TargetDir` | vec3 | in |  |
| `GrUpVel` | vec3 | in |  |
| `LinerVel` | vec3 | out |  |

### QueryBindActorIsBeingGrabbedByUltraHand

Query. `game.query.BindActorIsBeingGrabbedByUltraHand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBeingGrabbed` | bool | out |  |
| `IsModelBind` | bool | out |  |

### QueryBindActorIsEquipAttachment

Query. `game.query.BindActorIsEquipAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsModelBind` | bool | out |  |
| `IsEquipAttachment` | bool | out |  |

### QueryBoneEnemyArmCommonIsOnGround

Query. `game.query.BoneEnemyArmCommonIsOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnGround` | bool | out |  |

### QueryBoolTrigger

Query. `game.query.BoolTrigger(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | bool | in | `0` |
| `Reset` | bool | in | `0` |
| `Output` | bool | out |  |

### QueryBossRitoCheckGroundShapeCast

Query. `game.query.BossRitoCheckGroundShapeCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryBsaIsBrainSkip

Query. `game.query.BsaIsBrainSkip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
