<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_HyruleWestHatago001

## Npc_HyruleWestHatago001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 3 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDisableRecentTalkFlag` | 5 | `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 13 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 1 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 90 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 2 |  |
| action | `EventTriggerBalloonMessage` | 1 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 3 |  |
| action | `EventTriggerChangeEmotion` | 1 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerSetHaveTalked` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| query | `EventQueryAIScheduleCheckActorAction` | 8 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAIScheduleIsMovingFromRainAnchorToDefaultAnchor` | 1 |  |
| query | `EventQueryHaveTalked` | 2 |  |
| query | `EventQueryIsIndoor` | 2 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 2 |  |
| query | `EventQueryOwningObjectPlayerInterference` | 1 | `IsCheckBrokenInterferedOnly:bool` |
