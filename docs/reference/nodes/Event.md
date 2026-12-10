<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Event

103 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteEventDragonMoveToTargetPos

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Speed` | float | in |  |
| `StopWhenLeave` | bool | in | `1` |
| `DecelerationStartDistance` | float | in |  |

### ExecuteEventEffectEmitAfterNode

Execute. `game.execute.EventEffectEmitAfterNode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ELinkKey` | string | in |  |
| `Pos` | vec3 | in |  |

### ExecuteEventFadeIn

Execute. `game.execute.EventFadeIn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoPlayAnime` | bool | in | `0` |
| `Color` | int | in |  |
| `Length` | int | in |  |

### ExecuteEventFadeInForTimeline

Execute. `game.execute.EventFadeInForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Color` | int | in |  |

### ExecuteEventFadeOutForTimeline

Execute. `game.execute.EventFadeOutForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Color` | int | in |  |

### ExecuteEventMemberCancelPauseOnEventMember

Execute. refused: it has member objects its constructor makes.

### ExecuteEventMemberRequestBossDeathEvent

Execute. `game.execute.EventMemberRequestBossDeathEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in | `None` |

### ExecuteEventMemberRequestEventByEventName

Execute. `game.execute.EventMemberRequestEventByEventName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in | `None` |

### ExecuteEventOverwritePlayerPos

Execute. `game.execute.EventOverwritePlayerPos(params?, owner?)`.

### ExecuteEventParasailStainWait

Execute. `game.execute.EventParasailStainWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetX` | float | in |  |
| `OffsetY` | float | in |  |

### ExecuteEventPerformerSetCheckEventStartIntervalFalse

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPerformerTemporarilyControllableCamera

Execute. `game.execute.EventPerformerTemporarilyControllableCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoNothingOnFirstUpdatePlayEvent` | bool | in | `0` |

### ExecuteEventPlayMonochromeFilter

Execute. `game.execute.EventPlayMonochromeFilter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `F32` | float | in |  |
| `Vector` | vec3 | in |  |
| `StartRate` | float | in |  |
| `TimeTargetWaitStart` | float | in |  |

### ExecuteEventPlayerAbyss

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InvalidDamage` | bool | in | `0` |

### ExecuteEventPlayerCeilingClipper

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventStartPos` | vec3 | in |  |
| `IsFromUnderGround` | bool | in | `0` |

### ExecuteEventPlayerCeilingClipperCancel

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFromUnderGround` | bool | in | `0` |

### ExecuteEventPlayerClimbOff

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerCook

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerDie

Execute. `game.execute.EventPlayerDie(params?, owner?)`.

### ExecuteEventPlayerDrown

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerFirstSkyIslandSpecialEvent

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerFreeMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PositionType` | int | in |  |
| `TargetPos` | vec3 | in |  |
| `ASKeyName` | string | in |  |
| `InitialVelocity` | float | in |  |
| `AccelerationDistance` | float | in |  |
| `TargetVelocity` | float | in |  |
| `DecelerationDistance` | float | in |  |
| `IsCalcAngularVelocity` | bool | in | `0` |
| `RotationType` | int | in |  |
| `RotParam` | float | in |  |
| `RotTargetDeg` | float | in |  |
| `IsKeepAnm` | bool | in | `0` |

### ExecuteEventPlayerFreeMoveForTitleRole

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PositionType` | int | in |  |
| `TargetPos` | vec3 | in |  |
| `ASKeyNameWithWeapon` | string | in |  |
| `ASKeyNameSheathed` | string | in |  |
| `ASKeyName` | string | in |  |
| `InitialVelocity` | float | in |  |
| `AccelerationDistance` | float | in |  |
| `TargetVelocity` | float | in |  |
| `DecelerationDistance` | float | in |  |
| `IsCalcAngularVelocity` | bool | in | `0` |
| `RotationType` | int | in |  |
| `RotParam` | float | in |  |
| `RotTargetDeg` | float | in |  |
| `IsKeepAnm` | bool | in | `0` |

### ExecuteEventPlayerGlide

Execute. `game.execute.EventPlayerGlide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |

