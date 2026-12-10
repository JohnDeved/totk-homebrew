<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Horse

54 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteHorseConnectCouplerTo

Execute. `game.execute.HorseConnectCouplerTo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `AliasEntity` | int | in |  |
| `PivotPosLocal` | vec3 | in |  |

### ExecuteHorseDieAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Event` | int | in |  |
| `CheckIfStable` | bool | in | `0` |
| `DyingFrames` | float | in |  |

### ExecuteHorseDisconnectCouplerFrom

Execute. `game.execute.HorseDisconnectCouplerFrom(params?, owner?)`.

### ExecuteHorseEatAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDirToStickX` | float | fixed |  |
| `TargetDistOffset` | float | fixed |  |
| `TargetDistToStickY` | float | fixed |  |
| `MaxStickXForEat` | float | fixed |  |
| `MaxStickYForEat` | float | fixed |  |
| `DelayFrames` | float | fixed |  |
| `HasSeenPlayerCarryBox` | bool | in | `0` |
| `IsFoodValid` | bool | in | `0` |

### ExecuteHorseEatCarriedItemAction

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CarriedItemPosRTYOffset` | vec3 | fixed |  |
| `CarriedItemPosRTYWidth` | vec3 | fixed |  |
| `ThresholdForEat` | float | fixed |  |
| `DelayFrames` | float | fixed |  |

### ExecuteHorseEmitNoise

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseEmitNoise(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NoiseWait` | float | fixed |  |
| `NoiseCourbette` | float | fixed |  |
| `NoiseDamage` | float | fixed |  |
| `NoiseMoveShift` | float | fixed |  |
| `NoiseMoveBack` | float | fixed |  |
| `NoiseGear1` | float | fixed |  |
| `NoiseGear2` | float | fixed |  |
| `NoiseGear3` | float | fixed |  |
| `NoiseGear4` | float | fixed |  |

### ExecuteHorseEmitTerror

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseEmitTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear0Level` | int | fixed |  |
| `Gear1Level` | int | fixed |  |
| `Gear2Level` | int | fixed |  |
| `Gear3Level` | int | fixed |  |
| `Gear4Level` | int | fixed |  |
| `OffsetDistanceSec` | float | fixed |  |
| `Radius` | float | fixed |  |

### ExecuteHorseFindSafePos

Execute. `game.execute.HorseFindSafePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SearchRadius` | float | fixed |  |
| `AreaThreshold` | float | fixed |  |
| `ResolvePenetrationRadiusScale` | float | fixed |  |
| `ResolvePenetrationSearchRadius` | float | fixed |  |
| `SetEndIfCurrentFaceIsSafe` | bool | fixed |  |
| `Destination` | vec3 | out |  |
| `IsFinded` | bool | out |  |
| `IsFailed` | bool | out |  |

### ExecuteHorseHarnessCancelSleepCouplerSafely

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeCastInterval` | float | fixed |  |
| `IsEnableDebugDraw` | bool | in |  |
| `IsSafety` | bool | out |  |

### ExecuteHorseHarnessControl

Execute. refused: it has member objects its constructor makes.

### ExecuteHorseManeSync

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseManeSync(params?, owner?)`.

### ExecuteHorseReinsPostCalc

Execute. `game.execute.HorseReinsPostCalc(params?, owner?)`.

### ExecuteHorseReinsUpdate

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteHorseRequestPreventCouplerSlip

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseRequestPreventCouplerSlip(params?, owner?)`.

### ExecuteHorseRiddenByNPCWaitEx

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | fixed |  |
| `SmoothStopFrames` | float | fixed |  |
| `SmoothStopFramesGear3` | float | fixed |  |
| `MinFramesGear1` | float | fixed |  |
| `IsCourbetteEnabled` | bool | fixed |  |
| `IsLight` | bool | fixed |  |
| `UseLocalSteering` | bool | in | `1` |

