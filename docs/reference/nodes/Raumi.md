<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Raumi

48 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteRaumiGolemBeamNoiseCheck

Execute. `game.execute.RaumiGolemBeamNoiseCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoiseMinAngle` | float | in |  |
| `NoiseMinLength` | float | in |  |
| `NoiseMinTime` | float | in |  |
| `NoiseAddLevel` | int | in | `5` |
| `NoiseSubLevel` | int | in | `1` |
| `NoiseMaxLevel` | float | in |  |
| `NoiseRateDecreFrame` | float | in |  |
| `IsNoisy` | bool | out |  |
| `NoiseLevel` | float | out |  |
| `NoiseTime` | float | out |  |
| `NoiseRate` | float | out |  |

### ExecuteRaumiGolemCommonCalcAfterScraBuild

Execute. `game.execute.RaumiGolemCommonCalcAfterScraBuild(params?, owner?)`.

### ExecuteRaumiGolemGuardSpStepRate

Execute. `game.execute.RaumiGolemGuardSpStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | int | in | `2` |

### ExecuteRaumiGolemLockOnMove

Execute. `game.execute.RaumiGolemLockOnMove(params?, owner?)`.

### ExecuteRaumiGolemRocketJump

Execute. `game.execute.RaumiGolemRocketJump(params?, owner?)`.

### ExecuteRaumiGolemSendCancelPlayerInterferenceMessageToOwner

Execute. `game.execute.RaumiGolemSendCancelPlayerInterferenceMessageToOwner(params?, owner?)`.

### ExecuteRaumiGolemSetFrameStateFlag

Execute. `game.execute.RaumiGolemSetFrameStateFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `FrameState` | int | in |  |

### ExecuteRaumiGolemSetIsPreparingScraBuild

Execute. `game.execute.RaumiGolemSetIsPreparingScraBuild(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteRaumiGolemShowParts

Execute. `game.execute.RaumiGolemShowParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Partial` | string | in |  |
| `IsNotExecutedAS` | bool | out |  |

### ExecuteRaumiGolemSlide

Execute. refused: it has member objects its constructor makes.

### ExecuteRaumiGolemWingMove

Execute. `game.execute.RaumiGolemWingMove(params?, owner?)`.

### OneShotRaumiGolemClearStickInputDelay

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemClearStickInputDelay(params?, owner?)`.

### OneShotRaumiGolemHeadPartsUpdateHomePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemHeadPartsUpdateHomePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckHeight` | float | in |  |
| `OffsetY` | float | in |  |

### OneShotRaumiGolemSetAttachPartsType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetAttachPartsType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `AttachType` | int | in |  |

