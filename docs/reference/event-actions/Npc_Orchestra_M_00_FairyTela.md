<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Orchestra_M_00_FairyTela

## Npc_Orchestra_M_00_FairyTela

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 2 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelFollowToTargetActor` | 2 | `ASName:string` `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 1 | `ActorName:argument` `InstanceName:argument` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventNPCTurnToTarget` | 24 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 3 | `ASName:string` `ClothWarpMode:int` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 25 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 5 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 2 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 2 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerErasePauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 4 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerPushPauseMask` | 1 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| query | `EventQueryIsFollowToTargetActor` | 1 | `ActorName:string` `InstanceName:string` |
| query | `EventQueryOwningObjectPlayerInterference` | 1 | `IsCheckBrokenInterferedOnly:bool` |
