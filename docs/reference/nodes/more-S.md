<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-S

282 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteSLinkPlaySoundFromArea

Execute. `game.execute.SLinkPlaySoundFromArea(params?, owner?)`.

### ExecuteSageControlGoThroughAirWall

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### ExecuteSageDownChangeMotionType

Execute. `game.execute.SageDownChangeMotionType(params?, owner?)`.

### ExecuteSageFollowEquipmentSimultaneous

Execute. `game.execute.SageFollowEquipmentSimultaneous(params?, owner?)`.

### ExecuteSageLightOrbPostSensor

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LightOrbState` | int | in |  |
| `OffsetY` | float | in |  |

### ExecuteSageMoveCtrlPathCheck

Execute; reads its owner (an actor: `"player"`). `game.execute.SageMoveCtrlPathCheck(params?, owner?)`.

### ExecuteSageRougeThunderField

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThunderRadius` | float | out |  |

### ExecuteSageSkillRecastEffect

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### ExecuteSageSoulEquipReturnFromPause

Execute; reads its owner (an actor: `"player"`). `game.execute.SageSoulEquipReturnFromPause(params?, owner?)`.

### ExecuteSageSoulSheathedReturnFromPause

Execute; reads its owner (an actor: `"player"`). `game.execute.SageSoulSheathedReturnFromPause(params?, owner?)`.

### ExecuteSageSpecialFollowMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `IsFirst` | bool | in | `0` |
| `AppearState` | int | in |  |
| `WithForceLightLine` | bool | in | `0` |

### ExecuteSageTransOrderArea

Execute. `game.execute.SageTransOrderArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInArea` | bool | in | `0` |

### ExecuteSageTulinLightOrbAppearWarp

Execute. `game.execute.SageTulinLightOrbAppearWarp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMoveTargetPos` | bool | in | `0` |

### ExecuteSageUtilSimultaneous

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CallMode` | bool | in | `0` |
| `ForceSetFollowMode` | bool | in | `0` |

### ExecuteSageWarpCalcPosition

Execute. `game.execute.SageWarpCalcPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckValidNavMeshFace` | bool | in | `0` |
| `IsSubstanceBodyWarp` | bool | in | `0` |
| `Vector` | vec3 | out |  |
| `IsValid` | bool | out |  |

### ExecuteSailWindTransformControl

Execute. `game.execute.SailWindTransformControl(params?, owner?)`.

### ExecuteSandPile

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThresholdWindSpeed` | float | in |  |
| `DecreaseVolumeSpeed` | float | in |  |
| `MinHeight` | float | in |  |

### ExecuteSandWormHeightField

Execute. `game.execute.SandWormHeightField(params?, owner?)`.

### ExecuteSandwormConfusePatrolMove

Execute. refused: it has member objects its constructor makes.

### ExecuteSandwormDebugCheckLandBattleKeep

Execute. `game.execute.SandwormDebugCheckLandBattleKeep(params?, owner?)`.

### ExecuteSandwormEatAtHitItem

Execute. `game.execute.SandwormEatAtHitItem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEatObjectNeedChew` | bool | out |  |
| `IsEatObjectConfuse` | bool | out |  |
| `IsEatBomb` | bool | out |  |

### ExecuteSandwormInvestigateSuspiciousActivityMove

Execute. refused: it has member objects its constructor makes.

### ExecuteSandwormPatrolMove

Execute. refused: it has member objects its constructor makes.

### ExecuteSandwormRequestAttackPermission

Execute. `game.execute.SandwormRequestAttackPermission(params?, owner?)`.

### ExecuteSandwormUpdateAttackPoint

Execute. `game.execute.SandwormUpdateAttackPoint(params?, owner?)`.

### ExecuteSandwormUpdateTerrainDeformBasePos

Execute. `game.execute.SandwormUpdateTerrainDeformBasePos(params?, owner?)`.

### ExecuteSatoriSensor

Execute. refused: it has member objects its constructor makes.

### ExecuteSaveHistoryTarget

Execute. `game.execute.SaveHistoryTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `Vector` | vec3 | in |  |
| `Threshold` | float | in |  |
| `BlackBoardValueName` | string | in |  |
| `IsHistoryCleaer` | bool | in | `0` |

### ExecuteScopedLODDisableToTargetSlot

Execute. `game.execute.ScopedLODDisableToTargetSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### ExecuteSearchDogWanderTargetPos

Execute. `game.execute.SearchDogWanderTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxWaitCOunt` | int | fixed |  |
| `LimitRadius` | float | fixed |  |
| `PathFindRadius` | float | fixed |  |
| `DirRangeAngle` | float | fixed |  |
| `ContinueAddSeachAngle` | float | fixed |  |
| `ContinueReduceDistRatio` | float | fixed |  |
| `DirRandomMinRatio` | float | fixed |  |
| `ChangeWaitRate` | float | fixed |  |
| `DangerWaterDepth` | float | fixed |  |
| `StartPos` | vec3 | in |  |

