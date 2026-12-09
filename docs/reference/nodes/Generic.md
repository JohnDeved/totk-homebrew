<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Generic

106 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteGenericCounter

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |

### ExecuteGenericCounterAnytimeRset

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `IsReset` | bool | in | `0` |

### ExecuteGenericCounterBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |

### ExecuteGenericCounterByPlug

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | in |  |
| `RandomTimeMax` | float | in |  |
| `ResultBeforeFinish` | [Result](../enums.md#result) | in | `None` |
| `ResultOnFinish` | [Result](../enums.md#result) | in | `Success` |

### ExecuteGenericCounterDisableLOD

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |

### ExecuteGenericCounterNoResetUntilFinish

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `IsResetOnEnd` | bool | fixed |  |

### ExecuteGenericCounterPauseOnRecorderPause

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |

### ExecuteGenericCounterWithCondition

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `IsResetWithCondition` | bool | fixed |  |
| `IsUpdateCounter` | bool | in | `0` |

### ExecuteGenericCounterWithConditionAndAnytimeReset

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `IsResetWithCondition` | bool | fixed |  |
| `IsUpdateCounter` | bool | in | `0` |
| `IsResetCounter` | bool | in | `0` |

### ExecuteGenericCounterWithIncreaseAndDecrease

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `IsIncrease` | bool | in | `0` |

### ExecuteGenericCounterWithObservedFlag

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `AddTimeOnFalse` | bool | fixed |  |
| `ResultIfExceedOriginalTime` | int | fixed |  |
| `ObservedFlag` | bool | in | `0` |

### ExecuteGenericCounterWithSetRate

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PercentComplete` | float | out |  |
| `RemainingFrameTime` | float | out |  |
| `ElapsedFrameTime` | float | out |  |
| `BaseFrameTime` | float | fixed |  |
| `RandomTimeMax` | float | fixed |  |
| `ResultBeforeFinish` | int | fixed |  |
| `ResultOnFinish` | int | fixed |  |
| `Rate` | float | in |  |

### ExecuteGenericCreateActorsAsync

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsParent` | bool | fixed |  |
| `IsSleep` | bool | fixed |  |
| `ActorName` | string | in |  |
| `OverwriteParam` | ptr | in |  |
| `Position` | vec3 | in |  |
| `CreateNum` | int | in | `0` |
| `ControlMax` | int | in | `0` |
| `DeleteActorOnOwnerDelete` | bool | in | `0` |
| `DeleteActorOnLeave` | bool | in | `0` |
| `IsCreating` | bool | out |  |
| `CreatedNum` | int | out |  |

### ExecuteGenericDummyAction

Execute. `game.execute.GenericDummyAction(params?, owner?)`.

### ExecuteGenericEmitEffectInputActorUpdateMtx

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ELinkKeyName` | string | in |  |
| `Matrix` | ptr | in |  |

### ExecuteGenericEmitEventEffectInputActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ELinkKeyName` | string | in |  |

### ExecuteGenericGetPreviousValue

Execute. `game.execute.GenericGetPreviousValue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `S32` | int | in |  |
| `Vector` | vec3 | in |  |
| `IsInitZero` | bool | in |  |

### ExecuteGenericPIDController

Execute. `game.execute.GenericPIDController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Error` | float | in |  |
| `Kp` | float | in |  |
| `Ki` | float | in |  |
| `Kd` | float | in |  |
| `IClamp` | float | in |  |
| `IReduceRatio` | float | in |  |
| `DLerpRatio` | float | in |  |
| `Output` | float | out |  |

### ExecuteGenericPIDControllerBase

Execute. `game.execute.GenericPIDControllerBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Error` | float | in |  |
| `Kp` | float | in |  |
| `Ki` | float | in |  |
| `Kd` | float | in |  |
| `IClamp` | float | in |  |
| `IReduceRatio` | float | in |  |
| `DLerpRatio` | float | in |  |
| `Output` | float | out |  |

### ExecuteGenericRequestCreateActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDeleteWhenLeave` | bool | fixed |  |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Pos` | vec3 | in |  |
| `Rot` | ptr | in |  |

### ExecuteGenericSetEventCameraChasePlayerCameraInGame

Execute. `game.execute.GenericSetEventCameraChasePlayerCameraInGame(params?, owner?)`.

### ExecuteGenericSetForbidTraverse

Execute. `game.execute.GenericSetForbidTraverse(params?, owner?)`.

### ExecuteGenericSetGfxFocus

Execute. `game.execute.GenericSetGfxFocus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DisFromCameraPos` | float | in |  |

### ExecuteGenericSetResultBusy

Execute. `game.execute.GenericSetResultBusy(params?, owner?)`.

### ExecuteGenericSetResultFailure

Execute. `game.execute.GenericSetResultFailure(params?, owner?)`.

### ExecuteGenericSetResultNone

Execute. `game.execute.GenericSetResultNone(params?, owner?)`.

### ExecuteGenericSetResultSuccess

Execute. `game.execute.GenericSetResultSuccess(params?, owner?)`.

### ExecuteGenericSetSuccess

Execute. `game.execute.GenericSetSuccess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBusy` | bool | fixed |  |
| `IsEnd` | bool | in | `0` |

### ExecuteGenericStartBgm

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BGMName` | string | in |  |
| `TimeoutFrame` | int | in | `0` |

### ExecuteGenericStartSound

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SLinkKey` | string | in |  |
| `TimeoutFrame` | int | in | `0` |

### ExecuteGenericVFRCounter

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitValue` | float | in |  |
| `Rate` | float | in |  |
| `Counter` | float | out |  |

### ExecuteGenericWaitFramByPlug

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBusy` | bool | fixed |  |
| `S32` | int | in | `0` |

### ExecuteGenericWaitFramByPlugWithStepRate

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | int | in | `0` |
| `StepRate` | float | in |  |

### ExecuteGenericWaitFrame

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | int | fixed |  |

### ExecuteGenericWaitFrameExactTime

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBusy` | bool | fixed |  |
| `S32` | int | in | `0` |

### OneShotGenericActorErasePauseMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericActorErasePauseMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaskName` | string | in | `OneShotGenericActorPushPauseMask` |

### OneShotGenericActorErasePauseMaskCombinedActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericActorErasePauseMaskCombinedActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaskName` | string | in | `OneShotGenericActorPushPauseMask` |

### OneShotGenericActorPushPauseMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericActorPushPauseMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPreCalc` | bool | in | `0` |
| `IsPostCalc` | bool | in | `0` |
| `IsPostSensor` | bool | in | `0` |
| `IsFrameEndCalc` | bool | in | `0` |
| `IsAI` | bool | in | `0` |
| `IsPhysics` | bool | in | `0` |
| `IsXLink` | bool | in | `0` |
| `IsCloth` | bool | in | `0` |
| `IsClothCalc` | bool | in | `0` |
| `IsHelperBone` | bool | in | `0` |
| `IsAS` | bool | in | `0` |
| `MaskName` | string | in | `OneShotGenericActorPushPauseMask` |

### OneShotGenericActorPushPauseMaskCombinedActors

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericActorPushPauseMaskCombinedActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPreCalc` | bool | in | `0` |
| `IsPostCalc` | bool | in | `0` |
| `IsPostSensor` | bool | in | `0` |
| `IsFrameEndCalc` | bool | in | `0` |
| `IsAI` | bool | in | `0` |
| `IsPhysics` | bool | in | `0` |
| `IsXLink` | bool | in | `0` |
| `IsCloth` | bool | in | `0` |
| `IsClothCalc` | bool | in | `0` |
| `IsHelperBone` | bool | in | `0` |
| `IsAS` | bool | in | `0` |
| `MaskName` | string | in | `OneShotGenericActorPushPauseMask` |

### OneShotGenericAddSpeaker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericAddSpeaker(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneShotGenericBeforehandLoadSkyOcclusionCulling

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericBeforehandLoadSkyOcclusionCulling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotGenericClearSubSpeaker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericClearSubSpeaker(params?, owner?)`.

### OneShotGenericDeleteAllSleepActorFromLogic

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericDeleteAllSleepActorFromLogic(params?, owner?)`.

### OneShotGenericDeleteThisActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericDeleteThisActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFade` | bool | fixed |  |

### OneShotGenericFarDeleteThisActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericFarDeleteThisActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFade` | bool | fixed |  |

### OneShotGenericRequestCameraShake

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericRequestCameraShake(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ApplyType` | int | in |  |
| `ShakeYDir` | vec3 | in |  |
| `ShakePos` | vec3 | in |  |
| `ImpactRange` | float | in |  |
| `Power` | float | in |  |
| `LoopEndCount` | int | in | `1` |
| `Pattern` | [CameraShakePatternType](../enums.md#camerashakepatterntype) | in | `OneTimeShake` |
| `IsEnduring` | bool | in | `0` |
| `IsDisAttenuation` | bool | in | `1` |
| `IsRumbleController` | bool | in | `0` |
| `StopKey` | int | out |  |

### OneShotGenericRequestCameraShakeByPreset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericRequestCameraShakeByPreset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in | `Weak` |

### OneShotGenericRequestStopCameraShake

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericRequestStopCameraShake(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StopKey` | int | in | `-1` |
| `DampEndFrame` | float | in |  |

### OneShotGenericResetForbidTraverse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericResetForbidTraverse(params?, owner?)`.

### OneShotGenericResetThisActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericResetThisActor(params?, owner?)`.

### OneShotGenericRestoreSpeaker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericRestoreSpeaker(params?, owner?)`.

### OneShotGenericSavePlayerCamera

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSavePlayerCamera(params?, owner?)`.

### OneShotGenericSaveSpeaker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSaveSpeaker(params?, owner?)`.

### OneShotGenericSceneBGMDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSceneBGMDisable(params?, owner?)`.

### OneShotGenericSceneBGMEnable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSceneBGMEnable(params?, owner?)`.

### OneShotGenericSendEquipmentMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | in |  |
| `MessageType` | int | in |  |
| `LightningLevel` | int | in | `-1` |

### OneShotGenericSendLifeMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetType` | int | in |  |
| `SetValue` | int | in | `0` |
| `Actor` | ptr | in |  |

### OneShotGenericSendLifeMessageBase

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetType` | int | in |  |
| `SetValue` | int | in | `0` |

### OneShotGenericSendPlayerCameraMessage

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetType` | int | in |  |
| `ActorLink` | ptr | in |  |
| `CameraResetInterpolateCountScale` | float | in |  |

### OneShotGenericSetEventCameraChasePlayerCamera

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSetEventCameraChasePlayerCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `IsReserveCameraReset` | bool | in | `0` |
| `NeedRebootPlayerCameraAIWhenChange` | bool | in | `0` |
| `NeedRebootPlayerCameraAIWhenEventEnd` | bool | in | `1` |

### OneShotGenericSetTraverseBasePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericSetTraverseBasePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `BasePosIndex` | int | in | `0` |

### OneShotGenericStartBgmSimple

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericStartBgmSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BGMName` | string | in |  |
| `CommandLife` | int | in |  |

### OneShotGenericStopBgmSimple

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GenericStopBgmSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BGMName` | string | in |  |
| `IsUseSuspendFade` | bool | in | `0` |

### QueryGenericBooleanOperation

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mode` | int | fixed |  |
| `MultiBool` | ?0x61108c | ? | `0` |
| `Result` | bool | out |  |

### QueryGenericCastF32ToS32

Query. `game.query.GenericCastF32ToS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Output` | int | out |  |

### QueryGenericCastF32ToU32

Query. `game.query.GenericCastF32ToU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Output` | ptr | out |  |

### QueryGenericCastS32ToF32

Query. `game.query.GenericCastS32ToF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | int | in | `0` |
| `Output` | float | out |  |

### QueryGenericCastS32ToU32

Query. `game.query.GenericCastS32ToU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | int | in | `0` |
| `Output` | ptr | out |  |

### QueryGenericCastU32ToF32

Query. `game.query.GenericCastU32ToF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | ptr | in |  |
| `Output` | float | out |  |

### QueryGenericCastU32ToS32

Query. `game.query.GenericCastU32ToS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | ptr | in |  |
| `Output` | int | out |  |

### QueryGenericCheckStateAbyss

Query. `game.query.GenericCheckStateAbyss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `AbyssTypeNormal` | bool | out |  |
| `IsReceiveAbyssMessageInEvent` | bool | out |  |

### QueryGenericCheckStateCeilingClipper

Query. `game.query.GenericCheckStateCeilingClipper(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsPreCeilingClipper` | bool | out |  |
| `IsCeilingClipper` | bool | out |  |
| `IsCeilingClipperAfterLoad` | bool | out |  |
| `IsPostCeilingClipper` | bool | out |  |
| `IsUseCeilingClipperFloorConnectionEffect` | bool | out |  |
| `IsCeilingClipperWaitInput` | bool | out |  |
| `IsCancelCeilingClipper` | bool | out |  |
| `CancelCeilingClipperEnd` | bool | out |  |
| `InputCancelCeilingClipper` | bool | out |  |

### QueryGenericCheckStateLaunch

Query. `game.query.GenericCheckStateLaunch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `RateForEvent` | float | out |  |
| `Launch` | bool | out |  |
| `LaunchDeceleration` | bool | out |  |

### QueryGenericConcatString

Query. `game.query.GenericConcatString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input0` | string | in |  |
| `Input1` | string | in |  |
| `Input2` | string | in |  |
| `Output` | string | out |  |

### QueryGenericGetActorName

Query. `game.query.GenericGetActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ActorName` | string | out |  |
| `ActorFileName` | string | out |  |

### QueryGenericGetActorPosFromInput

Query. `game.query.GenericGetActorPosFromInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Pos` | vec3 | out |  |

### QueryGenericGetActorRotFromInput

Query. `game.query.GenericGetActorRotFromInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Rot` | ptr | out |  |

### QueryGenericGetActorVelocityFromInput

Query. `game.query.GenericGetActorVelocityFromInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `AngularVelocity` | vec3 | out |  |
| `LinearVelocity` | vec3 | out |  |

### QueryGenericGetCameraActorLinkByID

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraID` | int | in |  |
| `ActorLink` | ptr | out |  |

### QueryGenericGetCameraCollisionLookAtActor

Query. `game.query.GenericGetCameraCollisionLookAtActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Starter` | ptr | in |  |
| `Actor1` | ptr | in |  |
| `Actor2` | ptr | in |  |
| `CameraCollisionLookAtActor` | int | in |  |
| `CameraCollisionLookAtActorOnAuto` | int | in |  |
| `Actor` | ptr | out |  |

### QueryGenericGetCameraEntityByID

Query. `game.query.GenericGetCameraEntityByID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraID` | int | in |  |
| `CameraEntity` | ptr | out |  |

### QueryGenericGetCeilingClipperCurrentCeilingPos

Query. `game.query.GenericGetCeilingClipperCurrentCeilingPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryGenericGetCeilingClipperNextFloorPos

Query. `game.query.GenericGetCeilingClipperNextFloorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |

### QueryGenericGetCurrentSpStepRate

Query. `game.query.GenericGetCurrentSpStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryGenericGetEventMemberOrPerformerLinkPtrByActorName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `IsTargetEventMemberType` | int | in |  |
| `IsTargetPlayingAllEvent` | bool | in | `0` |
| `Actor` | ptr | out |  |

### QueryGenericGetGfxFocusInfo

Query. `game.query.GenericGetGfxFocusInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AutoDis` | float | out |  |

### QueryGenericGetInputCameraEntityInfo

Query. `game.query.GenericGetInputCameraEntityInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraEntity` | ptr | in |  |
| `CameraPos` | vec3 | out |  |
| `CameraAt` | vec3 | out |  |
| `CameraUp` | vec3 | out |  |
| `Fovy` | float | out |  |

### QueryGenericGetInstanceId

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceID` | ptr | out |  |
| `InstanceIDString` | string | out |  |

### QueryGenericGetLargeDungeonParam

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilePath` | string | in |  |
| `GetMapGameData` | ptr | out |  |
| `GetMapGameDataLastName` | string | out |  |

### QueryGenericGetOwnActorLink

Query; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | out |  |

### QueryGenericGetSpecialPowerRenderingMode

Query. `game.query.GenericGetSpecialPowerRenderingMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpecialPowerRenderingMode` | int | out |  |

### QueryGenericGetTotalStepRate

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TotalStepRate` | float | out |  |

### QueryGenericHandleSetIsValid

Query. `game.query.GenericHandleSetIsValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandleSet` | ptr | in |  |
| `IsValidAny` | bool | out |  |

### QueryGenericIsEnableBackFaceFxRenderer

Query. `game.query.GenericIsEnableBackFaceFxRenderer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |
| `IsEnableByCamera` | bool | out |  |

### QueryGenericIsEventSkipedMostRecent

Query. `game.query.GenericIsEventSkipedMostRecent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEventSkipedMostRecent` | bool | out |  |

### QueryGenericIsGameCameraLockOn

Query. `game.query.GenericIsGameCameraLockOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLockOn` | bool | out |  |

### QueryGenericIsReceiveInObserverAreaMessage

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InArea` | bool | out |  |

### QueryGenericIsRequestDeleteOrSleepOrFadingOut

Query; reads its owner (an actor: `"player"`). `game.query.GenericIsRequestDeleteOrSleepOrFadingOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestDeleteOrSleepOrFadingOut` | bool | out |  |

### QueryGenericIsSleepOrReady

Query. `game.query.GenericIsSleepOrReady(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSleepOrReady` | bool | out |  |

### QueryGenericIsVisibleByOcclusionQuery

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Center` | vec3 | in |  |
| `Radius` | float | in |  |
| `Height` | float | in |  |
| `IsVisible` | bool | out |  |

### QueryGenericMakeOverwriteParam

Query. refused: it has member objects its constructor makes.

### QueryGenericMultiBool

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mode` | int | fixed |  |
| `MultiBool` | ?0x61108c | ? | `0` |
| `Bool` | bool | out |  |

### QueryGenericOutputS32

Query. `game.query.GenericOutputS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | int | fixed |  |
| `S32` | int | out |  |

### QueryGenericOutputString

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | string | fixed |  |
| `String` | string | out |  |

### QueryGenericSearchActorByNameWithInstanceName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in |  |
| `Actor` | ptr | out |  |

### QueryGenericStringIsEmpty

Query. `game.query.GenericStringIsEmpty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in |  |
| `Result` | bool | out |  |
