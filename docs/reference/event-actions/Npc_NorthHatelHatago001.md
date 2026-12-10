<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_NorthHatelHatago001

## Npc_NorthHatelHatago001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 3 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelFollowToTargetActor` | 4 | `ASName:string` `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventDisableRecentTalkFlag` | 2 | `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 2 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventNPCTurnToObjectGreeting` | 1 | `GreetType:int` `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 16 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 5 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 36 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 7 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 2 |  |
| action | `EventTriggerChangeEmotion` | 8 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerErasePauseMask` | 3 |  |
| action | `EventTriggerLookAtObject` | 2 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 2 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerParticipateEvent` | 5 |  |
| action | `EventTriggerPushPauseMask` | 3 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventWait` | 4 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryIsFollowToTargetActor` | 2 | `ActorName:string` `InstanceName:string` |
