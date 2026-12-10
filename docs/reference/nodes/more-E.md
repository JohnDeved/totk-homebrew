<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-E

60 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteEffectCameraImprovedAccuracySet

Execute. `game.execute.EffectCameraImprovedAccuracySet(params?, owner?)`.

### ExecuteEffectCloudDisableTimeline

Execute. `game.execute.EffectCloudDisableTimeline(params?, owner?)`.

### ExecuteEffectDisableFluidEffect

Execute. `game.execute.EffectDisableFluidEffect(params?, owner?)`.

### ExecuteElectricBallReflect

Execute. `game.execute.ElectricBallReflect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRefrect` | bool | out |  |

### ExecuteEmitNoiseAction

Execute. `game.execute.EmitNoiseAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnlyEmitNoiseOnNoiseHoldEvent` | bool | in | `0` |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### ExecuteEmitXlinkBossRitoWeakPoint

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChase` | bool | in | `0` |

### ExecuteEnemyBaseUtilitySimultaneous

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteEnemyCalcFreezeOnSleep

Execute; reads its owner (an actor: `"player"`). `game.execute.EnemyCalcFreezeOnSleep(params?, owner?)`.

### ExecuteEnemyCaveMasterJump

Execute. `game.execute.EnemyCaveMasterJump(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrawRayCastDebug` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `MinMoveDistance` | float | in |  |
| `MaxSpeed` | float | in |  |
| `TargetYUp` | vec3 | in |  |
| `ConsiderWallAngle` | float | in |  |
| `IsJump` | bool | in | `0` |
| `ForwardCheckDistance` | float | in |  |
| `ReachedDistance` | float | in |  |

### ExecuteEnemyCommonSearchShieldFromPerception

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchRange` | float | fixed |  |
| `TargetAvoidTargetDist` | float | fixed |  |
| `NoTargetShieldAvoidTargetDist` | float | fixed |  |
| `ForceTargetCampShieldRange` | float | fixed |  |

### ExecuteEnemyCommonSetSearchEquipmentRadius

Execute. `game.execute.EnemyCommonSetSearchEquipmentRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchRadiusKey` | string | fixed |  |
| `SearchWeaponRadius` | float | fixed |  |
| `SearchShieldRadius` | float | fixed |  |

### ExecuteEnemyCoopWriteBlackboardReceiveMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteEnemyLikeLikeMetaAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteEnemyLookoutAreaUpdate

Execute. `game.execute.EnemyLookoutAreaUpdate(params?, owner?)`.

### ExecuteEnemyNoticeArea

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Interval` | float | fixed |  |
| `SensorControllerName` | string | fixed |  |
| `SensorBodyName` | string | fixed |  |
| `IsInArea` | bool | in | `0` |

### ExecuteEntrustOutsideOwnedHorse

Execute. `game.execute.EntrustOutsideOwnedHorse(params?, owner?)`.

### ExecuteEquipStandControl

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurState` | int | out |  |
| `IsAimByPlayerWithBow` | bool | out |  |

### ExecuteExpandFireField_Drake_Large_Mass

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `RayCastTryMax` | int | fixed |  |
| `RetryDoesntHit` | bool | fixed |  |
| `ScaleFrame` | float | in |  |
| `ScaleFramePlay` | float | in |  |
| `DefaultAddScaleValue` | float | in |  |
| `RadialShapeCastLength` | float | in |  |
| `ShapeCastStartOffsetLength` | float | in |  |
| `LanchDirLimit` | float | in |  |
| `NormalDirLimit` | float | in |  |
| `ShapeCastStartOffset` | vec3 | in |  |
| `IgniteFireNumOneFrame` | int | in | `0` |

### ExecuteExterminatorDeleteActor

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotEffectCameraImprovedAccuracySet

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EffectCameraImprovedAccuracySet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Flag` | bool | in | `0` |

### OneShotEffectCloudDisplayControl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EffectCloudDisplayControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Display` | bool | in | `1` |

### OneShotEffectELinkHiddenSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EffectELinkHiddenSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAdd` | bool | in | `1` |
| `ActorName` | string | in |  |
| `KeyName` | string | in |  |

### OneShotEffectNearestArrowEmitXLink

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EffectNearestArrowEmitXLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XLinkKey` | string | in |  |

### OneShotEmitDungeonMessageVoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EmitDungeonMessageVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `MessageLabel` | string | in |  |

### OneShotEmitReactionRagdollLand

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EmitReactionRagdollLand(params?, owner?)`.

### OneShotEmphasizeMapIcon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EmphasizeMapIcon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetIconType` | int | in |  |
| `TargetIconName` | string | in |  |

### OneShotEnableAreaCullingEvenDuringEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnableAreaCullingEvenDuringEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreLODDisableOfAIPauseForEvent` | bool | in | `0` |

### OneShotEnableConstraintsWithElevator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnableConstraintsWithElevator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetPos` | vec3 | fixed |  |
| `OffsetAngleXZ` | float | fixed |  |
| `Actor` | ptr | in |  |

### OneShotEnableConstraintsWithVehicle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnableConstraintsWithVehicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransOffset` | vec3 | in |  |
| `RotOffset` | vec3 | in |  |

### OneShotEnemyAllChemicalSwitch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnemyAllChemicalSwitch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalPowerOn` | bool | in | `0` |

### OneShotEnemyBossSetOrderType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnemyBossSetOrderType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BossOrderType` | int | in |  |
| `ClearGroupData` | bool | in | `0` |

### OneShotEnemyChemicalSwitch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnemyChemicalSwitch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalPowerOn` | bool | in | `0` |
| `ConditionChmObjIndex` | int | in | `0` |

### OneShotEnemyHandleCreateEffectAndFadeIn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnemyHandleCreateEffectAndFadeIn(params?, owner?)`.

### OneShotEnergyBankCheckAndSetSubstituteEnergy

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnergyBankCheckAndSetSubstituteEnergy(params?, owner?)`.

### OneShotEnergyGaugeMgrStartAbyssZonauGearOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnergyGaugeMgrStartAbyssZonauGearOff(params?, owner?)`.

### OneShotEquipActiveEquipmentFromPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipActiveEquipmentFromPouch(params?, owner?)`.

### OneShotEquipAndAttachmentByLevelSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EquipAndAttachmentByLevelSensor(params?, owner?)`.

### OneShotEraseTBoxPauseMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EraseTBoxPauseMask(params?, owner?)`.

### OneShotErrorAi

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ErrorAi(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `message` | string | in |  |

### OneShotExpandPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ExpandPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | int | in |  |

### OneshotEmitXLinkAndSetmtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EmitXLinkAndSetmtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetByPos` | bool | fixed |  |
| `SetByMtx` | bool | fixed |  |
| `XLinkKeyName` | string | in |  |
| `CallELink` | bool | in | `0` |
| `CallSLink` | bool | in | `0` |
| `Position` | vec3 | in |  |
| `Scale` | vec3 | in |  |
| `Matrix` | ptr | in |  |

### OneshotEnableCalcSkip

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnableCalcSkip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `disable` | bool | in | `0` |

### OneshotEnterGameSafetySection

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EnterGameSafetySection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameSafetySetting` | string | in |  |

### OneshotEraseActorsAroundAnchor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EraseActorsAroundAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |
| `Height` | float | in |  |
| `IsExcludePlacedAroundAnchor` | bool | in | `0` |
| `IsEraseNPC` | bool | in | `0` |

### OneshotExcludeNextTalkChoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ExcludeNextTalkChoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChoiceExcludeGameData1` | string | in |  |
| `ChoiceExcludeGameData2` | string | in |  |
| `ChoiceExcludeGameData3` | string | in |  |
| `ChoiceExcludeGameData4` | string | in |  |
| `ChoiceExcludeGameData5` | string | in |  |
| `IsInvertGameData1` | bool | in | `0` |
| `IsInvertGameData2` | bool | in | `0` |
| `IsInvertGameData3` | bool | in | `0` |
| `IsInvertGameData4` | bool | in | `0` |
| `IsInvertGameData5` | bool | in | `0` |

### QueryEQSFindIdealPositionForFleeing

Query. `game.query.EQSFindIdealPositionForFleeing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FleeBasePos` | vec3 | in |  |
| `FleeDir` | vec3 | in |  |
| `FleeTargetPos` | vec3 | in |  |
| `SearchRadius` | float | in |  |
| `ResultIsValid` | bool | out |  |
| `Result` | vec3 | out |  |

### QueryEnableChangeMasterSwordTrueForm

Query. `game.query.EnableChangeMasterSwordTrueForm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | bool | out |  |

### QueryEnemyCalcBokoblinUnarmedAttackSpeed

Query. `game.query.EnemyCalcBokoblinUnarmedAttackSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxAttackSpeedMpf` | float | fixed |  |
| `AfterPunchReturnDistance` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `IsAfterPunch` | bool | in | `0` |
| `SpeedMpf` | float | out |  |

### QueryEnemyGameSpecialInfoMgrIsAnySageUseSkill

Query. `game.query.EnemyGameSpecialInfoMgrIsAnySageUseSkill(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoMineru` | bool | in | `0` |
| `IsAnySageUseSkill` | bool | out |  |

### QueryEnemyGetBossOrderData

Query. `game.query.EnemyGetBossOrderData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `BossPerceiveData` | ptr | out |  |
| `BossOrderType` | int | out |  |
| `BattleTargetInfo` | ptr | out |  |
| `DesiredPosition` | vec3 | out |  |
| `NextBrainVerb` | int | out |  |

### QueryEnemyGetHomeOrNestPositionAndRotation

Query. `game.query.EnemyGetHomeOrNestPositionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |

### QueryEnemyGetSelfBossOrderData

Query. `game.query.EnemyGetSelfBossOrderData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BossOrderType` | int | out |  |
| `GroupSize` | int | out |  |

### QueryEqipmentUserIsOnSubType

Query. `game.query.EqipmentUserIsOnSubType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `SubType` | [SubType](../enums.md#subtype) | in | `Blunt` |
| `IsOn` | bool | out |  |

### QueryExclusiveDisjunction

Query. `game.query.ExclusiveDisjunction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | bool | in | `0` |
| `ValueB` | bool | in | `0` |
| `Result` | bool | out |  |

### QueryExistEventStarter

Query. `game.query.ExistEventStarter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Exist` | bool | out |  |

### QueryExitSmallDungeonDestinationStartPos

Query. `game.query.ExitSmallDungeonDestinationStartPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | string | out |  |
| `IsValid` | bool | out |  |

### QueryExpandAutoBuilderDraftData

Query. `game.query.ExpandAutoBuilderDraftData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Content` | string | out |  |

### QueryExpandNearestTreasureMapData

Query. `game.query.ExpandNearestTreasureMapData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Content` | string | out |  |
| `Trans` | vec3 | out |  |
| `InstanceID` | string | out |  |

### QueryExpandTreasureMapData

Query. `game.query.ExpandTreasureMapData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Content` | string | out |  |
| `Trans` | vec3 | out |  |
| `InstanceID` | string | out |  |
| `InstanceIDU64` | ptr | out |  |

### QueryeeSwarmLevelFlyUpDownMoveLookTgtAnglerVel

Query. `game.query.eeSwarmLevelFlyUpDownMoveLookTgtAnglerVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActPos` | vec3 | in |  |
| `GrUp` | vec3 | in |  |
| `RotSpeed` | float | in |  |
| `AnglerVel` | vec3 | out |  |
