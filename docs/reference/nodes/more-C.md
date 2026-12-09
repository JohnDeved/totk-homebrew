<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-C

211 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteCalculateAverageVec3f

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | vec3 | in |  |
| `Result` | vec3 | out |  |

### ExecuteCanonMotionPostCalc

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteCaravanWagonSetupWheel

Execute. `game.execute.CaravanWagonSetupWheel(params?, owner?)`.

### ExecuteCaravanWagonSteeringConstraintControl

Execute; reads its owner (an actor: `"player"`). `game.execute.CaravanWagonSteeringConstraintControl(params?, owner?)`.

### ExecuteCaravanWagonUpdate

Execute. `game.execute.CaravanWagonUpdate(params?, owner?)`.

### ExecuteCarryBoxRequestSetDependencyAndGetInfo

Execute. `game.execute.CarryBoxRequestSetDependencyAndGetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |
| `ActorsNum` | int | out |  |
| `CarriedFairyNum` | int | out |  |

### ExecuteCartControlPostCalc

Execute. refused: it has member objects its constructor makes.

### ExecuteCartFlyWheelMotionControl

Execute. `game.execute.CartFlyWheelMotionControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnState` | bool | out |  |

### ExecuteCartModelControl

Execute. `game.execute.CartModelControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WheelBoneName` | string | fixed |  |
| `RotateSpeed` | float | out |  |
| `LinearVelocityWheelDir` | vec3 | out |  |
| `ValidRotSpeedWheelNum` | int | out |  |

### ExecuteCaveAreaBgm

Execute. `game.execute.CaveAreaBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AreaBgmName` | string | in |  |
| `LocationName` | string | in |  |
| `IsEnable` | bool | in |  |

### ExecuteCaveMasterBulletAI

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitVel` | vec3 | in |  |

### ExecuteCaveMasterCorrectPosition

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CorrectFrame` | float | fixed |  |
| `IsDebugDraw` | bool | fixed |  |

### ExecuteCaveMasterDublicateSafetyCheck

Execute. `game.execute.CaveMasterDublicateSafetyCheck(params?, owner?)`.

### ExecuteCaveSpotBgmRequest

Execute. `game.execute.CaveSpotBgmRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpotBgmName` | string | in |  |
| `IsEnableSpotBgm` | string | in |  |

### ExecuteCctChangeMassWhileUpdate

Execute. `game.execute.CctChangeMassWhileUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mass` | float | in |  |

### ExecuteCctFlyMovement

Execute. refused: it has member objects its constructor makes.

### ExecuteCctSetVelocityToMove

Execute. `game.execute.CctSetVelocityToMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `leaveSetZero` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteCctStickGround

Execute. `game.execute.CctStickGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RaycastDistance` | float | fixed |  |

### ExecuteCctWaitUntilLanding

Execute; reads its owner (an actor: `"player"`). `game.execute.CctWaitUntilLanding(params?, owner?)`.

