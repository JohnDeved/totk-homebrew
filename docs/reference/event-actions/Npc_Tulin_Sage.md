<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Tulin_Sage

## Npc_Tulin_Sage

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 1 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDoNothing` | 1 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 9 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToObjectNow` | 1 | `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 21 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventNpcRitoLand` | 11 | `FallSpped:float` `FlagOnly:bool` `IsChangePhysicsSettingDynamic:bool` `IsWaitEnd:bool` `LandingHeight:float` |
| action | `EventNpcRitoTakeOff` | 3 | `FlagOnly:bool` `IsWaitEnd:bool` |
| action | `EventPlayAS` | 80 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventPlayASForTimelineToInGame` | 1 | `ASName:string` `IsAllSlot:bool` `Partial:string` |
| action | `EventResetSageWarpPauseMask` | 2 |  |
| action | `EventSageWarpToNearAnchor` | 5 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventSetMaterialVisible` | 2 | `IsVisible:bool` `IsWaitEnd:bool` `MaterialName:string` `ModelAccessIndex:int` |
| action | `EventSetSageWarpPauseMask` | 2 |  |
| action | `EventTalk` | 162 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 10 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 3 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 21 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 1 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 12 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerEquipmentUserRequestCreateStaticEquipment` | 1 | `AttachmentName:string` `DynamicEquipmentState:int` `EffectType:int` `EffectValue:int` `EquipmentActorName:string` |
| action | `EventTriggerEquipmentUserRequestSetVisible` | 2 | `DynamicEquipmentSlot:int` `IsVisible:bool` |
| action | `EventTriggerLookAtObject` | 59 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerModelBind` | 1 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerModelUnbind` | 1 |  |
| action | `EventTriggerParticipateEvent` | 21 |  |
| action | `EventTriggerRequestLookAtTheFront` | 27 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventUnequipWeapon` | 2 | `IsWaitEnd:bool` |
| action | `EventWait` | 4 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 8 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 23 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 1 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAIScheduleCheckActorAction14` | 5 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 6 |  |
