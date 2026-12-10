<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Zonau

63 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteZonauAlarm

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAlarming` | bool | in | `0` |
| `AlarmRotSpeedRadsPerSec` | float | in |  |
| `ActiveRotSpeedRadsPerSec` | float | in |  |
| `AlarmingFrames` | float | in |  |
| `AlarmLength` | float | in |  |

### ExecuteZonauBlockMasterBlockAnim

Execute. `game.execute.ZonauBlockMasterBlockAnim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `RequestState` | int | fixed |  |
| `IsPartialMaterial` | bool | fixed |  |
| `IsIgnoreSameCommand` | bool | fixed |  |
| `ForceEvenNotRelated` | bool | fixed |  |
| `OnlyCore` | bool | fixed |  |

### ExecuteZonauBlockMasterCalcBlock

Execute. `game.execute.ZonauBlockMasterCalcBlock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCore` | bool | fixed |  |

### ExecuteZonauBlockMasterChangeTreasureShape

Execute. `game.execute.ZonauBlockMasterChangeTreasureShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBinded` | bool | in | `0` |

### ExecuteZonauBlockMasterFixOrInterpolateMove

Execute. `game.execute.ZonauBlockMasterFixOrInterpolateMove(params?, owner?)`.

### ExecuteZonauBlockMasterGetCubeDamageAnimAngularAccelerationDpf

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularAccelerationDpf` | float | out |  |

### ExecuteZonauBlockMasterHandLookIK

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRightOrLeft` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `EnableLookIKPause` | bool | in | `0` |
| `TargetHeightRatio` | float | out |  |

### ExecuteZonauBlockMasterHoldForceNoHitAt

Execute. `game.execute.ZonauBlockMasterHoldForceNoHitAt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyName` | string | in |  |

### ExecuteZonauBlockMasterHoldOnFlagIsFootAtk

Execute. `game.execute.ZonauBlockMasterHoldOnFlagIsFootAtk(params?, owner?)`.

### ExecuteZonauBlockMasterOnBrainFirst

Execute. `game.execute.ZonauBlockMasterOnBrainFirst(params?, owner?)`.

### ExecuteZonauBlockMasterOnBrainLast

Execute. `game.execute.ZonauBlockMasterOnBrainLast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MainState` | int | in |  |

### ExecuteZonauBlockMasterTreasureCalc

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BindOffset` | vec3 | in |  |
| `IsBinding` | bool | out |  |

### ExecuteZonauBlockMasterUFORegenerateShootBlock

Execute. `game.execute.ZonauBlockMasterUFORegenerateShootBlock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAllSide` | bool | fixed |  |
| `UFOShotType` | int | in |  |

### ExecuteZonauBlockMasterUpdateOverwriteTimer

Execute. `game.execute.ZonauBlockMasterUpdateOverwriteTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChanceTimeType` | int | fixed |  |
| `InitWaitTime` | float | in |  |

### ExecuteZonauBlockMasterWaitShootBlockReverse

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UFOShotType` | int | in |  |

### ExecuteZonauGolemAttach

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `Bool` | bool | out |  |

### ExecuteZonauGolemAttachPriorityCalculator