### ExecuteEventPlayerGrabHand

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `TargetOffsetPos` | vec3 | in |  |
| `TargetOffsetRotY` | float | in |  |
| `FinishCount` | float | in |  |

### ExecuteEventPlayerHorseGetOff

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerLaunch

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `ReachFrame` | float | in |  |
| `MoveAnmName` | string | in |  |
| `EndAnmName` | string | in |  |
| `WorldOffset` | vec3 | in |  |
| `IsFromWhirlpools` | bool | in | `0` |

### ExecuteEventPlayerLiftInstantly

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### ExecuteEventPlayerMasterSwordSpecialEvent

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveSpeed` | float | in |  |
| `DecSpeedDistance` | float | in |  |
| `WorldPos` | vec3 | in |  |

### ExecuteEventPlayerOffStopMode

Execute. `game.execute.EventPlayerOffStopMode(params?, owner?)`.

### ExecuteEventPlayerOnStopMode

Execute. `game.execute.EventPlayerOnStopMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StopAnm` | bool | in | `1` |

### ExecuteEventPlayerParasailGlide

Execute. `game.execute.EventPlayerParasailGlide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoSleep` | bool | in | `0` |

### ExecuteEventPlayerPlayASForFlowchart

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `UseAnmDriven` | bool | in | `0` |
| `IsAllSlot` | bool | in | `0` |
| `KeepOneTimeAnm` | bool | in | `0` |
| `ForceFadeFrame` | float | in |  |
| `IsForWarpAction` | bool | in | `0` |

### ExecuteEventPlayerPlayASForTimeline

Execute. `game.execute.EventPlayerPlayASForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `ASFrame` | float | in |  |
| `ClothWarpMode` | int | in |  |
| `ForceFadeFrame` | float | in |  |

### ExecuteEventPlayerPostAbyss

Execute. `game.execute.EventPlayerPostAbyss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoOffset` | bool | in | `0` |

### ExecuteEventPlayerPostCeilingClipper

Execute. `game.execute.EventPlayerPostCeilingClipper(params?, owner?)`.

### ExecuteEventPlayerPreCeilingClipper

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerRecycle

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerRideControlStick

Execute. `game.execute.EventPlayerRideControlStick(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### ExecuteEventPlayerRideDragon

Execute. `game.execute.EventPlayerRideDragon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### ExecuteEventPlayerRideRobot

