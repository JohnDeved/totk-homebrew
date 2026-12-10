<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Zora035

## Npc_Zora035

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 1 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDisableRecentTalkFlag` | 5 | `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 14 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 6 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 53 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 6 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeEmotion` | 4 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerForceSetRecentTalkFlag` | 5 | `value:bool` |
| action | `EventTriggerLookAtObject` | 5 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 14 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 2 |  |
| action | `EventTriggerRequestLookSpeaker` | 1 |  |
| action | `EventTriggerRequestPause` | 2 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetVolatileGeneralPurposeFlag` | 1 | `Value:bool` |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryIsOnRecentTalkFlag` | 6 |  |
| query | `EventQueryVolatileGeneralPurposeFlagOn` | 1 |  |
