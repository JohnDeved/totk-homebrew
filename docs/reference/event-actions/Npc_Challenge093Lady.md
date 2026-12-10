<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Challenge093Lady

## Npc_Challenge093Lady

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 5 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToTarget` | 8 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 4 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 35 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 1 |  |
| action | `EventTriggerChangeEmotion` | 1 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 1 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 2 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerParticipateEvent` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 2 |  |
| action | `EventTriggerSetHaveTalked` | 3 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 3 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetVolatileGeneralPurposeFlag` | 1 | `Value:bool` |
| action | `EventWait` | 2 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryVolatileGeneralPurposeFlagOn` | 1 |  |
