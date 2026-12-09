<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Receive

31 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteReceiveAttachmentIgnitionPos

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsePos` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `CheckSafePos` | bool | out |  |

### ExecuteReceiveBossOrderAndChangeBrain

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceiveAngryMessage` | bool | in | `0` |

### ExecuteReceiveCookSetFlameStateMessageAndChemicalSwitch

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteReceiveMessageThatFoundFoodToMogurudoBaby

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteReceiveOperate3DShopGoodsByMannequin

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDoReceived` | bool | in | `0` |

### QueryReceiveAngryBossOrder

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |

### QueryReceiveAttachmentIgnitionPos

Query. `game.query.ReceiveAttachmentIgnitionPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InIsUsePos` | bool | in | `0` |
| `InTargetPos` | vec3 | in |  |
| `InCheckSafePos` | bool | in | `0` |
| `IsUsePos` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryReceiveAttachmentReuseMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryReceiveBattleAnimalForceEscapeMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `PerceptionID` | ptr | out |  |
| `Position` | vec3 | out |  |

### QueryReceiveBoneEnemyRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CoopRequestType` | int | in |  |
| `IsReceived` | bool | out |  |
| `SenderActorLink` | ptr | out |  |
| `IsBodyToParts` | bool | out |  |

### QueryReceiveBoneEnemySameActorRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CoopRequestType` | int | in |  |
| `IsReceived` | bool | out |  |
| `SenderPerceptionID` | ptr | out |  |

### QueryReceiveBroadcastEnemyCoopRequestMessageBase

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `SenderPos` | vec3 | out |  |

### QueryReceiveBroadcastEnemyCoopWarnTargetRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `SenderPos` | vec3 | out |  |
| `Position` | vec3 | out |  |

### QueryReceiveDragonBattleMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |
| `IsReceived` | bool | out |  |

### QueryReceiveEnemyCoopDiscoverTargetRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `SenderPos` | vec3 | out |  |
| `TargetPerceptionID` | ptr | out |  |
| `TargetLastPosition` | vec3 | out |  |
| `IsLoudNoise` | bool | out |  |
| `IsTargetWithPosition` | bool | out |  |
| `IsMaskTarget` | bool | out |  |

### QueryReceiveEnemyCoopInvestigateTargetRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `SenderPos` | vec3 | out |  |
| `TargetPos` | vec3 | out |  |
| `TargetPerceiveID` | ptr | out |  |
| `NoticeNoise` | bool | out |  |

### QueryReceiveEnemyCoopReactionDamageRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `SenderPos` | vec3 | out |  |
| `IsForceMessage` | bool | out |  |
| `AttackerActorLink` | ptr | out |  |
| `IsFearTarget` | bool | out |  |

### QueryReceiveEnemyCoopRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CoopRequestType` | int | in |  |
| `IsReceived` | bool | out |  |
| `IsValidTargetInfo` | bool | out |  |
| `TargetPerceptionID` | ptr | out |  |
| `SenderPos` | vec3 | out |  |
| `SenderPerceptionID` | ptr | out |  |

### QueryReceiveMessWarpFollowersBehindCamera

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryReceiveMessageFollowerRequestHitSpecialParts

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Received` | bool | out |  |

### QueryReceiveMessageFollowerRequestSummonOut

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryReceiveMessageFollowerWhistle

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryReceiveMessageFromKeyCrystalAndObserv

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckAlive` | bool | out |  |
| `BeamShootPos` | vec3 | out |  |
| `BeamTargetPos` | vec3 | out |  |
| `IsDropedFromEnemy` | bool | out |  |

### QueryReceiveMessageGeneralCounter

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |
| `IsReceived` | bool | out |  |
| `CounterName` | string | out |  |
| `ParamName` | string | out |  |

### QueryReceiveMessageOwningObject

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |
| `PlayerInterference` | int | out |  |

### QueryReceiveMessagePlayerSageShootMode

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReceiveBeginMessage` | bool | out |  |
| `ReceiveEndMessage` | bool | out |  |
| `ReceiveGoronCancelMessage` | bool | out |  |

### QueryReceiveModelBindMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceived` | bool | out |  |
| `ActorLink` | ptr | out |  |
| `BindBoneName` | string | out |  |
| `RotOffset` | vec3 | out |  |
| `TransOffset` | vec3 | out |  |

### QueryReceiveQuadrupedForceEscapeMessage

Query; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `PerceptionID` | ptr | out |  |
| `Position` | vec3 | out |  |

### QueryReceiveReturnActorLinkMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | out |  |
| `IsEnable` | bool | out |  |

### QueryReceiveRopeMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |
| `IsReceived` | bool | out |  |

### QueryReceiveTimerBombExplosionRequestMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `SenderID` | ptr | out |  |
