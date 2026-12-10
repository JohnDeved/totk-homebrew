<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-N

54 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteNPCSetTargetBBWhenPatrolMove

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### ExecuteNPCTerrorPathFindingUserUsePathfinding

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseTargetPosForNowFunctionPosValid` | bool | fixed |  |
| `NavMeshCheckType` | int | out |  |

### ExecuteNavMeshThroughTar

Execute. refused: it has member objects its constructor makes.

### ExecuteNestHoldCustomTerritoryKey

Execute. `game.execute.NestHoldCustomTerritoryKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |

### ExecuteNestHoldForceTerritoryScaleForReturnHome

Execute. `game.execute.NestHoldForceTerritoryScaleForReturnHome(params?, owner?)`.

### ExecuteNestHoldUpdateHomePos

Execute. `game.execute.NestHoldUpdateHomePos(params?, owner?)`.

### ExecuteNestSetIsInfinityTerritoryRadius

Execute. `game.execute.NestSetIsInfinityTerritoryRadius(params?, owner?)`.

### ExecuteNestSetTerritoryShapeOffsetTarget

Execute. `game.execute.NestSetTerritoryShapeOffsetTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPerceiveData` | ptr | in |  |

### OneShotNavMeshObjectRequestAddToWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavMeshObjectRequestAddToWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `index` | int | in | `0` |

### OneShotNavMeshObjectRequestAddToWorldAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavMeshObjectRequestAddToWorldAll(params?, owner?)`.

### OneShotNavMeshObjectRequestRemoveFromWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavMeshObjectRequestRemoveFromWorld(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `index` | int | in | `0` |

### OneShotNavMeshObjectRequestRemoveFromWorldAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavMeshObjectRequestRemoveFromWorldAll(params?, owner?)`.

### OneShotNestClearCustomTerritoryKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NestClearCustomTerritoryKey(params?, owner?)`.

### OneShotNestSetCustomTerritoryKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NestSetCustomTerritoryKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |

### OneShotNewsPaperSetDeleteActorAfterChallengeClear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NewsPaperSetDeleteActorAfterChallengeClear(params?, owner?)`.

### OneShotNewsPaperUpdateTalkedFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NewsPaperUpdateTalkedFlag(params?, owner?)`.

### OneShotNextCookingOverwiteEffectLevel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NextCookingOverwiteEffectLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectLevel` | float | in |  |

### OneShotNextCookingOverwiteEffectTime

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NextCookingOverwiteEffectTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectTime` | float | in |  |

### OneShotNextCookingOverwiteLifeRecover

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NextCookingOverwiteLifeRecover(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LifeRecover` | float | in |  |

### OneShotNextCookingOverwitePrice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NextCookingOverwitePrice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SellPrice` | int | in | `0` |

### OneShotNortifyCameraCutChange

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NortifyCameraCutChange(params?, owner?)`.

### OneShotNoticeActionGuideScreenClosable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NoticeActionGuideScreenClosable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasPicture` | bool | in | `0` |

### OneShotNoticeGetUIClosable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NoticeGetUIClosable(params?, owner?)`.

### OneShotNoticePictureBookEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NoticePictureBookEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventType` | string | in |  |

