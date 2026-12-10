<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_IceVillage011

## Npc_IceVillage011

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 2 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCChangePostureWithAS` | 1 | `IsWaitEnd:bool` `Posture:int` |
| action | `EventNPCTurnToTarget` | 1 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 3 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventRequestAndWaitPathQuery` | 2 | `AnchorType:int` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventTalk` | 169 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 1 |  |
| action | `EventTriggerBalloonMessage` | 10 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 3 |  |
| action | `EventTriggerChangeEmotion` | 4 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 3 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 3 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction14` | 2 |  |
| query | `EventQueryHaveTalked` | 3 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 13 |  |
| query | `EventQueryIsPathQuerySuccess` | 2 |  |
