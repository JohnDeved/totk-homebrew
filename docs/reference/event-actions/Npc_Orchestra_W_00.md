<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Orchestra_W_00

## Npc_Orchestra_W_00

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 7 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelFollowToTargetActor` | 5 | `ASName:string` `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 1 | `ActorName:argument` `InstanceName:argument` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventGoOffstageForUser` | 1 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsDisableIK:bool` `IsPauseAS:bool` `IsPauseCloth:bool` `IsPauseHelperBone:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 23 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 27 | `ASName:string` `ClothWarpMode:int` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 25 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 1 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 9 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 10 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerErasePauseMask` | 3 |  |
| action | `EventTriggerLookAtObject` | 12 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 14 |  |
| action | `EventTriggerPushPauseMask` | 4 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 3 |  |
| action | `EventWait` | 11 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpOwnedHorse` | 1 | `InstanceName:string` |
| action | `EventWarpToHomeMatrix` | 4 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 8 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 4 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAvoidDuplicationRandomChoice3` | 1 |  |
| query | `EventQueryCheckTerrorLevel` | 2 |  |
