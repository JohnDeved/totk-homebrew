<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-M

110 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteManageSleepBossRitoWeakPoint

Execute. `game.execute.ManageSleepBossRitoWeakPoint(params?, owner?)`.

### ExecuteMasterSwordKeepLifeFullRecovery

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsKeep` | bool | in | `0` |

### ExecuteMasterSwordUpdateAnim

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedSheathed` |
| `IsAwakening` | bool | in | `0` |
| `IsHalfAwakening` | bool | in | `0` |

### ExecuteMemoryPushEnemyWithSpringDumperConstraint

Execute. `game.execute.MemoryPushEnemyWithSpringDumperConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasSomeoneConstraint` | bool | out |  |

### ExecuteMemoryPushLastAttacker

Execute. `game.execute.MemoryPushLastAttacker(params?, owner?)`.

### ExecuteMergedActorPlacementGroupTracking

Execute. `game.execute.MergedActorPlacementGroupTracking(params?, owner?)`.

### ExecuteMergedFastWheelModelControl

Execute. `game.execute.MergedFastWheelModelControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateSpeed` | float | in |  |

### ExecuteMergedFastWheelMotionControl

Execute. `game.execute.MergedFastWheelMotionControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `0` |
| `SideDirAxis` | int | in |  |
| `TargetLinearVelocity` | float | in |  |
| `MotorForceMax` | float | in |  |
| `WheelRadius` | float | in |  |
| `RotateSpeed` | float | out |  |

### ExecuteMetaAIEnemyCampMessageRecieveAndSender

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteMetaAIEnemyCampNormal

Execute. `game.execute.MetaAIEnemyCampNormal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Group_ID` | int | fixed |  |

### ExecuteMetaAIEnemyCooperationGolemFortMessageRecieveAndSender

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteMetaAIHorablinCampEatOnly

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Group_ID` | int | fixed |  |

### ExecuteMetaAIHorseDrawnEnemy

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteMiasmaSwarmForceStopMiasma

Execute. `game.execute.MiasmaSwarmForceStopMiasma(params?, owner?)`.

### ExecuteMiasmaSwarmWorldEnvironment

Execute. `game.execute.MiasmaSwarmWorldEnvironment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Duration` | float | in |  |

### ExecuteMiasmaTentacleActionBase

Execute. `game.execute.MiasmaTentacleActionBase(params?, owner?)`.

### ExecuteMiasmaTentacleBasicAttack

Execute. `game.execute.MiasmaTentacleBasicAttack(params?, owner?)`.

### ExecuteMiasmaTentacleChase

Execute. `game.execute.MiasmaTentacleChase(params?, owner?)`.

### ExecuteMiasmaTentacleDisappear

Execute. refused: it has member objects its constructor makes.

### ExecuteMiasmaTentacleDown

Execute. refused: it has member objects its constructor makes.

### ExecuteMiasmaTentacleFollowMoveMiasmaBody

Execute. `game.execute.MiasmaTentacleFollowMoveMiasmaBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateType` | int | in |  |

### ExecuteMiasmaTentacleHoldAttack

Execute. refused: it has member objects its constructor makes.

### ExecuteMiasmaTentacleSearch

Execute. refused: it has member objects its constructor makes.

### ExecuteMiasmaTentacleUtility

Execute. refused: it has member objects its constructor makes.

### ExecuteMiasmaTentacleWait

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeepOnly` | bool | in | `0` |
| `WaitFrame` | float | in |  |

### ExecuteMiasmaTentacleZonauGearLapseAttack

Execute. `game.execute.MiasmaTentacleZonauGearLapseAttack(params?, owner?)`.

### ExecuteMiddleBossGoronControlNestDestruction

Execute. refused: it has member objects its constructor makes.

### ExecuteMiddleBossGoronMessageReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ReceiveMessage` | int | out |  |

### ExecuteMiddleBossGoronShootShotGun

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShowDebugInfo` | bool | fixed |  |
| `ShootableActorDebugPrimitiveColor` | int | fixed |  |
| `ShootActorName` | string | in | `Enemy_MiddleBoss_Goron_Bullet` |
| `TrackBoneName` | string | in | `Chin` |
| `ShootStartPos` | vec3 | in |  |
| `ShootStartDir` | ptr | in |  |
| `TargetPos` | vec3 | in |  |
| `SectionX` | int | in | `1` |
| `SectionY` | int | in | `1` |
| `SectionBetweenDistance` | float | in |  |
| `SectionRandomDistance` | float | in |  |
| `LaunchBulletAddAngle` | float | in |  |
| `LaunchBulletGravity` | float | in |  |
| `ExecTime` | float | in |  |
| `IsShootImmediate` | bool | in | `0` |

### ExecuteMinusFieldGhost

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HoldingWeapon` | string | fixed |  |
| `HoldingWeaponType` | int | fixed |  |

