<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Orchestra_M_P

## Npc_Orchestra_M_P

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 6 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelFollowToTargetActor` | 4 | `ASName:string` `ActorName:argument` `InstanceName:argument` `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 1 | `ActorName:argument` `InstanceName:argument` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventGoOffstageForUser` | 2 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsDisableIK:bool` `IsPauseAS:bool` `IsPauseCloth:bool` `IsPauseHelperBone:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 8 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 22 | `ASName:string` `ClothWarpMode:int` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 5 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerChangeAIScheduleEquipState` | 6 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 6 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerErasePauseMask` | 2 |  |
| action | `EventTriggerLookAtObject` | 7 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 15 |  |
| action | `EventTriggerPushPauseMask` | 3 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 2 |  |
| action | `EventWait` | 12 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToHomeMatrix` | 3 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 3 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 3 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAvoidDuplicationRandomChoice3` | 1 |  |
| query | `EventQueryCheckTerrorLevel` | 1 |  |
