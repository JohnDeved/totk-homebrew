<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Zora_Prince_Sage

## Npc_Zora_Prince_Sage

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 1 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelSageBattleState` | 1 | `IsWaitEnd:bool` |
| action | `EventDisableRecentTalkFlag` | 4 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 8 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 9 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 32 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventPlayASForTimelineToInGame` | 1 | `ASName:string` `IsAllSlot:bool` `Partial:string` |
| action | `EventSageWarpToNearAnchor` | 5 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventSetMaterialVisible` | 2 | `IsVisible:bool` `IsWaitEnd:bool` `MaterialName:string` `ModelAccessIndex:int` |
| action | `EventTalk` | 63 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 2 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 2 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 2 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 3 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 4 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 9 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerForceSetRecentTalkFlag` | 4 | `value:bool` |
| action | `EventTriggerLookAtObject` | 22 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 7 |  |
| action | `EventTriggerRequestLookAtTheFront` | 12 |  |
| action | `EventTriggerSetRecentTalkFlag` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerTargetClearSlotInfo` | 6 | `Target:int` |
| action | `EventTriggerXLinkFadeByKey` | 1 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventUnequipWeapon` | 7 | `IsWaitEnd:bool` |
| action | `EventWait` | 2 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 4 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 10 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| action | `SetClothConstraintTypeForOunce` | 2 | `IsWaitEnd:bool` `Type:int` |
| query | `EventQueryAIScheduleCheckActorAction14_2` | 1 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 1 |  |
| query | `EventQueryNeedEquipWeapon` | 8 |  |
