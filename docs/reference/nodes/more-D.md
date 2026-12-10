<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-D

153 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteDACRecycleBoxCreateCapsule

Execute. refused: it has member objects its constructor makes.

### ExecuteDACReleaseAllActorsFromContainer

Execute. `game.execute.DACReleaseAllActorsFromContainer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitialLinearVelocity` | vec3 | in |  |

### ExecuteDACRequestLiftActor

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | ptr | in |  |
| `LiftThrowParamKey` | string | in | `Default` |

### ExecuteDACSetIsUseOverwriteOffsetBones

Execute. `game.execute.DACSetIsUseOverwriteOffsetBones(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUse` | bool | in | `0` |

### ExecuteDACSetOverwriteOffsetBonesForCarryBox

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName0` | string | fixed |  |
| `BoneName1` | string | fixed |  |
| `BoneName2` | string | fixed |  |
| `BoneName3` | string | fixed |  |
| `BoneName4` | string | fixed |  |

### ExecuteDamageKnockBack

Execute. `game.execute.DamageKnockBack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConsiderCurrentRerverseVelocity` | bool | fixed |  |
| `LinearVel` | float | in |  |
| `ReduceRotVelRate` | float | in |  |
| `ReduceLinearVelRateOnGround` | float | in |  |
| `ReduceLinearVelRateInAir` | float | in |  |
| `IsKnockBackAgain` | bool | in | `1` |
| `IsKnockBackVelXZ` | bool | in | `0` |
| `KnockBackFrame` | float | in |  |
| `AdditionalVel` | vec3 | in |  |
| `IsCheckCliff` | bool | in | `0` |
| `CheckCliffDistance` | float | in |  |
| `CancelCheckCliffDistance` | float | in |  |
| `CheckCliffExtraReduceRate` | float | in |  |

### ExecuteDamageKnockBackAir

Execute. `game.execute.DamageKnockBackAir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBusyUntilLanding` | bool | fixed |  |
| `IsDisableUpdateRot` | bool | fixed |  |
| `ImpactSpeed` | float | in |  |
| `RiseSpeed` | float | in |  |
| `ReduceRatioFalling` | float | in |  |
| `ReduceRatioOnGround` | float | in |  |
| `LastSpeedMaintainRatio` | float | in |  |

### ExecuteDamageKnockBackBase

Execute. `game.execute.DamageKnockBackBase(params?, owner?)`.

### ExecuteDamageKnockBackDungeonBossZonau

Execute. `game.execute.DamageKnockBackDungeonBossZonau(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVel` | float | in |  |
| `ReduceRotVelRate` | float | in |  |
| `ReduceLinearVelRate` | float | in |  |

### ExecuteDeathSignalDeathProcedure

Execute. `game.execute.DeathSignalDeathProcedure(params?, owner?)`.

### ExecuteDebugAppLog

Execute. `game.execute.DebugAppLog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enter_Execute` | bool | fixed |  |
| `Update_Execute` | bool | fixed |  |
| `Leave_Execute` | bool | fixed |  |
| `LogLevelDebug` | bool | fixed |  |
| `LogLevelInfo` | bool | fixed |  |
| `LogLevelImportant` | bool | fixed |  |
| `Category` | string | in | `Game` |
| `Message` | string | in |  |

### ExecuteDebugAppTelop

Execute. `game.execute.DebugAppTelop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enter_Execute` | bool | fixed |  |
| `Update_Execute` | bool | fixed |  |
| `Leave_Execute` | bool | fixed |  |
| `Name` | string | in |  |
| `Message` | string | in |  |
| `Test` | float | out |  |

### ExecuteDebugBirdCheckContactGround

Execute. `game.execute.DebugBirdCheckContactGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayCastLength` | float | in |  |

### ExecuteDebugCheckProcessingTime

Execute. `game.execute.DebugCheckProcessingTime(params?, owner?)`.

### ExecuteDebugDrawArrowStartEnd

Execute. `game.execute.DebugDrawArrowStartEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WidthScale` | float | fixed |  |
| `Color` | int | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |

### ExecuteDebugDrawBreakArea

Execute. `game.execute.DebugDrawBreakArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `HorizontalRestrictionDist` | float | in |  |
| `VerticalRestrictionDist` | float | in |  |
| `FrontDir` | vec3 | in |  |

### ExecuteDebugDrawRangeKeepMoveState

Execute. `game.execute.DebugDrawRangeKeepMoveState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Label` | string | in |  |

### ExecuteDebugDrawSphere

Execute. `game.execute.DebugDrawSphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |
| `Color` | int | in |  |
| `Alpha` | float | in |  |
| `DrawFrames` | float | in |  |

### ExecuteDebugEntryArrowPosAndDir

Execute. `game.execute.DebugEntryArrowPosAndDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LengthScale` | float | fixed |  |
| `WidthScale` | float | fixed |  |
| `NormalizeDirection` | bool | fixed |  |
| `Color` | int | fixed |  |
| `Position` | vec3 | in |  |
| `Direction` | vec3 | in |  |

### ExecuteDebugEntryCylinder

Execute. `game.execute.DebugEntryCylinder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BottomCircleCenterPos` | vec3 | in |  |
| `TopCircleCenterPos` | vec3 | in |  |
| `Radius` | float | in |  |
| `RGB` | int | in |  |
| `Alpha` | float | in |  |
| `DrawFrames` | int | in | `1` |

### ExecuteDebugEntryDemoProductSupportComment

Execute. `game.execute.DebugEntryDemoProductSupportComment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Text1` | string | in |  |
| `Text2` | string | in |  |
| `Text3` | string | in |  |
| `Text4` | string | in |  |
| `Text5` | string | in |  |
| `TextColor` | int | in |  |
| `BgColor` | int | in |  |
| `BgAlpha` | int | in |  |
| `BgAlignW` | int | in |  |
| `BgAlignH` | int | in |  |
| `DispTime` | int | in |  |

### ExecuteDebugEntryLine

Execute. `game.execute.DebugEntryLine(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Color` | int | in |  |
| `DrawFrames` | int | in | `1` |

### ExecuteDebugEntryPhysicsEntityShape

Execute. `game.execute.DebugEntryPhysicsEntityShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Color` | int | in |  |
| `Alpha` | float | in |  |

### ExecuteDebugEntryRigidBodyShape

Execute. `game.execute.DebugEntryRigidBodyShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `RigidBodyEntity` | ptr | in |  |
| `RigidBodySensor` | ptr | in |  |
| `RigidBodyControllerName` | string | in |  |
| `Color` | int | in |  |
| `Alpha` | float | in |  |
| `DrawFrame` | int | in | `1` |

### ExecuteDebugEntrySphere

Execute. `game.execute.DebugEntrySphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWire` | bool | in | `0` |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |
| `Color` | int | in |  |

### ExecuteDebugEntryWireCylinder

Execute. `game.execute.DebugEntryWireCylinder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BottomCircleCenterPos` | vec3 | in |  |
| `TopCircleCenterPos` | vec3 | in |  |
| `Radius` | float | in |  |
| `RGB` | int | in |  |
| `Alpha` | float | in |  |
| `DrawFrames` | int | in | `1` |

### ExecuteDebugExecuteEntryArrowVector

Execute. `game.execute.DebugExecuteEntryArrowVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ColorType` | int | fixed |  |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |

### ExecuteDebugExecutePrintInputf32

Execute. `game.execute.DebugExecutePrintInputf32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPrintWhenEnter` | bool | fixed |  |
| `IsPrintWhenUpdate` | bool | fixed |  |
| `IsPrintWhenLeave` | bool | fixed |  |
| `F32` | float | in |  |

### ExecuteDebugExecutePrintPropertyString

Execute. `game.execute.DebugExecutePrintPropertyString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DebugPrintString` | string | fixed |  |
| `IsPrintWhenEnter` | bool | fixed |  |
| `IsPrintWhenUpdate` | bool | fixed |  |
| `IsPrintWhenLeave` | bool | fixed |  |
| `IsPrintProductRom` | bool | fixed |  |

### ExecuteDebugLogPositionStuck

Execute. `game.execute.DebugLogPositionStuck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExecuteOnlyAtEnter` | bool | fixed |  |
| `Category` | string | in | `Game.AI.CheckWallHit` |
| `Message` | string | in |  |
| `IsHitWall` | bool | in | `0` |
| `ContactWallPoint` | vec3 | in |  |
| `HitRigidBody` | ptr | in |  |
| `HitCastPosition` | vec3 | in |  |
| `HitPosition` | vec3 | in |  |

### ExecuteDebugLynelAttentionPoint

Execute. `game.execute.DebugLynelAttentionPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamagePoint` | int | fixed |  |
| `NearPoint` | int | fixed |  |
| `MiddlePoint` | int | fixed |  |
| `TiredPoint` | int | fixed |  |
| `AimPoint` | int | fixed |  |
| `AttackPoint` | int | fixed |  |
| `DrawPoint` | int | fixed |  |
| `SpecialPowerPoint` | int | fixed |  |
| `AttackTypeZonauGearPoint` | int | fixed |  |
| `ZonauGearPoint` | int | fixed |  |
| `SagePoint` | int | fixed |  |
| `StartForceBattlePoint` | int | fixed |  |
| `IsDamage` | bool | in | `0` |
| `IsNear` | bool | in | `0` |
| `IsMiddle` | bool | in | `0` |
| `IsTired` | bool | in | `0` |
| `IsAim` | bool | in | `0` |
| `IsAttackPoint` | bool | in | `0` |
| `IsDrawPointIs` | bool | in | `0` |
| `IsSpecialPower` | bool | in | `0` |
| `IsAttackTypeZonauGear` | bool | in | `0` |
| `IsZonauGear` | bool | in | `0` |
| `IsSage` | bool | in | `0` |
| `IsMask` | bool | in | `0` |
| `IsStartForceBattle` | bool | in | `0` |

### ExecuteDebugSandwormSetCircleMoveInfo

Execute. `game.execute.DebugSandwormSetCircleMoveInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CircleMoveState` | int | in | `0` |
| `CircleMoveRadius` | float | in |  |
| `DirectionRate` | float | in |  |
| `IsOnValidFace` | bool | in | `0` |
| `PrevIsOnValidFace` | bool | in | `0` |

### ExecuteDebugSandwormSetInvokeMoveActionInfo

Execute. `game.execute.DebugSandwormSetInvokeMoveActionInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVariation` | string | in |  |
| `IsUsePathFinding` | bool | in | `0` |
| `IsUsePathFindingOnSetting` | bool | in | `0` |
| `IsUseNavMeshCaracterAvoidance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteDebugSandwormSetTurnAroundInfo

Execute. `game.execute.DebugSandwormSetTurnAroundInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BattleState` | int | in | `0` |
| `AttackState` | int | in | `0` |

### ExecuteDecideFollowOrderTarget

Execute. `game.execute.DecideFollowOrderTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemberDataList` | ptr | in |  |

### ExecuteDeepHoleArea

Execute. `game.execute.DeepHoleArea(params?, owner?)`.

### ExecuteDeleteActorAtClearEnemyDungeon

Execute. `game.execute.DeleteActorAtClearEnemyDungeon(params?, owner?)`.

### ExecuteDeleteHorseRaceObjectReferencedByNPC

Execute. refused: it has member objects its constructor makes.

### ExecuteDgnObjWaterPipeSound

Execute. refused: it has member objects its constructor makes.

### ExecuteDisableCharacterFollowSurfaceAutoReset

Execute. `game.execute.DisableCharacterFollowSurfaceAutoReset(params?, owner?)`.

### ExecuteDisableModelOnlyLODInDelayForNotice

Execute. `game.execute.DisableModelOnlyLODInDelayForNotice(params?, owner?)`.

### ExecuteDisableThreatImmediatelyAfterGeneration

Execute. refused: it has member objects its constructor makes.

### ExecuteDisplayOpeningText

Execute. `game.execute.DisplayOpeningText(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageID` | string | in |  |

### ExecuteDogFrendlinessUpdate

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NearFriendDist` | float | fixed |  |
| `MaxFollowDist` | float | fixed |  |
| `FollowFriendDecayRate` | float | fixed |  |
| `FarFriendFriendlyDist` | float | fixed |  |
| `FarFriendDist` | float | fixed |  |
| `FarFriendDecayRate` | float | fixed |  |
| `NoMoveFriendDecayRate` | float | fixed |  |
| `NearFriendRate` | float | fixed |  |
| `mpFarFriendDecayRate` | float | fixed |  |
| `PerceptionDataList` | ptr | in |  |
| `IsMovePlayer` | bool | in | `0` |
| `IsFoundPlayer` | bool | in | `0` |
| `IsFriendly` | bool | in | `0` |
| `PlayerPos` | vec3 | in |  |
| `DistToTarget` | float | in |  |
| `DistToHomePos` | float | in |  |
| `FriendlinessUpVal` | float | out |  |

### ExecuteDogMessageReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFriendly` | bool | in | `0` |
| `IsAllowedToGuide` | bool | in | `0` |
| `ActorPos` | vec3 | in |  |
| `EatCount` | int | in | `0` |
| `DogConnectingReferenceLinkCount` | int | in | `0` |
| `TreasurePos` | vec3 | in |  |

### ExecuteDogMessageSender

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFriendly` | bool | in | `0` |
| `EatCount` | int | in | `0` |
| `IsAllowedToGuide` | bool | in | `0` |
| `ActorPos` | vec3 | in |  |

### ExecuteDogRailMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RatePosDist` | float | in |  |
| `CalcRateRange` | float | in |  |
| `DistToReachRailPoint` | float | in |  |
| `DistToReachTeasure` | float | in |  |
| `TreasurePos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |
| `IsStartRailMove` | bool | out |  |
| `IsReachEndPoint` | bool | out |  |

### ExecuteDomesticAnimalHomePosInitialize

Execute. `game.execute.DomesticAnimalHomePosInitialize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | fixed |  |
| `MorningEndTime` | int | fixed |  |
| `NightBeginTime` | int | fixed |  |
| `DayHomePosInstanceName` | string | fixed |  |
| `NightHomePosInstanceName` | string | fixed |  |
| `HomePos` | vec3 | out |  |

### ExecuteDomesticAnimalUpdateAnimalWait

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | fixed |  |
| `SmoothStopFrames` | float | fixed |  |
| `SmoothStopFramesGear3` | float | fixed |  |
| `MinFramesGear1` | float | fixed |  |
| `IsCourbetteEnabled` | bool | fixed |  |
| `IsLight` | bool | fixed |  |
| `UseLocalSteering` | bool | in | `1` |
| `IsFixAxisY` | bool | fixed |  |

### ExecuteDongoManagerUpdate

Execute. refused: it has member objects its constructor makes.

### ExecuteDoungeonBossZoraSharkMigration

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomePos` | vec3 | in |  |
| `Radius` | float | in |  |
| `Speed` | float | in |  |
| `BattleTargetPos` | vec3 | in |  |
| `IsBusy` | bool | out |  |

### ExecuteDrakeBurstBeamLargeElectric

Execute. refused: it has member objects its constructor makes.

### ExecuteDrakeBurstBeamLargeIce

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackStateTime` | float | in |  |
| `AttackStateTimePlay` | float | in |  |
| `AttackInterval` | float | in |  |
| `AttackIntervalPlay` | float | in |  |
| `IcicleInitSpeed` | float | in |  |

### ExecuteDrakeBurstBeamSmallIceImpact

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitSize` | vec3 | in |  |
| `TargetSize` | vec3 | in |  |
| `SignalTIme` | float | in |  |
| `GrowSpeedAtkMpf` | float | in |  |
| `FramesBreakAfterGrow` | float | in |  |

### ExecuteDrakeDown

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |

### ExecuteDrakeFallTowardsSafePos

Execute. `game.execute.DrakeFallTowardsSafePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxImpulseStrength` | float | in |  |

### ExecuteDrakeIceBreathForBurstBeam

Execute. refused: it has member objects its constructor makes.

### ExecuteDrakeLightning

Execute. refused: it has member objects its constructor makes.

### ExecuteDrakeSmallBurstBeamRapidFireAttack

Execute. `game.execute.DrakeSmallBurstBeamRapidFireAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TargetPosRandomOffsetAmount` | vec3 | in |  |
| `AttackInterval` | float | in |  |
| `TotalShotsToFire` | int | in | `15` |

### ExecuteDrakeUtility

Execute. refused: it has member objects its constructor makes.

### ExecuteDrakeWind

Execute. `game.execute.DrakeWind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |
| `Length` | float | in |  |
| `MoveSpeed` | float | in |  |
| `FlyingDistance` | float | in |  |

### ExecuteDropBreakWeaponUnEquiped

Execute. `game.execute.DropBreakWeaponUnEquiped(params?, owner?)`.

### ExecuteDung

Execute. `game.execute.Dung(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SmokeInterval` | float | in |  |
| `SmokeActor` | string | in |  |

### ExecuteDynamicFireWood

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteDynamicFireWoodPostCalc

Execute. `game.execute.DynamicFireWoodPostCalc(params?, owner?)`.

### OneShoDACChangeEnableLiftedActorInteractiveComponent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DACChangeEnableLiftedActorInteractiveComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotDACSetThrowIntoRecycleBoxFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DACSetThrowIntoRecycleBoxFlag(params?, owner?)`.

### OneShotDACSetVisibleOffCarryBoxActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DACSetVisibleOffCarryBoxActors(params?, owner?)`.

### OneShotDamageCalculatorChangeIsOnlyFellableByPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DamageCalculatorChangeIsOnlyFellableByPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotDamageCalculatorSetDisableCalcHeadShot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DamageCalculatorSetDisableCalcHeadShot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in | `1` |

### OneShotDamageToAttachEquipment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DamageToAttachEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsThisShootActor` | bool | in | `0` |

### OneShotDeathRegisterRespawnSyncCallbackCreator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeathRegisterRespawnSyncCallbackCreator(params?, owner?)`.

### OneShotDeathRequestDeath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeathRequestDeath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DeathReson` | [DeathReason](../enums.md#deathreason) | in |  |

### OneShotDeathRequestDeathToTargetActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeathRequestDeathToTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Eat` |
| `DeeathReason` | [DeathReason](../enums.md#deathreason) | in | `Eaten` |

### OneShotDeathReset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeathReset(params?, owner?)`.

### OneShotDeathSetIsRejectAllDeathReasons

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeathSetIsRejectAllDeathReasons(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReject` | bool | in | `0` |

### OneShotDebugLynelSetRideAttentionInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DebugLynelSetRideAttentionInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnter` | bool | in | `0` |

### OneShotDecideOfCookingServe

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DecideOfCookingServe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |
| `ElapsedHour` | int | in | `0` |

### OneShotDeleteMemoryData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in |  |

### OneShotDeleteSelectNameActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteSelectNameActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### OneShotDeleteThisKeyCrystal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteThisKeyCrystal(params?, owner?)`.

### OneShotDestroyPrevMinusMapMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DestroyPrevMinusMapMask(params?, owner?)`.

### OneShotDisableAnimDriven

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DisableAnimDriven(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInvalid` | bool | in | `0` |

### OneShotDisableAreaCullingDuringEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DisableAreaCullingDuringEvent(params?, owner?)`.

### OneShotDoneBloodyMoonWorldMgr

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DoneBloodyMoonWorldMgr(params?, owner?)`.

### OneShotDongoSetEatData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DongoSetEatData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DongoID` | int | in | `0` |

### OneShotDoorSetStartOpenFrame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DoorSetStartOpenFrame(params?, owner?)`.

### OneShotDrakeBrainInitialization

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DrakeBrainInitialization(params?, owner?)`.

### OneShotDrakeResetHeadLife

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DrakeResetHeadLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DrakeHead` | int | in |  |
| `ResetAllHead` | bool | in | `0` |

### OneShotDropChangeGameDataFromCreator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropChangeGameDataFromCreator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StructHash` | ptr | in |  |
| `BoolHash` | ptr | in |  |

### OneShotDropDrop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropDrop(params?, owner?)`.

### OneShotDropDropUseAI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropDropUseAI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetDropPos` | bool | in | `1` |
| `DropPos` | vec3 | in |  |

### OneShotDropReserveDropItemCreate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropReserveDropItemCreate(params?, owner?)`.

### OneShotDropResetForceDropPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropResetForceDropPos(params?, owner?)`.

### OneShotDropRetryDropItemPreSelect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropRetryDropItemPreSelect(params?, owner?)`.

### OneShotDropSetDropValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropSetDropValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### OneShotDropSetForceDropPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropSetForceDropPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceAllPostureType` | bool | fixed |  |
| `Pos` | vec3 | in |  |

### OneShotDropSetOverWriteParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DropSetOverWriteParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OverwriteParam` | ptr | in |  |

### OneShotDyeCurrentEquipArmor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DyeCurrentEquipArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DyeColorHash` | ptr | in |  |

### OneShotDynamicActorContainerReleaseActorFromContainer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DynamicActorContainerReleaseActorFromContainer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |

### OneShotDynamicActorContainerReleaseActorFromContainerWithDropMtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DynamicActorContainerReleaseActorFromContainerWithDropMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `Mat34F` | ptr | in |  |

### OneShotDynamicShutterGroundConstraintSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DynamicShutterGroundConstraintSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `OpenMoveAxis` | vec3 | in |  |
| `MoveDistance` | float | in |  |
| `IsSetUpWithOpenState` | bool | in | `0` |

### OneshotDACRequestMoveFromOtherDynamicActorContainerFromCarryBox

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DACRequestMoveFromOtherDynamicActorContainerFromCarryBox(params?, owner?)`.

### OneshotDACReturnToRBoxBB

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DACReturnToRBoxBB(params?, owner?)`.

### OneshotDeactiveAtSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeactiveAtSensor(params?, owner?)`.

### OneshotDeactivePosVibrateChecker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeactivePosVibrateChecker(params?, owner?)`.

### OneshotDeleteCraftObject

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteCraftObject(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DeleteItem` | ptr | in |  |

### OneshotDeleteFigureInArea

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteFigureInArea(params?, owner?)`.

### OneshotDeleteSpreadSupportActiveFormAH

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteSpreadSupportActiveFormAH(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorHolderKey` | string | in |  |
| `IsForceDelete` | bool | in | `0` |
| `DeleteCenter` | vec3 | in |  |
| `Index` | int | out |  |
| `DeleteMatrix` | ptr | out |  |

### OneshotDeleteTargetFromMemory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DeleteTargetFromMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |

### OneshotDisableRecentTalkFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DisableRecentTalkFlag(params?, owner?)`.

### OneshotDoNothing

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DoNothing(params?, owner?)`.

### QueryDACGetActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsValid` | bool | out |  |
| `ActorLink` | ptr | out |  |

### QueryDACGetActorsNum

Query. `game.query.DACGetActorsNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExcludeNeutral` | bool | fixed |  |
| `Count` | int | out |  |

### QueryDACGetWaitActorsNum

Query. `game.query.DACGetWaitActorsNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Count` | int | out |  |

### QueryDACIsInDynamicActorContainer

Query. `game.query.DACIsInDynamicActorContainer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInDynamicActorContainer` | bool | out |  |

### QueryDamageCalculatorGetDamage

Query; reads its owner (an actor: `"player"`). `game.query.DamageCalculatorGetDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |
| `IsDamaged` | bool | out |  |
| `Damage` | int | out |  |
| `DamageIntensity` | int | out |  |
| `DamageGuardType` | int | out |  |
| `IsHeadshotDamage` | bool | out |  |

### QueryDamageCalculatorGetKnockBackDirection

Query. `game.query.DamageCalculatorGetKnockBackDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KnockBackDir` | vec3 | out |  |
| `IsSuccessCalcKnockBackDir` | bool | out |  |

### QueryDamageCalculatorGetKnockBackRate

Query. `game.query.DamageCalculatorGetKnockBackRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rate` | float | out |  |

### QueryDamageCalculatorIsAttackedFromOnlyUnTargetAffiliation

Query. `game.query.DamageCalculatorIsAttackedFromOnlyUnTargetAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttackedFromOnlyUnTargetAffiliation` | bool | out |  |
| `AttackerPos` | vec3 | out |  |

### QueryDamageCalculatorIsDamageMeleeAttack

Query. `game.query.DamageCalculatorIsDamageMeleeAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDamageCalculatorIsDamageWithAttackIdentifier

Query. `game.query.DamageCalculatorIsDamageWithAttackIdentifier(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackIdentifier` | string | in |  |
| `IsDamage` | bool | out |  |

### QueryDamageCalculatorIsEverAttacked

Query. `game.query.DamageCalculatorIsEverAttacked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEverAttacked` | bool | out |  |

### QueryDamageCalculatorIsOnDamageAtrribute

Query. `game.query.DamageCalculatorIsOnDamageAtrribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageAttribute` | int | in |  |
| `Bool` | bool | out |  |

### QueryDamageCalculatorIsOnDamageType

Query. `game.query.DamageCalculatorIsOnDamageType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExternalDamageTypes` | int | in |  |
| `Bool` | bool | out |  |

### QueryDamageCalculatorIsOnDamageTypeAny

Query. `game.query.DamageCalculatorIsOnDamageTypeAny(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDamageCalculatorIsTgAliasSensorHit

Query. `game.query.DamageCalculatorIsTgAliasSensorHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasSensor` | int | in |  |
| `IsHit` | bool | out |  |

### QueryDeadFishFloatWaterSpeed

Query. `game.query.DeadFishFloatWaterSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterDepth` | float | fixed |  |
| `FloatDepth` | float | fixed |  |
| `FloatRadius` | float | fixed |  |
| `FloatCycleTime` | float | fixed |  |
| `ChangeDepthSpeed` | float | fixed |  |
| `CurrentFloatSpeed` | float | in |  |
| `ActWaterDepth` | float | in |  |
| `FloatSpeed` | float | out |  |

### QueryDeathIsDead

Query. `game.query.DeathIsDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDead` | bool | out |  |
| `DeathReason` | int | out |  |
| `SubDeathReason` | int | out |  |
| `IsAttachmentIgnitionDeathReason` | bool | out |  |

### QueryDebugGoronSageWarp

Query. `game.query.DebugGoronSageWarp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStartJump` | bool | out |  |

### QueryDebugIsPhysicsStablePatrol

Query. `game.query.DebugIsPhysicsStablePatrol(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDebugSageNoCombat

Query. `game.query.DebugSageNoCombat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDebugSageWarp

Query. `game.query.DebugSageWarp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDecideActionOfLargeDungeonWindCannon

Query. `game.query.DecideActionOfLargeDungeonWindCannon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | int | out |  |

### QueryDeg2RadVector

Query. `game.query.Deg2RadVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Degree` | vec3 | in |  |
| `Radiun` | vec3 | out |  |

### QueryDelayInputBool

Query. `game.query.DelayInputBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | bool | in | `0` |
| `DelayFrames` | float | in |  |
| `Output` | bool | out |  |

### QueryDirRotateToTargetFromBone

Query. `game.query.DirRotateToTargetFromBone(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `Partial` | string | in |  |
| `TargetPos` | vec3 | in |  |
| `IsPulseHoldEvent` | bool | in | `0` |
| `IsActiveHoldEvent` | bool | in | `0` |
| `RotateDirToTarget` | vec3 | out |  |
| `IsRotateEnd` | bool | out |  |
| `RotAccRatio` | float | out |  |
| `RotateAngularSpeed` | float | out |  |
| `RotRatio` | float | out |  |
| `IsEnableBone` | bool | out |  |

### QueryDistCheckTwoParam

Query. `game.query.DistCheckTwoParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `OnFalseToTrueParam` | float | in |  |
| `OnTrueToFalseParam` | float | in |  |
| `Bool` | bool | out |  |

### QueryDrakeAirBattleTargetChasePos

Query. `game.query.DrakeAirBattleTargetChasePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetAirChasePosYOffset` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `SameHeightDistance` | float | in |  |
| `ChasePos` | vec3 | out |  |

### QueryDrakeCalcIceImpactPos

Query. `game.query.DrakeCalcIceImpactPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HeightOffset` | float | fixed |  |
| `MaxTiltAngle` | float | fixed |  |
| `BasePos` | vec3 | in |  |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |

### QueryDrakeCalculateHoverDashPos

Query. `game.query.DrakeCalculateHoverDashPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDashDistance` | float | fixed |  |
| `MinAcceptableDashDistance` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `CanDash` | bool | out |  |
| `DashPos` | vec3 | out |  |

### QueryDrakeCalculateHoverMovePos

Query. `game.query.DrakeCalculateHoverMovePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinAltitudeFromTarget` | float | fixed |  |
| `MaxAltitudeFromTarget` | float | fixed |  |
| `MinConsiderDistXZFromTarget` | float | fixed |  |
| `MaxConsiderDistXZFromTarget` | float | fixed |  |
| `SelfAltitudeStartChaseY` | float | fixed |  |
| `MainTargetAltitudeStartChaseY` | float | fixed |  |
| `SelfIsRayCastHitGround` | bool | in | `0` |
| `SelfDistanceFromGround` | float | in |  |
| `SelfGroundPos` | vec3 | in |  |
| `MainTargetPosValid` | bool | in | `0` |
| `MainTargetPos` | vec3 | in |  |
| `MainTargetIsRayCastHitGround` | bool | in | `0` |
| `MainTargetDistanceFromGround` | float | in |  |
| `MainTargetGroundPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |
| `TargetAltitude` | float | out |  |

### QueryDrakeGetFlyAroundPos

Query. `game.query.DrakeGetFlyAroundPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceToOuterCircle` | float | fixed |  |
| `OuterCircleRadius` | float | fixed |  |
| `VerticalRangeMin` | float | fixed |  |
| `VerticalRangeMax` | float | fixed |  |
| `RadiusRangeMin` | int | fixed |  |
| `RadiusRangeMax` | float | fixed |  |
| `IsLimitPatrolMovement` | bool | fixed |  |
| `CenterPos` | vec3 | in |  |
| `NextIndex` | int | in | `0` |
| `TargetPos` | vec3 | out |  |
| `OneFigureEightPointNum` | int | out |  |

### QueryDrakeGetFlyCirclePos

Query. `game.query.DrakeGetFlyCirclePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | fixed |  |
| `CenterPos` | vec3 | in |  |
| `NextIndex` | int | in | `0` |
| `IsLeft` | bool | in | `0` |
| `IsReversed` | bool | in | `0` |
| `TargetPos` | vec3 | out |  |
| `CirclePointNum` | int | out |  |
| `NextNextIndex` | int | out |  |

### QueryDrakeIcicleCalcBuried

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConsiderBuriedRatio` | float | fixed |  |
| `FallPos` | vec3 | in |  |
| `IsBuried` | bool | out |  |
| `IsBuriedNextFrame` | bool | out |  |
| `DesiredBuryPos` | vec3 | out |  |
| `IsForceDead` | bool | out |  |

### QueryDrakeIsAnyHeadBusy

Query. `game.query.DrakeIsAnyHeadBusy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBusy` | bool | out |  |

### QueryDrakeIsBurstBeamLargeTransitionToStationary

Query. `game.query.DrakeIsBurstBeamLargeTransitionToStationary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryDrakeReturnToHomeDirToGround

Query. `game.query.DrakeReturnToHomeDirToGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `MoveTargetPos` | vec3 | out |  |
| `MoveTargetDir` | vec3 | out |  |

### QueryDropSelectActorFromDropTable

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | out |  |

### QueryDynamicEquipmentGetEquipmentState

Query; reads its owner (an actor: `"player"`). `game.query.DynamicEquipmentGetEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentState` | int | out |  |

### QueryDynamicEquipmentOnSubType

Query. `game.query.DynamicEquipmentOnSubType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubType` | [SubType](../enums.md#subtype) | in | `Blunt` |
| `Bool` | bool | out |  |

### QueryDynamicTarCalcPossitionAndRotation

Query. `game.query.DynamicTarCalcPossitionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TarLevel` | int | fixed |  |
| `SmallTar01_PosOffset` | vec3 | in |  |
| `SmallTar01_RotOffset` | vec3 | in |  |
| `SmallTar02_PosOffset` | vec3 | in |  |
| `SmallTar02_RotOffset` | vec3 | in |  |
| `SmallTar03_PosOffset` | vec3 | in |  |
| `SmallTar03_RotOffset` | vec3 | in |  |
| `CreateLimitAngle` | float | in |  |
| `IsCreate` | bool | out |  |
| `SmallTar01_Pos` | vec3 | out |  |
| `SmallTar01_Matrix` | ptr | out |  |
| `SmallTar02_Pos` | vec3 | out |  |
| `SmallTar02_Matrix` | ptr | out |  |
| `SmallTar03_Pos` | vec3 | out |  |
| `SmallTar03_Matrix` | ptr | out |  |

### QueryDynamicTarChemicalIsGetContactWaterAmountLevel

Query. `game.query.DynamicTarChemicalIsGetContactWaterAmountLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactWaterAmountLevel` | bool | out |  |
| `WaterAmountLevel` | int | out |  |
| `WaterAmoutLevelHittedChimicalIndex` | int | out |  |
