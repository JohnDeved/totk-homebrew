<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Hold

126 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteHoldCurrentPlusMenuCategory

Execute. `game.execute.HoldCurrentPlusMenuCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### HoldActorCheckDead

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |
| `ActorLinkPtr` | ptr | in |  |
| `Dead` | bool | out |  |
| `ExistDeathReason` | bool | out |  |

### HoldActorObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |

### HoldActorObserverBySensorHitInfoBase

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldActorObserverBySensorHitInfoByAffiliation

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `Affiliation` | int | in |  |

### HoldActorObserverKorokActorTypeBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `HiddenKorokActorType` | int | in |  |

### HoldActorObserverKorokLiftUpRockBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in |  |
| `ActorNum` | int | in |  |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldActorObserverWithInstanceNameBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### HoldActorTagObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorTag` | string | in |  |

### HoldBlackboardGetBool

Hold. `game.hold.BlackboardGetBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |
| `Bool` | bool | out |  |

### HoldBlackboardGetToBase

Hold. `game.hold.BlackboardGetToBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |

### HoldBlackboardSetToBase

Hold. `game.hold.BlackboardSetToBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | in |  |
| `LogicBlackboardType` | int | in |  |

### HoldChallengeCurrentStepCheckOrder

Hold. `game.hold.ChallengeCurrentStepCheckOrder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `ChallengeStepName` | string | in |  |
| `IsBefore` | bool | out |  |
| `IsEqual` | bool | out |  |
| `IsAfter` | bool | out |  |

### HoldCheckActorBurnBySensorHitInfo

