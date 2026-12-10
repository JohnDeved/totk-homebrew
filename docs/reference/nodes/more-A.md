<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-A

113 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteAPCBowLockOnCameraLookPosOffsetOverride

Execute. `game.execute.APCBowLockOnCameraLookPosOffsetOverride(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in |  |
| `Offset` | vec3 | in |  |

### ExecuteActingShockwave

Execute. `game.execute.ActingShockwave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWindSpeedBlip` | bool | fixed |  |
| `Pos` | vec3 | in |  |
| `TargetRadius` | float | in |  |
| `WindSpeed` | float | in |  |
| `TargetRadiusFrame` | float | in |  |
| `TargetRadiusFramePlay` | float | in |  |
| `RadiusDefault` | float | in |  |

### ExecuteAddGameDataBase

Execute. `game.execute.AddGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### ExecuteAddNonStructGameDataBase

Execute. `game.execute.AddNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### ExecuteAirWallForDragonDarknessUpdraft

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxWindSpeed` | float | fixed |  |
| `ControllerName` | string | fixed |  |
| `RigidBodyName` | string | fixed |  |

### ExecuteAllDynamicEquipExtinguish

Execute. `game.execute.AllDynamicEquipExtinguish(params?, owner?)`.

### ExecuteAncientFieldIncreaseHaze

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteAnimeDrivenMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Linear` | bool | fixed |  |
| `Angular` | bool | fixed |  |
| `IsResetSpeedRate` | bool | fixed |  |
| `IsShowDebugInfo` | bool | fixed |  |
| `ValidTime` | float | in |  |

### ExecuteAnimeDrivenMoveNpcBattleWalkCalcVelocity

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | in |  |

### ExecuteAnimeDrivenMoveNpcCalcVelocity

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | in |  |
| `DesiredAngleRad` | float | in |  |
| `IsClifDecel` | bool | in | `1` |

### ExecuteAnimeDrivenMoveNpcStaggerCalcVelocity

Execute. refused: it has member objects its constructor makes.

### ExecuteAnimeDrivenMoveSetEnableLinearMoveTemp

Execute. `game.execute.AnimeDrivenMoveSetEnableLinearMoveTemp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteAnimeDrivenMoveSetEnableRotateMoveTemp

Execute. `game.execute.AnimeDrivenMoveSetEnableRotateMoveTemp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteAnimeDrivenMoveSetEnableTemp

Execute. `game.execute.AnimeDrivenMoveSetEnableTemp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteAntiSpotBgmRequest

Execute. refused: it has member objects its constructor makes.

### ExecuteApllyASHoldEventFreeMoving

Execute; reads its owner (an actor: `"player"`). `game.execute.ApllyASHoldEventFreeMoving(params?, owner?)`.

### ExecuteApproachF32BBValue

Execute. `game.execute.ApproachF32BBValue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBName` | string | fixed |  |
| `BBType` | int | fixed |  |
| `IsUseVFR` | bool | fixed |  |
| `TargetValue` | float | in |  |
| `Rate` | float | in |  |
| `Epcilon` | float | in |  |

### ExecuteAreaBgmRequest

Execute. `game.execute.AreaBgmRequest(params?, owner?)`.

### ExecuteAreaMergeDynamicTarReceiveAcceptAdditionalUnitMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteArmor_001_HeadClothConstraintUpdateForOunce

Execute. `game.execute.Armor_001_HeadClothConstraintUpdateForOunce(params?, owner?)`.

### ExecuteAsSyncPartialPutSuffixes

Execute. `game.execute.AsSyncPartialPutSuffixes(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CopyFromPartial` | string | in |  |
| `CopyToPartial` | string | in |  |
| `PreSuffixe` | string | in |  |

### ExecuteAssassinChassisCollisionControl

Execute. refused: it has member objects its constructor makes.

### ExecuteAssassinIronBallCalcHomingTarget

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomingTarget` | vec3 | in |  |
| `TargetNowPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |
| `IsPassTarget` | bool | out |  |

### ExecuteAssassinIronMessageReceive

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteAssassinJuniorDisturbedAttackTereport

Execute. `game.execute.AssassinJuniorDisturbedAttackTereport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWarpFirst` | bool | fixed |  |
| `IsPermitNavMeshFaceInvalid` | bool | fixed |  |
| `IsCastRay` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `OffsetXZ` | float | in |  |
| `OffsetY` | float | in |  |
| `FixedOffset` | vec3 | in |  |
| `AngleFromHome` | float | in |  |
| `FaceSearchRadius` | float | in |  |

