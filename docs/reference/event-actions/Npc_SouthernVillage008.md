<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_SouthernVillage008

## Npc_SouthernVillage008

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToAnchor` | 1 | `ASName:string` `ActionType:int` `AnchorType:int` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` `WaitCancelPathFinding:bool` |
| action | `EventAIScheduleWarpToAnchor` | 3 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToTarget` | 8 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 2 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 112 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleSelectSchedule` | 1 |  |
| action | `EventTriggerChangeEmotion` | 1 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 5 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 1 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerParticipateEvent` | 4 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryAIScheduleCheckActorAction14` | 6 |  |
| query | `EventQueryAvoidDuplicationRandomChoice2` | 1 |  |
