<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Calc

69 nodes, by name. How to call them: [the nodes](README.md).

### CalcCaveMasterNum

Query. `game.query.CalcCaveMasterNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DependenceLocation` | string | in |  |
| `DefeatNum` | int | out |  |
| `AllNum` | int | out |  |

### CalcCaveWellNum

Query. `game.query.CalcCaveWellNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VisitNum` | int | out |  |
| `AllNum` | int | out |  |

### ExecuteCalcHorablinHangingBattleProhibitReason

Execute. `game.execute.CalcHorablinHangingBattleProhibitReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ProhibitThould` | float | in |  |
| `ProhibitDeselectThould` | float | in |  |
| `NoTargetUpperCeilingThould` | float | in |  |

### ExecuteCalcNavMeshMoveForSpeed

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSpeed` | float | fixed |  |
| `RotSpeed` | float | fixed |  |
| `AccRate` | float | fixed |  |
| `IsCheckCliff` | bool | fixed |  |

### ExecuteCalcTargetInaccessibleReason

Execute. `game.execute.CalcTargetInaccessibleReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteCalcTargetPosWhenAnimalMoveAroundTarget

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartRange` | float | in |  |
| `EndRange` | float | in |  |
| `ChangeRangeRate` | float | in |  |
| `TurnTimeBase` | float | in |  |
| `TurnTimeRand` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `GoalPos` | vec3 | out |  |

### OneShotCalcDamageBossRito

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CalcDamageBossRito(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Damage` | int | in | `0` |

### OneShotCalcPictureBookCompleteRate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CalcPictureBookCompleteRate(params?, owner?)`.

### OneShotCalcPictureBookRegisteredEnemyNum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CalcPictureBookRegisteredEnemyNum(params?, owner?)`.

### OneShotCalcShopTradeItemPaymentMaterialTotalNum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CalcShopTradeItemPaymentMaterialTotalNum(params?, owner?)`.

### QueryCalcActorToTargetDir

Query. `game.query.CalcActorToTargetDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZ` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetDir` | vec3 | out |  |
| `Dist` | float | out |  |

### QueryCalcAppearPos

Query. `game.query.CalcAppearPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AllowDistRatio` | float | fixed |  |
| `GroundCheckLength` | float | fixed |  |
| `CheckPlayerHeight` | float | fixed |  |
| `BasePos` | vec3 | in |  |
| `BaseRot` | ptr | in |  |
| `PerceptionDataList` | ptr | in |  |
| `Dist` | float | in |  |
| `Slot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `AppearPos` | vec3 | out |  |
| `AppearRot` | ptr | out |  |
| `isValid` | bool | out |  |
| `ReserveKey` | int | out |  |

### QueryCalcAssasinSeniorFloaterObstacle

Query. `game.query.CalcAssasinSeniorFloaterObstacle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryCalcAssassinMiddleWarpEscapePos

Query. `game.query.CalcAssassinMiddleWarpEscapePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dist` | float | in |  |
| `SideDist` | float | in |  |
| `Pos` | vec3 | out |  |

### QueryCalcAttachChemicalMatrix

Query. `game.query.CalcAttachChemicalMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `BoneAxis` | vec3 | in |  |
| `BaseAngleDeg` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `IsForward` | bool | in | `0` |
| `IsValidMatrix` | bool | out |  |
| `Matrix` | ptr | out |  |

### QueryCalcAttackGraveTargetPos

Query. `game.query.CalcAttackGraveTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Pos` | vec3 | out |  |
| `CheckProofPos` | vec3 | out |  |
| `BasePos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryCalcCannonAngularVelocity

Query. `game.query.CalcCannonAngularVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | int | in | `0` |
| `BaseAbsAngularVelocity` | float | out |  |
| `CannonAbsAngularVelocity` | float | out |  |

### QueryCalcClampMapping

