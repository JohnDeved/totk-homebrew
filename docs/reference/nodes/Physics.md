<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Physics

365 nodes, by name. How to call them: [the nodes](README.md).

### ExecutePhysicsAccelerativeRollingMovement

Execute. `game.execute.PhysicsAccelerativeRollingMovement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `AngularAccelerationDpf` | float | in |  |
| `TargetAngularVelocityDpf` | float | in |  |
| `LocalRotationAxis` | vec3 | in |  |

### ExecutePhysicsActivateHandIK

Execute. `game.execute.PhysicsActivateHandIK(params?, owner?)`.

### ExecutePhysicsAddLinearVelocity

Execute. `game.execute.PhysicsAddLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |

### ExecutePhysicsAddOneAxisWaterDrag

Execute. `game.execute.PhysicsAddOneAxisWaterDrag(params?, owner?)`.

### ExecutePhysicsAddVelocityCombinedBody

Execute. `game.execute.PhysicsAddVelocityCombinedBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Acceleration` | float | in |  |
| `TargetVelocity` | float | in |  |
| `ReduceTurningFactor` | float | in |  |
| `ReduceFallingFactor` | float | in |  |

### ExecutePhysicsAdjustRopeKgPerForce

Execute. `game.execute.PhysicsAdjustRopeKgPerForce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KgPerForceWithSpecialPower` | float | in |  |
| `KgPerForceWithOutSpecialPower` | float | in |  |

### ExecutePhysicsBoneMatrixControl

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Matrix` | ptr | in |  |
| `Space` | int | in |  |
| `Mode` | int | in |  |
| `EnableRotation` | bool | in | `0` |
| `EnableTranslation` | bool | in | `0` |

### ExecutePhysicsCalcRopeGrabbedByUltraHand

Execute. `game.execute.PhysicsCalcRopeGrabbedByUltraHand(params?, owner?)`.

### ExecutePhysicsCalcRopeGrabbedByUltraHandForDgnObj

Execute. `game.execute.PhysicsCalcRopeGrabbedByUltraHandForDgnObj(params?, owner?)`.

### ExecutePhysicsCctApplyLinearVelocity

Execute. `game.execute.PhysicsCctApplyLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |

### ExecutePhysicsCctBaseLegTurnMove

Execute. `game.execute.PhysicsCctBaseLegTurnMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUpdateBonePos` | bool | fixed |  |
| `IsInvalidateCliffCheck` | bool | fixed |  |
| `BaseLegBoneName` | string | in |  |
| `TargetPos` | vec3 | in |  |
| `RotationAccelerationRatio` | float | in |  |
| `RotationSpeedMaxDpf` | float | in |  |
| `RotationRatio` | float | in |  |
| `InvalidRotation` | bool | in | `0` |
| `IsHitCliff` | bool | out |  |

### ExecutePhysicsCctBaseLegTurnMoveWithLOSConsiderTerritory

Execute. `game.execute.PhysicsCctBaseLegTurnMoveWithLOSConsiderTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUpdateBonePos` | bool | fixed |  |
| `IsInvalidateCliffCheck` | bool | fixed |  |
| `BaseLegBoneName` | string | in |  |
| `TargetPos` | vec3 | in |  |
| `RotationAccelerationRatio` | float | in |  |
| `RotationSpeedMaxDpf` | float | in |  |
| `RotationRatio` | float | in |  |
| `InvalidRotation` | bool | in | `0` |
| `IsHitCliff` | bool | out |  |
| `NestUserRatioKey` | string | in |  |

### ExecutePhysicsCctChangePositionAndRotation

Execute. `game.execute.PhysicsCctChangePositionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### ExecutePhysicsCctForestGiantWaterFloat

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterDepth` | float | fixed |  |
| `FloatDepth` | float | fixed |  |
| `FloatRadius` | float | fixed |  |
| `FloatCycleTime` | float | fixed |  |
| `ChangeDepthSpeed` | float | fixed |  |
| `IsCheckWaterFall` | bool | fixed |  |
| `WaterDepth` | float | in |  |

### ExecutePhysicsCctGoronSageSkillCctSetting

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | in |  |
| `Timer` | float | in |  |
| `WallAngle` | float | in |  |
| `ToPlayerMax` | float | in |  |
| `Mass` | float | in |  |
| `ContactMassScale` | float | in |  |
| `HeightStep` | float | in |  |
| `ReturnSpeedRatio` | float | in |  |
| `ReturnTargetOffset` | float | in |  |
| `IsRiding` | bool | in | `0` |
| `IsTargetBase` | bool | in | `0` |
| `ConsiderAsWallTagName` | ?0xda5ea0 | ? |  |
| `RindingReturnPos` | vec3 | in |  |
| `ActorName` | string | in |  |
| `CombinedActorId` | int | out |  |

### ExecutePhysicsCctMoveBase

Execute. `game.execute.PhysicsCctMoveBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AccRatio` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `FinRadius` | float | fixed |  |
| `RotSpd` | float | fixed |  |
| `Speed` | float | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecutePhysicsCctReduceJumpUpSpeed

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceJumpUpSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReduceRatio` | float | fixed |  |

### ExecutePhysicsCctReduceRotateVelocity

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceRotateVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | in |  |

### ExecutePhysicsCctReduceVelocityBase

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceVelocityBase(params?, owner?)`.

### ExecutePhysicsCctReduceVelocityByMovementParam

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceVelocityByMovementParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearReduceVelStrength` | int | in |  |
| `AngularReduceVelStrength` | int | in |  |

### ExecutePhysicsCctReduceVelocityByPlug

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceVelocityByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocityReduceRatio` | float | in |  |
| `AngularVelocityReduceRatio` | float | in |  |

### ExecutePhysicsCctReduceVerticalGravityPositionVelocity

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctReduceVerticalGravityPositionVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | in |  |
| `Gravity` | vec3 | in |  |

### ExecutePhysicsCctRotateToTarget

Execute. `game.execute.PhysicsCctRotateToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RotateAngleRate` | float | in |  |

### ExecutePhysicsCctSageJump

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetOffsetFromPlayer` | vec3 | in |  |
| `IsRiding` | bool | in | `0` |
| `FormationPos` | vec3 | in |  |

### ExecutePhysicsCctSetAngularVelocityMps

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctSetAngularVelocityMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocity` | vec3 | in |  |

### ExecutePhysicsCctSetAngularVelocityToMoveTo

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |

### ExecutePhysicsCctSetEnableForceConstrant

Execute. `game.execute.PhysicsCctSetEnableForceConstrant(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLeaveReset` | bool | fixed |  |

### ExecutePhysicsCctSetEnableSlopeLimit

Execute. `game.execute.PhysicsCctSetEnableSlopeLimit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetFalseAtLeave` | bool | fixed |  |
| `Bool` | bool | in | `0` |
| `SlopeLimitAngleDeg` | float | in |  |

### ExecutePhysicsCctSetFollowSurfaceDisableAutoReset

Execute. `game.execute.PhysicsCctSetFollowSurfaceDisableAutoReset(params?, owner?)`.

### ExecutePhysicsCctSetForwardAndSideAndVerticalSpeedRate

Execute. `game.execute.PhysicsCctSetForwardAndSideAndVerticalSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeedRate` | float | in |  |
| `SideSpeedRate` | float | in |  |
| `VerticalSpeedRate` | float | in |  |

### ExecutePhysicsCctSetForwardAndSideRate

Execute. `game.execute.PhysicsCctSetForwardAndSideRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeedRate` | float | in |  |
| `SideSpeedRate` | float | in |  |

### ExecutePhysicsCctSetForwardSpeedAndDir

Execute. `game.execute.PhysicsCctSetForwardSpeedAndDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |

### ExecutePhysicsCctSetForwardSpeedAndForwardSideSpeedRate

Execute. `game.execute.PhysicsCctSetForwardSpeedAndForwardSideSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsResetSpeedRateOnLeave` | bool | fixed |  |
| `IsSetForwardSpeedZeroOnLeave` | bool | fixed |  |
| `LinearVelocityMps` | vec3 | in |  |

### ExecutePhysicsCctSetForwardSpeedAndForwardSideVerticalSpeedRate

Execute. `game.execute.PhysicsCctSetForwardSpeedAndForwardSideVerticalSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsResetSpeedRateOnLeave` | bool | fixed |  |
| `IsSetForwardSpeedZeroOnLeave` | bool | fixed |  |
| `LinearVelocityMps` | vec3 | in |  |

### ExecutePhysicsCctSetForwardSpeedMpf

Execute. `game.execute.PhysicsCctSetForwardSpeedMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMpf` | float | in |  |

### ExecutePhysicsCctSetForwardSpeedMps

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsCctSetForwardSpeedMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMps` | float | in |  |

### ExecutePhysicsCctSetLinearVelocityMps

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |

### ExecutePhysicsCctSetMoveUpDir

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### ExecutePhysicsCctSetSpeedRate

Execute. `game.execute.PhysicsCctSetSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeed` | float | in |  |
| `SideSpeed` | float | in |  |

### ExecutePhysicsCctSetSpeedRateForLockOnMove

Execute. `game.execute.PhysicsCctSetSpeedRateForLockOnMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredMoveDir` | vec3 | in |  |

### ExecutePhysicsCctSetVelocityToMoveTo

