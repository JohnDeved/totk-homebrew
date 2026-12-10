<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: BSA

87 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteBSAActionCurrentVerbStatusSelector

Execute. `game.execute.BSAActionCurrentVerbStatusSelector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | fixed |  |
| `NoChangeChildIfSameInstance` | bool | fixed |  |

### ExecuteBSAActionInvokerBase

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAActionInvokerBase(params?, owner?)`.

### ExecuteBSAActionWait

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAActionWait(params?, owner?)`.

### ExecuteBSADisableCrashedByObjectTemporary

Execute. `game.execute.BSADisableCrashedByObjectTemporary(params?, owner?)`.

### ExecuteBSAForaceInvokeActionVerbWithArgs

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAForaceInvokeActionVerbWithArgs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Walk` |
| `ActionVerbVariation` | string | in |  |
| `UsePathfinding` | bool | in | `0` |
| `UsePerceptionAvoidance` | bool | in | `0` |
| `UseNavMeshCharacterAvoidance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `AttackPos` | vec3 | in |  |
| `DesiredVelocity` | vec3 | in |  |
| `DesiredDistanceFromTarget` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteBSAForbidInterruptFallAndFallDamage

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAForbidInterruptFallAndFallDamage(params?, owner?)`.

### ExecuteBSAForbidInterruptWeakPointHit

Execute. `game.execute.BSAForbidInterruptWeakPointHit(params?, owner?)`.

### ExecuteBSAHoldForbidChangeToInaccessible

Execute. `game.execute.BSAHoldForbidChangeToInaccessible(params?, owner?)`.

### ExecuteBSAInvokeActionVerbForQuadrupedRun

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAInvokeActionVerbForQuadrupedRun(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Run` |
| `Variation` | string | in |  |
| `UseGearType` | int | in |  |
| `UseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableGearDown` | bool | in | `0` |
| `MinGearAtGearDown` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableStopAndTurnMode` | bool | in | `0` |
| `IsDisableAvoidance` | bool | in | `0` |
| `DesiredDir` | vec3 | in |  |

### ExecuteBSAInvokeActionVerbForQuadrupedRunWithPath

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAInvokeActionVerbForQuadrupedRunWithPath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Run` |
| `Variation` | string | in |  |
| `UseGearType` | int | in |  |
| `UseGear` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableGearDown` | bool | in | `0` |
| `MinGearAtGearDown` | [Gear](../enums.md#gear) | in | `Gear1` |
| `IsEnableStopAndTurnMode` | bool | in | `0` |
| `IsDisableAvoidance` | bool | in | `0` |

### ExecuteBSAInvokeActionVerbWithArgs

Execute; reads its owner (an actor: `"player"`). `game.execute.BSAInvokeActionVerbWithArgs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Walk` |
| `ActionVerbVariation` | string | in |  |
| `UsePathfinding` | bool | in | `0` |
| `UsePerceptionAvoidance` | bool | in | `0` |
| `UseNavMeshCharacterAvoidance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `AttackPos` | vec3 | in |  |
| `DesiredVelocity` | vec3 | in |  |
| `DesiredDistanceFromTarget` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteBSAOverwriteBrainVerbAttribute

Execute. `game.execute.BSAOverwriteBrainVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in | `None` |
| `BrainVerbAttributes` | int | in |  |
| `IsEnable` | bool | in | `0` |

### ExecuteBSAOverwriteBrainVerbAttributeArbiter

Execute. `game.execute.BSAOverwriteBrainVerbAttributeArbiter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in | `None` |
| `BrainVerbAttributes` | int | in |  |
| `IsEnable` | bool | in | `0` |
| `ArbiterBBKey` | string | in |  |

### ExecuteBSARequestUpdateBrainNextFrameDelegate

Execute. `game.execute.BSARequestUpdateBrainNextFrameDelegate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpdateReason` | string | in |  |
| `IsUpdate` | bool | in | `0` |

### ExecuteBSASetActionVerb

Execute; reads its owner (an actor: `"player"`). `game.execute.BSASetActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Wait` |
| `ActionVerbVariation` | string | in |  |

### ExecuteBSASetActionVerbAndForceChangeByPlug

Execute; reads its owner (an actor: `"player"`). `game.execute.BSASetActionVerbAndForceChangeByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Wait` |
| `ActionVerbVariation` | string | in |  |
| `IsForceChangeChild` | bool | in | `0` |

### ExecuteBSASetActionVerbToActionVerbArg

Execute. `game.execute.BSASetActionVerbToActionVerbArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |
| `IsForcedActionStatus` | bool | in | `0` |
| `ForcedActionStatus` | int | in |  |

### ExecuteBSASetApproachRateToDesiredVelocityToActionVergArg

Execute. `game.execute.BSASetApproachRateToDesiredVelocityToActionVergArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `ApproachRate` | float | in |  |

### ExecuteBSASetDesiredVelocityToActionVerbArg

Execute. `game.execute.BSASetDesiredVelocityToActionVerbArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `DesiredVelocity` | vec3 | in |  |

### ExecuteBSASetDesiredVelocityToActionVergArg

Execute. `game.execute.BSASetDesiredVelocityToActionVergArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `DesirsedVelocity` | vec3 | in |  |

### ExecuteBSASetInterruptActionVerb

Execute; reads its owner (an actor: `"player"`). `game.execute.BSASetInterruptActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Wait` |

### ExecuteBSASetInterruptActionVerbWithArgs

Execute; reads its owner (an actor: `"player"`). `game.execute.BSASetInterruptActionVerbWithArgs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `Walk` |
| `ActionVerbVariation` | string | in |  |
| `UsePathfinding` | bool | in | `0` |
| `UsePerceptionAvoidance` | bool | in | `0` |
| `UseNavMeshCharacterAvoidance` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `AttackPos` | vec3 | in |  |
| `DesiredVelocity` | vec3 | in |  |
| `DesiredDistanceFromTarget` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteBSASetIsRequestedAvoidAimTerror

Execute. `game.execute.BSASetIsRequestedAvoidAimTerror(params?, owner?)`.

### ExecuteBSASetIsRequestedGuard

Execute. `game.execute.BSASetIsRequestedGuard(params?, owner?)`.

### ExecuteBSASetTargetBBRangeKeepMoveCommon

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UseAttackPositionASMovePosition` | bool | fixed |  |
| `TargetPosition` | string | fixed |  |
| `TargetDir` | string | fixed |  |
| `TargetDistance` | string | fixed |  |
| `TargetDistanceXZ` | string | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteBSASetTargetPosToActionVerbArg

Execute. `game.execute.BSASetTargetPosToActionVerbArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `TargetPos` | vec3 | in |  |

### ExecuteBSATransitionDesiredReasonActionSeqWaitingForActionNotBusy

Execute. `game.execute.BSATransitionDesiredReasonActionSeqWaitingForActionNotBusy(params?, owner?)`.

### ExecuteBSATransitionDesiredReasonBrainWaitingForActionSeqNotBusy

Execute. `game.execute.BSATransitionDesiredReasonBrainWaitingForActionSeqNotBusy(params?, owner?)`.

### ExecuteBSAUtilityLookIKActivateAndSetLookTarget

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookPos` | vec3 | in |  |
| `LookPosYOffset` | float | in |  |
| `LookIKControllerSettingName` | string | in |  |
| `LookIKParameterVariationName` | string | in |  |
| `IsHigh` | bool | in | `0` |
| `ActivationMode` | int | in |  |
| `DeactivateMode` | int | in |  |

### OneShotBSABrainVerbSetter

OneShot. `game.oneshot.BSABrainVerbSetter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceActionSequenceChange` | bool | in | `0` |
| `BrainVerb` | int | fixed |  |

### OneShotBSABrainWait

OneShot. `game.oneshot.BSABrainWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForceActionSequenceChange` | bool | in | `0` |

### OneShotBSAChangeForm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSAChangeForm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FormChangeKey` | string | in |  |

### OneShotBSAOverwriteActionVerbAttribute

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSAOverwriteActionVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in |  |
| `ActionVerbAttributes` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in |  |

### OneShotBSAResetForm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSAResetForm(params?, owner?)`.

### OneShotBSAResetOverwriteActionVerbAttribute

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSAResetOverwriteActionVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in |  |
| `ActionVerbAttributes` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in |  |

### OneShotBSASetBrainVerbByPlug

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSASetBrainVerbByPlug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in |  |
| `ForceActionSequenceChange` | bool | in | `0` |

### OneShotBSASetTargetPosToActionVerbArg

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSASetTargetPosToActionVerbArg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `TargetPos` | vec3 | in |  |

### OneshotBSASetRideAttention

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.BSASetRideAttention(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |

### QueryBSAAttackVerbContainerRandomGetVerb

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackVerbContainerRef` | string | fixed |  |
| `AttackActionVerb` | int | out |  |
| `TurnTowardsTargetBeforeAttack` | bool | out |  |

### QueryBSACheckIsTransitionToSleep

Query. `game.query.BSACheckIsTransitionToSleep(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
| `OutSleepTime` | bool | out |  |

### QueryBSAGetActionVerb

Query; reads its owner (an actor: `"player"`). `game.query.BSAGetActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |
| `ActionVerb` | int | out |  |

### QueryBSAGetActionVerbArgs

Query. `game.query.BSAGetActionVerbArgs(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `TargetSlot` | int | out |  |
| `IsUsePerceptionAvoidance` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |
| `ActionSlot` | int | fixed |  |

### QueryBSAGetActionVerbArgsApproachRate

Query. `game.query.BSAGetActionVerbArgsApproachRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `TargetSlot` | int | out |  |
| `IsUsePerceptionAvoidance` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |
| `ActionSlot` | int | fixed |  |
| `IsValidApproachRate` | bool | out |  |
| `ApproachRate` | float | out |  |

### QueryBSAGetActionVerbArgsAutoActionSlot

Query. `game.query.BSAGetActionVerbArgsAutoActionSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `TargetSlot` | int | out |  |
| `IsUsePerceptionAvoidance` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |
| `ActionSlot` | int | out |  |

### QueryBSAGetActionVerbArgsBase

Query. `game.query.BSAGetActionVerbArgsBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `TargetSlot` | int | out |  |
| `IsUsePerceptionAvoidance` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |

### QueryBSAGetActionVerbArgsFromPointer

Query. `game.query.BSAGetActionVerbArgsFromPointer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `ArgPointerNotConst` | ptr | in |  |
| `ActionVerb` | int | out |  |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `IsUsePathFinding` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |
| `TargetSlot` | int | out |  |

### QueryBSAGetActionVerbArgsWithDesiredDistanceFromTarget

Query. `game.query.BSAGetActionVerbArgsWithDesiredDistanceFromTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetPosValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsAttackPosValid` | bool | out |  |
| `AttackPos` | vec3 | out |  |
| `IsDesiredVeloctiyValid` | bool | out |  |
| `DesiredVelocity` | vec3 | out |  |
| `TargetSlot` | int | out |  |
| `IsUsePerceptionAvoidance` | bool | out |  |
| `IsUseNavMeshCharacterAvoidance` | bool | out |  |
| `IsDesiredDistanceFromTargetValid` | bool | out |  |
| `DesiredDistanceFromTarget` | float | out |  |

### QueryBSAGetActionVerbFromContainer

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPosition` | vec3 | in |  |
| `ActionVerbContainerKey` | string | in |  |
| `WeaponRangeCalcMethod` | [WeaponRangeCalcMethod](../enums.md#weaponrangecalcmethod) | in | `Auto` |
| `IsValid` | bool | out |  |
| `ActionVerb` | int | out |  |
| `IsUseStartDistance` | bool | out |  |
| `StartDistance` | float | out |  |
| `IsUseWeaponRange` | bool | out |  |
| `IsTurnTowardTargetBefore` | bool | out |  |
| `SelectedIndex` | int | out |  |
| `PositionOffsetType` | int | out |  |
| `PositionOffset` | vec3 | out |  |
| `IsIgnoreSmallDamage` | bool | out |  |
| `IsNoAction` | bool | out |  |
| `OverwriteGlblPlayerNoAttackTime` | int | out |  |

### QueryBSAGetActionVerbID

Query. `game.query.BSAGetActionVerbID(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |
| `ID` | int | out |  |

### QueryBSAGetActionVerbStatus

Query; reads its owner (an actor: `"player"`). `game.query.BSAGetActionVerbStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |
| `ActionVerb` | int | out |  |
| `ActionVerbStatus` | int | out |  |

### QueryBSAGetBrainVerb

Query; reads its owner (an actor: `"player"`). `game.query.BSAGetBrainVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | int | out |  |
| `IsNewBrainVerbThisFrame` | bool | out |  |
| `BrainVerbStatus` | int | out |  |

### QueryBSAGetCurrentFormChangeKey

Query. `game.query.BSAGetCurrentFormChangeKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FormChangeKey` | string | out |  |

### QueryBSAGetForcedActionVerb

Query. `game.query.BSAGetForcedActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArgPointer` | ptr | in |  |
| `ForceActionVerb` | int | out |  |

### QueryBSAGetMetaAIRequestedBrainVerb

Query. `game.query.BSAGetMetaAIRequestedBrainVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestingBrainVerb` | bool | out |  |
| `RequestedBrainVerb` | int | out |  |
| `IsRequestingTarget` | bool | out |  |
| `TargetInfo` | ptr | out |  |

### QueryBSAGetMetaAIRequestedCommand

Query. `game.query.BSAGetMetaAIRequestedCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestingCommand` | bool | out |  |
| `RequestedWaitAtCampCommand` | int | out |  |

### QueryBSAGetSleepPosInBed

Query. `game.query.BSAGetSleepPosInBed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDirectTargetMatrix` | bool | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `TargetPosForMovement` |
| `BoneName` | string | in |  |
| `TargetMatrix` | ptr | in |  |
| `SleepPosInBed` | vec3 | out |  |
| `SleepRotInBed` | vec3 | out |  |

### QueryBSAInterruptSeqSettingsInterruptFallSettings

Query. `game.query.BSAInterruptSeqSettingsInterruptFallSettings(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInterruptFall` | bool | out |  |
| `IsRequestDeathIfFallsTooFar` | bool | out |  |
| `InterruptFallWaterDepth` | float | out |  |

### QueryBSAInterruptSeqSettingsInterruptSmashSettings

Query. `game.query.BSAInterruptSeqSettingsInterruptSmashSettings(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDropEquipmentSmash` | bool | out |  |
| `DropEquipmentSmashLifePercent` | float | out |  |

### QueryBSAInterruptSeqSettingsIsDropPreparedShootable

Query. `game.query.BSAInterruptSeqSettingsIsDropPreparedShootable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryBSAInterruptSeqSettingsIsReactElectrickShockDropWeapon

Query. `game.query.BSAInterruptSeqSettingsIsReactElectrickShockDropWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | bool | out |  |

### QueryBSAInterruptSeqSettingsIsReactLightChemicalDropWeapon

Query. `game.query.BSAInterruptSeqSettingsIsReactLightChemicalDropWeapon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Output` | bool | out |  |

### QueryBSAInterruptSeqSettingsIsSheatheEquipToolOnInterrupt

Query. `game.query.BSAInterruptSeqSettingsIsSheatheEquipToolOnInterrupt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSheatheEquipToolOnInterrupt` | bool | out |  |

### QueryBSAInterruptSeqSettingsReactionSettings

Query. `game.query.BSAInterruptSeqSettingsReactionSettings(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInterruptCombust` | bool | out |  |
| `IsInterruptElectricShock` | bool | out |  |
| `IsInterruptWet` | bool | out |  |
| `IsInterruptFrozen` | bool | out |  |
| `IsInterruptLightChemical` | bool | out |  |

### QueryBSAIsActionSeqInterrupted

Query; reads its owner (an actor: `"player"`). `game.query.BSAIsActionSeqInterrupted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInterrupted` | bool | out |  |
| `InterruptStatus` | int | out |  |

### QueryBSAIsActionSlotInterrupt

Query. `game.query.BSAIsActionSlotInterrupt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |
| `IsInterrupted` | bool | out |  |
| `InterruptStatus` | int | out |  |

### QueryBSAIsActionVerbAttribute

Query; reads its owner (an actor: `"player"`). `game.query.BSAIsActionVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Attribute` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Attack` |
| `Bool` | bool | out |  |

### QueryBSAIsActionVerbAttributeOn

Query. `game.query.BSAIsActionVerbAttributeOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in | `None` |
| `ActionVerbAttribute` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsBrainVerb

Query; reads its owner (an actor: `"player"`). `game.query.BSAIsBrainVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainBerb` | [BrainVerb](../enums.md#brainverb) | in | `None` |
| `Bool` | bool | out |  |

### QueryBSAIsBrainVerbAttribute

Query. `game.query.BSAIsBrainVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Attribute` | int | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsBrainVerbExist

Query. `game.query.BSAIsBrainVerbExist(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BrainVerb` | [BrainVerb](../enums.md#brainverb) | in | `None` |
| `Bool` | bool | out |  |

### QueryBSAIsDrown

Query. `game.query.BSAIsDrown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsLastFrameActionVerbAttributeOn

Query. `game.query.BSAIsLastFrameActionVerbAttributeOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLinkBase` | ptr | in |  |
| `ActionVerbAttribute` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsLastFrameBrainVerbAttribute

Query. `game.query.BSAIsLastFrameBrainVerbAttribute(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Attribute` | int | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsLastFrameBrainVerbAttributeOn

Query. `game.query.BSAIsLastFrameBrainVerbAttributeOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `BrainVerbAttr` | int | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsMatchActionVerb

Query. `game.query.BSAIsMatchActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionA` | [ActionVerb](../enums.md#actionverb) | in |  |
| `ActionB` | [ActionVerb](../enums.md#actionverb) | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsMatchTargetSlotCompareActionVerbArgsAndTargetInfo

Query. `game.query.BSAIsMatchTargetSlotCompareActionVerbArgsAndTargetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `CheckIsValidTargetInfoTargetSlot` | bool | in | `1` |
| `IsMatch` | bool | out |  |

### QueryBSAIsRequestClingMessageReserved

Query. `game.query.BSAIsRequestClingMessageReserved(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsRequestedAvoidAimTerror

Query. `game.query.BSAIsRequestedAvoidAimTerror(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsRequestedGuard

Query. `game.query.BSAIsRequestedGuard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsReturnFromEventAI

Query. `game.query.BSAIsReturnFromEventAI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsReturnFromInterruptThisFrame

Query. `game.query.BSAIsReturnFromInterruptThisFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DamageReactionOnly` | bool | fixed |  |
| `Bool` | bool | out |  |

### QueryBSAIsReturnFromInterruptThisFrameWithActionAttr

Query. `game.query.BSAIsReturnFromInterruptThisFrameWithActionAttr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionAttr` | [ActionVerbAttributes](../enums.md#actionverbattributes) | in | `Interrupt` |
| `Bool` | bool | out |  |

### QueryBSAIsSlipped

Query. `game.query.BSAIsSlipped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsTransitionDesiredAnyReason

Query. `game.query.BSAIsTransitionDesiredAnyReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryBSAIsTransitionDesiredSpecificReason

Query. `game.query.BSAIsTransitionDesiredSpecificReason(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Reason` | int | in |  |
| `Bool` | bool | out |  |

### QueryBSAIsValidForcedActionVerb

Query. `game.query.BSAIsValidForcedActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |

### QueryBSAWeakPointActorIsSpecificActionVerb

Query. `game.query.BSAWeakPointActorIsSpecificActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionSlot` | int | in |  |
| `Index` | int | in | `0` |
| `ActionVerb` | [ActionVerb](../enums.md#actionverb) | in |  |
| `Bool` | bool | out |  |
