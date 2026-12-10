<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_oasis036

## Npc_oasis036

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 2 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventGoOffstageForUser` | 2 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToObjectGreeting` | 1 | `GreetType:int` `IsWaitEnd:bool` `TurnType:argument` |
| action | `EventNPCTurnToTarget` | 5 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 8 | `ASName:string` `ClothWarpMode:int` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 15 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBecomeSpeaker` | 1 |  |
| action | `EventTriggerEquipmentUserRequestCreateStaticEquipment` | 1 | `AttachmentName:string` `DynamicEquipmentState:int` `EffectType:int` `EffectValue:int` `EquipmentActorName:string` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerParticipateEvent` | 2 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 1 |  |
| action | `EventTriggerRequestLookAtTheFront` | 3 |  |
| action | `EventTriggerRequestPause` | 2 |  |
| action | `EventTriggerSetHaveTalked` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventUnequipWeapon` | 1 | `IsWaitEnd:bool` |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 4 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryHasControllerSet` | 1 |  |
| query | `EventQueryHaveTalked` | 1 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 1 |  |
| query | `EventQueryNeedEquipWeapon` | 1 |  |
