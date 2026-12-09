<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Npc

39 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteNpcArtistControlAccessoryVisibility

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | float | fixed |  |
| `FadeInDelayFrame` | int | fixed |  |
| `FadeOutDelayFrame` | int | fixed |  |
| `ShowDebugInfo` | bool | fixed |  |

### ExecuteNpcArtistSetEasel

Execute. refused: it has member objects its constructor makes.

### ExecuteNpcAttentionReceiverChangeValid

Execute. `game.execute.NpcAttentionReceiverChangeValid(params?, owner?)`.

### ExecuteNpcCommonVerticalSpeedCalc

Execute. `game.execute.NpcCommonVerticalSpeedCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Vector` | vec3 | out |  |

### ExecuteNpcControlAccessoryVisibility

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | float | fixed |  |
| `FadeInDelayFrame` | int | fixed |  |
| `FadeOutDelayFrame` | int | fixed |  |
| `ShowDebugInfo` | bool | fixed |  |

### ExecuteNpcGardenCropCreateActor

Execute. `game.execute.NpcGardenCropCreateActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invincible` | bool | in | `0` |

### ExecuteNpcGardenManager

Execute. refused: it has member objects its constructor makes.

### ExecuteNpcHatenoVillageArmedBalloonMessage

Execute. refused: it has member objects its constructor makes.

### ExecuteNpcKakariko002BalloonMessage

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `StrongInterestType` | int | in |  |

### ExecuteNpcMerchantControlAccessoryVisibility

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeFrame` | float | fixed |  |
| `FadeInDelayFrame` | int | fixed |  |
| `FadeOutDelayFrame` | int | fixed |  |
| `ShowDebugInfo` | bool | fixed |  |

### ExecuteNpcObserveEquipASTrigger

Execute. `game.execute.NpcObserveEquipASTrigger(params?, owner?)`.

### ExecuteNpcRoadMoveSetting

Execute. `game.execute.NpcRoadMoveSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBattle` | bool | fixed |  |

### ExecuteNpcSageReflectSpeed

Execute. `game.execute.NpcSageReflectSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAnimeDrive` | bool | in | `0` |

### ExecuteNpcSetBattleWalkCharaconForward

Execute. `game.execute.NpcSetBattleWalkCharaconForward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | in |  |

### ExecuteNpcSetBattleWalkDesiredDir

Execute. refused: it has member objects its constructor makes.

### ExecuteNpcSetGroundNormalToASBB

Execute; reads its owner (an actor: `"player"`). `game.execute.NpcSetGroundNormalToASBB(params?, owner?)`.

### ExecuteNpcSetZoraWaterInfo

Execute. `game.execute.NpcSetZoraWaterInfo(params?, owner?)`.

### ExecuteNpcSimplifyRitoSetPosAndRot

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlyForwardSpeed` | float | in |  |

### ExecuteNpcSweepAround

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteNpcTerrorTargetBackup

Execute; reads its owner (an actor: `"player"`). `game.execute.NpcTerrorTargetBackup(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromTargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `BackupTargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### ExecuteNpc_Zora_Prince_SageClothConstraintUpdateForOunce

Execute. `game.execute.Npc_Zora_Prince_SageClothConstraintUpdateForOunce(params?, owner?)`.

### OneShotNpcDisableApproachReactionIfPossible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NpcDisableApproachReactionIfPossible(params?, owner?)`.

### OneShotNpcProcPhysicsSafetyWhenSleep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NpcProcPhysicsSafetyWhenSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### OneShotNpcSetInnerActionTypeToParts

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NpcSetInnerActionTypeToParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `InnerActionType` | int | in |  |

### OneShotNpcSetupThreatWaitAS

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NpcSetupThreatWaitAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitASPostThreatend` | string | in |  |

### QueryNpcCheckAppearDressFairy

Query. `game.query.NpcCheckAppearDressFairy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNpcCheckNextPointWithinRange

Query; reads its owner (an actor: `"player"`). `game.query.NpcCheckNextPointWithinRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckDeg` | float | in |  |
| `IsWithinRange` | bool | out |  |
| `IsValidPath` | bool | out |  |
| `DiffDeg` | float | out |  |

### QueryNpcEquipedDrawnInCowerTurn

Query. `game.query.NpcEquipedDrawnInCowerTurn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrawn` | bool | out |  |

### QueryNpcGetInnerActionTypeForParts

Query. `game.query.NpcGetInnerActionTypeForParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `InnerActionType` | int | out |  |

### QueryNpcIsCrouchRideHorse

Query. `game.query.NpcIsCrouchRideHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChrouch` | bool | out |  |

### QueryNpcIsOnBank

Query. `game.query.NpcIsOnBank(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BankDegThreshold` | float | in |  |
| `Valid` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryNpcIsOnObjectGrabbedByUltraHand

Query; reads its owner (an actor: `"player"`). `game.query.NpcIsOnObjectGrabbedByUltraHand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNpcIsTransitionToSheathedAfterRespondingToThreatLevel3

Query. `game.query.NpcIsTransitionToSheathedAfterRespondingToThreatLevel3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNpcIsZonauGolemServantWakeUpAnim

Query. `game.query.NpcIsZonauGolemServantWakeUpAnim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNpcMovementInfoGetSpeed

Query. `game.query.NpcMovementInfoGetSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `Speed` | float | out |  |

### QueryNpcObserverGetMstxtLabel

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRandomSelect` | bool | fixed |  |
| `Key` | string | in |  |
| `String` | string | out |  |

### QueryNpcRescueEventResult

Query. `game.query.NpcRescueEventResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RescueEventResult` | int | out |  |
| `IsBattling` | bool | out |  |

### QueryNpcTravelerHurryPassPeddlerOnWagon

Query. `game.query.NpcTravelerHurryPassPeddlerOnWagon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHurry` | bool | out |  |

### QueryNpcTravelerValidPassPeddlerOnWagon

Query. `game.query.NpcTravelerValidPassPeddlerOnWagon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPassing` | bool | out |  |
