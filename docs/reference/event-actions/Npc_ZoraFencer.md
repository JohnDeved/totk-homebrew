<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_ZoraFencer

## Npc_ZoraFencer

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToPos` | 4 | `ASName:string` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `IsAlignPos:bool` `IsTurnToRot:bool` `IsWaitEnd:bool` `Pos:float[]` `Rot:float` |
| action | `EventAIScheduleWarpToAnchor` | 3 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDisableRecentTalkFlag` | 4 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 1 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 21 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 23 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 225 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleOverWriteActionType` | 2 | `ASName:string` `ActionType:int` |
| action | `EventTriggerAIScheduleSetForceCancelEventContinueArrivalAS` | 3 | `Value:bool` |
| action | `EventTriggerBalloonMessage` | 6 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeEmotion` | 15 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerForceSetRecentTalkFlag` | 9 | `value:bool` |
| action | `EventTriggerLookAtObject` | 28 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerModelBind` | 2 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerModelUnbind` | 2 |  |
| action | `EventTriggerParticipateEvent` | 6 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 7 |  |
| action | `EventTriggerRequestPause` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 3 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 3 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 7 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction14` | 2 |  |
| query | `EventQueryAIScheduleCheckActorAction14_2` | 1 |  |
| query | `EventQueryIsIndoor` | 1 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 2 |  |
| query | `EventQueryVolatileGeneralPurposeFlagOn` | 2 |  |