### ExecuteHorseRiddenByPlayer

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NavMeshCharacterRadiusScale` | float | fixed |  |
| `ChargeRecoveryFrames` | float | fixed |  |
| `ChargeRecoveryFramesSecondly` | float | fixed |  |
| `ChargePenaltyFrames` | float | fixed |  |
| `FamiliarityThresholdOfWaitAngry` | float | fixed |  |
| `FamiliarityThresholdOfResist` | float | fixed |  |
| `ResistGearDownProbability` | float | fixed |  |
| `ResistChangeSteeringProbability` | float | fixed |  |
| `ResistChangeSteeringMinFrames` | float | fixed |  |
| `ResistChangeSteeringMaxFrames` | float | fixed |  |
| `ResistChangeSteeringInputRange` | float | fixed |  |
| `FramesPlayAngryWhileResist` | float | fixed |  |
| `DelayFramesResistGearDown` | float | fixed |  |
| `DelayFramesResistChangeSteering` | float | fixed |  |
| `ForwardBentFramesAtGearTop` | float | fixed |  |
| `FallHeightForPlayingAS` | float | fixed |  |
| `FallHeightForPlayingASInRunning` | float | fixed |  |
| `FallRayCastLength` | float | fixed |  |
| `FamiliarityEffectDelayFrames` | float | fixed |  |
| `CheckFramesSootheAtFirstRun` | float | fixed |  |
| `CheckFramesSootheAfterRun` | float | fixed |  |
| `MinFramesForRunSoothe` | float | fixed |  |
| `CheckFramesSootheAfterGearTop` | float | fixed |  |
| `CheckFramesSootheAfterJump` | float | fixed |  |
| `CheckFramesSootheAfterResist` | float | fixed |  |
| `CheckFramesAccelerateInputAfterResist` | float | fixed |  |
| `FamiliarityThresholdOfRailTrace` | float | fixed |  |

### ExecuteHorseSaddleUpdate

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### ExecuteHorseSetDesiredCouplerAssistMode

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseSetDesiredCouplerAssistMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AssistMode` | int | in |  |

### ExecuteHorseStuckByCouplerForDamageReaction

Execute. `game.execute.HorseStuckByCouplerForDamageReaction(params?, owner?)`.

### ExecuteHorseSwimAction

Execute. refused: it has member objects its constructor makes.

### ExecuteHorseSwimToTargetActionBase

Execute. `game.execute.HorseSwimToTargetActionBase(params?, owner?)`.

### ExecuteHorseSwimToTargetActor

Execute. `game.execute.HorseSwimToTargetActor(params?, owner?)`.

### ExecuteHorseSwitchAttRide

Execute. `game.execute.HorseSwitchAttRide(params?, owner?)`.

### ExecuteHorseTackUpdate

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseTackUpdate(params?, owner?)`.

### ExecuteHorseUpdateTarget

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseUpdateTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IgnorePlayerOnEscape` | bool | fixed |  |
| `EatFollowDistance` | float | fixed |  |

### ExecuteHorseWaitEx

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseGearType` | int | fixed |  |
| `SmoothStopFrames` | float | fixed |  |
| `SmoothStopFramesGear3` | float | fixed |  |
| `MinFramesGear1` | float | fixed |  |
| `IsCourbetteEnabled` | bool | fixed |  |
| `IsLight` | bool | fixed |  |
| `UseLocalSteering` | bool | in | `1` |
| `KeepFrame` | float | fixed |  |

### ExecuteHorseWaitForEvent

Execute; reads its owner (an actor: `"player"`). `game.execute.HorseWaitForEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAngryEnable` | bool | in | `0` |
| `IsEatEnable` | bool | in | `0` |
| `IsLoveEnable` | bool | in | `0` |
| `HasToCue` | bool | in | `0` |
| `IsNoMorph` | bool | in | `0` |

### ExecuteHorseWriteGameDataForUI

Execute. `game.execute.HorseWriteGameDataForUI(params?, owner?)`.

### OneShotHorseAddFamiliarity

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseAddFamiliarity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AddFamiliarity` | float | in |  |
| `IsAdded` | bool | out |  |

