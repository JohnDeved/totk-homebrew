<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Set

200 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteSetASRate

Execute. `game.execute.SetASRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUndoOnLeave` | bool | fixed |  |
| `ASRate` | float | in |  |
| `ASSlot` | int | in | `0` |

### ExecuteSetASRateApproach

Execute. `game.execute.SetASRateApproach(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnLeaveReturn` | bool | fixed |  |
| `InitRate` | float | in |  |
| `TargetRate` | float | in |  |
| `ASSlot` | int | in | `0` |
| `ApproachRate` | float | in |  |

### ExecuteSetAngVelToFrontDir

Execute. `game.execute.SetAngVelToFrontDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessRotEnd` | bool | fixed |  |
| `FrontDir` | vec3 | in |  |
| `AngVelLimit` | float | in |  |

### ExecuteSetBBBoolIsRougeLightningTutoMode

Execute. `game.execute.SetBBBoolIsRougeLightningTutoMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSubstanceBody` | bool | in | `0` |

### ExecuteSetBGMFrameCountToASBB

Execute. `game.execute.SetBGMFrameCountToASBB(params?, owner?)`.

### ExecuteSetBellSLinkProperty

Execute. `game.execute.SetBellSLinkProperty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleThreshold` | float | in |  |
| `MoveThreshold` | float | in |  |

### ExecuteSetBossOrderDesiredPos

Execute. `game.execute.SetBossOrderDesiredPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidBossOrder` | bool | in | `0` |
| `DesiredPos` | vec3 | in |  |

### ExecuteSetBossOrderToBlackboard

Execute. `game.execute.SetBossOrderToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BossOrderType` | int | in |  |

### ExecuteSetBusySageNotAttack

Execute. refused: it has member objects its constructor makes.

### ExecuteSetDirectionSpStepRate

Execute. `game.execute.SetDirectionSpStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventSlowType` | int | in |  |

### ExecuteSetDisableSunCamPosForTimeline

Execute. `game.execute.SetDisableSunCamPosForTimeline(params?, owner?)`.

### ExecuteSetDungeonBossGoronFrontToBlackboard

Execute. `game.execute.SetDungeonBossGoronFrontToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoronBossFront` | int | in |  |

