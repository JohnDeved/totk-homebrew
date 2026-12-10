<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-G

58 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteGamebalancePauseAttackIntervalAfterGuard

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDistance` | float | in |  |

### ExecuteGanondorfApplyFaceAnimAndVoice

Execute. `game.execute.GanondorfApplyFaceAnimAndVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsConsiderSituationVoice` | bool | fixed |  |

### ExecuteGanondorfAvoidSpStepRate

Execute. `game.execute.GanondorfAvoidSpStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | int | in | `2` |

### ExecuteGanondorfBowMain

Execute. `game.execute.GanondorfBowMain(params?, owner?)`.

### ExecuteGanondorfMiasmaCounterBulletShoot

Execute. `game.execute.GanondorfMiasmaCounterBulletShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetPos` | vec3 | in |  |
| `Damage` | int | in | `30` |

### ExecuteGanondorfMiasmaDisappearCheck

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoConsiderInterrupt` | bool | fixed |  |

### ExecuteGanondorfMiasmaGoronShooterPrepare

Execute. `game.execute.GanondorfMiasmaGoronShooterPrepare(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CreateNum` | int | in | `6` |
| `OverwriteParam` | ptr | in |  |

### ExecuteGanondorfMiasmaRitoShooterPrepare

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | in |  |
| `ShootWait` | float | in |  |
| `ShootInterval` | float | in |  |
| `ChaseSpeed` | float | in |  |
| `CreateNum` | int | in | `4` |

### ExecuteGanondorfMiasmaZoraShooterPrepare

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FirstAppearDist` | float | in |  |
| `Speed` | float | in |  |
| `ExistTime` | float | in |  |
| `CreateNum` | int | in | `20` |
| `CreateAngle` | float | in |  |
| `WaveInterval` | float | in |  |
| `WaveNum` | int | in | `2` |

### ExecuteGanondorfRequestJustAvoidPermission

Execute. `game.execute.GanondorfRequestJustAvoidPermission(params?, owner?)`.

### ExecuteGanondorfWeaponMaterialAnimUpdate

Execute. `game.execute.GanondorfWeaponMaterialAnimUpdate(params?, owner?)`.

### ExecuteGelResetMoveBone

Execute. `game.execute.GelResetMoveBone(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EyeUpMoveRatio` | float | fixed |  |
| `EyeDownMoveRatio` | float | fixed |  |
| `MoveBoneRotRatio` | float | in |  |
| `MoveBoneRotSpeedMin` | float | in |  |
| `DisableAutoMoveBone` | bool | in | `0` |

### ExecuteGeneralCounterComponent

Execute; reads its owner (an actor: `"player"`). `game.execute.GeneralCounterComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | in |  |
| `CounterValueKey` | string | in | `Default` |
| `ResultBeforeFinish` | [Result](../enums.md#result) | in | `Busy` |
| `ResultOnFinish` | [Result](../enums.md#result) | in | `Success` |
| `ForceReset` | bool | in | `0` |
| `PercentComplete` | float | out |  |
| `RemainingTime` | float | out |  |
| `ElapsedTime` | float | out |  |

### ExecuteGenerateCutOffRope

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RopeName` | string | fixed |  |
| `TargetNodeIdx` | int | in | `0` |
| `EndNodeIdx` | int | in | `0` |
| `HitDir` | vec3 | in |  |
| `IsGenerateSuccess` | bool | out |  |

### ExecuteGerudoBossTornado

Execute. refused: it has member objects its constructor makes.

### ExecuteGoOffstage

Execute; reads its owner (an actor: `"player"`). `game.execute.GoOffstage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSleepXLink` | bool | in | `1` |
| `ExecuteSetSpeedZeroEveryFrame` | bool | in | `0` |
| `IsRidingTargetGoOffstage` | bool | in | `0` |

### ExecuteGoOffstageCouplerWithCombinedActor

Execute. `game.execute.GoOffstageCouplerWithCombinedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisibleHorse` | bool | in | `0` |
| `IsSleepXLink` | bool | in | `1` |
| `ExecuteSetSpeedZeroEveryFrame` | bool | in | `0` |

### ExecuteGolemHeadControl

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPosition` | vec3 | in |  |
| `IsValidTarget` | bool | in | `0` |

### ExecuteGolemHeadOffControl

Execute. `game.execute.GolemHeadOffControl(params?, owner?)`.

### ExecuteGolemUtilityLieSimultaneous

Execute. `game.execute.GolemUtilityLieSimultaneous(params?, owner?)`.

### ExecuteGolfShaftWindSound

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotationalSpeedPowerExponent` | float | in |  |

### ExecuteGoronEnableHitPlayer

Execute. `game.execute.GoronEnableHitPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnablePlayer` | bool | in | `0` |

### ExecuteGoronSageBreakawayEventCallback

Execute. refused: it has member objects its constructor makes.

### ExecuteGoronSageIgnoreSensorHitCombinedActorId

Execute. `game.execute.GoronSageIgnoreSensorHitCombinedActorId(params?, owner?)`.

### ExecuteGoronSageSettingCloth

Execute. refused: it has member objects its constructor makes.

### ExecuteGoronSageSkillRiding

Execute. `game.execute.GoronSageSkillRiding(params?, owner?)`.

### ExecuteGoronSageSkillShootLine

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRiding` | bool | in | `0` |
| `PointNum` | int | in | `0` |
| `PointDistance` | float | in |  |
| `IsEnabledRotation` | bool | in | `0` |
| `LookVector` | vec3 | in |  |

### ExecuteGrassResetDisableGrass

Execute. `game.execute.GrassResetDisableGrass(params?, owner?)`.

### ExecuteGrassSetDisableGrass

Execute. `game.execute.GrassSetDisableGrass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDraw` | bool | in | `0` |
| `IsDisableNarrowFovExtend` | bool | in | `0` |

### ExecuteGrassSetDisableGrassForTimeline

Execute. `game.execute.GrassSetDisableGrassForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDraw` | bool | in | `0` |
| `IsDisableNarrowFovExtend` | bool | in | `0` |

### ExecuteGroundControlMoveTo

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveToPosX` | bool | in |  |
| `MoveToPosY` | bool | in |  |
| `MoveToPosZ` | bool | in |  |
| `MoveToRotX` | bool | in |  |
| `MoveToRotY` | bool | in |  |
| `MoveToRotZ` | bool | in |  |
| `MoveBackFromPosX` | bool | in |  |
| `MoveBackFromPosY` | bool | in |  |
| `MoveBackFromPosZ` | bool | in |  |
| `MoveBackFromRotX` | bool | in |  |
| `MoveBackFromRotY` | bool | in |  |
| `MoveBackFromRotZ` | bool | in |  |
| `Moving` | bool | out |  |
| `Stopping` | bool | out |  |
| `StoppingAtTarget` | bool | out |  |
| `StoppingAtBase` | bool | out |  |

### ExecuteGroundControlRotate

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateAxisX` | bool | in |  |
| `RotateAxisXInv` | bool | in |  |
| `Moving` | bool | out |  |
| `Stopping` | bool | out |  |

### ExecuteGroundControlRotateInOrder

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateOrder` | bool | in |  |
| `RotateInvOrder` | bool | in |  |
| `Moving` | bool | out |  |
| `Stopping` | bool | out |  |

### ExecuteGroundControlSimpleMoveTo

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveToPosX` | bool | in |  |
| `MoveToRotX` | bool | in |  |
| `MoveBackFromPosX` | bool | in |  |
| `MoveBackFromRotX` | bool | in |  |
| `Moving` | bool | out |  |
| `Stopping` | bool | out |  |
| `StoppingAtTarget` | bool | out |  |
| `StoppingAtBase` | bool | out |  |

### ExecuteGroundControlWaveLoop

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Move` | bool | in |  |
| `Moving` | bool | out |  |
| `Stopping` | bool | out |  |

### ExecuteGuardTgtControl

Execute. `game.execute.GuardTgtControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TgtName` | string | fixed |  |
| `IsGuard` | bool | in | `0` |

### OneShotGelEnemySetEnableCloth

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GelEnemySetEnableCloth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isEnable` | bool | in | `0` |

### OneShotGelEnemySetEyeControl

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GelEnemySetEyeControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `Immidiate` | bool | in | `0` |

### OneShotGiantEquipTreeWeapon

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GiantEquipTreeWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentTreeWeapon` | ptr | in |  |

### OneShotGoOffstageCouplerWithCombinedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GoOffstageCouplerWithCombinedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsGoOffstage` | bool | in | `1` |
| `IsVisibleHorse` | bool | in | `0` |
| `IsSleepXLink` | bool | in | `0` |
| `ExecuteSetSpeedZeroEveryFrame` | bool | in | `0` |

### OneshotGeneralCounterForceEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GeneralCounterForceEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneshotGneralCntSetCounterIfLess

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GneralCntSetCounterIfLess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | in |  |
| `NumKey` | string | in |  |

### OneshotGneralCntSetCounterIfMore

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GneralCntSetCounterIfMore(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | in |  |
| `NumKey` | string | in |  |

### QueryGanondorfEquipmentUserEquipWeapon

Query. `game.query.GanondorfEquipmentUserEquipWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponType` | int | out |  |
| `Slot` | int | out |  |

### QueryGanondorfMiasmaGetHardMiasmaInfo

Query. `game.query.GanondorfMiasmaGetHardMiasmaInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRitoExist` | bool | out |  |
| `IsGoronExist` | bool | out |  |
| `IsZoraExist` | bool | out |  |
| `IsGerudoExist` | bool | out |  |

### QueryGanondorfMiasmaIsExistParturition

Query. `game.query.GanondorfMiasmaIsExistParturition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryGanondorfMiasmaNoAttackPermissionForGoronHardMiasma

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetDist` | float | in |  |
| `isDenied` | bool | out |  |

### QueryGanondorfMiasmaNoAttackPermissionForRitoHardMiasma

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isDenied` | bool | out |  |

### QueryGanondorfMiasmaNoAttackPermissionForZoraHardMiasma

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OffsetDist` | float | in |  |
| `isDenied` | bool | out |  |

### QueryGelEnemyIsEnableCloth

Query. `game.query.GelEnemyIsEnableCloth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### QueryGenericgetActiveCameraEntityByLayerID

Query. `game.query.GenericgetActiveCameraEntityByLayerID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerID` | int | in |  |
| `CameraEntity` | ptr | out |  |

### QueryGenericgetTotalDeltaTime

Query. `game.query.GenericgetTotalDeltaTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TotalDeltaTime` | float | out |  |

### QueryGerNearestWeaponMemoryData

Query. `game.query.GerNearestWeaponMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |
| `WeaponType` | int | in |  |

### QueryGerudoBossLandCalcMoveDir

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DirToMainTarget` | vec3 | in |  |
| `MoveDir` | vec3 | out |  |
| `IsForceChangeDir` | bool | out |  |

### QueryGibudoIsChemicalHit

Query. `game.query.GibudoIsChemicalHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChemicalHit` | bool | out |  |
| `DamageElement` | int | out |  |

### QueryGolemIsMilestoneDrop

Query. `game.query.GolemIsMilestoneDrop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryGolemLittleBattleCheckGoalPosReachable

Query. `game.query.GolemLittleBattleCheckGoalPosReachable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `HasLOS` | bool | out |  |
| `GoalPos` | vec3 | out |  |

### QueryGolemLittleBattleWaterCheck

Query. `game.query.GolemLittleBattleWaterCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `EnemyTargetPos` | vec3 | in |  |
| `Bool` | bool | out |  |
