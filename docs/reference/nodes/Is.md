<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Is

213 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteIsRescueCheckInEscapeNPC

Execute. `game.execute.IsRescueCheckInEscapeNPC(params?, owner?)`.

### ExecuteIsScraShoot

Execute. `game.execute.IsScraShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCharge` | bool | in | `0` |
| `IsSpearCharge` | bool | in | `0` |
| `IsSmallSwordCharge` | bool | in | `0` |
| `IsLargeSwordCharge` | bool | in | `0` |
| `IsRodOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |
| `IsScraShoot` | bool | out |  |

### IsQueryCctJumpRequested

Query. `game.query.IsQueryCctJumpRequested(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Wanted` | bool | out |  |
| `NotWanted` | bool | out |  |

### QueryIsAcceptLaveDamage

Query. `game.query.IsAcceptLaveDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAccept` | bool | out |  |

### QueryIsActionVerbDamageReaction

Query. `game.query.IsActionVerbDamageReaction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIncludeChemical` | bool | fixed |  |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |
| `IsDamageReaction` | bool | out |  |

### QueryIsActionVerbTargetPosInRange

Query. `game.query.IsActionVerbTargetPosInRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZ` | bool | fixed |  |
| `ResultInvalidTarget` | bool | fixed |  |
| `Dist` | float | in |  |
| `Slot` | int | in |  |
| `IsReach` | bool | out |  |

### QueryIsActiveBaseEquipmentAtSensor

Query. `game.query.IsActiveBaseEquipmentAtSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryIsActorEqualOrInclude

Query. `game.query.IsActorEqualOrInclude(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorA` | string | in |  |
| `ActorB` | string | in |  |
| `IsEqual` | bool | out |  |
| `IsInclude` | bool | out |  |

### QueryIsActorFaceToTarget

Query. `game.query.IsActorFaceToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AntiChatteringRatioIn` | float | fixed |  |
| `AntiChatteringRatioOut` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `Angle` | float | in |  |
| `Bool` | bool | out |  |

### QueryIsActorHolderEmpty

Query. `game.query.IsActorHolderEmpty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsAffiliationFromActorLink

Query. `game.query.IsAffiliationFromActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLinkBase` | ptr | in |  |
| `ActorBaseLink` | ptr | in |  |
| `Affinity` | int | in |  |
| `Result` | bool | out |  |

### QueryIsAfterBloodyMoonDay

Query. `game.query.IsAfterBloodyMoonDay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isIgnoreEventCondition` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryIsAllowChemicalExpandOnLifeDepleted

Query. `game.query.IsAllowChemicalExpandOnLifeDepleted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAllow` | bool | out |  |

### QueryIsAnyExistAliveMemoryActor

Query. `game.query.IsAnyExistAliveMemoryActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in |  |
| `AnyExistAlive` | bool | out |  |

### QueryIsArrowShootLineOK

Query. `game.query.IsArrowShootLineOK(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `CheckLength` | float | in |  |
| `IsOK` | bool | out |  |

### QueryIsAssassinWarpNearHome

Query. `game.query.IsAssassinWarpNearHome(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsToNearHome` | bool | out |  |

### QueryIsAttachKeyCrystal

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlacementType` | int | in |  |
| `IsAttach` | bool | out |  |
| `isDetachReserve` | bool | out |  |

### QueryIsAttachKeyCrystalWeakPoint

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttach` | bool | out |  |
| `isDetachReserve` | bool | out |  |

### QueryIsAttached

Query; reads its owner (an actor: `"player"`). `game.query.IsAttached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachedArrowCharging

Query. `game.query.IsAttachedArrowCharging(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachedAttachmentActor

Query. `game.query.IsAttachedAttachmentActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttachedAttachmentActor` | bool | out |  |

### QueryIsAttachedCombinedEquipment

Query. `game.query.IsAttachedCombinedEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachedDynamicEquipment

Query; reads its owner (an actor: `"player"`). `game.query.IsAttachedDynamicEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachedEquipmentDrawn

Query. `game.query.IsAttachedEquipmentDrawn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachmentInThrowBox

Query. `game.query.IsAttachmentInThrowBox(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttachmentModelReplaced

Query. `game.query.IsAttachmentModelReplaced(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsAttackedByPartyPriorityTarget

Query. `game.query.IsAttackedByPartyPriorityTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttacked` | bool | out |  |
| `AttackLink` | ptr | out |  |

### QueryIsBBNavimeshHandleIsSearching

Query. `game.query.IsBBNavimeshHandleIsSearching(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBKey` | string | fixed |  |
| `IsUsing` | bool | out |  |
| `IsFinish` | bool | out |  |
| `Result` | int | out |  |

### QueryIsBadWeatherForNpc

Query. `game.query.IsBadWeatherForNpc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContainSnow` | bool | in | `1` |
| `value` | bool | out |  |

### QueryIsBattleFromDrawnOnly

Query; reads its owner (an actor: `"player"`). `game.query.IsBattleFromDrawnOnly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsBattleGoronBoss

Query. `game.query.IsBattleGoronBoss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsBattlePriorityTargetModeModule

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | out |  |
| `IsAttack` | bool | out |  |

### QueryIsBloodyMoonDay

Query. `game.query.IsBloodyMoonDay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isIgnoreEventCondition` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryIsBossBokoblinPatrol

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPatrol` | bool | out |  |

### QueryIsBrainVerbAttributeOn

Query; reads its owner (an actor: `"player"`). `game.query.IsBrainVerbAttributeOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Attr` | int | in |  |
| `IsOn` | bool | out |  |

### QueryIsBumperStrongHitFromIntegrator

Query. `game.query.IsBumperStrongHitFromIntegrator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IntegratorActor` | ptr | in |  |
| `IsBumperStrongHit` | bool | out |  |

### QueryIsCancelBokoblinOrderAttack

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckHit` | bool | fixed |  |
| `IsCheckWeapon` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `FinRadius` | float | in |  |
| `LoopCancelFrame` | float | in |  |
| `LoopCancelRandomFrame` | float | in |  |
| `IsHitStartAnim` | bool | in | `0` |
| `IsWallHit` | bool | in | `0` |
| `IsCliff` | bool | in | `0` |
| `CliffCancelFrame` | float | in |  |
| `IsCancel` | bool | out |  |

### QueryIsCancelBokoblinSpinAttack

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckHit` | bool | fixed |  |
| `IsCheckWeapon` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `FinRadius` | float | in |  |
| `LoopCancelFrame` | float | in |  |
| `LoopCancelRandomFrame` | float | in |  |
| `IsHitStartAnim` | bool | in | `0` |
| `IsWallHit` | bool | in | `0` |
| `IsCliff` | bool | in | `0` |
| `CliffCancelFrame` | float | in |  |
| `IsCancel` | bool | out |  |

### QueryIsCarryMode

Query. `game.query.IsCarryMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCarryMode` | bool | out |  |

### QueryIsChangedEquipForPouchPlayer

Query. `game.query.IsChangedEquipForPouchPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |
| `IsChanged` | bool | out |  |

### QueryIsConditionHidingInGround

Query. `game.query.IsConditionHidingInGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHidingGround` | bool | out |  |

### QueryIsConfuseElementDamage

Query. `game.query.IsConfuseElementDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConfuseElementDamage` | bool | out |  |

### QueryIsControlStickCombined

Query. `game.query.IsControlStickCombined(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |
| `IsCombined` | bool | out |  |
| `isValid` | bool | out |  |

### QueryIsCreateForDynamicCapture

Query. `game.query.IsCreateForDynamicCapture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsCreateZombieDefenseFinish

Query. `game.query.IsCreateZombieDefenseFinish(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsCreatedByDrop

Query. `game.query.IsCreatedByDrop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsCreatedByPouchMgr

Query. `game.query.IsCreatedByPouchMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsCrushOrDamagedBossRitoWeakPointCover

Query. `game.query.IsCrushOrDamagedBossRitoWeakPointCover(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Damaged` | bool | out |  |
| `CrushOrDamaged` | bool | out |  |

### QueryIsCrushedDeath

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCrushed` | bool | out |  |

### QueryIsCurrentTimeInSpecifiedTimeRange

Query. `game.query.IsCurrentTimeInSpecifiedTimeRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartTime` | int | in | `0` |
| `EndTme` | int | in | `0` |
| `IsInRange` | bool | out |  |

### QueryIsDamagedFromSageFromExternalDamageCalculator

Query. `game.query.IsDamagedFromSageFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsDamagedThinFilmBoardHitStepRate

Query. `game.query.IsDamagedThinFilmBoardHitStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDamaged` | bool | out |  |

### QueryIsDeseiredOrShootableState

Query. `game.query.IsDeseiredOrShootableState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableState` | int | in |  |
| `IsOn` | bool | out |  |

### QueryIsDigEnemy

Query. `game.query.IsDigEnemy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDig` | bool | out |  |
| `DigTargetActorPosition` | vec3 | out |  |

### QueryIsDropWeaponOnDie

Query. `game.query.IsDropWeaponOnDie(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsDroppedByShooter

Query. `game.query.IsDroppedByShooter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsDroppedShootable

Query. `game.query.IsDroppedShootable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsEnableChallengeFollowPos

Query. `game.query.IsEnableChallengeFollowPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### QueryIsEnableUpgradeHorse

Query. `game.query.IsEnableUpgradeHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelectHorseIndex` | int | in | `-1` |
| `SelectHorseStatus` | ptr | in |  |
| `IsEnableUpgrade` | bool | out |  |
| `IsStatusMax` | bool | out |  |

### QueryIsEnabledFollowerFormation

Query. `game.query.IsEnabledFollowerFormation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsEquipArmorEnhanced

Query. `game.query.IsEquipArmorEnhanced(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsEquipmentUserPlayerShieldSurfing

Query. `game.query.IsEquipmentUserPlayerShieldSurfing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsEquippedDefaultArmor

Query. `game.query.IsEquippedDefaultArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StaticEquipmentSlot` | int | in |  |
| `Bool` | bool | out |  |

### QueryIsEquippedWithDyeableArmor

Query. `game.query.IsEquippedWithDyeableArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArmorType` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsEquippedWithDyedArmor

Query. `game.query.IsEquippedWithDyedArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArmorType` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsEventStarter

Query. `game.query.IsEventStarter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `IsCheckInstanceName` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryIsExchangeableOfCaveMasterMedalShop

Query. `game.query.IsExchangeableOfCaveMasterMedalShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExchangeable` | bool | out |  |

### QueryIsExistCookingMaterial

Query. `game.query.IsExistCookingMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### QueryIsExistDropTableForReason

Query. `game.query.IsExistDropTableForReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DropReason` | int | in |  |
| `IsExist` | bool | out |  |

### QueryIsExistGameClearSave

Query. `game.query.IsExistGameClearSave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### QueryIsExistInEquipmentStand

Query. `game.query.IsExistInEquipmentStand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsExistInGolemAttachment

Query. `game.query.IsExistInGolemAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsExist` | bool | out |  |

### QueryIsExistInPouch

Query. `game.query.IsExistInPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `Num` | int | in | `0` |
| `IsExcludeAttached` | bool | in | `0` |
| `IsExcludeAttachment` | bool | in | `1` |
| `IsExist` | bool | out |  |

### QueryIsExistInPouchForFood

Query. `game.query.IsExistInPouchForFood(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `Effect` | int | in |  |
| `Num` | int | in | `1` |
| `IsExist` | bool | out |  |
| `FirstIndex` | int | out |  |

### QueryIsExistInPouchForNpcGarden

Query. `game.query.IsExistInPouchForNpcGarden(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnoreCropActorName` | string | in |  |
| `IsExist` | bool | out |  |

### QueryIsExistLODParentFromLink

Query. `game.query.IsExistLODParentFromLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### QueryIsExistMemoryWithActorId

Query. `game.query.IsExistMemoryWithActorId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorId` | ptr | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in |  |
| `Bool` | bool | out |  |

### QueryIsExistMemoryWithPerception

Query. `game.query.IsExistMemoryWithPerception(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `PerceptionID` | ptr | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `Bool` | bool | out |  |

### QueryIsExistRegisteredHorseAny

Query. `game.query.IsExistRegisteredHorseAny(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsExistUpgradableHorse

Query. `game.query.IsExistUpgradableHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExistUpgradableHorse` | bool | out |  |

### QueryIsExistZonauGearInPerception

Query. `game.query.IsExistZonauGearInPerception(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Range` | float | in |  |
| `ValidAge` | float | in |  |
| `IsBetweenTargetOnly` | bool | in | `0` |
| `BetweenTargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `CheckWidth` | float | in |  |
| `CheckHorizontal` | bool | in | `0` |
| `Result` | bool | out |  |

### QueryIsFallAbyss

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFallAbyss` | bool | out |  |

### QueryIsFavoriteFoodActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsFavorite` | bool | out |  |

### QueryIsFindYunboRidableActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayerRiding` | bool | out |  |
| `ActorLinkBase` | ptr | out |  |
| `TargetPos` | vec3 | out |  |
| `VelocityDir` | vec3 | out |  |

### QueryIsFinishedCreateAllEquipment

Query; reads its owner (an actor: `"player"`). `game.query.IsFinishedCreateAllEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinished` | bool | out |  |

### QueryIsFinishedCurrentCommandASIgnoreLoopAnim

Query. `game.query.IsFinishedCurrentCommandASIgnoreLoopAnim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pertial` | string | in |  |
| `IsFinished` | bool | out |  |
| `IsLoopAnimation` | bool | out |  |

### QueryIsFinishedPopEquipmentFromPouch

Query. `game.query.IsFinishedPopEquipmentFromPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinished` | bool | out |  |

### QueryIsFinishedSageSkillCoolTime

Query; reads its owner (an actor: `"player"`). `game.query.IsFinishedSageSkillCoolTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsFirstValidBrainVerb

Query. `game.query.IsFirstValidBrainVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsFollowPlayer

Query. `game.query.IsFollowPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsFollowTargetStatus

Query. `game.query.IsFollowTargetStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `attr` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Attack` |
| `Bool` | bool | out |  |

### QueryIsFollowers

Query. `game.query.IsFollowers(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsForbidAttackPermissionTargetActor

Query. `game.query.IsForbidAttackPermissionTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsForbidAttackPermission` | bool | out |  |

### QueryIsForbidRangedAttack

Query. `game.query.IsForbidRangedAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsFrozenBreakDamage

Query. `game.query.IsFrozenBreakDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFrozenBreakDamage` | bool | out |  |

### QueryIsFullyRipenedFlintstone

Query. `game.query.IsFullyRipenedFlintstone(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RandomSeed0` | ptr | in |  |
| `RandomSeed1` | ptr | in |  |
| `RandomSeed2` | ptr | in |  |
| `RandomSeed3` | ptr | in |  |
| `FlintstonesNum` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryIsGeneralCounterEnd

Query; reads its owner (an actor: `"player"`). `game.query.IsGeneralCounterEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `IsEnd` | bool | out |  |

### QueryIsGetAdventureMemory

Query. `game.query.IsGetAdventureMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGet` | bool | out |  |

### QueryIsGetJustAvoidCheckLOS

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoid` | bool | out |  |
| `IsBackStep` | bool | out |  |
| `isSideStep` | bool | out |  |
| `Actor` | ptr | out |  |
| `SideCheckDist` | float | in |  |
| `BackCheckDist` | float | in |  |

### QueryIsGetJustAvoidData

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoid` | bool | out |  |
| `IsBackStep` | bool | out |  |
| `isSideStep` | bool | out |  |
| `Actor` | ptr | out |  |

### QueryIsGoronEyeRecoveredFromMiasma

Query. `game.query.IsGoronEyeRecoveredFromMiasma(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsHitAtBokoblinBasket

Query. `game.query.IsHitAtBokoblinBasket(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAtHit` | bool | out |  |

### QueryIsHitBog

Query. `game.query.IsHitBog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsHitForbidAutoPlacementArea

Query. `game.query.IsHitForbidAutoPlacementArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsHitGroundCctRigidBody

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsHitGroundCctRigidBodyAndCowerNPC

Query. `game.query.IsHitGroundCctRigidBodyAndCowerNPC(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsHitTgHitToAtForFish

Query; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `TargetActorLink` | ptr | out |  |
| `TgHitPos` | vec3 | out |  |

### QueryIsHitWaterChemicalObj

Query. `game.query.IsHitWaterChemicalObj(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `HitPosition` | vec3 | out |  |

### QueryIsInCave

Query. `game.query.IsInCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CaveDist` | float | fixed |  |
| `IsInCave` | bool | out |  |

### QueryIsInEnemyLookoutArea

Query. `game.query.IsInEnemyLookoutArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInArea` | bool | out |  |

### QueryIsInOutWaterBase

Query. `game.query.IsInOutWaterBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLength` | float | in |  |
| `IsOut` | bool | out |  |
| `CheckDir` | vec3 | out |  |
| `CheckPos` | vec3 | out |  |

### QueryIsInSmallDungeon

Query. `game.query.IsInSmallDungeon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsInputActorCalc

Query. `game.query.IsInputActorCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryIsInputRequestPrefabIdIsValid

Query. `game.query.IsInputRequestPrefabIdIsValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestId` | ptr | in |  |
| `IsValid` | bool | out |  |

### QueryIsInvalidEmitterID

Query. `game.query.IsInvalidEmitterID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryIsLargeDungeonMapMode

Query. `game.query.IsLargeDungeonMapMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMode` | bool | out |  |

### QueryIsLifeValid

Query. `game.query.IsLifeValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsLikeLikeBurnEndWarp

Query. `game.query.IsLikeLikeBurnEndWarp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `Distance` | float | in |  |
| `IsWarp` | bool | out |  |

### QueryIsLikeLikeElectricBallShootCheck

Query. `game.query.IsLikeLikeElectricBallShootCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShoot` | bool | out |  |

### QueryIsLostChaseTargetActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LostSpeed` | float | fixed |  |
| `LeaveAngle` | float | fixed |  |
| `LostDist` | float | fixed |  |
| `CheckTerrorLiftable` | bool | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryIsLynelNoEntryArea

Query. `game.query.IsLynelNoEntryArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `IsLynelNoEntry` | bool | out |  |

### QueryIsMasterSwordHalfAwakening

Query. `game.query.IsMasterSwordHalfAwakening(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | bool | out |  |

### QueryIsMaxAllStatusHorse

Query. `game.query.IsMaxAllStatusHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMaxAllStatusHorse` | bool | out |  |

### QueryIsMineruCantParry

Query. `game.query.IsMineruCantParry(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Cant` | bool | out |  |

### QueryIsMinigameWingOnLandOrInWater

Query. `game.query.IsMinigameWingOnLandOrInWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsModelBindParentIsBurned

Query. `game.query.IsModelBindParentIsBurned(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsModelBindParentIsRiderAndNotRiding

Query. `game.query.IsModelBindParentIsRiderAndNotRiding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsNarrowGround

Query. `game.query.IsNarrowGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNarrow` | bool | out |  |

### QueryIsNearDungeonBossRitoThornsToPlayer

Query. `game.query.IsNearDungeonBossRitoThornsToPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NearDistance` | float | fixed |  |
| `PlayerPos` | vec3 | in |  |
| `IsNear` | bool | out |  |

### QueryIsNearSageDown

Query. `game.query.IsNearSageDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |
| `IsNear` | bool | out |  |

### QueryIsNeedNumDisplayForShop

Query. `game.query.IsNeedNumDisplayForShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedNumDisplay` | bool | out |  |

### QueryIsNoASPlayed

Query; reads its owner (an actor: `"player"`). `game.query.IsNoASPlayed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `IsNoAS` | bool | out |  |

### QueryIsNoFollowSage

Query. `game.query.IsNoFollowSage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsNoPopUp

Query. `game.query.IsNoPopUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsNoPopUpPos

Query. `game.query.IsNoPopUpPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryIsNoRainOrSnow

Query. `game.query.IsNoRainOrSnow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoFall` | bool | out |  |

### QueryIsNowRagdoll

Query. `game.query.IsNowRagdoll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRagdoll` | bool | out |  |

### QueryIsOnAttachedActorEquipmentUserActorTag

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagName` | string | in |  |
| `IsOn` | bool | out |  |

### QueryIsOnChemicalHeadGear

Query. `game.query.IsOnChemicalHeadGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsOnEquipmentUserActorTag

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagName` | string | in |  |
| `IsOn` | bool | out |  |

### QueryIsOnFaceNavimesh

Query. `game.query.IsOnFaceNavimesh(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsOnHitFlagGuardJust

Query. `game.query.IsOnHitFlagGuardJust(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReflected` | bool | out |  |

### QueryIsOnLynelNoEntryArea

Query. `game.query.IsOnLynelNoEntryArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | out |  |

### QueryIsOnRecentTalkFlag

Query. `game.query.IsOnRecentTalkFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFlagOn` | bool | out |  |

### QueryIsOutInWater

Query. `game.query.IsOutInWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLength` | float | in |  |
| `IsOut` | bool | out |  |
| `CheckDir` | vec3 | out |  |
| `CheckPos` | vec3 | out |  |

### QueryIsOwnedHorseFamiliarityChecked

Query. `game.query.IsOwnedHorseFamiliarityChecked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsOwnedHorseNear

Query. `game.query.IsOwnedHorseNear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | in |  |
| `Bool` | bool | out |  |

### QueryIsOwnedParasailPattern

Query. `game.query.IsOwnedParasailPattern(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsOwned` | bool | out |  |

### QueryIsPlayingHintVoice

Query. `game.query.IsPlayingHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsPlayingMainEvent

Query. `game.query.IsPlayingMainEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayingMainEvent` | bool | out |  |

### QueryIsPointInCylinder

Query. `game.query.IsPointInCylinder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShowDebug` | bool | fixed |  |
| `CheckPos` | vec3 | in |  |
| `CenterPos` | vec3 | in |  |
| `Radius` | float | in |  |
| `TopOffset` | float | in |  |
| `BottomOffset` | float | in |  |
| `Bool` | bool | out |  |

### QueryIsPouchExpandNumMax

Query. `game.query.IsPouchExpandNumMax(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | int | in |  |
| `IsMax` | bool | out |  |

### QueryIsPouchPlayerRotateMode

Query. `game.query.IsPouchPlayerRotateMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRotateMode` | bool | out |  |

### QueryIsPredationActor

Query. `game.query.IsPredationActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsPredation` | bool | out |  |

### QueryIsRaumiPartsPlayAttachedAS

Query. `game.query.IsRaumiPartsPlayAttachedAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RaumiParts` | int | in |  |
| `bool` | bool | out |  |

### QueryIsReactionInTheLava

Query. `game.query.IsReactionInTheLava(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LavaAbyssSinkLength` | float | fixed |  |
| `Bool` | bool | out |  |

### QueryIsReceiveLightningWaitEnd

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRecieved` | bool | out |  |

### QueryIsRequestSageSkillCancel

Query. `game.query.IsRequestSageSkillCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | out |  |

### QueryIsRequestTulinSageSkillCancelFlg

Query. `game.query.IsRequestTulinSageSkillCancelFlg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsRewardMemberPoint

Query. `game.query.IsRewardMemberPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AddType` | int | in |  |
| `Bool` | bool | out |  |

### QueryIsRidableAtHit

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAtHit` | bool | out |  |

### QueryIsRidableSpreadSupportActive

Query. `game.query.IsRidableSpreadSupportActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSupportActive` | bool | out |  |

### QueryIsRupee

Query. `game.query.IsRupee(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsRupee` | bool | out |  |

### QueryIsSageFollowMode

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsSageFollowSpecial

Query. `game.query.IsSageFollowSpecial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |
| `IsRequested` | bool | out |  |

### QueryIsSageOnGround

Query. `game.query.IsSageOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | out |  |

### QueryIsSageSoul

Query. `game.query.IsSageSoul(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsSageSoul` | bool | out |  |

### QueryIsSageUseStickX

Query. `game.query.IsSageUseStickX(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFollowMode` | bool | in | `0` |
| `IsUse` | bool | out |  |

### QueryIsSageUserPerceptionIsInsideSpherePlayingEvent

Query. `game.query.IsSageUserPerceptionIsInsideSpherePlayingEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | out |  |

### QueryIsSameChallengeStep

Query. `game.query.IsSameChallengeStep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `ChallengeStep` | string | in |  |
| `Bool` | bool | out |  |

### QueryIsShooterAllSleep

Query. `game.query.IsShooterAllSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsAllSleep` | bool | out |  |

### QueryIsShooterPreparedActorByNameHashAndIndex

Query. `game.query.IsShooterPreparedActorByNameHashAndIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ShootableIndex` | int | in | `0` |
| `IsPrepared` | bool | out |  |

### QueryIsShopSoldOut

Query. `game.query.IsShopSoldOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExcludeItemNotForSale` | bool | in | `1` |
| `IsSoldOut` | bool | out |  |

### QueryIsShopSoldOutFor3DShop

Query. `game.query.IsShopSoldOutFor3DShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckRebuyItemInPouch` | bool | in | `0` |
| `IsSoldOut` | bool | out |  |

### QueryIsSkipLightOrbInState

Query. `game.query.IsSkipLightOrbInState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `WithLightLine` | bool | out |  |

### QueryIsSmallKey

Query. `game.query.IsSmallKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsSmallKey` | bool | out |  |

### QueryIsSoldOutGoodsFor3DShop

Query. `game.query.IsSoldOutGoodsFor3DShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableReBuy` | bool | in | `0` |
| `ReBuyCondition` | int | in |  |
| `Bool` | bool | out |  |

### QueryIsSoulPowerUpBySoulPlus

Query. `game.query.IsSoulPowerUpBySoulPlus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | out |  |

### QueryIsStableWithoutBond

Query. `game.query.IsStableWithoutBond(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocityMax` | float | in |  |
| `Bool` | bool | out |  |

### QueryIsStopGeneralCounter

Query. `game.query.IsStopGeneralCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Name` | string | in |  |
| `IsStop` | bool | out |  |

### QueryIsSwiftAttack

Query. `game.query.IsSwiftAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsTagOnTarget

Query. `game.query.IsTagOnTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagName` | string | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryIsTargetAboveDungeonBossRitoWeakPoint

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckThorn` | bool | fixed |  |
| `ThornEntityControllerName` | string | fixed |  |
| `ThornEntityRigidBodyString` | string | fixed |  |
| `TargetPos` | vec3 | in |  |
| `XZDistance` | float | in |  |
| `WeakPointIndexHead` | int | in | `0` |
| `WeakPointBoneNameHead` | string | in |  |
| `WeakPointIndexAbdomen` | int | in | `0` |
| `WeakPointBoneNameAbdomen` | string | in |  |
| `WeakPointIndexTail` | int | in | `0` |
| `WeakPointBoneNameTail` | string | in |  |
| `IsAbove` | bool | out |  |

### QueryIsTargetActivePartyMember

Query. `game.query.IsTargetActivePartyMember(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsPartyMember` | bool | out |  |

### QueryIsTargetActorFrozen

Query. `game.query.IsTargetActorFrozen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryIsTargetActorValidNavMeshFace

Query. `game.query.IsTargetActorValidNavMeshFace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Result` | bool | out |  |

### QueryIsTargetActorValidNavMeshFaceForEnemyRiddenHorse

Query. `game.query.IsTargetActorValidNavMeshFaceForEnemyRiddenHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Result` | bool | out |  |

### QueryIsTargetAlive

Query. `game.query.IsTargetAlive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryIsTargetChanceTime

Query. `game.query.IsTargetChanceTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `Bool` | bool | out |  |

### QueryIsTargetClimb

Query. `game.query.IsTargetClimb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `IsClimb` | bool | out |  |

### QueryIsTargetEquipmentUserWeaponSlotByState

Query. `game.query.IsTargetEquipmentUserWeaponSlotByState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `WeaponSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `WeaponState` | [EquipmentState](../enums.md#equipmentstate) | in | `Unequiped` |
| `Bool` | bool | out |  |

### QueryIsTargetHaveActionVerbAttribute

Query. `game.query.IsTargetHaveActionVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `ActionVerbAttr` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Attack` |
| `IsOn` | bool | out |  |

### QueryIsTargetHaveBrainverbAttribute

Query; reads its owner (an actor: `"player"`). `game.query.IsTargetHaveBrainverbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `BrainVerbAttr` | int | in |  |
| `IsOn` | bool | out |  |

### QueryIsTargetInAttackMotion

Query. `game.query.IsTargetInAttackMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsInAttackMotion` | bool | out |  |

### QueryIsTargetInBeeAttackArea

Query. `game.query.IsTargetInBeeAttackArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ActorMatrix` | ptr | in |  |
| `SightHolizonLength` | float | in |  |
| `SightVerticalLow` | float | in |  |
| `SightVerticalHigh` | float | in |  |
| `SightAngle` | float | in |  |
| `IgnoreLength` | float | in |  |
| `LayerEntities` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `SubLayerEntities` | int | in |  |
| `IsTargetInSight` | bool | out |  |

### QueryIsTargetMemoryData

Query. `game.query.IsTargetMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `MemoryData` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryIsTargetPosValidNavMesh

Query. `game.query.IsTargetPosValidNavMesh(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTrigger` | bool | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Radius` | float | in |  |
| `Height` | float | in |  |
| `Bool` | bool | out |  |

### QueryIsTargetRidden

Query. `game.query.IsTargetRidden(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Index` | int | in | `0` |
| `IsRidden` | bool | out |  |

### QueryIsTargetSageTargetableState

Query. `game.query.IsTargetSageTargetableState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsTarget` | bool | out |  |

### QueryIsThroughCheckToSageTarget

Query. `game.query.IsThroughCheckToSageTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsTitleMuralEnable

Query. `game.query.IsTitleMuralEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### QueryIsTravelerNpc

Query. `game.query.IsTravelerNpc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTraveler` | bool | out |  |

### QueryIsTravelerWait

Query. `game.query.IsTravelerWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsTreeTrunkToLog

Query; reads its owner (an actor: `"player"`). `game.query.IsTreeTrunkToLog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsTrigMiasmaDamage

Query; reads its owner (an actor: `"player"`). `game.query.IsTrigMiasmaDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MiasmaLevelThreshold` | int | in | `2` |
| `Bool` | bool | out |  |

### QueryIsTulinSageSkillState

Query. `game.query.IsTulinSageSkillState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `State` | int | out |  |

### QueryIsUnderSageAirWall

Query. `game.query.IsUnderSageAirWall(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIsValidAlbumData

Query. `game.query.IsValidAlbumData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AlbumIndex` | int | in | `-1` |
| `IsValid` | bool | out |  |

### QueryIsValidIceEffect

Query. `game.query.IsValidIceEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryIsValidLinkConstraintRigidBody

Query. `game.query.IsValidLinkConstraintRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryIsVibrate

Query. `game.query.IsVibrate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVibrate` | bool | out |  |

### QueryIsZombieTeleportable

Query. `game.query.IsZombieTeleportable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTeleportable` | bool | out |  |

### QueryIsZonauGearAttachedDynamicEquipment

Query. `game.query.IsZonauGearAttachedDynamicEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `BindBoneName` | string | out |  |
