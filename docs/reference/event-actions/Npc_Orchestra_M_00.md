<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Orchestra_M_00

## Npc_Orchestra_M_00

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventGoOffstageForUser` | 3 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsDisableIK:bool` `IsPauseAS:bool` `IsPauseCloth:bool` `IsPauseHelperBone:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 9 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 16 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 13 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 4 |  |
| action | `EventTriggerChangeEmotion` | 18 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 1 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerErasePauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 1 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 8 |  |
| action | `EventTriggerPushPauseMask` | 1 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerSetGameDataEnumByAffiliationStableHostel` | 1 | `GameData:string` |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpOwnedHorse` | 1 | `InstanceName:argument` |
| action | `EventWarpToTargetActor` | 2 | `ActorName:argument` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 2 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAvoidDuplicationRandomChoice3` | 1 |  |
