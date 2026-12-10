<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Equipment

97 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteEquipmentUserCheckGuardForRangeKeepMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGuardRunByAiming` | bool | fixed |  |
| `GuardKeepTime` | float | fixed |  |
| `NoGuardKeepTime` | float | fixed |  |

### ExecuteEquipmentUserRequestSetVisible

Execute. `game.execute.EquipmentUserRequestSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsVisible` | bool | in | `0` |

### ExecuteEquipmentUserSetBowChargeRate

Execute. `game.execute.EquipmentUserSetBowChargeRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BowChargeRate` | float | in |  |

### ExecuteEquipmentUserUpdateWasteShieldFlag

Execute. `game.execute.EquipmentUserUpdateWasteShieldFlag(params?, owner?)`.

### ExecuteEquipmentUserWaitCreationFinishedAll

Execute. `game.execute.EquipmentUserWaitCreationFinishedAll(params?, owner?)`.

### ExecuteEquipmentUserWeaponHitGroundShockwave

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableAfterAtCollision` | bool | fixed |  |
| `EnableTimeAfterAtCollition` | float | fixed |  |
| `ActorName` | string | in |  |
| `TargetScale` | float | in |  |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `DamageRate` | float | in |  |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `ShockWaveStrong` |
| `IsShootWaveOnRay` | bool | in | `0` |
| `RayRadiuse` | float | in |  |
| `RayThroughPos` | vec3 | in |  |

### OneShotEquipmentRodShooter

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootActorName` | string | in |  |
| `ShootPos` | vec3 | in |  |
| `ShootDir` | vec3 | in |  |
| `ExtraDamage` | int | in | `0` |
| `ExtraDamageRate` | float | in |  |
| `IsSetLayerSensorFromAffiliation` | bool | in | `0` |

### OneShotEquipmentSearchAndEmitFromDynamicEquipmentAttachment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentSearchAndEmitFromDynamicEquipmentAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |
| `Key` | string | in |  |

### OneShotEquipmentUnequipDynamicEquipment

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |

### OneShotEquipmentUserCancelShooter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserCancelShooter(params?, owner?)`.

### OneShotEquipmentUserEmitScraBuildRemoveEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserEmitScraBuildRemoveEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserEquipDynamicEquipment

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsSheathed` | bool | in | `0` |
| `IsGetDemo` | bool | in | `0` |

### OneShotEquipmentUserPrepareShooter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserPrepareShooter(params?, owner?)`.

### OneShotEquipmentUserRemoveDynamicEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRemoveDynamicEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |

### OneShotEquipmentUserRemoveStaticEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRemoveStaticEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |

### OneShotEquipmentUserRequestActivateWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestActivateWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserRequestAttachWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestAttachWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `TargetActorLink` | ptr | in |  |

### OneShotEquipmentUserRequestCancelSleepVisibleOffSheathedWeapon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCancelSleepVisibleOffSheathedWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserRequestChangeState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestChangeState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedDrawn` |

### OneShotEquipmentUserRequestCreateDynamicEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCreateDynamicEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |
| `EquipmentName` | string | in |  |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedDrawn` |
| `AttachmentName` | string | in |  |
| `EffectType` | int | in |  |
| `EffectValue` | int | in | `-1` |

### OneShotEquipmentUserRequestCreateDynamicEquipmentFromBB

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCreateDynamicEquipmentFromBB(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedDrawn` |