Query. `game.query.CalcClampMapping(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Min` | float | in |  |
| `Max` | float | in |  |
| `Input` | float | in |  |
| `Ratio` | float | out |  |

### QueryCalcCorrctTargetRotationKeeseStrafe

Query. `game.query.CalcCorrctTargetRotationKeeseStrafe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPriorityRight` | bool | fixed |  |
| `TargetRotation` | ptr | in |  |
| `TargetPos` | vec3 | in |  |
| `CorrectAngle` | float | in |  |
| `OffsetY` | float | in |  |
| `Distance` | float | in |  |
| `Mat33f` | ptr | out |  |

### QueryCalcCreateScrapBeePos

Query. `game.query.CalcCreateScrapBeePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryCalcDefeatHonorTargetRestNum

Query. `game.query.CalcDefeatHonorTargetRestNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDefeatHonor` | string | in |  |
| `TargetRestNum` | int | out |  |

### QueryCalcDirRotateToTargetBase

Query. `game.query.CalcDirRotateToTargetBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateAngularSpeed` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachingThreshold` | float | in |  |
| `RotateDirToTarget` | vec3 | out |  |
| `ReachedToTarget` | bool | out |  |

### QueryCalcDungeonBossGoronEnclosureAttackPos

Query. `game.query.CalcDungeonBossGoronEnclosureAttackPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootRange` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `MaxShootNum` | int | in | `0` |
| `CurrentShootNum` | int | in | `0` |
| `TargetVel` | vec3 | in |  |
| `BombHeight` | float | in |  |
| `PlacementMode` | int | in |  |
| `IsPossibleShoot` | bool | out |  |
| `ShootPos` | vec3 | out |  |

### QueryCalcDungeonBossGoronShootVel

Query. `game.query.CalcDungeonBossGoronShootVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootRangeAngle` | float | fixed |  |
| `ShootNum` | int | fixed |  |
| `CurrentShootNum` | int | fixed |  |
| `ShootRotRandOffset` | float | fixed |  |
| `ShootRangeOffset` | float | fixed |  |
| `ShootRangeRandOffset` | float | fixed |  |
| `ShootRangeBaseOffset` | float | fixed |  |
| `LaunchAngle` | float | fixed |  |
| `LaunchAngleRand` | float | fixed |  |
| `IsScatterMode` | bool | fixed |  |
| `ShootRangeSide` | float | fixed |  |
| `ShootRangeSideRandomOffset` | float | fixed |  |
| `IsRotateVel` | bool | in | `1` |
| `TargetPos` | vec3 | in |  |
| `BoneName` | string | in | `Spine_2` |
| `ShootVel` | vec3 | out |  |

### QueryCalcEnokidaPicPosOnSignboard

Query. `game.query.CalcEnokidaPicPosOnSignboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccess` | bool | out |  |
| `EnokidaPicPos` | vec3 | out |  |
| `CameraPos` | vec3 | out |  |

### QueryCalcFishFrontDirFOrSwimming

Query. `game.query.CalcFishFrontDirFOrSwimming(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CC_Forward` | vec3 | in |  |
| `TargetDir` | vec3 | in |  |
| `AngleSpeed` | float | in |  |
| `Vector` | vec3 | out |  |

### QueryCalcForActorToTargetVectorModule

Query. `game.query.CalcForActorToTargetVectorModule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XZOnly` | bool | fixed |  |
| `TargetSlot` | int | fixed |  |
| `Dir` | vec3 | out |  |
| `Dist` | float | out |  |
| `targetpos` | vec3 | out |  |

