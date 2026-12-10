<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-O

50 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteObjectPlayASWithBurnState

Execute. `game.execute.ObjectPlayASWithBurnState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnWaitASName` | string | in | `BurnOnWait` |
| `OnToOffASName` | string | in | `BurnOffFromOn` |
| `OffToOnASName` | string | in | `BurnOnFromOff` |
| `ASSlot` | int | in | `0` |

### ExecuteOcclusionSoundTest

Execute. `game.execute.OcclusionSoundTest(params?, owner?)`.

### ExecuteOctarockStoneKeepPredation

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnablePredation` | bool | fixed |  |
| `UseEquipmentUser` | bool | fixed |  |

### ExecuteOctarockStoneRequestUpdateBrain

Execute. `game.execute.OctarockStoneRequestUpdateBrain(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseNormalBrainSkip` | bool | in | `1` |

### ExecuteOffOcculutionCulling

Execute. `game.execute.OffOcculutionCulling(params?, owner?)`.

### ExecuteOneShotRequestGameScreenCapture

Execute. `game.execute.OneShotRequestGameScreenCapture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | int | in |  |

### ExecuteOneShotRequestGameScreenCaptureResize

Execute. `game.execute.OneShotRequestGameScreenCaptureResize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | int | in |  |

### ExecuteOneTouchConnectionEffect

Execute. refused: it has member objects its constructor makes.

### ExecuteOperate3DShopGoodsByNPC

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteOrchestraMemberDucking

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceNear` | float | in |  |
| `DistanceFar` | float | in |  |
| `DuckingIncreaseMaxStep` | float | in |  |
| `DuckingDecreaseMaxStep` | float | in |  |

### ExecuteOrderUpdateInBattle

Execute. `game.execute.OrderUpdateInBattle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CounterKey` | string | fixed |  |
| `CounterValueKey` | string | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `IsNarrow` | bool | in | `0` |

### OneShotOwnedHorseCompactOwnedHorses

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseCompactOwnedHorses(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OwnedHorsesNum` | int | out |  |

### OneShotOwnedHorseIgnitionCreatedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseIgnitionCreatedHorse(params?, owner?)`.

### OneShotOwnedHorseRegistAsLastRiddenAnimal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRegistAsLastRiddenAnimal(params?, owner?)`.

### OneShotOwnedHorseRequestChangeHorseTack

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRequestChangeHorseTack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseTack` | int | in |  |
| `HorseTackActorName` | string | in |  |

### OneShotOwnedHorseRequestChangeIgnoreDuckingVolume

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRequestChangeIgnoreDuckingVolume(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIgnoreDuckingVolume` | bool | in | `0` |

### OneShotOwnedHorseRequestDeleteLastRiddenAnimal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRequestDeleteLastRiddenAnimal(params?, owner?)`.

### OneShotOwnedHorseRequestDisplayUICannotComeHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRequestDisplayUICannotComeHorse(params?, owner?)`.

### OneShotOwnedHorseRequestPlayEventAS

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseRequestPlayEventAS(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Event` | int | in |  |

### OneShotOwnedHorseResurrectHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseResurrectHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `ResurrectedIndex` | int | out |  |

### OneShotOwnedHorseSaveObjectsOfOwnedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseSaveObjectsOfOwnedHorse(params?, owner?)`.

### OneShotOwnedHorseSetLastRiddenAnimalToHorseOfHorseInnChallenge001

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseSetLastRiddenAnimalToHorseOfHorseInnChallenge001(params?, owner?)`.

### OneShotOwnedHorseUnregistLastRiddenAnimal

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OwnedHorseUnregistLastRiddenAnimal(params?, owner?)`.

### OperateAND

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### OperateANDFixInputTrue

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### OperateANDPulse

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### OperateAddInt

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Int_A` | int | in | `0` |
| `Int_B` | int | in | `0` |
| `Int` | int | out |  |

### OperateAddIntMulti

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IntMulti` | int | in | `0` |
| `Total` | int | out |  |

### OperateBoolCount

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Int` | int | out |  |

### OperateCheckNullptr

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ConstVoidPointer` | ptr | in |  |
| `EqualNullptr` | bool | out |  |
| `NotEqualNullptr` | bool | out |  |

### OperateCompareF32

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32_A` | float | in |  |
| `F32_B` | float | in |  |
| `A_Smaller` | bool | out |  |
| `Equal` | bool | out |  |
| `A_Bigger` | bool | out |  |

### OperateCompareInt

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Int_A` | int | in | `0` |
| `Int_B` | int | in | `0` |
| `A_Smaller` | bool | out |  |
| `Equal` | bool | out |  |
| `A_Bigger` | bool | out |  |

### OperateConditionalF32

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `TrueValue` | float | in |  |
| `FalseValue` | float | in |  |
| `F32` | float | out |  |

### OperateGameDataAllocAutogenGameData

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `__GUIDHash` | int | fixed |  |
| `IsWrite` | bool | in | `0` |
| `Bool` | bool | in | `0` |

### OperateIsInTimeRange

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HourA` | int | in | `0` |
| `MinA` | int | in | `0` |
| `HourB` | int | in | `12` |
| `MinB` | int | in | `0` |
| `HourC` | int | in | `24` |
| `MinC` | int | in | `0` |
| `Bool` | bool | out |  |

### OperateMathLessThanS32

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Int` | int | in |  |
| `IntBase` | int | in |  |
| `Bool` | bool | out |  |

### OperateOR

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### OperateORFixInputTrue

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### OperateORPulse

Operate. refused: a logic graph's operator (a script's own arithmetic does it).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoolMulti` | ?0x61108c | ? | `0` |
| `UpdateOnce` | bool | in | `0` |

### QueryOctarockGroundGetWigBreakEscapePos

Query. `game.query.OctarockGroundGetWigBreakEscapePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnemyTargetPos` | vec3 | in |  |
| `FromTargetDist` | float | in |  |
| `EscapePos` | vec3 | out |  |
| `IsFoundEscapePos` | bool | out |  |

### QueryOctarockHelmetDamagedByAttackGrave

Query. `game.query.OctarockHelmetDamagedByAttackGrave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsByAttackGrave` | bool | out |  |

### QueryOffsetTypeTargetPos

Query. `game.query.OffsetTypeTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `OffsetType` | int | in |  |
| `OffsetPos` | vec3 | in |  |

### QueryOrderedBranch

Query. `game.query.OrderedBranch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `IsChoiceRandom` | bool | in | `0` |
| `Result` | int | out |  |
| `ResultStableHostelType` | int | out |  |
| `ResultStableHostelTypeText` | string | out |  |

### QueryOutputLiftPurpose

Query. `game.query.OutputLiftPurpose(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftPurpose` | int | fixed |  |
| `OutLiftPurpose` | int | out |  |

### QueryOwnedHorseCheckHorseDeadCause

Query. `game.query.OwnedHorseCheckHorseDeadCause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `DeadCause` | int | out |  |

### QueryOwnedHorseExistsDeadHorse

Query. `game.query.OwnedHorseExistsDeadHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryOwnedHorseIsCreatingHorse

Query. `game.query.OwnedHorseIsCreatingHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryOwnedHorseIsOwnedHorse

Query. `game.query.OwnedHorseIsOwnedHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryOwnedHorseIsOwnedHorseEquipHorseTack

Query. `game.query.OwnedHorseIsOwnedHorseEquipHorseTack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseTack` | int | in |  |
| `HorseTackActorName` | string | in |  |
| `Bool` | bool | out |  |

### QueryOwningObjectPlayerInterference

Query. `game.query.OwningObjectPlayerInterference(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckBrokenInterferedOnly` | bool | in | `0` |
| `PlayerInterference` | int | out |  |