### OneShotEquipmentUserRequestCreateDynamicEquipmentIfUnequipped

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCreateDynamicEquipmentIfUnequipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |
| `EquipmentName` | string | in |  |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedSheathed` |
| `AttachmentName` | string | in |  |
| `IsPushedPouchAndSpecifiedEquipIndex` | bool | in | `0` |

### OneShotEquipmentUserRequestCreateStaticEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCreateStaticEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |
| `IsSearchEquipmentSlot` | bool | in | `0` |
| `EquipmentName` | string | in |  |

### OneShotEquipmentUserRequestCreateStaticEquipmentFromBB

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestCreateStaticEquipmentFromBB(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |

### OneShotEquipmentUserRequestDamage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |

### OneShotEquipmentUserRequestDeathAttachment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDeathAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `EmitScrabuildRemoveEffect` | bool | in | `0` |

### OneShotEquipmentUserRequestDetachWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDetachWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `TargetActorLink` | ptr | in |  |

### OneShotEquipmentUserRequestDrop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDrop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMemoryEquipment` | bool | fixed |  |
| `IsRequestPreserve` | bool | fixed |  |
| `IsSetWeaponDropFlag` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `DropVelocity` | vec3 | in |  |
| `DropPosOffset` | vec3 | in |  |

### OneShotEquipmentUserRequestDropAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDropAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMemoryEquipment` | bool | fixed |  |
| `DropAngularVelocityScale` | float | fixed |  |
| `IsRequestPreserve` | bool | fixed |  |
| `IsSetWeaponDropFlag` | bool | fixed |  |
| `DropSpeedXZMpf` | float | in |  |
| `DropSpeedYMpf` | float | in |  |
| `DropPosOffset` | vec3 | in |  |

### OneShotEquipmentUserRequestDropAllToKnockBackDirection

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestDropAllToKnockBackDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMemoryEquipment` | bool | fixed |  |
| `IsRequestPreserve` | bool | fixed |  |
| `IsSetWeaponDropFlag` | bool | fixed |  |
| `DropSpeedXZ` | float | in |  |
| `DropSpeedY` | float | in |  |

### OneShotEquipmentUserRequestInactiveAttachment

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserRequestResetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestResetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserRequestSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsVisible` | bool | in | `0` |

### OneShotEquipmentUserRequestSleepStaticEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestSleepStaticEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in |  |
| `IsRequestSleep` | bool | in | `1` |

### OneShotEquipmentUserRequestStaticEquipmentSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestStaticEquipmentSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StaticEquipmentSlot` | int | in |  |
| `IsVisible` | bool | in | `0` |

### OneShotEquipmentUserRequestThrow

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestThrow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreReductionOfShootRange` | bool | fixed |  |
| `IsMemoryEquipment` | bool | fixed |  |
| `IsRequestPreserve` | bool | fixed |  |
| `IsSetWeaponDropFlag` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `ThrowType` | int | in |  |
| `OverrideThrowSpeed` | float | in |  |
| `IsCalcThrowVelocityToReachTarget` | bool | in | `0` |
| `ThrowToReachTargetMaxSpeed` | float | in |  |
| `ThrowToReachTargetDesiredAngleDeg` | float | in |  |
| `ThrowToReachTargetMaxAngleDeg` | float | in |  |

### OneShotEquipmentUserResetActivateWaitRequest

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserResetActivateWaitRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserResetAttachWaitRequest

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserResetAttachWaitRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |

### OneShotEquipmentUserSetAttachReadySlot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserSetAttachReadySlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |

### OneShotEquipmentUserSetBowChargeRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserSetBowChargeRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BowChargeRate` | float | in |  |

### OneShotEquipmentUserSetJampFallAttack

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserSetJampFallAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotEquipmentUserSetLightningWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserSetLightningWait(params?, owner?)`.

### OneShotEquipmentUserShootShooterToTargetPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserShootShooterToTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsCalcStartPosToDown` | bool | in | `1` |
| `IsCheckRayCalcStartPosToDown` | bool | in | `0` |

### OneShotEquipmentUserSkyShootShooterToTargetActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserSkyShootShooterToTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlots` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneshotEquipmentUserRequestUpdateModelBindMtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserRequestUpdateModelBindMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Helmet` |

### OneshotEquipmentUserResetLightningWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipmentUserResetLightningWait(params?, owner?)`.

### QueryEquipmentGetAttachWeaponType

Query. `game.query.EquipmentGetAttachWeaponType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponType` | int | out |  |

### QueryEquipmentGetDynamicEquipmentSlot

Query. `game.query.EquipmentGetDynamicEquipmentSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | int | out |  |

### QueryEquipmentGetEquipWeaponType

Query. `game.query.EquipmentGetEquipWeaponType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponType` | int | out |  |

### QueryEquipmentGetHoldAnimationType

Query. `game.query.EquipmentGetHoldAnimationType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HoldAnimationType` | int | out |  |

### QueryEquipmentHasBowEquipped

Query. `game.query.EquipmentHasBowEquipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentHasShieldEquipped

Query. `game.query.EquipmentHasShieldEquipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShieldEquipped` | bool | out |  |

### QueryEquipmentHasWeaponEquipped

Query. `game.query.EquipmentHasWeaponEquipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWeaponEquipped` | bool | out |  |

### QueryEquipmentIsOwnerSage

Query. `game.query.EquipmentIsOwnerSage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserBuffFlag

Query. `game.query.EquipmentUserBuffFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Buff` | int | in |  |
| `Bool` | bool | out |  |

### QueryEquipmentUserCheckInputActorIsEquip

Query. `game.query.EquipmentUserCheckInputActorIsEquip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Bool` | bool | out |  |

### QueryEquipmentUserCheckIsAttached

Query. `game.query.EquipmentUserCheckIsAttached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Bool` | bool | out |  |

### QueryEquipmentUserCheckIsEquipped

Query. `game.query.EquipmentUserCheckIsEquipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Bool` | bool | out |  |

### QueryEquipmentUserCheckIsEquippedStatic

Query. `game.query.EquipmentUserCheckIsEquippedStatic(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |
| `Bool` | bool | out |  |

### QueryEquipmentUserGetAttachmentActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Actor` | ptr | out |  |
| `IsValid` | bool | out |  |
| `BaseProcId` | ptr | out |  |

### QueryEquipmentUserGetAttachmentActorTranceiverID

Query; reads its owner (an actor: `"player"`). `game.query.EquipmentUserGetAttachmentActorTranceiverID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `TranceiverID` | int | out |  |

### QueryEquipmentUserGetAttachmentActorType

Query; reads its owner (an actor: `"player"`). `game.query.EquipmentUserGetAttachmentActorType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `AttachmentActorType` | int | out |  |

### QueryEquipmentUserGetCurrentEquipmentState

Query. `game.query.EquipmentUserGetCurrentEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `EquipmentState` | int | out |  |

### QueryEquipmentUserGetDynamicEquipmentActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Actor` | ptr | out |  |

### QueryEquipmentUserGetDynamicEquipmentGameActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Actor` | ptr | out |  |

### QueryEquipmentUserGetEdgeZPos

Query. `game.query.EquipmentUserGetEdgeZPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `EdgeZPos` | vec3 | out |  |

### QueryEquipmentUserGetNPCValidEquipmentState

Query. `game.query.EquipmentUserGetNPCValidEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Bow` |
| `EquipmentState` | [EquipmentState](../enums.md#equipmentstate) | in | `EquipedDrawn` |
| `ValidEquipmentState` | int | out |  |

### QueryEquipmentUserGetStaticEquipmentGameActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in |  |
| `Actor` | ptr | out |  |

### QueryEquipmentUserGetWeaponPosAndRot

Query. `game.query.EquipmentUserGetWeaponPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryEquipmentUserGetWeaponRange

Query. `game.query.EquipmentUserGetWeaponRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponRangeType` | int | fixed |  |
| `WeaponRangeCalcMethod` | [WeaponRangeCalcMethod](../enums.md#weaponrangecalcmethod) | in | `Auto` |
| `WeaponRange` | float | out |  |

### QueryEquipmentUserGetWeaponRangeWithEquipmentSlot

Query. `game.query.EquipmentUserGetWeaponRangeWithEquipmentSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponRangeType` | int | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `WeaponRange` | float | out |  |

### QueryEquipmentUserGetWeaponTypeBySlot

Query. `game.query.EquipmentUserGetWeaponTypeBySlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `WeaponType` | int | out |  |

### QueryEquipmentUserHasComponent

Query. `game.query.EquipmentUserHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserHpMax

Query. `game.query.EquipmentUserHpMax(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsAtHit

Query. `game.query.EquipmentUserIsAtHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsHit` | bool | out |  |
| `IsGuard` | bool | out |  |
| `IsGuardJust` | bool | out |  |

### QueryEquipmentUserIsAttachCompleteFrame

Query. `game.query.EquipmentUserIsAttachCompleteFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsAttachedSpecialParts

Query. `game.query.EquipmentUserIsAttachedSpecialParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |
| `SpecialPartsCategory` | int | in |  |
| `IsAttached` | bool | out |  |

### QueryEquipmentUserIsChargingBow

Query. `game.query.EquipmentUserIsChargingBow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsCreatingReplaceAttachment

Query. `game.query.EquipmentUserIsCreatingReplaceAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsDead

Query. `game.query.EquipmentUserIsDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsEquipBasket

Query. `game.query.EquipmentUserIsEquipBasket(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEquiped` | bool | out |  |
| `IsSurmountShootWeapon` | bool | out |  |
| `ShootWeaponName` | string | out |  |
| `SurmountObjectNum` | int | out |  |

### QueryEquipmentUserIsEquipDynamicActorContainer

Query. `game.query.EquipmentUserIsEquipDynamicActorContainer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEquipped` | bool | out |  |
| `HasLiftableActors` | bool | out |  |
| `TransceiverID` | ptr | out |  |

### QueryEquipmentUserIsLightningWait

Query. `game.query.EquipmentUserIsLightningWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsOnWeaponSubType

Query. `game.query.EquipmentUserIsOnWeaponSubType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubType` | [SubType](../enums.md#subtype) | in |  |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsPlayingSpecificActionVerb

Query. `game.query.EquipmentUserIsPlayingSpecificActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | fixed |  |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsPouchActor

Query. `game.query.EquipmentUserIsPouchActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPouchActor` | bool | out |  |

### QueryEquipmentUserIsSearchAttachCandidateActorFrame

Query. `game.query.EquipmentUserIsSearchAttachCandidateActorFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserIsSetEquipmentSlot

Query. `game.query.EquipmentUserIsSetEquipmentSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in |  |
| `IsSet` | bool | out |  |

### QueryEquipmentUserIsSetStaticEquipmentSlot

Query. `game.query.EquipmentUserIsSetStaticEquipmentSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | in |  |
| `IsSet` | bool | out |  |

### QueryEquipmentUserIsShooterPrepared

Query. `game.query.EquipmentUserIsShooterPrepared(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPrepared` | bool | out |  |

### QueryEquipmentUserIsTgHit

Query. `game.query.EquipmentUserIsTgHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Helmet` |
| `IsHit` | bool | out |  |

### QueryEquipmentUserIsWeaponBurnable

Query. `game.query.EquipmentUserIsWeaponBurnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckAttachOnlyIfAttached` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsBurnable` | bool | out |  |

### QueryEquipmentUserIsWeaponBurning

Query. `game.query.EquipmentUserIsWeaponBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckAttachOnlyIfAttached` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsBurning` | bool | out |  |

### QueryEquipmentUserIsWeaponContactFire

Query. `game.query.EquipmentUserIsWeaponContactFire(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckAttachOnlyIfAttached` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsContactFire` | bool | out |  |

### QueryEquipmentUserIsWeaponWetting

Query. `game.query.EquipmentUserIsWeaponWetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckAttachOnlyIfAttached` | bool | fixed |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsWetting` | bool | out |  |

### QueryEquipmentUserShieldSurf

Query. `game.query.EquipmentUserShieldSurf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryEquipmentUserWeaponSlotByState

Query. `game.query.EquipmentUserWeaponSlotByState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `WeaponState` | [EquipmentState](../enums.md#equipmentstate) | in | `Unequiped` |
| `Bool` | bool | out |  |