### OneShotNotifyHintVoiceMgrStartSageSkill

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NotifyHintVoiceMgrStartSageSkill(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneshotNavCharaRequestAddToWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavCharaRequestAddToWorld(params?, owner?)`.

### OneshotNavCharaRequestRemoveFromWorld

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NavCharaRequestRemoveFromWorld(params?, owner?)`.

### OneshotNearCreateCancelReservePos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NearCreateCancelReservePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | int | in | `-1` |

### OneshotNestArrivedToHomePosition

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.NestArrivedToHomePosition(params?, owner?)`.

### QueryNPCClearEnemyTerror

Query. `game.query.NPCClearEnemyTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EncountLength` | float | fixed |  |
| `IsBattling` | bool | in | `0` |
| `IsClearEnemyTerror` | bool | out |  |

### QueryNPCCorrectForwardSpeed

Query. `game.query.NPCCorrectForwardSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredSpeed` | float | in |  |
| `DesiredAngle` | float | in |  |
| `CorrectedSpeed` | float | out |  |

### QueryNPCNoCrouchOffAnime

Query. `game.query.NPCNoCrouchOffAnime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoCrouchOff` | bool | out |  |

### QueryNavMeshCheckLineOfSightDir

Query. `game.query.NavMeshCheckLineOfSightDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CharacterType` | int | in |  |
| `CharacterRadius` | float | in |  |
| `StartPos` | vec3 | in |  |
| `Direction` | vec3 | in |  |
| `Distance` | float | in |  |
| `HasLineOfSight` | bool | out |  |
| `IsValidActualStartPos` | bool | out |  |
| `ActualStartPos` | vec3 | out |  |
| `IsValidFinalPos` | bool | out |  |
| `FinalPos` | vec3 | out |  |
| `IsValidHitPos` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryNavMeshGetCurrentNavMeshFacePosition

Query. `game.query.NavMeshGetCurrentNavMeshFacePosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryNavMeshGetLOSPassDirection

Query. `game.query.NavMeshGetLOSPassDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsePosition` | bool | in | `0` |
| `CheckPos` | vec3 | in |  |
| `CheckDist` | float | in |  |
| `Direction` | vec3 | out |  |
| `IsPassFirstCheck` | bool | out |  |

### QueryNavmeshGetCharacterRadius

Query. `game.query.NavmeshGetCharacterRadius(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | out |  |

### QueryNavmeshGetClosestPointFromPos

Query. `game.query.NavmeshGetClosestPointFromPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `SearchRadius` | float | in |  |
| `CharacterType` | int | in |  |
| `IsValidFace` | bool | out |  |
| `FaceMaterial` | int | out |  |
| `HitPos` | vec3 | out |  |

### QueryNearAnchorPos

Query. `game.query.NearAnchorPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InstanceName` | string | in | `None` |
| `Mat33F` | ptr | out |  |
| `Position` | vec3 | out |  |
| `IsExist` | bool | out |  |

### QueryNearestWoodStoragePos

Query. `game.query.NearestWoodStoragePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessGetNearestPos` | bool | out |  |
| `NearestWoodStoragePos` | vec3 | out |  |

### QueryNestCheckHitRayToRoughTerritoryOutline

Query. `game.query.NestCheckHitRayToRoughTerritoryOutline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckStartPos` | vec3 | in |  |
| `CheckDir` | vec3 | in |  |
| `CheckLength` | float | in |  |
| `ClosestPointSearchRadius` | float | in |  |
| `HitPosBackOffset` | float | in |  |
| `UserRatioKeyStr` | string | in |  |
| `IsStartPosOutsideTerritory` | bool | out |  |
| `IsHit` | bool | out |  |
| `HitPos` | vec3 | out |  |

### QueryNestCreateInCave

Query. `game.query.NestCreateInCave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNestIsOutsideOfTerritory

Query. `game.query.NestIsOutsideOfTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOutside` | bool | out |  |

### QueryNestIsOutsideOfTerritoryJudgeByUserRatio

Query. `game.query.NestIsOutsideOfTerritoryJudgeByUserRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UserRatioKey` | string | in |  |
| `IsOutside` | bool | out |  |

### QueryNestIsOutsideOfTerritoryNotSacle

Query. `game.query.NestIsOutsideOfTerritoryNotSacle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOutside` | bool | out |  |

### QueryNestIsPerceiveIdOutsideOfTerritory

Query. `game.query.NestIsPerceiveIdOutsideOfTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceptionID` | ptr | in |  |
| `PerceptionSenseType` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `Bool` | bool | out |  |

### QueryNestIsPosOutsideOfRoughTerritory

Query. `game.query.NestIsPosOutsideOfRoughTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckPos` | vec3 | in |  |
| `CheckRate` | vec3 | in |  |
| `IsOutsideRough` | bool | out |  |

### QueryNestIsTargetActorLinkOutsideOfTerritory

Query. `game.query.NestIsTargetActorLinkOutsideOfTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLinkBase` | ptr | in |  |
| `IsOutsideTerritory` | bool | out |  |

### QueryNestIsTargetOutsideOfTerritoryJudgeByUserRatio

Query. `game.query.NestIsTargetOutsideOfTerritoryJudgeByUserRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UserRatioKey` | string | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `IsOutside` | bool | out |  |

### QueryNestIsTargetSlotOutsideOfTerritory

Query. `game.query.NestIsTargetSlotOutsideOfTerritory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsOutsideTerritory` | bool | out |  |

### QueryNestIsVisitNestTime

Query. `game.query.NestIsVisitNestTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryNestIsVisitNestTimeChangedThisFrame

Query. `game.query.NestIsVisitNestTimeChangedThisFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChanged` | bool | out |  |

### QueryNewsPaperGetAffiliationStableHostelType

Query. `game.query.NewsPaperGetAffiliationStableHostelType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | out |  |
| `Text` | string | out |  |

### QueryNewsPaperIsSameAffiliationStableHostelType

Query. `game.query.NewsPaperIsSameAffiliationStableHostelType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AffiliationStableHostelType` | int | in |  |
| `Bool` | bool | out |  |

### QueryNoiseToTargetPos

Query. `game.query.NoiseToTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RandVerticalMin` | float | in |  |
| `RandVerticalMax` | float | in |  |
| `RandHorizontalMin` | float | in |  |
| `RandHorizontalMax` | float | in |  |
| `RandDistMin` | float | in |  |
| `RandDistMax` | float | in |  |
| `NoiseTargetPos` | vec3 | out |  |
