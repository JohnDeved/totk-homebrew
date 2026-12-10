<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Gerudo_Queen_Young

## Npc_Gerudo_Queen_Young

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToPos` | 3 | `ASName:string` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `IsAlignPos:bool` `IsTurnToRot:bool` `IsWaitEnd:bool` `Pos:float[]` `Rot:float` |
| action | `EventAIScheduleWarpToAnchor` | 3 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventChangeTutorialFormGetudoQueen` | 1 | `IsWaitEnd:bool` |
| action | `EventDoNothing` | 2 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 11 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 15 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 103 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventPlayASForTimelineToInGame` | 2 | `ASName:string` `IsAllSlot:bool` `Partial:string` |
| action | `EventSageMoveToAnchor` | 1 | `ASName:string` `AnchorType:int` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` |
| action | `EventSageWarpToNearAnchor` | 4 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventSetMaterialVisible` | 2 | `IsVisible:bool` `IsWaitEnd:bool` `MaterialName:string` `ModelAccessIndex:int` |
| action | `EventTalk` | 141 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleChangeMotionTypeDynamic` | 1 |  |
| action | `EventTriggerAIScheduleOverWriteActionType` | 1 | `ASName:string` `ActionType:int` |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 1 |  |
| action | `EventTriggerBalloonMessage` | 7 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 15 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 39 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerEmitXLink` | 9 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 13 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerEraseSpecificPauseMask` | 1 |  |
| action | `EventTriggerLookAtObject` | 48 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerModelBind` | 2 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerModelUnbind` | 2 |  |
| action | `EventTriggerNPCChangePosture` | 1 | `IsPlayCurrentAS:bool` `Posture:int` |
| action | `EventTriggerOpenCompanionMessageUI` | 7 | `MessageID:string` |
| action | `EventTriggerParticipateEvent` | 15 |  |
| action | `EventTriggerPushSpecificPauseMask` | 1 | `IsCloth:bool` `IsDisableIK:bool` `IsDisablePerceptionReceiver:bool` `IsFrameEndCalc:bool` `IsPauseAS:bool` `IsPauseHelperBone:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestLookAtTheFront` | 31 |  |
| action | `EventTriggerSoundDisableSpMode` | 2 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerSoundEnableSpMode` | 2 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerTargetClearSlotInfo` | 1 | `Target:int` |
| action | `EventUnequipWeapon` | 3 | `IsWaitEnd:bool` |
| action | `EventWait` | 7 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpBehindCamera` | 1 | `IsWaitEnd:bool` `Offset:float` |
| action | `EventWarpToTargetActor` | 11 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 27 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 2 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryCheckIsSageDrawn` | 2 | `DynamicEquipmentSlot:int` |
| query | `EventQueryCheckIsSageJump` | 1 |  |
| query | `EventQueryIsDown` | 2 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 2 |  |
| query | `EventQueryNeedEquipWeapon` | 1 |  |
