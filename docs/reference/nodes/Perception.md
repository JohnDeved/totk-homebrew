<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Perception

163 nodes, by name. How to call them: [the nodes](README.md).

### ExecutePerceptionEmitNoise

Execute. `game.execute.PerceptionEmitNoise(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnlyEnter` | bool | fixed |  |
| `NoiseLevel` | float | in |  |
| `TargetPerceptionID` | ptr | in |  |
| `TargetLastPosition` | vec3 | in |  |
| `IsLoudNoise` | bool | in | `0` |
| `IsHighFrequency` | bool | in | `0` |

### ExecutePerceptionEmitTerror

Execute. `game.execute.PerceptionEmitTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TerrorEmitType` | [TerrorEmitType](../enums.md#terroremittype) | in | `Enemy` |
| `TerrorLevel` | float | in |  |
| `Radius` | float | in |  |
| `EmitPosOffset` | vec3 | in |  |

### ExecutePerceptionForceTrackOneFrame

Execute. `game.execute.PerceptionForceTrackOneFrame(params?, owner?)`.

### ExecutePerceptionRequestTrackPerceiveData

Execute. `game.execute.PerceptionRequestTrackPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `EmitterID` | ptr | in |  |

### OneShotPerceptionChangeDefaultFilter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionChangeDefaultFilter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionFilter` | int | in |  |

### OneShotPerceptionChangeDefaultFilterSense

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionChangeDefaultFilterSense(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionFilter` | int | in |  |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotPerceptionChangeSenseScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionChangeSenseScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `Scale` | float | in |  |

### OneShotPerceptionChangeStealth

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionChangeStealth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableHearingAndTerror` | bool | fixed |  |
| `Bool` | bool | in | `0` |

### OneShotPerceptionForceTrackOneFrame

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionForceTrackOneFrame(params?, owner?)`.

### OneShotPerceptionKeepSenseParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionKeepSenseParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotPerceptionPauseUpdateSightMtx

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionPauseUpdateSightMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### OneShotPerceptionReceiverRegistIgnorePerceptionID

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionReceiverRegistIgnorePerceptionID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionID` | ptr | in |  |

### OneShotPerceptionRequestTrackPerceiveData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionRequestTrackPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `MemoryData` | ptr | in |  |
| `ActorLink` | ptr | in |  |

### OneShotPerceptionResetDefaultFilter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionResetDefaultFilter(params?, owner?)`.

### OneShotPerceptionResetDefaultFilterSense

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionResetDefaultFilterSense(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotPerceptionResetSenseScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionResetSenseScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotPerceptionResetTracked

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionResetTracked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `PerceptionID` | ptr | in |  |

### OneShotPerceptionSetEnableOrDisable

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ApplyToEmitter` | bool | fixed |  |
| `ApplyToReceiver` | bool | fixed |  |
| `IsEnable` | bool | in | `0` |

### OneShotPerceptionSetEnableSense

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionSetEnableSense(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsEnabled` | bool | in | `1` |

### OneshotPerceptionReceiverSetIsTemporaryUseNoOffsetBoneMatrixRayCast

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.PerceptionReceiverSetIsTemporaryUseNoOffsetBoneMatrixRayCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### QueryPerceptionAppendDataList

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DataLists` | ?0x6790c0 | ? |  |
| `PerceiveDataList` | ptr | out |  |

### QueryPerceptionCheckTerrorEmitType

Query. `game.query.PerceptionCheckTerrorEmitType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `TerrorEmitType` | [TerrorEmitType](../enums.md#terroremittype) | in | `Invalid` |
| `Bool` | bool | out |  |

### QueryPerceptionCompareConditionAttackTypeSpecialParts

Query. `game.query.PerceptionCompareConditionAttackTypeSpecialParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionBase

Query. `game.query.PerceptionCompareConditionBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionDistance

Query. `game.query.PerceptionCompareConditionDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionDistanceToTargetPos

Query. `game.query.PerceptionCompareConditionDistanceToTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |
| `Postion` | vec3 | in |  |

### QueryPerceptionCompareConditionEmitLevel

Query. `game.query.PerceptionCompareConditionEmitLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `System` |

### QueryPerceptionCompareConditionParty

Query. `game.query.PerceptionCompareConditionParty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionPerceiveLevel

Query. `game.query.PerceptionCompareConditionPerceiveLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionSameAffiliation

Query. `game.query.PerceptionCompareConditionSameAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionTargetAffiliationsIndex

Query. `game.query.PerceptionCompareConditionTargetAffiliationsIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionTargetersNum

Query. `game.query.PerceptionCompareConditionTargetersNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionCompareConditionTerrorEmitTypeForNPCPreference

Query. `game.query.PerceptionCompareConditionTerrorEmitTypeForNPCPreference(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Descending` | bool | fixed |  |
| `AdditionalCompare` | ptr | in |  |
| `Compare` | ptr | out |  |

### QueryPerceptionDataIsSuspiciousFlagOn

Query. `game.query.PerceptionDataIsSuspiciousFlagOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryPerceptionDataListGetSize

Query. `game.query.PerceptionDataListGetSize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `Size` | int | out |  |

### QueryPerceptionEmitDataIsBeingManipulatedBySpecialPower

Query. `game.query.PerceptionEmitDataIsBeingManipulatedBySpecialPower(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryPerceptionExclusionFilterActorID

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `ActorID` | ptr | in |  |

### QueryPerceptionExtractPerceiveData

Query. `game.query.PerceptionExtractPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `Velocity` | vec3 | out |  |
| `PerceiveState` | int | out |  |
| `BrainVerb` | int | out |  |
| `MainActionVerb` | int | out |  |
| `SubActionVerb` | int | out |  |
| `TransceiverID` | int | out |  |
| `PerceptionID` | ptr | out |  |
| `PerceptionLevel` | float | out |  |
| `IsRidingModeValid` | bool | out |  |
| `RidingMode` | int | out |  |
| `IsHearningEmitLoudNoise` | bool | out |  |

### QueryPerceptionFilter

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilterMode` | int | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `Filters` | ?0x6790c0 | ? |  |
| `Compares` | ptr | in |  |
| `IsValid` | bool | out |  |
| `PerceiveData` | ptr | out |  |
| `FilteredAndSortedPerceiveDataList` | ptr | out |  |

### QueryPerceptionFilterActorName

Query. `game.query.PerceptionFilterActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `String` | string | in | `0` |

### QueryPerceptionFilterActorTag

Query. `game.query.PerceptionFilterActorTag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `ActorTag` | string | in |  |

### QueryPerceptionFilterAffiliationComponent

Query. `game.query.PerceptionFilterAffiliationComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |

### QueryPerceptionFilterAffinity

Query. `game.query.PerceptionFilterAffinity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `PerceptionEmitAffinity` | int | in |  |

### QueryPerceptionFilterAffinityAndGetPerceiveData

Query. `game.query.PerceptionFilterAffinityAndGetPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckIsAlive` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `PerceptionEmitAffinity` | int | in |  |
| `PerceiveData` | ptr | out |  |
| `IsValidData` | bool | out |  |

### QueryPerceptionFilterBase

Query; reads its owner (an actor: `"player"`). `game.query.PerceptionFilterBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `PerceiveData` | ptr | out |  |
| `IsValidData` | bool | out |  |
| `StrongInterestType` | int | out |  |
| `IsOverrideBallon` | bool | out |  |

### QueryPerceptionFilterBoneEnemyArm

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `BoneEnemyRace` | int | in |  |

### QueryPerceptionFilterBoneEnemyHead

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `BoneEnemyRace` | int | in |  |

### QueryPerceptionFilterBoneEnemySameActor

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterByActionVerbAttribute

Query. `game.query.PerceptionFilterByActionVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `ActionVerbAttribute` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in |  |

### QueryPerceptionFilterByAffordance

Query. `game.query.PerceptionFilterByAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `Affordance` | int | in |  |

### QueryPerceptionFilterByRayCast

Query. `game.query.PerceptionFilterByRayCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `IsCheckSelf` | bool | fixed |  |
| `IsSetSelfLayer` | bool | fixed |  |
| `IsSetEnableHitOverlap` | bool | fixed |  |
| `StartPos` | vec3 | in |  |
| `EndPosOffset` | vec3 | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitToBlockable` |

### QueryPerceptionFilterCarryBoxContainFavoriteFoods

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionAboveSelf

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `ConsiderAboveDistance` | float | in |  |

### QueryPerceptionFilterConditionActionVerbAttribute

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Attribute` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Attack` |

### QueryPerceptionFilterConditionAffinity

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Affinity` | int | in |  |

### QueryPerceptionFilterConditionAffordance

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Affordance` | int | in |  |

### QueryPerceptionFilterConditionAnd

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Filters` | ?0x6790c0 | ? |  |

### QueryPerceptionFilterConditionAngle

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `AngleDeg` | float | in |  |

### QueryPerceptionFilterConditionAttachment

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionAttachmentNotFavoriteFood

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionBase

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionBattleTargetAffiliation

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Affiliation` | int | in |  |

### QueryPerceptionFilterConditionBossOrderIgnoreList

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `BossOrderData` | ptr | in |  |

### QueryPerceptionFilterConditionBrainVerbAttribute

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Attribute` | int | in |  |

### QueryPerceptionFilterConditionBurning

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionCanReserveInteraction

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionCombined

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionConfuseBattleTargetEnemy

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionConfusion

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionContainFavoriteFoods

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionDamageAffiliation

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Affiliation` | int | in |  |

### QueryPerceptionFilterConditionDistance

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Distance` | float | in |  |

### QueryPerceptionFilterConditionDistanceToTargetPos

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `TargetPos` | vec3 | in |  |
| `Distance` | float | in |  |

### QueryPerceptionFilterConditionDog

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionEnemyRoles

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `EnemyRoles` | int | in |  |

### QueryPerceptionFilterConditionExtractKorokCarryPassengerPair

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionFoods

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `IsOnlyFavoriteFood` | bool | in | `0` |

### QueryPerceptionFilterConditionHighFrequency

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionHorseEscapeTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in |  |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `IgnorePlayer` | bool | in |  |

### QueryPerceptionFilterConditionIActorTag

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Tag` | string | in |  |

### QueryPerceptionFilterConditionImaginaryAutoBuildedActor

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionInsideTerritory

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionInterestEmitType

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `InterestEmitType` | int | in |  |

### QueryPerceptionFilterConditionIsAlive

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsBeingGrabbedByUltraHand

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsBeingManipulatedByAutoBuilder

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsInCave

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsInMemory

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `EatItem` |

### QueryPerceptionFilterConditionIsIndoor

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsLevelGreaterThan

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Level` | float | in |  |
| `ContainsEqual` | bool | in | `0` |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `System` |

### QueryPerceptionFilterConditionIsNotStealthAttackTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsPlayerInteracted

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsRewindingByReverseRecorder

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionIsZonauGear

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionLOS

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `IsUseChemicalPos` | bool | fixed |  |
| `IsAcceptChemicalRadius` | bool | fixed |  |
| `AcceptDist` | float | in |  |
| `ClosePointRadius` | float | in |  |

### QueryPerceptionFilterConditionLiftable

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `LiftPurpose` | int | in |  |

### QueryPerceptionFilterConditionLiftableBindState

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionLiftableOnGround

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionLiftableOnGroundFavoriteFood

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionLikeLikeConfuse

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionNPCBattleTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionNPCEscapeTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionNPCTargetNum

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `TargetMax` | int | in | `3` |

### QueryPerceptionFilterConditionOr

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Filters` | ?0x6790c0 | ? |  |

### QueryPerceptionFilterConditionPerceptionID

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `PerceptionID` | ptr | in |  |

### QueryPerceptionFilterConditionPreActorLink

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionRidableRiddenType

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `RiderType` | [RiderType](../enums.md#ridertype) | in |  |

### QueryPerceptionFilterConditionRiderTargetAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `RidableSeatIndex` | int | in | `0` |

### QueryPerceptionFilterConditionRiderTargetLastUserAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `RidableSeatIndex` | int | in | `0` |

### QueryPerceptionFilterConditionRidingTargetRidableType

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `RidableType` | int | in |  |

### QueryPerceptionFilterConditionSageTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionSelectByBool

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Bool` | bool | in | `0` |
| `TrueFilter` | ptr | in |  |
| `FalseFilter` | ptr | in |  |

### QueryPerceptionFilterConditionSightDown

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionSpeed

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Speed` | float | in |  |

### QueryPerceptionFilterConditionSuspiciousFlag

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### QueryPerceptionFilterConditionTargetAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionTargetLastUserAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionTargetOrSameLastUserAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterConditionTargetSlot

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### QueryPerceptionFilterConditionTerrorEmitType

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `TerrorEmitType` | [TerrorEmitType](../enums.md#terroremittype) | in | `Invalid` |

### QueryPerceptionFilterConditionVerticalRangeToAimPos

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `AimPos` | vec3 | in |  |
| `Distance` | float | in |  |

### QueryPerceptionFilterDistance

Query. `game.query.PerceptionFilterDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `F32` | float | in |  |

### QueryPerceptionFilterExcludeTerror

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsCombined

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsInCreatorDir

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `SubsAngle` | float | in |  |
| `SubsAngleNear` | float | in |  |
| `NormalAngleDist` | float | in |  |

### QueryPerceptionFilterIsInHeight

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `MaxHeight` | float | in |  |
| `MinHeight` | float | in |  |

### QueryPerceptionFilterIsInWater

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsMatchPerceiveState

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `PerceiveState` | int | in |  |

### QueryPerceptionFilterIsPlayerLastUser

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsSafeFromTarget

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Distance` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### QueryPerceptionFilterIsTargetPosOnValidNavMesh

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `SearchRadius` | float | in |  |

### QueryPerceptionFilterIsUngettableInWater

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsValidDoActionBase

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterIsValidLiftDoAction

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterNotSpecifyAffinity

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `Affinity` | int | in |  |

### QueryPerceptionFilterPickById

Query. `game.query.PerceptionFilterPickById(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `PerceptionID` | ptr | in |  |
| `PerceiveData` | ptr | out |  |
| `IsValidData` | bool | out |  |

### QueryPerceptionFilterRayCastHit

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `StartOffset` | float | in |  |
| `EndOffset` | float | in |  |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in |  |
| `SubLayerHitMask` | int | in |  |

### QueryPerceptionFilterReactionNoizeAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `IsFilterConditionHighFrequency` | bool | fixed |  |

### QueryPerceptionFilterReactionNoizeLastUserAffiliations

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |
| `IsFilterConditionHighFrequency` | bool | fixed |  |

### QueryPerceptionFilterSpecialParts

Query. refused: a parameter of a type not known.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsActive` | bool | in | `1` |
| `LowerPriorityFilters` | ?0x6790c0 | ? |  |
| `Filter` | ptr | out |  |

### QueryPerceptionFilterSpeed

Query. `game.query.PerceptionFilterSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `F32` | float | in |  |

### QueryPerceptionFilterTargetAffiliations

Query. `game.query.PerceptionFilterTargetAffiliations(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |

### QueryPerceptionFilterTerrorEmitType

Query. `game.query.PerceptionFilterTerrorEmitType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `TerrorEmitType` | [TerrorEmitType](../enums.md#terroremittype) | in |  |

### QueryPerceptionFilterVerticalDistance

Query. `game.query.PerceptionFilterVerticalDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Invert` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `F32` | float | in |  |

### QueryPerceptionGetAffiliationFromPerceptionData

Query. `game.query.PerceptionGetAffiliationFromPerceptionData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `AffiliationType` | int | out |  |

### QueryPerceptionGetDirAwayFromAllies

Query. `game.query.PerceptionGetDirAwayFromAllies(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FacePos` | vec3 | in |  |
| `IgnoreOppsiteDirToFace` | bool | in | `1` |
| `ValidDistance` | float | in |  |
| `IsAwayFromFire` | bool | in | `0` |
| `IsCheckCounter` | bool | in | `0` |
| `Counter` | float | in |  |
| `IsResultValid` | bool | out |  |
| `ResultDir` | vec3 | out |  |
| `IsContactFire` | bool | out |  |
| `DirToContactFire` | vec3 | out |  |
| `IsUpdateResultDir` | bool | out |  |

### QueryPerceptionGetListCount

Query. `game.query.PerceptionGetListCount(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `Count` | int | out |  |

### QueryPerceptionGetPerceiveDataFromList

Query. `game.query.PerceptionGetPerceiveDataFromList(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | fixed |  |
| `PerceiveDataList` | ptr | in |  |
| `PerceiveData` | ptr | out |  |
| `IsValidData` | bool | out |  |

### QueryPerceptionGetSenseHearingRange

Query. `game.query.PerceptionGetSenseHearingRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Range` | float | out |  |

### QueryPerceptionGetSenseScale

Query; reads its owner (an actor: `"player"`). `game.query.PerceptionGetSenseScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `Scale` | float | out |  |

### QueryPerceptionGetSenseSightParam

Query. `game.query.PerceptionGetSenseSightParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DiscoverHorizontalRange` | float | out |  |
| `DiscoverVerticalRangeMin` | float | out |  |
| `DiscoverVerticalRangeMax` | float | out |  |

### QueryPerceptionGetTargetIDFromPerceptionData

Query. `game.query.PerceptionGetTargetIDFromPerceptionData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `TargetPerceptionID` | ptr | out |  |
| `TargetLastPosition` | vec3 | out |  |

### QueryPerceptionIsBoss

Query. `game.query.PerceptionIsBoss(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveDataList` | ptr | in |  |
| `PerceiveData` | ptr | out |  |
| `IsValidData` | bool | out |  |

### QueryPerceptionIsPlayerDiscoveredBySenseType

Query. `game.query.PerceptionIsPlayerDiscoveredBySenseType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Intuition` |
| `IsPlayerDiscovered` | bool | out |  |

### QueryPerceptionIsPositionWithinHearing

Query. `game.query.PerceptionIsPositionWithinHearing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `IsWithinHearing` | bool | out |  |

### QueryPerceptionIsPositionWithinSight

Query. `game.query.PerceptionIsPositionWithinSight(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `RangeType` | int | in |  |
| `CheckObstructionWithRayCast` | bool | in | `0` |
| `IsInside` | bool | out |  |

### QueryPerceptionIsSenseTypeEnabled

Query. `game.query.PerceptionIsSenseTypeEnabled(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sensor` |
| `IsEnabled` | bool | out |  |

### QueryPerceptionIsSetCustomSenseParameter

Query. `game.query.PerceptionIsSetCustomSenseParameter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `Key` | string | in |  |
| `Bool` | bool | out |  |

### QueryPerceptionIsSightToPlayerBlockedBySmoke

Query. `game.query.PerceptionIsSightToPlayerBlockedBySmoke(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryPerceptionLightMode

Query. `game.query.PerceptionLightMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryPerceptionMakePerceiveDataList

Query. `game.query.PerceptionMakePerceiveDataList(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `PerceiveDataList` | ptr | out |  |

### QueryPerceptionSortPerceiveDataList

Query. `game.query.PerceptionSortPerceiveDataList(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SortMethod` | int | fixed |  |
| `Descending` | bool | fixed |  |
| `PerceiveDataList` | ptr | in |  |
