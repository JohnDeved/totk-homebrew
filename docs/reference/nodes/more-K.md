<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-K

54 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteKeepStandingPosture

Execute. `game.execute.KeepStandingPosture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RigidBody` | ptr | in |  |

### ExecuteKeeseSwarmEscapeByRail

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceEnd` | float | fixed |  |
| `Speed` | float | fixed |  |
| `AcendSpeed` | float | fixed |  |
| `EscapeFrame` | float | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteKeeseSwarmFadeOutToCave

Execute. `game.execute.KeeseSwarmFadeOutToCave(params?, owner?)`.

### ExecuteKeeseSwarmReturnToHomePosByRail

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceEnd` | float | fixed |  |
| `Speed` | float | fixed |  |
| `AcendSpeed` | float | fixed |  |
| `TargetPos` | vec3 | in |  |

### ExecuteKeeseSwarmRoam

Execute. `game.execute.KeeseSwarmRoam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RoamRadius` | float | in |  |
| `Speed` | float | in |  |
| `CenterPos` | vec3 | in |  |
| `HeightOffset` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |

### ExecuteKeyCrystalChangeToKeyStone

Execute. refused: it has member objects its constructor makes.

### ExecuteKnockBackDungeonBossZonauForceWallHit

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InitVelocity` | float | in |  |
| `InitVelocityToPlayer` | float | in |  |
| `WallDistance` | float | in |  |
| `Ratio` | float | in |  |
| `IsWallHit` | bool | out |  |

### ExecuteKohgaGolemAnyMessageSend

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | int | in |  |
| `Width` | float | in |  |

### ExecuteKohgaGolemBeamMtrixBind

Execute. `game.execute.KohgaGolemBeamMtrixBind(params?, owner?)`.

### ExecuteKohgaGolemBeamWitdh

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseTime` | float | in |  |
| `BaseWaitTime` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `NearLen` | float | in |  |
| `NearSpeedRate` | float | in |  |
| `BaseTime_Quarter` | float | in |  |
| `BaseWaitTime_Quarter` | float | in |  |
| `NearLen_Quarter` | float | in |  |
| `NearSpeedRate_Quarter` | float | in |  |
| `Witdh` | float | out |  |
| `IsCancel` | bool | out |  |
| `IsOutArea` | bool | out |  |

### ExecuteKohgaGolemGuardMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isValue` | bool | in | `0` |

### ExecuteKohgaGolemIronBallAttackMessageReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKohgaGolemIronBallShotMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | int | in |  |

### ExecuteKohgaGolemRideMessageReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKohgaGolemRideMessageSend

Execute. refused: it has member objects its constructor makes.

### ExecuteKohgaGolemRiderASPlay

Execute. `game.execute.KohgaGolemRiderASPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayAS` | bool | out |  |

### ExecuteKohgaGolemRiderAnyMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | int | in |  |
| `Pos` | vec3 | in |  |

### ExecuteKohgaGolemRiderInvincible

Execute. `game.execute.KohgaGolemRiderInvincible(params?, owner?)`.

### ExecuteKohgaGolemRiderIronBallAnyMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | int | in |  |
| `Pos` | vec3 | in |  |
| `WaitPos` | vec3 | in |  |
| `StateType` | int | in |  |
| `IsBeamBall` | bool | in | `0` |

### ExecuteKohgaGolemRiderIronBallBeamControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Appear` | bool | in | `0` |
| `Beam` | bool | in | `0` |
| `ScraBuild` | bool | in | `0` |

### ExecuteKohgaGolemRiderIronBallEndMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isExplod` | bool | in | `0` |
| `IsBeamBall` | bool | in | `0` |

### ExecuteKohgaGolemRiderIronBallShotControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsAppear` | bool | in | `0` |
| `IsShoot` | bool | in | `0` |
| `SideXOffset` | float | in |  |
| `SideYOffset` | float | in |  |
| `CenterYOffset` | float | in |  |
| `IsForbidAttackPermission` | bool | in | `0` |
| `IsNextShoot` | bool | out |  |
| `IsAllBallSleep` | bool | out |  |

### ExecuteKohgaGolemRiderPhaseCheckSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LifeRemainingPercent` | float | in |  |

### ExecuteKohgaGolemRiderUtillty

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isGuard` | bool | out |  |

### ExecuteKohgaGolemUtillty

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKokkoUtilitySimultaneous

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKorokCarryChimney

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKorokCarryGoal

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteKorokCarryOnComplete

Execute. `game.execute.KorokCarryOnComplete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AfterPos` | vec3 | in |  |
| `AfterRot` | ptr | in |  |

### ExecuteKorokCarryProgressKeeper

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `MsgType` | int | out |  |

### ExecuteKorokCarrySetInProgress

Execute. `game.execute.KorokCarrySetInProgress(params?, owner?)`.

### ExecuteKorokCarryStartKorok

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlayerPos` | vec3 | in |  |
| `IsValidPlayerPos` | bool | in | `0` |
| `AnimNum` | int | out |  |