### ExecuteModelAlphaFadeOut

Execute. `game.execute.ModelAlphaFadeOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExecute` | bool | in | `0` |

### ExecuteModelBindSetModelBind

Execute. `game.execute.ModelBindSetModelBind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `BoneName` | string | in |  |
| `RotOffset` | vec3 | in |  |
| `TransOffset` | vec3 | in |  |
| `IsRequestWarpOnFirstBind` | bool | in | `0` |

### ExecuteModelBindSetModelBindForTreant

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceID` | string | in |  |

### ExecuteModelChangeDynamicDisplayScale

Execute. `game.execute.ModelChangeDynamicDisplayScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | vec3 | in |  |

### ExecuteModelEmissionControlWithRemainLife

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `EmissionColorRGB` | vec3 | fixed |  |
| `EmissionStartTimeLv1` | float | fixed |  |
| `EmissionStartTimeLv2` | float | fixed |  |
| `EmissionStartTimeLv3` | float | fixed |  |
| `RemainLife` | float | in |  |

### ExecuteModelExtensionSetModelMimicly

Execute. `game.execute.ModelExtensionSetModelMimicly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaterialCheck` | bool | fixed |  |
| `Ratio` | float | in |  |
| `TerrainTextureIndex` | int | in | `-1` |

### ExecuteModelMimicGolem

Execute. `game.execute.ModelMimicGolem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrainTextureIndex` | int | out |  |
| `TerrainTextureMaterial` | int | out |  |

### ExecuteModelRotateBoneLocalMatrix

Execute. `game.execute.ModelRotateBoneLocalMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `RotateAxis` | int | in |  |
| `RotateAngle` | float | in |  |
| `IsResetOnLeave` | bool | in | `0` |

### ExecuteModelSetVisible

Execute; reads its owner (an actor: `"player"`). `game.execute.ModelSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### ExecuteModelUpdateHorizon

Execute; reads its owner (an actor: `"player"`). `game.execute.ModelUpdateHorizon(params?, owner?)`.

### ExecuteMogurodoChangeTemoporarilyEatCheckRadius

Execute. `game.execute.MogurodoChangeTemoporarilyEatCheckRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |

### ExecuteMogurudoBabyEatingLightBallBudMessageSender

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendTarget` | ptr | in |  |
| `SendMessageType` | int | in |  |

### ExecuteMogurudoBabyJumpAttack

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DistRatio` | float | in |  |
| `JumpHeight` | float | in |  |
| `MaxAdditionalJumpHeight` | float | in |  |
| `Damage` | int | in | `0` |
| `MinSpeed` | float | in |  |
| `MaxSpeed` | float | in |  |

### ExecuteMogurudoBlowUp

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlowOffSpeed` | float | in |  |
| `BlowOffSpeedXZ` | float | in |  |
| `BlowOffAngle` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `IsAddVel` | bool | in | `0` |

### ExecuteMogurudoEatAtHitActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GraceTime` | float | in |  |
| `IsVacuumming` | bool | in | `0` |

### ExecuteMogurudoForceNoHitBody

Execute. `game.execute.MogurudoForceNoHitBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Part` | int | in |  |
| `IsNoHit` | bool | in | `1` |
| `IsLeaveReset` | bool | in | `1` |

### ExecuteMogurudoSetTemporaryExhalePos

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShapeCastOnce` | bool | in | `0` |

### ExecuteMogurudoUpdateWeakPointStatus

Execute. refused: it has member objects its constructor makes.

### ExecuteMogurudoVacuum

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnablePredation` | bool | fixed |  |
| `InhaleDistance` | float | in |  |
| `InhaleDistanceY` | float | in |  |
| `InhaleAngle` | float | in |  |
| `InhaleMinDistanceXZ` | float | in |  |
| `InhaleMinDistanceY` | float | in |  |

