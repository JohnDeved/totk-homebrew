<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-R

158 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteRBoxBreakDynamicFireWood

Execute. `game.execute.RBoxBreakDynamicFireWood(params?, owner?)`.

### ExecuteRagdollReactionProcess

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DownTime` | float | fixed |  |
| `IsCctFollowRagdoll` | bool | fixed |  |
| `ShouldConsideredCounters` | bool | fixed |  |
| `FinishTimeOutCount` | float | fixed |  |
| `OnGroundCounter` | float | fixed |  |
| `InWaterCounter` | float | fixed |  |
| `InAirCounter` | float | fixed |  |
| `IsResetTimerWhenEnter` | bool | fixed |  |
| `AddTimeBasedOnLife` | float | fixed |  |
| `BusyUntilFinished` | bool | in | `1` |
| `IsEndReactionWhenLeave` | bool | in | `1` |
| `RagdollReactionParam` | string | in |  |
| `ForceAnimationDriveKey` | string | in |  |
| `Rotation` | vec3 | in |  |
| `VelScale` | float | in |  |
| `IsForceDown` | bool | in | `0` |
| `IsStable` | bool | out |  |

### ExecuteRagdollReactionsetIsEnableAutoReaction

Execute. `game.execute.RagdollReactionsetIsEnableAutoReaction(params?, owner?)`.

### ExecuteRailCalcPointAndTangentForTracingRail

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetReverse` | bool | in | `0` |
| `TargetPosDistanceCoefficient` | float | in |  |
| `TargetPosDistanceMax` | float | in |  |
| `CurrentPosOnRail` | vec3 | out |  |
| `CurrentTangent` | vec3 | out |  |
| `TargetPosOnRail` | vec3 | out |  |
| `TargetTangent` | vec3 | out |  |

### ExecuteRailMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RailIndex` | int | in | `0` |
| `RatePosDist` | float | in |  |
| `CalcRateRange` | float | in |  |
| `DistToReachRailPoint` | float | in |  |
| `IsReverse` | bool | in | `0` |
| `TargetPos` | vec3 | out |  |
| `IsValidRail` | bool | out |  |

### ExecuteRailMoveObjectMotion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Active` | bool | in | `1` |
| `MoveSpeed` | float | in |  |

### ExecuteRailRelatedSound

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MaxDistance` | float | in |  |
| `SLinkKey` | string | in |  |

### ExecuteRandomPlacedItemCreateActor

Execute. refused: it has member objects its constructor makes.

### ExecuteRaulHandMaterialVisibleSyncToGameData

Execute; reads its owner (an actor: `"player"`). `game.execute.RaulHandMaterialVisibleSyncToGameData(params?, owner?)`.

### ExecuteReactionDeactivateFrog

Execute. `game.execute.ReactionDeactivateFrog(params?, owner?)`.

### ExecuteReactionSetExternalLinearVelocityByRotation

Execute. `game.execute.ReactionSetExternalLinearVelocityByRotation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Velocity` | vec3 | in |  |

### ExecuteRecycleBoxDeleteActorInsideDoor

Execute. `game.execute.RecycleBoxDeleteActorInsideDoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |

### ExecuteRegisterAndUnregisterWithMapIcon

Execute. refused: it has member objects its constructor makes.

### ExecuteRegisterAndUnregisterWithMapIconMovableRail

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentAngle` | float | in |  |
| `IsLong` | bool | in | `0` |
| `Floor` | int | in |  |

### ExecuteRegisterAndUnregisterWithMapIconSage

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in |  |
| `IsSubstanceBody` | bool | in | `1` |

### ExecuteRemoveChemicalForPreSpawn

Execute. `game.execute.RemoveChemicalForPreSpawn(params?, owner?)`.

### ExecuteReplacePictureAsAlbumSelect

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetUniqueID` | string | in |  |

### ExecuteReplayASLeaveEventAI

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommand` | string | fixed |  |
| `Partial` | string | fixed |  |

### ExecuteResponseAwnShareMessage

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPerceptionID` | ptr | in |  |
| `TargetLastPosition` | vec3 | in |  |
| `IsMaskTarget` | bool | in | `0` |

