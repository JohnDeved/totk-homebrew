<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Target

55 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteTargetSetFromPosAndRot

Execute; reads its owner (an actor: `"player"`). `game.execute.TargetSetFromPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `TargetPosForMovement` |
| `TargetPos` | vec3 | in |  |
| `TargetRot` | ptr | in |  |
| `TargetVelocity` | vec3 | in |  |

### ExecuteTargetSetInfoFromPerceiveData

Execute. `game.execute.TargetSetInfoFromPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsUpdateFromActorLink` | bool | in | `0` |

### OneShotTargetChangeAutoUpdateSenseType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetChangeAutoUpdateSenseType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneShotTargetClearAllSlotInfos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetClearAllSlotInfos(params?, owner?)`.

### OneShotTargetClearSlotInfo

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneShotTargetCopyTargetSlot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetCopyTargetSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CopyFrom` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `CopyTo` | [TargetSlots](../enums.md#targetslots) | in |  |

### OneShotTargetEquipTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetEquipTarget(params?, owner?)`.

### OneShotTargetSetFromActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetFromActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TargetActor` | ptr | in |  |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsUpdateFromActorLink` | bool | in | `0` |

### OneShotTargetSetFromPerceptionID

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetFromPerceptionID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `TargetPerceptionID` | ptr | in |  |
| `SetLastPositionIfNotFound` | bool | in | `1` |
| `TargetLastPosition` | vec3 | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `EnableAutomaticUpdate` | bool | in | `1` |
| `IsTrack` | bool | in | `0` |
| `FoundTargetFromSense` | bool | out |  |

### OneShotTargetSetFromPosAndRot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetFromPosAndRot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `TargetPosForMovement` |
| `TargetPos` | vec3 | in |  |
| `TargetRot` | ptr | in |  |
| `TargetVelocity` | vec3 | in |  |

### OneShotTargetSetFromRiderTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetFromRiderTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `RidableSeatIndex` | int | in | `0` |
| `RiderTargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneShotTargetSetInfoFromPerceiveData

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetInfoFromPerceiveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Sense` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsUpdateFromActorLink` | bool | in | `0` |

### OneShotTargetSetInfoFromTargetInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetInfoFromTargetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TargetInfo` | ptr | in |  |
| `SenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `IsUpdateFromActorLink` | bool | in | `0` |

### OneShotTargetSetRiderAsTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetRiderAsTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `RidableSeatIndex` | int | in | `0` |

### OneShotTargetSetTargetInfoByPtr

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetSetTargetInfoByPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `TargetInfoConstPtr` | ptr | in |  |
| `TargetInfoPtr` | ptr | in |  |

### OneshotTargetReplaceTargetSetMemory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.TargetReplaceTargetSetMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `MemroyType` | [MemoryType](../enums.md#memorytype) | in | `Any` |

### QueryTargetActorHasAffordance

Query. `game.query.TargetActorHasAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Affordance` | int | in |  |
| `Bool` | bool | out |  |

### QueryTargetActorIsCombined

Query. `game.query.TargetActorIsCombined(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValid` | bool | out |  |
| `IsCombined` | bool | out |  |

### QueryTargetActorIsPermitLiftFriendly

Query. `game.query.TargetActorIsPermitLiftFriendly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsAlive` | bool | out |  |
| `IsPermitPrepareLiftFriendly` | bool | out |  |
| `IsPermitLiftFriendly` | bool | out |  |

### QueryTargetActorIsisTargetAffiliationOrActorTag

Query. `game.query.TargetActorIsisTargetAffiliationOrActorTag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetGetActorName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `ActorName` | string | out |  |

### QueryTargetGetBurningPosAndRadius

Query. `game.query.TargetGetBurningPosAndRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Chemical` |
| `IsValid` | bool | out |  |
| `BurningPos` | vec3 | out |  |
| `BurningRadius` | float | out |  |

### QueryTargetGetCctLastSurfaceLinearVelocity

Query. `game.query.TargetGetCctLastSurfaceLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValid` | bool | out |  |
| `LastSurfaceLinearVelocity` | vec3 | out |  |

### QueryTargetGetDangerLevel

Query. `game.query.TargetGetDangerLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `DangerLevel` | int | out |  |

### QueryTargetGetPerceptionEmitterIDActorOrPosition

Query. `game.query.TargetGetPerceptionEmitterIDActorOrPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValidTargetInfo` | bool | out |  |
| `PerceptionEmitterID` | ptr | out |  |

### QueryTargetGetTargetAffiliation

Query. `game.query.TargetGetTargetAffiliation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Affiliation` | int | out |  |

### QueryTargetGetTargetInfoActor

Query; reads its owner (an actor: `"player"`). `game.query.TargetGetTargetInfoActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValidTargetInfo` | bool | out |  |
| `IsTargetInfoUpToDate` | bool | out |  |
| `LastUpdatedPos` | vec3 | out |  |
| `LastUpdatedAttackPos` | vec3 | out |  |
| `LastUpdatedLookAtPos` | vec3 | out |  |
| `LastUpdatedRot` | ptr | out |  |
| `LastUpdatedLinearVelocity` | vec3 | out |  |
| `FrameTimeSinceLastUpdate` | float | out |  |
| `FrameTimeSinceTargetSet` | float | out |  |
| `PerceptionEmitterID` | ptr | out |  |
| `TransceiverID` | ptr | out |  |
| `Affinity` | int | out |  |
| `isForbidAttackPermission` | bool | out |  |

### QueryTargetGetTargetInfoActorOrPosition

Query; reads its owner (an actor: `"player"`). `game.query.TargetGetTargetInfoActorOrPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValidTargetInfo` | bool | out |  |
| `Position` | vec3 | out |  |
| `IsValidRot` | bool | out |  |
| `Rot` | ptr | out |  |
| `IsValidVelocity` | bool | out |  |
| `Velocity` | vec3 | out |  |

### QueryTargetGetTargetInfoActorSafeAccessorGetPos

Query. `game.query.TargetGetTargetInfoActorSafeAccessorGetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValidTargetInfo` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `TargetRot` | ptr | out |  |

### QueryTargetGetTargetInfoPosition

Query; reads its owner (an actor: `"player"`). `game.query.TargetGetTargetInfoPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `TargetPosForMovement` |
| `IsValidTargetInfo` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsTargetRotValid` | bool | out |  |
| `TargetRot` | ptr | out |  |
| `TargetVel` | vec3 | out |  |

### QueryTargetGetTargetInfoPtr

Query. `game.query.TargetGetTargetInfoPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TargetInfo` | ptr | out |  |

### QueryTargetGetTargetPosActor

Query. `game.query.TargetGetTargetPosActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `IsValidTargetInfo` | bool | out |  |
| `LastUpdatedPos` | vec3 | out |  |

### QueryTargetGetWeaponType

Query. `game.query.TargetGetWeaponType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsNotTargetWeapon` | bool | out |  |
| `WeaponType` | int | out |  |

### QueryTargetIsBurning

Query. `game.query.TargetIsBurning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsCharacterMoveStateEqual

Query. `game.query.TargetIsCharacterMoveStateEqual(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `MoveState` | int | in |  |
| `Bool` | bool | out |  |

### QueryTargetIsConfusion

Query. `game.query.TargetIsConfusion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsDefeated

Query. `game.query.TargetIsDefeated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsElectricShock

Query. `game.query.TargetIsElectricShock(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsFrozen

Query. `game.query.TargetIsFrozen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsLastLiftableOnGround

Query. `game.query.TargetIsLastLiftableOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsLastRiding

Query. `game.query.TargetIsLastRiding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsRiding` | bool | out |  |
| `TargetRidableType` | int | out |  |

### QueryTargetIsMatchTargetSlot

Query. `game.query.TargetIsMatchTargetSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlotA` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TargetSlotB` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsMyselfInEscapeTarget

Query. `game.query.TargetIsMyselfInEscapeTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetting` | bool | out |  |

### QueryTargetIsOnUpdateSence

Query. `game.query.TargetIsOnUpdateSence(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Enable` | bool | out |  |

### QueryTargetIsPlayerCarryBoxContainFavoriteFoods

Query. `game.query.TargetIsPlayerCarryBoxContainFavoriteFoods(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsProgressTemporaryReturnConditionOnInaccessible

Query. `game.query.TargetIsProgressTemporaryReturnConditionOnInaccessible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Result` | int | out |  |

### QueryTargetIsSameTarget

Query. `game.query.TargetIsSameTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionData` | ptr | in |  |
| `PerceptionID` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsSameTarget` | bool | out |  |

### QueryTargetIsSuspiciousFlagOn

Query. `game.query.TargetIsSuspiciousFlagOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsTargetingThisActor

Query. `game.query.TargetIsTargetingThisActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |

### QueryTargetIsUngettableInWater

Query. `game.query.TargetIsUngettableInWater(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsUngettable` | bool | out |  |

### QueryTargetIsValid

Query. `game.query.TargetIsValid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValid` | bool | out |  |

### QueryTargetIsValidTerrorEmitType

Query. `game.query.TargetIsValidTerrorEmitType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TerrorEmitType` | [TerrorEmitType](../enums.md#terroremittype) | in | `Invalid` |
| `Bool` | bool | out |  |
| `IsValidTerror` | bool | out |  |

### QueryTargetLinkGetPerceptionIDByAffordanceBase

Query. `game.query.TargetLinkGetPerceptionIDByAffordanceBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorAffordance` | int | in |  |
| `IgnoreLosDistance` | float | in |  |
| `IsFoundValidActor` | bool | out |  |
| `PerceptionID` | ptr | out |  |

### QueryTargetMoveAttackRange

Query. `game.query.TargetMoveAttackRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `TargetPos` | vec3 | in |  |
| `OffsetLR` | float | in |  |
| `AttackFrame` | float | in |  |
| `AddAttackRange` | float | in |  |
| `SpeedClampMax` | float | in |  |
| `IsWeaponRange` | bool | in | `0` |
| `WeaponRange` | float | in |  |
| `IsAttackRange` | bool | out |  |

### QueryTargetPosOffset

Query. `game.query.TargetPosOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnoreY` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `Offset` | float | in |  |
| `ClampMin` | float | in |  |
| `ClampMax` | float | in |  |
