<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Dragon

43 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteDragonActionLoop

Execute. `game.execute.DragonActionLoop(params?, owner?)`.

### ExecuteDragonDarknessBlowOff

Execute. `game.execute.DragonDarknessBlowOff(params?, owner?)`.

### ExecuteDragonDarknessBullet

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteDragonDarknessBulletCheckPointHoming

Execute. `game.execute.DragonDarknessBulletCheckPointHoming(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HomingCounter` | int | in | `3` |
| `HomingInterval` | float | in |  |
| `MaxTurnAngleDeg` | float | in |  |
| `HomingLimitAngleRad` | float | in |  |
| `CheckPointPos` | vec3 | in |  |
| `CheckPointRange` | float | in |  |
| `TargetPosRandOffsetMin` | float | in |  |
| `TargetPosRandOffsetMax` | float | in |  |
| `TargetPos` | vec3 | out |  |
| `TargetDir` | vec3 | out |  |
| `IsCheckPoint` | bool | out |  |

### ExecuteDragonDarknessSpStepRate

Execute. `game.execute.DragonDarknessSpStepRate(params?, owner?)`.

### ExecuteDragonDebugEntrySphere

Execute. `game.execute.DragonDebugEntrySphere(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `R` | float | fixed |  |
| `G` | float | fixed |  |
| `B` | float | fixed |  |
| `A` | float | fixed |  |
| `IsWire` | bool | in | `0` |
| `Position` | vec3 | in |  |
| `Radius` | float | in |  |

### ExecuteDragonDownwardMove

Execute. `game.execute.DragonDownwardMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SafeAreaCenterPos` | vec3 | fixed |  |
| `SafeAreaRadius` | float | fixed |  |
| `TargetAltitude` | float | in |  |
| `TargetAltitudeOffset` | float | in |  |
| `BezierControlPointDistance` | float | in |  |
| `PlayerPos` | vec3 | in |  |
| `PlayerDir` | vec3 | in |  |
| `PlayerSafeDistance` | float | in |  |
| `UsePlayerNearPoint` | bool | in | `1` |
| `DragonDarknessHeadPos` | vec3 | in |  |

### ExecuteDragonHoldChangeMode

Execute. `game.execute.DragonHoldChangeMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStandingRideMode` | bool | in | `0` |
| `IsForbidJumpRideOffMode` | bool | in | `0` |
| `IsForbidRideOffMode` | bool | in | `0` |

### ExecuteDragonHoldDisableRailMove

Execute. `game.execute.DragonHoldDisableRailMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Threshold` | float | in |  |

### ExecuteDragonHoldForbidClimb

Execute. `game.execute.DragonHoldForbidClimb(params?, owner?)`.

### ExecuteDragonHoldLookingTargetPos

Execute. `game.execute.DragonHoldLookingTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimeSec` | float | fixed |  |
| `IKLimitAngle` | float | fixed |  |
| `IKLimitElevationAngle` | float | fixed |  |
| `TargetPosDistance` | float | fixed |  |
| `TargetPosDistanceXZ` | float | fixed |  |
| `EnableHorizontalize` | bool | fixed |  |
| `HorizontalizeTimeSec` | float | fixed |  |
| `ForceSetTargetMasterRateWhenLeave` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetMasterRate` | float | in |  |
| `TargetHorizontalizeRate` | float | in |  |
| `RotateAngleSpeedPerFrame` | float | in |  |
| `IsEnableSolve` | bool | in | `1` |
| `StartIndex` | int | in | `0` |

### ExecuteDragonSendRequestLookIKTarget

Execute. `game.execute.DragonSendRequestLookIKTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `RequestDistance` | float | in |  |
| `RequestAngle` | float | in |  |
| `LookIKPosHeightRatio` | float | in |  |

### ExecuteDragonSetAngularVelocityMoveTo

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |

### ExecuteDragonSetNearBoneMtx34ToBlackboard

Execute. `game.execute.DragonSetNearBoneMtx34ToBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### ExecuteDragonSetTargetPos

Execute. `game.execute.DragonSetTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabledAvoidance` | bool | fixed |  |
| `Position` | vec3 | in |  |

### ExecuteDragonUpwardMove

Execute. `game.execute.DragonUpwardMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SafeAreaCenterPos` | vec3 | fixed |  |
| `SafeAreaCenterPosOfset` | vec3 | fixed |  |
| `SafeAreaRadius` | float | fixed |  |
| `PreTargetOffset` | float | fixed |  |
| `PreTargetOffsetY` | float | fixed |  |
| `IgnoreSafePos` | bool | fixed |  |
| `IsVisibleSecretStone` | bool | in | `1` |
| `TargetPos` | vec3 | in |  |
| `TargetDirOnTargetPos` | vec3 | in |  |
| `Rate` | float | out |  |

### ExecuteDragonVelocityControl

Execute; reads its owner (an actor: `"player"`). `game.execute.DragonVelocityControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedApproachRatio` | float | fixed |  |
| `RotateLimit` | float | fixed |  |
| `DesiredVelocity` | vec3 | in |  |

### OneShotDragonCancelProhibitDropItem

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonCancelProhibitDropItem(params?, owner?)`.

### OneShotDragonChangeEnableASPartialForEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonChangeEnableASPartialForEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `1` |

### OneShotDragonChangeEnableKeepHorizontalMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonChangeEnableKeepHorizontalMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotDragonChangeMoveMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonChangeMoveMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveMode` | int | in |  |

