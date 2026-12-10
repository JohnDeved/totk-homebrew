<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Zora007

## Npc_Zora007

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDisableRecentTalkFlag` | 3 | `IsWaitEnd:bool` |
| action | `EventNPCTurnToObjectGreeting` | 1 | `GreetType:int` `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 2 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 9 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 24 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 4 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeEmotion` | 6 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 11 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 4 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 4 |  |
| action | `EventTriggerRequestLookAtTheFront` | 5 |  |
| action | `EventTriggerRequestLookSpeaker` | 1 |  |
| action | `EventTriggerRequestPause` | 3 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventUnequipWeapon` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetPosAndRot` | 2 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 1 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAIScheduleCheckActorAction14` | 2 |  |
| query | `EventQueryAIScheduleCheckActorAction14_2` | 2 |  |
| query | `EventQueryHasControllerSet` | 1 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 1 |  |
| query | `EventQueryNeedEquipWeapon` | 1 |  |
