<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: AS

104 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteASApproachStickX

Execute. `game.execute.ASApproachStickX(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | in |  |
| `CurDir` | vec3 | in |  |
| `MaxRotateSpeedRps` | float | in |  |
| `MinRotateSpeedRps` | float | in |  |
| `ApproachCoef` | float | in |  |
| `RotateAccelerationCoef` | float | in |  |
| `MaxRotateAccelerationDpf` | float | in |  |

### ExecuteASPartialChangeToWholeBody

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMorph` | bool | fixed |  |
| `UsePartialName` | string | fixed |  |
| `OffPartialName` | string | fixed |  |

### ExecuteASPlay

Execute. `game.execute.ASPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `PlayRate` | float | fixed |  |
| `Partial` | string | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |
| `BusyUntilFinished` | bool | fixed |  |

### ExecuteASPlayByPlug

Execute. `game.execute.ASPlayByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `RestorePlayRateOnLeave` | bool | in | `0` |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `BusyUntilFinished` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |
| `ForceFadeInFrame` | float | in |  |

### ExecuteASPlayByPlugForEvent

Execute. `game.execute.ASPlayByPlugForEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `RestorePlayRateOnLeave` | bool | in | `0` |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `BusyUntilFinished` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |
| `ForceFadeInFrame` | float | in |  |

### ExecuteASPlayByPlugForEventWithControllerIndex

Execute. `game.execute.ASPlayByPlugForEventWithControllerIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `RestorePlayRateOnLeave` | bool | in | `0` |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `BusyUntilFinished` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |
| `ForceFadeInFrame` | float | in |  |
| `ControllerIndex` | int | in |  |

### ExecuteASPlayForSwarm

Execute. `game.execute.ASPlayForSwarm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `PlayRate` | float | fixed |  |
| `Partial` | string | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |
| `BusyUntilFinished` | bool | fixed |  |

### ExecuteASPlaySetASFrameEachFrameByPlug

Execute. `game.execute.ASPlaySetASFrameEachFrameByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `RestorePlayRateOnLeave` | bool | in | `0` |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `BusyUntilFinished` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |
| `ForceFadeInFrame` | float | in |  |
| `ASFrame` | float | in |  |

### ExecuteASPlaySetASFrameEachFrameByPlugForEvent

Execute. `game.execute.ASPlaySetASFrameEachFrameByPlugForEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `RestorePlayRateOnLeave` | bool | in | `0` |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `BusyUntilFinished` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |
| `ForceFadeInFrame` | float | in |  |
| `ASFrame` | float | in |  |

### ExecuteASSetAndSetFrame

Execute. `game.execute.ASSetAndSetFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `Partial` | string | in |  |
| `SetFrame` | float | in |  |

### ExecuteASSetAndSetRate

Execute. `game.execute.ASSetAndSetRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `String` | string | in | `0` |
| `Slot` | int | in | `0` |

### ExecuteASSetDirectionAngleToTarget

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExecuteOnce` | bool | fixed |  |
| `IsXZ` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteASSetStepRateScale

Execute. `game.execute.ASSetStepRateScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUndoOnLeave` | bool | fixed |  |
| `StepRateScale` | float | in |  |

### ExecuteASSyncPartialAnimation

Execute. `game.execute.ASSyncPartialAnimation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CopyFromPartial` | string | in |  |
| `CopyToPartial` | string | in |  |

### ExecuteASTryPlay

Execute. `game.execute.ASTryPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `Wait` |
| `PlayRate` | float | in |  |
| `Partial` | string | in |  |
| `BusyUntilFinished` | bool | in | `0` |
| `IsSuccess` | bool | out |  |

### ExecuteASTryPlayByPlug

Execute. `game.execute.ASTryPlayByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `Wait` |
| `PlayRate` | float | in |  |
| `Partial` | string | in |  |
| `BusyUntilFinished` | bool | in | `0` |
| `IsSuccess` | bool | out |  |
| `IsIgnoreSameCommand` | bool | in | `1` |
| `DefaultMorphFrame` | float | in |  |