Execute. `game.execute.ZonauGolemAttachPriorityCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrawScore` | bool | fixed |  |
| `IsValidTarget` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `TargetZonauGolemWeaponType` | [ZonauGolemWeaponType](../enums.md#zonaugolemweapontype) | in | `None` |
| `CurrentZonauGolemWeaponType` | [ZonauGolemWeaponType](../enums.md#zonaugolemweapontype) | in | `None` |

### OneShotZonauBlockMasterBeginRegisterRbToSweepOut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterBeginRegisterRbToSweepOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in |  |
| `IsRelease` | bool | in | `0` |
| `AxisIndex` | int | in | `0` |

### OneShotZonauBlockMasterChangeAIFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterChangeAIFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlagBit` | int | in |  |
| `Enable` | bool | in | `0` |

### OneShotZonauBlockMasterChangeModelVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterChangeModelVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Visible` | bool | in | `0` |

### OneShotZonauBlockMasterDeathProcedure

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterDeathProcedure(params?, owner?)`.

### OneShotZonauBlockMasterDropCoreBlock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterDropCoreBlock(params?, owner?)`.

### OneShotZonauBlockMasterEmitEffectTransformComplete

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterEmitEffectTransformComplete(params?, owner?)`.

### OneShotZonauBlockMasterFallShootRemainingBlocks

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterFallShootRemainingBlocks(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShotType` | int | in |  |

### OneShotZonauBlockMasterMultiShotBlock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterMultiShotBlock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `AttackTurn` | int | in | `0` |

### OneShotZonauBlockMasterPrepareShootBlocks

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterPrepareShootBlocks(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShotType` | int | in |  |

### OneShotZonauBlockMasterRequestDeathAllBlocks

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterRequestDeathAllBlocks(params?, owner?)`.

### OneShotZonauBlockMasterSetBoundSuppressorTime

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterSetBoundSuppressorTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoundSuppressorTime` | float | in |  |

### OneShotZonauBlockMasterSetInvalidNormalDamageInterruptTimer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterSetInvalidNormalDamageInterruptTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OptTime` | float | in |  |

### OneShotZonauBlockMasterShootBlock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterShootBlock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ShootIndex` | int | in | `-1` |

### OneShotZonauBlockMasterSideShotBlocks

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauBlockMasterSideShotBlocks(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `UFOShotType` | int | in |  |
| `IsShootToOutside` | bool | in | `0` |
| `SideShotHeightRatio` | float | in |  |

### OneShotZonauCommonChangeZonauLaserType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauCommonChangeZonauLaserType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableLaserEffect` | bool | in | `0` |

### OneShotZonauContainerChangeCenterOfMass

OneShot; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

### OneShotZonauContainerChangeShape

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauContainerChangeShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeName` | string | in |  |
| `OffsetBone` | string | in |  |

### OneShotZonauGolemChangeForm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauGolemChangeForm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Form` | [ZonauGolemForm](../enums.md#zonaugolemform) | in | `SleepMode` |

### OneshotZonauRobotChangeForceNoHitTgHead

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauRobotChangeForceNoHitTgHead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | in | `0` |

### OneshotZonauRobotChangeForceNoHitTgHorn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauRobotChangeForceNoHitTgHorn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | in | `0` |

### QueryZonauBlockMasterAIFlag

Query. `game.query.ZonauBlockMasterAIFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlagBit` | int | in |  |
| `IsOn` | bool | out |  |

### QueryZonauBlockMasterCalcShotBaseHeightInCamera

Query. `game.query.ZonauBlockMasterCalcShotBaseHeightInCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `CameraLookVec` | vec3 | in |  |
| `DirectionType` | int | in | `0` |
| `BaseHeightOfs` | float | out |  |

### QueryZonauBlockMasterChooseNextTransformType

Query. `game.query.ZonauBlockMasterChooseNextTransformType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForbitTransformType` | int | in |  |
| `ChoosedTransformType` | int | out |  |

### QueryZonauBlockMasterGetCorePos

Query. `game.query.ZonauBlockMasterGetCorePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CorePos` | vec3 | out |  |

### QueryZonauBlockMasterGetCurrentParamUFOHeight

Query. `game.query.ZonauBlockMasterGetCurrentParamUFOHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamUFOHeight` | float | out |  |

### QueryZonauBlockMasterGetCurve

Query. `game.query.ZonauBlockMasterGetCurve(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurveType` | int | in |  |
| `Ratio` | float | in |  |
| `CurveValue` | float | out |  |

### QueryZonauBlockMasterGetGravityRatio

Query. `game.query.ZonauBlockMasterGetGravityRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GravityRatio` | float | out |  |

### QueryZonauBlockMasterGetHoverMoveOfs

Query. `game.query.ZonauBlockMasterGetHoverMoveOfs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | in |  |
| `Ofs` | vec3 | out |  |

### QueryZonauBlockMasterGetMatterRigidBodyEntityCube

Query. `game.query.ZonauBlockMasterGetMatterRigidBodyEntityCube(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | out |  |

### QueryZonauBlockMasterGetMatterRigidBodyEntityDefault

Query. `game.query.ZonauBlockMasterGetMatterRigidBodyEntityDefault(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | out |  |

### QueryZonauBlockMasterGetMatterRigidBodyEntityGiant

Query. `game.query.ZonauBlockMasterGetMatterRigidBodyEntityGiant(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | out |  |

### QueryZonauBlockMasterGetMatterRigidBodyEntityUFO

Query. `game.query.ZonauBlockMasterGetMatterRigidBodyEntityUFO(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | out |  |

### QueryZonauBlockMasterInterruptActionVerbConvertFilter

Query. `game.query.ZonauBlockMasterInterruptActionVerbConvertFilter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputActionVerb` | [ActionVerb](../enums.md#actionverb) | in |  |
| `OutputActionVerb` | int | out |  |

### QueryZonauBlockMasterIsClimedByTarget

Query. `game.query.ZonauBlockMasterIsClimedByTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClimed` | bool | out |  |

### QueryZonauBlockMasterIsDonePrepareAllBlocksInTrasform

Query. `game.query.ZonauBlockMasterIsDonePrepareAllBlocksInTrasform(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAllDone` | bool | out |  |

### QueryZonauBlockMasterIsEnableUFOHighMode

Query. `game.query.ZonauBlockMasterIsEnableUFOHighMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### QueryZonauBlockMasterIsExistCore

Query. `game.query.ZonauBlockMasterIsExistCore(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### QueryZonauBlockMasterIsFlagOn

Query. `game.query.ZonauBlockMasterIsFlagOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FlagBit` | int | in |  |
| `IsFlagOn` | bool | out |  |

### QueryZonauBlockMasterIsHitAttack

Query. `game.query.ZonauBlockMasterIsHitAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsHit` | bool | out |  |

### QueryZonauBlockMasterIsOnInvalidNormalDamageInterruptTimer

Query. `game.query.ZonauBlockMasterIsOnInvalidNormalDamageInterruptTimer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInvalidInterrupt` | bool | out |  |

### QueryZonauBlockmasterIsForceTransform

Query. `game.query.ZonauBlockmasterIsForceTransform(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceTransform` | bool | out |  |

### QueryZonauContainerOpen

Query. `game.query.ZonauContainerOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | out |  |

### QueryZonauGOlemCalcMoveSpeedOnMoveEvent

Query. `game.query.ZonauGOlemCalcMoveSpeedOnMoveEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `MoveSpeed` | float | in |  |
| `EventCurrentFrame` | float | in |  |
| `EventEndFrame` | float | in |  |
| `DistanceThClose` | float | in |  |
| `SpeecCorOnMove` | float | in |  |
| `Speed` | float | out |  |

### QueryZonauGolemChooseZonauGolemWeaponType

Query. `game.query.ZonauGolemChooseZonauGolemWeaponType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttachmentActorType` | int | in |  |
| `ZonauGolemWeaponType` | int | out |  |

### QueryZonauGolemSearchReferenceAttachActor

Query. `game.query.ZonauGolemSearchReferenceAttachActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFound` | bool | out |  |
| `BaseProcId` | ptr | out |  |

### ZonauGolemSetInvestigateTargetAfterGetUp

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ZonauGolemSetInvestigateTargetAfterGetUp(params?, owner?)`.
