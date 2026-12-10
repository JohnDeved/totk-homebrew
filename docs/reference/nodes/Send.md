<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Send

54 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteSendDragonBattleMessage

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `TransceiverId` | int | in | `0` |
| `Message` | int | in |  |

### ExecuteSendEnemyCoopRequestsMessageInBattle

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | int | in | `0` |
| `TargetPerceptionID` | ptr | in |  |
| `TargetIsValid` | bool | in | `0` |

### ExecuteSendEnemyCoopRequestsMessageOutOfBattle

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |

### ExecuteSendKeyCrystalObserverMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BeamShootPos` | vec3 | in |  |
| `BeamTargetPos` | vec3 | in |  |
| `IsDropedFromEnemy` | bool | in | `0` |
| `IsReCreateExeucted` | bool | out |  |

### ExecuteSendMessageForbitCuttingForHugeCharacter

Execute. `game.execute.SendMessageForbitCuttingForHugeCharacter(params?, owner?)`.

### ExecuteSendPlayerInterferenceMessageToOwner

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SendMessageInterval` | float | in |  |

### ExecuteSendPlayerInterferenceMessageToOwnerAndChangeChild

Execute. `game.execute.SendPlayerInterferenceMessageToOwnerAndChangeChild(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlayerInterference` | int | fixed |  |

### ExecuteSendRequestActorLinkMessage

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | ptr | in |  |

### OneShorSendMessWarpFollowersBehindCamera

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessWarpFollowersBehindCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotSendAppearCraftSignboardPlayReport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendAppearCraftSignboardPlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Status` | string | in |  |

### OneShotSendAppearHiddenKorokPlayReport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendAppearHiddenKorokPlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `HideType` | int | in |  |
| `InstanceIDString` | string | in |  |
| `IsCarryKorokPlayReport` | bool | in | `0` |
| `Status` | string | in |  |

### OneShotSendAreaMergeDynamicTarRequestInvalidateAdditionalUnitMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |
| `TarIndex` | int | in | `0` |
| `AdditionalUnitPos` | vec3 | in |  |
| `AdditionalUnitRotate` | vec3 | in |  |
| `AdditionalUnitScale` | vec3 | in |  |
| `InitHeightRate` | float | in |  |

### OneShotSendBattleAnimalForceEscapeMessageWhenDie

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendBoneEnemyRequestsMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBodyToParts` | bool | fixed |  |
| `TranceiverID` | int | in | `0` |
| `CoopRequestType` | int | in |  |

### OneShotSendBroadcastEnemyCoopRequestMessageBase

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |

### OneShotSendCancelFixedMotionMsgToRef

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendCancelFixedMotionMsgToRef(params?, owner?)`.

### OneShotSendCancelPlayerInterferenceMessageToOwner

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendCancelPlayerInterferenceMessageToOwner(params?, owner?)`.

### OneShotSendCheckPointStatePlayReport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendCheckPointStatePlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckPointName` | string | in |  |
| `CheckPointState` | ptr | in |  |

### OneShotSendCircuitCheckPointIsHitMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendCookSetFlameStateMessage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendCookSetFlameStateMessage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlameState` | bool | in | `0` |
| `CheckTargetPos` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |

### OneShotSendDungeonStatePlayReport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendDungeonStatePlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DungeonName` | string | in |  |
| `DungeonState` | ptr | in |  |

### OneShotSendEnemyAndPlatoonCoopReactionDamageRequestMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |
| `Actor` | ptr | in |  |
| `IsFearTarget` | bool | in | `0` |
| `OrderRange` | float | fixed |  |

### OneShotSendEnemyCoopDiscoverTargetRequestMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |
| `TargetPerceptionID` | ptr | in |  |
| `TargetLastPosition` | vec3 | in |  |
| `IsTargetWithPosition` | bool | in | `0` |
| `IsLoudNoise` | bool | in | `0` |
| `IsMaskTarget` | bool | in | `0` |

### OneShotSendEnemyCoopInvestigateTargetRequestMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |
| `IsNoise` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetPerceptionEmitterID` | ptr | in |  |

### OneShotSendEnemyCoopReactionDamageRequestMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |
| `Actor` | ptr | in |  |
| `IsFearTarget` | bool | in | `0` |

### OneShotSendEnemyCoopRequestsMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | int | in | `0` |
| `CoopRequestType` | int | in |  |

### OneShotSendEnemyCoopRequestsMessageEachPerceiveDataList

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `CoopRequestType` | int | in |  |

### OneShotSendEnemyCoopWarnTargetRequestMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSametAffiliationOnly` | bool | fixed |  |
| `IsSendToAIGroup` | bool | fixed |  |
| `CheckHomePosDist` | float | fixed |  |
| `SpreadDist` | float | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `SenderPos` | vec3 | in |  |
| `TargetLastPosition` | vec3 | in |  |

### OneShotSendErrorPushPauseMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendErrorPushPauseMask(params?, owner?)`.

### OneShotSendGanondorfHardMiasmaCounterMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendLighrrOrbDisappearMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendMessageAngryBossOrder

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendMessageBossOrder

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverId` | int | in | `0` |
| `MessageType` | int | in |  |

### OneShotSendMessageGeneralCounterForGolemFort

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterName` | string | in |  |
| `ParamName` | string | in |  |

### OneShotSendMessageGolemFortFlick

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendMessageGoronSageShootModeCancel

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | int | in | `0` |

### OneShotSendMessageRequestClimbOff

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneShotSendMessageRideOnCombinedControlStick

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessageRideOnCombinedControlStick(params?, owner?)`.

### OneShotSendMessageRope

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `MessageType` | int | in |  |

### OneShotSendMessageRopeAllReference

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinkName` | string | in | `Reference` |
| `MessageType` | int | in |  |

### OneShotSendMessageSetBasketItemNumFromGmd

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendMessageSpecialPartsControlOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessageSpecialPartsControlOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | int | in | `0` |

### OneShotSendMessageSpecialPartsControlOn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessageSpecialPartsControlOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | int | in | `0` |

### OneShotSendMessageThatFoundFoodToMogurudoBaby

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessageThatFoundFoodToMogurudoBaby(params?, owner?)`.

### OneShotSendMessageVelocitySetter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendMessageVelocitySetter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | ptr | in |  |
| `VelocityType` | int | in | `0` |
| `Veclocity` | vec3 | in |  |

### OneShotSendPreparePullOutMessageToLumberedActor

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |

### OneShotSendPressDynamicFireWoodMessage

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendPressDynamicFireWoodMessage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `Distance` | float | in |  |

### OneShotSendPullOutMessageToLumberedActor

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranscieverID` | ptr | in |  |
| `MessageType` | int | in |  |

### OneShotSendQuadrupedForceEscapeMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `PerceptionID` | ptr | in |  |
| `Position` | vec3 | in |  |

### OneShotSendRotationFloorTurnStartMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotSendSimplePlayReport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SendSimplePlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventID` | string | in |  |
| `Message` | string | in |  |
| `Key` | string | in |  |
| `Value` | string | in |  |

### OneshotSendCancelNohandMessageShootableCreator

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneshotSendCancelSpileMessageShootableCreator

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneshotSendRequestAwnShareMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TranceiverID` | ptr | in |  |
