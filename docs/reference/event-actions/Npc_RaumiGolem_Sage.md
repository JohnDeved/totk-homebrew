<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_RaumiGolem_Sage

## Npc_RaumiGolem_Sage

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDoNothing` | 6 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 6 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 8 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 18 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventPlayASForTimelineToInGame` | 2 | `ASName:string` `IsAllSlot:bool` `Partial:string` |
| action | `EventResetSageWarpPauseMask` | 2 |  |
| action | `EventSageWarpToNearAnchor` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventSetMaterialVisible` | 3 | `IsVisible:bool` `IsWaitEnd:bool` `MaterialName:string` `ModelAccessIndex:int` |
| action | `EventSetSageWarpPauseMask` | 2 |  |
| action | `EventTalk` | 11 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerEmitXLink` | 2 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerModelBind` | 2 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerModelUnbind` | 1 |  |
| action | `EventTriggerParticipateEvent` | 10 |  |
| action | `EventTriggerRaumiGolemHeadLightOff` | 9 | `IsImmediate:bool` |
| action | `EventTriggerRaumiGolemHeadLightOn` | 1 | `IsImmediate:bool` |
| action | `EventTriggerRaumiGolemThirdEyeOpen` | 1 | `IsImmediate:bool` |
| action | `EventTriggerXLinkFadeByKey` | 1 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventWait` | 2 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 9 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 5 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
