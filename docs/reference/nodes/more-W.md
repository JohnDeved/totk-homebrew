<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-W

103 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteWaitAlbumSelect

Execute. `game.execute.WaitAlbumSelect(params?, owner?)`.

### ExecuteWaitAutoCloseMessageDialog

Execute. `game.execute.WaitAutoCloseMessageDialog(params?, owner?)`.

### ExecuteWaitCloseAndUnloadScreen

Execute. `game.execute.WaitCloseAndUnloadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsUnloadRequest` | bool | in | `0` |

### ExecuteWaitCloseScreen

Execute. `game.execute.WaitCloseScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### ExecuteWaitCloseShortCutTreasureFull

Execute. `game.execute.WaitCloseShortCutTreasureFull(params?, owner?)`.

### ExecuteWaitColorVariationChange

Execute. `game.execute.WaitColorVariationChange(params?, owner?)`.

### ExecuteWaitCompleteMessageDialog

Execute. `game.execute.WaitCompleteMessageDialog(params?, owner?)`.

### ExecuteWaitCreateActor

Execute. `game.execute.WaitCreateActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWaitBaseProcRequestEmpty` | bool | in | `0` |

### ExecuteWaitDyeShopUIInput

Execute. refused: it has member objects its constructor makes.

### ExecuteWaitFinishAdventureMemoryDirection

Execute. `game.execute.WaitFinishAdventureMemoryDirection(params?, owner?)`.

### ExecuteWaitFinishPictureBookBuyDirection

Execute. `game.execute.WaitFinishPictureBookBuyDirection(params?, owner?)`.

### ExecuteWaitForActorPresence

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorFileName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `NeedNotCalcState` | bool | in | `0` |

### ExecuteWaitForActorPresenceCondition

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorFileName` | string | in |  |
| `GameDataFullName` | string | in |  |
| `PresenceFlagNegate` | bool | in | `0` |

### ExecuteWaitForDynamicSagePresence

Execute. `game.execute.WaitForDynamicSagePresence(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |

### ExecuteWaitForSageOnGround

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### ExecuteWaitForSageSkillFinish

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |

### ExecuteWaitFrameOrInput

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frames` | int | in | `0` |

### ExecuteWaitHouseShopUIInput

Execute. refused: it has member objects its constructor makes.

### ExecuteWaitInputTrue

Execute. `game.execute.WaitInputTrue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | bool | in | `0` |

### ExecuteWaitLoadScreen

Execute. `game.execute.WaitLoadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### ExecuteWaitOneUpdate

Execute. `game.execute.WaitOneUpdate(params?, owner?)`.

### ExecuteWaitOwnedHorseListInput

Execute. refused: it has member objects its constructor makes.

### ExecuteWaitOwnedHorseListInputForUpgrade

Execute. `game.execute.WaitOwnedHorseListInputForUpgrade(params?, owner?)`.

### ExecuteWaitParasailPatternSelect

Execute. `game.execute.WaitParasailPatternSelect(params?, owner?)`.

### ExecuteWaitPouchExpandDemoEnd

Execute. `game.execute.WaitPouchExpandDemoEnd(params?, owner?)`.

### ExecuteWaitShopUIInput

Execute. refused: it has member objects its constructor makes.

### ExecuteWaitStableNumDisplay

Execute. `game.execute.WaitStableNumDisplay(params?, owner?)`.

### ExecuteWaitUIButtonInput

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `String` | string | out |  |

### ExecuteWaterOctarockAnimDrivenModule

Execute. `game.execute.WaterOctarockAnimDrivenModule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveDir` | vec3 | out |  |

### ExecuteWaterOctarockInterruptCommonModule

Execute. `game.execute.WaterOctarockInterruptCommonModule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnlyBog` | bool | fixed |  |

### ExecuteWaterPumpSwitchAI

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |
| `Interval` | float | in |  |
| `Velocity` | vec3 | in |  |
| `BoneName` | string | in |  |
| `PosOffset` | vec3 | in |  |
| `PosCache` | vec3 | out |  |

### ExecuteWeakPointSleep

Execute. `game.execute.WeakPointSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeakPointSleep` | bool | in | `1` |

### ExecuteWheelSoundControl

Execute. `game.execute.WheelSoundControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleErrorGravity` | float | fixed |  |
| `IsEnableJudgeForward` | bool | fixed |  |
| `AngleErrorForward` | float | fixed |  |
| `IsEnableJudgeUp` | bool | fixed |  |
| `AngleErrorUp` | float | fixed |  |
| `IsOn` | bool | in | `0` |
| `SteeringSpeed` | float | in |  |