### ExecuteSearchTargetPathResultBB

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBName` | string | fixed |  |
| `Slot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteSensorHitChangeAtLayerTemporarily

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in |  |
| `Layer` | [LayerSensor](../enums.md#layersensor) | in | `AttackAll` |

### ExecuteSensorHitChangeTgSensorForConfuseEnemy

Execute. `game.execute.SensorHitChangeTgSensorForConfuseEnemy(params?, owner?)`.

### ExecuteSensorHitSetupAttack

Execute. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackDirection` | int | in |  |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |
| `ExtraDamage` | int | in | `0` |
| `ExtraAttributes` | ?0xa498c0 | ? |  |

### ExecuteSensorHitSetupAttackInterval

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackDirection` | int | in |  |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |
| `ExtraDamage` | int | in | `0` |
| `ExtraAttributes` | ?0xa498c0 | ? |  |
| `Interval` | int | fixed |  |
| `UseLastUserAffiliation` | bool | fixed |  |

### ExecuteSetupAttackForSwarm

Execute. `game.execute.SetupAttackForSwarm(params?, owner?)`.

### ExecuteShootFloatingWater

Execute. `game.execute.ShootFloatingWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IntervalTime` | float | fixed |  |
| `ActorName` | string | fixed |  |
| `WatchMovemntOfCreateActor` | bool | fixed |  |
| `IsDeleteActorWhenFull` | bool | fixed |  |
| `CreateOffsetY` | float | fixed |  |
| `InitVelocity` | vec3 | fixed |  |
| `OunceRestitutionScale` | float | fixed |  |
| `IsCreate` | bool | out |  |
| `CreateVec` | vec3 | out |  |

### ExecuteShootPrepareWithRotVec3

Execute. `game.execute.ShootPrepareWithRotVec3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessOnPrepare` | bool | fixed |  |
| `ActorName` | string | in |  |
| `ShootedIndex` | int | in | `-1` |
| `TrackBoneName` | string | in |  |
| `PreparePos` | vec3 | in |  |
| `PrepareRot` | ptr | in |  |
| `PrepareScale` | float | in |  |
| `IsEnabledAttention` | bool | in | `0` |
| `IsSetParentChildDependency` | bool | in | `1` |
| `OverwriteParam` | ptr | in |  |
| `ShootableIndex` | int | out |  |
| `RotateOffset` | vec3 | in |  |

### ExecuteShooterPrepare

Execute. `game.execute.ShooterPrepare(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessOnPrepare` | bool | fixed |  |
| `ActorName` | string | in |  |
| `ShootedIndex` | int | in | `-1` |
| `TrackBoneName` | string | in |  |
| `PreparePos` | vec3 | in |  |
| `PrepareRot` | ptr | in |  |
| `PrepareScale` | float | in |  |
| `IsEnabledAttention` | bool | in | `0` |
| `IsSetParentChildDependency` | bool | in | `1` |
| `OverwriteParam` | ptr | in |  |
| `ShootableIndex` | int | out |  |

### ExecuteShooterPrepareAndShootInShapeFormation

Execute. `game.execute.ShooterPrepareAndShootInShapeFormation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ActorName` | string | in |  |
| `ActorNum` | int | in | `1` |
| `Center` | vec3 | in |  |
| `Radius` | float | in |  |
| `AngleLimit` | float | in |  |
| `RandomOffset` | float | in |  |
| `InitVel` | float | in |  |
| `TargetScaleShockwave` | float | in |  |
| `OverwriteParam` | ptr | in |  |

### ExecuteShooterPrepareWithAttackParam

Execute. `game.execute.ShooterPrepareWithAttackParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessOnPrepare` | bool | fixed |  |
| `ActorName` | string | in |  |
| `ShootedIndex` | int | in | `-1` |
| `TrackBoneName` | string | in |  |
| `PreparePos` | vec3 | in |  |
| `PrepareRot` | ptr | in |  |
| `PrepareScale` | float | in |  |
| `IsEnabledAttention` | bool | in | `0` |
| `IsSetParentChildDependency` | bool | in | `1` |
| `OverwriteParam` | ptr | in |  |
| `ShootableIndex` | int | out |  |
| `AttackParam` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |

### ExecuteShooterPrepareWithTarget

Execute. `game.execute.ShooterPrepareWithTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessOnPrepare` | bool | fixed |  |
| `ActorName` | string | in |  |
| `ShootedIndex` | int | in | `-1` |
| `TrackBoneName` | string | in |  |
| `PreparePos` | vec3 | in |  |
| `PrepareRot` | ptr | in |  |
| `PrepareScale` | float | in |  |
| `IsEnabledAttention` | bool | in | `0` |
| `IsSetParentChildDependency` | bool | in | `1` |
| `OverwriteParam` | ptr | in |  |
| `ShootableIndex` | int | out |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### ExecuteShooterUpdateTargetPos

Execute. `game.execute.ShooterUpdateTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ShootableActorIndex` | int | in | `0` |
| `TargetPos` | vec3 | in |  |

### ExecuteShootingStar

Execute. refused: it has member objects its constructor makes.

### ExecuteShootingStarBrightTower

Execute. refused: it has member objects its constructor makes.

### ExecuteShotEnemyChemicalSwitch

Execute. `game.execute.ShotEnemyChemicalSwitch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalPowerOn` | bool | in | `0` |
| `FlipOnLeave` | bool | in | `0` |
| `ChemicalType` | [ChemicalType](../enums.md#chemicaltype) | in | `Normal` |

### ExecuteShowCaption

Execute. `game.execute.ShowCaption(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | string | in |  |

### ExecuteShowDemoNicknameUIForFlowchart

Execute. `game.execute.ShowDemoNicknameUIForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NameMessageLabel` | string | in |  |
| `NicknameMessageLabel` | string | in |  |
| `DemoNicknameType` | int | in |  |

### ExecuteShowDemoNicknameUIForTimeline

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NameMessageLabel` | string | in |  |
| `NicknameMessageLabel` | string | in |  |
| `DemoNicknameType` | int | in |  |

### ExecuteShowHeartGaugeBreakDemo

Execute. `game.execute.ShowHeartGaugeBreakDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |

### ExecuteShowMessageDialogArrowOnly

Execute. `game.execute.ShowMessageDialogArrowOnly(params?, owner?)`.

### ExecuteShrineSpotBgmRequest

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpotBgmNameBase` | string | in |  |

### ExecuteShutterFenceCheckVibrationSetting

Execute. `game.execute.ShutterFenceCheckVibrationSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEvent` | bool | in | `0` |

### ExecuteSkyBell

Execute. `game.execute.SkyBell(params?, owner?)`.

### ExecuteSledSunazarashiInAir

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InAir` | bool | out |  |

### ExecuteSlipBoardMotion

Execute. `game.execute.SlipBoardMotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EdgeDampingMax` | float | in |  |
| `EdgeDampingMin` | float | in |  |
| `EdgeIncreaseRate` | float | in |  |
| `EdgeDecreaseRate` | float | in |  |
| `Is_Slip` | bool | out |  |

### ExecuteSmoke

Execute. `game.execute.Smoke(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Duration` | float | fixed |  |
| `DurationAddRand` | float | fixed |  |
| `DurationForWind` | float | fixed |  |
| `SmokeDensity` | float | out |  |

### ExecuteSmokeEntity

Execute. `game.execute.SmokeEntity(params?, owner?)`.

### ExecuteSmokeFruit

Execute. `game.execute.SmokeFruit(params?, owner?)`.

### ExecuteSnowBallScalingControl

Execute. `game.execute.SnowBallScalingControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScaleRate` | float | fixed |  |
| `ScaleMax` | float | fixed |  |

### ExecuteSpObjTimerBomb

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReqDetonatePos` | bool | in | `0` |
| `DetonatePos` | vec3 | in |  |

### ExecuteSpecialPartsControlAS

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |

### ExecuteSpecialPartsControlOnOff

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFlipOnOffState` | bool | fixed |  |
| `IgnoreOnOffWait` | bool | fixed |  |
| `UseStandby` | bool | fixed |  |
| `AllowDelayBeforeWorking` | bool | fixed |  |
| `IsEnableNoise` | bool | fixed |  |
| `IsEnableEmission` | bool | fixed |  |
| `IsEmitConsiderGolemHead` | bool | fixed |  |
| `IsOnCondition` | bool | in | `0` |
| `IsChangeState` | bool | out |  |
| `IsOn` | bool | out |  |
| `IsWorking` | bool | out |  |
| `IsCombinedGolemHead` | bool | out |  |
| `IsAllowedEmission` | bool | out |  |

### ExecuteSpecialPartsEmissionControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### ExecuteSpecialPartsPreventFriendlyFire

Execute. `game.execute.SpecialPartsPreventFriendlyFire(params?, owner?)`.

### ExecuteSpecialPowerIgnoreAutoBuilderAndBondConnectionAutoReset

Execute. `game.execute.SpecialPowerIgnoreAutoBuilderAndBondConnectionAutoReset(params?, owner?)`.

### ExecuteSpecialPowerReceiverSetIgnoreAllSpecialPower

Execute. `game.execute.SpecialPowerReceiverSetIgnoreAllSpecialPower(params?, owner?)`.

### ExecuteSpecialPowerReverseRecorderExtension

Execute. `game.execute.SpecialPowerReverseRecorderExtension(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `InitVel` | float | in |  |

### ExecuteSpecialPowerSetIgnoreAllSpecialPowerAutoReset

Execute. `game.execute.SpecialPowerSetIgnoreAllSpecialPowerAutoReset(params?, owner?)`.

### ExecuteSpotBgmRequest

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpotBgmName` | string | in |  |
| `IsEnableSpotBgm` | bool | in | `0` |

### ExecuteSpringOutEnemyDelete

Execute. `game.execute.SpringOutEnemyDelete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SkyRate` | float | in |  |
| `AddDeleteCondition` | bool | in | `0` |

### ExecuteSpringPistonReceiveMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `mIsReceivedDamage` | bool | out |  |
| `mIsReceivedJump` | bool | out |  |

### ExecuteSpringPistonSendMessage

Execute. refused: it has member objects its constructor makes.

### ExecuteStalGiantEyeApplyDamageImpulse

Execute. `game.execute.StalGiantEyeApplyDamageImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookTarget` | vec3 | out |  |

### ExecuteStartVoice

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | string | in |  |
| `Speaker` | string | in |  |

### ExecuteStopBackFlip

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `JumpHeight` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `StartAS` | string | in |  |
| `LoopAS` | string | in |  |

### ExecuteSunazarashiCalcReturn

Execute. refused: it has member objects its constructor makes.

### ExecuteSunazarashiGenerateSled

Execute. `game.execute.SunazarashiGenerateSled(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `position` | vec3 | in |  |
| `IsConnectSled` | bool | in | `0` |

### ExecuteSunazarashiRidden

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StandardSpeed` | float | fixed |  |
| `MaxSpeed` | float | fixed |  |
| `StandardAccel` | float | fixed |  |
| `DecelAccel` | float | fixed |  |
| `AccelAccel` | float | fixed |  |
| `BrakeAccel` | float | fixed |  |
| `StopAccel` | float | fixed |  |
| `BrakeInput` | float | fixed |  |
| `SledMassLimitForAccel` | float | fixed |  |
| `SledMassLimitForBrake` | float | fixed |  |
| `SledMassLimitForStop` | float | fixed |  |
| `KeepMaxFrames` | float | fixed |  |
| `EntryDebugDraw` | bool | fixed |  |
| `IsEnableSwim` | bool | in | `0` |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |
| `IsConnectSled` | bool | in | `0` |
| `CorrectedSpeed` | vec3 | out |  |
| `ShouldStop` | bool | out |  |

### ExecuteSunazarashiSpeedConstraint

Execute. `game.execute.SunazarashiSpeedConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |
| `LinearVelocityRatio` | float | in |  |
| `AngularVelocityRatio` | float | in |  |
| `ChangeLinearVelocity` | bool | in | `0` |
| `ChangeAngularVelocity` | bool | in | `0` |
| `IsChangedLinearVelocity` | bool | out |  |
| `IsChangedAngularVelocity` | bool | out |  |

### ExecuteSupercellEmitForceWindEffect

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableHeightMax` | float | in |  |
| `EnableHeightMin` | float | in |  |

### ExecuteSupercellHitReaction

Execute. `game.execute.SupercellHitReaction(params?, owner?)`.

### ExecuteSupercellSetSLinkProperty

Execute. `game.execute.SupercellSetSLinkProperty(params?, owner?)`.

### ExecuteSwarmApplyMaterialAnmByDistance

Execute. `game.execute.SwarmApplyMaterialAnmByDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaterialAnimName` | string | fixed |  |
| `MaterialAnimFrame` | float | fixed |  |
| `Distance` | float | fixed |  |
| `ApplyAnimNumPerFrame` | int | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteSwarmBeeWaitAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |
| `CycleSpeed` | float | in |  |
| `Radius` | float | in |  |
| `IsCreatorTreant` | bool | in | `0` |

### ExecuteSwarmDamageAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RiseSpeedMin` | float | in |  |
| `AccRateMin` | float | in |  |
| `AccRateMax` | float | in |  |
| `SuccessIntervalTime` | float | in |  |

### ExecuteSwarmGullMove

Execute. refused: it has member objects its constructor makes.

### ExecuteSwarmPatternBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |

### ExecuteSwarmPatternBeeAttack

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |
| `Depth` | float | in |  |
| `Width` | float | in |  |

### ExecuteSwarmPatternCross

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |
| `mWidth` | float | in |  |

### ExecuteSwarmPatternDoubleRing

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubActorSpeed` | float | in |  |
| `MaxNoise` | float | in |  |
| `AccRandMin` | float | in |  |
| `AccRandMax` | float | in |  |
| `RingRadius` | float | in |  |
| `CenterOffset` | float | in |  |

### ExecuteSweepOutEventAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `MainDir` | vec3 | in |  |
| `Radius` | float | in |  |
| `Height` | float | in |  |
| `IsExcludePlacedAroundAnchor` | bool | in | `0` |

### ExecuteSweepOutHoldNoHitAndLeaveSweepOut

Execute. `game.execute.SweepOutHoldNoHitAndLeaveSweepOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### ExecuteSweepOutHoldNoHitWithSweepOutAndLeaveSweepOut

Execute. `game.execute.SweepOutHoldNoHitWithSweepOutAndLeaveSweepOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### ExecuteSwitchCurrentToPastHyruleCastle

Execute. `game.execute.SwitchCurrentToPastHyruleCastle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Center` | vec3 | in |  |
| `Radius` | vec3 | in |  |
| `Speed` | float | in |  |
| `Frame` | float | in |  |

### ExecuteSwitchHitGravityFloatingParts

Execute. `game.execute.SwitchHitGravityFloatingParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### ExecuteSwitchWheelMotorControl

Execute. `game.execute.SwitchWheelMotorControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `0` |
| `ConstraintName` | string | in |  |
| `MaxVelocity` | float | in |  |
| `SpeedDiffLimit` | float | in |  |
| `Force` | float | in |  |

### ExecuteSwitchWheelSetArrowModelYUp

Execute. `game.execute.SwitchWheelSetArrowModelYUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArrowBoneName` | string | fixed |  |
| `DisableBoneVisible` | bool | in | `0` |

### ExecuteSwitchWheelShortenAxis

Execute. `game.execute.SwitchWheelShortenAxis(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AxisBodyEntity` | int | fixed |  |
| `IsShorten` | bool | out |  |
| `IsLengthen` | bool | out |  |
| `IsControlLeftAxis` | bool | out |  |

### ExecuteSwitchWheelSteeringControl

Execute. `game.execute.SwitchWheelSteeringControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WheelAliasEntity` | int | fixed |  |
| `SteeringConstraintName` | string | fixed |  |
| `SteeringAliasEntity` | int | fixed |  |
| `IsDisableSteering` | bool | in | `0` |
| `SteeringSpeed` | float | out |  |

### ExecuteSyncASCommandWithOwner

Execute; reads its owner (an actor: `"player"`). `game.execute.SyncASCommandWithOwner(params?, owner?)`.

### ExecuteSyncHorseInnBgm

Execute. refused: it has member objects its constructor makes.

### ExecuteSyncPlacementWithMaterialAnimation

Execute. `game.execute.SyncPlacementWithMaterialAnimation(params?, owner?)`.

### ExecuteSystemSetCpuBoostModeFastLoad

Execute. `game.execute.SystemSetCpuBoostModeFastLoad(params?, owner?)`.

### OneShotSageLodFollowSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SageLodFollowSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFollowing` | bool | in | `0` |

### OneShotSandwormClearEatInfoFlags

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SandwormClearEatInfoFlags(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClearBombInfo` | bool | in | `0` |

### OneShotSaveFamiliarityCheckFlagOfOwnedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SaveFamiliarityCheckFlagOfOwnedHorse(params?, owner?)`.

### OneShotScrapFromPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ScrapFromPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | string | in |  |
| `Index` | int | in | `0` |

### OneShotSenseDelayChangeValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SenseDelayChangeValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `1` |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Hearing` |

### OneShotSensorHitAtSensorOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitAtSensorOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AtSensorType` | int | fixed |  |

### OneShotSensorHitAtSensorOn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitAtSensorOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AtSensorType` | int | fixed |  |
| `Damage` | int | fixed |  |
| `DamageType` | int | fixed |  |

### OneShotSensorHitChangeTgSensorLayerHitMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitChangeTgSensorLayerHitMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `NoHit` |
| `IsHit` | bool | in | `0` |

### OneShotSensorHitRequestChangeAtLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitRequestChangeAtLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `NoHit` |

### OneShotSensorHitResetRequestChangeAtLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitResetRequestChangeAtLayer(params?, owner?)`.

### OneShotSensorHitSetForceGuardJust

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitSetForceGuardJust(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | fixed |  |

### OneShotSensorHitSetIgnoreAttackIdFromBlackboard

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitSetIgnoreAttackIdFromBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |

### OneShotSensorHitToggleTgSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SensorHitToggleTgSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotSetupBeforeShowMapOpen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetupBeforeShowMapOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `No` | int | in | `0` |
| `OffsetX` | float | in |  |
| `OffsetZ` | float | in |  |

### OneShotSetupCctGroundEdgeUnstuckerParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SetupCctGroundEdgeUnstuckerParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `Angle` | float | in |  |

### OneShotShootSpObjCanon

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotShootableDependencyCreator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableDependencyCreator(params?, owner?)`.

### OneShotShootableRequestSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableRequestSleep(params?, owner?)`.

### OneShotShootableSetLastSystemGroupIDEntityByCreator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableSetLastSystemGroupIDEntityByCreator(params?, owner?)`.

### OneShotShootableSetSystemGroupIDEntityByCreatorActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableSetSystemGroupIDEntityByCreatorActor(params?, owner?)`.

### OneShotShootableSetSystemGroupIDEntityByShooter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableSetSystemGroupIDEntityByShooter(params?, owner?)`.

### OneShotShootableStateShootToStationary

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShootableStateShootToStationary(params?, owner?)`.

### OneShotShooterDropPreparedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterDropPreparedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDropAllShootable` | bool | fixed |  |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |

### OneShotShooterDropPreparedOrRequestedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterDropPreparedOrRequestedActor(params?, owner?)`.

### OneShotShooterRequestCreateShootableActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterRequestCreateShootableActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |
| `NumActors` | int | in | `1` |

### OneShotShooterRequestSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterRequestSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |
| `Index` | int | in | `0` |

### OneShotShooterRequestSleepAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterRequestSleepAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotShooterRequestSleepAllForce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterRequestSleepAllForce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotShooterShoot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |
| `ActorIndex` | int | in | `-1` |
| `InitVel` | vec3 | in |  |
| `InitAngularVel` | vec3 | in |  |
| `IsSetLayerSensorFromAffiliation` | bool | in | `0` |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `EnemyAttack` |
| `AttackParamAttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |
| `AddDamage` | int | in | `0` |
| `IsAddBaseAttack` | bool | in | `0` |

### OneShotShooterShootFromTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterShootFromTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |
| `ActorIndex` | int | in | `-1` |
| `InitVel` | vec3 | in |  |
| `InitAngularVel` | vec3 | in |  |
| `IsSetLayerSensorFromAffiliation` | bool | in | `0` |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `EnemyAttack` |
| `AttackParamAttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |
| `AddDamage` | int | in | `0` |
| `IsAddBaseAttack` | bool | in | `0` |
| `Target` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneShotShooterShootShockwave

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterShootShockwave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `NoHit` |
| `AttackParamAttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `TargetScale` | float | in |  |
| `PosOffset` | vec3 | in |  |
| `IsHitSelf` | bool | in | `0` |
| `DamageRate` | float | in |  |
| `OverwriteParam` | ptr | in |  |
| `IsParent` | bool | in | `0` |
| `GeneratePos` | vec3 | in |  |

### OneShotShooterShootShockwaveNoExtraDamage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterShootShockwaveNoExtraDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `SensorLayer` | [LayerSensor](../enums.md#layersensor) | in | `EnemyAttack` |
| `AttackParamAttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `TargetScale` | float | in |  |
| `PosOffset` | vec3 | in |  |
| `IsHitSelf` | bool | in | `0` |
| `DamageRate` | float | in |  |
| `OverwriteParam` | ptr | in |  |
| `IsParent` | bool | in | `0` |
| `GeneratePos` | vec3 | in |  |

### OneShotShooterShootWithAngularVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShooterShootWithAngularVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ActorNameHash` | ptr | in |  |
| `InitVel` | vec3 | in |  |
| `InitAngVel` | vec3 | in |  |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `EnemyAttack` |
| `AttackParamAttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `DamageRate` | float | in |  |

### OneShotShopRemovePaymentFromPouchContent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShopRemovePaymentFromPouchContent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |

### OneShotShowChallengeProgressUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowChallengeProgressUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |

### OneShotShowCharaDirectory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowCharaDirectory(params?, owner?)`.

### OneShotShowMap

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowMap(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CenterPos` | vec3 | in |  |
| `ZoomLevel` | int | in |  |
| `IsShowIcon` | bool | in | `1` |
| `IsShowPlayerNavi` | bool | in | `1` |
| `IsShowChallenge` | bool | in | `1` |

### OneShotShowMapIcon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowMapIcon(params?, owner?)`.

### OneShotShowMapLayerOpen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowMapLayerOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetLayer` | int | in |  |

### OneShotShowMapOpen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowMapOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `No` | int | in | `0` |

### OneShotShowPhotograph

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowPhotograph(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |

### OneShotShowShopInfoFor3DShop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowShopInfoFor3DShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotShowUndergroundMaskOpen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowUndergroundMaskOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | string | in |  |

### OneShotShutterFenceRequestCameraShake

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShutterFenceRequestCameraShake(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMovingCameraShake` | bool | in | `0` |
| `IsEvent` | bool | in | `0` |
| `StopKey` | int | out |  |

### OneShotSlideDraftLog

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SlideDraftLog(params?, owner?)`.

### OneShotSliderBlockInitPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SliderBlockInitPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `Position` | float | in |  |

### OneShotSpecialPowerReceiverConnectBondImmediate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverConnectBondImmediate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelfAlias` | int | in |  |
| `OtherActor` | ptr | in |  |
| `OtherAlias` | int | in |  |
| `OtherPos` | vec3 | in |  |

### OneShotSpecialPowerReceiverDeleteAllCombinedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverDeleteAllCombinedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreKorokCarry` | bool | in | `0` |

### OneShotSpecialPowerReceiverDeleteCombinedActorExcept

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverDeleteCombinedActorExcept(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |

### OneShotSpecialPowerReceiverDeleteCombinedActorExceptMyself

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverDeleteCombinedActorExceptMyself(params?, owner?)`.

### OneShotSpecialPowerReceiverResetOwnedForCancel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverResetOwnedForCancel(params?, owner?)`.

### OneShotSpecialPowerReceiverSetIgnoreAllSpecialPower

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReceiverSetIgnoreAllSpecialPower(params?, owner?)`.

### OneShotSpecialPowerReverseClearReverseRecordBuffer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerReverseClearReverseRecordBuffer(params?, owner?)`.

### OneShotSpecialPowerSetReverseRecoderEstimate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerSetReverseRecoderEstimate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `Speed` | float | in |  |

### OneShotSpecialPowerSetReverseRecorderEstimateAxis

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SpecialPowerSetReverseRecorderEstimateAxis(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Axis` | vec3 | in |  |
| `Speed` | float | in |  |

### OneShotStalEnemyGiantSetUpHookPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StalEnemyGiantSetUpHookPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponStickPos1` | int | in |  |
| `WeaponStickPos2` | int | in |  |
| `WeaponStickPos3` | int | in |  |

### OneShotStalForestGiantChangeIsCalcTgHitInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StalForestGiantChangeIsCalcTgHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotStartBloodyMoonEventWorldMgr

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StartBloodyMoonEventWorldMgr(params?, owner?)`.

### OneShotStartBuyEventWhenReceiveMessagePlacedItem

OneShot; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

### OneShotStartMaxEnergyExpansionNotice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StartMaxEnergyExpansionNotice(params?, owner?)`.

### OneShotStartModelAlphaFadeIn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StartModelAlphaFadeIn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | int | in | `6` |

### OneShotStartModelAlphaFadeOut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StartModelAlphaFadeOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | int | in | `6` |

### OneShotStopSoundOnMuteGroup

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StopSoundOnMuteGroup(params?, owner?)`.

### OneShotSubModelSetBoneLocalMatrix

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SubModelSetBoneLocalMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `Mat34F` | ptr | in |  |
| `ModelKey` | string | in |  |

### OneShotSunazarashiSledConstraintRangeControl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SunazarashiSledConstraintRangeControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableConstraintRange` | bool | in | `1` |

### OneShotSuspendSendRoomMessageVoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SuspendSendRoomMessageVoice(params?, owner?)`.

### OneShotSwarmApplyMaterialAnmAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmApplyMaterialAnmAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaterialAnimName` | string | fixed |  |
| `MaterialAnimFrame` | float | fixed |  |

### OneShotSwarmChangeEnableSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmChangeEnableSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotSwarmCreateRequestDeadActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmCreateRequestDeadActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `RequestNum` | int | in | `1` |
| `InitCondition` | [ChemicalType](../enums.md#chemicaltype) | in | `Normal` |

### OneShotSwarmFadeIn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmFadeIn(params?, owner?)`.

### OneShotSwarmKillSubActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmKillSubActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KillNum` | int | in | `0` |

### OneShotSwarmReplaceFallingKeese

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmReplaceFallingKeese(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `ReplaceNum` | int | in | `0` |
| `IsFalling` | bool | in | `0` |

### OneShotSwarmSetIsEnableTg

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmSetIsEnableTg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotSwarmSetScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwarmSetScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### OneShotSweepOutRequestStartNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutRequestStartNoHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### OneShotSweepOutRequestStartNoHitWithSweepOut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutRequestStartNoHitWithSweepOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### OneShotSweepOutRequestSweepOutAndEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutRequestSweepOutAndEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### OneShotSweepOutSetSweepOutDir

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutSetSweepOutDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Dir` | vec3 | in |  |

### OneShotSweepOutTryRequestForceEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutTryRequestForceEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### OneShotSweepOutTryRequestSweepOutAndEndIfNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutTryRequestSweepOutAndEndIfNoHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |

### OneShotSwitchWheelConstraintSetUp

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwitchWheelConstraintSetUp(params?, owner?)`.

### OneShotSwitchWheelEnableSuspension

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SwitchWheelEnableSuspension(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotSyncAlbumDetail

OneShot. `game.oneshot.SyncAlbumDetail(params?, owner?)`.

### OneshotSageSetForceLightOrbBB

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SageSetForceLightOrbBB(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### OneshotSelectChallenge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SelectChallenge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `IsRestoreWhenEventEnd` | bool | in | `0` |

### OneshotShowCompanionMessage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ShowCompanionMessage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | string | in |  |
| `Frame` | float | in |  |

### OneshotStaminaAllRecovery

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |

### OneshotStopGeneralCounter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StopGeneralCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Name` | string | in |  |

### OneshotStopIntegrateCombinedVehicle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.StopIntegrateCombinedVehicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IntegrateActor` | ptr | in |  |

### OneshotSubBasketInsideItem

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SubBasketInsideItem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubNum` | int | in | `1` |
| `IsGetIntoPlayerPouch` | bool | in | `0` |
| `IsSuccessSubItem` | bool | out |  |

### OneshotSweepOutSetPosRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SweepOutSetPosRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `Mtx` | ptr | in |  |

### QuerySageDemoAfterForceLightOrb

Query; reads its owner (an actor: `"player"`). `game.query.SageDemoAfterForceLightOrb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySageForceJumpCancel

Query. `game.query.SageForceJumpCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySagePlayedFirstSoulEvent

Query. `game.query.SagePlayedFirstSoulEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | int | in |  |
| `Bool` | bool | out |  |

### QuerySageProhibitionArea

Query. `game.query.SageProhibitionArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Bool` | bool | out |  |

### QuerySameBattleTargetAffiliationInTargetInfo

Query. `game.query.SameBattleTargetAffiliationInTargetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckTargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `BattleTargetAffiliationType` | int | in |  |
| `IsBattle` | bool | out |  |

### QuerySandwormCanEnterPos

Query. `game.query.SandwormCanEnterPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckPos` | vec3 | in |  |
| `ValidNavMeshSearchRadius` | float | in |  |
| `CanEnter` | bool | out |  |
| `OutPos` | vec3 | out |  |

### QuerySandwormIsAttackTarget

Query. `game.query.SandwormIsAttackTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySceneUtilIsTestScene

Query. `game.query.SceneUtilIsTestScene(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySearchRigidBodyIndex

Query. `game.query.SearchRigidBodyIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BodyName` | string | in |  |
| `Index` | int | out |  |

### QuerySearchTerrainSceneByName

Query. `game.query.SearchTerrainSceneByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneName` | string | in |  |
| `TerrainScene` | ptr | out |  |

### QuerySeedForFlintstone

Query. `game.query.SeedForFlintstone(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `seed_0` | ptr | out |  |
| `seed_1` | ptr | out |  |
| `seed_2` | ptr | out |  |
| `seed_3` | ptr | out |  |

### QuerySelectBoolByBool

Query. `game.query.SelectBoolByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `A` | bool | in | `0` |
| `B` | bool | in | `0` |

### QuerySelectF32ByBool

Query. `game.query.SelectF32ByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `A` | float | in |  |
| `B` | float | in |  |
| `F32` | float | out |  |

### QuerySelectMatrix33fByBool

Query. `game.query.SelectMatrix33fByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `A` | ptr | in |  |
| `B` | ptr | in |  |
| `Mat33F` | ptr | out |  |

### QuerySelectS32ByBool

Query. `game.query.SelectS32ByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `TrueValue` | int | in | `0` |
| `FalseValue` | int | in | `0` |
| `S32` | int | out |  |

### QuerySelectStringByBool

Query. `game.query.SelectStringByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `A` | string | in |  |
| `B` | string | in |  |
| `String` | string | out |  |

### QuerySelectTargetSlotsByBool

Query. `game.query.SelectTargetSlotsByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `True` | [TargetSlots](../enums.md#targetslots) | in |  |
| `False` | [TargetSlots](../enums.md#targetslots) | in |  |
| `Result` | int | out |  |

### QuerySelectVector3fByBool

Query. `game.query.SelectVector3fByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `A` | vec3 | in |  |
| `B` | vec3 | in |  |
| `Vector` | vec3 | out |  |

### QuerySelfShootableActorDataByHash

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hash` | ptr | in |  |
| `Index` | int | in | `0` |
| `initVel` | vec3 | out |  |
| `Position` | vec3 | out |  |
| `ActorLink` | ptr | out |  |
| `IsFind` | bool | out |  |

### QuerySensorHitGetAtHitInfo

Query. `game.query.SensorHitGetAtHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |
| `IsGuard` | bool | out |  |
| `IsGuardJust` | bool | out |  |

### QuerySensorHitGetDogLastAttacker

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGetAttackerLink` | bool | out |  |
| `LastAttackerLink` | ptr | out |  |

### QuerySensorHitGetLastAttacker

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerType` | int | out |  |
| `LastAttackerPos` | vec3 | out |  |
| `LastAttackerVel` | vec3 | out |  |
| `LastAttacker` | ptr | out |  |

### QuerySensorHitGetLastAttackerDomesticAnimalDedicated

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHIt` | bool | out |  |
| `IsValidAttackerLink` | bool | out |  |
| `IsValidPerceiveData` | bool | out |  |
| `LastAttackerLink` | ptr | out |  |
| `PerceciveData` | ptr | out |  |
| `LastAttackerPos` | vec3 | out |  |

### QuerySensorHitGetRequestChangeAtLayer

Query. `game.query.SensorHitGetRequestChangeAtLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequest` | bool | out |  |
| `AtSensorLayer` | int | out |  |

### QuerySensorHitGetTgHitPos

Query. `game.query.SensorHitGetTgHitPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QuerySensorHitIsContactSubLayerSensor

Query. `game.query.SensorHitIsContactSubLayerSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubLayerSensor` | int | in |  |
| `Bool` | bool | out |  |

### QuerySensorHitIsHitSpecifiedTg

Query. `game.query.SensorHitIsHitSpecifiedTg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodySensor` | ptr | in |  |
| `Bool` | bool | out |  |

### QuerySensorHitIsHitTg

Query. `game.query.SensorHitIsHitTg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckPlayerAttackOnly` | bool | fixed |  |
| `IsHit` | bool | out |  |

### QuerySensorHitIsHitTgExtention

Query. `game.query.SensorHitIsHitTgExtention(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckPlayerAttackOnly` | bool | fixed |  |
| `IsHit` | bool | out |  |
| `IsIgnoreWeaponAttackByOther` | bool | fixed |  |
| `IsIgnoreHit` | bool | out |  |

### QuerySensorHitIsMatchAttackerType

Query. `game.query.SensorHitIsMatchAttackerType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerTypeA` | int | in |  |
| `AttackerTypeB` | int | in |  |
| `Bool` | bool | out |  |

### QuerySensorIsAtHitTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Actor` | ptr | out |  |
| `IsHit` | bool | out |  |

### QuerySensorIsAtHitTargetAndRideable

Query. `game.query.SensorIsAtHitTargetAndRideable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `RiderType` | [RiderType](../enums.md#ridertype) | in | `None` |
| `IsHit` | bool | out |  |

### QueryShapeCastRigidLayerUseHitMask

Query. `game.query.ShapeCastRigidLayerUseHitMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `Default` |
| `SubLayerHitMask` | int | in |  |
| `isHit` | bool | out |  |
| `HitPosition` | vec3 | out |  |

### QuerySheathParentIsShooterPrepared

Query; reads its owner (an actor: `"player"`). `game.query.SheathParentIsShooterPrepared(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryShootIsAnyShootableInShootState

Query. `game.query.ShootIsAnyShootableInShootState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableActorName` | string | in |  |
| `Result` | bool | out |  |

### QueryShootTargetPos

Query. `game.query.ShootTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TagetDirAcceptAngle` | float | fixed |  |
| `OnEnterOnly` | bool | fixed |  |
| `ShootTargetDistMin` | float | fixed |  |
| `BasePos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `OffsetRateByDist` | float | in |  |
| `OffsetRangeMin` | float | in |  |
| `OffsetRangeMax` | float | in |  |
| `OffsetRangeMinOutOfScreen` | float | in |  |
| `OffsetRangeMaxOutOfScreen` | float | in |  |

### QueryShootableGetCreatorPos

Query. `game.query.ShootableGetCreatorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Pos` | vec3 | out |  |

### QueryShootableGetInitVel

Query. `game.query.ShootableGetInitVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitVel` | vec3 | out |  |
| `InitAngVel` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryShootableGetShootActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | out |  |

### QueryShootableGetShootableType

Query. `game.query.ShootableGetShootableType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableType` | int | out |  |

### QueryShootableGetState

Query. `game.query.ShootableGetState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableState` | int | out |  |

### QueryShootableGetStateByActor

Query. `game.query.ShootableGetStateByActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ShootableState` | int | out |  |

### QueryShootableGetTargetPos

Query. `game.query.ShootableGetTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |

### QueryShootableIIsCreatorValidAndDependencySet

Query. `game.query.ShootableIIsCreatorValidAndDependencySet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryShootableIsCreatorValid

Query. `game.query.ShootableIsCreatorValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryShootableIsShooterDamageTrig

Query. `game.query.ShootableIsShooterDamageTrig(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDamageTrig` | bool | out |  |

### QueryShooterGetActiveShootableNum

Query. `game.query.ShooterGetActiveShootableNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `CalcNums` | int | out |  |

### QueryShooterGetPreparedActorIndex

Query. `game.query.ShooterGetPreparedActorIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Index` | int | out |  |

### QueryShooterGetPreparedActorPosition

Query. `game.query.ShooterGetPreparedActorPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Position` | vec3 | out |  |

### QueryShooterHasAnySleepingPrepareableActors

Query. `game.query.ShooterHasAnySleepingPrepareableActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsIncludeReady` | bool | in | `0` |
| `HasPrepareableActor` | bool | out |  |

### QueryShooterHasPreparedActor

Query. `game.query.ShooterHasPreparedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasPreparedActor` | bool | out |  |
| `ActorNameHash` | ptr | out |  |

### QueryShooterHasShooterComponent

Query. `game.query.ShooterHasShooterComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasShooter` | bool | out |  |

### QueryShooterIsAttachedSpecialPartsShootableHitTargetActor

Query. `game.query.ShooterIsAttachedSpecialPartsShootableHitTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `ShootableActorName` | string | in |  |
| `ShootableActorIndex` | int | in | `-1` |
| `ShootableState` | int | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsHit` | bool | out |  |
| `IsGuarded` | bool | out |  |

### QueryShooterIsPrepareable

Query. `game.query.ShooterIsPrepareable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `PrepareNum` | int | in | `1` |
| `IsPrepareable` | bool | out |  |

### QueryShooterIsPreparedActor

Query. `game.query.ShooterIsPreparedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsPrepared` | bool | out |  |

### QueryShooterIsShootableDamageTargetActor

Query. `game.query.ShooterIsShootableDamageTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableActorName` | string | in |  |
| `ShootableActorIndex` | int | in | `-1` |
| `ShootableState` | int | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsDamage` | bool | out |  |

### QueryShooterIsShootableHitTargetActor

Query. `game.query.ShooterIsShootableHitTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableActorName` | string | in |  |
| `ShootableActorIndex` | int | in | `-1` |
| `ShootableState` | int | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsHit` | bool | out |  |
| `IsGuarded` | bool | out |  |
| `IsGuardJust` | bool | out |  |

### QueryShooterIsShootableJustGuardRefected

Query. `game.query.ShooterIsShootableJustGuardRefected(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableKey` | string | in |  |
| `Index` | int | in | `-1` |
| `IsReflected` | bool | out |  |

### QueryShopGetPriceAplliedPriceOffset

Query. `game.query.ShopGetPriceAplliedPriceOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `HasPriceOffset` | bool | out |  |
| `Price` | int | out |  |

### QuerySledIsGraggedBySunazarashi

Query. `game.query.SledIsGraggedBySunazarashi(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDragged` | bool | out |  |

### QuerySliderBlockCalcPos

Query. `game.query.SliderBlockCalcPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `F32` | float | out |  |
| `IsPosMin` | bool | out |  |
| `IsPosMax` | bool | out |  |

### QuerySmallDungeonType

Query. `game.query.SmallDungeonType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | out |  |

### QuerySmallKeyNum

Query. `game.query.SmallKeyNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Num` | int | out |  |

### QuerySnappingIsSnappingStarted

Query. `game.query.SnappingIsSnappingStarted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStarted` | bool | out |  |

### QuerySpecialPartsIsAttachedGiantGolem

Query. `game.query.SpecialPartsIsAttachedGiantGolem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPartsIsAttachedRaumiGolem

Query; reads its owner (an actor: `"player"`). `game.query.SpecialPartsIsAttachedRaumiGolem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPowerGetNumCombinedActor

Query. `game.query.SpecialPowerGetNumCombinedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QuerySpecialPowerIsAutoBuildDisplayMode

Query. `game.query.SpecialPowerIsAutoBuildDisplayMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPowerIsImaginaryAutoBuildedActor

Query. `game.query.SpecialPowerIsImaginaryAutoBuildedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPowerIsRewindingByReverseRecorder

Query. `game.query.SpecialPowerIsRewindingByReverseRecorder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPowerIsShortRewoundDistance

Query. `game.query.SpecialPowerIsShortRewoundDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Threshold` | float | in |  |
| `Bool` | bool | out |  |

### QuerySpecialPowerReceiverIsBeingManipulatedBySpecialPower

Query. `game.query.SpecialPowerReceiverIsBeingManipulatedBySpecialPower(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IncludeMotionManupilated` | bool | in | `0` |
| `Bool` | bool | out |  |

### QuerySpecialPowerReceiverIsCombinedSelf

Query. `game.query.SpecialPowerReceiverIsCombinedSelf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySpecialPowerReceiverIsCombinedWithCoupler

Query. `game.query.SpecialPowerReceiverIsCombinedWithCoupler(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `HasCombined` | bool | out |  |

### QuerySplitMessageIDToMstxtAndLabel

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | string | in |  |
| `Mstxt` | string | out |  |
| `Label` | string | out |  |

### QueryStalGiantEyeGetBodyPositionAndRotation

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | out |  |
| `Vector` | vec3 | out |  |

### QueryStringIsEqual

Query. `game.query.StringIsEqual(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StringA` | string | in |  |
| `StringB` | string | in |  |
| `IsEqual` | bool | out |  |

### QuerySunazarashiCalcNextTowingVelocity

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSupported` | bool | in | `0` |
| `Accel` | float | in |  |
| `AttFrontRotate` | float | in |  |
| `MinSpeed` | float | in |  |
| `MaxSpeed` | float | in |  |
| `Velocity` | vec3 | out |  |
| `IsFalling` | bool | out |  |

### QuerySunazarashiCheckCliffWithLOS

Query. `game.query.SunazarashiCheckCliffWithLOS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckCliffFrames` | float | fixed |  |
| `CheckCliffDist` | float | fixed |  |
| `IsCliff` | bool | out |  |

### QuerySunazarashiCheckWallHit

Query. `game.query.SunazarashiCheckWallHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WallAngleThreshold` | float | in |  |
| `HitAngle` | float | in |  |
| `IsHit` | bool | out |  |

### QuerySunazarashiIsMaterialEnableSwimSnazarashi

Query. `game.query.SunazarashiIsMaterialEnableSwimSnazarashi(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Material` | int | in |  |
| `Bool` | bool | out |  |

### QuerySunazarashiSledPossibleRidden

Query. `game.query.SunazarashiSledPossibleRidden(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPossibleRidden` | bool | out |  |

### QuerySwarmGetAvoidDir

Query. `game.query.SwarmGetAvoidDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QuerySwarmIsHitFromFront

Query. `game.query.SwarmIsHitFromFront(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QuerySweepOutIsSweepOutEnd

Query. `game.query.SweepOutIsSweepOutEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutKeyName` | string | in |  |
| `IsSweepOutEnd` | bool | out |  |

### QuerySwitchHitBeamosBeamHitBeam

Query. `game.query.SwitchHitBeamosBeamHitBeam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyName` | string | in | `TgtBody` |
| `ExternalDamageTypes` | int | in |  |
| `IsHit` | bool | out |  |

### QuerySwitchS32ByBool

Query. `game.query.SwitchS32ByBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `A` | int | in | `0` |
| `B` | int | in | `0` |
| `Bool` | bool | in | `0` |