### OneShotHorseEnableEatHighTargetUpdate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseEnableEatHighTargetUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### OneShotHorseEnableEatTargetUpdate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseEnableEatTargetUpdate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### OneShotHorseEquipHorseTack

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseEquipHorseTack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseTack` | int | in |  |
| `ActorName` | string | in |  |

### OneShotHorseHarnessCancelSleepCoupler

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseHarnessCancelSleepCoupler(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetPosOffsetY` | float | fixed |  |

### OneShotHorseRequestManeClothReset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseRequestManeClothReset(params?, owner?)`.

### OneShotHorseRequestSleepCoupler

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseRequestSleepCoupler(params?, owner?)`.

### OneShotHorseResetCaller

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseResetCaller(params?, owner?)`.

### OneShotHorseReturnToSafePosEnter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseReturnToSafePosEnter(params?, owner?)`.

### OneShotHorseSetForceDisableClampGravitySpeedDisplacement

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseSetForceDisableClampGravitySpeedDisplacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in | `0` |

### OneshotHorseCancelJump

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorseCancelJump(params?, owner?)`.

### QueryHorseCalcUseGearForFollow

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitDistanceToTarget` | float | fixed |  |
| `Gear1DistanceToTarget` | float | fixed |  |
| `Gear2DistanceToTarget` | float | fixed |  |
| `Gear3DistanceToTarget` | float | fixed |  |
| `DistanceFactorAtGearDown` | float | fixed |  |
| `WaitDistanceIncreaseDistance` | float | fixed |  |
| `WaitDistanceIncreasePerFrame` | float | fixed |  |
| `TargetSlot` | int | fixed |  |
| `IsTargetPosEqualToLeaderPos` | bool | fixed |  |
| `CanUseHorseGearInput` | bool | fixed |  |
| `IsAutoGearDownEnabled` | bool | fixed |  |
| `IsKeepGearLimitByHorsePower` | bool | fixed |  |
| `CurrentDistance` | float | in |  |
| `TargetSpeed` | float | in |  |
| `UseGear` | int | out |  |
| `UseGearBeforeGearDown` | int | out |  |

### QueryHorseCanEatCarriedItem

Query. `game.query.HorseCanEatCarriedItem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Companion` |
| `CarriedItemPosRTYOffset` | vec3 | in |  |
| `CarriedItemPosRTYWidth` | vec3 | in |  |
| `CosThreshold` | float | in |  |
| `Bool` | bool | out |  |

### QueryHorseCartMove

Query. `game.query.HorseCartMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Distance` | float | in |  |
| `Bool` | bool | out |  |

### QueryHorseGetCurrentHorseTackName

Query. `game.query.HorseGetCurrentHorseTackName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseTackType` | int | in |  |
| `IsEquip` | bool | out |  |
| `HorseTackName` | string | out |  |

### QueryHorseGetFamiliarity

Query. `game.query.HorseGetFamiliarity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Familiarity` | float | out |  |

### QueryHorseGetLookAtDistance

Query. `game.query.HorseGetLookAtDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GearType` | int | in |  |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear0` |
| `LookAtDistance` | float | out |  |

### QueryHorseGetNatureType

Query. `game.query.HorseGetNatureType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Nature` | int | out |  |

### QueryHorseHasCoupler

Query. `game.query.HorseHasCoupler(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorseHasToBeginSwim

Query. `game.query.HorseHasToBeginSwim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NeedSwim` | bool | out |  |

### QueryHorseHasToStopByCouplerSlip

Query. `game.query.HorseHasToStopByCouplerSlip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorseInnMemberRank

Query. `game.query.HorseInnMemberRank(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MemberRank` | int | out |  |

### QueryHorseIsCalled

Query. `game.query.HorseIsCalled(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `CallerLink` | ptr | out |  |

### QueryHorseIsCantMoveToHeavy

Query. `game.query.HorseIsCantMoveToHeavy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorseIsExistActorConnectedToCoupler

Query. `game.query.HorseIsExistActorConnectedToCoupler(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorseIsTargetLeaderHorse

Query. `game.query.HorseIsTargetLeaderHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `Bool` | bool | out |  |