### OneShotRaumiGolemSetEnableJump

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetEnableJump(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `JumpHeight` | float | in |  |

### OneShotRaumiGolemSetHeadLightState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetHeadLightState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HeadLightState` | int | in |  |
| `IsImmediate` | bool | in | `0` |

### OneShotRaumiGolemSetIsScraBuildMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetIsScraBuildMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotRaumiGolemSetPartsAttachState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetPartsAttachState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartType` | int | in |  |
| `PartsAttachState` | int | in |  |

### OneShotRaumiGolemSetPartsStateFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetPartsStateFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `PartsType` | int | in |  |
| `PartsStateFlag` | int | in |  |

### OneShotRaumiGolemSetStateFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetStateFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `StateFlag` | int | in |  |

### OneShotRaumiGolemSetThirdEyeLightState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetThirdEyeLightState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThirdEyeLightState` | int | in |  |
| `IsImmediate` | bool | in | `0` |

### OneShotRaumiGolemSetThirdEyeState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetThirdEyeState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThirdEyeState` | int | in |  |
| `IsImmediate` | bool | in | `0` |

### OneShotRaumiGolemSetWaitingAttach

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemSetWaitingAttach(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `PartsType` | int | in |  |

### OneShotRaumiGolemStartAlertWait

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RaumiGolemStartAlertWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceEnd` | bool | in | `0` |
| `ExternalFrame` | float | in |  |

### QueryRaumiForbidLookIKNormal

Query. `game.query.RaumiForbidLookIKNormal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForbid` | bool | out |  |

### QueryRaumiGolemGetActiveAttachParts

Query. `game.query.RaumiGolemGetActiveAttachParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |
| `PartsType` | int | out |  |

### QueryRaumiGolemGetAttachPartsType

Query. `game.query.RaumiGolemGetAttachPartsType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `AttachPartsType` | int | out |  |

### QueryRaumiGolemGetFrameState

Query. `game.query.RaumiGolemGetFrameState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FrameState` | int | in |  |
| `Bool` | bool | out |  |

### QueryRaumiGolemGetGuardParam

Query; reads its owner (an actor: `"player"`). `game.query.RaumiGolemGetGuardParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTriggeredGuardBreak` | bool | out |  |
| `IsEnableGuard` | bool | out |  |

### QueryRaumiGolemGetLockOnPosFromRider

Query. `game.query.RaumiGolemGetLockOnPosFromRider(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |
| `LockOnPos` | vec3 | out |  |

### QueryRaumiGolemGetLockOnTargetInfo

Query. `game.query.RaumiGolemGetLockOnTargetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableLockOn` | bool | out |  |
| `LockOnTargetDiffAngleFront` | float | out |  |
| `PrevLockOnTargetDiffAngleFront` | float | out |  |

### QueryRaumiGolemGetLookPosFromRiderAttention

Query. `game.query.RaumiGolemGetLookPosFromRiderAttention(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAttack` | bool | in | `0` |
| `Bool` | bool | out |  |
| `Vector` | vec3 | out |  |

### QueryRaumiGolemGetPartsLifeInfo

Query. `game.query.RaumiGolemGetPartsLifeInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartType` | int | in |  |
| `IsWaitingDeath` | bool | out |  |

### QueryRaumiGolemGetPartsOnData

Query. `game.query.RaumiGolemGetPartsOnData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `IsHold` | bool | out |  |

### QueryRaumiGolemGetPartsStateFlag

Query. `game.query.RaumiGolemGetPartsStateFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `PartsStateFlag` | int | in |  |
| `Bool` | bool | out |  |

### QueryRaumiGolemGetRidableInput

Query. `game.query.RaumiGolemGetRidableInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputFront` | float | out |  |
| `InputSide` | float | out |  |
| `InputMagnify` | float | out |  |
| `IsTurn` | bool | out |  |
| `IsTriggerLeftArm` | bool | out |  |
| `IsTriggerRightArm` | bool | out |  |
| `IsTriggerBack` | bool | out |  |
| `IsUsingBow` | bool | out |  |
| `IsGuard` | bool | out |  |
| `DegDiffDirAndLeftStick` | float | out |  |
| `InputMagnifyRaw` | float | out |  |
| `IsHoldWaitOnRidable` | bool | out |  |
| `IsEquippingBow` | bool | out |  |
| `IsTriggerDoAction` | bool | out |  |

### QueryRaumiGolemGetShowPartsInfo

Query. `game.query.RaumiGolemGetShowPartsInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShowType` | int | out |  |
| `IsShowing` | bool | out |  |

### QueryRaumiGolemGetStateFlag

Query; reads its owner (an actor: `"player"`). `game.query.RaumiGolemGetStateFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StateFlag` | int | in |  |
| `Bool` | bool | out |  |

### QueryRaumiGolemGetStateInfo

Query. `game.query.RaumiGolemGetStateInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FallType` | int | out |  |
| `IsTriggerLand` | bool | out |  |

### QueryRaumiGolemHeadPartsOverwriteBeamPos

Query. `game.query.RaumiGolemHeadPartsOverwriteBeamPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOverwritePos` | bool | out |  |
| `OverwritePos` | vec3 | out |  |

### QueryRaumiGolemHeadPartsSensorHit

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorName` | string | in | `Obj_Zonau_GolemPrats_HeadBase_A_01` |
| `IsHit` | bool | out |  |
| `TargetMatrix` | ptr | out |  |
| `TargetActor` | ptr | out |  |

### QueryRaumiGolemInputForAS

Query. `game.query.RaumiGolemInputForAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StickInputX` | float | out |  |
| `StickInputY` | float | out |  |
| `RotateDeg` | float | out |  |

### QueryRaumiGolemIsActiveSpecialParts

Query. `game.query.RaumiGolemIsActiveSpecialParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `Bool` | bool | out |  |

### QueryRaumiGolemIsEnableCheckAttachedIfOwnendOther

Query. `game.query.RaumiGolemIsEnableCheckAttachedIfOwnendOther(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryRaumiGolemIsGachaInput

Query. `game.query.RaumiGolemIsGachaInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInput` | bool | out |  |

### QueryRaumiGolemIsPreparingScraBuildAnyParts

Query. `game.query.RaumiGolemIsPreparingScraBuildAnyParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryRaumiGolemIsScraBuildMode

Query. `game.query.RaumiGolemIsScraBuildMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableWaitingAttach` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryRaumiGolemPartsIsAttached

Query; reads its owner (an actor: `"player"`). `game.query.RaumiGolemPartsIsAttached(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `IsEnableAsEventFadeOut` | bool | in | `0` |
| `Bool` | bool | out |  |
| `IsActive` | bool | out |  |