Execute. `game.execute.PhysicsCctSetVelocityToMoveTo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### ExecutePhysicsCctSwimMoveASHoldEvent

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | fixed |  |
| `RotSpeed` | float | fixed |  |
| `FinRadius` | float | fixed |  |
| `FinRotate` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `ASName` | string | fixed |  |
| `PosReduceRatio` | float | fixed |  |

### ExecutePhysicsCctSwimMoveBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | fixed |  |
| `RotSpeed` | float | fixed |  |
| `FinRadius` | float | fixed |  |
| `FinRotate` | float | fixed |  |
| `BaseRotRatio` | float | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecutePhysicsCctWaterFloatBase

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterDepth` | float | fixed |  |
| `FloatDepth` | float | fixed |  |
| `FloatRadius` | float | fixed |  |
| `FloatCycleTime` | float | fixed |  |
| `ChangeDepthSpeed` | float | fixed |  |
| `IsCheckWaterFall` | bool | fixed |  |

### ExecutePhysicsChangeFrictionScaleAutoReset

Execute. `game.execute.PhysicsChangeFrictionScaleAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasEntity` | int | in |  |
| `FrictionScale` | float | in |  |

### ExecutePhysicsChangeShapeBox

Execute. `game.execute.PhysicsChangeShapeBox(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Center` | vec3 | in |  |
| `HalfExtents` | vec3 | in |  |

### ExecutePhysicsChangeShapeCapsule

