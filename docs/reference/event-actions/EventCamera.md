<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: EventCamera

## EventCamera

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAbyssCamera` | 1 | `Fovy:float` `FovyApproachRate:float` `IsWaitEnd:bool` `JudgeTooCloseHeight:float` `MinRadius:float` `TargetApproachRate:float` |
| action | `EventBasedOnImaginaryLineCamera` | 3 | `BasePointActorInstanceName:string` `BasePointActorName:string` `CameraCollisionLookAtActor:int` `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndPointActorInstanceName:string` `EndPointActorName:string` `IdealDistance:float` `IsWaitEnd:bool` `Latitude:float` `MoveTime:int` `TargetOffset:float[]` |
| action | `EventBasedOnLookAtCamera` | 66 | `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IdealDistance:float` `IsLinearMove:bool` `IsWaitEnd:bool` `LookAtVectorXZ:int` `LookAtVectorY:int` `MoveTime:int` `StartAccelerateRate:float` `TargetActorInstanceName:string` `TargetActorName:string` `TargetOffset:float[]` `ToleranceDistance:float` `ToleranceXZAngle:float` `ToleranceYDownwardAngle:float` `ToleranceYUpwardAngle:float` |
| action | `EventBustShotCamera` | 33 | `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `IsWaitEnd:bool` `Latitude:float` `Longitude:float` `MoveTime:int` `TargetActorInstanceName:string` `TargetActorName:string` `TargetOffset:float[]` |
| action | `EventCeilingClipperCamera` | 1 | `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IdealDistance:float` `IsLinearMove:bool` `IsWaitEnd:bool` `LookAtVectorXZ:int` `LookAtVectorY:int` `MoveTime:int` `PostCeilingClipper:float[]` `PostCeilingClipperEnableFadeFrame:int` `PostCeilingClipperFrame:int` `PostCeilingClipperSpeed:float` `StartAccelerateRate:float` `TargetActorInstanceName:string` `TargetActorName:string` `TargetOffset:float[]` `ToleranceDistance:float` `ToleranceXZAngle:float` `ToleranceYDownwardAngle:float` `ToleranceYUpwardAngle:float` |
| action | `EventCeilingClipperReturnCamera` | 1 | `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IdealDistance:float` `IsLinearMove:bool` `IsWaitEnd:bool` `LookAtVectorXZ:int` `LookAtVectorY:int` `MoveTime:int` `StartAccelerateRate:float` `TargetActorInstanceName:string` `TargetActorName:string` `TargetOffset:float[]` `ToleranceDistance:float` `ToleranceXZAngle:float` `ToleranceYDownwardAngle:float` `ToleranceYUpwardAngle:float` |
| action | `EventChangeTemporarilyToPlayerCamera` | 75 | `EnableControle:bool` `IsWaitEnd:bool` |
| action | `EventDoNothing` | 9 | `IsWaitEnd:bool` |
| action | `EventLaunchCamera` | 3 | `EnableControle:bool` `IsWaitEnd:bool` `Offset:float[]` `OffsetFrame:int` `TurnbackOffsetRate:float` |
| action | `EventLookAtEnokidaPicOnSignboardCamera` | 1 | `CameraCollisionMode:int` `IsWaitEnd:bool` `MovingTime:float` `TargetFovy:float` |
| action | `EventLookAtNearestWoodStorageCamera` | 1 | `CamPos:float[]` `CameraCollisionMode:int` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `MovingTime:float` `TargetFovy:float` |
| action | `EventLookAtStartKorokCamera` | 1 | `CamPos:float[]` `CameraCollisionMode:int` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `MovingTime:float` `TargetFovy:float` |
| action | `EventLookAtTargetCamera` | 2 | `CamPos:float[]` `CameraCollisionMode:int` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `MovingTime:float` `TargetActorName:string` `TargetFovy:float` |
| action | `EventMoveCameraAnimationInstructionsForFlowchart` | 372 | `CalcUpInInterpolate:bool` `CameraName:string` `InterpolateFrame:float` `IsIgnoreRootRot:bool` `IsLoop:bool` `IsReferenceRootOnce:bool` `IsWaitEnd:bool` `OverwriteEndFrame:float` `OverwriteStartFrame:float` `RootType:int` `SceneName:string` `TargetActorInstanceName:string` `TargetActorName:string` |
| action | `EventMoveCameraToSavePoint` | 527 | `CollisionInterpolateSkip:bool` `EnableCameraAlpha:bool` `IsWaitEnd:bool` `MoveFrame:int` `ReviseMode:int` |
| action | `EventMoveToTargetPosCamera` | 3053 | `Actor1ActorName:string` `Actor1InstanceName:string` `Actor2ActorName:string` `Actor2InstanceName:string` `AtVector:float[]` `AtVectorSetType:int` `CameraCollisionLookAtActor:int` `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IsAtVectorReferenceActorPosOnce:bool` `IsIgnoreAtVectorReferenceActorRot:bool` `IsIgnorePosVectorReferenceActorRot:bool` `IsLinearMove:bool` `IsPosVectorReferenceActorPosOnce:bool` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `MoveTime:int` `MoveTotargetPosType:int` `PosVector:float[]` `PosVectorSetType:int` `StartAccelerateRate:float` `TargetFovy:float` |
| action | `EventMoveToTargetPosCameraAsToPose` | 4 | `Actor1ActorName:string` `Actor1InstanceName:string` `Actor2ActorName:string` `Actor2InstanceName:string` `AtVector:float[]` `AtVectorSetType:int` `CameraCollisionLookAtActor:int` `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IsAtVectorReferenceActorPosOnce:bool` `IsIgnoreAtVectorReferenceActorRot:bool` `IsIgnorePosVectorReferenceActorRot:bool` `IsLinearMove:bool` `IsPosVectorReferenceActorPosOnce:bool` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `MoveTime:int` `MoveTotargetPosType:int` `PosVector:float[]` `PosVectorSetType:int` `StartAccelerateRate:float` `TargetFovy:float` |
| action | `EventMoveToTargetPosCameraLimitDis` | 1 | `Actor1ActorName:string` `Actor1InstanceName:string` `Actor2ActorName:string` `Actor2InstanceName:string` `AtVector:float[]` `AtVectorSetType:int` `CameraCollisionLookAtActor:int` `CameraCollisionLookAtActorOffset:float[]` `CameraCollisionMode:int` `EnableCameraAlpha:bool` `EndRecelerateRate:float` `IsAtVectorReferenceActorPosOnce:bool` `IsIgnoreAtVectorReferenceActorRot:bool` `IsIgnorePosVectorReferenceActorRot:bool` `IsLinearMove:bool` `IsPosVectorReferenceActorPosOnce:bool` `IsWaitEnd:bool` `LatShiftRange:float` `LongShiftRange:float` `LookAtDis:float` `MoveTime:int` `MoveTotargetPosType:int` `PosVector:float[]` `PosVectorSetType:int` `StartAccelerateRate:float` `TargetFovy:float` |
| action | `EventSendEventTalkMessageToPlayerCamera` | 289 | `IsWaitEnd:bool` |
| action | `EventSendEventTalkSignMessageToPlayerCamera` | 1 | `IsWaitEnd:bool` |
| action | `EventSendMultiEventTalkMessageToPlayerCamera` | 92 | `IsWaitEnd:bool` `Speaker1SetType:int` `Speaker2SetType:int` `Speaker3SetType:int` `Speaker4SetType:int` `Spearker1ActorName:string` `Spearker1InstanceName:string` `Spearker2ActorName:string` `Spearker2InstanceName:string` `Spearker3ActorName:string` `Spearker3InstanceName:string` `Spearker4ActorName:string` `Spearker4InstanceName:string` |
| action | `EventTriggerCameraSavePoint` | 568 |  |
| action | `EventTriggerCopyPlayerCamAvoidPos` | 2 |  |
| action | `EventTriggerGameCamera` | 1 |  |
| action | `EventTriggerParticipateEvent` | 3 |  |
| action | `EventTriggerRequestCameraShake` | 48 | `ApplyType:int` `IsRumbleController:bool` `LoopEndCount:int` `Pattern:int` `Power:float` |
| action | `EventTriggerRequestEnduringCameraShake` | 8 | `ApplyType:int` `IsRumbleController:bool` `Pattern:int` `Power:float` |
| action | `EventTriggerRequestStopCameraShake` | 41 | `DampEndFrame:float` |
| action | `EventTriggerReserveChangeConnectionTimingAfterEvent` | 6 | `BasedOnPosDiff:bool` |
| action | `EventTriggerReserveDelayEventAfterConnect` | 2 |  |
| action | `EventTriggerSendKeepStateMessageToPlayerCamera` | 82 |  |
| action | `EventTriggerSendReserveCameraResetMessageToPlayerCamera` | 154 | `CameraResetInterpolateCountScale:float` |
| action | `EventTriggerSendSetOffsetDiffToEventCamera` | 1 |  |
| action | `EventWait` | 27 | `Frames:int` `IsWaitEnd:bool` |