### OneShotASApplyPrevCommandTagsFromCommandNode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASApplyPrevCommandTagsFromCommandNode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |
| `Partial` | string | in |  |

### OneShotASChangeDisableModelMorph

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASChangeDisableModelMorph(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotASChangePartial

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASChangePartial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `BoneIndex` | int | in | `0` |
| `PartialFlg` | bool | in | `1` |
| `IsRecursive` | bool | in | `1` |
| `IsEnablePartialMorph` | bool | in | `1` |

### OneShotASInvalidatePartial

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASInvalidatePartial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlotIdx` | int | in | `0` |
| `Morph` | bool | in | `0` |
| `DelayChange` | bool | in | `0` |

### OneShotASPlay

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `PlayRate` | float | fixed |  |
| `Partial` | string | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |

### OneShotASPlayASCommandOnlyPlug

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASPlayASCommandOnlyPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlayRate` | float | fixed |  |
| `Partial` | string | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |
| `ASCommand` | string | in |  |

### OneShotASPlayByPlug

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASPlayByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `PlayRate` | float | in |  |
| `Slot` | int | in | `0` |
| `IsIgnoreSameCommand` | bool | in | `1` |

### OneShotASPlayForSwarm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASPlayForSwarm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `PlayRate` | float | fixed |  |
| `Partial` | string | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |

### OneShotASPlayWithSkipUpdate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASPlayWithSkipUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Command` | string | in |  |
| `SkipUpdateUntilNextCommand` | bool | in | `0` |
| `SkipUpdateUntilNextCommandAfterFinish` | bool | in | `0` |

### OneShotASRemove

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASRemove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASSlotIndex` | int | in | `0` |
| `StepRate` | float | in |  |

### OneShotASResetPartial

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASResetPartial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `Morph` | bool | in | `0` |
| `DelayChange` | bool | in | `0` |

### OneShotASSetFrame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASSetFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASFrame` | float | in |  |
| `Partial` | string | in |  |
| `IsAllSlot` | bool | in | `0` |

### OneShotASSyncPartialAnimation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ASSyncPartialAnimation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CopyFromPartial` | string | in |  |
| `CopyToPartial` | string | in |  |

### QueryASCalcAnimeDrivenDeltaPosAndRot

Query; reads its owner (an actor: `"player"`). `game.query.ASCalcAnimeDrivenDeltaPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlotIdx` | int | in | `-1` |
| `PartialName` | string | in |  |
| `IsTransMeterPerSec` | bool | in | `1` |
| `DeltaPos` | vec3 | out |  |
| `DeltaRot` | vec3 | out |  |

### QueryASCheckEnableAndSearchPartialSlot

Query. `game.query.ASCheckEnableAndSearchPartialSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartialName` | string | in |  |
| `IsEnable` | bool | out |  |
| `Slot` | int | out |  |

### QueryASGetCurrentCommand

Query. `game.query.ASGetCurrentCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | fixed |  |
| `ASCommand` | string | out |  |

### QueryASGetCurrentFrame

Query. `game.query.ASGetCurrentFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `Frame` | float | out |  |
| `Ratio` | float | out |  |

### QueryASGetCurrentFrameCtrlFrame

Query. `game.query.ASGetCurrentFrameCtrlFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `Frame` | float | out |  |

### QueryASGetEndFrame

Query. `game.query.ASGetEndFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `CurrentFrame` | float | out |  |
| `EndFrame` | float | out |  |

### QueryASGetHoldEvent

Query; reads its owner (an actor: `"player"`). `game.query.ASGetHoldEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASHoldEvent` | int | fixed |  |
| `Slot` | int | fixed |  |
| `IsHold` | bool | out |  |
| `CurrentFrame` | float | out |  |
| `EndFrame` | float | out |  |
| `FirstFrame` | bool | out |  |

### QueryASGetHoldEventAcceptInput

Query. `game.query.ASGetHoldEventAcceptInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventAnmGroup

Query. `game.query.ASGetHoldEventAnmGroup(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventAnmSeqCancel

Query. `game.query.ASGetHoldEventAnmSeqCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventAtCollision

Query. `game.query.ASGetHoldEventAtCollision(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `AttackDirection` | int | out |  |
| `AttackType` | int | out |  |

### QueryASGetHoldEventBurstPeriod

Query. `game.query.ASGetHoldEventBurstPeriod(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventChanceAttackAfter

Query. `game.query.ASGetHoldEventChanceAttackAfter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventDodge

Query. `game.query.ASGetHoldEventDodge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventEffectOn

Query. `game.query.ASGetHoldEventEffectOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventFailedCancel

Query. `game.query.ASGetHoldEventFailedCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventFixedMoveDirection

Query. `game.query.ASGetHoldEventFixedMoveDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventFloorContact

Query. `game.query.ASGetHoldEventFloorContact(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Bone` | string | out |  |
| `Velocity` | vec3 | out |  |
| `GroundType` | string | out |  |

### QueryASGetHoldEventGuard

Query. `game.query.ASGetHoldEventGuard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `GuardDirection` | int | out |  |
| `IsNotGuardSlow` | bool | out |  |

### QueryASGetHoldEventIK

Query. `game.query.ASGetHoldEventIK(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventJumpCancel

Query. `game.query.ASGetHoldEventJumpCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventJustGuard

Query. `game.query.ASGetHoldEventJustGuard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `GuardDirection` | int | out |  |

### QueryASGetHoldEventKeepBoneControlAngle

Query. `game.query.ASGetHoldEventKeepBoneControlAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `LookingController` | string | out |  |

### QueryASGetHoldEventLie

Query. `game.query.ASGetHoldEventLie(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventLimitLookIK

Query. `game.query.ASGetHoldEventLimitLookIK(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Value` | int | out |  |
| `LookingController` | string | out |  |

### QueryASGetHoldEventNoChangeAS

Query. `game.query.ASGetHoldEventNoChangeAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventNoChangeFaceAS

Query. `game.query.ASGetHoldEventNoChangeFaceAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventNoCurveInputAS

Query. `game.query.ASGetHoldEventNoCurveInputAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventOffTgSensorFilter

Query. `game.query.ASGetHoldEventOffTgSensorFilter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventOverrideReaction

Query. `game.query.ASGetHoldEventOverrideReaction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Key` | int | out |  |

### QueryASGetHoldEventPreAttack

Query. `game.query.ASGetHoldEventPreAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventRagdoll

Query. `game.query.ASGetHoldEventRagdoll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventReleaseWeapon

Query. `game.query.ASGetHoldEventReleaseWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventRemainFrame

Query. `game.query.ASGetHoldEventRemainFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Partial` | string | in |  |
| `ASHoldEvent` | int | in |  |
| `RemainFrame` | float | out |  |

### QueryASGetHoldEventRemovePartial

Query. `game.query.ASGetHoldEventRemovePartial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventRotate

Query. `game.query.ASGetHoldEventRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Bone` | string | out |  |

### QueryASGetHoldEventRumbleControllerHold

Query. `game.query.ASGetHoldEventRumbleControllerHold(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Value` | string | out |  |

### QueryASGetHoldEventShowing

Query. `game.query.ASGetHoldEventShowing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventSlip

Query. `game.query.ASGetHoldEventSlip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventSpecialBoneControl

Query. `game.query.ASGetHoldEventSpecialBoneControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventSwordCancel

Query. `game.query.ASGetHoldEventSwordCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |

### QueryASGetHoldEventSync

Query. `game.query.ASGetHoldEventSync(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Value` | int | out |  |

### QueryASGetHoldEventTrans

Query. `game.query.ASGetHoldEventTrans(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveHoldEvent` | bool | out |  |
| `IsPulseHoldEvent` | bool | out |  |
| `Value` | float | out |  |

### QueryASGetTriggerEvent

Query. `game.query.ASGetTriggerEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASTriggerEvent` | int | fixed |  |
| `Slot` | int | fixed |  |
| `IsTriggered` | bool | out |  |

### QueryASGetTriggerEventActivateWeaponAbility

Query. `game.query.ASGetTriggerEventActivateWeaponAbility(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventApproachStart

Query. `game.query.ASGetTriggerEventApproachStart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventAttackCharge

Query. `game.query.ASGetTriggerEventAttackCharge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventBreak

Query. `game.query.ASGetTriggerEventBreak(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventChangeSignal

Query. `game.query.ASGetTriggerEventChangeSignal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventDecideAttackPos

Query. `game.query.ASGetTriggerEventDecideAttackPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventEmitEffect

Query. `game.query.ASGetTriggerEventEmitEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventFace

Query. `game.query.ASGetTriggerEventFace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventFadeStart

Query. `game.query.ASGetTriggerEventFadeStart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventFireExtinguish

Query. `game.query.ASGetTriggerEventFireExtinguish(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventFlap

Query. `game.query.ASGetTriggerEventFlap(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Bone` | string | out |  |
| `Direction` | int | out |  |
| `Velocity` | float | out |  |

### QueryASGetTriggerEventJump

Query. `game.query.ASGetTriggerEventJump(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Value` | float | out |  |

### QueryASGetTriggerEventNpcRitoLanding

Query. `game.query.ASGetTriggerEventNpcRitoLanding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventObjGrab

Query. `game.query.ASGetTriggerEventObjGrab(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventObjPut

Query. `game.query.ASGetTriggerEventObjPut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventObjThrow

Query. `game.query.ASGetTriggerEventObjThrow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventParameterChange

Query. `game.query.ASGetTriggerEventParameterChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventResetBoneControl

Query. `game.query.ASGetTriggerEventResetBoneControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventRumbleControllerTrigger

Query. `game.query.ASGetTriggerEventRumbleControllerTrigger(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Value` | string | out |  |

### QueryASGetTriggerEventShow

Query. `game.query.ASGetTriggerEventShow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |

### QueryASGetTriggerEventVoice

Query. `game.query.ASGetTriggerEventVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Value` | string | out |  |

### QueryASGetTriggerEventWeaponDrawn

Query. `game.query.ASGetTriggerEventWeaponDrawn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Value` | int | out |  |

### QueryASGetTriggerEventWeaponHold

Query. `game.query.ASGetTriggerEventWeaponHold(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchForPartialSlotNumOnEnter` | bool | fixed |  |
| `Partial` | string | in |  |
| `IsActiveTriggerEvent` | bool | out |  |
| `Value` | int | out |  |

### QueryASHasCommand

Query. `game.query.ASHasCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `ASCommand` | string | in | `LocalDBからCommand名をリストアップ（全ての）` |

### QueryASHasComponent

Query. `game.query.ASHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryASHasTrigEvent

Query. `game.query.ASHasTrigEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASTriggerEvent` | int | in |  |
| `Bool` | bool | out |  |

### QueryASIsChangeCommand

Query. `game.query.ASIsChangeCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `IsChangeCommand` | bool | out |  |

### QueryASIsCurrentCommandFinished

Query; reads its owner (an actor: `"player"`). `game.query.ASIsCurrentCommandFinished(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Partial` | string | fixed |  |
| `Loop` | bool | fixed |  |
| `IsFinished` | bool | out |  |

### QueryASIsLoopFrame

Query. `game.query.ASIsLoopFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | int | in | `0` |
| `IsLoopFrame` | bool | out |  |

### QueryASIsPlayingSame

Query; reads its owner (an actor: `"player"`). `game.query.ASIsPlayingSame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | in |  |
| `Slot` | int | in | `0` |
| `IsPlayingSame` | bool | out |  |

### QueryASSearchPartialSlot

Query; reads its owner (an actor: `"player"`). `game.query.ASSearchPartialSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Partial` | string | in |  |
| `Slot` | int | out |  |