### OneShotDragonChangeRailByRailName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonChangeRailByRailName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `RailName` | string | in |  |

### OneShotDragonChangeSwordBoneVisibility

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonChangeSwordBoneVisibility(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Step` | int | in |  |

### OneShotDragonDarknessShootBulletSet

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootDir` | vec3 | in |  |
| `Homing` | bool | in | `1` |

### OneShotDragonItemDropEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonItemDropEnd(params?, owner?)`.

### OneShotDragonMgrChangeEnableForceCalc

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonMgrChangeEnableForceCalc(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotDragonMgrRequestChangeModelNear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonMgrRequestChangeModelNear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `IsModelNear` | bool | in | `1` |

### OneShotDragonResetTargetPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonResetTargetPos(params?, owner?)`.

### OneShotDragonSetMoveParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonSetMoveParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOverwriteRailMoveParam` | bool | fixed |  |
| `MoveParamKey` | string | in |  |

### OneShotDragonWarpToDestinationAnchor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonWarpToDestinationAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Position` | vec3 | in |  |
| `Rotation` | ptr | in |  |

### OneShotDragonWarpToNearestRail

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DragonWarpToNearestRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Position` | vec3 | in |  |

### QueryDragonCalcNesrestBonePos

Query. `game.query.DragonCalcNesrestBonePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `Dir` | vec3 | out |  |
| `Pos2nd` | vec3 | out |  |
| `Pos3rd` | vec3 | out |  |

### QueryDragonCalcShootSpreadTargetDir

Query. `game.query.DragonCalcShootSpreadTargetDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `Num` | int | in | `5` |
| `SpreadAngle` | float | in |  |
| `TargetDir` | vec3 | out |  |

### QueryDragonDarknessBulletShootDir

Query. `game.query.DragonDarknessBulletShootDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPosRandOffsetMin` | float | in |  |
| `TargetPosRandOffsetMax` | float | in |  |
| `LimitAngle` | float | in |  |
| `TargetDir` | vec3 | out |  |

### QueryDragonExistInSky

Query. `game.query.DragonExistInSky(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDragonGetChanceSection

Query. `game.query.DragonGetChanceSection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `SectionStartPos` | vec3 | out |  |
| `SectionEndPos` | vec3 | out |  |
| `SecondPos` | vec3 | out |  |

### QueryDragonGetDragonInfoFromActorLink

Query. `game.query.DragonGetDragonInfoFromActorLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `TargetActorDistanceFromBody` | float | out |  |
| `TargetActorNearestPosOnBody` | vec3 | out |  |
| `ActorPos` | vec3 | out |  |
| `HeadPos` | vec3 | out |  |
| `TailPos` | vec3 | out |  |
| `ValidWeakPointActorNum` | int | out |  |
| `ValidWeakPointActorNumIgnoreDeathProcedureComplete` | int | out |  |
| `SafePos0` | vec3 | out |  |
| `SafePos1` | vec3 | out |  |
| `SafePos2` | vec3 | out |  |

### QueryDragonGetIsStandingTargetActor

Query. `game.query.DragonGetIsStandingTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceThreshold` | float | fixed |  |
| `TargetActorPos` | vec3 | in |  |
| `TargetActorDir` | vec3 | in |  |
| `StandingDragon` | ptr | in |  |
| `IsContacting` | bool | out |  |
| `IsStanding` | bool | out |  |

### QueryDragonGetTargetActorIsStandingOnSelf

Query. `game.query.DragonGetTargetActorIsStandingOnSelf(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceThreshold` | float | fixed |  |
| `TargetActorPos` | vec3 | in |  |
| `TargetActorDir` | vec3 | in |  |
| `IsContacting` | bool | out |  |
| `IsStanding` | bool | out |  |

### QueryDragonLightCheckRescue

Query. `game.query.DragonLightCheckRescue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThresholdNearDragon` | float | fixed |  |
| `ThresholdFarDragon` | float | fixed |  |
| `ThresholdFarYDragon` | float | fixed |  |
| `ThresholdFarXZDragon` | float | fixed |  |
| `RescueLimitTop` | float | fixed |  |
| `RescueLimitBottom` | float | fixed |  |
| `UseNoRescueArea` | bool | fixed |  |
| `NoRescueAreaRadius` | float | fixed |  |
| `NoRescueAreaTopOffset` | float | fixed |  |
| `NoRescueAreaBottomOffset` | float | fixed |  |
| `PlayerPos` | vec3 | in |  |
| `BasePos` | vec3 | in |  |
| `DragonNearestPos` | vec3 | in |  |
| `DragonHeadPos` | vec3 | in |  |
| `DragonTailPos` | vec3 | in |  |
| `ShouldRescue` | bool | out |  |
| `DragonBottomPos` | float | out |  |

### QueryDragonLightIsHitDragonDarknessAttack

Query. `game.query.DragonLightIsHitDragonDarknessAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |

### QueryDragonMakeMatrix34FOrthonormalized

Query. `game.query.DragonMakeMatrix34FOrthonormalized(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | in |  |

### QueryDragonNearestRailPos

Query. `game.query.DragonNearestRailPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `RailPos` | vec3 | out |  |
| `RailDir` | vec3 | out |  |
