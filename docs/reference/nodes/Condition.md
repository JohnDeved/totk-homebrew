<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Condition

30 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteConditionHoldDefrostSpeedRate

Execute. `game.execute.ConditionHoldDefrostSpeedRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Rate` | float | in |  |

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

### OneshotConditionSetForceDisableGustSmash

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetForceDisableGustSmash(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForce` | bool | in | `0` |

### OneshotConditionSetForceEnableGustSmash

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ConditionSetForceEnableGustSmash(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForce` | bool | in | `0` |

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