### ExecuteChallengeChainRing

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OrbitSpeed` | float | fixed |  |
| `RingLifeTime` | float | fixed |  |

### ExecuteCharaconMotionPropertyKinematic

Execute; reads its owner (an actor: `"player"`). `game.execute.CharaconMotionPropertyKinematic(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLeaveReturn` | bool | fixed |  |

### ExecuteChargeBowMain

Execute; reads its owner (an actor: `"player"`). `game.execute.ChargeBowMain(params?, owner?)`.

### ExecuteChaserControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |

### ExecuteCheckDroppedInWater

Execute. `game.execute.CheckDroppedInWater(params?, owner?)`.

### ExecuteChuchuChemicalControl

Execute. `game.execute.ChuchuChemicalControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DownTime` | float | fixed |  |
| `ChemicalDownRequestType` | int | in | `-1` |
| `ContinueStep` | int | in | `0` |
| `ContinueFrame` | float | in |  |
| `Step` | int | out |  |
| `Frame` | float | out |  |

### ExecuteChuchuChemicalDown

Execute. `game.execute.ChuchuChemicalDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Attacked` | bool | in | `0` |
| `DownTime` | float | in |  |
| `PlayWait` | bool | in | `1` |
| `IsContinue` | bool | in | `0` |
| `ContinueStep` | int | in | `-1` |
| `ContinueFrame` | float | in |  |
| `Step` | int | out |  |
| `Frame` | float | out |  |

### ExecuteChuchuJellyStateSelect

Execute. `game.execute.ChuchuJellyStateSelect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableShoot` | bool | in | `0` |

### ExecuteChuchuTackle

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ChemicalType` | [ChemicalType](../enums.md#chemicaltype) | in | `Normal` |
| `TackleHeight` | float | in |  |
| `TackleOffset` | float | in |  |
| `HighJump` | float | in |  |
| `Damage` | int | in | `0` |
| `MinSpeed` | float | in |  |
| `MaxSpeed` | float | in |  |
| `ReduceRatio` | float | in |  |
| `ReduceMin` | float | in |  |
| `ReduceMax` | float | in |  |

### ExecuteCircleWipeFadeAnimationPlay

Execute. `game.execute.CircleWipeFadeAnimationPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventFadeWipeAnim` | int | in |  |

### ExecuteCircuitCheckPointDelayHitVFR

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DelayFrame` | float | fixed |  |

### ExecuteClearActorsAroundAnchor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |
| `Height` | float | in |  |
| `IsExcludePlacedAroundAnchor` | bool | in | `0` |

### ExecuteCloseMessageDialog

Execute. `game.execute.CloseMessageDialog(params?, owner?)`.

### ExecuteCloseScreen

Execute. `game.execute.CloseScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### ExecuteCloseStaffRollIfNecessary

Execute. `game.execute.CloseStaffRollIfNecessary(params?, owner?)`.

### ExecuteClothAttackReaction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollidableName` | string | in | `Collidable_Attack` |
| `CollidableBoneName` | string | in | `Attack` |
| `CollidableSpeed` | float | in |  |
| `CollidableActiveTime` | float | in |  |

### ExecuteClothEnableGround

Execute. `game.execute.ClothEnableGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Position` | vec3 | in |  |
| `Normal` | vec3 | in |  |

### ExecuteClothEnableTimeFactorEffect

Execute. `game.execute.ClothEnableTimeFactorEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimeFactor` | float | in |  |
| `GracityFactor` | float | in |  |

### ExecuteClothGroundReaction

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollidableName` | string | in | `Collidable_Ground_1` |
| `CollidableBoneName` | string | in | `Ground_1` |
| `GroundOffset` | float | in |  |
| `MoveSpeed` | float | in |  |
| `UseResetPos` | bool | in | `0` |
| `ResetPos` | vec3 | in |  |

### ExecuteClothGroundSettingFromCct

Execute; reads its owner (an actor: `"player"`). `game.execute.ClothGroundSettingFromCct(params?, owner?)`.

### ExecuteClothRequestExtraWind

Execute. `game.execute.ClothRequestExtraWind(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `Speed` | float | in |  |

### ExecuteClothRequestExtraWindTransition

Execute. `game.execute.ClothRequestExtraWindTransition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `AzimuthStart` | float | in |  |
| `AzimuthEnd` | float | in |  |
| `ElevationStart` | float | in |  |
| `ElevationEnd` | float | in |  |
| `SpeedStart` | float | in |  |
| `SpeedEnd` | float | in |  |
| `TransitionFrame` | float | in |  |
| `Loop` | bool | in | `0` |

### ExecuteCloudMove

Execute. refused: it has member objects its constructor makes.

### ExecuteCloudPlacementArea

Execute; reads its owner (an actor: `"player"`). `game.execute.CloudPlacementArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CloudPlacementType` | int | in |  |
| `IsThunder` | bool | in | `0` |

### ExecuteCloudRestrictedArea

Execute; reads its owner (an actor: `"player"`). `game.execute.CloudRestrictedArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CloudRestrictedType` | int | in |  |

### ExecuteCombinedActorIntegrator

Execute. `game.execute.CombinedActorIntegrator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PreCalc` | bool | in |  |
| `PostCalc` | bool | in |  |
| `PostSensor` | bool | in |  |

### ExecuteCompassBeamConnectionEffect

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `RaycastDist` | float | in |  |

### ExecuteConditionHoldDefrostSpeedRate

Execute. `game.execute.ConditionHoldDefrostSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rate` | float | in |  |

### ExecuteControlAreaMergeDynamicTar

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteControlCaveLoD

Execute. `game.execute.ControlCaveLoD(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ResolutionNear` | float | in |  |
| `ResolutionFar` | float | in |  |

### ExecuteControlCombinedVehicle

Execute. `game.execute.ControlCombinedVehicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VerticalInput` | float | in |  |
| `HorizontalInput` | float | in |  |
| `RollYawRatio` | float | in |  |
| `PitchAngleMax` | float | in |  |
| `PitchAngleMin` | float | in |  |
| `RollAngleMax` | float | in |  |
| `RollAngleMin` | float | in |  |

### ExecuteControlCombinedVehicleByEnemy

Execute. `game.execute.ControlCombinedVehicleByEnemy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VerticalInput` | float | in |  |
| `HorizontalInput` | float | in |  |
| `YUpAccelEnable` | bool | in | `0` |
| `YawVelMax` | float | in |  |
| `YawTargetVelDamping` | float | in |  |
| `EnableZeroVelocityYaw` | bool | in | `0` |
| `EnableControlRoll` | bool | in | `0` |
| `EnableControlPitch` | bool | in | `0` |
| `WheelVehicle` | bool | in | `0` |

### ExecuteControlCombinedVehicleForwardBackInput

Execute. `game.execute.ControlCombinedVehicleForwardBackInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BackStartAngle` | float | fixed |  |
| `BackStartRadius` | float | fixed |  |
| `BackEndAngle` | float | fixed |  |
| `BackEndRadius` | float | fixed |  |
| `VerticalInput` | float | in |  |
| `HorizontalInput` | float | in |  |
| `MoveOutput` | float | out |  |

### ExecuteControlHingeMotorObject

Execute. `game.execute.ControlHingeMotorObject(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HingeConstraintName` | string | in |  |
| `IsSetPositiveMotor` | bool | in |  |
| `RotateAngle` | float | in |  |
| `RotateSpeed` | float | in |  |
| `IsChangeStaticIfStartPos` | bool | in |  |
| `IsBlocked` | bool | out |  |
| `RotateReached` | bool | out |  |
| `ReverseRotateReached` | bool | out |  |

### ExecuteControlSliderMotorObject

Execute. `game.execute.ControlSliderMotorObject(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SliderConstraintName` | string | in |  |
| `IsSetPositiveMotor` | bool | in | `1` |
| `MoveLength` | float | in |  |
| `MoveSpeed` | float | in |  |
| `ReachedThreshold` | float | in |  |
| `IsChangeStaticIfStartPos` | bool | in | `0` |
| `IsDisableImpactPlayer` | bool | in | `0` |
| `IsBlocked` | bool | out |  |
| `MoveReached` | bool | out |  |
| `BackMoveReached` | bool | out |  |

### ExecuteControlStickActivationControl

Execute. `game.execute.ControlStickActivationControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |
| `IsActive` | bool | out |  |

### ExecuteControlStickCalcAutoPilotInput

Execute. `game.execute.ControlStickCalcAutoPilotInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredDir` | vec3 | in |  |
| `DesiredHeightError` | float | in |  |
| `IsAvoidObstacle` | bool | in | `0` |
| `ObstacleCheckRadius` | float | in |  |
| `ObstacleCheckLength` | float | in |  |
| `ObstacleCheckSideAngle` | float | in |  |
| `ObstacleSideCheckLength` | float | in |  |
| `DirKp` | float | in |  |
| `DirKi` | float | in |  |
| `DirKd` | float | in |  |
| `HeightKp` | float | in |  |
| `HeightKi` | float | in |  |
| `HeightKd` | float | in |  |
| `CanBack` | bool | in | `0` |
| `SideInputMaxRadius` | float | in |  |
| `SpinTurnMode` | bool | in | `0` |
| `LineOfSightCheckForwardOffset` | float | in |  |
| `LineOfSightCheckBackOffset` | float | in |  |
| `StableMoveOnForwardInput` | float | in |  |
| `ChangeBackPenetrateLength` | float | in |  |
| `MaxCurveFrontPenetrateLength` | float | in |  |
| `TargetPosition` | vec3 | in |  |
| `ForwardInput` | float | out |  |
| `SideInput` | float | out |  |

### ExecuteControlStickPlayTiltedSound

Execute. `game.execute.ControlStickPlayTiltedSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VerticalInput` | float | in |  |
| `HorizontalInput` | float | in |  |

### ExecuteControlStickUpdateOnOffInfo

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### ExecuteControllerRumbleWithASEvent

Execute. `game.execute.ControllerRumbleWithASEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Partial` | string | in |  |
| `SmallRumbleCall` | string | in |  |
| `MiddleRumbleCall` | string | in |  |
| `LargeRumbleCall` | string | in |  |
| `ReduceDist` | float | in |  |
| `ReduceGain` | float | in |  |

### ExecuteConvertTerrainTextureNameToIndex

Execute. `game.execute.ConvertTerrainTextureNameToIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TextureName` | string | in |  |
| `S32` | int | out |  |

### ExecuteCookSetControl

Execute. `game.execute.CookSetControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VelocityMax` | float | fixed |  |
| `IsActive` | bool | in | `0` |

### ExecuteCopyFigureInfoFromAlbum

Execute. `game.execute.CopyFigureInfoFromAlbum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelectedIndex` | int | in | `-1` |
| `CopyDstIndex` | int | out |  |

### ExecuteCounterBoolInStopParam

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Param` | float | in |  |
| `ParamRand` | float | in |  |
| `StopParam` | float | in |  |
| `StopParamRand` | float | in |  |
| `IsStop` | bool | in | `0` |

### ExecuteCraftSignboardMoveNpcAfterAddSupport

Execute. `game.execute.CraftSignboardMoveNpcAfterAddSupport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NpcPos` | vec3 | in |  |

### ExecuteCraftSignboardNpc

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChecking` | bool | out |  |
| `IsFIrstFrameStable` | bool | out |  |
| `IsPlayFaceActBillboard` | bool | out |  |

### ExecuteCraftSignboardPartsReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteCraftSignboardResetChemical

Execute. `game.execute.CraftSignboardResetChemical(params?, owner?)`.

### ExecuteCraftSignboardTestNpc

Execute. `game.execute.CraftSignboardTestNpc(params?, owner?)`.

### ExecuteCraftSignboardTestNpcOnEvent

Execute. `game.execute.CraftSignboardTestNpcOnEvent(params?, owner?)`.

### ExecuteCreateFigure

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `-1` |
| `Pos` | vec3 | in |  |
| `Rot` | vec3 | in |  |

### ExecuteCreateFloatingWaterSwitchAS

Execute. `game.execute.CreateFloatingWaterSwitchAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartToCreate` | bool | in | `0` |

### ExecuteCreateSunazarashiOnAnchor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WithSled` | bool | in | `0` |
| `AnchorActorName` | string | in |  |
| `AnchorInstanceName` | string | in |  |

### ExecuteCreateWakkaCharm

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnchorActorName` | string | in |  |
| `AnchorInstanceName` | string | in |  |

### ExecuteCstmHouseCtrlReqDeathAllActorInBldAreaExceptHouseUnit

Execute. `game.execute.CstmHouseCtrlReqDeathAllActorInBldAreaExceptHouseUnit(params?, owner?)`.

### ExecuteCstmHouseCtrlReqDeathAllActorInRspwnAreaExceptHouseUnit

Execute. `game.execute.CstmHouseCtrlReqDeathAllActorInRspwnAreaExceptHouseUnit(params?, owner?)`.

### ExecuteCutLowTree

Execute. `game.execute.CutLowTree(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CutRadius` | float | in |  |

### OneShotCarryBoxRequestClearDependency

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CarryBoxRequestClearDependency(params?, owner?)`.

### OneShotCarryBoxSetCookingLocRootRotateAngle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CarryBoxSetCookingLocRootRotateAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableRotate` | bool | in | `0` |

### OneShotCaveMarkerEnableCaveMarker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CaveMarkerEnableCaveMarker(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableAreaID` | int | in | `0` |

### OneShotCaveMasterMedalDeadAfter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CaveMasterMedalDeadAfter(params?, owner?)`.

### OneShotCaveMasterRequestDeathBullets

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CaveMasterRequestDeathBullets(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotCctSetForceDisableUpdateWorldMtxBeforeExecTracking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CctSetForceDisableUpdateWorldMtxBeforeExecTracking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotChallengeProgressNextStep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChallengeProgressNextStep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `IsIgnoreCompletedChallenge` | bool | in | `0` |
| `IsIgnoreChallengeProgressUI` | bool | in | `0` |

### OneShotChallengeSetStep

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChallengeSetStep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `ChallengeStep` | string | in |  |
| `IsIgnoreCompletedChallenge` | bool | in | `0` |
| `IsIgnoreChallengeProgressUI` | bool | in | `0` |

### OneShotChllengeMgrSetIsShowSheikahCameraTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChllengeMgrSetIsShowSheikahCameraTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `ActorName` | string | in |  |

### OneShotClearAllExcludeGameDataInOrderedBranch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearAllExcludeGameDataInOrderedBranch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneShotClearEnemyMessageData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearEnemyMessageData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClearMessageType` | int | in |  |

### OneShotClearIsNeedOpenAtRequest

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearIsNeedOpenAtRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### OneShotClearIsNeedOpenAtRequestFromScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearIsNeedOpenAtRequestFromScale(params?, owner?)`.

### OneShotClearMemoryShortageFlags

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearMemoryShortageFlags(params?, owner?)`.

### OneShotClearPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchType` | int | in |  |

### OneShotClearSlotInfoAndResetTracked

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClearSlotInfoAndResetTracked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotCloseCompanionLifePartsScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseCompanionLifePartsScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDirect` | bool | in | `1` |

### OneShotCloseDoCommand

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseDoCommand(params?, owner?)`.

### OneShotCloseExStaminaGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseExStaminaGauge(params?, owner?)`.

### OneShotCloseGameTitleLogo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseGameTitleLogo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CloseOrder` | int | in |  |
| `IntervalFrame` | float | in |  |

### OneShotCloseGuideForOwnedHorseList

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseGuideForOwnedHorseList(params?, owner?)`.

### OneShotClosePlacementShopInfoByName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClosePlacementShopInfoByName(params?, owner?)`.

### OneShotCloseScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsDirect` | bool | in | `0` |

### OneShotCloseShopInfoPartsScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CloseShopInfoPartsScreen(params?, owner?)`.

### OneShotClothSetEnableCollidable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClothSetEnableCollidable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `CollidableName` | string | in |  |

### OneShotClothSetEnableGround

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ClothSetEnableGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotCombinedActorRemoveBond

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CombinedActorRemoveBond(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotCommonInterruptAncientWeaponDie

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CommonInterruptAncientWeaponDie(params?, owner?)`.

### OneShotConditionRequestDefrost

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionRequestDefrost(params?, owner?)`.

### OneShotConditionRequestHealElectricShock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionRequestHealElectricShock(params?, owner?)`.

### OneShotConditionSetHidingInGround

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetHidingInGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotConditionSetNoTrigConfusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetNoTrigConfusion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotConditionSetNoTrigSightDown

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetNoTrigSightDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotConditionSetTemporaryNoBurning

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetTemporaryNoBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotConditionSetTemporaryNoConduct

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetTemporaryNoConduct(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotConditionSetTemporaryNoGustSmash

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetTemporaryNoGustSmash(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotConditionSetTemporaryNoLightShock

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetTemporaryNoLightShock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotConnectBSAActorBancBossVihicle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConnectBSAActorBancBossVihicle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `RequestedID` | ptr | in |  |

### OneShotControlStickSetFirstVelocity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ControlStickSetFirstVelocity(params?, owner?)`.

### OneShotControllerRumble

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ControllerRumble(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RumbleCall` | string | in |  |
| `Length` | float | in |  |

### OneShotConvTargetToShooter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConvTargetToShooter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsUpdateFromActorLink` | bool | in | `0` |

### OneShotConversionPouchContentAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConversionPouchContentAll(params?, owner?)`.

### OneShotCooking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.Cooking(params?, owner?)`.

### OneShotCookingServe

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CookingServe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaterialActorName1` | string | in |  |
| `MaterialActorName2` | string | in |  |
| `MaterialActorName3` | string | in |  |
| `MaterialActorName4` | string | in |  |
| `MaterialActorName5` | string | in |  |
| `BloodyMoonEffect` | bool | in | `0` |
| `SuperSuccessHappen` | bool | in | `1` |

### OneShotCorrectPlacement

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CorrectPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamKey` | string | in |  |

### OneShotCraftSignboardNpcDeath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CraftSignboardNpcDeath(params?, owner?)`.

### OneShotCraftSignboardPartsSender

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CraftSignboardPartsSender(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MsgType` | int | in |  |

### OneShotCraftSignboardSetNoRespawn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CraftSignboardSetNoRespawn(params?, owner?)`.

### OneShotCreateSmoke

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CreateSmoke(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NumSmoke` | int | fixed |  |
| `SmokeDist` | float | fixed |  |
| `ActorFileName` | string | in |  |
| `RequestPos` | vec3 | in |  |

### OneShotCtrlGuideSetIsEnebleInEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CtrlGuideSetIsEnebleInEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### QueryCakcSageAttackRatio

Query. `game.query.CakcSageAttackRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mult` | float | in |  |
| `Ratio` | float | out |  |
| `Add` | int | out |  |

### QueryCalGerdoElevatorASFrame

Query. `game.query.CalGerdoElevatorASFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorPos` | vec3 | in |  |
| `MaxPos` | vec3 | in |  |
| `InitFrame` | float | in |  |
| `Frame` | float | out |  |

### QueryCalGerdoElevatorStepPos

Query. `game.query.CalGerdoElevatorStepPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxPos` | vec3 | out |  |
| `MinPos` | vec3 | out |  |

### QueryCalculateZonauSensorLookPos

Query. `game.query.CalculateZonauSensorLookPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Direction` | vec3 | in |  |
| `LookHeight` | float | in |  |
| `LookPos` | vec3 | out |  |

### QueryCalculateZonauSensorSearchHeight

Query. `game.query.CalculateZonauSensorSearchHeight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetFromGround` | float | in |  |
| `RayCastStartPosHeightOffset` | float | in |  |
| `RayCastEndPosHeightOffset` | float | in |  |
| `SearchHeight` | float | out |  |

### QueryCanGroupOrderGround

Query. `game.query.CanGroupOrderGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CanOrder` | bool | out |  |

### QueryCanOrderReceiveStatus

Query. `game.query.CanOrderReceiveStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CanReceive` | bool | out |  |

### QueryCannonBallIsExplosion

Query. `game.query.CannonBallIsExplosion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoExplosionOnDynamic` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryCastActorIdToS32

Query. `game.query.CastActorIdToS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | ptr | in |  |
| `Output` | int | out |  |

### QueryCastS32ToActorId

Query. `game.query.CastS32ToActorId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input` | int | in | `0` |
| `Output` | ptr | out |  |

### QueryCaveMasterCalcEscapePos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckSafeArea` | bool | fixed |  |
| `IsCheckInCave` | bool | fixed |  |
| `IsSecondCheckWhenNearTarget` | bool | fixed |  |
| `IsDrawRayCastDebug` | bool | fixed |  |
| `IsDrawRayCastDebugSafeCheck` | bool | fixed |  |
| `IsDebugSecondMove` | bool | fixed |  |
| `IsDebugVstats` | bool | fixed |  |
| `FarThDistance` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `MovePos` | vec3 | out |  |
| `HitNormal` | vec3 | out |  |
| `IsValidNext` | bool | out |  |
| `NextMovePos` | vec3 | out |  |
| `NextHitNormal` | vec3 | out |  |
| `CanFoundCavePos` | bool | out |  |

### QueryCaveMasterCalcShootParam

Query. `game.query.CaveMasterCalcShootParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ConsiderDistanceMin` | float | in |  |
| `ConsiderDistanceMax` | float | in |  |
| `ShootSpeed` | float | in |  |
| `ShootSpeedMax` | float | in |  |
| `ShootNumMin` | int | in | `0` |
| `ShootNumMax` | int | in | `0` |
| `FrontShootSpeedRate` | float | in |  |
| `SideShootSpeed` | float | out |  |
| `FrontShootSpeed` | float | out |  |
| `ShootRangeRate` | float | out |  |
| `ShootNum` | int | out |  |

### QueryCctCalcDirAndSpeedAvoidPerception

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoidFire` | bool | in | `0` |
| `IsAvoidAimTerror` | bool | in | `0` |
| `NumMaxAvoid` | int | fixed |  |
| `XZSpacingDist` | float | fixed |  |
| `IgnoreHeightDifference` | float | fixed |  |
| `IgnoreAngleToDesiredForward` | float | fixed |  |
| `AvoidVectorAddRatio` | float | fixed |  |
| `AvoidVecMultiSpeedRatio` | float | fixed |  |
| `DesiredForward` | vec3 | in |  |
| `DesiredSpeed` | float | in |  |
| `ResultForward` | vec3 | out |  |
| `IsAvoid` | bool | out |  |
| `TryAvoidAimTerror` | bool | out |  |
| `IsHitWallOrCliff` | bool | out |  |

### QueryCctCalcDirAndSpeedAvoidPerceptionAir

Query. `game.query.CctCalcDirAndSpeedAvoidPerceptionAir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoidFire` | bool | in |  |
| `IsAvoidAimTerror` | bool | in |  |
| `TargetPos` | vec3 | in |  |
| `DesiredSpeed` | float | in |  |
| `Forward` | vec3 | out |  |

### QueryCctCalcDirAndSpeedAvoidPerceptionBase

Query. `game.query.CctCalcDirAndSpeedAvoidPerceptionBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoidFire` | bool | in | `0` |
| `IsAvoidAimTerror` | bool | in | `0` |

### QueryCctCalcDirAndSpeedAvoidPerceptionHorablin

Query. `game.query.CctCalcDirAndSpeedAvoidPerceptionHorablin(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvoidFire` | bool | in | `0` |
| `IsAvoidAimTerror` | bool | in | `0` |
| `NumMaxAvoid` | int | fixed |  |
| `XZSpacingDist` | float | fixed |  |
| `IgnoreAngleToDesiredForward` | float | fixed |  |
| `DesiredForward` | vec3 | in |  |
| `NeedAvoidRequest` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryCctCalcFrameReduceLinearVelocity

Query. `game.query.CctCalcFrameReduceLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReachedSpeed` | float | fixed |  |
| `ReduceRate` | float | in |  |
| `Speed` | float | in |  |
| `ReduceFrame` | float | out |  |
| `TotalDistance` | float | out |  |

### QueryCctHasRagdollController

Query. `game.query.CctHasRagdollController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCctHitRigidBodyIsStatic

Query. `game.query.CctHitRigidBodyIsStatic(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStatic` | bool | out |  |

### QueryCctIsSinkingInLava

Query. `game.query.CctIsSinkingInLava(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LavaAbyssSinkLength` | float | fixed |  |
| `Bool` | bool | out |  |

### QueryChaseSpeedVFR

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeOutSpeedToMps` | bool | fixed |  |
| `CurSpeedMpf` | float | in |  |
| `TargetSpeedMpf` | float | in |  |
| `StepSpeedMpf` | float | in |  |
| `Speed` | float | out |  |
| `IsReached` | bool | out |  |

### QueryCheckActorName

Query. `game.query.CheckActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryCheckBeeHomeAlive

Query. `game.query.CheckBeeHomeAlive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBeeAlive` | bool | out |  |
| `IsBond` | bool | out |  |

### QueryCheckBoneEnemyPartsInTarget

Query. `game.query.CheckBoneEnemyPartsInTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetInfo` | ptr | in |  |
| `IsSameActor` | bool | out |  |
| `IsHeadActor` | bool | out |  |
| `IsArmActor` | bool | out |  |
| `IsLifted` | bool | out |  |
| `TimingOfLostTargetHead` | bool | out |  |

### QueryCheckCaravanWagonHasRoof

Query. `game.query.CheckCaravanWagonHasRoof(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCheckClearAvoidConditionByDropWhirlingWavesKeyCrystal

Query. `game.query.CheckClearAvoidConditionByDropWhirlingWavesKeyCrystal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AvoidAreaRaduis` | float | in |  |
| `AvoidActionYDistanceToPlayer` | float | in |  |
| `AvoidActionXZDistanceToPlayer` | float | in |  |
| `IsClear` | bool | out |  |
| `IsClearDistanceToPlayer` | bool | out |  |
| `IsClearDropState` | bool | out |  |
| `IsClearPosToWhirlingWaves` | bool | out |  |
| `IsClearAvoidArea` | bool | out |  |

### QueryCheckCliffRayCast

Query. `game.query.CheckCliffRayCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableDebugDraw` | bool | fixed |  |
| `EnableWaterCheck` | bool | fixed |  |
| `CheckPos` | vec3 | in |  |
| `CheckPosGrondDist` | float | in |  |
| `CliffHeight` | float | in |  |
| `CheckDir` | vec3 | in |  |
| `CheckDist` | float | in |  |
| `IsCliff` | bool | out |  |

### QueryCheckCliffWithLOS

Query. `game.query.CheckCliffWithLOS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckDistance` | float | fixed |  |
| `IsCheckBackward` | bool | fixed |  |
| `SetCheckDirection` | bool | fixed |  |
| `CheckDirection` | vec3 | in |  |
| `CharacterType` | int | in |  |
| `IsCliff` | bool | out |  |
| `HitPos` | vec3 | out |  |
| `FinalPos` | vec3 | out |  |

### QueryCheckCurrentBancWorkPath

Query. `game.query.CheckCurrentBancWorkPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BancWorkPath` | string | in |  |
| `Bool` | bool | out |  |

### QueryCheckDamageAttrFromExternalDamageCalculator

Query. `game.query.CheckDamageAttrFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageAttr` | int | in |  |
| `IsOnAttr` | bool | out |  |

### QueryCheckDamageElementsFromExternalDamageCalculator

Query. `game.query.CheckDamageElementsFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Elements` | int | in |  |
| `IsOnElements` | bool | out |  |

### QueryCheckDirInOutWater

Query. `game.query.CheckDirInOutWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLength` | float | in |  |
| `IsOut` | bool | out |  |
| `CheckDir` | vec3 | out |  |
| `CheckPos` | vec3 | out |  |
| `CheckDir` | vec3 | in |  |

### QueryCheckDuringBloodyMoon

Query. `game.query.CheckDuringBloodyMoon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isIgnoreEventCondition` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryCheckEnableStartKeyCrystalDemo

Query. `game.query.CheckEnableStartKeyCrystalDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCheckHasManifactureArmor

Query. `game.query.CheckHasManifactureArmor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCheckIfAttachmentSubTypeContainsSpecifiedEffect

Query. `game.query.CheckIfAttachmentSubTypeContainsSpecifiedEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `SubType` | [SubType](../enums.md#subtype) | in | `Fan` |
| `IsContained` | bool | out |  |

### QueryCheckIsAnyOtherHouseUnitInHorseRoom

Query. `game.query.CheckIsAnyOtherHouseUnitInHorseRoom(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExsist` | bool | out |  |

### QueryCheckIsMaxRegisteredHorseNum

Query. `game.query.CheckIsMaxRegisteredHorseNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCheckIsOwnedHorseAssociated

Query. `game.query.CheckIsOwnedHorseAssociated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidden` | bool | in | `0` |
| `CheckDistance` | float | in |  |
| `HorseType` | int | out |  |
| `IsAssociated` | bool | out |  |

### QueryCheckIsWildHorseAssociated

Query. `game.query.CheckIsWildHorseAssociated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckDistance` | float | in |  |
| `HorseType` | int | out |  |
| `IsAssociated` | bool | out |  |

### QueryCheckOnMimicableGround

Query. `game.query.CheckOnMimicableGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCheckPerceiveLevel

Query. `game.query.CheckPerceiveLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `PerceiveLevel` | int | in | `0` |
| `IsEqual` | bool | out |  |

### QueryCheckPerceptionDataActor

Query. `game.query.CheckPerceptionDataActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `ActorId` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryCheckSellResult

Query. `game.query.CheckSellResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelectedItemStateInShop` | int | out |  |

### QueryCheckStuckOnSomething

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStuck` | bool | out |  |

### QueryCheckTime

Query. `game.query.CheckTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hour` | int | in | `0` |
| `Minute` | int | in | `0` |
| `CompareOparator` | [CompareOperator](../enums.md#compareoperator) | in | `Equal` |
| `Bool` | bool | out |  |

### QueryChecmicalGetState

Query. `game.query.ChecmicalGetState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBurning` | bool | out |  |
| `IsBurnt` | bool | out |  |
| `IsExplode` | bool | out |  |
| `IsFrozen` | bool | out |  |

### QueryChllengeMgrIsShowSheikahCameraTarget

Query. `game.query.ChllengeMgrIsShowSheikahCameraTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `ActorName` | string | in |  |
| `Bool` | bool | out |  |

### QueryChosenPictureActorAlreadyCreated

Query. `game.query.ChosenPictureActorAlreadyCreated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SelectedIndex` | int | in | `-1` |
| `Bool` | bool | out |  |

### QueryClampAngleVectorBase

Query. `game.query.ClampAngleVectorBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseVector` | vec3 | in |  |
| `TargetVector` | vec3 | in |  |
| `Output` | vec3 | out |  |

### QueryClampAngleVectorDeg

Query. `game.query.ClampAngleVectorDeg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseVector` | vec3 | in |  |
| `TargetVector` | vec3 | in |  |
| `Output` | vec3 | out |  |
| `MinX` | float | in |  |
| `MaxX` | float | in |  |
| `MinY` | float | in |  |
| `MaxY` | float | in |  |

### QueryClampTargetPosWithinAngle

Query. `game.query.ClampTargetPosWithinAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleMinDeg` | float | fixed |  |
| `AngleMaxDeg` | float | fixed |  |
| `TargetPos` | vec3 | in |  |
| `BasePos` | vec3 | in |  |
| `Result` | vec3 | out |  |

### QueryCompareGameDataFloat

Query. `game.query.CompareGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataA` | string | in |  |
| `GameDataB` | string | in |  |
| `Operator` | [CompareOperator](../enums.md#compareoperator) | in |  |
| `Bool` | bool | out |  |

### QueryCompareGameDataInt

Query. `game.query.CompareGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataA` | string | in |  |
| `GameDataB` | string | in |  |
| `Operator` | [CompareOperator](../enums.md#compareoperator) | in |  |
| `Bool` | bool | out |  |

### QueryConditionAttackUpLvCold

Query. `game.query.ConditionAttackUpLvCold(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackUpLv` | int | out |  |

### QueryConditionAttackUpLvHeat

Query. `game.query.ConditionAttackUpLvHeat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackUpLv` | int | out |  |

### QueryConditionAttackUpLvThunderRain

Query. `game.query.ConditionAttackUpLvThunderRain(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackUpLv` | int | out |  |

### QueryConditionCheckChemicalAffiliation

Query. `game.query.ConditionCheckChemicalAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalAffiliation` | [ChemicalAffiliation](../enums.md#chemicalaffiliation) | in | `Natural` |
| `Bool` | bool | out |  |

### QueryConditionGetMiasmaLevel

Query. `game.query.ConditionGetMiasmaLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MiasmaLevel` | int | out |  |

### QueryConditionIsBurning

Query. `game.query.ConditionIsBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryConditionIsConfusion

Query. `game.query.ConditionIsConfusion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryConditionIsConfusionThisActor

Query. `game.query.ConditionIsConfusionThisActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryConditionIsElectricShock

Query. `game.query.ConditionIsElectricShock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsElectricShock` | bool | out |  |

### QueryConditionIsEnableBurning

Query. `game.query.ConditionIsEnableBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableBurning` | bool | out |  |

### QueryConditionIsFrozen

Query; reads its owner (an actor: `"player"`). `game.query.ConditionIsFrozen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFrozen` | bool | out |  |

### QueryConditionIsFrozenInIce

Query. `game.query.ConditionIsFrozenInIce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFrozenInIce` | bool | out |  |

### QueryConditionIsLightShock

Query. `game.query.ConditionIsLightShock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLightShock` | bool | out |  |

### QueryConditionIsSightDown

Query. `game.query.ConditionIsSightDown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSightDown` | bool | out |  |

### QueryConditionIsTrigInactivateChemical_ByWeakChemical

Query. `game.query.ConditionIsTrigInactivateChemical_ByWeakChemical(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConditionChmObjIndex` | int | in | `0` |
| `IsTrig` | bool | out |  |

### QueryConditionIsTrigLightningDamageSage

Query. `game.query.ConditionIsTrigLightningDamageSage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryConditionIsWet

Query. `game.query.ConditionIsWet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWet` | bool | out |  |

### QueryConditionIsWetDamage

Query. `game.query.ConditionIsWetDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWetDamage` | bool | out |  |

### QueryConnectedByBondConstraint

Query. `game.query.ConnectedByBondConstraint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLimitActor` | bool | in | `0` |
| `ActorName` | string | in |  |
| `IsCheckAdjustPoint` | bool | in | `0` |
| `AdjustPointIndexSelf` | int | in | `0` |
| `AdjustPointIndexTarget` | int | in | `0` |
| `Bool` | bool | out |  |

### QueryConnectedRail

Query; reads its owner (an actor: `"player"`). `game.query.ConnectedRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConnected` | bool | out |  |

### QueryContactShadow

Query. `game.query.ContactShadow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactShadow` | bool | out |  |

### QueryControllerGetMask

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerIndex` | int | in | `0` |
| `ControllerUserName` | string | in |  |
| `ControllerHoldMask` | ptr | out |  |
| `ControllerReleaseMask` | ptr | out |  |
| `ControllerRepeatMask` | ptr | out |  |
| `ControllerTrigMask` | ptr | out |  |
| `ControllerTrigWithRepeatMask` | ptr | out |  |

### QueryControllerGetStick

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerIndex` | int | in | `0` |
| `ControllerUserName` | string | in |  |
| `LeftStick` | ptr | out |  |
| `RightSitck` | ptr | out |  |

### QueryControllerTrigMaskChecker

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerTrigMask` | ptr | in |  |
| `TrigA` | bool | out |  |
| `TrigB` | bool | out |  |
| `TrigX` | bool | out |  |
| `TrigY` | bool | out |  |
| `TrigL` | bool | out |  |
| `TrigR` | bool | out |  |
| `TrigZL` | bool | out |  |
| `TrigZR` | bool | out |  |
| `TrigPlus` | bool | out |  |
| `TrigMinus` | bool | out |  |
| `TrigUp` | bool | out |  |
| `TrigDown` | bool | out |  |
| `TrigLeft` | bool | out |  |
| `TrigRight` | bool | out |  |
| `TrigLSPush` | bool | out |  |
| `TrigRSPush` | bool | out |  |

### QueryCraftSignboardCalcPosOnClearEvent

Query. `game.query.CraftSignboardCalcPosOnClearEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SweepOutCenter` | vec3 | out |  |
| `PlayerPos` | vec3 | out |  |
| `PlayerLookAtPos` | vec3 | out |  |
| `NpcPos` | vec3 | out |  |

### QueryCraftSignboardIsCompleteAll

Query. `game.query.CraftSignboardIsCompleteAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCompleteAll` | bool | out |  |

### QueryCraftSignboardIsMinorThreat

Query. `game.query.CraftSignboardIsMinorThreat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMinorThreat` | bool | out |  |

### QueryCraftSignboardIsNpcDead

Query. `game.query.CraftSignboardIsNpcDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDead` | bool | out |  |

### QueryCraftSignboardIsPlayerValidPos

Query. `game.query.CraftSignboardIsPlayerValidPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Height` | float | in |  |
| `Radius` | float | in |  |
| `IsValid` | bool | out |  |

### QueryCraftSignboardTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `TargetActor` | ptr | out |  |
| `IsSuccess` | bool | out |  |

### QueryCreatorPositionCalculatorgetPosition

Query. `game.query.CreatorPositionCalculatorgetPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | int | in |  |
| `Pos` | vec3 | out |  |
| `IsValue` | bool | out |  |
