<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Actor

166 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteActorBallonEnvelopeShapeControl

Execute; reads its owner (an actor: `"player"`). `game.execute.ActorBallonEnvelopeShapeControl(params?, owner?)`.

### ExecuteActorCannonBallMotion

Execute. `game.execute.ActorCannonBallMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AirDrag` | float | in |  |
| `GravityAccel` | float | in |  |
| `StraightDistance` | float | in |  |

### ExecuteActorCannonLaunchControl

Execute. `game.execute.ActorCannonLaunchControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LaunchSpan` | float | in |  |
| `ChargeTime` | float | in |  |
| `FirstChargeTime` | float | in |  |
| `EnemyChargeTime` | float | in |  |
| `CanFire` | bool | in | `1` |
| `CountdownRatio` | float | out |  |

### ExecuteActorCatapultCentralIslandPushMessage

Execute. `game.execute.ActorCatapultCentralIslandPushMessage(params?, owner?)`.

### ExecuteActorChangeScale

Execute; reads its owner (an actor: `"player"`). `game.execute.ActorChangeScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### ExecuteActorChaseAngleVFR

Execute. `game.execute.ActorChaseAngleVFR(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPosition` | vec3 | in |  |
| `TurnRate` | float | in |  |

### ExecuteActorCheckBondConnected

Execute. `game.execute.ActorCheckBondConnected(params?, owner?)`.

### ExecuteActorControlStickPlayerRiding

Execute. `game.execute.ActorControlStickPlayerRiding(params?, owner?)`.

### ExecuteActorCookSetCheckOn

Execute. `game.execute.ActorCookSetCheckOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckOn` | bool | out |  |

### ExecuteActorCustomHolderRoom

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDEHolderRoom` | bool | fixed |  |
| `IsPictureRoom` | bool | fixed |  |

### ExecuteActorDrawInBlower

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWorking` | bool | in |  |
| `BalloonIntensityRate` | float | out |  |
| `IsExhausting` | bool | out |  |
| `IsIntaking` | bool | out |  |

### ExecuteActorFastWheelModelControl2

Execute. `game.execute.ActorFastWheelModelControl2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WheelEntityAlias` | int | fixed |  |
| `WheelBoneName` | string | fixed |  |
| `CowlBoneName` | string | fixed |  |

### ExecuteActorFixPlayerLookPos

Execute. `game.execute.ActorFixPlayerLookPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookPosOffset` | vec3 | in |  |

### ExecuteActorFlameThrowerFireControl

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Can_Fire` | bool | out |  |

### ExecuteActorForceSetMtx

Execute. `game.execute.ActorForceSetMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `TargetPos` | vec3 | in |  |

### ExecuteActorForceSetMtx_ForPostCalc

Execute; reads its owner (an actor: `"player"`). `game.execute.ActorForceSetMtx_ForPostCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `TargetPos` | vec3 | in |  |

### ExecuteActorForceSetPos

Execute; reads its owner (an actor: `"player"`). `game.execute.ActorForceSetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Destination` | vec3 | in |  |

### ExecuteActorGardenPond

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForCapture` | bool | in | `0` |

### ExecuteActorGeneralSnappingConstraintRoot

Execute. `game.execute.ActorGeneralSnappingConstraintRoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsFilled` | bool | in | `0` |
| `IsConnecting` | bool | out |  |

### ExecuteActorGroundControlStick

Execute. `game.execute.ActorGroundControlStick(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CapstanInitialize` | bool | fixed |  |
| `HingeConstraintName` | string | in |  |
| `EnableHingeLimit` | bool | in | `0` |
| `HingeMaxAngle` | float | in |  |
| `HingeMinAngle` | float | in |  |

### ExecuteActorHolderBombExplosion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SyncSystemGroupID` | bool | fixed |  |
| `ActorHolderKey` | string | in |  |
| `ActorHolderIndex` | int | in | `0` |
| `BindBone` | string | in | `Root` |
| `BindOffset` | vec3 | in |  |

### ExecuteActorKorokPlug

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteActorKorokPlugChain

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PulloutRopeLoadStretchLengthStable` | float | in |  |
| `PulloutRopeLoadStretchLengthImmediate` | float | in |  |
| `HorseRopeLoadStretchLength` | float | in |  |
| `JumpUpStretchLength` | float | in |  |
| `JumpUpStraightRatio` | float | in |  |

### ExecuteActorKorokPlugFloat

Execute. `game.execute.ActorKorokPlugFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PulloutOutSideVel` | float | in |  |
| `FloatJumpUpPulloutVelocity` | float | in |  |

### ExecuteActorLaunchingBox

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InOn` | bool | in |  |
| `Launched` | bool | out |  |

### ExecuteActorLinkControl

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorDeleteOnLeave` | bool | in | `1` |

### ExecuteActorLinkHouseBringHorse

Execute. `game.execute.ActorLinkHouseBringHorse(params?, owner?)`.

### ExecuteActorLinkHouseUnitModelVisibleControl

Execute. `game.execute.ActorLinkHouseUnitModelVisibleControl(params?, owner?)`.

### ExecuteActorPileMotion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GroundConstraintName` | string | in |  |
| `InnerConstraintName` | string | in |  |
| `Is_On` | bool | out |  |
| `Is_Stuck` | bool | out |  |
| `Is_Constrained` | bool | out |  |

### ExecuteActorPileMotionPostCalc

Execute. refused: it has member objects its constructor makes.

### ExecuteActorPlayTalkAS

Execute. `game.execute.ActorPlayTalkAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `UseControllerIndex` | bool | in | `0` |
| `ControllerIndex` | int | in |  |
| `IsAllSlot` | bool | in | `0` |

### ExecuteActorRemoveTBoxBondWhenConstraintYielded

Execute. `game.execute.ActorRemoveTBoxBondWhenConstraintYielded(params?, owner?)`.

### ExecuteActorRepcaleItem

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReplaceActorName` | string | in |  |
| `Offset` | vec3 | in |  |
| `IsReplaced` | bool | out |  |

### ExecuteActorReplaceGetItem

Execute. refused: it has member objects its constructor makes.

### ExecuteActorRoastFish

Execute. `game.execute.ActorRoastFish(params?, owner?)`.

### ExecuteActorSimpleWheelMotionControl

Execute; reads its owner (an actor: `"player"`). `game.execute.ActorSimpleWheelMotionControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | fixed |  |

### ExecuteActorSkyPlatform

Execute. `game.execute.ActorSkyPlatform(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OutOfRangeRadius` | float | fixed |  |
| `OutOfRangeYMinus` | float | fixed |  |
| `IsOutOfRange` | bool | out |  |

### ExecuteActorSnappingConstraintRoot

Execute. `game.execute.ActorSnappingConstraintRoot(params?, owner?)`.

### ExecuteActorSnappingInfoSender

Execute. refused: it has member objects its constructor makes.

### ExecuteActorSpObjCannonBallTailEffect

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectKey` | string | in |  |

### ExecuteActorSpecialPartsControlStick

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |

### ExecuteActorSpecialPartsControlStickPostCalc

Execute. `game.execute.ActorSpecialPartsControlStickPostCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |

### ExecuteActorSpecialPartsEnergyBank

Execute. `game.execute.ActorSpecialPartsEnergyBank(params?, owner?)`.

### ExecuteActorSpringPistonSpringMotion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MineruShieldAtCount` | float | fixed |  |
| `IsOn` | bool | in | `0` |
| `IsSwitched` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |

### ExecuteActorSpringPistonSpringPostCalc

Execute. `game.execute.ActorSpringPistonSpringPostCalc(params?, owner?)`.

### ExecuteActorTBoxForEnemyAngleCalculator

Execute. `game.execute.ActorTBoxForEnemyAngleCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleThreshold` | float | in |  |
| `IsValied` | bool | out |  |

### ExecuteActorUnicycleAirWall

Execute. `game.execute.ActorUnicycleAirWall(params?, owner?)`.

### ExecuteActorWaterPompApplyForce

Execute. `game.execute.ActorWaterPompApplyForce(params?, owner?)`.

### ExecuteActorWingForce2

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnCondition` | bool | out |  |

### OneShotActorChangeIsRespawn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorChangeIsRespawn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotActorControlStickSetPlayerActive

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorControlStickSetPlayerActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `0` |

### OneShotActorEmitFloatingStoneActivated

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorEmitFloatingStoneActivated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneShotActorHolderDisconnectActorLinkAndRequestResetDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderDisconnectActorLinkAndRequestResetDependency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### OneShotActorHolderProcess

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderProcess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForeachActor` | bool | fixed |  |
| `IsNoError` | bool | fixed |  |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### OneShotActorHolderRequestDelete

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderRequestDelete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForeachActor` | bool | fixed |  |
| `IsNoError` | bool | fixed |  |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### OneShotActorHolderRequestSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderRequestSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForeachActor` | bool | fixed |  |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### OneShotActorHolderSetForwardSpeedAndDir

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderSetForwardSpeedAndDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `LinearVelocity` | vec3 | in |  |

### OneShotActorHolderTryCancelSleepActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderTryCancelSleepActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisconnectActorLink` | bool | fixed |  |
| `Key` | string | in |  |
| `Pos` | vec3 | in |  |
| `Rot` | ptr | in |  |
| `Scale` | vec3 | in |  |
| `OverwriteParam` | ptr | in |  |
| `Index` | int | out |  |

### OneShotActorHolderTryCancelSleepActorBee

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderTryCancelSleepActorBee(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisconnectActorLink` | bool | fixed |  |
| `Key` | string | in |  |
| `Pos` | vec3 | in |  |
| `Rot` | ptr | in |  |
| `Scale` | vec3 | in |  |
| `OverwriteParam` | ptr | in |  |
| `Index` | int | out |  |

### OneShotActorHolderTryConnectActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderTryConnectActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSleepActor` | bool | fixed |  |
| `Key` | string | in |  |
| `ActorLink` | ptr | in |  |

### OneShotActorHolderTryRequestCreateActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorHolderTryRequestCreateActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneShotActorRemoveAllBonds

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRemoveAllBonds(params?, owner?)`.

### OneShotActorRenderingProxyEmitEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRenderingProxyEmitEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ELinkKey` | string | in |  |
| `BufferIndex` | int | in | `0` |
| `IsEmit` | bool | in | `0` |

### OneShotActorRenderingProxySetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRenderingProxySetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRender` | bool | in | `0` |

### OneShotActorRequestClearDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestClearDependency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneShotActorRequestInactive

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestInactive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InactiveReason` | int | in |  |
| `Frames` | float | in |  |

### OneShotActorRequestInactiveOnResetToSleep

OneShot; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frames` | float | in |  |

### OneShotActorRequestSetDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestSetDependency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsParent` | bool | in | `1` |

### OneShotActorRequestSetMtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestSetMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `IsCombineWarp` | bool | in | `0` |
| `IsRequestVelocityZero` | bool | in | `0` |
| `IsResetMaxInAirHeight` | bool | in | `0` |

### OneShotActorRequestSetRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestSetRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `IsTreatAsMove` | bool | in | `0` |

### OneShotActorSetSurroundCullingArea

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorSetSurroundCullingArea(params?, owner?)`.

### OneShotActorSetUpCaravanConstraints

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorSetUpCaravanConstraints(params?, owner?)`.

### OneShotActorSleepThis

OneShot. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFade` | bool | fixed |  |

### OneShotActorTrySetRailPtrFromChild

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorTrySetRailPtrFromChild(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableWarningWhenFailed` | bool | fixed |  |

### OneShotActorUpdatePreActorInstanceVisibilityAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorUpdatePreActorInstanceVisibilityAll(params?, owner?)`.

### OneshotActorRequestDeleteCreator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorRequestDeleteCreator(params?, owner?)`.

### OneshotActorSetIsNoHideShadowOnCalcSkip

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActorSetIsNoHideShadowOnCalcSkip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHide` | bool | in | `0` |

### QueryActorAutoPilotDebugBoolCustom

Query. `game.query.ActorAutoPilotDebugBoolCustom(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isRailInverse` | bool | fixed |  |
| `isTargetEnable` | bool | fixed |  |
| `Bool` | bool | in | `0` |

### QueryActorBaseLinkToVoidPtr

Query. `game.query.ActorBaseLinkToVoidPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorBaseLink` | ptr | in |  |
| `VoidPtr` | ptr | out |  |

### QueryActorCalcMinTraverseDistance

Query. `game.query.ActorCalcMinTraverseDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | out |  |
| `HeightSub` | float | out |  |

### QueryActorCalcRTMatrixFromActorLink

Query. `game.query.ActorCalcRTMatrixFromActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `Mat34F` | ptr | out |  |

### QueryActorCheckDeathReferenceLinkDstActor

Query. `game.query.ActorCheckDeathReferenceLinkDstActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AllLifeZero` | bool | out |  |

### QueryActorGetActorRadianXZ

Query. `game.query.ActorGetActorRadianXZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Rad` | float | out |  |

### QueryActorGetAutoPilotParams

Query. `game.query.ActorGetAutoPilotParams(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Curve_Kp` | float | out |  |
| `Curve_Ki` | float | out |  |
| `Curve_Kd` | float | out |  |
| `TargetPosDistanceCoefficient` | float | out |  |
| `TargetPosDistanceMax` | float | out |  |
| `YUpAccelEnable` | bool | out |  |
| `YawVelMax` | float | out |  |
| `YawTargetVelDamping` | float | out |  |
| `EnableControlRoll` | bool | out |  |
| `EnableControlPitch` | bool | out |  |
| `WheelVehicle` | bool | out |  |
| `Pitch_Kp` | float | out |  |
| `Pitch_Ki` | float | out |  |
| `Pitch_Kd` | float | out |  |
| `EnableZeroVelocityYaw` | bool | out |  |
| `AvoidObstacle` | bool | out |  |
| `CancelAvoidObstacleWhenRush` | bool | out |  |
| `AvoidObstacleCheckRadius` | float | out |  |
| `AvoidObstacleCheckDistance` | float | out |  |
| `AvoidObstacleCheckSideAngle` | float | out |  |
| `ObstacleSideCheckLength` | float | out |  |
| `ChangeBackPenetrateLength` | float | out |  |
| `MaxCurveFrontPenetrateLength` | float | out |  |
| `TargetHeightOffset` | float | out |  |
| `SideInputMaxRadius` | float | out |  |
| `IsRailTank` | bool | out |  |
| `LineOfSightCheckForwardOffset` | float | out |  |
| `LineOfSightCheckBackOffset` | float | out |  |
| `StableMoveOnForwardInput` | float | out |  |

### QueryActorGetBaseProcId

Query. `game.query.ActorGetBaseProcId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseProcId` | ptr | out |  |

### QueryActorGetBreakTargetLinkInfo

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidActor` | bool | out |  |
| `ActorPos` | vec3 | out |  |
| `AttackPos` | vec3 | out |  |
| `TargetCheckDir` | vec3 | out |  |
| `HorizontalRestrictionDist` | float | out |  |
| `VerticalRestrictionDist` | float | out |  |
| `IsActionOneTime` | bool | out |  |
| `ActorLink` | ptr | out |  |

### QueryActorGetChildReferenceLinkDstActorPos

Query. `game.query.ActorGetChildReferenceLinkDstActorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinkName` | string | in | `Reference` |
| `LinkDstInstanceName` | string | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryActorGetDeathReason

Query. `game.query.ActorGetDeathReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsDead` | bool | out |  |
| `DeathReason` | int | out |  |
| `SubDeathReason` | int | out |  |

### QueryActorGetDotForwardAndDirToTarget

Query. `game.query.ActorGetDotForwardAndDirToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnXZPlane` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `Dot` | float | out |  |
| `DistanceToTarget` | float | out |  |

### QueryActorGetForwardDir

Query; reads its owner (an actor: `"player"`). `game.query.ActorGetForwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Forward` | vec3 | out |  |

### QueryActorGetHomePosition

Query; reads its owner (an actor: `"player"`). `game.query.ActorGetHomePosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomePosition` | vec3 | out |  |

### QueryActorGetHomePositionFromActorLink

Query. `game.query.ActorGetHomePositionFromActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameActorLink` | ptr | in |  |
| `Position` | vec3 | out |  |

### QueryActorGetHomeRotation

Query. `game.query.ActorGetHomeRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomeRotation` | ptr | out |  |

### QueryActorGetLastRailPointIndex

Query. `game.query.ActorGetLastRailPointIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `LastRailPointIndex` | int | out |  |

### QueryActorGetLinearVelocityFromDisplacement

Query. `game.query.ActorGetLinearVelocityFromDisplacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | out |  |

### QueryActorGetLookLinkTargetPosition

Query. `game.query.ActorGetLookLinkTargetPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFoundValidActor` | bool | out |  |
| `TargetPosition` | vec3 | out |  |

### QueryActorGetMat33F

Query; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | out |  |

### QueryActorGetMat34fRTMtx

Query. `game.query.ActorGetMat34fRTMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | ptr | out |  |

### QueryActorGetNearestPointAndRateOnRail

Query. `game.query.ActorGetNearestPointAndRateOnRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `BasePos` | vec3 | in |  |
| `NearestPos` | vec3 | out |  |
| `NearestRate` | float | out |  |

### QueryActorGetNearestPointOnRail

Query. `game.query.ActorGetNearestPointOnRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `DistanceOnRail` | float | in |  |
| `BasePos` | vec3 | in |  |
| `PointPos` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `IsOnRail` | bool | out |  |
| `NextRailPointIndex` | int | out |  |
| `PrevRailPointIndex` | int | out |  |
| `IsOnRailPoint` | bool | out |  |
| `OnRailPointIndex` | int | out |  |
| `IsOnEndPoint` | bool | out |  |

### QueryActorGetNearestRailPoint

Query. `game.query.ActorGetNearestRailPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `RailPointPos` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `RailPointIndex` | int | out |  |
| `WaitFrame` | float | out |  |

### QueryActorGetPerceptionID

Query. `game.query.ActorGetPerceptionID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `PerceptionID` | ptr | out |  |

### QueryActorGetPosFromGameActorLink

Query. `game.query.ActorGetPosFromGameActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `Position` | vec3 | out |  |

### QueryActorGetPosition

Query; reads its owner (an actor: `"player"`). `game.query.ActorGetPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |

### QueryActorGetPostionAndRotation

Query. `game.query.ActorGetPostionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | out |  |

### QueryActorGetRailPoint

Query. `game.query.ActorGetRailPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `RailPointIndex` | int | in | `0` |
| `IsReverse` | bool | in | `0` |
| `RailPointPos` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `WaitFrame` | float | out |  |

### QueryActorGetReferenceLinkDstActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinkName` | string | in | `Reference` |
| `ActorName` | string | in |  |
| `Actor` | ptr | out |  |

### QueryActorGetReferenceLinkDstActorInfo

Query. `game.query.ActorGetReferenceLinkDstActorInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinkName` | string | in | `Reference` |
| `LinkDstInstanceName` | string | in |  |
| `IsValidPreActor` | bool | out |  |
| `PreActorPos` | vec3 | out |  |
| `PreActorRot` | vec3 | out |  |
| `PreActorRotMat33f` | ptr | out |  |
| `PreActorIsDisableDisplay` | bool | out |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |
| `Rotation` | vec3 | out |  |
| `RotationMat33f` | ptr | out |  |
| `LastLinearVelocity` | vec3 | out |  |
| `LastAngularVelocity` | vec3 | out |  |
| `BaseProcID` | ptr | out |  |
| `TransceiverID` | int | out |  |

### QueryActorGetReferenceLinkSrcActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinkName` | string | in | `Reference` |
| `ActorName` | string | in |  |
| `Actor` | ptr | out |  |

### QueryActorGetRightwardDir

Query. `game.query.ActorGetRightwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rightward` | vec3 | out |  |

### QueryActorGetScale

Query; reads its owner (an actor: `"player"`). `game.query.ActorGetScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | vec3 | out |  |

### QueryActorGetSideDir

Query. `game.query.ActorGetSideDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SideDir` | vec3 | out |  |

### QueryActorGetUpDir

Query. `game.query.ActorGetUpDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpDir` | vec3 | out |  |

### QueryActorGetUpwardDir

Query; reads its owner (an actor: `"player"`). `game.query.ActorGetUpwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Upward` | vec3 | out |  |

### QueryActorHasActorLogicBinder

Query; reads its owner (an actor: `"player"`). `game.query.ActorHasActorLogicBinder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorHasAffordance

Query. `game.query.ActorHasAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Affordance` | int | in |  |
| `HasAffordance` | bool | out |  |

### QueryActorHasCreator

Query. `game.query.ActorHasCreator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasCreator` | bool | out |  |

### QueryActorHasForSaleLink

Query. `game.query.ActorHasForSaleLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasLink` | bool | out |  |

### QueryActorHasPreActorLink

Query; reads its owner (an actor: `"player"`). `game.query.ActorHasPreActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorHolderGetMaxSizeOfActorHolderData

Query. `game.query.ActorHolderGetMaxSizeOfActorHolderData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HoldActorKey` | string | in |  |
| `MaxSizeOfActorHolderData` | int | out |  |

### QueryActorHolderIsCalcOrPauseState

Query. `game.query.ActorHolderIsCalcOrPauseState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `IsCalcOrPauseState` | bool | out |  |

### QueryActorHolderIsEmptyActorHolderData

Query. `game.query.ActorHolderIsEmptyActorHolderData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Bool` | bool | out |  |

### QueryActorHolderIsExistEnableCancelSleepActorHolderData

Query. `game.query.ActorHolderIsExistEnableCancelSleepActorHolderData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `IsExist` | bool | out |  |

### QueryActorHolderIsValidActorLink

Query. `game.query.ActorHolderIsValidActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `IsValid` | bool | out |  |

### QueryActorHolderTryGetActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnoreError` | bool | fixed |  |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `Actor` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryActorHolderTryGetActorLinkForFigureByActorName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName1` | string | in |  |
| `ActorName2` | string | in |  |
| `ActorName3` | string | in |  |
| `Actor` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryActorInputConstLinkIsValid

Query. `game.query.ActorInputConstLinkIsValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorInputLinkIsAlive

Query. `game.query.ActorInputLinkIsAlive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsAlive` | bool | out |  |

### QueryActorInputLinkIsValid

Query. `game.query.ActorInputLinkIsValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsValid` | bool | out |  |

### QueryActorIsActive

Query. `game.query.ActorIsActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | out |  |

### QueryActorIsArmor

Query. `game.query.ActorIsArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsArmor` | bool | out |  |

### QueryActorIsAutoPlacementMgrActor

Query. `game.query.ActorIsAutoPlacementMgrActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorIsBeingGrabbedByUltraHand

Query. `game.query.ActorIsBeingGrabbedByUltraHand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBeingGrabbed` | bool | out |  |

### QueryActorIsBeingGrabbedByUltraHandSelfOnly

Query. `game.query.ActorIsBeingGrabbedByUltraHandSelfOnly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBeingGrabbed` | bool | out |  |

### QueryActorIsBurningReferenceLinkDstActor

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorTagArray` | ?0xda5ea0 | ? |  |
| `CheckDistance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `ValidRange` | float | in |  |
| `IsValid` | bool | out |  |
| `Bool` | bool | out |  |
| `Position` | vec3 | out |  |
| `Distance` | float | out |  |

### QueryActorIsCombined

Query. `game.query.ActorIsCombined(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameActorLinkBase` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorIsCombinedWithOnSpecialParts

Query. `game.query.ActorIsCombinedWithOnSpecialParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCombined` | bool | out |  |

### QueryActorIsConnectedAIGroup

Query. `game.query.ActorIsConnectedAIGroup(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConnected` | bool | out |  |

### QueryActorIsDebugCreate

Query. `game.query.ActorIsDebugCreate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorIsEquipment

Query. `game.query.ActorIsEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEquipment` | bool | out |  |

### QueryActorIsInScreen

Query. `game.query.ActorIsInScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckRadius` | float | in |  |
| `InScreen` | bool | out |  |

### QueryActorIsInactive

Query. `game.query.ActorIsInactive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorIsMovedFromHomePosition

Query. `game.query.ActorIsMovedFromHomePosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMoved` | bool | out |  |

### QueryActorIsPhysicsPaused

Query. `game.query.ActorIsPhysicsPaused(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorIsPouchActor

Query. `game.query.ActorIsPouchActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorIsRotYTiltOverAngle

Query. `game.query.ActorIsRotYTiltOverAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Angle` | float | in |  |
| `IsAngleOver` | bool | out |  |

### QueryActorIsSuspiciousFlagOn

Query. `game.query.ActorIsSuspiciousFlagOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorIsTagOn

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagName` | string | in |  |
| `IsOn` | bool | out |  |

### QueryActorIsTagOnFromActor

Query. `game.query.ActorIsTagOnFromActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `TagName` | string | in |  |
| `Bool` | bool | out |  |

### QueryActorIsTreeFruit

Query. `game.query.ActorIsTreeFruit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryActorLife

Query. `game.query.ActorLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Now` | int | out |  |
| `Max` | int | out |  |
| `MaxNoBreakLife` | int | out |  |
| `ExtraLife` | int | out |  |
| `RemainingPercent` | float | out |  |

### QueryActorLinkAffordance

Query. `game.query.ActorLinkAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `Affordance` | int | in |  |
| `HasAffordance` | bool | out |  |

### QueryActorLinkGetTransceiverId

Query. `game.query.ActorLinkGetTransceiverId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `TransceiverID` | int | out |  |

### QueryActorLinkHouseHasHorse

Query. `game.query.ActorLinkHouseHasHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasHorse` | bool | out |  |
| `GiantHorse` | bool | out |  |

### QueryActorMakeTargetPosFromRot

Query. `game.query.ActorMakeTargetPosFromRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetRot` | ptr | in |  |
| `DistanceFromSelf` | float | in |  |
| `TargetPos` | vec3 | out |  |

### QueryActorModelGetModelAABBHalfSize

Query. `game.query.ActorModelGetModelAABBHalfSize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryActorModelGetModelBoundSphere

Query. `game.query.ActorModelGetModelBoundSphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | out |  |
| `CenterPos` | vec3 | out |  |

### QueryActorMtxCalcDirRotateToTarget

Query. `game.query.ActorMtxCalcDirRotateToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateAngularSpeed` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryActorNameFromActorFileName

Query. `game.query.ActorNameFromActorFileName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorFileName` | string | in |  |
| `ActorName` | string | out |  |

### QueryActorParentIsAliveAndBattle

Query. `game.query.ActorParentIsAliveAndBattle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActorHolderMakeActorPairForUnite` | bool | fixed |  |
| `IsAlive` | bool | out |  |
| `IsBattle` | bool | out |  |

### QueryActorPositionCalculatorgetPosition

Query. `game.query.ActorPositionCalculatorgetPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | int | in |  |
| `Vector` | vec3 | out |  |

### QueryActorSearchByName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in | `None` |
| `IsCheckEquippedNPC` | bool | in | `0` |
| `IsCheckEquippedEnemy` | bool | in | `0` |
| `IsCheckAttached` | bool | in | `0` |
| `Actor` | ptr | out |  |

### QueryActorSpecialPowerIsBeingGrabbedByUltraHand

Query. `game.query.ActorSpecialPowerIsBeingGrabbedByUltraHand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoError` | bool | fixed |  |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorSpecialPowerIsBeingManipulatedByAutoBuilder

Query. `game.query.ActorSpecialPowerIsBeingManipulatedByAutoBuilder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreError` | bool | fixed |  |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorSpecialPowerIsRewindingByReverseRecorder

Query. `game.query.ActorSpecialPowerIsRewindingByReverseRecorder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreError` | bool | fixed |  |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryActorZombieMovePointSearch

Query. `game.query.ActorZombieMovePointSearch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFound` | bool | out |  |
| `TargetPos` | vec3 | out |  |