### QueryCalcFreeMoveBank

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BankAngleMax` | float | fixed |  |
| `LimitMoveAngle4Bank` | float | fixed |  |
| `AngleSpeed` | float | fixed |  |
| `TargetDir` | vec3 | in |  |
| `ForwardDir` | vec3 | out |  |
| `UpDir` | vec3 | out |  |

### QueryCalcGroundAttackLookPos

Query. `game.query.CalcGroundAttackLookPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxUphillCorrectDegree` | float | fixed |  |
| `MaxUphillCorrectHeight` | float | fixed |  |
| `MinCorrectLength` | float | fixed |  |
| `IsValidTarget` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `LOSLength` | float | in |  |
| `RayOffsetZ` | float | in |  |
| `RayLength` | float | in |  |
| `LookPos` | vec3 | out |  |
| `IsHitGround` | bool | out |  |
| `HitGroundPos` | vec3 | out |  |
| `RayStartPos` | vec3 | out |  |
| `BaseLookPos` | vec3 | out |  |

### QueryCalcGuardKeepDir

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LerpRatio` | float | in |  |
| `Dir` | vec3 | out |  |
| `AngleSpeed` | vec3 | out |  |

### QueryCalcImpulseFromSensorHit

Query. `game.query.CalcImpulseFromSensorHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ImpulseCorrection` | float | fixed |  |
| `LinearImpulse` | vec3 | out |  |
| `AngularInpulse` | vec3 | out |  |
| `ImpulsePoint` | vec3 | out |  |

### QueryCalcInitializeBeamTargetPosForDrakeGerudoBoss

Query. `game.query.CalcInitializeBeamTargetPosForDrakeGerudoBoss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartAttackPosRatio` | float | fixed |  |
| `MaxDistStartAttackPosAndTarget` | float | fixed |  |
| `ChaseSpeedMpf` | vec3 | fixed |  |
| `ChaseSpeedFrameMax` | int | fixed |  |
| `IsStartAttackPosMyHeight` | bool | fixed |  |
| `IsStartAttackPosMyHeightWhenUnderTarget` | bool | fixed |  |
| `ShootPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `BeamInitialTargetPos` | vec3 | out |  |

### QueryCalcInterruptAction

Query. `game.query.CalcInterruptAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUseLastActionVerb` | bool | in | `0` |
| `ActionVerb` | int | out |  |

### QueryCalcIsSageNearingWalk

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `IsWalk` | bool | out |  |

### QueryCalcJumpSpeedAndPredictTimeByHeight

Query. `game.query.CalcJumpSpeedAndPredictTimeByHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `JumpHeight` | float | in |  |
| `Speed` | float | out |  |
| `PredictTime` | float | out |  |

### QueryCalcKeyCrystalDungeonStateHashMurMur3

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DungeonState` | string | in |  |
| `IsEnable` | bool | out |  |
| `MurMur3Hash` | ptr | out |  |

### QueryCalcKnockBackVelFromDamageTypeAndKnockBackInt

Query. `game.query.CalcKnockBackVelFromDamageTypeAndKnockBackInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KnockBackVelSmallWeaponWeak` | float | in |  |
| `KnockBackVelSmallWeaponStrong` | float | in |  |
| `KnockBackVelLargeWeaponStrong` | float | in |  |
| `KnockBackVelLargeWeaponWeak` | float | in |  |
| `KnockBackVelThrustWeaponWeak` | float | in |  |
| `KnockBackVelThrustWeaponLarge` | float | in |  |
| `KnockBackSpd` | float | out |  |

### QueryCalcLifeLevel

Query. `game.query.CalcLifeLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Level` | int | out |  |

### QueryCalcLockOnDoFParam

Query. `game.query.CalcLockOnDoFParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraEntity` | ptr | in |  |
| `NearLockOnExecuterFNumber` | float | in |  |
| `NearLockOnTargetFNumber` | float | in |  |
| `Distance` | float | out |  |
| `FNumber` | float | out |  |

### QueryCalcLookPosCamUpAlignActorXZ

Query. `game.query.CalcLookPosCamUpAlignActorXZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseAngleDeg` | float | in |  |
| `OffsetUpperAngleDeg` | float | in |  |
| `Position` | vec3 | out |  |

### QueryCalcMeanderDir

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Width` | float | in |  |
| `AngSpeed` | float | in |  |
| `BaseMoveSpeed` | float | in |  |
| `DesireDir` | vec3 | out |  |