### ExecuteSetEnableButtonHitTest

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsEnable` | bool | in | `0` |
| `InitialNodeName` | string | in |  |

### ExecuteSetEnableCarryBoxDrawForPouchPlayer

Execute. `game.execute.SetEnableCarryBoxDrawForPouchPlayer(params?, owner?)`.

### ExecuteSetForceAvoid

Execute; reads its owner (an actor: `"player"`). `game.execute.SetForceAvoid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceAvoid` | bool | in | `0` |

### ExecuteSetForceDisableDarkness

Execute. `game.execute.SetForceDisableDarkness(params?, owner?)`.

### ExecuteSetForceDisableWaterSpecularBoost

Execute. `game.execute.SetForceDisableWaterSpecularBoost(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Intensity` | float | in |  |

### ExecuteSetForceGuard

Execute; reads its owner (an actor: `"player"`). `game.execute.SetForceGuard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceGuard` | bool | in | `0` |

### ExecuteSetGameDataBase

Execute. `game.execute.SetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### ExecuteSetGameDataEnum

Execute. `game.execute.SetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### ExecuteSetInterestEmitType

Execute. `game.execute.SetInterestEmitType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnLeaveReturn` | bool | fixed |  |
| `InterestEmitType` | int | in |  |

### ExecuteSetInterestTargetFromPerceiveData

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `IsIgnoreInterestTarget` | bool | in | `0` |
| `StrongInterestType` | int | in |  |
| `IsOverrideBallon` | bool | in | `0` |

### ExecuteSetIsAboveBossWeaknessHintVoice

Execute. `game.execute.SetIsAboveBossWeaknessHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAboveBossWeakness` | bool | in | `0` |

### ExecuteSetIsDeadlyAttackHintVoice

Execute. `game.execute.SetIsDeadlyAttackHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDeadlyAttack` | bool | in | `0` |

### ExecuteSetKeyCrystalObserverTransceiverId

Execute. `game.execute.SetKeyCrystalObserverTransceiverId(params?, owner?)`.

### ExecuteSetLODParentFromLink

Execute. `game.execute.SetLODParentFromLink(params?, owner?)`.

### ExecuteSetLiftedBattleEnemyData

Execute. `game.execute.SetLiftedBattleEnemyData(params?, owner?)`.

### ExecuteSetMessageDataForInvestigate

Execute. `game.execute.SetMessageDataForInvestigate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsNoticeNoise` | bool | in | `0` |

### ExecuteSetMessageDataForReturnFromDamage

Execute. `game.execute.SetMessageDataForReturnFromDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SenderPos` | vec3 | in |  |
| `AttackerActorLink` | ptr | in |  |
| `IsFearTarget` | bool | in | `0` |

### ExecuteSetMessageDataForTargetDiscovered

Execute. `game.execute.SetMessageDataForTargetDiscovered(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TargetEmitterID` | ptr | in |  |
| `IsForceDiscover` | bool | in | `0` |
| `IsMaskTarget` | bool | in | `0` |

### ExecuteSetMiasmaAreaAlphaFade

Execute. `game.execute.SetMiasmaAreaAlphaFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartAlpha` | float | in |  |
| `EndAlpha` | float | in |  |
| `Ratio` | float | in |  |

### ExecuteSetModelBindMatrix

Execute. `game.execute.SetModelBindMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | in |  |

### ExecuteSetModelWarpEffect

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | float | in |  |
| `WarpEffectSetType` | int | in |  |

### ExecuteSetNonStructGameDataBase

Execute. `game.execute.SetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |

### ExecuteSetNonStructGameDataFloat

Execute. `game.execute.SetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### ExecuteSetNonStructGameDataInt

Execute. `game.execute.SetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | int | in | `0` |

### ExecuteSetOrderAttackForward

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHitWallOrCliff` | bool | in | `0` |
| `ResultForward` | vec3 | in |  |
| `IsFrontWallOrCliff` | bool | in | `0` |

### ExecuteSetPauseAttackIntervalLocal

Execute. `game.execute.SetPauseAttackIntervalLocal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseInterval` | int | in | `30` |

### ExecuteSetReachableEqupmentFromPerceptionListBBHandle

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForDynamicCutting` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `System` |
| `IsAutoUpdate` | bool | in | `1` |
| `IsExecute` | bool | out |  |
| `BBKey` | string | fixed |  |
| `CheckBaseWeapon` | bool | fixed |  |
| `UpdateBBKey` | string | fixed |  |
| `SearchDist` | float | in |  |
| `NoTargetBowAvoidTargetDist` | float | in |  |
| `TargetAvoidTargetDist` | float | in |  |
| `IsIgnoreBow` | bool | in | `0` |

### ExecuteSetReachableTargetFromPerceptionList

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForDynamicCutting` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `System` |
| `IsAutoUpdate` | bool | in | `1` |
| `IsExecute` | bool | out |  |

### ExecuteSetReachableTargetFromPerceptionListBBHandle

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForDynamicCutting` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `System` |
| `IsAutoUpdate` | bool | in | `1` |
| `IsExecute` | bool | out |  |
| `BBKey` | string | fixed |  |

### ExecuteSetReachableTargetFromPerceptionListBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForDynamicCutting` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `System` |
| `IsAutoUpdate` | bool | in | `1` |
| `IsExecute` | bool | out |  |

### ExecuteSetReceivedMessageToBlackboard

Execute. `game.execute.SetReceivedMessageToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |

### ExecuteSetRescueEventResultToBlackboard

Execute. `game.execute.SetRescueEventResultToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RescueEventResult` | int | in |  |

### ExecuteSetRideSeatOffset

Execute. `game.execute.SetRideSeatOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Offset` | ptr | in |  |

### ExecuteSetRideSeatOffsetToDir

Execute. `game.execute.SetRideSeatOffsetToDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDir` | vec3 | in |  |

### ExecuteSetRiderMoveRequestParam

Execute. `game.execute.SetRiderMoveRequestParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetPos` | bool | fixed |  |
| `IsSetDist` | bool | fixed |  |
| `IsSetHeight` | bool | fixed |  |
| `Position` | vec3 | in |  |
| `DesiredDist` | float | in |  |
| `DesiredHeight` | float | in |  |

### ExecuteSetRidingControlStickToASBB

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBName` | string | fixed |  |

### ExecuteSetRotAndPosAsCamera

Execute. `game.execute.SetRotAndPosAsCamera(params?, owner?)`.

### ExecuteSetRotAndPosAsPlayer

Execute. `game.execute.SetRotAndPosAsPlayer(params?, owner?)`.

### ExecuteSetSageBattleReleaseBusyRequest

Execute. `game.execute.SetSageBattleReleaseBusyRequest(params?, owner?)`.

### ExecuteSetSageStableStatus

Execute. `game.execute.SetSageStableStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | in | `0` |

### ExecuteSetSkyFogDensityLow

Execute. `game.execute.SetSkyFogDensityLow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Density` | float | in |  |

### ExecuteSetSkyVisible

Execute. `game.execute.SetSkyVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SkyPrefabBaseName` | string | in |  |
| `SkyPrefabBaseName1` | string | in |  |

### ExecuteSetStrafeDir

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in |  |
| `RotLimit` | float | in |  |

### ExecuteSetTarSecretStoneProperty

Execute. `game.execute.SetTarSecretStoneProperty(params?, owner?)`.

### ExecuteSetTargetDirectRegularly

Execute. `game.execute.SetTargetDirectRegularly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetInfo` | ptr | in |  |

### ExecuteSetTrolleyRailConstraint

Execute. `game.execute.SetTrolleyRailConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `Position` | vec3 | in |  |
| `Tangent` | vec3 | in |  |
| `BreakThreshold` | float | in |  |
| `SkipAddToWorldConstraint` | bool | in |  |

### ExecuteSetTrolleyTurntableConstraint

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `IsRemovedConstraintTrig` | bool | out |  |

### ExecuteSetUseEquipmentPipe

Execute. `game.execute.SetUseEquipmentPipe(params?, owner?)`.

### ExecuteSetUseSageSkillFlagToMgr

Execute. `game.execute.SetUseSageSkillFlagToMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | bool | in | `0` |

### ExecuteSetZonauGolemWeaponTypeToBlackboard

Execute. `game.execute.SetZonauGolemWeaponTypeToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ZonauGolemWeaponType` | [ZonauGolemWeaponType](../enums.md#zonaugolemweapontype) | in | `SmallSword` |

### OnShotSetSoldGoodsFor3DShop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSoldGoodsFor3DShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotSetAIScheduleIsFlying

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetAIScheduleIsFlying(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | in | `0` |

### OneShotSetActorHomePosAndRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetActorHomePosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |
| `IsRayCastAndGround` | bool | in | `0` |
| `RayCastDist` | float | in |  |

### OneShotSetAlbumSelectAdditionalTargetActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetAlbumSelectAdditionalTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AdditionalTargetActor` | string | in |  |

### OneShotSetAutoCloseHeartGaugeForProMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetAutoCloseHeartGaugeForProMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAutoClose` | bool | in | `0` |

### OneShotSetBokoblinBasketRespawnSurmountNumGmd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetBokoblinBasketRespawnSurmountNumGmd(params?, owner?)`.

### OneShotSetBuddySage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetBuddySage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneShotSetCarryableMainFieldToMinusField

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetCarryableMainFieldToMinusField(params?, owner?)`.

### OneShotSetClothConstraintTypeForOunce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetClothConstraintTypeForOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in | `0` |

### OneShotSetCraftSignboardReward

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetCraftSignboardReward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RewardNumber` | int | in | `0` |
| `RewardName` | string | out |  |

### OneShotSetDisableImpactIntensityToOtherAutoReset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDisableImpactIntensityToOtherAutoReset(params?, owner?)`.

### OneShotSetDisplayEnergyGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDisplayEnergyGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplayEnergyGauge` | bool | in | `0` |
| `IsDisplayExEnergyGauge` | bool | in | `0` |

### OneShotSetDisplayHeartGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDisplayHeartGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplayHeartGauge` | bool | in | `0` |
| `IsDisplayHeartGaugeExtra` | bool | in | `0` |
| `IsDisplayAtLT` | bool | in | `1` |

### OneShotSetDisplayStaminaGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDisplayStaminaGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplayStaminaGauge` | bool | in | `0` |
| `IsDisplayExStaminaGauge` | bool | in | `0` |
| `EventName` | int | in |  |

### OneShotSetDoActionAttentionValidFLag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDoActionAttentionValidFLag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InvalidUser` | int | in |  |
| `Flag` | bool | in | `0` |

### OneShotSetDugeonLocationToScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDugeonLocationToScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SmallDungeonName` | string | in |  |

### OneShotSetDungeonNoInKeyCrystal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDungeonNoInKeyCrystal(params?, owner?)`.

### OneShotSetEnableEnvMapAndSkyOcclusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableEnvMapAndSkyOcclusion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `ApplyToSkyOcclusion` | bool | in | `1` |

### OneShotSetEnableMiasmaRenderer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableMiasmaRenderer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotSetEnableNextMessageDialogChoiceNumber

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableNextMessageDialogChoiceNumber(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxNum` | int | in | `1` |
| `MaxSelectBtnIndex` | int | in | `1` |

### OneShotSetEnableNextMessageDialogChoiceNumberFor3DShop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableNextMessageDialogChoiceNumberFor3DShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxNum` | int | in | `1` |
| `MaxSelectBtnIndex` | int | in | `1` |
| `IsEnable` | bool | in | `0` |

### OneShotSetEnablePouchPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnablePouchPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `ActorName` | string | in |  |

### OneShotSetEnableRuntimeCapture

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableRuntimeCapture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `Reason` | int | in |  |

### OneShotSetEnableShowFloatRecordUpdate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableShowFloatRecordUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinishedFirstTake` | string | in |  |
| `FloatBestScore` | string | in |  |

### OneShotSetEnableShowRecordUpdate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableShowRecordUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinishedFirstTake` | string | in |  |
| `IntBestScore` | string | in |  |

### OneShotSetEnergy

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExtraEnergy` | float | in |  |

### OneShotSetEnergyGaugeMax

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnergyGaugeMax(params?, owner?)`.

### OneShotSetFootprintIsDead

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetFootprintIsDead(params?, owner?)`.

### OneShotSetForbidEnergyGaugeMax

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetForbidEnergyGaugeMax(params?, owner?)`.

### OneShotSetForceDisappearNoticeUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetForceDisappearNoticeUI(params?, owner?)`.

### OneShotSetForceJumpCancel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetForceJumpCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotSetGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### OneShotSetGameDataBinary

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataBinary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |
| `Size` | int | in | `0` |

### OneShotSetGameDataBool

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | in | `0` |

### OneShotSetGameDataEnum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### OneShotSetGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | in |  |

### OneShotSetGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in | `0` |

### OneShotSetGraphicsSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGraphicsSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HighQualityDepthShadow` | bool | in | `1` |

### OneShotSetHadPlayerInteraction

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetHadPlayerInteraction(params?, owner?)`.

### OneShotSetHouseShopMaster

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetHouseShopMaster(params?, owner?)`.

### OneShotSetInstanceNameSameAsParent

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChancel` | bool | in | `0` |

### OneShotSetIsAllowCalcSkipDisagreementWithChild

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsAllowCalcSkipDisagreementWithChild(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAgreement` | bool | fixed |  |

### OneShotSetIsEnableNavMeshCheck

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsEnableNavMeshCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotSetIsOpenLocationIfInMainEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsOpenLocationIfInMainEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | in | `0` |

### OneShotSetIsResident

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsResident(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsResident` | bool | in | `0` |

### OneShotSetIsSpecialPowerUser

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsSpecialPowerUser(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSpecialPowerUser` | bool | in | `0` |

### OneShotSetIsZonauSageRiddenModeForMgr

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsZonauSageRiddenModeForMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |

### OneShotSetKeyCrystalObserverTransceiverId

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetKeyCrystalObserverTransceiverId(params?, owner?)`.

### OneShotSetLayerVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLayerVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `IsVisible` | bool | in | `0` |

### OneShotSetLife

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Life` | int | in | `0` |
| `ExtraLife` | int | in | `0` |
| `BreakLife` | int | in | `0` |

### OneShotSetLifeAndMaxLife

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Life` | int | in | `0` |
| `ExtraLife` | int | in | `0` |
| `BreakLife` | int | in | `0` |
| `MaxLife` | int | in | `0` |

### OneShotSetLiftedBattleEnemyData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLiftedBattleEnemyData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftedBattleState` | int | in |  |

### OneShotSetLockNumDisplayExpectNum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLockNumDisplayExpectNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLock` | bool | in | `0` |

### OneShotSetLockShopMenuTotalNum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLockShopMenuTotalNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLock` | bool | in | `0` |

### OneShotSetMapChallengeFocusMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMapChallengeFocusMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotSetMaterialVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMaterialVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ModelAccessIndex` | int | in | `0` |
| `MaterialName` | string | in |  |
| `IsVisible` | bool | in | `0` |

### OneShotSetMeasureType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMeasureType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MeasureType` | int | in |  |

### OneShotSetMemoryActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMemoryActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryActor` | ptr | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `EatItem` |

### OneShotSetMemoryActorWithTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMemoryActorWithTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryActor` | ptr | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `OriginallyPossession` |
| `Time` | int | in | `-1` |

### OneShotSetMessageLogDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMessageLogDisable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in | `1` |

### OneShotSetMessageStringToScreen

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `TextBoxID` | string | in |  |
| `MessageLabel` | string | in |  |

### OneShotSetMessageToMessageDemoScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMessageToMessageDemoScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageLabel` | string | in |  |

### OneShotSetModelUnitVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetModelUnitVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |
| `SearchKey` | string | in |  |

### OneShotSetNonStructGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |

### OneShotSetNonStructGameDataBool

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | bool | in | `0` |

### OneShotSetNonStructGameDataEnum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### OneShotSetNonStructGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### OneShotSetNonStructGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | int | in | `0` |

### OneShotSetNonStructGameDataString16

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### OneShotSetNonStructGameDataString32

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### OneShotSetNonStructGameDataString64

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### OneShotSetNonStructGameDataUInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### OneShotSetNonStructGameDataVector3

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | in |  |

### OneShotSetNpcVoiceFarMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNpcVoiceFarMode(params?, owner?)`.

### OneShotSetNumDisplayAutoFocus

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNumDisplayAutoFocus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAuto` | bool | in | `0` |
| `SpecialDeal` | int | in |  |
| `MessageID` | string | in |  |
| `Label1` | int | in | `0` |
| `Label1Type` | int | in |  |
| `Label2` | int | in | `0` |
| `Label2Type` | int | in |  |
| `Label3` | int | in | `0` |
| `Label3Type` | int | in |  |

### OneShotSetNumDisplayForcus

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetNumDisplayForcus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in |  |

### OneShotSetOnlyModelVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetOnlyModelVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### OneShotSetOwnedHorseListPattern

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetOwnedHorseListPattern(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pattern` | string | in |  |

### OneShotSetOwnedHorseListTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetOwnedHorseListTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetGameData` | string | in |  |
| `TargetIndex` | int | in | `-1` |
| `IsUpgrade` | bool | in | `0` |

### OneShotSetParasailPatternSelectUIIsShowGuide

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetParasailPatternSelectUIIsShowGuide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShowGuide` | bool | in | `1` |

### OneShotSetParasailPatternSelectUIOpenForPatternMotifMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetParasailPatternSelectUIOpenForPatternMotifMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpenForPatternMotifMode` | bool | in | `0` |

### OneShotSetPlayerStatusVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetPlayerStatusVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### OneShotSetReqeustSetLocationalLightParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetReqeustSetLocationalLightParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationalLightName` | string | in |  |
| `Color` | vec3 | in |  |
| `Intensity` | float | in |  |
| `TransitionFrameNum` | int | in | `0` |

### OneShotSetReverseRecorderEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetReverseRecorderEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `EnableEffect` | int | in |  |
| `Scale` | float | in |  |

### OneShotSetSageIsForbidBattleInterrupt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSageIsForbidBattleInterrupt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotSetSageSkillCoolTime

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSageSkillCoolTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | float | in |  |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneShotSetSageSoulSummonOn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSageSoulSummonOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotSetScreenVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetScreenVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsVisible` | bool | in | `0` |

### OneShotSetShopMaster

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetShopMaster(params?, owner?)`.

### OneShotSetShopType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetShopType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShopType` | string | in |  |

### OneShotSetShortenCreateRadiusExceptMiasmaSwarm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetShortenCreateRadiusExceptMiasmaSwarm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotSetSpotBgmCaveFilterEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSpotBgmCaveFilterEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotSetStamina

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExtraStamina` | float | in |  |

### OneShotSetTargetGameDataToHeartGaugeDemoScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTargetGameDataToHeartGaugeDemoScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |

### OneShotSetTerrainShapeResolution

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTerrainShapeResolution(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrainSceneName` | string | in |  |
| `TerrainShapeResolution` | int | in | `0` |

### OneShotSetTulinSageSkillState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTulinSageSkillState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `State` | int | in |  |

### OneShotSetVisibleHeartGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetVisibleHeartGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplayHeartGauge` | bool | in | `0` |

### OneShotSetVisibleStaminaGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetVisibleStaminaGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplayHeartGauge` | bool | in | `0` |

### OneShotSetVolatileGeneralPurposeFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetVolatileGeneralPurposeFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotSetWeakPointEyeBossRito

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetWeakPointEyeBossRito(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsApplyOnlyPlayerAttack` | bool | in | `0` |

### OneshotSetChallengeFollowerPriorityTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetChallengeFollowerPriorityTarget(params?, owner?)`.

### OneshotSetClothKeepBoneLength

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetClothKeepBoneLength(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneshotSetDiffuseAttenuate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetDiffuseAttenuate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MultiplyValue` | float | in |  |

### OneshotSetEnableHandIKExternalTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetEnableHandIKExternalTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsOn` | bool | in | `0` |

### OneshotSetExtraStaminaLeaveExcess

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExtraStamina` | int | in | `0` |

### OneshotSetFadeTypeToEventFade

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetFadeTypeToEventFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Color` | int | in |  |
| `Length` | int | in |  |

### OneshotSetGamebalanceeAdjustmentDataDamageAdd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGamebalanceeAdjustmentDataDamageAdd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Add` | int | in | `0` |

### OneshotSetGamebalanceeAdjustmentDataDamageRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGamebalanceeAdjustmentDataDamageRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | in |  |

### OneshotSetGoremheadPosIntegrator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGoremheadPosIntegrator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |
| `Vector` | vec3 | in |  |

### OneshotSetInputSystemClusterIDToSweep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetInputSystemClusterIDToSweep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `InputActor` | ptr | in |  |

### OneshotSetIsForbidShieldWaste

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsForbidShieldWaste(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### OneshotSetIsSageWhistleByMove

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsSageWhistleByMove(params?, owner?)`.

### OneshotSetIsVisitNestAccepted

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsVisitNestAccepted(params?, owner?)`.

### OneshotSetLODDisableCounter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLODDisableCounter(params?, owner?)`.

### OneshotSetLookIKPauseEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetLookIKPauseEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneshotSetMainEntityForwardToCharacon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMainEntityForwardToCharacon(params?, owner?)`.

### OneshotSetMassScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMassScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### OneshotSetMemoryTgHitWeaponActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMemoryTgHitWeaponActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckDamageAttr` | bool | in | `1` |
| `DamageAttr` | int | in |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |

### OneshotSetMessageAdditionalChoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetMessageAdditionalChoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChoiceLabel5` | int | in | `0` |
| `ChoiceLabel6` | int | in | `0` |

### OneshotSetOctarockWigDamagePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetOctarockWigDamagePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WigDamagePos` | vec3 | in |  |

### OneshotSetOneShotActionSeqContainerKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetOneShotActionSeqContainerKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in |  |

### OneshotSetPerceptionForceAllowSageTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetPerceptionForceAllowSageTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### OneshotSetPerceptionSageSkillUse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetPerceptionSageSkillUse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### OneshotSetRelocateOrder

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetRelocateOrder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceDeleteHorse` | bool | in | `0` |
| `ForceDeleteObstacle` | bool | in | `0` |

### OneshotSetSageLightOrbColState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetSageLightOrbColState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### OneshotSetScaleGameModelCtrl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetScaleGameModelCtrl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### OneshotSetTargetSystemGroupID

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTargetSystemGroupID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneshotSetTargetToMemory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTargetToMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |

### OneshotSetTreeFruitOnTree

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetTreeFruitOnTree(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnTree` | bool | in | `0` |

### QuerySetAppearHiddenKorokEventRequestArg

Query. refused: it has member objects its constructor makes.

### QuerySetCookingEventRequestArg

Query. refused: it has member objects its constructor makes.

### QuerySetEventRequestArg

Query. refused: it has member objects its constructor makes.

### QuerySetGetEventRequestArg

Query. refused: it has member objects its constructor makes.

### QuerySetGroundGrawlPosTarget

Query. `game.query.SetGroundGrawlPosTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `BasePos` | vec3 | in |  |
| `ValidYDist` | float | in |  |
| `UsingTargetHeight` | float | in |  |
| `IsCheckWall` | bool | in | `0` |
| `ProofCheckPos` | vec3 | in |  |
| `BaseTargetPos` | vec3 | in |  |
| `IsCheckProof` | bool | in | `0` |
| `Output` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QuerySetReadableMemoEventRequestArg

Query. refused: it has member objects its constructor makes.

### QuerySetSmallDungeonAccessEventRequestArg

Query. refused: it has member objects its constructor makes.

### SetGeneralCounter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetGeneralCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | in |  |
| `NumKey` | string | in |  |

### SetIsAttackMotion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetIsAttackMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | fixed |  |