### ExecuteKorokCarryStartKorokBPSubstitute

Execute. `game.execute.KorokCarryStartKorokBPSubstitute(params?, owner?)`.

### ExecuteKorokCarryStartKorokCommon

Execute. `game.execute.KorokCarryStartKorokCommon(params?, owner?)`.

### ExecuteKorokCarryStartReceiver

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDoNodeOnClear` | bool | out |  |
| `IsDoPreProcessSweepOut` | bool | out |  |

### ExecuteKorokCarryStoreGoalPos

Execute. `game.execute.KorokCarryStoreGoalPos(params?, owner?)`.

### ExecuteKorokCarryUpdateGoalPhysics

Execute. `game.execute.KorokCarryUpdateGoalPhysics(params?, owner?)`.

### ExecuteKorokCarryWaitSleep

Execute. `game.execute.KorokCarryWaitSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorName` | string | in |  |
| `IsSleep` | bool | out |  |

### ExecuteKorokEscapePlantControl

Execute. `game.execute.KorokEscapePlantControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPosition` | vec3 | in |  |
| `IsValidTarget` | bool | in |  |
| `MaxSpeed` | float | in |  |
| `AvoidDistance` | float | in |  |
| `ClearDistance` | float | in |  |
| `WaterDepth` | float | in |  |
| `IsHitToTarget` | bool | out |  |
| `IsMoving` | bool | out |  |

### OneShotKeyCrystalCombinedActorSpecialPartsStateChange

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.KeyCrystalCombinedActorSpecialPartsStateChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Switch` | bool | in | `0` |

### OneShotKohgaGolemBreakBarrierMessageSend

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotKokkoSimpleSound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.KokkoSimpleSound(params?, owner?)`.

### OneShotKorokCarryMessageSender

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.KorokCarryMessageSender(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MsgType` | int | in |  |
| `TargetActorName` | string | in |  |

### OneShotKorokCarryPreProcessSweepOut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.KorokCarryPreProcessSweepOut(params?, owner?)`.

### QueryKeeseSwarmSelectRailPointToReturnToHome

Query. `game.query.KeeseSwarmSelectRailPointToReturnToHome(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `StartPointIndex` | int | out |  |
| `EndPointIndex` | int | out |  |
| `IncrementDir` | int | out |  |
| `StartPointPos` | vec3 | out |  |
| `EndPointPos` | vec3 | out |  |

### QueryKohgaRiderIsInvincible

Query. `game.query.KohgaRiderIsInvincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLeaveGameDataValue` | bool | in | `0` |
| `IsInvincible` | bool | out |  |

### QueryKokkoMoveASCommand

Query. `game.query.KokkoMoveASCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RawASCommand` | string | in |  |
| `ASCommand` | string | out |  |

### QueryKorokCarryCalcLinkedActorPos

Query. `game.query.KorokCarryCalcLinkedActorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorName` | string | in |  |
| `IsSuccess` | bool | out |  |
| `Pos` | vec3 | out |  |

### QueryKorokCarryCalcStartKorokPosAfterClear

Query. `game.query.KorokCarryCalcStartKorokPosAfterClear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartKorokWarpPos` | vec3 | out |  |
| `FrontDir` | vec3 | out |  |
| `RotMtx` | ptr | out |  |
| `PlayerSafePosWhenWarp` | vec3 | out |  |
| `PlayerLookAtPosWhenWarp` | vec3 | out |  |
| `SweepOutCenter` | vec3 | out |  |

### QueryKorokCarryEnableCameraAtGoal

Query. `game.query.KorokCarryEnableCameraAtGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAvailable` | bool | out |  |

### QueryKorokCarryGetKeeperInstanceId

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceIDString` | string | out |  |

### QueryKorokCarryIsChimneySmokeOnCamera

Query. `game.query.KorokCarryIsChimneySmokeOnCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChimneyActorName` | string | in |  |
| `IsOnCamera` | bool | out |  |

### QueryKorokCarryIsInStartKorokWarpArea

Query. `game.query.KorokCarryIsInStartKorokWarpArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartKorokWarpPos` | vec3 | in |  |
| `IsExist` | bool | out |  |

### QueryKorokCarryIsNearClearDist

Query. `game.query.KorokCarryIsNearClearDist(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNearClearDist` | bool | out |  |
