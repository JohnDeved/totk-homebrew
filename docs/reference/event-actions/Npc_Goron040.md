<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Goron040

## Npc_Goron040

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 4 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventCancelFollowToTargetActor` | 1 | `ASName:string` `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventNPCTurnToTarget` | 1 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 4 | `ASName:argument` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 12 | `ASName:argument` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleSetIsRequestSetPostTalkTimer` | 1 |  |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 1 |  |
| action | `EventTriggerBecomeSpeaker` | 3 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 1 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 4 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 3 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 1 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerRequestLookAtTheFront` | 2 |  |
| action | `EventWaitCreationFinishedEquipment` | 1 | `IsWaitEnd:bool` |
| query | `EventQueryIsFollowToTargetActor` | 1 | `ActorName:string` `InstanceName:string` |
