<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Chemical

57 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteChemicalActivateFireCapsule

Execute. `game.execute.ChemicalActivateFireCapsule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `Position` | vec3 | in |  |
| `Speed` | float | in |  |
| `Length` | float | in |  |
| `Radius` | float | in |  |
| `IsStrongFire` | bool | in | `0` |
| `AtDamage` | int | in | `0` |
| `Dir` | vec3 | in |  |

### ExecuteChemicalActivateWindBox

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUpdate` | bool | fixed |  |
| `Pos` | vec3 | in |  |
| `Width` | vec3 | in |  |
| `Rot` | ptr | in |  |
| `WindDir` | vec3 | in |  |
| `WindSpeed` | float | in |  |

### ExecuteChemicalActivateWindCapsule

Execute. `game.execute.ChemicalActivateWindCapsule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEmitEffectBySelf` | bool | fixed |  |
| `Mat34F` | ptr | in |  |
| `Length` | float | in |  |
| `Radius` | float | in |  |
| `RadiusPlayer` | float | in |  |
| `Speed` | float | in |  |
| `IsActive` | bool | in | `1` |
| `IsCylinder` | bool | in | `0` |
| `IsExtendCylinderEdge` | bool | in | `1` |
| `IsDebugDraw` | bool | in | `0` |

### ExecuteChemicalActivateWindCapsuleForAscending

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEmitEffectBySelf` | bool | fixed |  |
| `Mat34F` | ptr | in |  |
| `Length` | float | in |  |
| `Radius` | float | in |  |
| `RadiusPlayer` | float | in |  |
| `Speed` | float | in |  |
| `IsActive` | bool | in | `1` |
| `IsCylinder` | bool | in | `0` |
| `IsExtendCylinderEdge` | bool | in | `1` |
| `IsDebugDraw` | bool | in | `0` |

### ExecuteChemicalActivateWindCumulonimbus

Execute. `game.execute.ChemicalActivateWindCumulonimbus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Transform` | ptr | in |  |
| `Length` | float | in |  |
| `InnerLength` | float | in |  |
| `InnerRadius` | float | in |  |
| `OuterRadius` | float | in |  |
| `Speed` | float | in |  |
| `OuterSpeedScale` | float | in |  |
| `InnerAzimuth` | float | in |  |
| `InnerElevation` | float | in |  |
| `InnerSpeed` | float | in |  |

### ExecuteChemicalBallDeleteAtHit

Execute. `game.execute.ChemicalBallDeleteAtHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RodMagicType` | int | in |  |
| `SensorControllerName` | string | in |  |
| `SensorBodyName` | string | in |  |

### ExecuteChemicalElectricContactInnerShort

Execute. `game.execute.ChemicalElectricContactInnerShort(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ObjectIndexA` | int | in | `0` |
| `ObjectIndexB` | int | in | `1` |

### ExecuteChemicalEmitWaterObj

Execute. `game.execute.ChemicalEmitWaterObj(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEmitEffect` | bool | fixed |  |
| `IsEmitSound` | bool | fixed |  |
| `IsApplyActorVelocity` | bool | fixed |  |
| `EmitPos` | vec3 | in |  |
| `EmitVelocity` | vec3 | in |  |
| `ObjRadius` | float | in |  |
| `WaterAmountLevel` | int | in | `1` |
| `WaterMass` | float | in |  |

### ExecuteChemicalEmitWaterObjOnWeaponAttachment

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEmitEffect` | bool | fixed |  |
| `IsEmitSound` | bool | fixed |  |
| `EmitPos` | vec3 | in |  |
| `EmitVelocity` | vec3 | in |  |
| `ObjRadius` | float | in |  |
| `WaterAmountLevel` | int | in | `1` |
| `WaterMass` | float | in |  |

### ExecuteChemicalFullWet

Execute. `game.execute.ChemicalFullWet(params?, owner?)`.

### ExecuteChemicalRequestNoConductToOther

Execute. `game.execute.ChemicalRequestNoConductToOther(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |

### ExecuteChemicalRodCutGrass

Execute. `game.execute.ChemicalRodCutGrass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |
| `ControllerName` | string | in |  |
| `RigidBodyName` | string | in |  |

### ExecuteChemicalSetEnemyTypeConfused

Execute. `game.execute.ChemicalSetEnemyTypeConfused(params?, owner?)`.

### ExecuteChemicalSetLightSourceOn

Execute. `game.execute.ChemicalSetLightSourceOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Active` | bool | in | `0` |

### OneShotChemicalBallDivision

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootActorName` | string | in |  |
| `ShootPos` | vec3 | in |  |
| `ShootDir` | vec3 | in |  |
| `ExtraDamage` | int | in | `0` |
| `ExtraDamageRate` | float | in |  |
| `IsSetLayerSensorFromAffiliation` | bool | in | `0` |
| `DivNum` | int | in | `0` |
| `DivAngle` | float | in |  |
| `DivDist` | float | in |  |
| `DivChildScaleAdd` | float | in |  |
| `ParentShootActor` | ptr | in |  |

### OneShotChemicalBallEraseProc

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalBallEraseProc(params?, owner?)`.

### OneShotChemicalElectricRequestFullCharge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalElectricRequestFullCharge(params?, owner?)`.

### OneShotChemicalRequesExtinguish

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequesExtinguish(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestToAllCombinedActors` | bool | in | `0` |

### OneShotChemicalRequestDetonate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestDetonate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DetonationReason` | int | in |  |

### OneShotChemicalRequestDry

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestDry(params?, owner?)`.

### OneShotChemicalRequestIgnite

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestIgnite(params?, owner?)`.

### OneShotChemicalRequestNotInteractWithWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestNotInteractWithWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotChemicalRequestStrikeLightning

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestStrikeLightning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSage` | bool | in | `0` |

### OneShotChemicalRequestStrikeLightningTo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestStrikeLightningTo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### OneShotChemicalRequestUnaffectedByElement

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRequestUnaffectedByElement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Unaffected` | bool | fixed |  |

### OneShotChemicalRodShooterPrepare

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalRodShooterPrepare(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootActorName` | string | in |  |
| `PrepareNum` | int | in | `1` |
| `IsAxisYTop` | bool | in | `0` |
| `EquipmentPlayerTargetOffset` | vec3 | in |  |
| `ChargeShootBasePos` | vec3 | in |  |
| `ChargeShootBaseRot` | vec3 | in |  |
| `OffsetAngle` | float | in |  |
| `DepressionAngle` | float | in |  |
| `JumpAttackShootPosOffset` | vec3 | in |  |
| `ChargeShootPosOffset` | vec3 | in |  |
| `RidingShootPosOffset` | float | in |  |
| `ScaleRate` | float | in |  |
| `IsTargetAim` | bool | in | `1` |
| `ShootStartPos` | vec3 | out |  |
| `ShootDir` | vec3 | out |  |

### OneShotChemicalSetIsUseLocalTemperature

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSetIsUseLocalTemperature(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in |  |

### OneShotChemicalSetTemporaryNoBurned

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSetTemporaryNoBurned(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoBurned` | bool | in | `0` |

### OneShotChemicalSetTemporaryNoBurning

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSetTemporaryNoBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValue` | bool | in | `0` |

### OneShotChemicalSetTemporaryNoFrozen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSetTemporaryNoFrozen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValue` | bool | in | `0` |

### OneShotChemicalSetWaterAmountLevel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSetWaterAmountLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Level` | int | in |  |

### OneShotChemicalSwitchGenerator

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalSwitchGenerator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotChemicalToggleHiddenKorokChemicalObject

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalToggleHiddenKorokChemicalObject(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneshotChemicalInvicible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChemicalInvicible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |

### QueryChemicalContactIceMagic

Query. `game.query.ChemicalContactIceMagic(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChmObjIndex` | int | in | `-1` |
| `IsContactIceMagic` | bool | out |  |

### QueryChemicalContactWater

Query. `game.query.ChemicalContactWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactWater` | bool | out |  |

### QueryChemicalElectricGetChargingRate

Query. `game.query.ChemicalElectricGetChargingRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryChemicalGetBalloonRaiseIntensityByContactCollection

Query; reads its owner (an actor: `"player"`). `game.query.ChemicalGetBalloonRaiseIntensityByContactCollection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContactCollectionName` | string | in |  |
| `SmallFireNum` | int | out |  |
| `NormalFireNum` | int | out |  |
| `BoostFireNum` | int | out |  |
| `StrongFireNum` | int | out |  |

### QueryChemicalGetBalloonRaiseIntensityByShapeCast

Query. `game.query.ChemicalGetBalloonRaiseIntensityByShapeCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CylinderRadius` | float | fixed |  |
| `CylinderLength` | float | fixed |  |
| `NormalFireIntensity` | float | out |  |
| `BoostFireIntensity` | float | out |  |
| `StrongFireIntensity` | float | out |  |

### QueryChemicalGetContactFirePosAndRadius

Query. `game.query.ChemicalGetContactFirePosAndRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Pos` | vec3 | out |  |
| `Radius` | float | out |  |

### QueryChemicalGetContactWindVelocity

Query. `game.query.ChemicalGetContactWindVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |
| `GustVelocity` | vec3 | out |  |

### QueryChemicalGetIgnitionRate

Query. `game.query.ChemicalGetIgnitionRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryChemicalGetSubState

Query. `game.query.ChemicalGetSubState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsElectrified` | bool | out |  |
| `IsLightning` | bool | out |  |
| `IsLightningSign` | bool | out |  |

### QueryChemicalIsActivated

Query. `game.query.ChemicalIsActivated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConditionChmObjIndex` | int | in | `0` |
| `IsChemicalActivated` | bool | out |  |

### QueryChemicalIsAnyActivated

Query. `game.query.ChemicalIsAnyActivated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChemicalActivated` | bool | out |  |

### QueryChemicalIsBurning

Query. `game.query.ChemicalIsBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryChemicalIsContactElectricity_WithoutProof

Query. `game.query.ChemicalIsContactElectricity_WithoutProof(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactElectricity` | bool | out |  |

### QueryChemicalIsContactFire

Query. `game.query.ChemicalIsContactFire(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactFire` | bool | out |  |
| `IsContactDirectFire` | bool | out |  |
| `IsContactDirectFire_WithoutProof` | bool | out |  |
| `IsContactOffensiveFire` | bool | out |  |
| `IsContactStrongFire` | bool | out |  |
| `IsContactStrongFire_WithoutProof` | bool | out |  |
| `IsContactEnvFire` | bool | out |  |

### QueryChemicalIsContactSageSkill

Query. `game.query.ChemicalIsContactSageSkill(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `IsDirCheck` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryChemicalIsElectrified

Query. `game.query.ChemicalIsElectrified(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryChemicalIsElectrifiedByDirectLightning

Query. `game.query.ChemicalIsElectrifiedByDirectLightning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryChemicalIsEmitAny

Query. `game.query.ChemicalIsEmitAny(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryChemicalIsGetContactWaterAmountLevel

Query. `game.query.ChemicalIsGetContactWaterAmountLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContactWaterAmountLevel` | bool | out |  |
| `WaterAmountLevel` | int | out |  |
| `WaterAmoutLevelHittedChimicalIndex` | int | out |  |

### QueryChemicalIsIrradiated

Query; reads its owner (an actor: `"player"`). `game.query.ChemicalIsIrradiated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIrradiated` | bool | out |  |
| `IrradiatedLightIntensity` | float | out |  |

### QueryChemicalIsWet

Query. `game.query.ChemicalIsWet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWet` | bool | out |  |
| `WettingRate` | float | out |  |

### QueryChemicalRodLevelParam

Query. `game.query.ChemicalRodLevelParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `level` | int | out |  |
| `ShootableName` | string | out |  |
| `ExtraDamageRate` | float | out |  |
| `DivActorName` | string | out |  |
| `DivNum` | int | out |  |
| `DivAngle` | float | out |  |
| `DivDist` | float | out |  |
| `DivScaleRatio` | float | out |  |

### QueryChemicalRodWeaponTypeParam

Query. `game.query.ChemicalRodWeaponTypeParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChargeLevel` | int | in | `0` |
| `ChargeNum` | int | out |  |
| `ChargeInterval` | float | out |  |
| `ChargeInitAngle` | float | out |  |
| `ChargeAddShootAngle` | float | out |  |
| `JumpAttackShootPosOffset` | vec3 | out |  |
| `ChargeShootPosOffset` | vec3 | out |  |
| `RidingShootPosOffset` | float | out |  |
