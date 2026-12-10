<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Goron_Yunbo_Sage

## Npc_Goron_Yunbo_Sage

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToPos` | 1 | `ASName:string` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `IsAlignPos:bool` `IsTurnToRot:bool` `IsWaitEnd:bool` `Pos:float[]` `Rot:float` |
| action | `EventGoOffstageForUser` | 4 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 24 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:argument` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 46 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventPlayASForTimelineToInGame` | 1 | `ASName:string` `IsAllSlot:bool` `Partial:string` |
| action | `EventSageMoveToAnchor` | 4 | `ASName:string` `AnchorType:int` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` |
| action | `EventSageWarpToNearAnchor` | 13 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventSageWarpToStarterLinkAnchor` | 4 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `NotChangeRot:bool` |
| action | `EventSetMaterialVisible` | 2 | `IsVisible:bool` `IsWaitEnd:bool` `MaterialName:string` `ModelAccessIndex:int` |
| action | `EventTalk` | 64 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 1 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 2 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 12 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 4 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 5 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerLookAtObject` | 18 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 7 |  |
| action | `EventTriggerRequestLookAtTheFront` | 7 |  |
| action | `EventTriggerXLinkFadeByKey` | 2 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventUnequipWeapon` | 6 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 8 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 9 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryCheckIsSageRiding` | 1 |  |
| query | `EventQueryNeedEquipWeapon` | 5 |  |