Execute. `game.execute.PhysicsChangeShapeCapsule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `CenterA` | vec3 | in |  |
| `CenterB` | vec3 | in |  |
| `Radius` | float | in |  |

### ExecutePhysicsChangeShapeSphere

Execute. `game.execute.PhysicsChangeShapeSphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Center` | vec3 | in |  |
| `Radius` | float | in |  |

### ExecutePhysicsConnectToContactActorWithRope

Execute. `game.execute.PhysicsConnectToContactActorWithRope(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeCastDir` | vec3 | fixed |  |
| `ShapeCastLength` | float | fixed |  |
| `ShapeCastRadius` | float | fixed |  |
| `RopeActorName` | string | fixed |  |
| `DebugDraw` | bool | fixed |  |
| `IsSuccess` | bool | out |  |

### ExecutePhysicsConstraintChaseMotorTargetVelocity

Execute. `game.execute.PhysicsConstraintChaseMotorTargetVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `TargetVelocity` | float | in |  |
| `SpeedDiffLimit` | float | in |  |

### ExecutePhysicsCubeRollingApproachMovement

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseDeacceleration` | bool | fixed |  |
| `IsVelClearWhenRotateEnd` | bool | fixed |  |
| `TimeOutFrame` | float | fixed |  |
| `RigidBodyEntity` | ptr | in |  |
| `LocalRotationAxis` | vec3 | in |  |
| `Radius` | float | in |  |
| `EndAngleDegree` | float | in |  |
| `IsEnableVerticalCorrection` | bool | in | `0` |
| `AngularAccelerationDpf` | float | in |  |
| `TargetAngularSpeedDpf` | float | in |  |
| `TargetSpeedApproachRatio` | float | in |  |
| `AngularDeaccelerationDpf` | float | in |  |
| `LastRestAngle` | float | out |  |
| `TargetAngleApproachRatio` | float | in |  |
| `AngularSpeedMinDpf` | float | in |  |

### ExecutePhysicsCubeRollingMovement

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseDeacceleration` | bool | fixed |  |
| `IsVelClearWhenRotateEnd` | bool | fixed |  |
| `TimeOutFrame` | float | fixed |  |
| `RigidBodyEntity` | ptr | in |  |
| `LocalRotationAxis` | vec3 | in |  |
| `Radius` | float | in |  |
| `EndAngleDegree` | float | in |  |
| `IsEnableVerticalCorrection` | bool | in | `0` |
| `AngularAccelerationDpf` | float | in |  |
| `TargetAngularSpeedDpf` | float | in |  |
| `TargetSpeedApproachRatio` | float | in |  |
| `AngularDeaccelerationDpf` | float | in |  |
| `LastRestAngle` | float | out |  |

### ExecutePhysicsDisableCalcImpactIntensityAutoReset

Execute. `game.execute.PhysicsDisableCalcImpactIntensityAutoReset(params?, owner?)`.

### ExecutePhysicsEnableContraryRigidBody

Execute. `game.execute.PhysicsEnableContraryRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `ShapeName` | string | in |  |
| `ContraryShapeName` | string | in |  |
| `IsGuaranteeSafety` | bool | in | `1` |

### ExecutePhysicsEnableFloatWater

Execute. `game.execute.PhysicsEnableFloatWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeepCalculateFloat` | bool | fixed |  |
| `Bool` | bool | in |  |

### ExecutePhysicsGolemSendFootingMaterial

Execute. `game.execute.PhysicsGolemSendFootingMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |

### ExecutePhysicsKorokPlugChainPivot

Execute. `game.execute.PhysicsKorokPlugChainPivot(params?, owner?)`.

### ExecutePhysicsLinkConstraintForceExceeded

Execute. `game.execute.PhysicsLinkConstraintForceExceeded(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceThresholdSelfMassMult` | float | in |  |
| `ExceededCheckTime` | float | in |  |
| `ForceExeeded` | bool | out |  |

### ExecutePhysicsLocalVecApproachRotate

Execute. `game.execute.PhysicsLocalVecApproachRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableClearAngularVelocityOnFinish` | bool | fixed |  |
| `AddToNextAngularVelocity` | bool | fixed |  |
| `RigidBody` | ptr | in |  |
| `LocalVec` | vec3 | in |  |
| `TargetVec` | vec3 | in |  |
| `AngularAccelerationRate` | float | in |  |
| `AngularVelocityRate` | float | in |  |
| `MaxAngularVelocityDpf` | float | in |  |
| `MinAngularVelocityDpf` | float | in |  |
| `ApproachFinishAngleDistDegree` | float | in |  |

### ExecutePhysicsMainRigidBodyAngularVelocityMps

Execute. `game.execute.PhysicsMainRigidBodyAngularVelocityMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocity` | vec3 | in |  |
| `IsLocal` | bool | in | `0` |

### ExecutePhysicsPauseControlForKeyCrystal

Execute. `game.execute.PhysicsPauseControlForKeyCrystal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPhysicsPause` | bool | out |  |

### ExecutePhysicsRigidBodyApplyLinearImpulse

Execute. `game.execute.PhysicsRigidBodyApplyLinearImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dir` | vec3 | in |  |
| `Strength` | float | in |  |
| `CharacterController` | ptr | in |  |

### ExecutePhysicsRigidBodyChangePositionAndRotation

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsRigidBodyChangePositionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### ExecutePhysicsRigidBodyChangePositionAndRotationByName

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsRigidBodyChangePositionAndRotationByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `IsRigidBodySensor` | bool | fixed |  |
| `CtrlSetName` | string | in |  |
| `BodyName` | string | in |  |

### ExecutePhysicsRigidBodyChangePositionAndRotationToFaceTarget

Execute. `game.execute.PhysicsRigidBodyChangePositionAndRotationToFaceTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `TargetPos` | vec3 | in |  |
| `Pos` | vec3 | in |  |

### ExecutePhysicsRigidBodyEntityApplyImpulse

Execute. `game.execute.PhysicsRigidBodyEntityApplyImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetRigidBody` | ptr | in |  |
| `LinearImpulse` | vec3 | in |  |
| `AngularImpulse` | vec3 | in |  |

### ExecutePhysicsRigidBodyReduceVelocityTowardTarget

Execute. `game.execute.PhysicsRigidBodyReduceVelocityTowardTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VelocityReduceRate` | float | in |  |
| `TargetDir` | vec3 | in |  |
| `LimitSpeed` | float | in |  |
| `DisableReduceGravity` | bool | in | `1` |

### ExecutePhysicsRigidBodyRotateToTargetForwardDir

Execute. `game.execute.PhysicsRigidBodyRotateToTargetForwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsYUpVec` | bool | fixed |  |
| `IsAngVelYZero` | bool | fixed |  |
| `AngularVelocityScale` | float | in |  |
| `RigidBodyEntity` | ptr | in |  |
| `TargetDir` | vec3 | in |  |

### ExecutePhysicsRigidBodyRotateToYUp

Execute. `game.execute.PhysicsRigidBodyRotateToYUp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocityScale` | float | in |  |
| `AngularAccelerationMax` | float | in |  |
| `TurningFactor` | float | in |  |
| `RigidBodyEntity` | ptr | in |  |

### ExecutePhysicsRigidBodySetVelocityInLocalSpace

Execute. `game.execute.PhysicsRigidBodySetVelocityInLocalSpace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsApplyLinearVelocity` | bool | fixed |  |
| `IsApplyAngularVelocity` | bool | fixed |  |
| `Is30fpsBasedVFR` | bool | fixed |  |
| `RigidBody` | ptr | in |  |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### ExecutePhysicsRigidBodySetVelocityMpf

Execute. `game.execute.PhysicsRigidBodySetVelocityMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### ExecutePhysicsRigidBodySetVelocityMps

Execute. `game.execute.PhysicsRigidBodySetVelocityMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### ExecutePhysicsRigidBodySetVelocityToMove

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsRigidBodySetVelocityToMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `RigidBody` | ptr | in |  |

### ExecutePhysicsRigidBodySetWaterResistanceScaleAutoReset

Execute. `game.execute.PhysicsRigidBodySetWaterResistanceScaleAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Alias` | int | fixed |  |
| `WaterResistanceScale` | float | in |  |

### ExecutePhysicsRigidbodyEntityTarShootedEnterMove

Execute. `game.execute.PhysicsRigidbodyEntityTarShootedEnterMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveRigidBody` | ptr | in |  |
| `UnderOffset` | float | in |  |
| `TargetPos` | vec3 | in |  |

### ExecutePhysicsRopeCalcCutOffByCrashed

Execute. `game.execute.PhysicsRopeCalcCutOffByCrashed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCut` | bool | out |  |

### ExecutePhysicsRopeCutOff

Execute. `game.execute.PhysicsRopeCutOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetNodeIdx` | int | in | `0` |

### ExecutePhysicsRopeSetCutOffCallback

Execute. `game.execute.PhysicsRopeSetCutOffCallback(params?, owner?)`.

### ExecutePhysicsRopeSwing

Execute. `game.execute.PhysicsRopeSwing(params?, owner?)`.

### ExecutePhysicsSetAngularVelocityToMoveTo

Execute. `game.execute.PhysicsSetAngularVelocityToMoveTo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetMatrix33f` | ptr | in |  |
| `RigidBody` | ptr | in |  |

### ExecutePhysicsSetBoneAxisRotationSpeedFactor

Execute. `game.execute.PhysicsSetBoneAxisRotationSpeedFactor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetHandler` | bool | fixed |  |
| `BoneName` | string | fixed |  |
| `ModifierName` | string | fixed |  |
| `Factor` | float | in |  |

### ExecutePhysicsSetCallbackTriggeredForArea

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsSetCallbackTriggeredForArea(params?, owner?)`.

### ExecutePhysicsSetCharacterControllerUpdateRotateType

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsSetCharacterControllerUpdateRotateType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AutoUpdateType` | int | in |  |

### ExecutePhysicsSetCharacterGravityScale

Execute. `game.execute.PhysicsSetCharacterGravityScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsScaleOneWhenLeave` | bool | fixed |  |
| `F32` | float | in |  |

### ExecutePhysicsSetCharacterMoveStateFree

Execute. `game.execute.PhysicsSetCharacterMoveStateFree(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnGroundWhenLeave` | bool | fixed |  |

### ExecutePhysicsSetClampedAngularVelocityToMoveTo

Execute. `game.execute.PhysicsSetClampedAngularVelocityToMoveTo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `TargetRotation` | ptr | in |  |
| `MaxAngularVelocityDpf` | float | in |  |

### ExecutePhysicsSetCombinedActorMutableRequest

Execute; reads its owner (an actor: `"player"`). `game.execute.PhysicsSetCombinedActorMutableRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MutableRequestType` | int | in |  |

### ExecutePhysicsSetForwardDir

Execute. `game.execute.PhysicsSetForwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDirZeroWhenLeave` | bool | fixed |  |
| `Vector` | vec3 | in |  |

### ExecutePhysicsSetForwardDirY

Execute. `game.execute.PhysicsSetForwardDirY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetYUpWhenLeave` | bool | fixed |  |
| `Vector` | vec3 | in |  |

### ExecutePhysicsSetFrictionScaleAutoResetForOunce

Execute. `game.execute.PhysicsSetFrictionScaleAutoResetForOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeType` | int | fixed |  |
| `F32` | float | in |  |
| `AliasEntity` | int | in |  |

### ExecutePhysicsSetInertiaScaleAutoReset

Execute. `game.execute.PhysicsSetInertiaScaleAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeType` | int | fixed |  |
| `AliasEntity` | int | in |  |
| `InertiaScale` | vec3 | in |  |

### ExecutePhysicsSetLinearVelocity

Execute. `game.execute.PhysicsSetLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |

### ExecutePhysicsSetMassAutoReset

Execute. `game.execute.PhysicsSetMassAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeType` | int | fixed |  |
| `F32` | float | in |  |
| `AliasEntity` | int | in |  |

### ExecutePhysicsSetMassAutoResetForOunce

Execute. `game.execute.PhysicsSetMassAutoResetForOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeType` | int | fixed |  |
| `F32` | float | in |  |
| `AliasEntity` | int | in |  |

### ExecutePhysicsSetMotionPropertiesAutoReset

Execute. `game.execute.PhysicsSetMotionPropertiesAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasEntity` | int | in |  |
| `MotionProperty` | int | in |  |

### ExecutePhysicsSetNoGravityAutoReset

Execute. `game.execute.PhysicsSetNoGravityAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetNoGravity` | bool | in | `1` |

### ExecutePhysicsSetNoRestitutionAutoReset

Execute. `game.execute.PhysicsSetNoRestitutionAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseAllAliasEntity` | bool | in | `1` |
| `AliasEntity` | int | in |  |

### ExecutePhysicsSetRigidBodyInertiaAutoReset

Execute. `game.execute.PhysicsSetRigidBodyInertiaAutoReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeType` | int | fixed |  |
| `AliasEntity` | int | in |  |
| `Inertia` | vec3 | in |  |

### ExecutePhysicsSetSailRotation

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WindVelocity` | vec3 | in |  |
| `WindThreshold` | float | in |  |
| `GustAngVelLimit` | float | in |  |
| `AngVelLimitScale` | float | in |  |
| `IsRotating` | bool | out |  |

### ExecutePhysicsSetWheelSpikeConstraint

Execute. `game.execute.PhysicsSetWheelSpikeConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpikeConstraintName` | string | fixed |  |
| `WheelAliasEntity` | int | fixed |  |
| `SteeringConstraintName` | string | fixed |  |
| `SteeringAliasEntity` | int | fixed |  |
| `PivotDepth` | float | in |  |
| `ShapeCastLength` | float | in |  |
| `IsUseMainBodyDirection` | bool | in |  |
| `IsDisableSteering` | bool | in |  |
| `IsSuccess` | bool | out |  |
| `SteeringSpeed` | float | out |  |

### ExecutePhysicsShapeRadiusScale

Execute. `game.execute.PhysicsShapeRadiusScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Scale` | float | in |  |

### ExecutePhysicsUpdateRopeComplementPos

Execute. `game.execute.PhysicsUpdateRopeComplementPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartBone` | string | fixed |  |
| `EndBone` | string | fixed |  |

### ExecutePhysicsWheelCalcRotateVelocity

Execute. `game.execute.PhysicsWheelCalcRotateVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableLerpUsingPrevData` | bool | in |  |
| `F32` | float | out |  |

### OnShotPhysicsCctEnableFloatWater

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctEnableFloatWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeepCalculateFloat` | bool | fixed |  |
| `Bool` | bool | in | `0` |

### OneShotPhysicsAddConstraintToWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsAddConstraintToWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |

### OneShotPhysicsAddLinearVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsAddLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |

### OneShotPhysicsAddLinearVelocityForCollectObjectGerudoDoll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsAddLinearVelocityForCollectObjectGerudoDoll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |
| `IsOnWagon` | bool | in | `1` |

### OneShotPhysicsAddReactionImpulseCombinedRocket

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsAddReactionImpulseCombinedRocket(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocalAxis` | vec3 | in |  |

### OneShotPhysicsCctBounceSuppressorSetSuppressorTypeDefault

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctBounceSuppressorSetSuppressorTypeDefault(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceSuppressMode` | bool | in | `0` |

### OneShotPhysicsCctBounceSuppressorSetSuppressorTypeInValid

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctBounceSuppressorSetSuppressorTypeInValid(params?, owner?)`.

### OneShotPhysicsCctChangeCurrentShape

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctChangeCurrentShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnoreError` | bool | fixed |  |
| `String` | string | in | `0` |

### OneShotPhysicsCctChangeMoveState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctChangeMoveState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NextMoveState` | int | in |  |

### OneShotPhysicsCctChangePositionAndRotation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctChangePositionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### OneShotPhysicsCctJump

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctJump(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `JumpHeight` | float | in |  |

### OneShotPhysicsCctSetAlignedGravity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetAlignedGravity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AlignedSpeed` | float | in |  |

### OneShotPhysicsCctSetContactMassScalePushedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetContactMassScalePushedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactMassScalePushedActorType` | int | in |  |
| `ContactMassScale` | float | in |  |

### OneShotPhysicsCctSetEasyToBePushed

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetEasyToBePushed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotPhysicsCctSetFollowSurfaceExtMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetFollowSurfaceExtMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `Mode` | int | in |  |

### OneShotPhysicsCctSetForwardSpeedMpf

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetForwardSpeedMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMpf` | float | in |  |

### OneShotPhysicsCctSetForwardSpeedMps

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetForwardSpeedMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMps` | float | in |  |

### OneShotPhysicsCctSetGravity

OneShot; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### OneShotPhysicsCctSetGravityScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetGravityScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GravityScale` | float | in |  |

### OneShotPhysicsCctSetJumpHeight

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetJumpHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `JumpHeight` | float | in |  |

### OneShotPhysicsCctSetMaxSpeedAlignGravityDir

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetMaxSpeedAlignGravityDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | in |  |

### OneShotPhysicsCctSetSpeedRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeed` | float | in |  |
| `SideSpeed` | float | in |  |

### OneShotPhysicsChangeAllRigidBodyLayerEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeAllRigidBodyLayerEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerEntityName` | int | in |  |
| `LayerEntity` | [LayerEntity](../enums.md#layerentity) | in | `NoHit` |

### OneShotPhysicsChangeCollisionMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeCollisionMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `ForceNoHit` | bool | in | `0` |

### OneShotPhysicsChangeCollisionModeAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeCollisionModeAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollisionMode` | int | in |  |
| `IsHitOnlyGround` | bool | in | `0` |

### OneShotPhysicsChangeContactCollectionSensorLayerHitMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeContactCollectionSensorLayerHitMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactCollectionName` | string | in |  |
| `LayerHitMaskSensor` | int | in |  |

### OneShotPhysicsChangeEnableLayerHitMaskAllEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeEnableLayerHitMaskAllEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChangeCharacterController` | bool | fixed |  |
| `ControllerEntityName` | int | in |  |
| `LayerHitMask` | int | in |  |

### OneShotPhysicsChangeEnableLayerHitMaskEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeEnableLayerHitMaskEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Alias` | int | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in |  |

### OneShotPhysicsChangeEnableLayerHitMaskWeakPointEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeEnableLayerHitMaskWeakPointEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in |  |

### OneShotPhysicsChangeEnableSubLayerHitMaskAllEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeEnableSubLayerHitMaskAllEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChangeCharacterController` | bool | fixed |  |
| `ControllerEntityName` | int | in |  |
| `SubLayerHitMask` | int | in |  |

### OneShotPhysicsChangeEnableSubLayerHitMaskEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeEnableSubLayerHitMaskEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Alias` | int | in |  |
| `LayerHitMask` | int | in |  |

### OneShotPhysicsChangeMatterRigidBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeMatterRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MatterRigidBodyName` | string | in |  |

### OneShotPhysicsChangeRidableAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRidableAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidable` | bool | in | `0` |

### OneShotPhysicsChangeRigidBodyCollisionQualityEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyCollisionQualityEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollisionQualuty` | int | in |  |

### OneShotPhysicsChangeRigidBodyDynamicsMaterial

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyDynamicsMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasEntity` | int | fixed |  |
| `NewMaterial` | int | fixed |  |
| `ShapeName` | string | fixed |  |
| `ShapeName2` | string | fixed |  |

### OneShotPhysicsChangeRigidBodyEnableLayerMaskByLayerHitMaskSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyEnableLayerMaskByLayerHitMaskSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodySensor` | ptr | in |  |
| `LayerHitMask` | int | in |  |

### OneShotPhysicsChangeRigidBodyLayerBitFlagSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyLayerBitFlagSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodySensor` | ptr | in |  |
| `Enable` | bool | in | `0` |

### OneShotPhysicsChangeRigidBodyLayerEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyLayerEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `LayerEntity` | [LayerEntity](../enums.md#layerentity) | in | `NoHit` |

### OneShotPhysicsChangeRigidBodyMotionPropertiesEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyMotionPropertiesEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `MotionProperties` | int | in |  |

### OneShotPhysicsChangeRigidBodyMotionTypeEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyMotionTypeEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `MotionType` | int | in |  |

### OneShotPhysicsChangeRigidBodyMotionTypeEntityInController

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodyMotionTypeEntityInController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyControllerEntityName` | int | in |  |
| `MotionType` | int | in |  |

### OneShotPhysicsChangeRigidBodySubLayerEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeRigidBodySubLayerEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `SubLayerEntity` | int | in |  |

### OneShotPhysicsChangeShapeCapsule

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsChangeShapeCapsule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `CenterA` | vec3 | in |  |
| `CenterB` | vec3 | in |  |
| `Radius` | float | in |  |

### OneShotPhysicsConstraintSetEnableMotor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetEnableMotor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `ConstraintName` | string | in |  |

### OneShotPhysicsConstraintSetHingeAngularLimit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetHingeAngularLimit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `MaxAngle` | float | in |  |
| `MinAngle` | float | in |  |

### OneShotPhysicsConstraintSetHingeFrictionForce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetHingeFrictionForce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `FrictionForce` | float | in |  |

### OneShotPhysicsConstraintSetMotorForce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetMotorForce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `Force` | float | in |  |

### OneShotPhysicsConstraintSetMotorRatchetType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetMotorRatchetType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `RatchetType` | int | in |  |

### OneShotPhysicsConstraintSetMotorVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsConstraintSetMotorVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |
| `Velocity` | float | in |  |

### OneShotPhysicsFootIKResetApplyRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsFootIKResetApplyRate(params?, owner?)`.

### OneShotPhysicsIsRigidBodyMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsIsRigidBodyMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRigidBodyMode` | bool | in | `0` |

### OneShotPhysicsMainRigidBodyForceActivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsMainRigidBodyForceActivate(params?, owner?)`.

### OneShotPhysicsMainRigidBodySetVelocityMoveToByPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsMainRigidBodySetVelocityMoveToByPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveToPos` | vec3 | in |  |

### OneShotPhysicsRemoveConstraintFromWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRemoveConstraintFromWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstraintName` | string | in |  |

### OneShotPhysicsRemoveFromStaticCompoundBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRemoveFromStaticCompoundBody(params?, owner?)`.

### OneShotPhysicsRemoveFromWorldAllLinkConstraints

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRemoveFromWorldAllLinkConstraints(params?, owner?)`.

### OneShotPhysicsRequestAddControllerSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRequestAddControllerSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerSensorName` | string | in |  |

### OneShotPhysicsRequestClothWarp

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRequestClothWarp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClothWarpMode` | int | in |  |

### OneShotPhysicsRequestRemoveControllerSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRequestRemoveControllerSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerSensorName` | string | in |  |

### OneShotPhysicsResetCollisionFilterInfoAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsResetCollisionFilterInfoAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsApplyToMatter` | bool | fixed |  |
| `IsApplyToEntity` | bool | fixed |  |
| `IsApplyToSensor` | bool | fixed |  |

### OneShotPhysicsResetIgnoreRailMotion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsResetIgnoreRailMotion(params?, owner?)`.

### OneShotPhysicsResetSystemGroupIDEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsResetSystemGroupIDEntity(params?, owner?)`.

### OneShotPhysicsResetSystemGroupIDSensor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsResetSystemGroupIDSensor(params?, owner?)`.

### OneShotPhysicsRigidBodyChangeBlockableLayerMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeBlockableLayerMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `RigidBodyEntity` | ptr | in |  |
| `LayerEntity` | [LayerEntity](../enums.md#layerentity) | in | `Object` |

### OneShotPhysicsRigidBodyChangeBlockableLayerMaskByLayerHitMaskEntity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeBlockableLayerMaskByLayerHitMaskEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `LayerHitMaskEntity` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitOnlyGround` |

### OneShotPhysicsRigidBodyChangeEnableLayerMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeEnableLayerMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `LayerEntity` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `RigidBodyEntitiy` | ptr | in |  |

### OneShotPhysicsRigidBodyChangeEnableSubLayerMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeEnableSubLayerMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `SubLayerEntity` | int | in |  |
| `RigidBodyEntitiy` | ptr | in |  |

### OneShotPhysicsRigidBodyChangePositionAndRotation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangePositionAndRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |

### OneShotPhysicsRigidBodyChangePositionAndRotationByInput

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangePositionAndRotationByInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `RigidBody` | ptr | in |  |

### OneShotPhysicsRigidBodyChangePositionByInput

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangePositionByInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `RigidBody` | ptr | in |  |

### OneShotPhysicsRigidBodyChangeShape

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeName` | string | in |  |
| `IsChangeShape` | bool | out |  |

### OneShotPhysicsRigidBodyChangeShapeMainAndSub

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyChangeShapeMainAndSub(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BodyAlias` | int | fixed |  |
| `ShapeName` | string | in |  |

### OneShotPhysicsRigidBodyEntityApplyImpulse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyEntityApplyImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetRigidBody` | ptr | in |  |
| `LinearImpulse` | vec3 | in |  |
| `AngularImpulse` | vec3 | in |  |

### OneShotPhysicsRigidBodyEntityApplyPointImpulse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyEntityApplyPointImpulse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetRigidBody` | ptr | in |  |
| `Impulse` | vec3 | in |  |
| `Point` | vec3 | in |  |

### OneShotPhysicsRigidBodyRequestAddToWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyRequestAddToWorld(params?, owner?)`.

### OneShotPhysicsRigidBodyRequestAddToWorldByInput

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyRequestAddToWorldByInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |

### OneShotPhysicsRigidBodyRequestRemoveFromWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyRequestRemoveFromWorld(params?, owner?)`.

### OneShotPhysicsRigidBodyRequestRemoveFromWorldByInput

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodyRequestRemoveFromWorldByInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |

### OneShotPhysicsRigidBodySensorChangeEnableLayerMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodySensorChangeEnableLayerMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `Object` |
| `RigidBodySensor` | ptr | in |  |

### OneShotPhysicsRigidBodySetVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodySetVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsApplyLinearVelocity` | bool | fixed |  |
| `IsApplyAngularVelocity` | bool | fixed |  |
| `RigidBody` | ptr | in |  |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### OneShotPhysicsRigidBodySetVelocityMpf

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodySetVelocityMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### OneShotPhysicsRigidBodySetVelocityMps

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodySetVelocityMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | in |  |
| `AngularVelocity` | vec3 | in |  |

### OneShotPhysicsRigidBodySetVelocityToMove

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRigidBodySetVelocityToMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | in |  |
| `RigidBody` | ptr | in |  |

### OneShotPhysicsRopeCutOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsRopeCutOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetNodeIdx` | int | in | `0` |
| `RequestXlink` | bool | in | `1` |

### OneShotPhysicsSetCharacterControllerUpdateRotateType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetCharacterControllerUpdateRotateType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AutoUpdateType` | int | in |  |

### OneShotPhysicsSetEnableCloth

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetEnableCloth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotPhysicsSetEnableSurfaceVelocityFloatWater

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetEnableSurfaceVelocityFloatWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotPhysicsSetFootIKDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetFootIKDisable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotPhysicsSetForwardDirY

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetForwardDirY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### OneShotPhysicsSetIgnoreRailMotion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetIgnoreRailMotion(params?, owner?)`.

### OneShotPhysicsSetInertiaScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetInertiaScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `InertiaScale` | vec3 | in |  |

### OneShotPhysicsSetLinearDampingOfConstraint

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetLinearDampingOfConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearDamping` | vec3 | in |  |
| `ConstraintName` | string | in |  |

### OneShotPhysicsSetLinearVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |

### OneShotPhysicsSetMassForWater

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetMassForWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### OneShotPhysicsSetSystemGroupIDEntityByActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsSetSystemGroupIDEntityByActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneShotPhysicsTailBoneChangeCurrentParamVariationByID

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsTailBoneChangeCurrentParamVariationByID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ID` | int | in | `0` |

### OneShotPhysicsTailBoneChangeCurrentParamVariationByName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsTailBoneChangeCurrentParamVariationByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VariationName` | string | in |  |

### OneShotPhysicsTailBoneSetActivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsTailBoneSetActivate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActivate` | bool | in | `0` |

### OneshotPhysicsCctSetTemporarilyDisableResolvePenetrateToDynamicRigidBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PhysicsCctSetTemporarilyDisableResolvePenetrateToDynamicRigidBody(params?, owner?)`.

### QueryPhysicsCalcBalloonRaiseIntensity

Query. `game.query.PhysicsCalcBalloonRaiseIntensity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NormalRaiseIntensity` | float | in |  |
| `BoostRaiseIntensity` | float | in |  |
| `StrongRaiseIntensity` | float | in |  |
| `NormalRaiseIntensityMag` | float | in |  |
| `BoostRaiseIntensityMag` | float | in |  |
| `StrongRaiseIntensityMag` | float | in |  |
| `RaiseIntensity` | float | out |  |

### QueryPhysicsCalcConstraintPivotRelativeVelocity

Query. `game.query.PhysicsCalcConstraintPivotRelativeVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBodyARelVel` | bool | fixed |  |
| `CalcLinearVel` | bool | fixed |  |
| `CalcAngularVel` | bool | fixed |  |
| `ConstraintName` | string | in |  |
| `LinearVelocity` | vec3 | out |  |
| `AngularVelocity` | vec3 | out |  |

### QueryPhysicsCalcImpulseForHammerGong

Query. `game.query.PhysicsCalcImpulseForHammerGong(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `TotalImpulse` | float | out |  |

### QueryPhysicsCalcPositionInPlacementGroupSpace

Query. `game.query.PhysicsCalcPositionInPlacementGroupSpace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### QueryPhysicsCastRayEntity

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `IsCheckSelf` | bool | fixed |  |
| `IsUseOriginalSystemuGroupID` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerEntities` | ?0xa498c0 | ? |  |
| `SubLayerEntities` | int | in |  |
| `IsNotSubLayerError` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `HitNormal` | vec3 | out |  |
| `HitMaterial` | int | out |  |
| `HitSubMaterial` | int | out |  |

### QueryPhysicsCastRayEntityNoMoveAnimal

Query. `game.query.PhysicsCastRayEntityNoMoveAnimal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerHitMaskEntity` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitOnlyGroundAndWater` |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPhysicsCastRigidBodyEntityToRigidBody

Query. `game.query.PhysicsCastRigidBodyEntityToRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `RigidBody` | ptr | out |  |

### QueryPhysicsCastShapeCombinedBodyEntity

Query. `game.query.PhysicsCastShapeCombinedBodyEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollectType` | int | fixed |  |
| `CheckStartPosContact` | bool | fixed |  |
| `VectorX` | vec3 | in |  |
| `VectorY` | vec3 | in |  |
| `VectorZ` | vec3 | in |  |
| `VectorPos` | vec3 | in |  |
| `StartOffset` | float | in |  |
| `EndOffset` | float | in |  |
| `IsSafeCheck` | bool | in | `1` |
| `IsEnableHitPlayer` | bool | in | `1` |
| `Mat34F` | ptr | out |  |
| `IsHit` | bool | out |  |
| `IsHitStartPos` | bool | out |  |
| `HitPosition` | vec3 | out |  |
| `HitCastPosition` | vec3 | out |  |

### QueryPhysicsCastShapeEntity

Query. `game.query.PhysicsCastShapeEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `IsCheckSelf` | bool | fixed |  |
| `RigidBodyForShape` | ptr | in |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerEntities` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `ThisLayerEntities` | [LayerEntity](../enums.md#layerentity) | in | `CustomReceiver` |
| `ThisSubLayerEntities` | int | in |  |
| `IsNotLayerDefaultError` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `HitRigidBody` | ptr | out |  |
| `HitPosition` | vec3 | out |  |
| `HitCastPosition` | vec3 | out |  |

### QueryPhysicsCastShapeEntitySphere

Query. `game.query.PhysicsCastShapeEntitySphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `IsCheckSelf` | bool | fixed |  |
| `Radius` | float | in |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerEntities` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `SelfLayer` | [LayerEntity](../enums.md#layerentity) | in | `NoHit` |
| `IsHit` | bool | out |  |
| `HitRigidBody` | ptr | out |  |
| `HitPosition` | vec3 | out |  |
| `HitCastPosition` | vec3 | out |  |

### QueryPhysicsCastZeroCylinderEntity

Query. `game.query.PhysicsCastZeroCylinderEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelfLayer` | int | fixed |  |
| `LayerHitMask` | int | fixed |  |
| `IsThroughSelf` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `ToEndPosVec` | vec3 | in |  |
| `Radius` | float | in |  |
| `IsEnableDebugDraw` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPhysicsCctCalcDirAxisRotateToTarget

Query. `game.query.PhysicsCctCalcDirAxisRotateToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateAxis` | vec3 | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryPhysicsCctCalcDirRotateToTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ForceTurnDir` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryPhysicsCctCalcDirRotateToTargetDir

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDir` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryPhysicsCctCalcDirRotateToTargetWithAngleY

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ForceTurnDir` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryPhysicsCctCalcDirRotateToTargetWithKeepThreshold

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ForceTurnDir` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryPhysicsCctCalcYRotateForward

Query. `game.query.PhysicsCctCalcYRotateForward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `YRot` | float | in |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsCctCheckAffordanceOnGround

Query. `game.query.PhysicsCctCheckAffordanceOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Affordance` | int | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsCctCheckFloatWater

Query. `game.query.PhysicsCctCheckFloatWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInWater` | bool | out |  |
| `IsInWaterEffective` | bool | out |  |
| `IsFloatingOn` | bool | out |  |

### QueryPhysicsCctCheckWallHit

Query. `game.query.PhysicsCctCheckWallHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WallAngleThreshold` | float | fixed |  |
| `IsHit` | bool | out |  |
| `ContactWallNormal` | vec3 | out |  |
| `ContactWallPoint` | vec3 | out |  |

### QueryPhysicsCctGetAngularVelocityRps

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocity` | vec3 | out |  |

### QueryPhysicsCctGetCurrentMoveStateType

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsCctGetCurrentMoveStateType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveStateType` | int | out |  |

### QueryPhysicsCctGetForwardDir

Query. `game.query.PhysicsCctGetForwardDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryPhysicsCctGetForwardSpeedMpf

Query. `game.query.PhysicsCctGetForwardSpeedMpf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMpf` | float | out |  |

### QueryPhysicsCctGetForwardSpeedMps

Query. `game.query.PhysicsCctGetForwardSpeedMps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMps` | float | out |  |

### QueryPhysicsCctGetGravity

Query. `game.query.PhysicsCctGetGravity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryPhysicsCctGetLinearVelocity

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | out |  |

### QueryPhysicsCctGetMoveUpDir

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveUpDir` | vec3 | out |  |

### QueryPhysicsCctGetSpeedRate

Query. `game.query.PhysicsCctGetSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardSpeedRate` | float | out |  |
| `SideSpeedRate` | float | out |  |
| `VerticalSpeedRate` | float | out |  |

### QueryPhysicsCctGetSurfaceVelocity

Query. `game.query.PhysicsCctGetSurfaceVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SurfaceVelocity` | vec3 | out |  |

### QueryPhysicsCctGetTargetPosFromAttention

Query. `game.query.PhysicsCctGetTargetPosFromAttention(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttentionTargetPos` | int | in |  |
| `Bool` | bool | out |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsCctGetWaterDepth

Query. `game.query.PhysicsCctGetWaterDepth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaterDepth` | float | out |  |

### QueryPhysicsCctGetWaterSurfaceHeight

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsCctGetWaterSurfaceHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHeightValid` | bool | out |  |
| `WaterSurfaceHeight` | float | out |  |

### QueryPhysicsCctGetWaterType

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsCctGetWaterType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInWater` | bool | out |  |
| `Material` | int | out |  |

### QueryPhysicsCctIsFalling

Query. `game.query.PhysicsCctIsFalling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FallResponseTime` | float | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsCctIsHitGrabbedByUltraHandActor

Query. `game.query.PhysicsCctIsHitGrabbedByUltraHandActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsCctIsHitTargetActor

Query. `game.query.PhysicsCctIsHitTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HitAllowAngle` | float | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryPhysicsCctIsInWaterfall

Query. `game.query.PhysicsCctIsInWaterfall(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsCctIsModelUnderWaterSurface

Query. `game.query.PhysicsCctIsModelUnderWaterSurface(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterDepth` | float | fixed |  |
| `Bool` | bool | out |  |

### QueryPhysicsCctIsNextBehaviorMode

Query. `game.query.PhysicsCctIsNextBehaviorMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BehaviorMode` | int | in |  |
| `IsEqual` | bool | out |  |

### QueryPhysicsCctIsOnGround

Query. `game.query.PhysicsCctIsOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnGround` | bool | out |  |

### QueryPhysicsCctIsPreLand

Query. `game.query.PhysicsCctIsPreLand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPreLand` | bool | out |  |

### QueryPhysicsCctIsTriggerOnGround

Query. `game.query.PhysicsCctIsTriggerOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsCheckContactCombinedBodyEntity

Query. `game.query.PhysicsCheckContactCombinedBodyEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckPlayer` | bool | in | `0` |
| `IsCheckCharacter` | bool | in | `0` |
| `IsHit` | bool | out |  |

### QueryPhysicsCheckContactPlayer

Query. `game.query.PhysicsCheckContactPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerHitMaskEntity` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitToBlockable` |
| `IsHit` | bool | out |  |

### QueryPhysicsConstraintIsGrounded

Query. `game.query.PhysicsConstraintIsGrounded(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsCreateSensorHitInfoFromContactPoint

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SesnorControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |
| `VoidPtr` | ptr | out |  |

### QueryPhysicsCreateSensorHitInfoFromEntityContact

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasEntity` | int | in |  |
| `SelfSubMaterial` | int | in |  |
| `HitToOnlyCharacter` | bool | in | `0` |
| `VoidPtr` | ptr | out |  |

### QueryPhysicsGetActorLinkOfConstraintTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | out |  |

### QueryPhysicsGetActorVelocity

Query. `game.query.PhysicsGetActorVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocity` | vec3 | out |  |
| `LinearVelocity` | vec3 | out |  |

### QueryPhysicsGetActorVelocityFromDisplacement

Query. `game.query.PhysicsGetActorVelocityFromDisplacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngularVelocity` | vec3 | out |  |
| `LinearVelocity` | vec3 | out |  |

### QueryPhysicsGetAngularVelocityInLocal

Query. `game.query.PhysicsGetAngularVelocityInLocal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsGetCharacterController

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CharacterController` | ptr | out |  |
| `CharacterControllerNotConst` | ptr | out |  |

### QueryPhysicsGetCharacterControllerUpdateRotateType

Query. `game.query.PhysicsGetCharacterControllerUpdateRotateType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AutoUpdateType` | int | out |  |

### QueryPhysicsGetCharacterGravityScale

Query. `game.query.PhysicsGetCharacterGravityScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryPhysicsGetCurrentMatterRigidBody

Query. `game.query.PhysicsGetCurrentMatterRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | out |  |

### QueryPhysicsGetDynamicsWorldGravity

Query. `game.query.PhysicsGetDynamicsWorldGravity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNormalizeOutput` | bool | fixed |  |
| `Gravity` | vec3 | out |  |

### QueryPhysicsGetFootIKResultWaistOffset

Query. `game.query.PhysicsGetFootIKResultWaistOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryPhysicsGetForwardDirY

Query. `game.query.PhysicsGetForwardDirY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForwardDirY` | vec3 | out |  |

### QueryPhysicsGetGroundHitPosEntity

Query. `game.query.PhysicsGetGroundHitPosEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckGroundObject` | bool | fixed |  |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `HitNormal` | vec3 | out |  |

### QueryPhysicsGetGroundOrWallNormal

Query. `game.query.PhysicsGetGroundOrWallNormal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSupported` | bool | out |  |
| `Normal` | vec3 | out |  |

### QueryPhysicsGetHorizontalSpeedToTarget

Query. `game.query.PhysicsGetHorizontalSpeedToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `Height` | float | in |  |
| `GravityScale` | float | in |  |
| `HorizontalVelocity` | vec3 | out |  |
| `PassingTime` | float | out |  |

### QueryPhysicsGetImpactIntensity

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsGetImpactIntensity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ImpactIntensity` | int | out |  |

### QueryPhysicsGetInWaterRate

Query. `game.query.PhysicsGetInWaterRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InWaterRate` | float | out |  |

### QueryPhysicsGetLaunchVelocityByAngle

Query. `game.query.PhysicsGetLaunchVelocityByAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `LaunchAngleRad` | float | in |  |
| `Gravity` | float | in |  |
| `LaunchVel` | vec3 | out |  |

### QueryPhysicsGetLaunchVelocityByHeight

Query. `game.query.PhysicsGetLaunchVelocityByHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `Height` | float | in |  |
| `Gravity` | float | in |  |
| `LaunchVel` | vec3 | out |  |

### QueryPhysicsGetLinearVelocityFromDisplacement

Query. `game.query.PhysicsGetLinearVelocityFromDisplacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryPhysicsGetMainRigidBody

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsGetMainRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MainBody` | ptr | out |  |

### QueryPhysicsGetMainRigidBodyBoundingBoxWorldCenter

Query. `game.query.PhysicsGetMainRigidBodyBoundingBoxWorldCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsGetMatterRigidBodyByName

Query. `game.query.PhysicsGetMatterRigidBodyByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Name` | string | in |  |
| `RigidBodyEntity` | ptr | out |  |

### QueryPhysicsGetNextPositionAndRotationFromRigidBodyEntity

Query. `game.query.PhysicsGetNextPositionAndRotationFromRigidBodyEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `NextPositionAndRotation` | ptr | out |  |

### QueryPhysicsGetOctarockBalloonCombinedMass

Query. `game.query.PhysicsGetOctarockBalloonCombinedMass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MassScale` | float | fixed |  |
| `MaxMass` | float | fixed |  |
| `mass` | float | out |  |
| `IsConnectRope` | bool | out |  |
| `IsBindObject` | bool | out |  |
| `forceScale` | float | out |  |

### QueryPhysicsGetPositionAndRotationByInputRigidBody

Query. `game.query.PhysicsGetPositionAndRotationByInputRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `LastPosition` | vec3 | out |  |
| `LastRotation` | ptr | out |  |
| `LastPositionAndRotation` | ptr | out |  |
| `NextPosition` | vec3 | out |  |
| `NextRotation` | ptr | out |  |
| `NextPositionAndRotation` | ptr | out |  |

### QueryPhysicsGetRagdollControllerRigidBodyByBodyName

Query. `game.query.PhysicsGetRagdollControllerRigidBodyByBodyName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyName` | string | in |  |
| `RigidBodyConst` | ptr | out |  |

### QueryPhysicsGetRigidBodyByControllerAndBodyName

Query. `game.query.PhysicsGetRigidBodyByControllerAndBodyName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |
| `RigidBody` | ptr | out |  |
| `RigidBodyConst` | ptr | out |  |
| `RigidBodyEntity` | ptr | out |  |
| `RigidBodySensor` | ptr | out |  |

### QueryPhysicsGetRigidBodyByControllerAndBodyNameOfActorHolder

Query. `game.query.PhysicsGetRigidBodyByControllerAndBodyNameOfActorHolder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | in | `0` |
| `ControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |
| `RigidBody` | ptr | out |  |
| `RigidBodyConst` | ptr | out |  |
| `RigidBodyEntity` | ptr | out |  |
| `RigidBodySensor` | ptr | out |  |

### QueryPhysicsGetRigidBodyCenterOfMassFromActorLink

Query. `game.query.PhysicsGetRigidBodyCenterOfMassFromActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `AliasEntity` | int | in |  |
| `CenterOfMassLocal` | vec3 | out |  |
| `CenterOfMassWorld` | vec3 | out |  |
| `IsSuccess` | bool | out |  |

### QueryPhysicsGetRigidBodyEntityByAlias

Query. `game.query.PhysicsGetRigidBodyEntityByAlias(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AliasEntity` | int | in |  |
| `RigidBodyEntity` | ptr | out |  |

### QueryPhysicsGetRigidBodyIsAddedToWorld

Query. `game.query.PhysicsGetRigidBodyIsAddedToWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsGetRigidBodyLastLayerEntity

Query. `game.query.PhysicsGetRigidBodyLastLayerEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `LayerEntity` | int | out |  |

### QueryPhysicsGetRigidBodyPosition

Query. `game.query.PhysicsGetRigidBodyPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `RigidBodyEntity` | ptr | in |  |
| `LastPosition` | vec3 | out |  |
| `NextPosition` | vec3 | out |  |

### QueryPhysicsGetRigidBodySensorByIndex

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | fixed |  |
| `RigidBodySensor` | ptr | out |  |

### QueryPhysicsGetRigidBodyType

Query. `game.query.PhysicsGetRigidBodyType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `IsCct` | bool | out |  |

### QueryPhysicsGetRigidBodyVelocity

Query. `game.query.PhysicsGetRigidBodyVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `RigidBodyEntity` | ptr | in |  |
| `LastLinearVelocity` | vec3 | out |  |
| `LastAngularVelocity` | vec3 | out |  |
| `NextLinearVelocity` | vec3 | out |  |
| `NextAngularVelocity` | vec3 | out |  |

### QueryPhysicsGetSensorRadius

Query. `game.query.PhysicsGetSensorRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | out |  |

### QueryPhysicsGetShapeCapsule

Query. `game.query.PhysicsGetShapeCapsule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `Radius` | float | out |  |
| `CenterA` | vec3 | out |  |
| `CenterB` | vec3 | out |  |

### QueryPhysicsGetShapeSphere

Query. `game.query.PhysicsGetShapeSphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `Radius` | float | out |  |
| `Center` | vec3 | out |  |

### QueryPhysicsGetSpeedAlongDirection

Query. `game.query.PhysicsGetSpeedAlongDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Direction` | vec3 | in |  |
| `Velocity` | vec3 | out |  |

### QueryPhysicsGetSubMaterialFromWaterInfo

Query. `game.query.PhysicsGetSubMaterialFromWaterInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubMaterial` | int | out |  |

### QueryPhysicsGetSupportSurfaceNormal

Query. `game.query.PhysicsGetSupportSurfaceNormal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSupported` | bool | out |  |
| `Normal` | vec3 | out |  |

### QueryPhysicsGetTrolleyNextPos

Query. `game.query.PhysicsGetTrolleyNextPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryPhysicsGetWaterDepthFromWaterInfo

Query. `game.query.PhysicsGetWaterDepthFromWaterInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaterDepth` | float | out |  |

### QueryPhysicsGolemGetPunchHitInfo

Query. `game.query.PhysicsGolemGetPunchHitInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `Radius` | float | in |  |
| `StartPos` | vec3 | in |  |
| `IsHit` | bool | out |  |
| `HitPosition` | vec3 | out |  |
| `HitNormal` | vec3 | out |  |
| `HitDynamicsMaterial` | int | out |  |

### QueryPhysicsHasConstraint

Query. `game.query.PhysicsHasConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBond` | bool | fixed |  |
| `RigidBody` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsHasLinkConstraint

Query. `game.query.PhysicsHasLinkConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasLinkConstraint` | bool | out |  |
| `HasAddedToWorldLinkConstraint` | bool | out |  |

### QueryPhysicsHasRigidBodyEntityContact

Query. `game.query.PhysicsHasRigidBodyEntityContact(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `Bool` | bool | out |  |
| `ContactPoint` | vec3 | out |  |
| `ContactNormal` | vec3 | out |  |

### QueryPhysicsHasTargetConstraintWithAnyOfBody

Query. `game.query.PhysicsHasTargetConstraintWithAnyOfBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `HasTargetConstraint` | bool | out |  |
| `HasSomeoneConstraint` | bool | out |  |

### QueryPhysicsIsActorMove

Query. `game.query.PhysicsIsActorMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMove` | bool | out |  |

### QueryPhysicsIsAnyEntityContactWithCharacter

Query. `game.query.PhysicsIsAnyEntityContactWithCharacter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactCollectionName` | string | in | `CoBody` |
| `IsContact` | bool | out |  |

### QueryPhysicsIsAnyEntityContactWithTarget

Query. `game.query.PhysicsIsAnyEntityContactWithTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `ContactCollectionName` | string | in | `CoBody` |
| `IsContact` | bool | out |  |

### QueryPhysicsIsAnyEntityOfAffinityContact

Query. `game.query.PhysicsIsAnyEntityOfAffinityContact(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetY` | float | in |  |
| `Affiliation` | int | in |  |
| `ContactCollectionName` | string | in | `CoBody` |
| `IsContact` | bool | out |  |

### QueryPhysicsIsAnyEntityOfWeakPointContactWithTarget

Query. `game.query.PhysicsIsAnyEntityOfWeakPointContactWithTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `IsContact` | bool | out |  |

### QueryPhysicsIsAnyHitEntity

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExceptUltraHand` | bool | fixed |  |
| `DirectivityImpulseCheck` | bool | fixed |  |
| `DirectivityImpulseCheckDir` | vec3 | fixed |  |
| `Bool` | bool | out |  |
| `TotalImpulse` | float | out |  |

### QueryPhysicsIsAnyHitEntityCheckLayer

Query. `game.query.PhysicsIsAnyHitEntityCheckLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Layer` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `ControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsAnyHitEntityCheckLayerHitMaskAndFilterUserShapeTagMask

Query. `game.query.PhysicsIsAnyHitEntityCheckLayerHitMaskAndFilterUserShapeTagMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |
| `IgnoreUserShapeTagMask` | string | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsAnyHitEntityCheckMaterial

Query. `game.query.PhysicsIsAnyHitEntityCheckMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `Material` | int | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsAnyHitLinkedSensorCheckLayer

Query. `game.query.PhysicsIsAnyHitLinkedSensorCheckLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `OtherSurfacePos` | vec3 | out |  |
| `Layer` | [LayerSensor](../enums.md#layersensor) | in | `Player` |

### QueryPhysicsIsAnyHitSensor

Query. `game.query.PhysicsIsAnyHitSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `OtherSurfacePos` | vec3 | out |  |

### QueryPhysicsIsAnyHitSensorCheckLayer

Query; reads its owner (an actor: `"player"`). `game.query.PhysicsIsAnyHitSensorCheckLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `OtherSurfacePos` | vec3 | out |  |
| `Layer` | [LayerSensor](../enums.md#layersensor) | in | `Player` |

### QueryPhysicsIsCctSupported

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FalseFrames` | float | fixed |  |
| `Bool` | bool | out |  |
| `Material` | int | out |  |
| `SubMaterial` | int | out |  |

### QueryPhysicsIsGroundHitEntity

Query. `game.query.PhysicsIsGroundHitEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckGroundObject` | bool | fixed |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsGroundHitNonDynamicEntity

Query. `game.query.PhysicsIsGroundHitNonDynamicEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |

### QueryPhysicsIsHitByGolemArm

Query. `game.query.PhysicsIsHitByGolemArm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |

### QueryPhysicsIsHitEntityAndFullyVelocityByContacted

Query. `game.query.PhysicsIsHitEntityAndFullyVelocityByContacted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FullySpeed` | float | in |  |
| `IsHitPlayerWithFullySpeed` | bool | out |  |
| `HitDegAngle` | float | out |  |

### QueryPhysicsIsHittingGround

Query. `game.query.PhysicsIsHittingGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |

### QueryPhysicsIsOnGroundMaterial

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FalseFrames` | float | fixed |  |
| `Bool` | bool | out |  |
| `Material` | int | out |  |
| `SubMaterial` | int | out |  |
| `Materials` | ?0xda5ea0 | ? |  |

### QueryPhysicsIsOnQuickSand

Query. `game.query.PhysicsIsOnQuickSand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsIsOnTargetContactSurfaceMaterial

Query. `game.query.PhysicsIsOnTargetContactSurfaceMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicsMaterial` | int | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsOnTrolleyRail

Query. `game.query.PhysicsIsOnTrolleyRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsIsPlayerHitEntity

Query. `game.query.PhysicsIsPlayerHitEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsIsPlayerHitEntityAndFullyVelocityByContacted

Query. `game.query.PhysicsIsPlayerHitEntityAndFullyVelocityByContacted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FullySpeed` | float | in |  |
| `IsHitPlayerWithFullySpeed` | bool | out |  |
| `HitDegAngle` | float | out |  |

### QueryPhysicsIsPlayerHitSensor

Query. `game.query.PhysicsIsPlayerHitSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactCollectionName` | string | in | `Attack` |
| `IsHit` | bool | out |  |

### QueryPhysicsIsRigidBodySensorHitToPlayer

Query. `game.query.PhysicsIsRigidBodySensorHitToPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsSensorHitToActor

Query. `game.query.PhysicsIsSensorHitToActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActor` | ptr | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsSensorHitToAimTerror

Query. `game.query.PhysicsIsSensorHitToAimTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsSensorHitToCombinedActorIncludeCircuitItem

Query. `game.query.PhysicsIsSensorHitToCombinedActorIncludeCircuitItem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsSensorHitToFigure

Query. `game.query.PhysicsIsSensorHitToFigure(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SesnorControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsSensorHitToPlayer

Query. `game.query.PhysicsIsSensorHitToPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsIsSensorHitToSpecificLayer

Query. `game.query.PhysicsIsSensorHitToSpecificLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerName` | string | in |  |
| `BodyName` | string | in |  |
| `Layer` | [LayerSensor](../enums.md#layersensor) | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsIsSpreadSupportActive

Query. `game.query.PhysicsIsSpreadSupportActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | out |  |

### QueryPhysicsIsTrigFallCharacterController

Query. `game.query.PhysicsIsTrigFallCharacterController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PrevLinearVelocity` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsMakeContactWithNewActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemorySec` | float | fixed |  |
| `HasNewContact` | bool | out |  |

### QueryPhysicsOutputLayerEntity

Query. `game.query.PhysicsOutputLayerEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerEntity` | int | fixed |  |

### QueryPhysicsOutputLayerSensor

Query. `game.query.PhysicsOutputLayerSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerSensor` | int | fixed |  |

### QueryPhysicsProjectileMotionInitialVelocityToTarget

Query. `game.query.PhysicsProjectileMotionInitialVelocityToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitialPosition` | vec3 | in |  |
| `InitialSpeed` | float | in |  |
| `Gravity` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `InitialVelocity` | vec3 | out |  |
| `CanReach` | bool | out |  |

### QueryPhysicsRayCastAsync

Query. `game.query.PhysicsRayCastAsync(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |
| `SelfLayer` | [LayerEntity](../enums.md#layerentity) | in | `CustomReceiver` |
| `SubLayerEntity` | int | in |  |
| `IsNotSetLayerError` | bool | in | `0` |
| `IsHitResultUpToDate` | bool | out |  |
| `IsHit` | bool | out |  |
| `Position` | vec3 | out |  |
| `Normal` | vec3 | out |  |

### QueryPhysicsRayCastDistanceToGround

Query. `game.query.PhysicsRayCastDistanceToGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnce` | bool | fixed |  |
| `IsIncludeWater` | bool | in | `0` |
| `IsOnlyGroundAndObjectAndWater` | bool | in | `0` |
| `RayLength` | float | in |  |
| `IsNoHitGroundObject` | bool | in | `0` |
| `IsRayHitGround` | bool | out |  |
| `DistanceToGround` | float | out |  |
| `GroundHeight` | float | out |  |
| `GroundHitPos` | vec3 | out |  |
| `GroundHitNormal` | vec3 | out |  |
| `HitMaterial` | int | out |  |
| `IsLastMotionStatic` | bool | out |  |

### QueryPhysicsRayCastDistanceToGroundFromPosition

Query. `game.query.PhysicsRayCastDistanceToGroundFromPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnce` | bool | fixed |  |
| `IsIncludeWater` | bool | in | `0` |
| `IsOnlyGroundAndObjectAndWater` | bool | in | `0` |
| `RayLength` | float | in |  |
| `IsNoHitGroundObject` | bool | in | `0` |
| `IsRayHitGround` | bool | out |  |
| `DistanceToGround` | float | out |  |
| `GroundHeight` | float | out |  |
| `GroundHitPos` | vec3 | out |  |
| `GroundHitNormal` | vec3 | out |  |
| `HitMaterial` | int | out |  |
| `IsLastMotionStatic` | bool | out |  |
| `Position` | vec3 | in |  |
| `YOffset` | float | in |  |

### QueryPhysicsRayCastDistanceToGroundFromPositionLayer

Query. `game.query.PhysicsRayCastDistanceToGroundFromPositionLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnce` | bool | fixed |  |
| `IsIncludeWater` | bool | in | `0` |
| `IsOnlyGroundAndObjectAndWater` | bool | in | `0` |
| `RayLength` | float | in |  |
| `IsNoHitGroundObject` | bool | in | `0` |
| `IsRayHitGround` | bool | out |  |
| `DistanceToGround` | float | out |  |
| `GroundHeight` | float | out |  |
| `GroundHitPos` | vec3 | out |  |
| `GroundHitNormal` | vec3 | out |  |
| `HitMaterial` | int | out |  |
| `IsLastMotionStatic` | bool | out |  |
| `Position` | vec3 | in |  |
| `YOffset` | float | in |  |
| `Layer` | [LayerEntity](../enums.md#layerentity) | in | `Object` |
| `SubLayer` | int | in |  |

### QueryPhysicsRayCastDistanceToTerrain

Query. `game.query.PhysicsRayCastDistanceToTerrain(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseMainRigidBodyCenterPos` | bool | fixed |  |
| `IsSetSelfLayer` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `RayLength` | float | in |  |
| `RayDir` | vec3 | in |  |
| `IsRayHitTerrain` | bool | out |  |
| `DistanceToTerrain` | float | out |  |

### QueryPhysicsRayCastEntity

Query. `game.query.PhysicsRayCastEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |
| `IsSetSelfLayer` | bool | in | `0` |
| `IsSetEnableHitOverlap` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `Position` | vec3 | out |  |
| `Normal` | vec3 | out |  |
| `Distance` | float | out |  |

### QueryPhysicsRayCastEntityHiddenKorokCheckRoofActor

Query. `game.query.PhysicsRayCastEntityHiddenKorokCheckRoofActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |
| `IsSetSelfLayer` | bool | in | `0` |
| `IsSetEnableHitOverlap` | bool | in | `0` |
| `IsHit` | bool | out |  |
| `Position` | vec3 | out |  |
| `Normal` | vec3 | out |  |
| `Distance` | float | out |  |

### QueryPhysicsRayCastFromShootableToTargetPos

Query. `game.query.PhysicsRayCastFromShootableToTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceMax` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsRayCastSmokeToTargetLookPos

Query. `game.query.PhysicsRayCastSmokeToTargetLookPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryPhysicsRayCastToDownwardCombinedBody

Query. `game.query.PhysicsRayCastToDownwardCombinedBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayLength` | float | in |  |
| `IsHit` | bool | out |  |

### QueryPhysicsRaycastIsHitDynamicActor

Query. `game.query.PhysicsRaycastIsHitDynamicActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetSelfLayer` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsRaycastIsHitMiasmaRock

Query. `game.query.PhysicsRaycastIsHitMiasmaRock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetSelfLayer` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPos` | vec3 | in |  |
| `Bool` | bool | out |  |

### QueryPhysicsRaycastWaterSurfaceInDownwardFromPosition

Query. `game.query.PhysicsRaycastWaterSurfaceInDownwardFromPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShowDebugInfo` | bool | fixed |  |
| `IsTargetAllWater` | bool | fixed |  |
| `IsSetSelfLayer` | bool | fixed |  |
| `Position` | vec3 | in |  |
| `RayLength` | float | in |  |
| `DynamicMaterial` | int | in |  |
| `IsRayHitWaterSurface` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPhysicsRigidBodyEntityGetMass

Query. `game.query.PhysicsRigidBodyEntityGetMass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `LastMass` | float | out |  |
| `NextMass` | float | out |  |

### QueryPhysicsRigidBodyGetCenterOfMassLocal

Query. `game.query.PhysicsRigidBodyGetCenterOfMassLocal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyConst` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsRigidBodyGetCenterOfMassWorld

Query. `game.query.PhysicsRigidBodyGetCenterOfMassWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |
| `Vector` | vec3 | out |  |

### QueryPhysicsRigidBodyGetShape

Query. `game.query.PhysicsRigidBodyGetShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeName` | string | out |  |

### QueryPhysicsRigidBodyGetWaterDepth

Query. `game.query.PhysicsRigidBodyGetWaterDepth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `WaterDepth` | float | out |  |

### QueryPhysicsRigidBodyGetWaterType

Query. `game.query.PhysicsRigidBodyGetWaterType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBodyEntity` | ptr | in |  |
| `IsInWater` | bool | out |  |
| `Material` | int | out |  |

### QueryPhysicsRigidBodyIsGroundHit

Query. `game.query.PhysicsRigidBodyIsGroundHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckGroundObject` | bool | fixed |  |
| `GroundAngle` | float | in |  |
| `IsGroundHit` | bool | out |  |

### QueryPhysicsRopeGetIdxCurrentTailNode

Query. `game.query.PhysicsRopeGetIdxCurrentTailNode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | out |  |

### QueryPhysicsRopeGetIdxCutOffByAtk

Query. `game.query.PhysicsRopeGetIdxCutOffByAtk(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | out |  |
| `HitDir` | vec3 | out |  |
| `NeedCutOff` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryPhysicsRopeGetIdxCutOffByChm

Query. `game.query.PhysicsRopeGetIdxCutOffByChm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | out |  |
| `NeedCutOff` | bool | out |  |
| `IsBurning` | bool | out |  |

### QueryPhysicsRopeGetLastConnectedTargetBody

Query. `game.query.PhysicsRopeGetLastConnectedTargetBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Head` | ptr | out |  |
| `Tail` | ptr | out |  |
| `HeadPivotLocalMatrix` | ptr | out |  |
| `TailPivotLocalMatrix` | ptr | out |  |
| `IsConnectedGround` | bool | out |  |
| `IsBothConnected` | bool | out |  |

### QueryPhysicsRopeIsCut

Query. `game.query.PhysicsRopeIsCut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPhysicsSearchSafePosNearControlStick

Query. `game.query.PhysicsSearchSafePosNearControlStick(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetZ` | float | fixed |  |
| `IsOnlyCircuitItem` | bool | in | `0` |
| `Bool` | bool | out |  |
| `SafePos` | vec3 | out |  |
| `TargetPos` | vec3 | out |  |

### QueryPhysicsShapeCastWater

Query. `game.query.PhysicsShapeCastWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeCastRadius` | float | in |  |
| `CheckWaterMaterial` | bool | in | `0` |
| `OverwritePos` | vec3 | in |  |
| `Position` | vec3 | out |  |
| `IsExistWaterAround` | bool | out |  |

### QueryPhysicsZombieObstacleSearch

Query. `game.query.PhysicsZombieObstacleSearch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RayOffset` | vec3 | in |  |
| `IsFound` | bool | out |  |
| `FoundActor` | ptr | out |  |