### ExecuteAssassinSeniorBattleMode

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DefaultIntervalKey` | string | in |  |
| `IsFlyRide` | bool | in | `0` |
| `IsBoatRide` | bool | in | `0` |

### ExecuteAssassinShooterArrowAttack

Execute. `game.execute.AssassinShooterArrowAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackAS` | string | in |  |
| `RotRatio` | float | in |  |
| `TargetPos` | vec3 | out |  |

### ExecuteAttentionReceiverReserveDoActionMessage

Execute. `game.execute.AttentionReceiverReserveDoActionMessage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |
| `BaseProcId` | ptr | in |  |

### ExecuteAttentionSenderPickupableMakerValid

Execute. `game.execute.AttentionSenderPickupableMakerValid(params?, owner?)`.

### ExecuteAutoPilotTankMotion

Execute. `game.execute.AutoPilotTankMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpdateConstraintPoint` | bool | in | `0` |

### ExecuteAutoSaveMgrTemporarySave

Execute. `game.execute.AutoSaveMgrTemporarySave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLastBattleRestartPos` | bool | in | `0` |
| `GameSafetySetting` | string | in |  |

### ExecuteAvoidContactFire

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AvoidAngle` | float | fixed |  |
| `ForceBackDis` | float | fixed |  |
| `IsValidAvoidDir` | bool | in | `0` |
| `IsContactFire` | bool | in | `0` |
| `DirToContactFire` | vec3 | in |  |
| `AvoidDir` | vec3 | in |  |
| `BaseTime` | float | in |  |
| `TargetDir` | vec3 | in |  |
| `IsForceBack` | bool | out |  |
| `BackDir` | vec3 | out |  |

### OneShotActionPerceptionEmitterSetEnableOrDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActionPerceptionEmitterSetEnableOrDisable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotActiveCameraAlphaSetEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActiveCameraAlphaSetEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |

### OneShotAddAutoPlacementCreator

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `PutNum` | int | in | `0` |
| `ShapeType` | int | in |  |
| `IsCheckEcoArea` | bool | in | `0` |
| `IsForceCaveMode` | bool | in | `0` |

### OneShotAddFollowPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddFollowPlayer(params?, owner?)`.

### OneShotAddGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### OneShotAddGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in | `0` |

### OneShotAddNonStructGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |

### OneShotAddNonStructGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### OneShotAddNonStructGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | int | in | `0` |

### OneShotAddOrRemovePouchContent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddOrRemovePouchContent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `AttachmentActor` | string | in |  |
| `Index` | int | in | `-1` |
| `Num` | int | in | `0` |
| `Reason` | string | in |  |
| `IsEquipDirect` | bool | in | `0` |
| `IsSetOnlyEquipIndex` | bool | in | `0` |
| `EffectType` | int | in |  |
| `EffectValue` | int | in | `-1` |

### OneShotAnimalActionWhenStartingModelOnlyLOD

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AnimalActionWhenStartingModelOnlyLOD(params?, owner?)`.

### OneShotAppPlacementErrorInstanceIdPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AppPlacementErrorInstanceIdPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ErrorMessage` | string | in |  |

### OneShotAreaMergeDynamicTarSendRequestInvalidateAdditionalUnitMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |
| `AdditionalUnitIndex` | int | in | `-1` |

### OneShotArmyManagerActivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ArmyManagerActivate(params?, owner?)`.

### OneShotArmyManagerRequestCreate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ArmyManagerRequestCreate(params?, owner?)`.

### OneShotArmyManagerRequestRetreat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ArmyManagerRequestRetreat(params?, owner?)`.

### OneShotAttachmentDynamicEnergyEmpty

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttachmentDynamicEnergyEmpty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEmpty` | bool | in | `0` |

### OneShotAttachmentInternalEnergyEmpty

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttachmentInternalEnergyEmpty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAttachmentRequestDetach

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttachmentRequestDetach(params?, owner?)`.

