<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Dungeon

99 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteDungeonBossGerudoUtility

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossGoronBombProcess

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLarge` | bool | fixed |  |

### ExecuteDungeonBossGoronControlEyeAS

Execute. `game.execute.DungeonBossGoronControlEyeAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRemoveAS` | bool | fixed |  |
| `ASCommand` | string | in |  |

### ExecuteDungeonBossGoronMetaAI

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBreakAllLeg` | bool | in | `0` |
| `IsRestoreLLeg` | bool | in | `0` |
| `IsRestoreRLeg` | bool | in | `0` |

### ExecuteDungeonBossGoronRockAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReqDetonatePos` | bool | in | `0` |
| `DetonatePos` | vec3 | in |  |

### ExecuteDungeonBossRitoCheckThornHit

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EntityControllerName` | string | in |  |
| `EntityRigidBodyString` | string | in |  |
| `SensorControllerName` | string | in |  |
| `SensorRigidBodyString` | string | in |  |
| `BoneVisibleString` | string | in |  |
| `BoneVisibleEndString` | string | in |  |
| `AnyBroken` | bool | out |  |

### ExecuteDungeonBossRitoCreateAroundWeakPointTornado

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoCreateUpDownWallTornado

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoFlySound

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoObserveTornado

Execute. `game.execute.DungeonBossRitoObserveTornado(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootableName` | string | in |  |
| `DeleteTornadoXZDistWhenHit` | float | in |  |
| `IsDebugDrawDeleteXZDist` | bool | in | `0` |

### ExecuteDungeonBossRitoSetEnableBodySpine

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetAll` | bool | fixed |  |
| `IsReachHight` | bool | fixed |  |
| `ChangeVisible` | bool | fixed |  |
| `ChangeLayer` | bool | fixed |  |
| `EscapeSuperCell` | bool | fixed |  |
| `ToInvisible` | bool | in | `0` |
| `PortalPos` | vec3 | in |  |
| `PortalArriveDistance` | float | in |  |
| `AllDone` | bool | out |  |
| `AnyDone` | bool | out |  |

### ExecuteDungeonBossRitoSetEnableOnePlaceThorns

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `EntityControllerName` | string | in |  |
| `EntityRigidBodyString` | string | in |  |
| `EnableLayerEntity` | [LayerEntity](../enums.md#layerentity) | in | `GroundObject` |
| `SensorControllerName` | string | in |  |
| `SensorRigidBodyString` | string | in |  |
| `EnableLayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `Enemy` |
| `IntervalFrame` | float | in |  |
| `Parts` | int | in | `1` |
| `ASCommand` | string | in |  |
| `BoneVisibleString` | string | in |  |
| `BoneVisibleEndString` | string | in |  |

### ExecuteDungeonBossRitoSetNextCctSpeed

Execute; reads its owner (an actor: `"player"`). `game.execute.DungeonBossRitoSetNextCctSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NextDir` | vec3 | in |  |
| `ey` | vec3 | in |  |
| `NextSpeed` | float | in |  |

### ExecuteDungeonBossRitoSpreadBullet1st

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpreadStartDistance` | float | in |  |
| `FirstBulletAngularSpeed` | float | in |  |
| `FirstBulletAnglePatterrn` | int | in | `0` |
| `MinLifeTime` | float | in |  |
| `MaxLifeTime` | float | in |  |

### ExecuteDungeonBossRitoSpreadBullet2nd

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in |  |
| `SpreadRandRange` | float | in |  |
| `SpreadBulletSpeed` | float | in |  |
| `SpreadBulletAngularSpeed` | float | in |  |
| `SpreadBulletAnglePatterrn` | int | in | `0` |
| `SpreadBulletNum` | int | in | `0` |
| `SpreadBulletMaxLife` | float | in |  |
| `RandomCriticalShoot` | int | in | `0` |
| `UpperRatio` | float | in |  |
| `SpreadBulletToTarget` | bool | in | `0` |
| `DisableCriticalDistance` | float | in |  |
| `RemainLife` | float | out |  |

### ExecuteDungeonBossRitoSpreadShootOnePlace

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoThornsCheckHitPlayer

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoTornado

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XZAttackColCoef` | float | fixed |  |
| `YAttackColMargin` | float | fixed |  |
| `XZScale` | float | in |  |
| `YScale` | float | in |  |
| `ScaleXZCoef` | float | in |  |
| `ScaleYCoef` | float | in |  |

### ExecuteDungeonBossRitoTornadoDebugEntryShape

Execute. `game.execute.DungeonBossRitoTornadoDebugEntryShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Color` | int | in |  |
| `Alpha` | float | in |  |

### ExecuteDungeonBossRitoTornadoRoot

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossRitoWarpEffect

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExpand` | bool | fixed |  |
| `IsRay` | bool | fixed |  |
| `Pos` | vec3 | in |  |
| `Radius` | float | in |  |
| `IsEnd` | bool | out |  |

### ExecuteDungeonBossRitoWeakPointInvincible

Execute. `game.execute.DungeonBossRitoWeakPointInvincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InvincibleFlagName` | string | fixed |  |
| `IsDirectValue` | bool | fixed |  |
| `DirectValue` | bool | in | `0` |

### ExecuteDungeonBossZonauAirAttackDown

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Speed` | float | in |  |

### ExecuteDungeonBossZonauAirControl

Execute; reads its owner (an actor: `"player"`). `game.execute.DungeonBossZonauAirControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hight` | float | in |  |
| `IsMove` | bool | in | `0` |
| `MoveTargetPos` | vec3 | in |  |
| `Speed` | float | in |  |
| `Count` | int | in | `0` |
| `IsMoveEnd` | bool | out |  |
| `IsJumping` | bool | out |  |

### ExecuteDungeonBossZonauAirControlCannonMode

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hight` | float | in |  |
| `Speed` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `MoveDistance` | float | in |  |
| `NextEscapeDistance` | float | in |  |
| `WaitTime` | float | in |  |
| `IsWait` | bool | in | `0` |
| `IsEndMove` | bool | out |  |
| `MoveTargetPos` | vec3 | out |  |

### ExecuteDungeonBossZonauClearNearWallActor

Execute. `game.execute.DungeonBossZonauClearNearWallActor(params?, owner?)`.

### ExecuteDungeonBossZonauElectricHoldNoMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinish` | bool | out |  |

### ExecuteDungeonBossZonauInaccessible

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidTarget` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `BaseTime` | float | in |  |
| `ChaserLength` | float | in |  |
| `IsGearAllBreakCheck` | bool | in | `0` |
| `TargetAirHight` | float | in |  |
| `IsInaccessible` | bool | out |  |
| `IsChaserInaccess` | bool | out |  |

### ExecuteDungeonBossZonauJumpMove

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hight` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `UpSpeedMax` | float | in |  |
| `UpSpeedStep` | float | in |  |
| `ForwardSpeedMax` | float | in |  |
| `ForwardSpeedStep` | float | in |  |
| `FallLength` | float | in |  |
| `FallSpeedMax` | float | in |  |
| `FallStep` | float | in |  |
| `BrakeStep` | float | in |  |

### ExecuteDungeonBossZonauScrabildCreate

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorHolderKey` | string | in |  |
| `DynamicEquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `ActorHolderKey_1` | string | in |  |
| `DynamicEquipmentSlot_1` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `SubWeapon` |
| `ActorHolderKey_2` | string | in |  |
| `DynamicEquipmentSlot_2` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Tool` |
| `ActorHolderKey_3` | string | in |  |
| `DynamicEquipmentSlot_3` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Shield` |
| `ActorHolderKey_4` | string | in |  |
| `DynamicEquipmentSlot_4` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `SubTool` |

### ExecuteDungeonBossZonauTargetWallHitCheck

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidTarget` | bool | in | `0` |
| `TransceiverID` | ptr | in |  |
| `IsHit` | bool | out |  |

### ExecuteDungeonBossZonauUtillty

Execute. `game.execute.DungeonBossZonauUtillty(params?, owner?)`.

### ExecuteDungeonBossZoraAimForPrey

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Diameter` | float | in |  |
| `Speed` | float | in |  |

### ExecuteDungeonBossZoraAirRaidControl

Execute. `game.execute.DungeonBossZoraAirRaidControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Offset` | vec3 | in |  |
| `Hight` | float | in |  |

### ExecuteDungeonBossZoraBeam

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossZoraBeamAttackParam

Execute. `game.execute.DungeonBossZoraBeamAttackParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |

### ExecuteDungeonBossZoraEscapeAS

Execute. `game.execute.DungeonBossZoraEscapeAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DiveAS` | string | in |  |
| `SwimAS` | string | in |  |
| `StepoutAS` | string | in |  |
| `RunAS` | string | in |  |
| `SwimSpeed` | float | in |  |
| `RunSpeed` | float | in |  |
| `JumpSpeed` | float | in |  |
| `TargetPos` | vec3 | in |  |
| `JumpMaxLength` | float | in |  |
| `IsBoost` | bool | out |  |
| `IsChangeable` | bool | out |  |
| `IsNearTarget` | bool | out |  |
| `IsPutTar` | bool | out |  |

### ExecuteDungeonBossZoraEscapeMove

Execute. `game.execute.DungeonBossZoraEscapeMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Speed` | float | in |  |

### ExecuteDungeonBossZoraFinMessageReceive

Execute. `game.execute.DungeonBossZoraFinMessageReceive(params?, owner?)`.

### ExecuteDungeonBossZoraFinSetASBB

Execute. `game.execute.DungeonBossZoraFinSetASBB(params?, owner?)`.

### ExecuteDungeonBossZoraInaccessible

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidTarget` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |

### ExecuteDungeonBossZoraIsGearLapse

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TimerBase` | float | in |  |
| `Distance` | float | in |  |
| `IsValue` | bool | out |  |

### ExecuteDungeonBossZoraJellyfishCreatorMove

Execute. `game.execute.DungeonBossZoraJellyfishCreatorMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Angle` | float | in |  |

### ExecuteDungeonBossZoraJellyfishMessageSend

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CreatePos` | vec3 | in |  |
| `IsSendMessage` | bool | out |  |

### ExecuteDungeonBossZoraJumpLayerChange

Execute. `game.execute.DungeonBossZoraJumpLayerChange(params?, owner?)`.

### ExecuteDungeonBossZoraJumpMove

Execute. `game.execute.DungeonBossZoraJumpMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableLayerContact` | bool | fixed |  |
| `JumpHight` | float | in |  |
| `JumpTarget` | vec3 | in |  |
| `IsJumpEndFix` | bool | in | `0` |
| `IsUpEnd` | bool | out |  |

### ExecuteDungeonBossZoraMetaAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteDungeonBossZoraMetaAIAfter

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteDungeonBossZoraMigrationCounter

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseCount` | float | in |  |
| `MinCount` | float | in |  |
| `TargetPos` | vec3 | in |  |

### ExecuteDungeonBossZoraScatterTar

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDemo` | bool | in | `0` |

### ExecuteDungeonBossZoraSeaAnemoneAttack

Execute. `game.execute.DungeonBossZoraSeaAnemoneAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |

### ExecuteDungeonBossZoraSeaAnemoneSwarmControl

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonBossZoraSharWaitSplashBBSet

Execute. `game.execute.DungeonBossZoraSharWaitSplashBBSet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShark` | bool | in | `0` |

### ExecuteDungeonBossZoraSharkBodyVisible

Execute. `game.execute.DungeonBossZoraSharkBodyVisible(params?, owner?)`.

### ExecuteDungeonBossZoraSharkMaterial

Execute. `game.execute.DungeonBossZoraSharkMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AddString` | string | in |  |

### ExecuteDungeonBossZoraSharkMessageReceive

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SharedBBName` | string | in | `SharkASName` |

### ExecuteDungeonBossZoraSharkSetTarTouch

Execute. `game.execute.DungeonBossZoraSharkSetTarTouch(params?, owner?)`.

### ExecuteDungeonBossZoraShootAirRaid

Execute. `game.execute.DungeonBossZoraShootAirRaid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ShootNum` | int | in | `8` |
| `AreaRange` | float | in |  |
| `Hight` | float | in |  |
| `IsTarNothing` | bool | in | `0` |
| `IsLowGravity` | bool | in | `0` |

### ExecuteDungeonBossZoraShootPutTar

Execute. `game.execute.DungeonBossZoraShootPutTar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ShootNum` | int | in | `1` |
| `Range` | float | in |  |

### ExecuteDungeonBossZoraUtillty

Execute. `game.execute.DungeonBossZoraUtillty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BeamTime` | float | in |  |
| `SageFarLen` | float | in |  |

### ExecuteDungeonBossZoraWaterInvincibleCounter

Execute. `game.execute.DungeonBossZoraWaterInvincibleCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseCount` | float | in |  |
| `CountMin` | float | in |  |

### ExecuteDungeonBossZoraWaveJump

Execute. refused: it has member objects its constructor makes.

### ExecuteDungeonKohgaGolemAimTerrorDodge

Execute. `game.execute.DungeonKohgaGolemAimTerrorDodge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTerro` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `OutPos` | vec3 | out |  |

### OneShotDungeonBossGoronRockSetReverseRecorderExtension

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossGoronRockSetReverseRecorderExtension(params?, owner?)`.

### OneShotDungeonBossRitoResetWarpShape

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossRitoResetWarpShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |

### OneShotDungeonBossZonauAttackBeforeBBSet

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossZonauAttackBeforeBBSet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### OneShotDungeonBossZoraDeadAfter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossZoraDeadAfter(params?, owner?)`.

### OneShotDungeonBossZoraReturnEvent

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotDungeonBossZoraScheduleSelect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossZoraScheduleSelect(params?, owner?)`.

### OneShotDungeonBossZoraSharkAsPlay

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.DungeonBossZoraSharkAsPlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASName` | string | in |  |

### OneShotDungeonBossZoraSharkModelBindClear

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotDungeonBossZoraSharkSleep

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### QueryDungeonBossGerudoRushAttackCheckTerritoryOutline

Query. `game.query.DungeonBossGerudoRushAttackCheckTerritoryOutline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DirRangeDeg` | float | in |  |
| `NumChecks` | int | in | `0` |
| `Dist` | float | in |  |
| `IsStop` | bool | out |  |

### QueryDungeonBossGoronCalcCorrectForward

Query. `game.query.DungeonBossGoronCalcCorrectForward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Forward` | vec3 | out |  |

### QueryDungeonBossGoronCalcFrontDir

Query. `game.query.DungeonBossGoronCalcFrontDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseBone` | string | in |  |
| `FrontDirAngle` | float | out |  |

### QueryDungeonBossGoronCalcNextMovePos

Query. `game.query.DungeonBossGoronCalcNextMovePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `MovePos` | vec3 | out |  |

### QueryDungeonBossGoronCheckBackDistance

Query. `game.query.DungeonBossGoronCheckBackDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBackStep` | bool | fixed |  |
| `BackStepDsitance` | float | fixed |  |
| `CheckSideDistance` | float | fixed |  |
| `IsDrawDebug` | bool | fixed |  |
| `CheckHeight` | float | in |  |
| `MovableDistanceTh` | float | in |  |
| `MovableAngleTh` | float | in |  |
| `IsConsiderGroundAngle` | bool | in | `0` |
| `MobablePos` | vec3 | in |  |
| `FrontDir` | vec3 | in |  |
| `SideDir` | vec3 | in |  |
| `IsMovable` | bool | out |  |
| `MovablePos` | vec3 | out |  |

### QueryDungeonBossGoronConvertDirection

Query. `game.query.DungeonBossGoronConvertDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DisiredDirection` | int | in |  |
| `GoronBossFront` | int | in |  |
| `ConvertedDirection` | int | out |  |
| `ConvertedDirectionVec` | vec3 | out |  |

### QueryDungeonBossZonauAnyHolderActorDorp

Query. `game.query.DungeonBossZonauAnyHolderActorDorp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDrop` | bool | out |  |

### QueryDungeonBossZonauCounterRate

Query. `game.query.DungeonBossZonauCounterRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterCnt` | int | in | `0` |
| `DownCnt` | int | in | `0` |
| `CounterRate` | float | out |  |

### QueryDungeonBossZonauGetCannonWait

Query. `game.query.DungeonBossZonauGetCannonWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | float | out |  |

### QueryDungeonBossZonauGetGearAttackPreparePos

Query. `game.query.DungeonBossZonauGetGearAttackPreparePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `OffSet` | float | in |  |
| `Target` | vec3 | out |  |

### QueryDungeonBossZonauGetJumpHight

Query. `game.query.DungeonBossZonauGetJumpHight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `JumpTargetPos` | vec3 | in |  |
| `JumpHightMax` | float | in |  |
| `JumpHightMin` | float | in |  |
| `HomeLength` | float | in |  |
| `Hight` | float | out |  |

### QueryDungeonBossZonauGetSideStepPos

Query. `game.query.DungeonBossZonauGetSideStepPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Angle` | float | in |  |
| `TargetLength` | float | in |  |
| `SideStepEndPos` | vec3 | out |  |
| `IsLeft` | bool | out |  |

### QueryDungeonBossZonauIsElectricHoldEnd

Query. `game.query.DungeonBossZonauIsElectricHoldEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TargetLength` | float | in |  |
| `IsEnd` | bool | out |  |

### QueryDungeonBossZonauIsEnergyWallDamage

Query. `game.query.DungeonBossZonauIsEnergyWallDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHit` | bool | out |  |

### QueryDungeonBossZonauIsGearLapse

Query. `game.query.DungeonBossZonauIsGearLapse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetValid` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `IsGearLapse` | bool | out |  |

### QueryDungeonBossZoraActionType

Query. `game.query.DungeonBossZoraActionType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionEnum` | int | in |  |
| `s32` | int | out |  |

### QueryDungeonBossZoraEscapePos

Query. `game.query.DungeonBossZoraEscapePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Length` | float | in |  |
| `MoveTarget` | vec3 | out |  |

### QueryDungeonBossZoraEscapeTarPos

Query. `game.query.DungeonBossZoraEscapeTarPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `AvoidPos` | vec3 | in |  |
| `GoalPosition` | vec3 | out |  |
| `IsValid` | bool | out |  |
| `ActorPos` | vec3 | out |  |

### QueryDungeonBossZoraFinVisible

Query. `game.query.DungeonBossZoraFinVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | out |  |

### QueryDungeonBossZoraGetParentTargetPos

Query. `game.query.DungeonBossZoraGetParentTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryDungeonBossZoraGetScatterAttackJumpPosition

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControlPosition` | vec3 | in |  |
| `JumpPos` | vec3 | out |  |

### QueryDungeonBossZoraIsSharkActive

Query. `game.query.DungeonBossZoraIsSharkActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryDungeonBossZoraMigrationStartPos

Query. `game.query.DungeonBossZoraMigrationStartPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |
| `BattleTargetPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |

### QueryDungeonBossZoraNearTar

Query. `game.query.DungeonBossZoraNearTar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorNameHash` | ptr | in |  |
| `MinLength` | float | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |
| `ShootableIndex` | int | out |  |

### QueryDungeonBossZoraSharkVisible

Query. `game.query.DungeonBossZoraSharkVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | out |  |

### QueryDungeonBossZoraTargetTarHit

Query. `game.query.DungeonBossZoraTargetTarHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsHit` | bool | out |  |

### QueryDungeonGoronBossCalcShockWavePos

Query. `game.query.DungeonGoronBossCalcShockWavePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in |  |
| `Offset` | float | in |  |
| `OutOffset` | vec3 | out |  |