Hold. `game.hold.CheckActorBurnBySensorHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `IsCheckActorByInstanceName` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `IsBurn` | bool | out |  |
| `IsNotBurn` | bool | out |  |

### HoldCheckActorHeadingToGong

Hold. `game.hold.CheckActorHeadingToGong(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Offset` | vec3 | fixed |  |
| `IsHeading` | bool | out |  |
| `NotHeading` | bool | out |  |

### HoldCheckAirWallWagonHasToCreate

Hold. `game.hold.CheckAirWallWagonHasToCreate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Seconds` | int | in | `0` |
| `IsValid` | bool | out |  |

### HoldCheckConnectedByBondConstraintBySensorHitInfo

Hold. `game.hold.CheckConnectedByBondConstraintBySensorHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsCheckActorByInstanceName` | bool | in | `0` |
| `ActorInstanceName` | string | in |  |
| `BondConstraintActorName` | string | in |  |
| `AdjustPointIndexSelf` | int | in | `-1` |
| `AdjustPointIndexTarget` | int | in | `-1` |
| `IsIgnoreAdjustPoint` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldCheckNoAttachmentActorBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |

### HoldCheckNoAttachmentActorTagBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorTag` | string | in |  |

### HoldCheckNoAttachmentNoConnectedBondActorBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |

### HoldCheckOneTouchBondBySensorHitInfo

Hold. `game.hold.CheckOneTouchBondBySensorHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `BaseActorName` | string | in |  |
| `AttachActorName` | string | in |  |
| `ObserveEquipmentState` | int | in |  |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldCheckSameActorBySensorHitInfo

Hold. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `SensorHitInfoMulti` | ?0x6790c0 | ? |  |
| `TagName` | string | in |  |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldCheckScreenFade

Hold. `game.hold.CheckScreenFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |
| `Fade` | bool | out |  |
| `NotFade` | bool | out |  |

### HoldCheckSensorFrame

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |
| `Threshold` | float | in |  |
| `More` | bool | out |  |
| `NotMore` | bool | out |  |

### HoldConnectedActorObserverByBondConstraint

Hold. `game.hold.ConnectedActorObserverByBondConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ActorName` | string | in |  |
| `True` | bool | out |  |
| `False` | bool | out |  |

### HoldCountAndDeleteActorBySensorHitInfo

Hold. `game.hold.CountAndDeleteActorBySensorHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |
| `ActorName` | string | in |  |
| `Logic_Delete` | bool | in | `0` |
| `IsCountableAttachedDynamicEquipment` | bool | in | `1` |
| `IsCountThrowBoxCreatedActor` | bool | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `Count` | int | out |  |

### HoldCraftSignboardIsAppearable

Hold. `game.hold.CraftSignboardIsAppearable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAppearable` | bool | out |  |

### HoldDragonBattle

Hold. `game.hold.DragonBattle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in |  |
| `Cleared` | bool | in |  |
| `EventName` | string | in |  |
| `GameDataName` | string | in |  |

### HoldEnergyGaugeSetEffectiveRadius

Hold. `game.hold.EnergyGaugeSetEffectiveRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `EffectiveRadius` | float | in |  |

### HoldGameDataCheckElapsedTime

Hold. `game.hold.GameDataCheckElapsedTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |
| `ElapsedHour` | int | in | `0` |
| `IsProgressed` | bool | out |  |
| `IsNotProgressed` | bool | out |  |

### HoldGameDataEnumCheckOrder

Hold. `game.hold.GameDataEnumCheckOrder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameEnum` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `EnumName` | string | in |  |
| `IsEqual` | bool | out |  |
| `IsNotEqual` | bool | out |  |

### HoldGameDataGetBoolExpSimple

Hold. `game.hold.GameDataGetBoolExpSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameBoolExp` | string | in |  |
| `Bool` | bool | out |  |

### HoldGameDataGetBoolSimple

Hold. `game.hold.GameDataGetBoolSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameBool` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `Bool` | bool | out |  |

### HoldGameDataGetIntSimple

Hold. `game.hold.GameDataGetIntSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameInt` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `Int` | int | out |  |

### HoldGameDataHavePlayedEvent

Hold. `game.hold.GameDataHavePlayedEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `HavePlayed` | bool | out |  |
| `NoPlay` | bool | out |  |

### HoldGameDataIsVisitLocation

Hold. `game.hold.GameDataIsVisitLocation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |
| `Visit` | bool | out |  |
| `NotVisit` | bool | out |  |

### HoldGameDataSetBoolSimple

Hold. `game.hold.GameDataSetBoolSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameBool` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `Bool` | bool | in | `0` |
| `SetBoolValue` | int | in |  |

### HoldGameDataSetInt

Hold. `game.hold.GameDataSetInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataArrayIndex` | int | in | `-1` |
| `GameDataNameInt` | string | in |  |
| `Value` | int | in | `0` |

### HoldGameDataSetIntSum

Hold. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataNameInt` | string | in |  |
| `GameDataArrayIndex` | int | in | `-1` |
| `SetValue` | ?0xa498c0 | ? |  |

### HoldGameSafetyMgrIsDisableSmallDungeon

Hold. `game.hold.GameSafetyMgrIsDisableSmallDungeon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | out |  |
| `IsNotDisable` | bool | out |  |

### HoldGameSafetyMgrIsInvisibleCarryKorok

Hold. `game.hold.GameSafetyMgrIsInvisibleCarryKorok(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRestricted` | bool | out |  |
| `IsNotRestricted` | bool | out |  |

### HoldGameSafetyMgrIsInvisibleNpcCraftSignboard

Hold. `game.hold.GameSafetyMgrIsInvisibleNpcCraftSignboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRestricted` | bool | out |  |
| `IsNotRestricted` | bool | out |  |

### HoldGeneralDelayBool

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `Frame` | float | in |  |
| `DelayBoolValue` | int | in |  |

### HoldGeneralDelayBoolForOunce

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |
| `Bool` | bool | in | `0` |
| `Frame` | float | in |  |
| `DelayBoolValue` | int | in |  |
| `DelayFrameFor60FPS` | float | in |  |

### HoldGeneralTimerSwitch

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `Frame` | float | in |  |
| `ResetTimerOnShutDown` | bool | in | `1` |
| `Bool` | bool | out |  |

### HoldGiveAbyssToPlayer

Hold. `game.hold.GiveAbyssToPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GiveAbyss` | bool | in |  |

### HoldHasChallengeTargetPhotograph

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `Have` | bool | out |  |
| `NotHave` | bool | out |  |

### HoldHorseObserverBySensorHitInfo

Hold. `game.hold.HorseObserverBySensorHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckHorseType` | bool | in | `0` |
| `HorseType` | int | in |  |
| `IsAlive` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |

### HoldHouseOwnerActorObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `SensorHitInfoHouseFront` | ptr | in |  |
| `LaunchHouseOwnerSurpriseEvent` | bool | out |  |

### HoldIsSageOnGround

Hold. `game.hold.IsSageOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `IsOnGround` | bool | out |  |
| `IsNotOnGround` | bool | out |  |

### HoldKeyCrystalObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `DungeonIndexStr` | ptr | in |  |
| `HitKeyCrystalActorLnk` | ptr | out |  |

### HoldPlayerCheckLife

Hold. `game.hold.PlayerCheckLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LifeValue` | int | in | `0` |
| `IsEqualOrSmaller` | bool | out |  |
| `IsLarger` | bool | out |  |

### HoldPlayerCheckRiddingHorseType

Hold. `game.hold.PlayerCheckRiddingHorseType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseType` | int | in |  |
| `Same` | bool | out |  |
| `NotSame` | bool | out |  |

### HoldPlayerIsEquipSeries

Hold. `game.hold.PlayerIsEquipSeries(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckSeries` | string | in |  |
| `HeadEquiped` | bool | out |  |
| `UpperEquiped` | bool | out |  |
| `LowerEquiped` | bool | out |  |

### HoldPlayerrCheckEventQueryPlayerState

Hold. `game.hold.PlayerrCheckEventQueryPlayerState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventQueryPlayerState` | int | in |  |
| `IsState` | bool | out |  |
| `IsNotState` | bool | out |  |

### HoldSameActorObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |

### HoldSelectCDungeonPracticeSequence

Hold. `game.hold.SelectCDungeonPracticeSequence(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEndSequence1` | bool | in | `0` |
| `NextSeqWhenEndSeq1` | int | in |  |
| `NextStateWhenEndSeq1` | int | in |  |
| `NextAtackIntervalWhenEndSeq1` | int | in |  |
| `IsEndSequence2` | bool | in | `0` |
| `NextSeqWhenEndSeq2` | int | in |  |
| `NextStateWhenEndSeq2` | int | in |  |
| `NextAtackIntervalWhenEndSeq2` | int | in |  |
| `IsEndSequence3` | bool | in | `0` |
| `NextSeqWhenEndSeq3` | int | in |  |
| `NextStateWhenEndSeq3` | int | in |  |
| `NextAtackIntervalWhenEndSeq3` | int | in |  |
| `IsEndSequence4` | bool | in | `0` |
| `NextSeqWhenEndSeq4` | int | in |  |
| `NextStateWhenEndSeq4` | int | in |  |
| `NextAtackIntervalWhenEndSeq4` | int | in |  |
| `NextSequence` | int | out |  |
| `NextMoveMode` | int | out |  |
| `NextAttackInterval` | int | out |  |
| `NextSequenceNum` | int | out |  |

### HoldSendMessageToKorokCarryBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoCheckBase

Hold. `game.hold.SensorHitInfoCheckBase(params?, owner?)`.

### HoldSensorHitInfoCrushActorAllHit

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorHitInfoMulti` | ?0x6790c0 | ? |  |

### HoldSensorHitInfoCrushActorAllHitWithBool

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorHitInfoMulti` | ?0x6790c0 | ? |  |
| `EnableCrushCheck` | bool | in | `0` |

### HoldSensorHitInfoEnableSetStaminaMax

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoForceLightOffRaumi

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoGiveAbyssActor

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoGiveAbyssActorAllHit

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorHitInfoMulti` | ?0x6790c0 | ? |  |

### HoldSensorHitInfoGiveAbyssActorFirstSkyIsland

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoGiveAbyssOnlyTargetActor

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### HoldSensorHitInfoInvalidateRestartPos

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoNoEnergyConsumptionForRaumiGolemMove

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoRemoveBreakLife

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendAttackCtrlGuide

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendCeilingClipper

Hold. `game.hold.SensorHitInfoSendCeilingClipper(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### HoldSensorHitInfoSendDivePos

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |

### HoldSensorHitInfoSendDoClimb

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendFirstCtrlGuide

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendJumpCtrlGuide

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendRunSlowDown

Hold. refused: it has member objects its constructor makes.

### HoldSensorHitInfoSendSwapRestartPos

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |

### HoldSensorHitInfoSwitchASAncientBall

Hold. refused: it has member objects its constructor makes.

### HoldSomeActorObserverBySensorHitInfo

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessage` | bool | in | `0` |
| `ActorNum` | int | in | `1` |
| `IsHit` | bool | out |  |
| `IsNotHit` | bool | out |  |
| `ObserveGrabbedStateByUltraHand` | int | in |  |
| `ObserveRewindStateByReverseRecorder` | int | in |  |
| `ActorName` | string | in |  |

### HoldSoundAddRoomReverbFusedGain

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `Gain` | float | in |  |

### HoldSoundBoolSelectorAndSetBgmLocalPropertyS32

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSet` | bool | in | `0` |
| `BgmName` | string | in |  |
| `PropertyName` | string | in |  |
| `Value` | int | in | `0` |

### HoldSoundCalcIndoorOppilationByPhive

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldSoundCheckInBattle

Hold. `game.hold.SoundCheckInBattle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InBattle` | bool | out |  |
| `NoInBattle` | bool | out |  |

### HoldSoundForceBattleBgm

Hold. `game.hold.SoundForceBattleBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceBattle` | bool | in | `0` |
| `IsRequestQuickIntro` | bool | in | `0` |

### HoldSoundIgnoreFarWaterExpance

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldSoundPlayerIndoorByIndoorOppilation

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldSoundSetBgmLocalPropertyBool

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `PropertyName` | string | in |  |
| `Value` | bool | in | `0` |

### HoldSoundSetBgmLocalPropertyS32

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `PropertyName` | string | in |  |
| `Value` | int | in |  |

### HoldSoundSetDiffractionWithoutVolumeStats

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `OutdoorSoundsOnly` | bool | in | `0` |

### HoldSoundSetIndoorOppilation

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `IndoorOppilation` | float | in |  |

### HoldSoundSetPlayerIndoor

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `indoor` | bool | in | `1` |

### HoldSoundSetReverbSnapshot

Hold. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `MergeParamByIndoorOppilation` | bool | in | `0` |
| `SnapshotFileName` | string | in |  |

### HoldWmChangeEcoClimate

Hold. `game.hold.WmChangeEcoClimate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `EcoID` | int | in | `-1` |
| `ClimateType` | int | in |  |
| `IsFallFastChange` | bool | in | `0` |

### HoldWmChangeEcoClimate_Sky

Hold. `game.hold.WmChangeEcoClimate_Sky(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `EcoID` | int | in | `-1` |
| `ClimateType` | int | in |  |

### HoldWmCheckCurrentIconWeather

Hold. `game.hold.WmCheckCurrentIconWeather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Sunny` | bool | out |  |
| `Cloudy` | bool | out |  |
| `Rainy` | bool | out |  |
| `Snowy` | bool | out |  |
| `Thunder` | bool | out |  |

### HoldWmGetDateTime

Hold. `game.hold.WmGetDateTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hour` | int | out |  |
| `Min` | int | out |  |

### HoldWmGetPuddleRatio

Hold. `game.hold.WmGetPuddleRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PuddleRatio` | float | out |  |

### HoldWmGetRainfallRateOutdoor

Hold. `game.hold.WmGetRainfallRateOutdoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRainfall` | bool | out |  |
| `RainfallRate` | float | out |  |

### HoldWmIsLostFogWarpConfirmed

Hold. `game.hold.WmIsLostFogWarpConfirmed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWarpConfirmed` | bool | out |  |
| `IsNotWarpConfirmed` | bool | out |  |

### HoldWmIsRainfallOutdoor

Hold. `game.hold.WmIsRainfallOutdoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGroundWeather` | bool | in | `0` |
| `IsRainfall` | bool | out |  |

### HoldWmSetCave

Hold. `game.hold.WmSetCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldWmSetCaveDirect

Hold. `game.hold.WmSetCaveDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `CaveInstanceID` | string | in |  |

### HoldWmSetClimate

Hold. `game.hold.WmSetClimate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `ClimateType` | int | in |  |
| `ClimateChangeSpeed` | int | in |  |

### HoldWmSetClimateForOverCumulonimbus

Hold. `game.hold.WmSetClimateForOverCumulonimbus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `ClimateType` | int | in |  |
| `ClimateChangeSpeed` | int | in |  |

### HoldWmSetDisableMiasmaAltitude

Hold. `game.hold.WmSetDisableMiasmaAltitude(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldWmSetEnvEffect

Hold. `game.hold.WmSetEnvEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `EnvEffect` | int | in |  |
| `ReqApplyType` | int | in |  |

### HoldWmSetEnvFireLevel

Hold. `game.hold.WmSetEnvFireLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FireLevel` | int | in | `1` |

### HoldWmSetEnvPalette

Hold. `game.hold.WmSetEnvPalette(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `EnvPaletteResName` | string | in |  |
| `EnvTimeTableResName` | string | in |  |
| `ChangeSpeed` | [EnvPaletteChangeSpeed](../enums.md#envpalettechangespeed) | in | `Normal` |
| `ReqApplyType` | int | in |  |
| `Priority` | int | in | `0` |

### HoldWmSetEnvWind

Hold. `game.hold.WmSetEnvWind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `Speed` | float | in |  |

### HoldWmSetFogOverwrite

Hold. `game.hold.WmSetFogOverwrite(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `ChangeSpeed` | int | in |  |
| `FogDensityMax` | float | in |  |
| `YFogDensityMax` | float | in |  |
| `FogNearMin` | float | in |  |
| `FogFarMin` | float | in |  |

### HoldWmSetForceDefaultEnvPalette

Hold. `game.hold.WmSetForceDefaultEnvPalette(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `ChangeSpeed` | [EnvPaletteChangeSpeed](../enums.md#envpalettechangespeed) | in | `Normal` |
| `ReqApplyType` | int | in |  |

### HoldWmSetGlobalWind

Hold. `game.hold.WmSetGlobalWind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `Speed` | float | in |  |

### HoldWmSetGlobalWindForSupercell

Hold. `game.hold.WmSetGlobalWindForSupercell(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in |  |
| `SpeedMs` | float | in |  |

### HoldWmSetLocalSandStorm

Hold. `game.hold.WmSetLocalSandStorm(params?, owner?)`.

### HoldWmSetNoCave

Hold. `game.hold.WmSetNoCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldWmSetNoCave_AllActors

Hold. `game.hold.WmSetNoCave_AllActors(params?, owner?)`.

### HoldWmSetSky

Hold. `game.hold.WmSetSky(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in |  |

### HoldWmSetTemperature

Hold. `game.hold.WmSetTemperature(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `TemperatureDay` | float | in |  |
| `TemperatureNight` | float | in |  |

### HoldWmSetTemperatureCave

Hold. `game.hold.WmSetTemperatureCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `TemperatureDay` | float | in |  |
| `TemperatureNight` | float | in |  |

### HoldWmSetWeather

Hold. `game.hold.WmSetWeather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |
| `Weather` | int | in |  |

### HoldWmSunMoonInvisible

Hold. `game.hold.WmSunMoonInvisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootUp` | bool | in | `0` |

### HoldWmWrappedUpLostFog

Hold. `game.hold.WmWrappedUpLostFog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNewJudge` | bool | fixed |  |
| `NoEventPause` | bool | fixed |  |
| `WrappedUpLostFog` | bool | out |  |
| `NotWrappedUpLostFog` | bool | out |  |

### HoldWmWrappedUpLostFog_Cancel

Hold. `game.hold.WmWrappedUpLostFog_Cancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |

### HoldWmWrappedUpLostFog_Time

Hold. `game.hold.WmWrappedUpLostFog_Time(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoEventPause` | bool | fixed |  |

### TriggerSetGravityMasterScale

Hold. `game.hold.TriggerSetGravityMasterScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrive` | bool | in | `0` |
| `GrabityScale` | float | in |  |