### ExecuteMoriblinDownSwingAttackEnd

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitFrame` | float | fixed |  |
| `WaitFrameRand` | float | fixed |  |
| `IsHitGround` | bool | in | `0` |
| `HitGroundPos` | vec3 | in |  |

### ExecuteMoveSlightlyForEventCoverCheck

Execute. `game.execute.MoveSlightlyForEventCoverCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlightlyMoveDistance` | float | in |  |

### OnShotMasterSwordForcedResurrection

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotMasterBeamShooter

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootActorName` | string | in |  |
| `ShootPos` | vec3 | in |  |
| `ShootDir` | vec3 | in |  |
| `ExtraDamage` | int | in | `0` |
| `ExtraDamageRate` | float | in |  |
| `IsSetLayerSensorFromAffiliation` | bool | in | `0` |
| `OverwriteRange` | float | in |  |
| `OverwriteSpeed` | float | in |  |
| `OffsetAngle` | float | in |  |

### OneShotMasterSwordShooterPrepare

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MasterSwordShooterPrepare(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootActorName` | string | in |  |
| `ShootStartPos` | vec3 | out |  |
| `ShootDir` | vec3 | out |  |

### OneShotMemoryDataToTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MemoryDataToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryData` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### OneShotMiasmaSwarmChangeActionState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MiasmaSwarmChangeActionState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionState` | int | in |  |

### OneShotMiasmaSwarmChangeBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MiasmaSwarmChangeBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BodyType` | int | in |  |

### OneShotMiasmaTentacleCopyTargetFromSwarm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MiasmaTentacleCopyTargetFromSwarm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClearTargetIfSameData` | bool | in | `0` |

### OneShotMiasmaTentacleInitialize

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MiasmaTentacleInitialize(params?, owner?)`.

### OneShotMiddleBossGoronMessageSender

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | int | in |  |
| `Type` | int | in |  |

### OneShotMinusFieldMapMaskReserveUpdateDraw

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MinusFieldMapMaskReserveUpdateDraw(params?, owner?)`.

### OneShotModelBindClearModelBind

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelBindClearModelBind(params?, owner?)`.

### OneShotModelBindSetBindActorHolder

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelBindSetBindActorHolder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorHolderKey` | string | in |  |
| `ActorHolderIndex` | int | in | `0` |
| `BindBoneName` | string | in |  |
| `RotOffset` | vec3 | in |  |
| `TransOffset` | vec3 | in |  |

### OneShotModelBindSetModelBind

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelBindSetModelBind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `BoneName` | string | in |  |
| `RotOffset` | vec3 | in |  |
| `TransOffset` | vec3 | in |  |
| `IsEntityBind` | bool | in | `1` |

### OneShotModelSetAlpha

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelSetAlpha(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Alpha` | float | in |  |

### OneShotModelSetMaterialVisibleWithMaterialIndex

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelSetMaterialVisibleWithMaterialIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ModelAccessIndex` | int | in | `0` |
| `MaterialIndex` | int | in | `0` |
| `IsVisible` | bool | in | `0` |

### OneShotModelSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### OneShotModelUnitSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelUnitSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |
| `ModelAccessIndex` | int | in | `0` |

### OneShotMoveAppOpenWindow

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MoveAppOpenWindow(params?, owner?)`.

### OneShotMoveCtrlSeqChangeMeleeAttackRanges

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MoveCtrlSeqChangeMeleeAttackRanges(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in |  |

### OneShotMultiModelBindAddParent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MultiModelBindAddParent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParentActor` | ptr | in |  |
| `Slot` | int | in |  |

### OneshotModelExtensionSetModelTerrainTexture

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ModelExtensionSetModelTerrainTexture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrainMaterial` | int | in | `0` |

### OneshotMutableActorConnectToActorHolderBossVehicle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.MutableActorConnectToActorHolderBossVehicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `RequestedID` | ptr | in |  |

### QueryMakeMatrixFromFrontUp

Query. `game.query.MakeMatrixFromFrontUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Front` | vec3 | in |  |
| `Up` | vec3 | in |  |
| `IgnoreError` | bool | in | `0` |
| `Mat33F` | ptr | out |  |

### QueryMakeMatrixFromUpFront

Query. `game.query.MakeMatrixFromUpFront(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Front` | vec3 | in |  |
| `Up` | vec3 | in |  |
| `IgnoreError` | bool | in | `0` |
| `Mat33F` | ptr | out |  |

### QueryMappingInput

Query. `game.query.MappingInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `InputMin` | float | in |  |
| `InputMax` | float | in |  |
| `OutputMin` | float | in |  |
| `OutputMax` | float | in |  |
| `Output` | float | out |  |

### QueryMasterBeamBGDeleteCheck

Query. `game.query.MasterBeamBGDeleteCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `HitPoint` | vec3 | out |  |

### QueryMat33AndTransToMat34

Query. `game.query.Mat33AndTransToMat34(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `Vector` | vec3 | in |  |
| `Mat34F` | ptr | out |  |

### QueryMathfClamp2

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | fixed |  |
| `Max` | float | fixed |  |
| `F32` | float | in |  |

### QueryMathrad2deg

Query. `game.query.Mathrad2deg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### QueryMatrix33fToVoidPtr

Query. `game.query.Matrix33fToVoidPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `VoidPtr` | ptr | out |  |

### QueryMatrix34fSetAxisRotation

Query. `game.query.Matrix34fSetAxisRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Axis` | vec3 | in |  |
| `AngleRad` | float | in |  |
| `Mat34F` | ptr | out |  |

### QueryMatrix34fident

Query. `game.query.Matrix34fident(params?, owner?)`.

### QueryMemoryHasComponent

Query. `game.query.MemoryHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasComponent` | bool | out |  |

### QueryMergeFallTarGetLinkAreaMergeTarTransceiverID

Query. `game.query.MergeFallTarGetLinkAreaMergeTarTransceiverID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `TransceiverID` | ptr | out |  |

### QueryMergeTarCalcRotateForNomal

Query. `game.query.MergeTarCalcRotateForNomal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | in |  |
| `Rotate` | vec3 | out |  |

### QueryMiasmaSwarmGetIsTimeAppearDisappear

Query. `game.query.MiasmaSwarmGetIsTimeAppearDisappear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTimeAppear` | bool | out |  |
| `IsTimeDisappear` | bool | out |  |

### QueryMiasmaSwarmGetStateInfo

Query. `game.query.MiasmaSwarmGetStateInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionState` | int | out |  |
| `isFindTargetInWander` | bool | out |  |
| `DiscoverTargetAnyTentacle` | bool | out |  |
| `isFindTargetInHiding` | bool | out |  |
| `isTentaclesDiedAndDisappearedAll` | bool | out |  |
| `IsTentaclesAbandonedAll` | bool | out |  |
| `IsLostTargetInMoveToTarget` | bool | out |  |
| `getFrameOutOfTerritoryTarget` | float | out |  |
| `IsForceDisappearInReturnToHomePositoin` | bool | out |  |
| `IsFoundPlayerOnce` | bool | out |  |

### QueryMiasmaSwarmGetTagetInfo

Query. `game.query.MiasmaSwarmGetTagetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFoundTarget` | bool | out |  |

### QueryMiasmaSwarmIsTentaclesDead

Query. `game.query.MiasmaSwarmIsTentaclesDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryMiasmaTentacleGetRequestFromSwarm

Query. `game.query.MiasmaTentacleGetRequestFromSwarm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestToTentacle` | int | out |  |

### QueryMiasmaTentacleGetSwarmInfo

Query. `game.query.MiasmaTentacleGetSwarmInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionState` | int | out |  |
| `IsOverNoticeCountDiscoverTarget` | bool | out |  |
| `AlertedTargetAnyTentacle` | bool | out |  |
| `IsOverAlertCountAlertTarget` | bool | out |  |
| `IsAllAlertedTentacles` | bool | out |  |
| `IsDamagedMiasmaSwarm` | bool | out |  |
| `IsDowned` | bool | out |  |
| `IsDownedTentaclesAll` | bool | out |  |
| `IsDownedTentaclesAny` | bool | out |  |
| `IsEnableAttack` | bool | out |  |
| `IsEnableHoldAttackEachTentacle` | bool | out |  |
| `IsDiedTentaclesAll` | bool | out |  |

### QueryMiasmaTentacleGetSwarmState

Query. `game.query.MiasmaTentacleGetSwarmState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionState` | int | out |  |
| `IsAssignedChasePlayer` | bool | out |  |

### QueryMiasmaTentacleIsWaitingAbandon

Query. `game.query.MiasmaTentacleIsWaitingAbandon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryMiddleBossGoronBulletIsHitAnyEntity

Query. `game.query.MiddleBossGoronBulletIsHitAnyEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHitAny` | bool | out |  |
| `IsHitFlyVehicle` | bool | out |  |

### QueryMiddleBossGoronGetCurrentShootModeParam

Query. `game.query.MiddleBossGoronGetCurrentShootModeParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `CurShootMode` | int | out |  |
| `PreOpeBaseTime` | float | out |  |
| `PreOpeRandTime` | float | out |  |
| `ShootStartWaitTime` | float | out |  |
| `ExecTime` | float | out |  |
| `DefaultShootNumX` | int | out |  |
| `DefaultShootNumY` | int | out |  |
| `DefaultShootSpace` | float | out |  |
| `DefaultScatterMaxDistance` | float | out |  |
| `DefaultShootAddAngle` | float | out |  |
| `DefaultIsShootImmediate` | bool | out |  |
| `PredictShootNumX` | int | out |  |
| `PredictShootNumY` | int | out |  |
| `PredictShootSpace` | float | out |  |
| `PredictScatterMaxDistance` | float | out |  |
| `PredictShootAddAngle` | float | out |  |
| `PredictIsShootImmediate` | bool | out |  |
| `Gravity` | float | out |  |
| `ParentRootPos` | vec3 | out |  |
| `BattleStartAltitude` | float | out |  |
| `CameraShakeYDir` | vec3 | out |  |
| `CameraShakeImpactRange` | float | out |  |
| `CameraShakePower` | float | out |  |
| `CameraShakeLoopEndCount` | int | out |  |
| `CameraShakePattern` | int | out |  |

### QueryMiddleBossGoronGetDestroyedNestNum

Query. `game.query.MiddleBossGoronGetDestroyedNestNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | out |  |

### QueryModelBindIsBound

Query. `game.query.ModelBindIsBound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBound` | bool | out |  |

### QueryModelBindIsBoundByActor

Query. `game.query.ModelBindIsBoundByActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryModelGetBoneLocalMatrix

Query. `game.query.ModelGetBoneLocalMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `Mat34F` | ptr | out |  |
| `Scale` | vec3 | out |  |

### QueryModelGetBoneMatrix34f

Query. `game.query.ModelGetBoneMatrix34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | fixed |  |
| `IsIgnoreNotBoneExistsError` | bool | fixed |  |
| `IsValid` | bool | out |  |
| `Mat34F` | ptr | out |  |

### QueryModelGetBoneMatrix34fByPlug

Query. `game.query.ModelGetBoneMatrix34fByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreNotBoneExistsError` | bool | fixed |  |
| `BoneName` | string | in |  |
| `IsValid` | bool | out |  |
| `Mat34F` | ptr | out |  |

### QueryModelSearchBoneIndex

Query. `game.query.ModelSearchBoneIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `BoneIndex` | int | out |  |

### QueryModelSearchMaterialIndex

Query. `game.query.ModelSearchMaterialIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ModelAccessIndex` | int | in | `0` |
| `MaterialName` | string | in |  |
| `IsValidMaterialIndex` | bool | out |  |
| `MaterialIndex` | int | out |  |

### QueryMogurudoCalcBasicAttackDirectionAngle

Query. `game.query.MogurudoCalcBasicAttackDirectionAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DirectionAngle` | float | out |  |

### QueryMogurudoCalcJumpPosition

Query. `game.query.MogurudoCalcJumpPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ClampAttackMinXZ` | float | in |  |
| `ClampAttackMiaxZ` | float | in |  |
| `JumpStartPos` | vec3 | in |  |
| `DistanceToJumpMaxHeightPos` | float | out |  |
| `JumpDestinationPos` | vec3 | out |  |

### QueryMogurudoCalcPressFrontPosition

Query. `game.query.MogurudoCalcPressFrontPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ClampAttackMinXZ` | float | in |  |
| `ClampAttackMaxXZ` | float | in |  |
| `JumpStartPos` | vec3 | in |  |
| `DistanceOffsetFromTarget` | float | in |  |
| `DistanceToJumpMaxHeightPos` | float | out |  |
| `JumpDestinationPos` | vec3 | out |  |

### QueryMogurudoCheckExhaleSpaceByShapeCast

Query. `game.query.MogurudoCheckExhaleSpaceByShapeCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryMtx34fsetMultTranslationLocal

Query. `game.query.Mtx34fsetMultTranslationLocal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `Vector` | vec3 | in |  |

### QueryMulVec3fByActorRotMatrix

Query. `game.query.MulVec3fByActorRotMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | vec3 | in |  |
| `Output` | vec3 | out |  |
