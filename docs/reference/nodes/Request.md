<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Request

60 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteRequestAndWaitPathQuery

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnchorType` | int | in |  |
| `InstanceName` | string | in |  |

### ExecuteRequestDeathInsideLava

Execute; reads its owner (an actor: `"player"`). `game.execute.RequestDeathInsideLava(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterRate` | float | in |  |
| `DeathReason` | [DeathReason](../enums.md#deathreason) | in | `LifeDepleted` |

### ExecuteRequestHintVoice

Execute. `game.execute.RequestHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageID` | string | in |  |

### ExecuteRequestJustAvoidPermission

Execute. `game.execute.RequestJustAvoidPermission(params?, owner?)`.

### ExecuteRequestLoadScreen

Execute. `game.execute.RequestLoadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### ExecuteRequestUnloadBossVehicle

Execute. `game.execute.RequestUnloadBossVehicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestID` | ptr | in |  |

### OneShotRequestActivateAttachment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestActivateAttachment(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `IsOn` | bool | in | `1` |

### OneShotRequestAllDynamicEquipmentCancelNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestAllDynamicEquipmentCancelNoHit(params?, owner?)`.

### OneShotRequestAllDynamicEquipmentNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestAllDynamicEquipmentNoHit(params?, owner?)`.

### OneShotRequestBalloonMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mstxt` | string | in |  |
| `Label` | string | in |  |
| `IsChallenge` | bool | in | `0` |
| `IsIgnoreDisplayKeepDepth` | bool | in | `0` |
| `DisplayFrame` | int | in | `90` |
| `NotOverriddenByInterestBalloon` | bool | in | `0` |

### OneShotRequestBreakawaySubstanceSage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestBreakawaySubstanceSage(params?, owner?)`.

### OneShotRequestCancelPauseOwn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestCancelPauseOwn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseReason` | int | in |  |

### OneShotRequestConfusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestConfusion(params?, owner?)`.

### OneShotRequestCreateZombieDefense

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CreateNum` | int | in | `0` |
| `ActorName` | string | in |  |

### OneShotRequestExecuteUpdateMinusFieldMapMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestExecuteUpdateMinusFieldMapMask(params?, owner?)`.

### OneShotRequestFullWet

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestFullWet(params?, owner?)`.

### OneShotRequestHealConfusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestHealConfusion(params?, owner?)`.

### OneShotRequestHealLightShock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestHealLightShock(params?, owner?)`.

### OneShotRequestInvisibleFadingSage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestInvisibleFadingSage(params?, owner?)`.

### OneShotRequestInvokeTraverse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestInvokeTraverse(params?, owner?)`.

### OneShotRequestOpenLargeDungeonMapFromArea

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestOpenLargeDungeonMapFromArea(params?, owner?)`.

### OneShotRequestOpenLocationUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestOpenLocationUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |
| `IsNeedOpenUI` | bool | in | `1` |
| `IsOverrideCave` | bool | in | `0` |

### OneShotRequestOpenSimpleInfoIfNeed

OneShot. `game.oneshot.RequestOpenSimpleInfoIfNeed(params?, owner?)`.

### OneShotRequestOpenSimpleInfoUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestOpenSimpleInfoUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SimpleInfoType` | int | in |  |

### OneShotRequestPauseControllerCameraForUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestPauseControllerCameraForUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPause` | bool | in | `1` |

### OneShotRequestPauseOwn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestPauseOwn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseReason` | int | in |  |

### OneShotRequestPrepareCannnonBall

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestPrepareCannnonBall(params?, owner?)`.

### OneShotRequestRegisterLargeDungeonMapFloor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestRegisterLargeDungeonMapFloor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Floor` | int | in |  |
| `Key` | string | in |  |

### OneShotRequestRelocateRoundActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestRelocateRoundActor(params?, owner?)`.

### OneShotRequestRelocateRoundActorForGame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestRelocateRoundActorForGame(params?, owner?)`.

### OneShotRequestReplaceEventSkipDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestReplaceEventSkipDucking(params?, owner?)`.

### OneShotRequestRollOverChallengeProgress

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestRollOverChallengeProgress(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRollOver` | bool | in | `1` |

### OneShotRequestSageBrakeAway

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSageBrakeAway(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneShotRequestSageFollowSpecial

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSageFollowSpecial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |

### OneShotRequestSageSkillCancel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSageSkillCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneShotRequestSaveLoadIcon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSaveLoadIcon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | in | `0` |
| `Reason` | int | in |  |

### OneShotRequestStopAnimationToLayout

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `UIAnimationName` | string | in |  |
| `FrameNumber` | float | in |  |

### OneShotRequestTerrorBalloonMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Label` | string | in |  |
| `TerrorType` | [TerrorEmitType](../enums.md#terroremittype) | in |  |
| `TerrorLevel` | float | in |  |

### OneShotRequestTerrorGenericBalloonMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInterest` | bool | in | `0` |

### OneShotRequestTulinSageSkillCancelFlg

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestTulinSageSkillCancelFlg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotRequestUnregisterLargeDungeonMapFloor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUnregisterLargeDungeonMapFloor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Floor` | int | in |  |
| `Key` | string | in |  |

### OneShotRequestUnregisterLocation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUnregisterLocation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |

### OneShotRequestWarpRagdollRigidBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestWarpRagdollRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControlRagdollRigidBodyName` | string | in |  |

### OneshotRequestAllDynamicEquipmentNoConduct

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestAllDynamicEquipmentNoConduct(params?, owner?)`.

### OneshotRequestAllEquipmentVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestAllEquipmentVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### OneshotRequestPathQuery

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestPathQuery(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBHandleKey` | string | fixed |  |
| `AnchorType` | int | in |  |
| `InstanceName` | string | in |  |

### OneshotRequestRelocateAfterEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestRelocateAfterEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |
| `Height` | float | in |  |

### OneshotRequestSageLightOrbFullCalcRequest

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSageLightOrbFullCalcRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in |  |

### OneshotRequestSoulSageLightOrb

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestSoulSageLightOrb(params?, owner?)`.

### OneshotRequestUpdateBrainAbyssFall

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainAbyssFall(params?, owner?)`.

### OneshotRequestUpdateBrainFromKogaToOrdinate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainFromKogaToOrdinate(params?, owner?)`.

### OneshotRequestUpdateBrainHitSpecialParts

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainHitSpecialParts(params?, owner?)`.

### OneshotRequestUpdateBrainPhantomGanonModeChange

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainPhantomGanonModeChange(params?, owner?)`.

### OneshotRequestUpdateBrainRaumiDemo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainRaumiDemo(params?, owner?)`.

### OneshotRequestUpdateBrainSageSummonOut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainSageSummonOut(params?, owner?)`.

### OneshotRequestUpdateBrainShiledWaste

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestUpdateBrainShiledWaste(params?, owner?)`.

### OneshotRequestWarpSoulSageFormation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestWarpSoulSageFormation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dist` | float | in |  |
| `Space` | float | in |  |

### OneshotRequestWarpSoulSageNowFormation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestWarpSoulSageNowFormation(params?, owner?)`.

### OneshotRequestWarplSageFormation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RequestWarplSageFormation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dist` | float | in |  |
| `Space` | float | in |  |

### QueryRequestPathQueryFromPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalPos` | vec3 | in |  |
| `IsFinished` | bool | out |  |
| `Result` | int | out |  |
