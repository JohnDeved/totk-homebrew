<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Camera

34 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteCameraAbyss

Execute. `game.execute.CameraAbyss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActor` | ptr | in |  |
| `MinRadius` | float | in |  |
| `Fovy` | float | in |  |
| `JudgeTooCloseHeight` | float | in |  |
| `TargetApproachRate` | float | in |  |
| `FovyApproachRate` | float | in |  |

### ExecuteCameraBasedOnImaginaryLine

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePointActorLink` | ptr | in |  |
| `EndPointActorLink` | ptr | in |  |
| `LookAtOffset` | vec3 | in |  |
| `IdealDistance` | float | in |  |
| `Latitude` | float | in |  |
| `MoveTime` | int | in | `0` |

### ExecuteCameraBustShot

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorLink` | ptr | in |  |
| `LookAtOffset` | vec3 | in |  |
| `Longitude` | float | in |  |
| `Latitude` | float | in |  |
| `MoveTime` | int | in | `0` |

### ExecuteCameraCalcCameraAnimationRootMtx

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RootType` | int | in |  |
| `IsIgnoreRootRot` | bool | in | `0` |
| `IsReferenceRootOnce` | bool | in | `0` |
| `TargetActorName` | string | in |  |
| `TargetActorInstanceName` | string | in |  |

### ExecuteCameraCalcGameCameraCollision

Execute. `game.execute.CameraCalcGameCameraCollision(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraCollisionMode` | int | in |  |
| `AtTargetActor` | ptr | in |  |
| `AtTargetActorOffset` | vec3 | in |  |
| `AtTargetActorOffsetAsToPose` | bool | in | `0` |
| `IsReferenceAtTargetActorOnce` | bool | in | `0` |

### ExecuteCameraCalcGameCameraShake

Execute. `game.execute.CameraCalcGameCameraShake(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcCol` | bool | in | `1` |

### ExecuteCameraEffectControl

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteCameraJudgeCeilingClippeFade

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AtTargetSystemGroupID` | ptr | in |  |
| `AtTargetPos` | vec3 | in |  |
| `CeilingClipperPortalPosition` | vec3 | in |  |
| `IsValidCeilingClipperPortalPosition` | bool | in | `0` |
| `CollisionIgnorableThickness` | float | in |  |
| `CollisionAcceptableFrames` | float | in |  |
| `InvalidTimer` | int | in | `0` |
| `IsForNextFloor` | bool | in | `0` |

### ExecuteCameraMoveCameraAnimationInstructions

Execute; reads its owner (an actor: `"player"`). `game.execute.CameraMoveCameraAnimationInstructions(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |
| `OverwriteStartFrame` | float | in |  |
| `OverwriteEndFrame` | float | in |  |
| `IsLoop` | bool | in | `0` |
| `Pos` | vec3 | out |  |
| `PosF64` | ptr | out |  |
| `At` | vec3 | out |  |
| `AtF64` | ptr | out |  |
| `Up` | vec3 | out |  |
| `Fovy` | float | out |  |
| `LocalPos` | vec3 | out |  |
| `LocalAt` | vec3 | out |  |

### ExecuteCameraMoveToTargetPos

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor1ActorName` | string | in |  |
| `Actor1InstanceName` | string | in |  |
| `Actor2ActorName` | string | in |  |
| `Actor2InstanceName` | string | in |  |
| `PosVectorSetType` | int | in |  |
| `IsIgnorePosVectorReferenceActorRot` | bool | in | `0` |
| `IsPosVectorReferenceActorPosOnce` | bool | in | `0` |
| `PosVector` | vec3 | in |  |
| `AtVectorSetType` | int | in |  |
| `IsIgnoreAtVectorReferenceActorRot` | bool | in | `0` |
| `IsAtVectorReferenceActorPosOnce` | bool | in | `0` |
| `AtVector` | vec3 | in |  |
| `LerpRate` | float | in |  |
| `MoveTotargetPosType` | int | in |  |
| `CameraCollisionLookAtActor` | int | in |  |
| `LatShiftRange` | float | in |  |
| `LongShiftRange` | float | in |  |
| `Pos` | vec3 | out |  |
| `At` | vec3 | out |  |
| `Up` | vec3 | out |  |
| `AtTargetActor` | ptr | out |  |

### ExecuteCameraMoveToTargetPosLimitDis

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor1ActorName` | string | in |  |
| `Actor1InstanceName` | string | in |  |
| `Actor2ActorName` | string | in |  |
| `Actor2InstanceName` | string | in |  |
| `PosVectorSetType` | int | in |  |
| `IsIgnorePosVectorReferenceActorRot` | bool | in | `0` |
| `IsPosVectorReferenceActorPosOnce` | bool | in | `0` |
| `PosVector` | vec3 | in |  |
| `AtVectorSetType` | int | in |  |
| `IsIgnoreAtVectorReferenceActorRot` | bool | in | `0` |
| `IsAtVectorReferenceActorPosOnce` | bool | in | `0` |
| `AtVector` | vec3 | in |  |
| `LerpRate` | float | in |  |
| `MoveTotargetPosType` | int | in |  |
| `CameraCollisionLookAtActor` | int | in |  |
| `LatShiftRange` | float | in |  |
| `LongShiftRange` | float | in |  |
| `Pos` | vec3 | out |  |
| `At` | vec3 | out |  |
| `Up` | vec3 | out |  |
| `AtTargetActor` | ptr | out |  |
| `LookAtDis` | float | in |  |

### ExecuteCameraSetCoCDof

Execute. `game.execute.CameraSetCoCDof(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FocalDistance` | float | in |  |
| `FocalRange` | float | in |  |
| `FNumber` | float | in |  |
| `Aperture` | float | in |  |
| `MaxCoCSize` | float | in |  |
| `RequesterType` | int | in |  |

### ExecuteCameraSetDof

Execute. `game.execute.CameraSetDof(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | in |  |
| `FNumber` | float | in |  |
| `BluarLevel` | float | in |  |
| `RequesterType` | int | in |  |
| `IsEnableNear` | bool | in | `1` |
| `IsPrimaryApply` | bool | in | `0` |
| `IsEnableFinalBlur` | bool | in | `0` |

### ExecuteCameraSetForceOffset

Execute. `game.execute.CameraSetForceOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceOffsetCameraPos` | vec3 | in |  |
| `ForceOffsetCameraAt` | vec3 | in |  |

### ExecuteCameraSetTarget

Execute. `game.execute.CameraSetTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `At` | vec3 | in |  |
| `Up` | vec3 | in |  |
| `Fovy` | float | in |  |
| `CalcUp` | bool | in | `0` |

### ExecuteCameraSetTargetF64

Execute; reads its owner (an actor: `"player"`). `game.execute.CameraSetTargetF64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | ptr | in |  |
| `At` | ptr | in |  |
| `Up` | vec3 | in |  |
| `Fovy` | float | in |  |

### ExecuteCameraSetTargetNearFar

Execute; reads its owner (an actor: `"player"`). `game.execute.CameraSetTargetNearFar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDirectSetNear` | bool | in | `0` |
| `DirectNear` | float | in |  |
| `IsDirectSetFar` | bool | in | `0` |
| `DirectFar` | float | in |  |

### ExecuteCameraSwitchActiveToOwn

Execute; reads its owner (an actor: `"player"`). `game.execute.CameraSwitchActiveToOwn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `GameCameraType` | int | in |  |

### ExecuteCameraUpdateGameCameraAlpha

Execute. `game.execute.CameraUpdateGameCameraAlpha(params?, owner?)`.

### OneShotCameraCollisionOffLiftingActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraCollisionOffLiftingActor(params?, owner?)`.

### OneShotCameraCollisionResetLiftingActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraCollisionResetLiftingActor(params?, owner?)`.

### OneShotCameraRegisterOwnInSystem

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameCameraType` | int | in |  |

### OneShotCameraSetCurrentCameraAnimation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraSetCurrentCameraAnimation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneName` | string | in |  |
| `CameraName` | string | in |  |

### OneShotCameraSetDefaultProjectionParamater

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraSetDefaultProjectionParamater(params?, owner?)`.

### OneShotCameraSetEnableBackFaceFxRenderer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraSetEnableBackFaceFxRenderer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneshotCameraCopyAvoidPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CameraCopyAvoidPos(params?, owner?)`.

### QueryCameraCalcLookAtPosOnLookAtEvent

Query. `game.query.CameraCalcLookAtPosOnLookAtEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorName` | string | in |  |
| `CamPosInLocalCoord` | vec3 | in |  |
| `IsSuccess` | bool | out |  |
| `LookAtPos` | vec3 | out |  |

### QueryCameraCalcPosOfStartKorok

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChimneyActorName` | string | in |  |
| `CamPosInLocalCoord` | vec3 | in |  |
| `FoVY` | float | in |  |
| `LookAtPos` | vec3 | out |  |
| `CameraPos` | vec3 | out |  |
| `AtTargetActor` | ptr | out |  |
| `TargetActorName` | string | out |  |

### QueryCameraGetCameraParamater

Query. `game.query.CameraGetCameraParamater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraPos` | vec3 | out |  |
| `CameraAt` | vec3 | out |  |
| `Up` | vec3 | out |  |
| `Fovy` | float | out |  |

### QueryCameraGetCameraWorldDirectionVector

Query. `game.query.CameraGetCameraWorldDirectionVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookVector` | vec3 | out |  |
| `RightVector` | vec3 | out |  |
| `UpVector` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryCameraGetCameraWorldMatrix

Query. `game.query.CameraGetCameraWorldMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | out |  |
| `Position` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryCameraGetCameraWorldPosition

Query. `game.query.CameraGetCameraWorldPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `Vector` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryCameraGetGameCameraWorldPosition

Query. `game.query.CameraGetGameCameraWorldPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `DIrZ` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryCameraOutputCameraCollisionMode

Query. `game.query.CameraOutputCameraCollisionMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsApproachedLookAt` | bool | in | `0` |
| `CameraCollisionMode` | int | out |  |