### ExecuteWildHorseCreate

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinTraverseDistance` | float | in |  |
| `MinHeightSub` | float | in |  |
| `CreateHorseDistance` | float | in |  |
| `CreateHorseHeightSub` | float | in |  |

### ExecuteWindGeneratorApplyImpulse

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PowerRate` | float | in |  |
| `ForwardDir` | vec3 | in |  |
| `HasWing` | bool | in | `0` |

### ExecuteWindGeneratorCalcWind

Execute. `game.execute.WindGeneratorCalcWind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WindMaxLength` | float | in |  |
| `MaxSpeed` | float | in |  |
| `IsProcWindChemical` | bool | in | `0` |
| `IsAutoCalcWindLength` | bool | in | `0` |
| `Mat34F` | ptr | out |  |
| `Speed` | float | out |  |
| `WindLength` | float | out |  |

### ExecuteWindGeneratorComputePowerRatio

Execute. `game.execute.WindGeneratorComputePowerRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |
| `PowerRate` | float | out |  |
| `HasWing` | bool | out |  |

### ExecuteWindmill

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartFrameRange` | float | in |  |
| `ASPlaySpeedMin` | float | in |  |
| `ASPlaySpeedMax` | float | in |  |
| `ASPlaySpeedMinWindPower` | float | in |  |
| `ASPlaySpeedMaxWindPower` | float | in |  |
| `IsTurnToWindDir` | bool | in |  |
| `TurnRate` | float | in |  |
| `IsEnableAutoAnimationMode` | bool | in |  |

### ExecuteWingForce

Execute. `game.execute.WingForce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularDampingYaw` | float | in |  |
| `LiftWeightRatio` | float | in |  |
| `WindResistanceY` | float | in |  |
| `GolemHeadLiftRate` | float | in |  |
| `IsGeneratingLiftForce` | bool | out |  |

### ExecuteWingSoundControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWorking` | bool | in | `0` |

### ExecuteWizzrobeMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `MaxSpeedMpsXZ` | float | fixed |  |
| `MaxSpeedMpsRise` | float | fixed |  |
| `MaxSpeedMpsDescent` | float | fixed |  |
| `MaxSpeedDpsRot` | float | fixed |  |
| `SpeedRotRatioPerFrame` | float | fixed |  |
| `FinLengthXZ` | float | fixed |  |
| `FinLengthY` | float | fixed |  |
| `IsDecelerateNearGoalXZ` | bool | fixed |  |
| `IsDecelerationByAngleSubXZ` | bool | fixed |  |
| `IsClampSpeedXZ` | bool | fixed |  |
| `IsClampSpeedY` | bool | fixed |  |
| `PosVibrateDistance` | float | fixed |  |

### ExecuteWizzrobeMoveNavMesh

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `MaxSpeedMpsXZ` | float | fixed |  |
| `MaxSpeedMpsRise` | float | fixed |  |
| `MaxSpeedMpsDescent` | float | fixed |  |
| `MaxSpeedDpsRot` | float | fixed |  |
| `SpeedRotRatioPerFrame` | float | fixed |  |
| `FinLengthXZ` | float | fixed |  |
| `FinLengthY` | float | fixed |  |
| `IsDecelerateNearGoalXZ` | bool | fixed |  |
| `IsDecelerationByAngleSubXZ` | bool | fixed |  |
| `IsClampSpeedXZ` | bool | fixed |  |
| `IsClampSpeedY` | bool | fixed |  |
| `PosVibrateDistance` | float | fixed |  |

### ExecuteWizzrobeWeatherMagic

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `MaxSpeedMpsXZ` | float | fixed |  |
| `MaxSpeedMpsRise` | float | fixed |  |
| `MaxSpeedMpsDescent` | float | fixed |  |
| `MaxSpeedDpsRot` | float | fixed |  |
| `SpeedRotRatioPerFrame` | float | fixed |  |
| `FinLengthXZ` | float | fixed |  |
| `FinLengthY` | float | fixed |  |
| `IsDecelerateNearGoalXZ` | bool | fixed |  |
| `IsDecelerationByAngleSubXZ` | bool | fixed |  |
| `IsClampSpeedXZ` | bool | fixed |  |
| `IsClampSpeedY` | bool | fixed |  |
| `PosVibrateDistance` | float | fixed |  |

### ExecuteWoodWheelForCaravanWagonUpdate

Execute; reads its owner (an actor: `"player"`). `game.execute.WoodWheelForCaravanWagonUpdate(params?, owner?)`.

### OneShotWarpOwnedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpOwnedHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |

### OneShotWarpToHomeMatrix

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToHomeMatrix(params?, owner?)`.

### OneShotWeakPointAttentionSenderChangeValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointAttentionSenderChangeValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `Index` | int | in | `0` |

### OneShotWeakPointSetIsCrush

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointSetIsCrush(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCrush` | bool | in | `0` |

### OneShotWeakPointSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### OneShotWeakPointSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeakPointSleep` | bool | in | `1` |

### OneShotWeakPointUserRequestDeath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointUserRequestDeath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `DeathReson` | [DeathReason](../enums.md#deathreason) | in | `LifeDepleted` |

### OneShotWeakPointUserRequestNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointUserRequestNoHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsNoHit` | bool | in | `0` |

### OneShotWeakPointUserSetIsCrush

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointUserSetIsCrush(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsCrush` | bool | in | `0` |

### OneShotWeakPointUserSetIsEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeakPointUserSetIsEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsEnable` | bool | in | `0` |

### OneShotWeaponRequestWearWaterEffectRecalculate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WeaponRequestWearWaterEffectRecalculate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttachment` | bool | in | `0` |

### OneShotWizzrobeHealCondition

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WizzrobeHealCondition(params?, owner?)`.

### OneShotWizzrobeInit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WizzrobeInit(params?, owner?)`.

### OneShotWizzrobeSetSummonActorSystemGroupID

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WizzrobeSetSummonActorSystemGroupID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |

### OneShotWorldInfoSetAlarmClock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WorldInfoSetAlarmClock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | int | in | `0` |

### OneshotWarpRidableAnimalToTargetPosAndRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpRidableAnimalToTargetPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |
| `OffsetPos` | vec3 | in |  |
| `OffsetAngleXZ` | float | in |  |
| `UseRayCheck` | bool | in | `0` |

### OneshotWarpToNearAnchor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToNearAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### OneshotWarpToStarterLinkAnchor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToStarterLinkAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `NotChangeRot` | bool | in | `0` |
| `UseRayCheck` | bool | in | `0` |

### OneshotWarpToTargetPosAndRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToTargetPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |
| `OffsetPos` | vec3 | in |  |
| `OffsetAngleXZ` | float | in |  |
| `UseRayCheck` | bool | in | `0` |

### OneshotWarpToTargetPosAndRotForOunce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToTargetPosAndRotForOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |

### OneshotWarpToTargetPosAndYRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WarpToTargetPosAndYRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleXZ` | float | in |  |
| `Position` | vec3 | in |  |

### QueryWaterSurfaceHeightToGroundDistance

Query. `game.query.WaterSurfaceHeightToGroundDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckDistance` | float | in |  |
| `IsCheckFrontAndBack` | bool | in | `0` |
| `FrontAndBackDistance` | float | in |  |
| `IsGround` | bool | out |  |
| `GroundDistance` | float | out |  |

### QueryWeakPointGetFlag

Query. `game.query.WeakPointGetFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |
| `IsCrush` | bool | out |  |

### QueryWeakPointGetLife

Query. `game.query.WeakPointGetLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `Life` | int | out |  |
| `MaxLife` | int | out |  |

### QueryWeakPointInfoClosestToTargetPos

Query. `game.query.WeakPointInfoClosestToTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `Trans` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `AttachBoneName` | string | out |  |
| `TransOffset` | vec3 | out |  |
| `RotOffset` | vec3 | out |  |

### QueryWeakPointIsValidExtendedSettings

Query. `game.query.WeakPointIsValidExtendedSettings(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryWeakPointUserGetDeathInfo

Query. `game.query.WeakPointUserGetDeathInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsDead` | bool | out |  |
| `DeathReason` | int | out |  |

### QueryWeakPointUserGetFlag

Query. `game.query.WeakPointUserGetFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsEnable` | bool | out |  |
| `IsCrush` | bool | out |  |

### QueryWeakPointUserValidWeakPointNum

Query. `game.query.WeakPointUserValidWeakPointNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValidNum` | int | out |  |
| `ValidNumIgnoreDeathProcedureComplete` | int | out |  |

### QueryWeakPonitUserGetIsDamaged

Query. `game.query.WeakPonitUserGetIsDamaged(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsDamaged` | bool | out |  |
| `IsExternalDamaged` | bool | out |  |

### QueryWeather

Query. `game.query.Weather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckRainRate` | bool | in | `0` |
| `IsBlueskyRainAsRain` | bool | in | `0` |
| `Weather` | int | out |  |

### QueryWindCutterShootActorName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | out |  |
| `ExtraDamage` | int | out |  |

### QueryWizzrobeCalcHeightLevel

Query. `game.query.WizzrobeCalcHeightLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseOffsetY` | float | fixed |  |
| `HeightOffsetPerLevel` | float | fixed |  |
| `IsCalcNextLevel` | bool | in | `0` |
| `TargetPosY` | float | in |  |
| `IsUnderHalfLife` | bool | in | `0` |
| `HeightLevel` | int | out |  |

### QueryWizzrobeCalcMoveTargetPosBase

Query. `game.query.WizzrobeCalcMoveTargetPosBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |

### QueryWizzrobeCalcMoveTargetPosCombat

Query. `game.query.WizzrobeCalcMoveTargetPosCombat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `BaseOffset` | vec3 | fixed |  |
| `HeightOffsetPerLevel` | float | fixed |  |
| `CurrentHeightLevel` | int | in | `0` |

### QueryWizzrobeCalcMoveTargetPosRoam

Query. `game.query.WizzrobeCalcMoveTargetPosRoam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `HeightOffset` | float | fixed |  |
| `CurrentHeightLevel` | int | in | `0` |
| `HomePos` | vec3 | in |  |

### QueryWizzrobeCalcMoveTargetPosRoamRise

Query. `game.query.WizzrobeCalcMoveTargetPosRoamRise(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularSpeedRps` | float | fixed |  |
| `CenterPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |
| `RiseMoveType` | int | out |  |

### QueryWizzrobeCalcRoamRiseCenterPos

Query. `game.query.WizzrobeCalcRoamRiseCenterPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HeightOffset` | float | fixed |  |
| `MaxHeightLevel` | int | fixed |  |
| `CurrentHeightLevel` | int | in | `0` |
| `HomeHeight` | float | in |  |
| `CenterPos` | vec3 | out |  |

### QueryWizzrobeCalcSummonActorIgniteParam

Query. `game.query.WizzrobeCalcSummonActorIgniteParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponEdgeZPos` | vec3 | in |  |
| `IgnitePos` | vec3 | out |  |
| `IgniteRot` | ptr | out |  |

### QueryWizzrobeIsMeetSummonCondition

Query. `game.query.WizzrobeIsMeetSummonCondition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorKey` | string | in |  |
| `TargetPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryWizzrobeIsSummonAttack

Query. `game.query.WizzrobeIsSummonAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SummonActorKey` | string | in |  |
| `Bool` | bool | out |  |

### QueryWizzrobeIsWeaponAttack

Query. `game.query.WizzrobeIsWeaponAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsForceRodAttack` | bool | in | `0` |
| `Affiliation` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryWoodBallGolfIsHitSensor

Query. `game.query.WoodBallGolfIsHitSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |
| `Bool` | bool | out |  |

### QueryWorldInfoCheckCurrentWeather

Query. `game.query.WorldInfoCheckCurrentWeather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Weather` | int | in |  |
| `Bool` | bool | out |  |

### QueryWorldInfoGetCaveRate

Query. `game.query.WorldInfoGetCaveRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CaveRate` | float | out |  |
| `OuterWorldCaveRate` | float | out |  |

### QueryWorldInfoGetForestDensity

Query. `game.query.WorldInfoGetForestDensity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Density` | float | out |  |

### QueryWorldInfoGetGrassHeight

Query. `game.query.WorldInfoGetGrassHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GrassHeight` | float | out |  |

### QueryWorldInfoGetIsInCave

Query. `game.query.WorldInfoGetIsInCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInCave` | bool | out |  |
| `CaveDist` | float | out |  |

### QueryWorldInfoGetIsIndoor

Query. `game.query.WorldInfoGetIsIndoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInDoor` | bool | out |  |
| `IndoorDist` | float | out |  |

### QueryWorldInfoGetIsUnderRoof

Query; reads its owner (an actor: `"player"`). `game.query.WorldInfoGetIsUnderRoof(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUnderRoof` | bool | out |  |

### QueryWorldInfoGetRainfallRate

Query. `game.query.WorldInfoGetRainfallRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RainfallRate` | float | out |  |

### QueryWorldInfoGetSandStormRate

Query. `game.query.WorldInfoGetSandStormRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryWorldInfoGetSnowFallRate

Query. `game.query.WorldInfoGetSnowFallRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SnowRate` | float | out |  |

### QueryWorldInfoGetUndergroundRate

Query. `game.query.WorldInfoGetUndergroundRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rate` | float | out |  |

### QueryWorldInfoIsContactConfusion

Query. `game.query.WorldInfoIsContactConfusion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContact` | bool | out |  |

### QueryWorldInfoIsMiasmaLevel

Query. `game.query.WorldInfoIsMiasmaLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMiasmaLevel` | bool | out |  |

### QueryWorldInfoIsSightDown

Query. `game.query.WorldInfoIsSightDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryWorldMgrIsRain

Query. `game.query.WorldMgrIsRain(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryWorldMgrIsStable

Query. `game.query.WorldMgrIsStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