### OneShotAttentionLifterRequestSetupLift

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionLifterRequestSetupLift(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftThrowParamKey` | string | in |  |
| `DoActionType` | int | in |  |
| `ActorId` | ptr | in |  |

### OneShotAttentionSenderChangeClientValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionSenderChangeClientValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `DoActionType` | int | in |  |

### OneShotAttentionSenderChangeClientValidByName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionSenderChangeClientValidByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `ClientName` | string | in |  |

### OneShotAttentionSenderChangeClientValidByNameAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionSenderChangeClientValidByNameAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClientName` | string | in |  |

### OneShotAttentionSenderChangeValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionSenderChangeValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotAttentionSenderSetAttentionForbidSaleFor3DShop

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotAutoPlacementMgrDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AutoPlacementMgrDisable(params?, owner?)`.

### OneShotAutoPlacementMgrEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AutoPlacementMgrEnable(params?, owner?)`.

### OneShotAutoPlacementMgrRequestDeleteAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AutoPlacementMgrRequestDeleteAll(params?, owner?)`.

### OneShotAutoSaveMgrRequestAutoSave

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AutoSaveMgrRequestAutoSave(params?, owner?)`.

### OneShotAutoSaveMgrRequestTemporarySave

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AutoSaveMgrRequestTemporarySave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameSafetySetting` | string | in |  |

### OneshotActivatePosVibrateChecker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ActivatePosVibrateChecker(params?, owner?)`.

### OneshotAddHorseInnMemberPoint

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AddHorseInnMemberPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AddType` | int | in |  |

### OneshotAllDynamicEquipExtinguish

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AllDynamicEquipExtinguish(params?, owner?)`.

### OneshotAttentionChangeInvalidWithUser

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionChangeInvalidWithUser(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `User` | int | in |  |
| `IsValid` | bool | in | `0` |

### OneshotAttentionDoActionChangeValidWithUser

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.AttentionDoActionChangeValidWithUser(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |
| `User` | int | in |  |
| `Flag` | bool | in | `0` |

### QueryAddCalcMatrix33f

Query. `game.query.AddCalcMatrix33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AddMaxAng` | float | fixed |  |
| `AddMinAng` | float | fixed |  |
| `AddRate` | float | fixed |  |
| `SubAngle` | float | in |  |
| `RotAxis` | vec3 | in |  |
| `ActRot` | ptr | in |  |
| `TargetMat` | ptr | in |  |
| `CalcRot` | ptr | out |  |

### QueryAddORCheckBoxParam

Query. `game.query.AddORCheckBoxParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in | `0` |
| `Bool` | bool | out |  |

### QueryAddPosOffsetM34f

Query. `game.query.AddPosOffsetM34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix34f` | ptr | in |  |
| `Offset` | vec3 | in |  |
| `Output` | ptr | out |  |

### QueryAddVerticalVelocityForFlyingEnemy

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayCastInterval` | int | fixed |  |
| `Forward` | vec3 | in |  |
| `Speed` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `IsMovedVertical` | bool | out |  |

### QueryAddVerticalVelocityToMaintainMinHeight

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayCastInterval` | int | fixed |  |
| `FowardDir` | vec3 | out |  |
| `ForwardSpeed` | float | out |  |

### QueryAffiliationGetAffiliation

Query. `game.query.AffiliationGetAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AffiliationType` | int | out |  |

### QueryAffiliationGetLastAffiliation

Query. `game.query.AffiliationGetLastAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AffiliationType` | int | out |  |

### QueryAffiliationIsTargetAffiliation

Query. `game.query.AffiliationIsTargetAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Affiliation` | int | in |  |
| `IsTarget` | bool | out |  |

### QueryApproachDesiredRotation

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Current` | vec3 | in |  |
| `Desired` | vec3 | in |  |
| `ApproachRate` | float | in |  |
| `RotationSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `ApproachedAngleThreshold` | float | in |  |
| `Result` | vec3 | out |  |
| `IsReached` | bool | out |  |

### QueryApproachSpeed

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitSpeed` | float | in |  |
| `DesiredSpeed` | float | in |  |
| `ApproachRate` | float | in |  |
| `Speed` | float | out |  |

### QueryApproachSpeedMinMax

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitSpeed` | float | in |  |
| `DesiredSpeed` | float | in |  |
| `ApproachRate` | float | in |  |
| `Speed` | float | out |  |
| `MaxRate` | float | in |  |
| `MinRate` | float | in |  |

### QueryArmyManagerIsCreateActorFinish

Query. `game.query.ArmyManagerIsCreateActorFinish(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAssassinIronBallWaitTarget

Query. `game.query.AssassinIronBallWaitTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `LookPos` | vec3 | out |  |

### QueryAssassinMiddleSpAtkCounter

Query. `game.query.AssassinMiddleSpAtkCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForbidCounter` | bool | in | `0` |
| `Radius` | float | in |  |
| `Angle` | float | in |  |
| `NearMinY` | float | in |  |
| `NearMaxY` | float | in |  |
| `FarMinY` | float | in |  |
| `FarMaxY` | float | in |  |
| `IsCounter` | bool | out |  |

### QueryAttachedToShield

Query. `game.query.AttachedToShield(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachedToWeapon

Query. `game.query.AttachedToWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachedToarrow

Query. `game.query.AttachedToarrow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachmentCheckEquipmentOwnerActionVerbAttr

Query. `game.query.AttachmentCheckEquipmentOwnerActionVerbAttr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerbAttr` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Attack` |
| `IsEqual` | bool | out |  |

### QueryAttachmentGetArrowHitInfo

Query. `game.query.AttachmentGetArrowHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsArrowHit` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `HitWater` | bool | out |  |

### QueryAttachmentGetArrowState

Query. `game.query.AttachmentGetArrowState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsArrow` | bool | out |  |
| `ArrowState` | int | out |  |

### QueryAttachmentGetOwnerDefenderGuardType

Query. `game.query.AttachmentGetOwnerDefenderGuardType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGuard` | bool | out |  |

### QueryAttachmentGetOwnerPos

Query. `game.query.AttachmentGetOwnerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryAttachmentHasOwner

Query. `game.query.AttachmentHasOwner(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachmentIsAttachShield

Query; reads its owner (an actor: `"player"`). `game.query.AttachmentIsAttachShield(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachmentIsAttachShieldAndGuard

Query. `game.query.AttachmentIsAttachShieldAndGuard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttachAndGuard` | bool | out |  |

### QueryAttachmentIsAttached

Query. `game.query.AttachmentIsAttached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryAttachmentIsAttachedAndEquiped

Query. `game.query.AttachmentIsAttachedAndEquiped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttachedAndEquiped` | bool | out |  |

### QueryAttachmentIsAttachedAndThrown

Query. `game.query.AttachmentIsAttachedAndThrown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttachedAndThrown` | bool | out |  |

### QueryAttachmentIsDisplayWithEquipmentStand

Query. `game.query.AttachmentIsDisplayWithEquipmentStand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttachmentIsReuse

Query. `game.query.AttachmentIsReuse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReuse` | bool | out |  |

### QueryAttachmentIsScaling

Query. `game.query.AttachmentIsScaling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsScaling` | bool | out |  |

### QueryAttachmentOwnerIsDead

Query. `game.query.AttachmentOwnerIsDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDead` | bool | out |  |
| `DeathReason` | int | out |  |
| `SubDeathReason` | int | out |  |

### QueryAttachmentWingIsOnCondition

Query. `game.query.AttachmentWingIsOnCondition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttackedBattleNPCBattleWait

Query. `game.query.AttackedBattleNPCBattleWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `BattleTarget` |
| `IsBattle` | bool | out |  |

### QueryAttentionDoActionActorHasAffordance

Query. `game.query.AttentionDoActionActorHasAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Affordance` | int | in |  |
| `BasePrcId` | int | in | `-1` |
| `HasAffordance` | bool | out |  |

### QueryAttentionGetDoActionActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseProcID` | ptr | in |  |
| `ActorLink` | ptr | out |  |

### QueryAttentionGetDoActionActorLinkWithActorId

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorId` | ptr | in |  |
| `Actor` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryAttentionHasDoActionClient

Query. `game.query.AttentionHasDoActionClient(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |
| `BaseProcId` | ptr | in |  |
| `ActorId` | ptr | in |  |
| `HasClient` | bool | out |  |

### QueryAttentionIsDoActionStealthAttackTarget

Query. `game.query.AttentionIsDoActionStealthAttackTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTarget` | bool | out |  |

### QueryAttentionSenderGetMessageSender

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | out |  |

### QueryAttentionSenderGetReserveSenderLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | out |  |

### QueryAttentionSenderHasClientByClientName

Query. `game.query.AttentionSenderHasClientByClientName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClientName` | string | in |  |
| `HasClient` | bool | out |  |

### QueryAttentionSenderHasComponent

Query. `game.query.AttentionSenderHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryAttentionSenderIsReservedDoAction

Query. `game.query.AttentionSenderIsReservedDoAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |
| `IsReserved` | bool | out |  |

### QueryAvoidDuplicationRandomChoice

Query. `game.query.AvoidDuplicationRandomChoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChoiceNum` | int | fixed |  |
| `ChoiceNo` | int | out |  |

### QueryAwayFromHomePosition

Query; reads its owner (an actor: `"player"`). `game.query.AwayFromHomePosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckDistance` | float | fixed |  |
| `Bool` | bool | out |  |
