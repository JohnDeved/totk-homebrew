<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Zora015

## Npc_Zora015

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDisableRecentTalkFlag` | 2 | `IsWaitEnd:bool` |
| action | `EventNPCTurnToObjectGreeting` | 2 | `GreetType:int` `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 10 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 4 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 37 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 1 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 2 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 3 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 5 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 5 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventTriggerRequestLookSpeaker` | 1 |  |
| action | `EventTriggerRequestPause` | 2 |  |
| action | `EventTriggerSetVolatileGeneralPurposeFlag` | 1 | `Value:bool` |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction14` | 2 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 8 |  |
| query | `EventQueryVolatileGeneralPurposeFlagOn` | 1 |  |
