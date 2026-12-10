<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-I

38 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteIceChuchuLandAttack

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalRadius` | float | in |  |
| `AtAttack` | int | in | `0` |
| `AtCount` | float | in |  |

### ExecuteIgnitePrefab

Execute. `game.execute.IgnitePrefab(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWaitIgnite` | bool | fixed |  |
| `RequestedID` | ptr | in |  |

### ExecuteIgnoreLookoutSystemGroupID

Execute. `game.execute.IgnoreLookoutSystemGroupID(params?, owner?)`.

### ExecuteInsectSlideSlope

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Degree` | float | in |  |

### ExecuteInsertActorPairForUniteWithBindParent

Execute. `game.execute.InsertActorPairForUniteWithBindParent(params?, owner?)`.

### ExecuteIntegratorRequestReduceDriveForceRate

Execute. `game.execute.IntegratorRequestReduceDriveForceRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `ReduceRatio` | float | in |  |

### ExecuteInterruptSmashCommonProcess

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMemoryEquipment` | bool | fixed |  |
| `IsDropTool` | bool | fixed |  |
| `IsSetWeaponDropFlag` | bool | fixed |  |

### ExecuteInvincible

Execute. `game.execute.Invincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoReaction` | bool | fixed |  |
| `InvincibleFlagName` | string | fixed |  |

### OneShotIcicleEnterCollisionCheck

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IcicleEnterCollisionCheck(params?, owner?)`.

### OneShotIgniteZombieDefense

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotIgnoreCaveRateOcclusionCulling

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IgnoreCaveRateOcclusionCulling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### OneShotImmidiateShoot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ImmidiateShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `BoneName` | string | in |  |
| `Shootpos` | vec3 | in |  |
| `ShootRot` | ptr | in |  |
| `OverwriteParam` | ptr | in |  |
| `Velocity` | vec3 | in |  |
| `LayerSensor` | [LayerSensor](../enums.md#layersensor) | in | `EnemyAttack` |
| `AttackType` | [AttackParamAttackTypes](../enums.md#attackparamattacktypes) | in | `Default` |
| `IsParentActor` | bool | in | `1` |

### OneShotIncrementAttackId

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IncrementAttackId(params?, owner?)`.

### OneShotInitNoMoveAnimalRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.InitNoMoveAnimalRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActPos` | vec3 | in |  |
| `GroundCheckResultPos` | vec3 | in |  |

### OneShotInputHorseName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.InputHorseName(params?, owner?)`.

### OneShotInvalidateArrowAttachment

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.InvalidateArrowAttachment(params?, owner?)`.

### OneshotImmidiateLift

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ImmidiateLift(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |
| `ParamKey` | string | in |  |
| `EnableWarpBind` | bool | in | `0` |

### OneshotIncreaseRupee

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IncreaseRupee(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | int | in | `0` |

### OneshotIntegratorFire

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IntegratorFire(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |

### OneshotIntegratorRequestForceLightOn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IntegratorRequestForceLightOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | in |  |

### OneshotIntegratorRequestIgnoreAllSpecialPower

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IntegratorRequestIgnoreAllSpecialPower(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneshotIntegratorRequestIgnoreZonauGearLapse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.IntegratorRequestIgnoreZonauGearLapse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |

### QueryIceBallBGDeleteCheck

Query. `game.query.IceBallBGDeleteCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryIdAttentionSenderDoActionValid

Query. `game.query.IdAttentionSenderDoActionValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |
| `Bool` | bool | out |  |

### QueryInputActorPositionCalculatorPosition

Query. `game.query.InputActorPositionCalculatorPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Type` | int | in |  |
| `Output` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryInputBoolKeep

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `KeepTime` | int | in | `10` |
| `Rand` | int | in | `0` |

### QueryInsectButterflyWaitTargetPosActionseqModule

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMoveFailed` | bool | fixed |  |
| `MinHeight` | float | fixed |  |
| `MaxHeight` | float | fixed |  |
| `RePathYDistRand` | float | fixed |  |
| `TargetPos` | vec3 | out |  |

### QueryInsectCrabSetRandomTargetPos

Query. `game.query.InsectCrabSetRandomTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Distance` | float | in |  |
| `RandAngleVertical` | float | in |  |
| `RandAngleHorizontal` | float | in |  |

### QueryInsideVHDistDir

Query. `game.query.InsideVHDistDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZPlane` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `VerticalDist` | float | in |  |
| `HorizonalDist` | float | in |  |
| `Bool` | bool | out |  |
| `ActualVerticalDist` | float | out |  |
| `ActualHorizonalDist` | float | out |  |

### QueryInsideVHDistDirBase

Query. `game.query.InsideVHDistDirBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZPlane` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `VerticalDist` | float | in |  |
| `HorizonalDist` | float | in |  |
| `Bool` | bool | out |  |
| `ActualVerticalDist` | float | out |  |
| `ActualHorizonalDist` | float | out |  |

### QueryInsideVHDistDirWithBaseSpecification

Query. `game.query.InsideVHDistDirWithBaseSpecification(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsXZPlane` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `VerticalDist` | float | in |  |
| `HorizonalDist` | float | in |  |
| `Bool` | bool | out |  |
| `ActualVerticalDist` | float | out |  |
| `ActualHorizonalDist` | float | out |  |
| `BasePos` | vec3 | in |  |
| `BaseDir` | vec3 | in |  |

### QueryInverseMat33f

Query. `game.query.InverseMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |

### QueryInvertBool

Query. `game.query.InvertBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### QueryInvertF32

Query. `game.query.InvertF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### QueryInvertF32WithBool

Query. `game.query.InvertF32WithBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `IsReverse` | bool | in | `1` |

### QueryInvertVector3fWithBool

Query. `game.query.InvertVector3fWithBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `Vector` | vec3 | in |  |

### QueryIs60Fps

Query. `game.query.Is60Fps(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryisSoulPowerUpByEquip

Query. `game.query.isSoulPowerUpByEquip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `Bool` | bool | out |  |