Execute. `game.execute.EventPlayerRideRobot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### ExecuteEventPlayerRideSunazarashi

Execute. `game.execute.EventPlayerRideSunazarashi(params?, owner?)`.

### ExecuteEventPlayerSavePrincess

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `ReachFrame` | float | in |  |
| `TargetOffsetPos` | vec3 | in |  |
| `TargetOffsetRotY` | float | in |  |

### ExecuteEventPlayerStainCarryWait

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerStainWait

Execute. `game.execute.EventPlayerStainWait(params?, owner?)`.

### ExecuteEventPlayerStopInAir

Execute. `game.execute.EventPlayerStopInAir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableCalcAnm` | bool | in | `0` |

### ExecuteEventPlayerSweepAround

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerSwitchEquipment

Execute. `game.execute.EventPlayerSwitchEquipment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DisarmWeapon` | bool | in | `0` |
| `DisarmShield` | bool | in | `0` |
| `DisarmBow` | bool | in | `0` |
| `DisarmHeadGear` | bool | in | `0` |
| `DisarmUpperArmor` | bool | in | `0` |
| `DisarmLowerArmor` | bool | in | `0` |
| `EquipmentWeaponName` | string | in |  |
| `EquipmentShieldName` | string | in |  |
| `EquipmentBowName` | string | in |  |
| `EquipmentHeadGearName` | string | in |  |
| `EquipmentUpperArmorName` | string | in |  |
| `EquipmentLowerArmorName` | string | in |  |
| `EquipmentArrowName` | string | in |  |

### ExecuteEventPlayerTalk

Execute. `game.execute.EventPlayerTalk(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HelloType` | int | in |  |

### ExecuteEventPlayerTurnAndLook

Execute. `game.execute.EventPlayerTurnAndLook(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TurnFaceControlType` | int | in |  |
| `WorldPos` | vec3 | in |  |
| `FacePos` | vec3 | in |  |
| `TargetActor` | ptr | in |  |
| `PosOffset` | vec3 | in |  |
| `KeepTalkWait` | bool | in | `0` |

### ExecuteEventPlayerTurnAndLookNow

Execute; reads its owner (an actor: `"player"`). `game.execute.EventPlayerTurnAndLookNow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TurnFaceControlType` | int | in |  |
| `WorldPos` | vec3 | in |  |
| `FacePos` | vec3 | in |  |
| `TargetActor` | ptr | in |  |
| `PosOffset` | vec3 | in |  |

### ExecuteEventPlayerUnequip

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerWait

Execute; reads its owner (an actor: `"player"`). `game.execute.EventPlayerWait(params?, owner?)`.

### ExecuteEventPlayerWarpSafePos

Execute. refused: it has member objects its constructor makes.

### ExecuteEventPlayerZonauSpecialEvent

Execute. refused: it has member objects its constructor makes.

### ExecuteEventReelSyncEndAnm

Execute. `game.execute.EventReelSyncEndAnm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoopASName` | string | in |  |
| `EndASName` | string | in |  |
| `CheckASName` | string | in |  |

### ExecuteEventSetQueryValue

Execute; reads its owner (an actor: `"player"`). `game.execute.EventSetQueryValue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | int | in | `0` |

### ExecuteEventUpdateBSAExternally

Execute. `game.execute.EventUpdateBSAExternally(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in | `MoveTo` |

### ExecuteEventWaitResourceStableForTerrainAndCave

Execute. `game.execute.EventWaitResourceStableForTerrainAndCave(params?, owner?)`.

### OneShotEventCloudRestrictedAreaSphere

OneShot; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `Center` | vec3 | in |  |
| `Radius` | float | in |  |
| `Id` | int | in | `0` |

### OneShotEventDisableXLinkLowGravity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventDisableXLinkLowGravity(params?, owner?)`.

### OneShotEventForceCloudSeaAppear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventForceCloudSeaAppear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PrepareState` | bool | in | `0` |
| `AppearState` | bool | in | `0` |

### OneShotEventMemberRequestEventBase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventMemberRequestEventBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoStarter` | bool | in | `0` |
| `IsSuccess` | bool | out |  |

### OneShotEventMemberRequestEventByArg

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventMemberRequestEventByArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoStarter` | bool | in | `0` |
| `IsSuccess` | bool | out |  |
| `EventRequestArg` | ptr | in |  |

### OneShotEventMemberRequestEventByEventName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventMemberRequestEventByEventName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoStarter` | bool | in | `0` |
| `IsSuccess` | bool | out |  |
| `EventName` | string | in | `None` |

### OneShotEventMemberSetEventRequestState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventMemberSetEventRequestState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventRequestState` | int | in |  |

### OneShotEventPerformerSendErrorToEventResource

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPerformerSendErrorToEventResource(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Title` | string | in |  |

### OneShotEventPlayerRequestGravityPushForce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerRequestGravityPushForce(params?, owner?)`.

### OneShotEventPlayerSetEnableSurfaceVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerSetEnableSurfaceVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotEventPlayerSetHeadArmorInvisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerSetHeadArmorInvisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Flag` | bool | in | `0` |

### OneShotEventSendMessageToPlayer

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |

### OneShotEventTriggerPlayerClearModelBindAndDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerClearModelBindAndDependency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneShotEventTriggerPlayerLockTemperatureNormal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerLockTemperatureNormal(params?, owner?)`.

### OneShotEventTriggerPlayerModelBindWithDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerModelBindWithDependency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `BoneName` | string | in |  |
| `RotOffset` | vec3 | in |  |
| `TransOffset` | vec3 | in |  |

### OneShotEventTriggerPlayerRequestFallLiftActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestFallLiftActor(params?, owner?)`.

### OneShotEventTriggerPlayerRequestGlide

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestGlide(params?, owner?)`.

### OneShotEventTriggerPlayerRequestKeepCrouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestKeepCrouch(params?, owner?)`.

### OneShotEventTriggerPlayerRequestKeepLifting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestKeepLifting(params?, owner?)`.

### OneShotEventTriggerPlayerRequestLookAtTheFront

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestLookAtTheFront(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetNeutral` | bool | in | `0` |

### OneShotEventTriggerPlayerRequestNoAnmDie

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestNoAnmDie(params?, owner?)`.

### OneShotEventTriggerPlayerRequestParasail

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestParasail(params?, owner?)`.

### OneShotEventTriggerPlayerRequestScope

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestScope(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestEndEvent` | bool | in | `0` |

### OneShotEventTriggerPlayerRequestUseInGameAS

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerRequestUseInGameAS(params?, owner?)`.

### OneShotEventTriggerPlayerSetMaxStamina

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerSetMaxStamina(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxStamina` | float | in |  |

### OneShotEventTriggerPlayerSetModelWarpEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerSetModelWarpEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | float | in |  |
| `WarpEffectSetType` | int | in |  |

### OneShotEventTriggerPlayerSetStickScaleFrame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerSetStickScaleFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |
| `Scale` | float | in |  |

### OneShotEventTriggerPlayerUnlockTemperatureNormal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventTriggerPlayerUnlockTemperatureNormal(params?, owner?)`.

### OneshotEventPlayerClimbOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerClimbOff(params?, owner?)`.

### OneshotEventPlayerGetOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerGetOff(params?, owner?)`.

### OneshotEventPlayerLookAtObject

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerLookAtObject(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TurnFaceControlType` | int | in |  |
| `TargetWorldPos` | vec3 | in |  |
| `TargetActor` | ptr | in |  |
| `PosOffset` | vec3 | in |  |

### OneshotEventPlayerRequestUpdateFallDistancePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerRequestUpdateFallDistancePos(params?, owner?)`.

### OneshotEventPlayerResetBoneControl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerResetBoneControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in |  |

### OneshotEventPlayerRideRobot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.EventPlayerRideRobot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |

### QueryEventGreetTypeToHelloType

Query. `game.query.EventGreetTypeToHelloType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventGreetType` | int | in |  |
| `HelloType` | int | out |  |

### QueryEventMemberGetEventRequestState

Query; reads its owner (an actor: `"player"`). `game.query.EventMemberGetEventRequestState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventRequestState` | int | out |  |

### QueryEventMemberIsEventMemberSomeReason

Query; reads its owner (an actor: `"player"`). `game.query.EventMemberIsEventMemberSomeReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEventMember` | bool | out |  |

### QueryEventMemberIsParticipateSpecificEvent

Query. `game.query.EventMemberIsParticipateSpecificEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `Bool` | bool | out |  |

### QueryEventMemberIsParticipateSpecificEventSomeReason

Query. `game.query.EventMemberIsParticipateSpecificEventSomeReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `IsEventMember` | bool | out |  |

### QueryEventPerformerGetTimelineClipInfo

Query; reads its owner (an actor: `"player"`). `game.query.EventPerformerGetTimelineClipInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClipLocalFrame` | float | out |  |
| `ClipDurationFrame` | float | out |  |

### QueryEventPerformerIsEventPerformer

Query; reads its owner (an actor: `"player"`). `game.query.EventPerformerIsEventPerformer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEventPerformer` | bool | out |  |

### QueryEventStarterLinkAnchorPos

Query. `game.query.EventStarterLinkAnchorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Position` | vec3 | out |  |

### QueryEventStarterLinkAnchorPosAndRot

Query. `game.query.EventStarterLinkAnchorPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `IsEnable` | bool | out |  |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |
