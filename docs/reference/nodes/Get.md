<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Get

219 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteGetMessageDataForReturnFromDamage

Execute. `game.execute.GetMessageDataForReturnFromDamage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SenderPos` | vec3 | out |  |
| `AttackerActorLink` | ptr | out |  |
| `IsFearTarget` | bool | out |  |

### ExecuteGetNpcRoamTarget

Execute. `game.execute.GetNpcRoamTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnchorPos` | vec3 | in |  |
| `Radius` | float | in |  |
| `WalkDistMin` | float | in |  |
| `WalkDistMax` | float | in |  |
| `WaitTimeMin` | float | in |  |
| `WaitTimeMax` | float | in |  |
| `TargetPos` | vec3 | out |  |
| `WaitTime` | float | out |  |
| `IsSuccess` | bool | out |  |

### GetRideablePosFromTarget

Query. `game.query.GetRideablePosFromTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Slot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `IsValid` | bool | out |  |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |

### QueryGetAIElementResult

Query. `game.query.GetAIElementResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | int | fixed |  |

### QueryGetASEventResult

Query. `game.query.GetASEventResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASEventType` | int | in |  |
| `Slot` | int | in | `0` |
| `IsValid` | bool | out |  |
| `StartFrame` | float | out |  |
| `EndFrame` | float | out |  |
| `Progress` | float | out |  |

### QueryGetActivePouchCategoryAndIndex

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | string | out |  |
| `Index` | int | out |  |

### QueryGetActorFromBancBossVehicleBase

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestedID` | ptr | in |  |
| `Actor` | ptr | out |  |

### QueryGetActorFromContolStickBancBossVihicle

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestedID` | ptr | in |  |
| `Actor` | ptr | out |  |

### QueryGetActorFromIntegrateBancBossVihicle

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RequestedID` | ptr | in |  |
| `Actor` | ptr | out |  |

### QueryGetActorPosWithOffsetLocal

Query. `game.query.GetActorPosWithOffsetLocal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleDeg` | float | in |  |
| `Length` | float | in |  |
| `Position` | vec3 | out |  |

### QueryGetAlbumGameDataStruct

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AlbumIndex` | int | in | `-1` |
| `Value` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryGetAngleFromVecWithHorizon

Query. `game.query.GetAngleFromVecWithHorizon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |
| `Angle` | float | out |  |

### QueryGetAngularVelocityToDamageHitDir

Query. `game.query.GetAngularVelocityToDamageHitDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotSubsAngleRate` | float | fixed |  |
| `AngularVelocity` | vec3 | out |  |

### QueryGetAnimalFollowOffset

Query. `game.query.GetAnimalFollowOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Offset` | float | out |  |

### QueryGetAttachedEquipmentSlot

Query. `game.query.GetAttachedEquipmentSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | int | out |  |

### QueryGetAttachedEquipmentState

Query. `game.query.GetAttachedEquipmentState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentState` | int | out |  |

### QueryGetAttachementActorName

Query. `game.query.GetAttachementActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `ActorName` | string | out |  |

### QueryGetAttachmentSpecialPartsType

Query. `game.query.GetAttachmentSpecialPartsType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `SpecialPartsType` | int | out |  |

### QueryGetBaseDeltaTime

Query. `game.query.GetBaseDeltaTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DeltaTime` | float | out |  |

### QueryGetBaseFramePerSecond

Query. `game.query.GetBaseFramePerSecond(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseFramePerSecond` | float | out |  |

### QueryGetBasketInsideItem

Query. `game.query.GetBasketInsideItem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInsideItem` | bool | out |  |
| `InsideItemName` | string | out |  |

### QueryGetBasketItemExplodeInfo

Query. `game.query.GetBasketItemExplodeInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExplodeByDamage` | bool | out |  |
| `ExplodeChemicalType` | int | out |  |
| `IsBombFuit` | bool | out |  |
| `ExplodeRadius` | float | out |  |
| `ExplodeActorName` | string | out |  |
| `ElectricWaterExplodeActorName` | string | out |  |

### QueryGetBlackboardReceivedMessage

Query. `game.query.GetBlackboardReceivedMessage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ReceivedMessage` | int | out |  |

### QueryGetBokoblinBasketItemNum

Query. `game.query.GetBokoblinBasketItemNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SurmountNum` | int | out |  |

### QueryGetBoneBosWithLocalOffsetAndConsiderSpeed

Query. `game.query.GetBoneBosWithLocalOffsetAndConsiderSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BoneName` | string | in | `Root` |
| `BoneLocalOffset` | vec3 | in |  |
| `WorldPos` | vec3 | out |  |

### QueryGetBoneEnemyBlownPartsMtxAndVel

Query. `game.query.GetBoneEnemyBlownPartsMtxAndVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAdjustHeadShootMtx` | bool | fixed |  |
| `Vel` | vec3 | in |  |
| `HeadRagdollRigidName` | string | in |  |
| `HeadRotateOffset` | vec3 | in |  |
| `HeadSpeedRate` | float | in |  |
| `MinHeadSpeedY` | float | in |  |
| `MinHeadSpeedXZ` | float | in |  |
| `Mat` | ptr | out |  |

### QueryGetBoolSimple

Query. `game.query.GetBoolSimple(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### QueryGetBossOrderFromBlackboard

Query. `game.query.GetBossOrderFromBlackboard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BossOrder` | int | out |  |

### QueryGetBossRitoBodyInfo

Query. `game.query.GetBossRitoBodyInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpeedMargin` | float | in |  |
| `HeadLinearVelocity` | float | out |  |
| `IsOverSpeedHead` | bool | out |  |
| `HeadPos` | vec3 | out |  |
| `AbdomenLinearVelocity` | float | out |  |
| `IsOverSpeedAbdomen` | bool | out |  |
| `AbdomenPos` | vec3 | out |  |
| `TailLinearVelocity` | float | out |  |
| `IsOverSpeedTail` | bool | out |  |
| `TailPos` | vec3 | out |  |
| `OverSpeedMax` | float | out |  |
| `IsNeedSpeedDown` | bool | out |  |

### QueryGetBossRitoTeritoryInfo

Query. `game.query.GetBossRitoTeritoryInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsTargetInTeritoryXZ` | bool | out |  |
| `ClosestPointToTargetInTeritory` | vec3 | out |  |

### QueryGetCarryNum

Query. `game.query.GetCarryNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGetCarryNumForPouchPlayer

Query. `game.query.GetCarryNumForPouchPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | float | out |  |

### QueryGetCatchUpGearFromTargetMoveSpeed

Query. `game.query.GetCatchUpGearFromTargetMoveSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetLinearVelocity` | vec3 | in |  |
| `Gear` | int | out |  |

### QueryGetCaveMasterMedalNum

Query. `game.query.GetCaveMasterMedalNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGetCctGroundEdgeUnstuckerAppliedVecloty

Query. `game.query.GetCctGroundEdgeUnstuckerAppliedVecloty(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastAppliedVecloty` | vec3 | out |  |

### QueryGetCctLinearVelocityExceptLastSurfaceLinearVelocity

Query. `game.query.GetCctLinearVelocityExceptLastSurfaceLinearVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LinearVelocity` | vec3 | out |  |

### QueryGetChakkengeFollowerPriorityTarget

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | ptr | out |  |
| `isValid` | bool | out |  |

### QueryGetClosestNavMeshPoint

Query. `game.query.GetClosestNavMeshPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `radius` | float | in |  |
| `OutPos` | vec3 | out |  |
| `isFound` | bool | out |  |

### QueryGetClosetNavMeshPointConsiderVerticalTolerance

Query. `game.query.GetClosetNavMeshPointConsiderVerticalTolerance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `radius` | float | in |  |
| `VerticalTolerance` | float | in |  |
| `OutPos` | vec3 | out |  |
| `isFound` | bool | out |  |

### QueryGetColorSelectedForDye

Query. `game.query.GetColorSelectedForDye(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DyeColor` | int | out |  |

### QueryGetCompanionIconTargetActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Companion` | int | in |  |
| `TargetActor` | ptr | out |  |

### QueryGetCreatingShootableActorNum

Query. `game.query.GetCreatingShootableActorNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorNameHash` | ptr | in |  |
| `CreatingNum` | int | out |  |
| `CreateNum` | int | out |  |

### QueryGetCreatorMtx34f

Query. `game.query.GetCreatorMtx34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat34F` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryGetCurrency

Query. `game.query.GetCurrency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Currency` | int | out |  |

### QueryGetCurrentArrowNum

Query. `game.query.GetCurrentArrowNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | out |  |

### QueryGetCurrentCurrencyAccordingToShop

Query. `game.query.GetCurrentCurrencyAccordingToShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |
| `Currency` | int | out |  |

### QueryGetCurrentForm

Query. `game.query.GetCurrentForm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Form` | string | out |  |

### QueryGetCurrentGameBancParam

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | out |  |

### QueryGetCurrentNormalizedBancName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BancName` | string | out |  |

### QueryGetCurrentParasailPatternAsClothActorName

