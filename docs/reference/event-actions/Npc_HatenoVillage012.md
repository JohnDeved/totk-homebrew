<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_HatenoVillage012

## Npc_HatenoVillage012

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 4 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDisableRecentTalkFlag` | 1 | `IsWaitEnd:bool` |
| action | `EventNPCChangePostureWithAS` | 1 | `IsWaitEnd:bool` `Posture:int` |
| action | `EventNPCTurnToTarget` | 2 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 2 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 55 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 6 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 11 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 1 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerParticipateEvent` | 4 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerSetHaveTalked` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryAIScheduleCheckActorAction` | 7 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAIScheduleCheckActorAction14` | 2 |  |
| query | `EventQueryCheckTerrorLevel` | 1 |  |
| query | `EventQueryHaveTalked` | 5 |  |
| query | `EventQueryIsIndoor` | 5 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 8 |  |
