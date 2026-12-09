<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Quadruped

54 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteQuadrupedAttackBehavior

Execute. `game.execute.QuadrupedAttackBehavior(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRemovedAllAtkCollision` | bool | in | `1` |
| `ChargeAttackOffsetY` | float | in |  |
| `IsRequestThrowOff` | bool | in | `0` |

### ExecuteQuadrupedDisableGearControlTemp

Execute. `game.execute.QuadrupedDisableGearControlTemp(params?, owner?)`.

### ExecuteQuadrupedEnableGearControlTemp

Execute. `game.execute.QuadrupedEnableGearControlTemp(params?, owner?)`.

### ExecuteQuadrupedManeGrabbedUpdate

Execute. refused: it has member objects its constructor makes.

### ExecuteQuadrupedMoveToStraight

Execute; reads its owner (an actor: `"player"`). `game.execute.QuadrupedMoveToStraight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Run` |
| `Variation` | string | in |  |
| `UseGearType` | int | in |  |
| `MinUseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `MaxUseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `MinGearAtAutoGearDown` | [Gear](../enums.md#gear) | in | `Gear1` |
| `GoalDistanceTolerance` | float | in |  |
| `CanUseRiderGearInput` | bool | in | `0` |
| `HasToDecelerateNearGoal` | bool | in | `0` |
| `Destination` | vec3 | in |  |
| `IsAutoGearDownEnabled` | bool | in | `0` |
| `RotAnglePerFrame` | float | in |  |

### ExecuteQuadrupedMoveToTarget

Execute. `game.execute.QuadrupedMoveToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWaitAsyncQuery` | bool | fixed |  |
| `MovementActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Run` |
| `IsRequestPath` | bool | in | `0` |
| `MinUseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `MaxUseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `UseGearType` | int | in |  |
| `MinGearAtAutoGearDown` | [Gear](../enums.md#gear) | in | `Gear1` |
| `GoalDistanceTolerance` | float | in |  |
| `CanUseRiderGearInput` | bool | in | `0` |
| `IsAutoGearDownEnabled` | bool | in | `0` |
| `HasToDecelerateNearGoal` | bool | in | `0` |
| `WaitUntilPathSucceed` | bool | in | `0` |
| `Destination` | vec3 | in |  |
| `IsKeepGearLimit` | bool | in | `0` |
| `ExecuteActionVerb` | int | out |  |
| `UseGear` | int | out |  |

### ExecuteQuadrupedRequestControllerRumbleByASEvent

Execute. `game.execute.QuadrupedRequestControllerRumbleByASEvent(params?, owner?)`.

### ExecuteQuadrupedRequestEvent

Execute. `game.execute.QuadrupedRequestEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventType` | int | in |  |
| `WaitingResult` | [Result](../enums.md#result) | in | `Busy` |

### ExecuteQuadrupedRequestEventIfNotPlaying

Execute. `game.execute.QuadrupedRequestEventIfNotPlaying(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventType` | int | in |  |

### ExecuteQuadrupedRequestGear

Execute. `game.execute.QuadrupedRequestGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |

### ExecuteQuadrupedRequestUpdateBrain

Execute. `game.execute.QuadrupedRequestUpdateBrain(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### ExecuteQuadrupedSetASInputControllerArgWithPath

Execute. `game.execute.QuadrupedSetASInputControllerArgWithPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | in |  |
| `UseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableGearDown` | bool | in | `0` |
| `MinGearAtGearDown` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableStopAndTurnMode` | bool | in | `0` |

### ExecuteQuadrupedSetCurveRate

Execute. `game.execute.QuadrupedSetCurveRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurveRate` | float | in |  |

### ExecuteQuadrupedSetPlayRate

Execute. `game.execute.QuadrupedSetPlayRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUndoOnLeave` | bool | fixed |  |
| `PlayRate` | float | in |  |

### ExecuteQuadrupedUpdateASInputWithManualDir

Execute. `game.execute.QuadrupedUpdateASInputWithManualDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | in |  |
| `UseGear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `MinGearAtGearDown` | [Gear](../enums.md#gear) | in | `Gear0` |
| `IsEnableStopAndTurnMode` | bool | in | `0` |
| `DesiredDir` | vec3 | in |  |

### ExecuteQuadrupedUpdateASInputWithPath

Execute. `game.execute.QuadrupedUpdateASInputWithPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | in |  |
| `UseGear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `MinGearAtGearDown` | [Gear](../enums.md#gear) | in | `Gear0` |
| `IsEnableStopAndTurnMode` | bool | in | `0` |

### ExecuteQuadrupedUpdateForSlip

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlipAngleDegGear0` | float | fixed |  |
| `SlipAngleDegGear1` | float | fixed |  |
| `SlipAngleDegGear2` | float | fixed |  |
| `SlipAngleDegGear3` | float | fixed |  |
| `SlipAngleDegGear4` | float | fixed |  |
| `MaxSlipAngleDeg` | float | fixed |  |
| `SlipVelocityMax` | float | fixed |  |
| `SlipVelocityAddScale` | float | fixed |  |
| `SlipSpeedAttn` | float | fixed |  |
| `LimitGear1Frames` | float | fixed |  |

### ExecuteQuadrupedUpdateNavMeshParamOnEscape

Execute. `game.execute.QuadrupedUpdateNavMeshParamOnEscape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RadiusScale` | float | fixed |  |
| `LocalSteeringScale` | float | fixed |  |
| `IsEnableOffset` | bool | fixed |  |

### ExecuteQuadrupedUpdateRunAction

Execute; reads its owner (an actor: `"player"`). `game.execute.QuadrupedUpdateRunAction(params?, owner?)`.

### ExecuteQuadrupedUpdateWait

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | fixed |  |
| `SmoothStopFrames` | float | fixed |  |
| `SmoothStopFramesGear3` | float | fixed |  |
| `MinFramesGear1` | float | fixed |  |
| `IsCourbetteEnabled` | bool | fixed |  |
| `IsLight` | bool | fixed |  |
| `UseLocalSteering` | bool | in | `1` |

### OneShotQuadrupedChangeInvincible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedChangeInvincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInvincible` | bool | in | `1` |

### OneShotQuadrupedChangePartialSplitNeck

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedChangePartialSplitNeck(params?, owner?)`.

### OneShotQuadrupedChangePartialToWholeBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedChangePartialToWholeBody(params?, owner?)`.

### OneShotQuadrupedChangeWaitASCommand

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedChangeWaitASCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |

### OneShotQuadrupedOverwriteCurrentGear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedOverwriteCurrentGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |

### OneShotQuadrupedOverwriteCurrentGearAndGearType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedOverwriteCurrentGearAndGearType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `GearType` | int | in |  |

### OneShotQuadrupedRequestEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedRequestEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventType` | int | in |  |

### OneShotQuadrupedRequestGear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedRequestGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |

### OneShotQuadrupedResetCanRodeo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedResetCanRodeo(params?, owner?)`.

### OneShotQuadrupedResetCurveRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedResetCurveRate(params?, owner?)`.

### OneShotQuadrupedResetEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedResetEvent(params?, owner?)`.

### OneShotQuadrupedSetEnableCalcCurveRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedSetEnableCalcCurveRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotQuadrupedSetEnableGearControl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.QuadrupedSetEnableGearControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### QueryQuadrupedAddGear

Query. `game.query.QuadrupedAddGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SrcGear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `Addition` | int | in | `0` |
| `ResultGear` | int | out |  |

### QueryQuadrupedCalcCurveRateForStop

Query. `game.query.QuadrupedCalcCurveRateForStop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurveRate` | float | out |  |

### QueryQuadrupedCalcFollowTargetPos

Query; reads its owner (an actor: `"player"`). `game.query.QuadrupedCalcFollowTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SideOffset` | float | fixed |  |
| `ForwardOffset` | float | fixed |  |
| `IsTargetPosEqualToLeaderPos` | bool | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `SelfPositionOffsetLocal` | vec3 | in |  |
| `VelocityOffsetSec` | float | in |  |
| `UseTargetPos` | vec3 | out |  |
| `UseTargetDistance` | float | out |  |
| `TargetSpeed` | float | out |  |

### QueryQuadrupedCalcMinRadius

Query. `game.query.QuadrupedCalcMinRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Multiplier` | float | fixed |  |
| `IsGetCurrent` | bool | in | `0` |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `MinRadius` | float | out |  |

### QueryQuadrupedGetCurrentEvent

Query. `game.query.QuadrupedGetCurrentEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlaying` | bool | out |  |
| `CurrentEvent` | int | out |  |

### QueryQuadrupedGetCurrentGear

Query. `game.query.QuadrupedGetCurrentGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentGear` | int | out |  |
| `CurrentGearType` | int | out |  |

### QueryQuadrupedGetCurrentRunnableGearMax

Query. `game.query.QuadrupedGetCurrentRunnableGearMax(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GearType` | int | in |  |
| `Gear` | int | out |  |

### QueryQuadrupedGetCurveRate

Query. `game.query.QuadrupedGetCurveRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurveRate` | float | out |  |

### QueryQuadrupedGetDisiredVelocityLengthFromGear

Query. `game.query.QuadrupedGetDisiredVelocityLengthFromGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `DesiredVelocityLength` | float | out |  |

### QueryQuadrupedGetFramesStuck

Query. `game.query.QuadrupedGetFramesStuck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FramesStuck` | float | out |  |

### QueryQuadrupedGetGearAngularSpeedPerSec

Query. `game.query.QuadrupedGetGearAngularSpeedPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGetCurrent` | bool | in | `1` |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `AngularSpeed` | float | out |  |

### QueryQuadrupedGetGearFromF32

Query. `game.query.QuadrupedGetGearFromF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `Gear` | int | out |  |

### QueryQuadrupedGetGearLinearSpeedPerSec

Query. `game.query.QuadrupedGetGearLinearSpeedPerSec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGetCurrent` | bool | in | `1` |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `LinearSpeed` | float | out |  |

### QueryQuadrupedGetMaxChargeNum

Query. `game.query.QuadrupedGetMaxChargeNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxChargeNum` | int | out |  |

### QueryQuadrupedGetRandomGear

Query. `game.query.QuadrupedGetRandomGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinGear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `MaxGear` | [Gear](../enums.md#gear) | in | `Gear4` |
| `Gear` | int | out |  |

### QueryQuadrupedGetSwitchableGear

Query. `game.query.QuadrupedGetSwitchableGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClamp` | bool | fixed |  |
| `SrcGear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `SwitchableGear` | int | out |  |

### QueryQuadrupedHasToBeCalmedDown

Query. `game.query.QuadrupedHasToBeCalmedDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasToBeCalmedDown` | bool | out |  |

### QueryQuadrupedIsCurrentEvent

Query. `game.query.QuadrupedIsCurrentEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Event` | int | in |  |
| `Bool` | bool | out |  |

### QueryQuadrupedIsEnableSlipCause

Query. `game.query.QuadrupedIsEnableSlipCause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlipCause` | int | in |  |
| `Bool` | bool | out |  |

### QueryQuadrupedIsInAutoStopAndTurn

Query. `game.query.QuadrupedIsInAutoStopAndTurn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryQuadrupedIsSlipping

Query. `game.query.QuadrupedIsSlipping(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSlipping` | bool | out |  |