### QueryCalcNeedKorokNutsNumForExpandPouch

Query. `game.query.CalcNeedKorokNutsNumForExpandPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | int | in |  |
| `ExpandNum` | int | in | `0` |
| `NeedNum` | int | out |  |

### QueryCalcNewLogTargetIndex

Query. `game.query.CalcNewLogTargetIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContentIndex` | int | out |  |
| `LogIndex` | int | out |  |
| `IsNeedSlide` | bool | out |  |

### QueryCalcPosRelativeToEnableBattleTargetsAveragePos

Query. `game.query.CalcPosRelativeToEnableBattleTargetsAveragePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnXZPlane` | bool | fixed |  |
| `AllTargetsAveragePos` | vec3 | out |  |
| `DirToAllTargetsAveragePos` | vec3 | out |  |
| `LengthToAllTargetsAveragePos` | float | out |  |
| `DiffYToAllTargetsAveragePos` | float | out |  |

### QueryCalcPredictJumpMoveSpeedByHV

Query. `game.query.CalcPredictJumpMoveSpeedByHV(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnEnter` | bool | fixed |  |
| `Horizonal` | float | in |  |
| `Height` | float | in |  |
| `Speed` | float | out |  |
| `PredictTime` | float | out |  |

### QueryCalcQuadrupedLookAtPos

Query. `game.query.CalcQuadrupedLookAtPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `LimitAngle` | float | in |  |
| `LookAtPos` | vec3 | out |  |
| `DesiredVelocity` | vec3 | out |  |

### QueryCalcRagdollReactionRotate

Query. `game.query.CalcRagdollReactionRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerType` | int | in |  |
| `LastAttackerPos` | vec3 | in |  |
| `LastAttackerVel` | vec3 | in |  |
| `LastAttacker` | ptr | in |  |
| `AttackerBasePos` | vec3 | out |  |
| `AttackDir` | vec3 | out |  |

### QueryCalcRelativeMatrix

Query. `game.query.CalcRelativeMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Base` | ptr | in |  |
| `Target` | ptr | in |  |
| `RelativeMatrix` | ptr | out |  |

### QueryCalcRotKeepRotate

Query. `game.query.CalcRotKeepRotate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RotRate` | float | in |  |
| `FinAngle` | float | in |  |
| `Dir` | vec3 | out |  |
| `isRotEnd` | bool | out |  |
| `Velocity` | vec3 | out |  |

### QueryCalcRupeeRabitRot

Query. `game.query.CalcRupeeRabitRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ToVector` | vec3 | in |  |
| `Mat33F` | ptr | out |  |

### QueryCalcSageFollowASRate

Query. `game.query.CalcSageFollowASRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamKey` | string | fixed |  |
| `TargetSpeed` | float | in |  |
| `TargetDist` | float | in |  |
| `ExtendKey` | string | in |  |
| `SlowDist` | float | in |  |
| `SlowRate` | float | in |  |
| `Limit` | float | in |  |
| `Rate` | float | out |  |

### QueryCalcSageFollowSlowRate

Query. `game.query.CalcSageFollowSlowRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `TargetPosForMovement` |
| `SlowStartAngle` | float | in |  |
| `SlowAngle` | float | in |  |
| `MaxSlowRate` | float | in |  |
| `NearSlowAngle` | float | in |  |
| `NearSlowDist` | float | in |  |
| `Rate` | float | out |  |

### QueryCalcSageSideWalkParam

Query. `game.query.CalcSageSideWalkParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `targetDir` | vec3 | in |  |
| `SideSpacePos` | vec3 | out |  |
| `IsSpace` | bool | out |  |
| `CanFastStrafe` | bool | out |  |

### QueryCalcSleepBoneMatrix

Query. `game.query.CalcSleepBoneMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GroundCheckOffsetHead` | vec3 | in |  |
| `GroundCheckOffsetRight` | vec3 | in |  |
| `GroundNormal` | vec3 | out |  |
| `GroundInclineX` | float | out |  |
| `GroundInclineZ` | float | out |  |

### QueryCalcStringHashMurMur3

Query. `game.query.CalcStringHashMurMur3(params?, owner?)`.

### QueryCalcSubsAngleRotAxisZ

Query. `game.query.CalcSubsAngleRotAxisZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcXZ` | bool | fixed |  |
| `Pos` | vec3 | in |  |
| `Rot` | ptr | in |  |
| `TargetPos` | vec3 | in |  |
| `SubsAngle` | vec3 | out |  |
| `Len` | float | out |  |
| `Axis` | vec3 | out |  |

### QueryCalcSubsRideController

Query. `game.query.CalcSubsRideController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FrontDist` | float | fixed |  |
| `RotAng` | float | in |  |
| `Rot` | float | out |  |
| `FrontPos` | vec3 | out |  |
| `IsRotate` | bool | out |  |
| `RidableDir` | vec3 | out |  |

### QueryCalcSubsTrans

Query. `game.query.CalcSubsTrans(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `dtUse` | bool | fixed |  |
| `XZDist` | bool | fixed |  |
| `OldPos` | vec3 | in |  |
| `NewPos` | vec3 | in |  |
| `Dist` | float | out |  |

### QueryCalcSubsTwoVecAngleXZ

Query. `game.query.CalcSubsTwoVecAngleXZ(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `SubsAngle` | float | out |  |
| `Dir` | int | out |  |
| `SubsAngleSigned` | float | out |  |

### QueryCalcSunazarashiSledDistance

Query. `game.query.CalcSunazarashiSledDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | out |  |

### QueryCalcTargetAngleSubs

Query. `game.query.CalcTargetAngleSubs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZ` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `AngleRad` | float | out |  |
| `AngleDeg` | float | out |  |

### QueryCalcTargetAngleSubsWithY

Query. `game.query.CalcTargetAngleSubsWithY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `AngleRad` | float | out |  |
| `AngleDeg` | float | out |  |

### QueryCalcTargetPosNotUsePathfindingLOSStrafe

Query. `game.query.CalcTargetPosNotUsePathfindingLOSStrafe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLOSAllSuccess` | bool | in | `0` |
| `LOSFurthestHitPos` | vec3 | in |  |
| `MoveDirectionBase` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |

### QueryCalcTargetPosNotUsePathfindingLOSWalkBackwards

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLOSAllSuccess` | bool | in | `0` |
| `LOSFurthestHitPos` | vec3 | in |  |
| `OriginalTargetPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |

### QueryCalcTargetVectorOnPlane

Query. `game.query.CalcTargetVectorOnPlane(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShowDebugInfo` | bool | fixed |  |
| `PlaneNormal` | vec3 | in |  |
| `PlanePos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `TargetVectorOnPlane` | vec3 | out |  |

### QueryCalcVertivalVector

Query. `game.query.CalcVertivalVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `TargetRot` | ptr | in |  |
| `Dir` | vec3 | out |  |

### QueryCalcWallMimicBoneMatrix

Query. `game.query.CalcWallMimicBoneMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HeadMatrix` | ptr | out |  |
| `TailMatrix` | ptr | out |  |

### QueryCalcWeakPointFromTarget

Query. `game.query.CalcWeakPointFromTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `Position` | vec3 | out |  |
| `isValid` | bool | out |  |

### QueryCalcZonauCommonCalcHeadSafePos

Query. `game.query.CalcZonauCommonCalcHeadSafePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HeadPos` | vec3 | out |  |
| `IsCorrectHeadPos` | bool | out |  |
