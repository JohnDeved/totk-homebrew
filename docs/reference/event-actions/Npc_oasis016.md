<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_oasis016

## Npc_oasis016

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 7 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventGoOffstageForUser` | 1 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToObjectGreeting` | 1 | `GreetType:int` `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 5 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 4 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 67 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 3 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 2 |  |
| action | `EventTriggerChangeEmotion` | 3 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerParticipateEvent` | 3 |  |
| action | `EventTriggerRequestLookSpeaker` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| query | `EventQueryAIScheduleCheckActorAction14` | 3 |  |
| query | `EventQueryAIScheduleCheckActorAction14_2` | 2 |  |
| query | `EventQueryAIScheduleGetChaseState` | 1 |  |
| query | `EventQueryAvoidDuplicationRandomChoice2` | 1 |  |
| query | `EventQueryHasControllerSet` | 1 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 1 |  |