Query. `game.query.GetCurrentParasailPatternAsClothActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | out |  |

### QueryGetCurrentWorldMgrParam

Query. `game.query.GetCurrentWorldMgrParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WorldMgrParam` | ptr | out |  |

### QueryGetDamageElementsFromExternalDamageCalculator

Query. `game.query.GetDamageElementsFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Element` | int | out |  |

### QueryGetDamageHitDir

Query. `game.query.GetDamageHitDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageHitDir` | vec3 | out |  |

### QueryGetDamageHitPosition

Query. `game.query.GetDamageHitPosition(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDamage` | bool | out |  |
| `HitPosition` | vec3 | out |  |

### QueryGetDamageIntensityFromExternalDamageCalculator

Query. `game.query.GetDamageIntensityFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageIntensity` | int | out |  |

### QueryGetDamagePos

Query. `game.query.GetDamagePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |
| `isValid` | bool | out |  |

### QueryGetDamageVelocity

Query. `game.query.GetDamageVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | out |  |
| `isValid` | bool | out |  |

### QueryGetDistanceAnchor

Query. `game.query.GetDistanceAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `DistNear` | float | in |  |
| `DistFar` | float | in |  |
| `IgnoreIdx` | int | in | `-1` |
| `ForbidDist` | float | in |  |
| `GroundCheck` | bool | in | `0` |
| `GroundCheckRad` | float | in |  |
| `GroundCheckLen` | float | in |  |
| `Pos` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `AbsDist` | float | out |  |
| `BancIndex` | int | out |  |
| `IsValid` | bool | out |  |

### QueryGetDoActionTargetAttachmentActorType

Query. `game.query.GetDoActionTargetAttachmentActorType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttachmentActorType` | int | out |  |

### QueryGetDragonGetDragonDarknessTargetActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorLink` | ptr | out |  |

### QueryGetDyeableArmorNum

Query. `game.query.GetDyeableArmorNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGetDyedArmorNum

Query. `game.query.GetDyedArmorNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGetEatFoodTypeForPouchPlayer

Query. `game.query.GetEatFoodTypeForPouchPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Food_Type` | string | out |  |

### QueryGetEmotion

Query. `game.query.GetEmotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `emotion` | int | out |  |

### QueryGetEnemyClass

Query. `game.query.GetEnemyClass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `EnemyClass` | int | out |  |

### QueryGetEnemyClassOrDefault

Query. `game.query.GetEnemyClassOrDefault(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PerceiveData` | ptr | in |  |
| `DefaultEnemyClass` | [EnemyClass](../enums.md#enemyclass) | in | `NormalEnemy` |
| `EnemyClass` | int | out |  |

### QueryGetEnemyHornType

Query. `game.query.GetEnemyHornType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HornType` | int | out |  |

### QueryGetEnergyGauge

Query. `game.query.GetEnergyGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Current` | int | out |  |
| `Max` | int | out |  |
| `Extra` | int | out |  |
| `DefineMax` | int | out |  |

### QueryGetExternalDamageDataBase

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageAttr` | int | in |  |
| `IsDamagedFromShootable` | bool | out |  |
| `IsValidDamagePos` | bool | out |  |
| `DamagePos` | vec3 | out |  |
| `IsValidKnockbackIntensity` | bool | out |  |
| `KnockbackIntensity` | int | out |  |
| `IsValidAttackerActorLink` | bool | out |  |
| `AttackerActorLink` | ptr | out |  |
| `IsValidAttackerPos` | bool | out |  |
| `AttackerPos` | vec3 | out |  |
| `AttackerAffiliation` | int | out |  |
| `DamageIntensity` | int | out |  |
| `IsOnDamageAttribute` | bool | out |  |
| `DamageRepresentativeActorLastAffiliation` | int | out |  |

### QueryGetF32FromWorldMgrParam

Query. `game.query.GetF32FromWorldMgrParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WorldMgrParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | float | out |  |

### QueryGetFamiliarityOfOwnedHorse

Query. `game.query.GetFamiliarityOfOwnedHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryGetFarthestActorPosFromInputPosInReferenceLink

Query. `game.query.GetFarthestActorPosFromInputPosInReferenceLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `CheckPos` | vec3 | in |  |
| `IsExist` | bool | out |  |
| `ActorPos` | vec3 | out |  |

### QueryGetFileName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilePath` | string | in |  |
| `IsCutExtension` | bool | in | `1` |
| `FileName` | string | out |  |

### QueryGetFileNameToFilePath

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilePath` | string | in |  |
| `IsCutExtension` | bool | in | `1` |
| `FileName` | string | out |  |

### QueryGetFollowTargetAngularVelocity

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Count` | int | in | `0` |
| `X` | float | out |  |
| `Y` | float | out |  |
| `Z` | float | out |  |

### QueryGetFollowTargetPos

Query; reads its owner (an actor: `"player"`). `game.query.GetFollowTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLightOrb` | bool | in | `0` |
| `IsRearBattlePos` | bool | in | `0` |
| `Rot` | ptr | out |  |
| `FormationPos` | vec3 | out |  |
| `IsValidFormationPos` | bool | out |  |
| `Velocity` | vec3 | out |  |
| `BasePos` | vec3 | out |  |
| `BaseVelocity` | vec3 | out |  |
| `BaseFormationPos` | vec3 | out |  |
| `IsTrgFormationCalcModeChange` | bool | out |  |

### QueryGetFromToAxisRad

Query. `game.query.GetFromToAxisRad(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `Axis` | vec3 | out |  |
| `AngleRad` | float | out |  |

### QueryGetFromToAxisRadMat33f

Query. `game.query.GetFromToAxisRadMat33f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `From` | ptr | in |  |
| `To` | ptr | in |  |
| `F32` | float | out |  |
| `Vector` | vec3 | out |  |

### QueryGetGameDataBase

Query. `game.query.GetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### QueryGetGameDataBool

Query. `game.query.GetGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | out |  |

### QueryGetGameDataBool64bitKey

Query. `game.query.GetGameDataBool64bitKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `Hash` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryGetGameDataEnum

Query. `game.query.GetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### QueryGetGameDataFloat

Query. `game.query.GetGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | out |  |

### QueryGetGameDataInt

Query. `game.query.GetGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | out |  |

### QueryGetGameDataPathToName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in | `0` |

### QueryGetGameDataString64

Query. `game.query.GetGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | out |  |

### QueryGetGameDataStruct

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### QueryGetGeneralCntCount

Query. `game.query.GetGeneralCntCount(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Rest` | float | out |  |

### QueryGetGeneralCntElapsedTime

Query. `game.query.GetGeneralCntElapsedTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `ElapsedTime` | float | out |  |

### QueryGetGoronSageSkillMoveToPosture

Query. `game.query.GetGoronSageSkillMoveToPosture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartDistance` | float | in |  |
| `Postrue` | ptr | out |  |

### QueryGetGoronSageSkillReturnPos

Query. `game.query.GetGoronSageSkillReturnPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShootStartPos` | vec3 | in |  |
| `Vector` | vec3 | out |  |

### QueryGetGravityMasterScale

Query. `game.query.GetGravityMasterScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | out |  |

### QueryGetHiddenKorokGimmickInfo

Query; reads its owner (an actor: `"player"`). `game.query.GetHiddenKorokGimmickInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HideType` | int | in |  |
| `EventStartWaitFrame` | int | out |  |
| `WaitInPlayEvent` | bool | out |  |
| `ShowSignFromHiddenKorok` | bool | out |  |
| `ShowSignByHomePos` | bool | out |  |

### QueryGetHitGroundWithinSpecifiedAngle

Query. `game.query.GetHitGroundWithinSpecifiedAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinAngle` | float | in |  |
| `MaxAngle` | float | in |  |
| `IsHit` | bool | out |  |

### QueryGetHitWaterFlowType

Query. `game.query.GetHitWaterFlowType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HitShapeType` | int | out |  |

### QueryGetHorseCustomizeResult

Query. `game.query.GetHorseCustomizeResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | string | out |  |

### QueryGetHorsePlacmentAnchor

Query. `game.query.GetHorsePlacmentAnchor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |
| `Position` | vec3 | out |  |
| `Rotation` | ptr | out |  |
| `IsExist` | bool | out |  |

### QueryGetHorsePower

Query. `game.query.GetHorsePower(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHorse` | bool | out |  |
| `HorsePower` | int | out |  |

### QueryGetHorseTypeOfSelectIndex

Query. `game.query.GetHorseTypeOfSelectIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseType` | int | out |  |

### QueryGetInfoFromMemoryData

Query. `game.query.GetInfoFromMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryData` | ptr | in |  |
| `PerceptionID` | ptr | out |  |
| `Pos` | vec3 | out |  |
| `IsThrownWeapon` | bool | out |  |
| `IsBoomerangTypeWeapon` | bool | out |  |
| `EquipOwnerAffilation` | int | out |  |
| `IsBurning` | bool | out |  |

### QueryGetIntegrateActorByName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstanceName` | string | in |  |
| `Integrate` | ptr | in |  |
| `ActorLink` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryGetIntegrateFromRider

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrate` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryGetIntegratorFireType

Query. `game.query.GetIntegratorFireType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |
| `Type` | int | out |  |

### QueryGetInternalDamageData

Query; reads its owner (an actor: `"player"`). `game.query.GetInternalDamageData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDamage` | bool | out |  |

### QueryGetIsActorCreatedByPlayer

Query. `game.query.GetIsActorCreatedByPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCreatedByPlayer` | bool | out |  |

### QueryGetIsContinuousDamaged

Query. `game.query.GetIsContinuousDamaged(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsContinuousDamaged` | bool | out |  |

### QueryGetIsDamagedFromExternalDamageCalculator

Query. `game.query.GetIsDamagedFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryGetIsDeadMemoryDataByDoAction

Query. `game.query.GetIsDeadMemoryDataByDoAction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryData` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryGetIsDesignerCheckSceneFromGameBancParam

Query. `game.query.GetIsDesignerCheckSceneFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `Value` | bool | out |  |

### QueryGetKeyCrystalDungeonIndex

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DungeonIndexStr` | string | out |  |
| `DungeonIndexStrVoidPtr` | ptr | out |  |

### QueryGetKeyCrystalDungeonState

Query. `game.query.GetKeyCrystalDungeonState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | out |  |

### QueryGetKeyCrystalPlacementType

Query. `game.query.GetKeyCrystalPlacementType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlacementType` | int | out |  |

### QueryGetKogaLifeLevelNextLife

Query. `game.query.GetKogaLifeLevelNextLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LifeLevel` | int | in | `0` |
| `LifeSet` | string | in |  |
| `NextLife` | int | out |  |

### QueryGetLastAttackerFromExternalDamageCalculator

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidAttackerActorLink` | bool | out |  |
| `AttackerActorLink` | ptr | out |  |

### QueryGetLastAttackerInfoFromExternalDamageCalculator

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageAttr` | int | in |  |
| `IsDamagedFromShootable` | bool | out |  |
| `IsValidDamagePos` | bool | out |  |
| `DamagePos` | vec3 | out |  |
| `IsValidKnockbackIntensity` | bool | out |  |
| `KnockbackIntensity` | int | out |  |
| `IsValidAttackerActorLink` | bool | out |  |
| `AttackerActorLink` | ptr | out |  |
| `IsValidAttackerPos` | bool | out |  |
| `AttackerPos` | vec3 | out |  |
| `AttackerAffiliation` | int | out |  |
| `DamageIntensity` | int | out |  |
| `IsOnDamageAttribute` | bool | out |  |
| `DamageRepresentativeActorLastAffiliation` | int | out |  |
| `IsDamaged` | bool | out |  |
| `IsValidKnockbackDir` | bool | out |  |
| `KnockbackDir` | vec3 | out |  |

### QueryGetLastAttackerLastUserAffiliationFromExternalDC

Query. `game.query.GetLastAttackerLastUserAffiliationFromExternalDC(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerLastAffiliation` | int | out |  |

### QueryGetLastAttackerRidableType

Query. `game.query.GetLastAttackerRidableType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | out |  |
| `IsValid` | bool | out |  |

### QueryGetLastDamageTypeFromExternalDamageCalculator

Query. `game.query.GetLastDamageTypeFromExternalDamageCalculator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageType` | int | in |  |
| `Bool` | bool | out |  |

### QueryGetLastExternalDamageData

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageAttr` | int | in |  |
| `IsDamagedFromShootable` | bool | out |  |
| `IsValidDamagePos` | bool | out |  |
| `DamagePos` | vec3 | out |  |
| `IsValidKnockbackIntensity` | bool | out |  |
| `KnockbackIntensity` | int | out |  |
| `IsValidAttackerActorLink` | bool | out |  |
| `AttackerActorLink` | ptr | out |  |
| `IsValidAttackerPos` | bool | out |  |
| `AttackerPos` | vec3 | out |  |
| `AttackerAffiliation` | int | out |  |
| `DamageIntensity` | int | out |  |
| `IsOnDamageAttribute` | bool | out |  |
| `DamageRepresentativeActorLastAffiliation` | int | out |  |

### QueryGetLastInternalDamageIsDamagedFromPlayer

Query. `game.query.GetLastInternalDamageIsDamagedFromPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryGetLastMessageDialogChoiceNumberResult

Query. `game.query.GetLastMessageDialogChoiceNumberResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChoiceNum` | int | out |  |

### QueryGetLengthToCeilingFromSmallDungeonEntrance

Query. `game.query.GetLengthToCeilingFromSmallDungeonEntrance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DefaultLength` | float | in |  |
| `LengthToCeiling` | float | out |  |

### QueryGetLife

Query. `game.query.GetLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Life` | int | out |  |

### QueryGetLifeRecoverSelectedFailureCook

Query. `game.query.GetLifeRecoverSelectedFailureCook(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LifeRecover` | int | out |  |

### QueryGetLiftedBattleEnemyData

Query. `game.query.GetLiftedBattleEnemyData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftedBattleState` | int | out |  |

### QueryGetMessageDataForInvestigate

Query. `game.query.GetMessageDataForInvestigate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `IsNoticeNoise` | bool | out |  |

### QueryGetMessageDataForTargetDiscovered

Query. `game.query.GetMessageDataForTargetDiscovered(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |
| `TargetEmitterID` | ptr | out |  |
| `IsForceDiscover` | bool | out |  |
| `IsMaskTarget` | bool | out |  |

### QueryGetMetaAIRequestedTarget

Query. `game.query.GetMetaAIRequestedTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |
| `LookAtPos` | vec3 | out |  |

### QueryGetMogurudoPullMode

Query. `game.query.GetMogurudoPullMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pullmode` | int | out |  |

### QueryGetMoonDir

Query. `game.query.GetMoonDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoonDir` | vec3 | out |  |
| `IsMoonAppearing` | bool | out |  |
| `LunarAge` | int | out |  |
| `IsMoonModelVisible` | bool | out |  |

### QueryGetMoriblinLiftHandParam

Query. `game.query.GetMoriblinLiftHandParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LeftHandLiftASCommand` | string | in |  |
| `LeftHandLiftKey` | string | in |  |
| `RightHandLiftASCommand` | string | in |  |
| `RightHandLiftKey` | string | in |  |
| `LiftASCommand` | string | out |  |
| `LiftKey` | string | out |  |

### QueryGetNavMeshPosByTargetPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `RayDistance` | float | in |  |
| `SearchRadius` | float | in |  |
| `IsFound` | bool | out |  |
| `Pos` | vec3 | out |  |

### QueryGetNearestActorPosInReferenceLink

Query. `game.query.GetNearestActorPosInReferenceLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsFind` | bool | out |  |
| `NearestPos` | vec3 | out |  |

### QueryGetNearestAfffordanceMemoryData

Query. `game.query.GetNearestAfffordanceMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |
| `Affordance` | int | in |  |

### QueryGetNearestAliveMemoryData

Query. `game.query.GetNearestAliveMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |

### QueryGetNearestMemoryData

Query. `game.query.GetNearestMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |

### QueryGetNearestMemoryDataBase

Query. `game.query.GetNearestMemoryDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |

### QueryGetNearestPointInfoOnRail

Query. `game.query.GetNearestPointInfoOnRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableSingleRail` | bool | fixed |  |
| `IsEnableOnlyWing` | bool | fixed |  |
| `Position` | vec3 | in |  |
| `SearchDistance` | float | in |  |
| `IsSearchForce` | bool | in | `0` |
| `IsValid` | bool | out |  |
| `NearestPos` | vec3 | out |  |
| `NearestTangent` | vec3 | out |  |
| `IsTerminal` | bool | out |  |
| `IsEdgeOfRail` | bool | out |  |
| `NearestTerminalPos` | vec3 | out |  |
| `IsEnableNearestGoal` | bool | out |  |

### QueryGetNearestSageTargetMemoryData

Query. `game.query.GetNearestSageTargetMemoryData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemoryType` | [MemoryType](../enums.md#memorytype) | in | `Any` |
| `IsValid` | bool | out |  |
| `MemoryData` | ptr | out |  |
| `Dist` | float | out |  |

### QueryGetNextEmptyActorHolderIndex

Query. `game.query.GetNextEmptyActorHolderIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `Index` | int | out |  |

### QueryGetNonStructGameDataBase

Query. `game.query.GetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |

### QueryGetNonStructGameDataBool

Query. `game.query.GetNonStructGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### QueryGetNonStructGameDataBoolExp

Query. `game.query.GetNonStructGameDataBoolExp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### QueryGetNonStructGameDataBoolIfItFailedGetNonStructGameDataBoolExp

Query. `game.query.GetNonStructGameDataBoolIfItFailedGetNonStructGameDataBoolExp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### QueryGetNonStructGameDataEnum

Query. `game.query.GetNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### QueryGetNonStructGameDataFloat

Query. `game.query.GetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | float | out |  |

### QueryGetNonStructGameDataInt

Query. `game.query.GetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | int | out |  |

### QueryGetNonStructGameDataString32

Query. `game.query.GetNonStructGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | string | out |  |

### QueryGetNonStructGameDataString64

Query. `game.query.GetNonStructGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | string | out |  |

### QueryGetNonStructGameDataStruct

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### QueryGetNonStructGameDataUInt

Query. `game.query.GetNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### QueryGetNonStructGameDataVector3

Query. `game.query.GetNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DispError` | bool | fixed |  |
| `GameDataIndex` | int | in | `-1` |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | out |  |

### QueryGetNormalFormationTargetSet

Query; reads its owner (an actor: `"player"`). `game.query.GetNormalFormationTargetSet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValidFormation` | bool | out |  |
| `FormationPos` | vec3 | out |  |
| `TargetPosSpeed` | vec3 | out |  |
| `IsTrgFormationCalcModeChange` | bool | out |  |

### QueryGetNotClosestRandomLinkTargetPos

Query. `game.query.GetNotClosestRandomLinkTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `FoundValidPos` | bool | out |  |
| `Pos` | vec3 | out |  |

### QueryGetNowActionSeqStatus

Query. `game.query.GetNowActionSeqStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSeqStatus` | int | out |  |

### QueryGetNpcGerudoQueenSkillParam

Query. `game.query.GetNpcGerudoQueenSkillParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThunderLevel` | int | in | `0` |
| `Radius` | float | out |  |
| `XLinkKey` | string | out |  |
| `MaxXLinkKey` | string | out |  |

### QueryGetOneSideSpaceDir

Query. `game.query.GetOneSideSpaceDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnter` | bool | fixed |  |
| `MoveDirDeg` | float | in |  |
| `MoveDist` | float | in |  |
| `AvoidPercepList` | ptr | in |  |
| `BasePos` | vec3 | in |  |
| `Length` | float | in |  |
| `CharacterType` | int | in |  |
| `DirInt` | int | out |  |
| `DirFloat` | float | out |  |
| `IsSpece` | bool | out |  |
| `Pos` | vec3 | out |  |

### QueryGetPairDungeonNameFromKeyCrystal

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | out |  |

### QueryGetParentEquipEquipmentUserType

Query. `game.query.GetParentEquipEquipmentUserType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentUserType` | int | out |  |

### QueryGetPlacedItemStockNumMax

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `S32` | int | out |  |

### QueryGetPlayerSubDeathReason

Query. `game.query.GetPlayerSubDeathReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubDeathReason` | int | out |  |
| `SubDeathReasonAsText` | string | out |  |

### QueryGetPositionFromMat34f

Query. `game.query.GetPositionFromMat34f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | in |  |
| `Pos` | vec3 | out |  |

### QueryGetPositionResolvedEdgePenetration

Query. `game.query.GetPositionResolvedEdgePenetration(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoCalcAfterPosFoundUntilReenter` | bool | fixed |  |
| `SearchPos` | vec3 | in |  |
| `CharacterType` | int | in |  |
| `SearchRadius` | float | in |  |
| `IsFound` | bool | out |  |
| `ResolvedPos` | vec3 | out |  |

### QueryGetPouchContentCategoryByName

Query. `game.query.GetPouchContentCategoryByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `PouchCategory` | int | out |  |

### QueryGetPouchContentNumByActorName

Query. `game.query.GetPouchContentNumByActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Num` | int | out |  |

### QueryGetPouchContentNumByCategory

Query. `game.query.GetPouchContentNumByCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | int | in |  |
| `Num` | int | out |  |

### QueryGetPouchContentNumByHorseCustomizeType

Query. `game.query.GetPouchContentNumByHorseCustomizeType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseCustomizeType` | int | in |  |
| `Num` | int | out |  |

### QueryGetPouchContentNumCanExchangeForCurrency

Query. `game.query.GetPouchContentNumCanExchangeForCurrency(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Currency` | [Currency](../enums.md#currency) | in | `Rupee` |
| `Num` | int | out |  |

### QueryGetPouchExpandNum

Query. `game.query.GetPouchExpandNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchCategory` | int | in |  |
| `ExpandNum` | int | out |  |

### QueryGetPouchPlayerActiveCategory

Query. `game.query.GetPouchPlayerActiveCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchTabCategory` | int | out |  |

### QueryGetRandomMovePos

Query. `game.query.GetRandomMovePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RadiusLimit` | float | fixed |  |
| `MaxMoveAngle` | float | fixed |  |
| `MinMoveDistance` | float | fixed |  |
| `MaxMoveDistance` | float | fixed |  |
| `BasePos` | vec3 | in |  |
| `IsUseBasePos` | bool | in | `1` |
| `MovePos` | vec3 | out |  |
| `IsValidLOS` | bool | out |  |

### QueryGetRandomPosWithinDistanceToHomePos

Query. `game.query.GetRandomPosWithinDistanceToHomePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcOnEnterOnly` | bool | fixed |  |
| `Range` | float | in |  |
| `MaxRotateAngleFromCurrentForwardDeg` | float | in |  |
| `ResultValid` | bool | out |  |
| `Result` | vec3 | out |  |

### QueryGetRaumiInnerStateAttackRelated

Query. `game.query.GetRaumiInnerStateAttackRelated(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PartsType` | int | in |  |
| `IsAttack` | bool | out |  |

### QueryGetRenderCameraPos

Query. `game.query.GetRenderCameraPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CameraPos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryGetResidentPlayerPos

Query. `game.query.GetResidentPlayerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryGetRidableActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableActorLink` | ptr | out |  |

### QueryGetRideSeatOffset

Query. `game.query.GetRideSeatOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RideSeatOffset` | ptr | out |  |

### QueryGetRiderActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `RiderActorLink` | ptr | out |  |

### QueryGetRidingControllStick

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClampOne` | bool | fixed |  |
| `StickX` | float | out |  |
| `StickY` | float | out |  |
| `IsValid` | bool | out |  |

### QueryGetRidingRidableNodePos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NodeName` | string | in |  |
| `Offset` | vec3 | in |  |
| `Position` | vec3 | out |  |
| `Rot` | ptr | out |  |
| `IsValid` | bool | out |  |

### QueryGetRotateInverseFromActorMtx

Query. `game.query.GetRotateInverseFromActorMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMtxEnter` | bool | fixed |  |
| `Vector3f` | vec3 | in |  |

### QueryGetSageAttackLevel

Query. `game.query.GetSageAttackLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `IsMeat` | bool | in | `0` |
| `S32` | int | out |  |

### QueryGetSageFormationMode

Query. `game.query.GetSageFormationMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FormationMode` | int | out |  |

### QueryGetSageLightOrbStoragePos

Query. `game.query.GetSageLightOrbStoragePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | vec3 | out |  |

### QueryGetSageMoveASName

Query. `game.query.GetSageMoveASName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamKey` | string | fixed |  |
| `ExtendKey` | string | in |  |
| `Normal` | string | out |  |
| `Battle` | string | out |  |

### QueryGetSageType

Query. `game.query.GetSageType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | int | out |  |

### QueryGetSageTypeGdName

Query. `game.query.GetSageTypeGdName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |
| `String` | string | out |  |

### QueryGetSageVelocityParam

Query. `game.query.GetSageVelocityParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamName` | string | fixed |  |
| `ExtendKey` | string | in |  |
| `BaseSpeed` | float | out |  |
| `MinSpeed` | float | out |  |
| `MaxSpeed` | float | out |  |
| `IsValid` | bool | out |  |

### QueryGetSelectAttackIntervalTimeWithCorrentIntervalType

Query. `game.query.GetSelectAttackIntervalTimeWithCorrentIntervalType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | float | fixed |  |
| `Timer` | float | out |  |

### QueryGetSensorValue

Query. `game.query.GetSensorValue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | float | out |  |

### QueryGetShootLightningNum

Query. `game.query.GetShootLightningNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGetShootableActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `Index` | int | in | `0` |
| `Actor` | ptr | out |  |

### QueryGetShootableCreatorTransId

Query. `game.query.GetShootableCreatorTransId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransID` | int | out |  |

### QueryGetShootableParentChargeRatio

Query. `game.query.GetShootableParentChargeRatio(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Ratio` | int | out |  |

### QueryGetShootableTargetActor

Query. `game.query.GetShootableTargetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLink` | ptr | out |  |
| `isValid` | bool | out |  |

### QueryGetShopGoodsCurrentStockNum

Query. `game.query.GetShopGoodsCurrentStockNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoodsName` | string | in |  |
| `CurrentStockNum` | int | out |  |

### QueryGetShopSpecialDeal

Query. `game.query.GetShopSpecialDeal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SpecialDeal` | int | out |  |

### QueryGetSideDistFromIntegrator

Query. `game.query.GetSideDistFromIntegrator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |
| `Size` | float | out |  |

### QueryGetSkyRate

Query. `game.query.GetSkyRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SkyRate` | float | out |  |

### QueryGetStalEnemyGiantBlownPartsMtxAndVel

Query. `game.query.GetStalEnemyGiantBlownPartsMtxAndVel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vel` | vec3 | in |  |
| `HeadRagdollRigidName` | string | in |  |
| `HeadRotateOffset` | vec3 | in |  |
| `HeadSpeedRate` | float | in |  |
| `MinHeadSpeedY` | float | in |  |
| `MinHeadSpeedXZ` | float | in |  |
| `Mat` | ptr | out |  |

### QueryGetSunDir

Query. `game.query.GetSunDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SunDir` | vec3 | out |  |
| `IsSunAppearing` | bool | out |  |
| `IsSunModelVisible` | bool | out |  |

### QueryGetSystemGroupIDInputActor

Query. `game.query.GetSystemGroupIDInputActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `SystemGroupID` | ptr | out |  |

### QueryGetTargetPosKeepTarget

Query. `game.query.GetTargetPosKeepTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlots` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `ChangeTargetDist` | float | in |  |
| `ConsiderWeaponRange` | bool | in | `0` |
| `WeaponRangeCalcMethod` | [WeaponRangeCalcMethod](../enums.md#weaponrangecalcmethod) | in | `Auto` |
| `Pos` | vec3 | out |  |
| `AttackPos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryGetTemperature

Query. `game.query.GetTemperature(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Temperature` | float | out |  |
| `IsValid` | bool | out |  |

### QueryGetTerminalTurnOnOffIDis

Query. `game.query.GetTerminalTurnOnOffIDis(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TurnOnDis` | float | out |  |
| `TurnOffDis` | float | out |  |

### QueryGetTreasureBoxArchitecturalDesign

Query. `game.query.GetTreasureBoxArchitecturalDesign(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArchitecturalDesign` | int | out |  |

### QueryGetTrigRainOrSnowStart

Query. `game.query.GetTrigRainOrSnowStart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTrig` | bool | out |  |

### QueryGetU8Param

Query. `game.query.GetU8Param(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | in | `0` |
| `Output` | ptr | out |  |

### QueryGetUserActorLink

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `UserActorLink` | ptr | out |  |

### QueryGetVaccuumDirFromMogurudo

Query. `game.query.GetVaccuumDirFromMogurudo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Dir` | vec3 | out |  |

### QueryGetVolatileGeneralPurposeFlag

Query. `game.query.GetVolatileGeneralPurposeFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryGetWaterDepth

Query. `game.query.GetWaterDepth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaterDepth` | float | out |  |

### QueryGetWaterOctarockItemBoneY

Query. `game.query.GetWaterOctarockItemBoneY(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ItemBoneY` | float | out |  |

### QueryGetWeaponExEffect

Query. `game.query.GetWeaponExEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `EffectType` | int | out |  |
| `EffectValue` | int | out |  |

### QueryGetWoodWheelCalReactionStatus

Query; reads its owner (an actor: `"player"`). `game.query.GetWoodWheelCalReactionStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWarped` | bool | out |  |
| `IsOnGround` | bool | out |  |

### QueryGetZeldaCatchParam

Query. `game.query.GetZeldaCatchParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FallSpeed` | float | out |  |
| `MinDisToTracker` | float | out |  |
| `TrackerStartDeceleraionDis` | float | out |  |
| `StartDecelerationFallDis` | float | out |  |
| `StartDecelerationDisToTracker` | float | out |  |
| `DecelerationFrame` | float | out |  |
| `InitXZOffset` | vec3 | out |  |
| `MaxFallDis` | float | out |  |

### QueryGetZonauRobotCannonDurationTime

Query. `game.query.GetZonauRobotCannonDurationTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EquipmentSlot` | [DynamicEquipmentSlot](../enums.md#dynamicequipmentslot) | in | `Weapon` |
| `DurationTime` | float | out |  |

### QueryGetZonauShrineCompassBeamTargetPos

Query. `game.query.GetZonauShrineCompassBeamTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QureyGetHiddenKorokNum

Query. `game.query.GetHiddenKorokNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AppearNum` | int | out |  |
| `TotalNum` | int | out |  |
