<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Math

159 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteMathCalcDirForCircularMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CenterPos` | vec3 | in |  |
| `MoveRadius` | float | in |  |
| `MinRadius` | float | in |  |
| `LookAtDistance` | float | in |  |
| `AngleK` | float | in |  |
| `DesiredDirAngleDeltaSecMax` | float | in |  |
| `AngularSpeed` | float | in |  |
| `UsingLOS` | bool | in | `0` |
| `LinearSpeed` | float | in |  |
| `Direction` | vec3 | out |  |
| `LookAt` | vec3 | out |  |

### QUeryMathInterpolationCubicBezierCurve

Query. `game.query.MathInterpolationCubicBezierCurve(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rate` | float | in |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `ControlPoint1` | vec3 | in |  |
| `ControlPoint2` | vec3 | in |  |
| `Interpolation` | vec3 | out |  |

### QueryMathAbsF32

Query. `game.query.MathAbsF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathAbsS32

Query. `game.query.MathAbsS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathAbsU32

Query. `game.query.MathAbsU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | ptr | in |  |
| `Result` | ptr | out |  |

### QueryMathAcosF32

Query. `game.query.MathAcosF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathAddCalc

Query. `game.query.MathAddCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentValue` | float | in |  |
| `TargetValue` | float | in |  |
| `Rate` | float | in |  |
| `Max` | float | in |  |
| `Min` | float | in |  |
| `Result` | float | out |  |

### QueryMathAddCalcRotate

Query. `game.query.MathAddCalcRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Rate` | float | in |  |
| `MinAngleRad` | float | in |  |
| `MaxAngleRad` | float | in |  |
| `Vector` | vec3 | out |  |
| `IsReached` | bool | out |  |

### QueryMathAddF32

Query. `game.query.MathAddF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathAddS32

Query. `game.query.MathAddS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | int | in | `0` |
| `InputB` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathAddU32

Query. `game.query.MathAddU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | ptr | out |  |

### QueryMathAddVector3f

Query. `game.query.MathAddVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | vec3 | in |  |
| `InputB` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryMathAdjustLengthOfVector3f

Query. `game.query.MathAdjustLengthOfVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Length` | float | in |  |

### QueryMathAngleRadToSignedDeg

Query. `game.query.MathAngleRadToSignedDeg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleRad` | float | in |  |
| `AngleDeg` | float | out |  |

### QueryMathApproachDifferentLerpRatioWhenTowardZeroF32

Query. `game.query.MathApproachDifferentLerpRatioWhenTowardZeroF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseVFR` | bool | fixed |  |
| `Current` | float | in |  |
| `Target` | float | in |  |
| `LerpRatioTowardZero` | float | in |  |
| `LerpRatioLeaveZero` | float | in |  |
| `F32` | float | out |  |

### QueryMathApproachF32

Query. `game.query.MathApproachF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseVFR` | bool | fixed |  |
| `Current` | float | in |  |
| `Target` | float | in |  |
| `LerpRatio` | float | in |  |
| `F32` | float | out |  |

### QueryMathApproachFrontDirToTargetDir

Query. `game.query.MathApproachFrontDirToTargetDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnXZPlane` | bool | fixed |  |
| `Ratio` | float | fixed |  |
| `MaxRotAngSpeed` | float | fixed |  |
| `ReachingThreshold` | float | fixed |  |
| `TargetPosition` | vec3 | in |  |
| `ApproachedFrontVector` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryMathApproachVector3

Query. `game.query.MathApproachVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | fixed |  |
| `IsNormalized` | bool | fixed |  |
| `Current` | vec3 | in |  |
| `Target` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryMathApproachWithDeltaClampedToF32

Query. `game.query.MathApproachWithDeltaClampedToF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseVFR` | bool | fixed |  |
| `Current` | float | in |  |
| `Target` | float | in |  |
| `Ratio` | float | in |  |
| `MinDelta` | float | in |  |
| `MaxDelta` | float | in |  |
| `F32` | float | out |  |

### QueryMathAsinF32

Query. `game.query.MathAsinF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathAtan2F32

Query. `game.query.MathAtan2F32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathAtanF32

Query. `game.query.MathAtanF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathAxisRotation

Query. `game.query.MathAxisRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Axis` | vec3 | in |  |
| `RadAngle` | float | in |  |

### QueryMathCalcActorDistance

Query. `game.query.MathCalcActorDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcSquareDistance` | bool | fixed |  |
| `IsCalcXZDistance` | bool | fixed |  |
| `ActorA` | ptr | in |  |
| `ActorB` | ptr | in |  |
| `Distance` | float | out |  |

### QueryMathCalcDiffRotation

Query. `game.query.MathCalcDiffRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `rotA` | ptr | in |  |
| `rotB` | ptr | in |  |
| `rad` | float | out |  |

### QueryMathCalcDirAndDistToTarget

Query. `game.query.MathCalcDirAndDistToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnXZPlane` | bool | fixed |  |
| `StartPosition` | vec3 | in |  |
| `TargetPosition` | vec3 | in |  |
| `TargetDirection` | vec3 | out |  |
| `TargetDistance` | float | out |  |
| `TargetWorldYDistance` | float | out |  |

### QueryMathCalcDirForCircularMove

Query. `game.query.MathCalcDirForCircularMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CenterPos` | vec3 | in |  |
| `MoveRadius` | float | in |  |
| `MinRadius` | float | in |  |
| `LookAtDistance` | float | in |  |
| `AngleK` | float | in |  |
| `DesiredDirAngleDeltaSecMax` | float | in |  |
| `AngularSpeed` | float | in |  |
| `Direction` | vec3 | out |  |
| `LookAt` | vec3 | out |  |

### QueryMathCalcDirForFigureEight

Query. `game.query.MathCalcDirForFigureEight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `UseMinRadius` | bool | in | `1` |
| `MinRadius` | float | in |  |
| `DesiredDirAngleDeltaSecMax` | float | in |  |
| `AngularSpeed` | float | in |  |
| `LookAtDistance` | float | in |  |
| `LookAtTorelance` | float | in |  |
| `Direction` | vec3 | out |  |
| `LookAt` | vec3 | out |  |

### QueryMathCalcInitSpeedToReachTarget

Query. `game.query.MathCalcInitSpeedToReachTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `DesiredAngleDeg` | float | in |  |
| `MaxSpeedMps` | float | in |  |
| `IsReachable` | bool | out |  |
| `InitSpeed` | vec3 | out |  |

### QueryMathCalcMovePredictPos

Query. `game.query.MathCalcMovePredictPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetCurPos` | vec3 | in |  |
| `TargetLinearVelocityMps` | vec3 | in |  |
| `PredictFrame` | float | in |  |
| `ClampBaseVecNormalized` | vec3 | in |  |
| `PosClampLengthX` | float | in |  |
| `PosClampLengthZ` | float | in |  |
| `PredictPos` | vec3 | out |  |

### QueryMathCalcNearestDirectionTypeFromVector

Query. `game.query.MathCalcNearestDirectionTypeFromVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseMtx` | ptr | in |  |
| `SrcVecXZWorld` | vec3 | in |  |
| `DirectionType` | int | out |  |

### QueryMathCalcNearestLocalAxisAlinedVec

Query. `game.query.MathCalcNearestLocalAxisAlinedVec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInputVecLocal` | bool | fixed |  |
| `EnableOutputVecChangeToLocal` | bool | fixed |  |
| `TargetVector` | vec3 | in |  |
| `Rotation` | ptr | in |  |
| `AxisAlinedVecLocal` | vec3 | out |  |

### QueryMathCalcNearestLocalAxisIndex

Query. `game.query.MathCalcNearestLocalAxisIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInputVecLocal` | bool | fixed |  |
| `SrcVector` | vec3 | in |  |
| `Rotation` | ptr | in |  |
| `AxisIndex` | int | out |  |

### QueryMathCalcRandomPointFromBasePosAndRot

Query. `game.query.MathCalcRandomPointFromBasePosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `BasePosAndRot` | ptr | in |  |
| `MinDistance` | float | in |  |
| `MaxDistance` | float | in |  |
| `Angle` | float | in |  |
| `ResultPosition` | vec3 | out |  |

### QueryMathCalcRandomPosInBox

Query. `game.query.MathCalcRandomPosInBox(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RandArea` | vec3 | in |  |
| `ProhibitedArea` | vec3 | in |  |
| `OutPos` | vec3 | out |  |

### QueryMathCalcRotTowardTarget

Query. `game.query.MathCalcRotTowardTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `UpVec` | vec3 | in |  |
| `Rotation` | ptr | out |  |

### QueryMathCalcSpecifiedPointFromPosAndRot

Query. `game.query.MathCalcSpecifiedPointFromPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseMatrix` | ptr | in |  |
| `Distance` | float | in |  |
| `Angle` | float | in |  |
| `ResultPosition` | vec3 | out |  |

### QueryMathCalcVectorAngle

Query. `game.query.MathCalcVectorAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcXZDistance` | bool | fixed |  |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathCalcVectorDistance

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcSquareDistance` | bool | fixed |  |
| `IsCalcXZDistance` | bool | fixed |  |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathCalcVelocityToReachTargetPosInTime

Query. `game.query.MathCalcVelocityToReachTargetPosInTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsResultVelocityKeepMpf` | bool | fixed |  |
| `IsCalcOnXZ` | bool | fixed |  |
| `CurrentPosition` | vec3 | in |  |
| `TargetPosition` | vec3 | in |  |
| `Frame` | float | in |  |
| `MaxSpeedMpf` | float | in |  |
| `CalcedVelocity` | vec3 | out |  |

### QueryMathCeilF32

Query. `game.query.MathCeilF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathChaseF32ToF32

Query. `game.query.MathChaseF32ToF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVal` | float | in |  |
| `ToVal` | float | in |  |
| `Speed` | float | in |  |
| `Result` | float | out |  |
| `IsArrived` | bool | out |  |

### QueryMathChaseVec3fToVec3f

Query. `game.query.MathChaseVec3fToVec3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVec` | vec3 | in |  |
| `ToVec` | vec3 | in |  |
| `Speed` | float | in |  |
| `Result` | vec3 | out |  |
| `IsArrived` | bool | out |  |

### QueryMathClampF32

Query. `game.query.MathClampF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | in |  |
| `Value` | float | in |  |
| `Max` | float | in |  |
| `F32` | float | out |  |

### QueryMathClampOverMin

Query. `game.query.MathClampOverMin(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `Min` | float | in |  |

### QueryMathClampS32

Query. `game.query.MathClampS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | int | in | `0` |
| `Value` | int | in | `0` |
| `Max` | int | in | `0` |
| `S32` | int | out |  |

### QueryMathClampUnderMax

Query. `game.query.MathClampUnderMax(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `Max` | float | in |  |

### QueryMathClampVectorXZWithAngleLimit

Query. `game.query.MathClampVectorXZWithAngleLimit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseDirVecXZ` | vec3 | in |  |
| `LimitAngleDeg` | float | in |  |
| `SrcVec` | vec3 | in |  |
| `DstVecXZ` | vec3 | out |  |

### QueryMathClmapPlusMinus180Degree

Query. `game.query.MathClmapPlusMinus180Degree(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Output` | float | out |  |

### QueryMathCosF32

Query. `game.query.MathCosF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathCrossVector

Query. `game.query.MathCrossVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Vector` | vec3 | out |  |

### QueryMathDeg2Rad

Query. `game.query.MathDeg2Rad(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `deg` | float | in |  |
| `rad` | float | out |  |

### QueryMathDivF32

Query. `game.query.MathDivF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathDivS32

Query. `game.query.MathDivS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | int | in | `0` |
| `InputB` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathDivU32

Query. `game.query.MathDivU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | ptr | out |  |

### QueryMathDotVector

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathEaseInApproachPosition

Query. `game.query.MathEaseInApproachPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableMakeZeroOnApproachFinish` | bool | fixed |  |
| `CurPos` | vec3 | in |  |
| `CurLinearVelocityMps` | vec3 | in |  |
| `TargetPosition` | vec3 | in |  |
| `AccelerationRate` | float | in |  |
| `VelocityRate` | float | in |  |
| `MaxLinearVelocityMpf` | float | in |  |
| `MinLinearVelocityMpf` | float | in |  |
| `ApproachFinishDistance` | float | in |  |
| `NextPos` | vec3 | out |  |
| `NextLinearVelocityMps` | vec3 | out |  |
| `IsApproachFinish` | bool | out |  |

### QueryMathEqualF32

Query. `game.query.MathEqualF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `S32Base` | float | in |  |
| `Bool` | bool | out |  |

### QueryMathEqualS32

Query. `game.query.MathEqualS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |
| `S32Base` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryMathEqualU32

Query. `game.query.MathEqualU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U32` | ptr | in |  |
| `U32Base` | ptr | in |  |
| `IsEqual` | bool | out |  |

### QueryMathF32Max2

Query. `game.query.MathF32Max2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `a` | float | in |  |
| `b` | float | in |  |
| `F32` | float | out |  |

### QueryMathF32Min

Query. `game.query.MathF32Min(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | out |  |

### QueryMathF32Min2

Query. `game.query.MathF32Min2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `a` | float | in |  |
| `b` | float | in |  |
| `F32` | float | out |  |

### QueryMathFloorF32

Query. `game.query.MathFloorF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathGetActorForwardVec

Query. `game.query.MathGetActorForwardVec(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryMathGetIdentityMat33f

Query. `game.query.MathGetIdentityMat33f(params?, owner?)`.

### QueryMathGetMtxBaseVector

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseAxisNum` | int | fixed |  |
| `Mat33F` | ptr | in |  |
| `Mat34F` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryMathGetPi

Query. `game.query.MathGetPi(params?, owner?)`.

### QueryMathGetPiHalf

Query. `game.query.MathGetPiHalf(params?, owner?)`.

### QueryMathGetVectorLength

Query. `game.query.MathGetVectorLength(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathGetVectorLengthXZ

Query. `game.query.MathGetVectorLengthXZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathGetVectorSquaredLength

Query. `game.query.MathGetVectorSquaredLength(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `F32` | float | out |  |

### QueryMathGetVerticalVector

Query. `game.query.MathGetVerticalVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `input` | vec3 | in |  |
| `axis` | vec3 | in |  |
| `Vector` | vec3 | out |  |

### QueryMathGreaterThanF32

Query. `game.query.MathGreaterThanF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathGreaterThanS32

Query. `game.query.MathGreaterThanS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathGreaterThanU32

Query. `game.query.MathGreaterThanU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathInverseMat34f

Query. `game.query.MathInverseMat34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### QueryMathInvertVecotr3f

Query. `game.query.MathInvertVecotr3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### QueryMathIsPosInsideBoundBox3

Query. `game.query.MathIsPosInsideBoundBox3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `BoundBoxMin` | vec3 | in |  |
| `BoundBoxMax` | vec3 | in |  |
| `IsInside` | bool | out |  |

### QueryMathLerpF32

Query. `game.query.MathLerpF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromF32` | float | in |  |
| `ToF32` | float | in |  |
| `Rate` | float | in |  |
| `F32` | float | out |  |

### QueryMathLerpVector

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LerpRate` | float | fixed |  |
| `UseStepRate` | bool | fixed |  |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Vector` | vec3 | out |  |
| `IsReachToVector` | bool | out |  |

### QueryMathLerpVectorByPlug

Query. `game.query.MathLerpVectorByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVec3f` | vec3 | in |  |
| `ToVec3f` | vec3 | in |  |
| `Rate` | float | in |  |
| `Vector` | vec3 | out |  |

### QueryMathLessF32

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `F32Base` | float | in |  |
| `Bool` | bool | out |  |

### QueryMathLessOrEqualF32

Query. `game.query.MathLessOrEqualF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `F32Base` | float | in |  |
| `Bool` | bool | out |  |

### QueryMathLessOrEqualS32

Query. `game.query.MathLessOrEqualS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |
| `S32Base` | int | in | `0` |
| `Result` | bool | out |  |

### QueryMathLessS32

Query. `game.query.MathLessS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |
| `S32Base` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryMathLessThanF32

Query. `game.query.MathLessThanF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathLessThanS32

Query. `game.query.MathLessThanS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathLessThanU32

Query. `game.query.MathLessThanU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | bool | out |  |

### QueryMathMakeMat34fFromUpFront

Query. `game.query.MathMakeMat34fFromUpFront(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Front` | vec3 | in |  |
| `Up` | vec3 | in |  |
| `Pos` | vec3 | in |  |
| `Mat34F` | ptr | out |  |

### QueryMathMakeQuatfRotatesVectorLimitedWithAngle

Query. `game.query.MathMakeQuatfRotatesVectorLimitedWithAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `LimitAngle` | float | in |  |
| `Quatf` | ptr | out |  |

### QueryMathMakeRotFromForward

Query. `game.query.MathMakeRotFromForward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Mat33F` | ptr | out |  |

### QueryMathMakeRotMat33fFromVec3f

Query. `game.query.MathMakeRotMat33fFromVec3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Mat33F` | ptr | out |  |

### QueryMathMakeVector3fFromXYZ

Query. `game.query.MathMakeVector3fFromXYZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `X` | float | in |  |
| `Y` | float | in |  |
| `Z` | float | in |  |
| `Vector3f` | vec3 | out |  |

### QueryMathMakeVectorRotationToMat33f

Query. `game.query.MathMakeVectorRotationToMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Mat33F` | ptr | out |  |

### QueryMathMakeXZNormalizedVectorFromTargetAndSelf

Query. `game.query.MathMakeXZNormalizedVectorFromTargetAndSelf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `SelfPos` | vec3 | in |  |
| `OutVecIfCantNormalize` | vec3 | in |  |
| `NormalizedXZVec` | vec3 | out |  |
| `Distance` | float | out |  |

### QueryMathMakeXZVector3f

Query. `game.query.MathMakeXZVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### QueryMathMat33fGetElements

Query. `game.query.MathMat33fGetElements(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `Vector3f_X` | vec3 | out |  |
| `Vector3f_Y` | vec3 | out |  |
| `Vector3f_Z` | vec3 | out |  |

### QueryMathMatrix33fGetBase

Query. `game.query.MathMatrix33fGetBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNormalize` | bool | fixed |  |
| `Matrix33f` | ptr | in |  |
| `Axis` | int | in | `0` |
| `Vector3f` | vec3 | out |  |

### QueryMathMtx34fToVec3fMat33f

Query. `game.query.MathMtx34fToVec3fMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix34f` | ptr | in |  |
| `Rotation` | ptr | out |  |
| `Translation` | vec3 | out |  |

### QueryMathMulF32

Query. `game.query.MathMulF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathMulF32AndVector3f

Query. `game.query.MathMulF32AndVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `Vector` | vec3 | in |  |

### QueryMathMulMat33fMat33fToMat33f

Query. `game.query.MathMulMat33fMat33fToMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F_a` | ptr | in |  |
| `Mat33F_b` | ptr | in |  |
| `Mat33F` | ptr | out |  |

### QueryMathMulMat34fMat33fToMat34f

Query. `game.query.MathMulMat34fMat33fToMat34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `Mat33F` | ptr | in |  |

### QueryMathMulMat34fMat34fToMat34f

Query. `game.query.MathMulMat34fMat34fToMat34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34f_A` | ptr | in |  |
| `Mat34f_B` | ptr | in |  |
| `Mat34F` | ptr | out |  |

### QueryMathMulS32

Query. `game.query.MathMulS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | int | in | `0` |
| `InputB` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathMulU32

Query. `game.query.MathMulU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | ptr | out |  |

### QueryMathMulVector3fAndMat34f

Query. `game.query.MathMulVector3fAndMat34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `Vector` | vec3 | in |  |

### QueryMathNormalizeVector

Query. `game.query.MathNormalizeVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector3f` | vec3 | in |  |
| `Magnitude` | float | out |  |

### QueryMathNotEqualS32

Query. `game.query.MathNotEqualS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |
| `S32Base` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryMathPhysicsCalcApproachPositionSpeed

Query. `game.query.MathPhysicsCalcApproachPositionSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOutputMpf` | bool | fixed |  |
| `EnableMakeZeroOnApproachFinish` | bool | fixed |  |
| `CalcOnlyOnXZ` | bool | fixed |  |
| `RigidBodyEntity` | ptr | in |  |
| `TargetPosition` | vec3 | in |  |
| `LinearVelocityRate` | float | in |  |
| `MaxLinearVelocityMpf` | float | in |  |
| `MinLinearVelocityMpf` | float | in |  |
| `ApproachFinishDistance` | float | in |  |
| `LinearVelocity` | vec3 | out |  |
| `IsApproachFinish` | bool | out |  |

### QueryMathPhysicsCalcEaseInApproachPositionSpeed

Query. `game.query.MathPhysicsCalcEaseInApproachPositionSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOutputMpf` | bool | fixed |  |
| `EnableMakeZeroOnApproachFinish` | bool | fixed |  |
| `RigidBodyEntity` | ptr | in |  |
| `TargetPosition` | vec3 | in |  |
| `AccelerationRate` | float | in |  |
| `VelocityRate` | float | in |  |
| `MaxLinearVelocityMpf` | float | in |  |
| `MinLinearVelocityMpf` | float | in |  |
| `ApproachFinishDistance` | float | in |  |
| `LinearVelocity` | vec3 | out |  |
| `IsApproachFinish` | bool | out |  |

### QueryMathPhysicsCctApproachForwardAndForwardDirY

Query. `game.query.MathPhysicsCctApproachForwardAndForwardDirY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurForward` | vec3 | in |  |
| `CurForwardDirY` | vec3 | in |  |
| `AxisZTargetVec` | vec3 | in |  |
| `YRotApproachRatio` | float | in |  |
| `XRotApproachRatio` | float | in |  |
| `XRotLimitMaxAngleDeg` | float | in |  |
| `XRotLimitMinAngleDeg` | float | in |  |
| `NextForward` | vec3 | out |  |
| `NextForwardDirY` | vec3 | out |  |

### QueryMathPowF32

Query. `game.query.MathPowF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Base` | float | in |  |
| `Exponent` | float | in |  |
| `Power` | float | out |  |

### QueryMathRandomF32

Query. `game.query.MathRandomF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | in |  |
| `Max` | float | in |  |
| `Output` | float | out |  |

### QueryMathRandomF32Once

Query. `game.query.MathRandomF32Once(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | fixed |  |
| `Max` | float | fixed |  |
| `Output` | float | out |  |

### QueryMathRandomInRangeF32

Query. `game.query.MathRandomInRangeF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | float | in |  |
| `ValueB` | float | in |  |
| `Output` | float | out |  |

### QueryMathRandomS32

Query. `game.query.MathRandomS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | int | in | `0` |
| `Max` | int | in | `100` |
| `Output` | int | out |  |

### QueryMathRandomS32Once

Query. `game.query.MathRandomS32Once(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | int | fixed |  |
| `Max` | int | fixed |  |
| `Output` | int | out |  |

### QueryMathRandomSignOnce

Query. `game.query.MathRandomSignOnce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | float | out |  |

### QueryMathRatioF32

Query. `game.query.MathRatioF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableClampRatio` | bool | fixed |  |
| `Min` | float | in |  |
| `Max` | float | in |  |
| `Value` | float | in |  |
| `Ratio` | float | out |  |

### QueryMathRotateAxisMat33f

Query. `game.query.MathRotateAxisMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33f` | ptr | in |  |
| `RotateAxis` | vec3 | in |  |
| `RotAmountRad` | float | in |  |

### QueryMathRotateMat33FAndVector3f

Query. `game.query.MathRotateMat33FAndVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `Vector` | vec3 | in |  |

### QueryMathRotateMat34fAndVecor3f

Query. `game.query.MathRotateMat34fAndVecor3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `Vector` | vec3 | in |  |

### QueryMathRotatePitchMat33f

Query. `game.query.MathRotatePitchMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33f` | ptr | in |  |
| `RotAmountDeg` | float | in |  |

### QueryMathRotateQuatfAndVector3f

Query. `game.query.MathRotateQuatfAndVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Quatf` | ptr | in |  |
| `Vector` | vec3 | in |  |

### QueryMathRotateRollMat33f

Query. `game.query.MathRotateRollMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33f` | ptr | in |  |
| `RotAmountDeg` | float | in |  |

### QueryMathRotateVector3fAxisY

Query. `game.query.MathRotateVector3fAxisY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector3f` | vec3 | in |  |
| `Rad` | float | in |  |

### QueryMathRotateVectorAboutAxis

Query. `game.query.MathRotateVectorAboutAxis(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | vec3 | in |  |
| `Axis` | vec3 | in |  |
| `SignedAngleRad` | float | in |  |
| `Output` | vec3 | out |  |

### QueryMathRotateYMat33f

Query. `game.query.MathRotateYMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33f` | ptr | in |  |
| `RotAmountDeg` | float | in |  |

### QueryMathRoundAngle

Query. `game.query.MathRoundAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### QueryMathRoundAngleMinusPiToPi

Query. `game.query.MathRoundAngleMinusPiToPi(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### QueryMathSignF32

Query. `game.query.MathSignF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `sign` | float | out |  |

### QueryMathSinF32

Query. `game.query.MathSinF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathSlerpMatrix33f

Query. `game.query.MathSlerpMatrix33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArrivedThreshold` | float | fixed |  |
| `From` | ptr | in |  |
| `To` | ptr | in |  |
| `SlerpRate` | float | in |  |
| `Result` | ptr | out |  |
| `IsArrived` | bool | out |  |

### QueryMathSlerpMatrix34f

Query. `game.query.MathSlerpMatrix34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArrivedThreshold` | float | fixed |  |
| `IsVFR` | bool | fixed |  |
| `From` | ptr | in |  |
| `To` | ptr | in |  |
| `SlerpRate` | float | in |  |
| `Result` | ptr | out |  |
| `IsArrived` | bool | out |  |

### QueryMathSlerpVector3f

Query. `game.query.MathSlerpVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `From` | vec3 | in |  |
| `To` | vec3 | in |  |
| `Ratio` | float | in |  |
| `Max` | float | in |  |
| `Min` | float | in |  |
| `Result` | vec3 | out |  |
| `IsArrived` | bool | out |  |

### QueryMathSpeedMpf2SpeedMps

Query. `game.query.MathSpeedMpf2SpeedMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `mpf` | float | in |  |
| `mps` | float | out |  |

### QueryMathSpeedMps2SpeedMpf

Query. `game.query.MathSpeedMps2SpeedMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `mps` | float | in |  |
| `mpf` | float | out |  |

### QueryMathSubF32

Query. `game.query.MathSubF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathSubS32

Query. `game.query.MathSubS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | int | in | `0` |
| `InputB` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathSubU32

Query. `game.query.MathSubU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | ptr | in |  |
| `InputB` | ptr | in |  |
| `Result` | ptr | out |  |

### QueryMathSubVector3f

Query. `game.query.MathSubVector3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | vec3 | in |  |
| `InputB` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryMathSurplusF32

Query. `game.query.MathSurplusF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | float | in |  |
| `InputB` | float | in |  |
| `Result` | float | out |  |

### QueryMathSurplusS32

Query. `game.query.MathSurplusS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InputA` | int | in | `0` |
| `InputB` | int | in | `0` |
| `Result` | int | out |  |

### QueryMathTanF32

Query. `game.query.MathTanF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | float | in |  |
| `Result` | float | out |  |

### QueryMathVec3fAxisRotateByAngularSpeedVFR

Query. `game.query.MathVec3fAxisRotateByAngularSpeedVFR(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector3f` | vec3 | in |  |
| `RotateAxisVec` | vec3 | in |  |
| `RotateAngularSpeedDpf` | float | in |  |
| `NextVector3f` | vec3 | out |  |

### QueryMathVec3fChaseVFR

Query. `game.query.MathVec3fChaseVFR(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseMpsForInputSpeed` | bool | fixed |  |
| `FromVec` | vec3 | in |  |
| `ToVec` | vec3 | in |  |
| `Speed` | float | in |  |
| `ResultPos` | vec3 | out |  |
| `IsReached` | bool | out |  |

### QueryMathVec3fFigureEightKnot

Query. `game.query.MathVec3fFigureEightKnot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `BaseRot` | ptr | in |  |
| `T` | float | in |  |
| `Scale` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryMathVec3fMat33fToMtx34f

Query. `game.query.MathVec3fMat33fToMtx34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rotation` | ptr | in |  |
| `Translation` | vec3 | in |  |
| `Matrix34f` | ptr | out |  |

### QueryMathVec3fMulByInvActorMatrix

Query. `game.query.MathVec3fMulByInvActorMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnXZPlane` | bool | fixed |  |
| `NormalizeResult` | bool | fixed |  |
| `OnlyUseActorRot` | bool | fixed |  |
| `Input` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryMathVector2fGetElements

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector2f` | ptr | in |  |
| `f32_X` | float | out |  |
| `f32_Y` | float | out |  |

### QueryMathVector3fGetElements

Query. `game.query.MathVector3fGetElements(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `f32_X` | float | out |  |
| `f32_Y` | float | out |  |
| `f32_Z` | float | out |  |

### QueryMathVector3fIsZero

Query. `game.query.MathVector3fIsZero(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseEqualsEpsilon` | bool | fixed |  |
| `Vector` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryMathVectorDogRotateToAngle

Query. `game.query.MathVectorDogRotateToAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorPos` | vec3 | in |  |
| `PlayerPos` | vec3 | in |  |
| `Angle` | float | out |  |

### QueryMathVectorRotationApproachVFR

Query. `game.query.MathVectorRotationApproachVFR(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotationLimitAxisVec` | vec3 | fixed |  |
| `EnableNormalizeDstVec` | bool | fixed |  |
| `SrcVector` | vec3 | in |  |
| `TargetVector` | vec3 | in |  |
| `AngularSpeedRate` | float | in |  |
| `MaxAngularSpeedDpf` | float | in |  |
| `MinAngularSpeedDpf` | float | in |  |
| `ApproachReachedAngleDistDegree` | float | in |  |
| `DstVector` | vec3 | out |  |
| `IsReached` | bool | out |  |
| `RestAngleRadian` | float | out |  |
| `MoveAngleRadian` | float | out |  |

### QueryMathVectorRotationByQuatVectorRotation

Query. `game.query.MathVectorRotationByQuatVectorRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVec` | vec3 | in |  |
| `ToVec` | vec3 | in |  |
| `Ratio` | float | in |  |
| `OutVec` | vec3 | out |  |

### QueryMathVectorToAngle

Query. `game.query.MathVectorToAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `From` | vec3 | in |  |
| `To` | vec3 | in |  |
| `Angle` | float | out |  |

### QueyMathVector3fGetDirection

Query. `game.query.MathVector3fGetDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Base` | vec3 | in |  |
| `Target` | vec3 | in |  |
| `Result` | float | out |  |