### ExecuteReturnSageAttackStucked

Execute. `game.execute.ReturnSageAttackStucked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### ExecuteRidableChangeEnableMessageToRider

Execute. `game.execute.RidableChangeEnableMessageToRider(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableIsAllSeat` | bool | in | `1` |
| `RidableSeatIndex` | int | in | `0` |
| `MessageType` | int | in |  |
| `IsEnable` | bool | in | `0` |

### ExecuteRidableRequestGetOff

Execute. `game.execute.RidableRequestGetOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableIsAllSeat` | bool | in | `1` |
| `RidableSeatIndex` | int | in | `0` |
| `IsEnable` | bool | in | `0` |

### ExecuteRidableRequestWaitingForEventStartInterval

Execute. `game.execute.RidableRequestWaitingForEventStartInterval(params?, owner?)`.

### ExecuteRidableSetCannotGetOff

Execute. `game.execute.RidableSetCannotGetOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableIsAllSeat` | bool | in | `1` |
| `RidableSeatIndex` | int | in | `0` |
| `IsEnable` | bool | in | `0` |

### ExecuteRideHorseASBlackBoardGear

Execute. refused: it has member objects its constructor makes.

### ExecuteRiderOrderToMoveToPos

Execute. `game.execute.RiderOrderToMoveToPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |

### ExecuteRiderSetDesiredGear

Execute; reads its owner (an actor: `"player"`). `game.execute.RiderSetDesiredGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Gear` | [Gear](../enums.md#gear) | in | `Gear1` |

### ExecuteRiderSetInput

Execute; reads its owner (an actor: `"player"`). `game.execute.RiderSetInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableExtraOrder` | bool | in | `0` |
| `ExtraOrder` | int | in |  |
| `ForwardInput` | float | in |  |
| `SteeringInput` | float | in |  |
| `IsEnableTargetPos` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `IsEnableDesiredDistance` | bool | in | `0` |
| `DesiredDistance` | float | in |  |
| `IsEnableDesiredHeight` | bool | in | `0` |
| `DesiredHeight` | float | in |  |

### ExecuteRiderSetIsEventInput

Execute. `game.execute.RiderSetIsEventInput(params?, owner?)`.

### ExecuteRiderSetTargetRailFromReferenceLink

Execute. `game.execute.RiderSetTargetRailFromReferenceLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasNoRail` | bool | out |  |

### ExecuteRiderSocialEnemyPartialChange

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMorph` | bool | fixed |  |
| `UpperPartialName` | string | in | `Upper` |
| `LowerPartialName` | string | in | `Lower` |
| `RootNodeName` | string | in | `Root` |
| `PartialSeparateBaseNodeName` | string | in |  |

### ExecuteRiderSocialEnemyRideFormReset

Execute. `game.execute.RiderSocialEnemyRideFormReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RideHorseFormKey` | string | in |  |
| `RideSeatFormKey` | string | in |  |

### ExecuteRiderSocialEnemyRideFormSelect

Execute. `game.execute.RiderSocialEnemyRideFormSelect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RideHorseChangeFormKey` | string | in |  |
| `RideSeatChangeFormKey` | string | in |  |

### ExecuteRidingNPCPlayASInWalk

Execute. refused: it has member objects its constructor makes.

### ExecuteRocketMotion

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | in | `0` |
| `IsWorking` | bool | in | `0` |
| `IsAllowedEmission` | bool | in | `0` |
| `IsRequestedExplosionOff` | bool | out |  |

### ExecuteRotateCombinedActor

Execute. `game.execute.RotateCombinedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `Rotate` | vec3 | in |  |
| `Limit` | float | in |  |
| `CenterPos` | vec3 | in |  |

### ExecuteRotateIntegrator

Execute. `game.execute.RotateIntegrator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Integrator` | ptr | in |  |
| `TargetRot` | ptr | in |  |
| `Ratio` | float | in |  |

### ExecuteRotateToActionVerbTargetWithASEvent

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateAngularSpeed` | float | in |  |
| `MinRotateRate` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |

### ExecuteRougeBrainContinuous

Execute; reads its owner (an actor: `"player"`). `game.execute.RougeBrainContinuous(params?, owner?)`.

### OnShotResetFollowTargetDrowned

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetFollowTargetDrowned(params?, owner?)`.

### OnShotResetFollowTargetFellIntoAbyss

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetFollowTargetFellIntoAbyss(params?, owner?)`.

### OnShotResetFollowTargetGuiltyActionCeilingClipper

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetFollowTargetGuiltyActionCeilingClipper(params?, owner?)`.

### OneShotRRCRqeustAddEntityDynamicBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RRCRqeustAddEntityDynamicBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EntityName` | int | in |  |
| `Vel` | vec3 | in |  |

### OneShotRagdollReactionChangeCollisionMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RagdollReactionChangeCollisionMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CollisionMode` | int | in |  |

### OneShotRagdollReactionChangeStateToIdle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RagdollReactionChangeStateToIdle(params?, owner?)`.

### OneShotRagdollReactionEnd

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RagdollReactionEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetStateToIdle` | bool | fixed |  |

### OneShotRagdollReactionRequestDisableAutoReactionNext

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RagdollReactionRequestDisableAutoReactionNext(params?, owner?)`.

### OneShotRagdollReactionStart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RagdollReactionStart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCctFollowRagdoll` | bool | fixed |  |
| `RagdollReactionParam` | string | in |  |
| `Rotation` | vec3 | in |  |

### OneShotRayCheckHistoryCanUseAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RayCheckHistoryCanUseAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |

### OneShotRayCheckHistoryClear

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RayCheckHistoryClear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |

### OneShotRayCheckHistoryNotCanUse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RayCheckHistoryNotCanUse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |
| `Index` | int | in | `0` |

### OneShotRayCheckHistoryOldDelete

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RayCheckHistoryOldDelete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |
| `Index` | int | in | `0` |

### OneShotReactionControllerActivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReactionControllerActivate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InactiveReason` | int | in |  |

### OneShotReactionControllerDeactivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReactionControllerDeactivate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InactiveReason` | int | in |  |

### OneShotReactionControllerEmitReactionHitForCutOffRope

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReactionControllerEmitReactionHitForCutOffRope(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HitPos` | vec3 | in |  |
| `HitNormal` | vec3 | in |  |

### OneShotReactionControllerSetMimicAffiliationGround

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReactionControllerSetMimicAffiliationGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotRecallSubstituteClothInPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RecallSubstituteClothInPouch(params?, owner?)`.

### OneShotRefreshHouseShopMenu

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RefreshHouseShopMenu(params?, owner?)`.

### OneShotRefreshShopMenu

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RefreshShopMenu(params?, owner?)`.

### OneShotRegisterAndUnregisterWithMapIconGerudoNest

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRegister` | bool | in | `1` |

### OneShotRegisterAndUnregisterWithMapIconGolfBall

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRegister` | bool | in | `1` |

### OneShotRegisterCreepMover

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RegisterCreepMover(params?, owner?)`.

### OneShotRegisterLastWildHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RegisterLastWildHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLeaveRegisterHorse` | bool | in | `0` |

### OneShotRegisterPollingFrozenInIce

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RegisterPollingFrozenInIce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRegister` | bool | in | `1` |

### OneShotRegisterWithMapIcon

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

### OneShotReleasePouchCategoryForExpandDemo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReleasePouchCategoryForExpandDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### OneShotRelocateTravelerRunningInBackGround

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RelocateTravelerRunningInBackGround(params?, owner?)`.

### OneShotRemoveCurrentOwnedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RemoveCurrentOwnedHorse(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDelete` | bool | in | `0` |

### OneShotRemoveOwnedHorse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RemoveOwnedHorse(params?, owner?)`.

### OneShotRemovePouchContentAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RemovePouchContentAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `Reason` | string | in |  |

### OneShotRemovePouchContentInEquip

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RemovePouchContentInEquip(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `RemoveNum` | int | in | `0` |
| `IsExcludeAttached` | bool | in | `0` |

### OneShotRemoveSelectFailureCook

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RemoveSelectFailureCook(params?, owner?)`.

### OneShotReserveHintVoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReserveHintVoice(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageID` | string | in |  |
| `IsDelay` | bool | in | `0` |

### OneShotReserveNoActorVoiceType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ReserveNoActorVoiceType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VoiceType` | int | in |  |

### OneShotResetAtIgnoreCombinedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetAtIgnoreCombinedActor(params?, owner?)`.

### OneShotResetForestLoadCenter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetForestLoadCenter(params?, owner?)`.

### OneShotResetMergeTarLodCenter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetMergeTarLodCenter(params?, owner?)`.

### OneShotResetPrevNumFromIconType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetPrevNumFromIconType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IconType` | int | in |  |

### OneShotResetSimpleInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetSimpleInfo(params?, owner?)`.

### OneShotResumeSendRoomMessageVoice

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResumeSendRoomMessageVoice(params?, owner?)`.

### OneShotRidableChangeTowingHook

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableChangeTowingHook(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HookName` | string | in |  |

### OneShotRidableRequestRideMe

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableRequestRideMe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `RidingMode` | int | in |  |
| `SeatIndex` | int | in | `0` |

### OneShotRidableResetLastRiderType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableResetLastRiderType(params?, owner?)`.

### OneShotRidableSetEnableRideAttention

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableSetEnableRideAttention(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotRidableSetLastRiderTypeToPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableSetLastRiderTypeToPlayer(params?, owner?)`.

### OneShotRidableSetSaddleOffsetTranslation

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RidableSetSaddleOffsetTranslation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Offset` | vec3 | in |  |
| `Index` | int | in | `0` |

### OneShotRiderGetOff

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderGetOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnmDrivenBoneMtxMode` | bool | fixed |  |

### OneShotRiderOrderToMoveToPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderOrderToMoveToPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DesiredGear` | [Gear](../enums.md#gear) | in | `Gear3` |

### OneShotRiderOrderToMoveToPosPrecisely

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderOrderToMoveToPosPrecisely(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DesiredGear` | [Gear](../enums.md#gear) | in | `Gear3` |

### OneShotRiderOrderToStartChase

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderOrderToStartChase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DistanceKept` | float | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### OneShotRiderOrderToTurnToPos

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderOrderToTurnToPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### OneShotRiderRide

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderRide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in | `0` |
| `RideActorLink` | ptr | in |  |
| `RidingMode` | int | in |  |

### OneShotRiderSetExtraOrderInput

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderSetExtraOrderInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ExtraOrder` | int | in |  |

### OneShotRopeSetConeAngleLimit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RopeSetConeAngleLimit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `AngleLimitMax` | float | in |  |
| `ChangeAll` | bool | in | `0` |
| `Index` | int | in | `0` |

### OneShotrRquestLoadingPauseCreatingShootableActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.rRquestLoadingPauseCreatingShootableActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isPause` | bool | out |  |

### OneshotRecycleBoxCreateReservedDropActor

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoDrop` | bool | out |  |

### OneshotRelocateCylinderImm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RelocateCylinderImm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `Height` | float | in |  |
| `Radius` | float | in |  |

### OneshotResetAttackAngle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetAttackAngle(params?, owner?)`.

### OneshotResetChemicalStateNeutral

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetChemicalStateNeutral(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReset` | bool | in | `0` |

### OneshotResetEatAtLayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetEatAtLayer(params?, owner?)`.

### OneshotResetMassScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetMassScale(params?, owner?)`.

### OneshotResetNavimeshCharacterType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetNavimeshCharacterType(params?, owner?)`.

### OneshotResetOneShotActionSeqContainerKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetOneShotActionSeqContainerKey(params?, owner?)`.

### OneshotResetPerceptionParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetPerceptionParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |

### OneshotResetRequestAllEquipmentVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetRequestAllEquipmentVisible(params?, owner?)`.

### OneshotResetSkipReserveLightOrbStart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetSkipReserveLightOrbStart(params?, owner?)`.

### OneshotResetSoulSageEventFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetSoulSageEventFlag(params?, owner?)`.

### OneshotResetStopGeneralCounter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ResetStopGeneralCounter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Name` | string | in |  |

### OneshotRideTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RideTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |
| `RidingMode` | int | in |  |
| `SeatIndex` | int | in | `0` |

### OneshotRiderRailTraceReverse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.RiderRailTraceReverse(params?, owner?)`.

### QueryRIderGetControlStickDesiredHightError

Query. `game.query.RIderGetControlStickDesiredHightError(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredHightError` | float | out |  |

### QueryRRCCalcDirectionAngle

Query. `game.query.RRCCalcDirectionAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryRRCCalcRecoverRootOffsetVector

Query. `game.query.RRCCalcRecoverRootOffsetVector(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `XOffset` | float | out |  |
| `YOffset` | float | out |  |

### QueryRRCGetMainBodyPos

Query. `game.query.RRCGetMainBodyPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | out |  |

### QueryRRCIsContactGround

Query. `game.query.RRCIsContactGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryRagdollCalcBodyAngleDeg

Query. `game.query.RagdollCalcBodyAngleDeg(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Deg` | float | out |  |

### QueryRagdollReactionGetRagdollReactionState

Query. `game.query.RagdollReactionGetRagdollReactionState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `State` | int | out |  |

### QueryRagdollReactionHasComponent

Query. `game.query.RagdollReactionHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryRagdollReactionIsStable

Query. `game.query.RagdollReactionIsStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStable` | bool | out |  |

### QueryRailCalcDirectionForTracingRail

Query. `game.query.RailCalcDirectionForTracingRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentPosOnRail` | vec3 | in |  |
| `CurrentTangent` | vec3 | in |  |
| `TargetPosOnRail` | vec3 | in |  |
| `TargetTangent` | vec3 | in |  |
| `TangentMoveStartDistance` | float | in |  |
| `TangentMoveCompleteDistance` | float | in |  |
| `Direction` | vec3 | out |  |

### QueryRandDelayTrig

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHold` | bool | fixed |  |
| `IsTrueKeep` | bool | fixed |  |
| `Input` | bool | in | `0` |
| `TimeMin` | int | in | `0` |
| `TimeMax` | int | in | `0` |
| `Output` | bool | out |  |

### QueryRandOn

Query. `game.query.RandOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnTrig` | bool | fixed |  |
| `Input` | bool | in | `0` |
| `Rand` | float | in |  |
| `Output` | bool | out |  |

### QueryRangedAttackCalcPlacementParam

Query. `game.query.RangedAttackCalcPlacementParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TargetDirectionXZ` | vec3 | out |  |
| `TargetDistanceXZ` | float | out |  |
| `ChaseDistance` | float | out |  |
| `IsInRange` | bool | out |  |
| `IsInRangeXZ` | bool | out |  |
| `HasDiffHeight` | bool | out |  |
| `IsWalkForward` | bool | out |  |

### QueryRayCheckHistoryNear

Query. `game.query.RayCheckHistoryNear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |
| `Vector` | vec3 | out |  |
| `Index` | int | out |  |

### QueryRayCheckHistoryPos

Query. `game.query.RayCheckHistoryPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackBoardValueName` | string | in |  |
| `IsDebugDraw` | bool | in | `0` |
| `Mat33F` | ptr | out |  |
| `Vector` | vec3 | out |  |
| `isRayCheckOk` | bool | out |  |
| `CheckOkRayIndex` | int | out |  |

### QueryReactionControllerIsActive

Query. `game.query.ReactionControllerIsActive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryRecevePlayerCancelSpike

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |

### QueryRecievePlayerShootSpike

Query. refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceive` | bool | out |  |

### QueryRecycleBoxCalcDropCapsuleCount

Query. `game.query.RecycleBoxCalcDropCapsuleCount(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DropCount` | int | out |  |

### QueryRecycleBoxReservedDropActorMinimalNameListSize

Query. `game.query.RecycleBoxReservedDropActorMinimalNameListSize(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Size` | int | out |  |

### QueryReferenceLinkGetPerceptionIDByAffordance

Query. `game.query.ReferenceLinkGetPerceptionIDByAffordance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetActorAffordance` | int | in |  |
| `IgnoreLosDistance` | float | in |  |
| `IsFoundValidActor` | bool | out |  |
| `PerceptionID` | ptr | out |  |

### QueryRequestedWaterWait

Query. `game.query.RequestedWaterWait(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryReturnFromSageCulling

Query. `game.query.ReturnFromSageCulling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `bool` | bool | out |  |

### QueryRidableGetLastLandingMtx

Query. `game.query.RidableGetLastLandingMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastLandingMtx` | ptr | out |  |
| `LastLandingPos` | vec3 | out |  |

### QueryRidableGetLastRiderType

Query. `game.query.RidableGetLastRiderType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in | `0` |
| `CheckRidableRider` | bool | in | `0` |
| `RiderType` | int | out |  |

### QueryRidableGetRidableType

Query. `game.query.RidableGetRidableType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in | `0` |
| `RidableType` | int | out |  |

### QueryRidableGetRiderInput

Query. `game.query.RidableGetRiderInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in | `0` |
| `IsValidForwardInput` | bool | out |  |
| `ForwardInput` | float | out |  |
| `IsValidSteeringInput` | bool | out |  |
| `SteeringInput` | float | out |  |
| `IsValidTargetPos` | bool | out |  |
| `TargetPos` | vec3 | out |  |
| `IsValidDesiredGear` | bool | out |  |
| `DesiredGear` | int | out |  |
| `IsValidChaseTargetSlot` | bool | out |  |
| `ChaseTargetSlot` | int | out |  |
| `IsValidDesiredDistance` | bool | out |  |
| `DesiredDistance` | float | out |  |
| `IsValidDesiredHeight` | bool | out |  |
| `DesiredHeight` | float | out |  |
| `IsValidCalmDownInput` | bool | out |  |
| `CalmDownInput` | float | out |  |
| `IsValidTargetRail` | bool | out |  |
| `IsValidMoveShiftInput` | bool | out |  |
| `MoveShiftInput` | vec3 | out |  |

### QueryRidableGetRiderType

Query. `game.query.RidableGetRiderType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in | `0` |
| `CheckRidableRider` | bool | in | `0` |
| `RiderType` | int | out |  |

### QueryRidableGetSaddleWorldMtx

Query. `game.query.RidableGetSaddleWorldMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableSeatIndex` | int | in |  |
| `ActorLink` | ptr | in |  |
| `Bool` | bool | out |  |
| `Matrix` | ptr | out |  |

### QueryRidableHasComponent

Query. `game.query.RidableHasComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasComponent` | bool | out |  |

### QueryRidableIsDemoInput

Query. `game.query.RidableIsDemoInput(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDemoInput` | bool | out |  |

### QueryRidableIsEnableExtraOrder

Query. `game.query.RidableIsEnableExtraOrder(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableIsAllSeat` | bool | in | `1` |
| `RidableSeatIndex` | int | in | `0` |
| `ExtraOrder` | int | in |  |
| `IsEnable` | bool | out |  |

### QueryRidableIsEventStartInterval

Query; reads its owner (an actor: `"player"`). `game.query.RidableIsEventStartInterval(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEventStartInterval` | bool | out |  |

### QueryRidableIsEventStartIntervalTrig

Query. `game.query.RidableIsEventStartIntervalTrig(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEventStartIntervalTrig` | bool | out |  |

### QueryRidableIsRidden

Query. `game.query.RidableIsRidden(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RidableIsAllSeat` | bool | in | `1` |
| `RidableSeatIndex` | int | in | `0` |
| `CheckEnableAccess` | bool | in | `0` |
| `CheckRidableRider` | bool | in | `0` |
| `IsCheckRiderType` | bool | in | `0` |
| `RiderType` | [RiderType](../enums.md#ridertype) | in | `None` |
| `IsRidden` | bool | out |  |

### QueryRiderGetCurrentRidingTargetNavMeshFaceMaterial

Query. `game.query.RiderGetCurrentRidingTargetNavMeshFaceMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | out |  |
| `NavMeshFaceMaterial` | int | out |  |

### QueryRiderGetRidingTargetInfo

Query. `game.query.RiderGetRidingTargetInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRiding` | bool | out |  |
| `RidingTargetType` | int | out |  |
| `RidingMode` | int | out |  |
| `LastLinearVelocity` | vec3 | out |  |
| `LastAngularVelocity` | vec3 | out |  |
| `LastPosition` | vec3 | out |  |
| `LastRotation` | vec3 | out |  |

### QueryRiderGetRidingTargetInfoAsQuadruped

Query. `game.query.RiderGetRidingTargetInfoAsQuadruped(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRidingQuadruped` | bool | out |  |
| `RidingMode` | int | out |  |
| `CurrentGearType` | int | out |  |
| `CurrentGear` | int | out |  |
| `IsValidEvent` | bool | out |  |
| `CurrentEvent` | int | out |  |

### QueryRiderIsMatchRidingMode

Query. `game.query.RiderIsMatchRidingMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RindingModeA` | int | in |  |
| `RindingModeB` | int | in |  |
| `Bool` | bool | out |  |

### QueryRiderIsReceivedMessageFromRidable

Query. `game.query.RiderIsReceivedMessageFromRidable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageType` | int | in |  |
| `Bool` | bool | out |  |

### QueryRiderIsRidingGetRidableTypeGetRidingMode

Query. `game.query.RiderIsRidingGetRidableTypeGetRidingMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcIsRidingOnly` | bool | fixed |  |
| `IsRiding` | bool | out |  |
| `IsRidableTypeValid` | bool | out |  |
| `RidableType` | int | out |  |
| `IsRidingModeValid` | bool | out |  |
| `RidingMode` | int | out |  |

### QueryRiderIsRidingTargetOnGroundMaterial

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FalseFrames` | float | fixed |  |
| `Bool` | bool | out |  |
| `Material` | int | out |  |
| `SubMaterial` | int | out |  |
| `Materials` | ?0xda5ea0 | ? |  |

### QueryRiderSocialEnemyFilteringRideOnTargetData

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilteredAndSortedPerceiveDataList` | ptr | out |  |

### QueryRiderSocialEnemyNeedSearchRidable

Query. `game.query.RiderSocialEnemyNeedSearchRidable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedSearchRidable` | bool | out |  |

### QueryRodShootParam

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | out |  |
| `EquipedUserLink` | ptr | out |  |
| `TargetPos` | vec3 | out |  |
| `IsTargetPos` | bool | out |  |
| `IsCharge` | bool | out |  |
| `ChargeLevel` | int | out |  |
| `IsSpearChargeAttackOn` | bool | out |  |
| `IsLargeSwordChargeAttackOn` | bool | out |  |
| `IsSmallSwordChargeAttackOn` | bool | out |  |

### QueryRotateVec3fAboutAxisWithAngularSpeed

Query. `game.query.RotateVec3fAboutAxisWithAngularSpeed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `From` | vec3 | in |  |
| `To` | vec3 | in |  |
| `RotateAngularSpeed` | float | in |  |
| `RotateBaseLerpRate` | float | in |  |
| `ReachedThreshold` | float | in |  |
| `Result` | vec3 | out |  |
| `ReachedTarget` | bool | out |  |

### QueryRupeeRabbitGetDebugDestination

Query. `game.query.RupeeRabbitGetDebugDestination(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableDestination` | bool | out |  |
| `Destination` | vec3 | out |  |

### QueryRupeeRabbitShouldDelete

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
