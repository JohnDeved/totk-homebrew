<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_ZoraB001

## Npc_ZoraB001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 6 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventDisableRecentTalkFlag` | 2 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 3 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 14 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 41 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 145 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 4 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 2 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 19 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 5 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 2 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerForceSetRecentTalkFlag` | 4 | `value:bool` |
| action | `EventTriggerLookAtObject` | 29 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerModelBind` | 2 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerModelUnbind` | 2 |  |
| action | `EventTriggerParticipateEvent` | 2 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestCancelPause` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 16 |  |
| action | `EventTriggerRequestPause` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerXLinkFadeByKey` | 3 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventUnequipWeapon` | 2 | `IsWaitEnd:bool` |
| action | `EventWait` | 7 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 3 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 10 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| action | `SetClothConstraintTypeForOunce` | 4 | `IsWaitEnd:bool` `Type:int` |
| query | `EventQueryIsOnRecentTalkFlag` | 5 |  |
| query | `EventQueryNeedEquipWeapon` | 1 |  |
