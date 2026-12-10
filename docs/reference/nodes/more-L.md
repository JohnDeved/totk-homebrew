<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-L

149 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteLODForbidModelOnlyLODForAI

Execute. `game.execute.LODForbidModelOnlyLODForAI(params?, owner?)`.

### ExecuteLODForbidModelOnlyLODForZonauGolemServant

Execute. `game.execute.LODForbidModelOnlyLODForZonauGolemServant(params?, owner?)`.

### ExecuteLODHoldDisableCounter

Execute. `game.execute.LODHoldDisableCounter(params?, owner?)`.

### ExecuteLODHoldForbidPushJobDisable

Execute. `game.execute.LODHoldForbidPushJobDisable(params?, owner?)`.

### ExecuteLODSetIsAreaMergeChildren

Execute. `game.execute.LODSetIsAreaMergeChildren(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMerge` | bool | fixed |  |

### ExecuteLastProcessForBokoblinBoss

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteLifeReserveInvincibility

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `User` | string | fixed |  |
| `LifePercent` | float | in |  |
| `LifeAmount` | int | in | `-1` |
| `InvincibilityType` | int | in |  |

### ExecuteLifeSetPreventBossGaugeRequest

Execute. `game.execute.LifeSetPreventBossGaugeRequest(params?, owner?)`.

### ExecuteLifeSetPreventGaugeRequest

Execute. `game.execute.LifeSetPreventGaugeRequest(params?, owner?)`.

### ExecuteLightBallDeath

Execute. refused: it has member objects its constructor makes.

### ExecuteLightFieldDeath

Execute. `game.execute.LightFieldDeath(params?, owner?)`.

### ExecuteLightSwitchMove2Step

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOnMove1st` | bool | in | `0` |
| `IsOnMove2nd` | bool | in | `0` |
| `SavedIsOnMove1st` | bool | in | `0` |
| `SavedIsOnMove2nd` | bool | in | `0` |
| `StartFromMove2nd` | bool | in | `0` |
| `ContactedAnyMove2nd` | bool | out |  |
| `IsEndState` | bool | out |  |

### ExecuteLikeLikeAttackASControl

Execute. `game.execute.LikeLikeAttackASControl(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Margin` | float | in |  |
| `IsUpdate` | bool | in | `0` |
| `IsFrontCheck` | bool | in | `0` |
| `FrontCheckResult` | bool | out |  |

### ExecuteLikeLikeBulletShoot

Execute. `game.execute.LikeLikeBulletShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `ActorName` | string | in |  |
| `TargetVel` | vec3 | in |  |
| `HitRatio` | float | in |  |
| `FollowSpeedMax` | float | in |  |
| `IsSetOverwriteParam` | bool | in | `1` |
| `InitVel` | float | in |  |
| `ThrowAng` | float | in |  |

### ExecuteLikeLikeCheapNoMove

Execute. `game.execute.LikeLikeCheapNoMove(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `IsCheap` | bool | out |  |

### ExecuteLikeLikeEatTimeControl

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseTime` | float | in |  |
| `MinTime` | float | in |  |
| `GachaCount` | int | in | `50` |
| `WeaponTime` | float | in |  |
| `AttackHitSubCount` | int | in | `10` |
| `IsAttackHit` | bool | in | `0` |
| `IsEscapeSuccess` | bool | out |  |
| `IsCommandEnter` | bool | out |  |

### ExecuteLikeLikeFlameHitCheck

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isDeath` | bool | out |  |

### ExecuteLikeLikeRagdollAnimationRatio

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | float | in |  |
| `IsDynamic` | bool | in | `0` |
| `ReturnTime` | float | in |  |
| `TimeLeft` | float | out |  |

### ExecuteLikeLikeSearchPosition

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | out |  |

### ExecuteLikeLikeSetPreTargetActorId

Execute. `game.execute.LikeLikeSetPreTargetActorId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorId` | ptr | in |  |
| `IsClear` | bool | in | `0` |
| `AffiliationType` | int | in |  |
| `IsValid` | bool | out |  |
| `IsUnSameId` | bool | out |  |

### ExecuteLikeLikeTarMetaAI

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteLikeLikeTarShoot

Execute. refused: it has member objects its constructor makes.

### ExecuteLikeLikeUtilltyKeepPredation

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteLikeLkikeIceShoot

Execute. `game.execute.LikeLkikeIceShoot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OverwriteParam` | ptr | in |  |
| `TargetPos` | vec3 | in |  |
| `ActorName` | string | in |  |
| `InitVel` | float | in |  |

### ExecuteLimitReverseRecorderReturnSpeed

Execute. `game.execute.LimitReverseRecorderReturnSpeed(params?, owner?)`.

### ExecuteLizalfosChemicalSwitch

Execute. `game.execute.LizalfosChemicalSwitch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChemicalType` | [ChemicalType](../enums.md#chemicaltype) | in | `Normal` |
| `IsOn` | bool | in | `0` |

### ExecuteLizalfosFlame

Execute. `game.execute.LizalfosFlame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |
| `TargetPos` | vec3 | in |  |
| `IsTargetPosValid` | bool | in | `0` |
| `Dist` | float | in |  |
| `Velocity` | float | in |  |
| `YRotOffset` | float | in |  |

### ExecuteLizalfosSideStep

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateRatio` | float | fixed |  |
| `JumpTarget` | vec3 | in |  |
| `JumpHight` | float | in |  |
| `LookTargetPos` | vec3 | in |  |
| `IsReduce` | bool | in | `0` |
| `MaxHorizontalSpeed` | float | in |  |

### ExecuteLizalfosUtilitySimultaneous

Execute. refused: it reads its AI instance's own fields or links listeners into its owner.

### ExecuteLizalfosWaterDeath

Execute. refused: it has member objects its constructor makes.

### ExecuteLoadFile

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilePath` | string | in |  |
| `Data` | ptr | out |  |
| `Size` | int | out |  |
| `ResBinder` | ptr | out |  |

### ExecuteLocationAreaSetupRigidBody

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |
| `IsOverrideCave` | bool | in | `0` |

### ExecuteLogicSetBool

Execute; reads its owner (an actor: `"player"`). `game.execute.LogicSetBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `Bool` | bool | in | `0` |

### ExecuteLogicSetContraryBool

Execute; reads its owner (an actor: `"player"`). `game.execute.LogicSetContraryBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `ContraryPlugName` | string | in |  |
| `Bool` | bool | in | `0` |

### ExecuteLogicSetF32

Execute. `game.execute.LogicSetF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `F32` | float | in |  |

### ExecuteLogicSetHoldingActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |

### ExecuteLogicSetS32

Execute. `game.execute.LogicSetS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `S32` | int | in | `0` |

### ExecuteLogicSetToBase

Execute; reads its owner (an actor: `"player"`). `game.execute.LogicSetToBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |

### ExecuteLogicSetVoidPtr

Execute; reads its owner (an actor: `"player"`). `game.execute.LogicSetVoidPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `VoidPtr` | ptr | in |  |

### ExecuteLookIKActivateAndSetLookTarget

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

### ExecuteLookIKArbiterActivateBase

Execute. `game.execute.LookIKArbiterActivateBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookingControllerName` | string | in |  |
| `LookIKParameterVariationName` | string | in |  |
| `Offset` | vec3 | in |  |
| `IsHigh` | bool | in | `0` |
| `ActivationMode` | int | in |  |
| `DeactivateMode` | int | in |  |

### ExecuteLookIKArbiterActivateByTargetSlot

Execute. `game.execute.LookIKArbiterActivateByTargetSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookingControllerName` | string | in |  |
| `LookIKParameterVariationName` | string | in |  |
| `Offset` | vec3 | in |  |
| `IsHigh` | bool | in | `0` |
| `ActivationMode` | int | in |  |
| `DeactivateMode` | int | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `TargetPosType` | [TargetPosType](../enums.md#targetpostype) | in | `LookAtPos` |

### ExecuteLookIKControllerArbiterRequestForbid

Execute. `game.execute.LookIKControllerArbiterRequestForbid(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForbidUserName` | string | fixed |  |
| `ForbidLookingController` | string | fixed |  |

### ExecuteLookIKForbidLooking

Execute. `game.execute.LookIKForbidLooking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForbidFlagName` | string | fixed |  |
| `ForbidLookingController` | string | fixed |  |

### ExecuteLuminescence

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LuminescenceFrame` | float | fixed |  |
| `LuminescenceIntensity` | float | fixed |  |
| `XLinkKey_PointLight` | string | fixed |  |
| `XLinkKey_Glow` | string | fixed |  |
| `IsOn` | bool | in |  |

### ExecuteLumneredTrunkReplace

Execute. refused: it has member objects its constructor makes.

### ExecuteLynelBreathMove

Execute. `game.execute.LynelBreathMove(params?, owner?)`.

### ExecuteLynelDebugDrawMoveState

Execute. `game.execute.LynelDebugDrawMoveState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PathState` | string | in |  |

### ExecuteLynelMoveUnit

Execute. `game.execute.LynelMoveUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDir` | vec3 | in |  |
| `TargetDist` | float | in |  |

### ExecuteLynelReduceJumpUpSpeed

Execute; reads its owner (an actor: `"player"`). `game.execute.LynelReduceJumpUpSpeed(params?, owner?)`.

### ExecuteLynelRodeoLastAttackMessage

Execute. `game.execute.LynelRodeoLastAttackMessage(params?, owner?)`.

### ExecuteLyneldisableCollision

Execute. `game.execute.LyneldisableCollision(params?, owner?)`.

### OnShotLODSetDefaultForbidPushJobDisable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LODSetDefaultForbidPushJobDisable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Disable` | bool | in | `1` |

### OneShotLayerViewport

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LayerViewport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `MinX` | float | in |  |
| `MinY` | float | in |  |
| `MaxX` | float | in |  |
| `MaxY` | float | in |  |

### OneShotLifeDamagedWhileInvincibile

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifeDamagedWhileInvincibile(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValue` | bool | in | `0` |

### OneShotLifeOverrideMaxInAirHeightTemporary

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifeOverrideMaxInAirHeightTemporary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Yheight` | float | in |  |

### OneShotLifeSetDisableWeakPoint

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifeSetDisableWeakPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `IsDisable` | bool | in | `1` |

### OneShotLifeSetInvincible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifeSetInvincible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoReaction` | bool | fixed |  |
| `InvincibleFlagName` | string | fixed |  |
| `Bool` | bool | in | `0` |

### OneShotLifeSetOwnLife

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetType` | int | in |  |
| `SetValue` | int | in | `0` |

### OneShotLifeSetOwnLifeIfNotDead

OneShot; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SetType` | int | in |  |
| `SetValue` | int | in | `0` |

### OneShotLiftableRequestFallToLifter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LiftableRequestFallToLifter(params?, owner?)`.

### OneShotLiftableSetLiftableFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LiftableSetLiftableFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Flag` | int | in |  |
| `IsOn` | bool | in | `0` |

### OneShotLifterExtinguishLiftable

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterExtinguishLiftable(params?, owner?)`.

### OneShotLifterRequestDeathLiftedActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestDeathLiftedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DeathReason` | [DeathReason](../enums.md#deathreason) | in | `Eaten` |

### OneShotLifterRequestDeleteLiftingActor

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestDeleteLiftingActor(params?, owner?)`.

### OneShotLifterRequestLifted

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestLifted(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnableTryRequestFallIfFailed` | bool | fixed |  |

### OneShotLifterRequestLifting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestLifting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableRequestSetupLiftCancelIfFailed` | bool | fixed |  |

### OneShotLifterRequestPut

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestPut(params?, owner?)`.

### OneShotLifterRequestSetupLiftDirect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterRequestSetupLiftDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftableActorLink` | ptr | in |  |
| `LiftThrowParamKey` | string | in |  |

### OneShotLifterThrowObjectByKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterThrowObjectByKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |

### OneShotLifterTryRequestFall

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterTryRequestFall(params?, owner?)`.

### OneShotLifterTryRequestFallOrSetupLiftCancel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterTryRequestFallOrSetupLiftCancel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoNothingIfAlreadyLifted` | bool | fixed |  |

### OneShotLifterTryRequestSetupLiftCancel

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LifterTryRequestSetupLiftCancel(params?, owner?)`.

### OneShotLikeLikeAttackPositionChange

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LikeLikeAttackPositionChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHead` | bool | in | `0` |

### OneShotLoadScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LoadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### OneShotLogicRequestRespawn

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LogicRequestRespawn(params?, owner?)`.

### OneShotLookIKChangeCurrentParamVariationByName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LookIKChangeCurrentParamVariationByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParamName` | string | in | `Default` |
| `LookIKControllerName` | string | in |  |

### OneShotLoopEffectDispModelLink

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LoopEffectDispModelLink(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEffectLink` | bool | in | `1` |

### OneshotLeaveGameSafetySection

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LeaveGameSafetySection(params?, owner?)`.

### OneshotLizalfoschangeForceNoHitTongue

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LizalfoschangeForceNoHitTongue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | in | `0` |

### OneshotLookIKArbiterActivateByTargetSlot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LookIKArbiterActivateByTargetSlot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookingControllerName` | string | in |  |
| `LookIKParameterVariationName` | string | in |  |
| `Offset` | vec3 | in |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in |  |
| `TargetPosType` | [TargetPosType](../enums.md#targetpostype) | in | `LookAtPos` |
| `IsFromEvent` | bool | in | `0` |
| `ActivationMode` | int | in |  |

### OneshotLookIKArbiterDeactivate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LookIKArbiterDeactivate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LookingControllerName` | string | in |  |
| `IsFromEvent` | bool | in | `0` |
| `DeactivateMode` | int | in |  |

### OneshotLookIKArbiterForbidFromEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LookIKArbiterForbidFromEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceImmediateDiactivate` | bool | in | `0` |

### OneshotLookIKArbiterResetForbidFromEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.LookIKArbiterResetForbidFromEvent(params?, owner?)`.

### QueryLODGetCalcSkipTime

Query. `game.query.LODGetCalcSkipTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcSkipTime` | float | out |  |

### QueryLastFrameActionVerb

Query. `game.query.LastFrameActionVerb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastFrameActionVerb` | int | out |  |

### QueryLeaveAreaAroundHomePosForDemonStatuePart

Query. `game.query.LeaveAreaAroundHomePosForDemonStatuePart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AllowedAreaRadius` | float | fixed |  |
| `AllowedAreaHeight` | float | fixed |  |
| `AllowedAreaCenterOffset` | vec3 | fixed |  |
| `Bool` | bool | out |  |

### QueryLerpHVLerpVect3

Query. `game.query.LerpHVLerpVect3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromVector` | vec3 | in |  |
| `ToVector` | vec3 | in |  |
| `BaseAxis` | vec3 | in |  |
| `HorizonalRate` | float | in |  |
| `VertivalRate` | float | in |  |
| `HorizonalDelta` | float | in |  |
| `VerticalDelta` | float | in |  |
| `YRate` | float | in |  |
| `YDelta` | float | in |  |
| `Output` | vec3 | out |  |

### QueryLeverSwitchStick

Query. `game.query.LeverSwitchStick(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | out |  |

### QueryLifeCalcRagdollReactionRotationFromAttackDir

Query. `game.query.LifeCalcRagdollReactionRotationFromAttackDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerBasePos` | vec3 | in |  |
| `AttackDir` | vec3 | in |  |
| `BoneName` | string | in |  |
| `Rotation` | vec3 | out |  |

### QueryLifeCheckIsNormalDie

Query. `game.query.LifeCheckIsNormalDie(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryLifeConditionIsDelete

Query. `game.query.LifeConditionIsDelete(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryLifeGetAttackerGuardType

Query. `game.query.LifeGetAttackerGuardType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackerGuardType` | int | out |  |
| `IsDropWeapon` | bool | out |  |

### QueryLifeGetDamaeMaterial

Query. `game.query.LifeGetDamaeMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OtherDynamicsMaterial` | int | out |  |
| `OtherDynamicsSubMaterial` | int | out |  |
| `SelfDynamicsMaterial` | int | out |  |
| `SelfDynamicsSubMaterial` | int | out |  |

### QueryLifeGetDefenderGuardType

Query. `game.query.LifeGetDefenderGuardType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DefenderGuardType` | int | out |  |
| `IsDropShield` | bool | out |  |

### QueryLifeGetLifeByActor

Query. `game.query.LifeGetLifeByActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |
| `Now` | int | out |  |
| `Max` | int | out |  |

### QueryLifeIsExternalDamaged

Query. `game.query.LifeIsExternalDamaged(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryLifeIsHit

Query. `game.query.LifeIsHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryLifeIsInvincibleAny

Query. `game.query.LifeIsInvincibleAny(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInvincible` | bool | out |  |

### QueryLiftableGetLastCalcedThrownVelocity

Query. `game.query.LiftableGetLastCalcedThrownVelocity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ThrownVelocity` | vec3 | out |  |

### QueryLiftableGetLiftableDeathTimeChangeRate

Query. `game.query.LiftableGetLiftableDeathTimeChangeRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeTimeRate` | float | out |  |

### QueryLiftableIsBindState

Query. `game.query.LiftableIsBindState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBindState` | bool | out |  |

### QueryLiftableIsLanding

Query. `game.query.LiftableIsLanding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLanding` | bool | out |  |

### QueryLiftableIsOnGround

Query. `game.query.LiftableIsOnGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIncludeSetupState` | bool | fixed |  |
| `Result` | bool | out |  |

### QueryLiftableIsPermitLiftByPurpose

Query. `game.query.LiftableIsPermitLiftByPurpose(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameActorLinkBase` | ptr | in |  |
| `LiftPurpose` | int | in |  |
| `IsPermitted` | bool | out |  |

### QueryLiftableIsPermitLiftFriendly

Query. `game.query.LiftableIsPermitLiftFriendly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorLinkBase` | ptr | in |  |
| `Bool` | bool | out |  |

### QueryLiftableIsPut

Query. `game.query.LiftableIsPut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLiftableIsThrown

Query. `game.query.LiftableIsThrown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLiftableIsTrigSecondSpeedAppliedOnThrown

Query. `game.query.LiftableIsTrigSecondSpeedAppliedOnThrown(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTrigAppliedThrownSpeed` | bool | out |  |

### QueryLiftedAtLeastOnce

Query. `game.query.LiftedAtLeastOnce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLiftedAtLeastOnce` | bool | out |  |

### QueryLifterGetCurrentLiftThrowParamKey

Query. `game.query.LifterGetCurrentLiftThrowParamKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftThrowParamKey` | string | out |  |

### QueryLifterGetLiftableEquipWeaponType

Query. `game.query.LifterGetLiftableEquipWeaponType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLifting` | bool | out |  |
| `WeaponType` | int | out |  |

### QueryLifterGetLiftableHasLiftPurpose

Query. `game.query.LifterGetLiftableHasLiftPurpose(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLiftPurpose` | int | in |  |
| `Bool` | bool | out |  |

### QueryLifterGetLiftingActor

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LiftingActor` | ptr | out |  |

### QueryLifterGetLiftingActorTransceiverId

Query. `game.query.LifterGetLiftingActorTransceiverId(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TransceiverID` | ptr | out |  |
| `IsLifted` | bool | out |  |

### QueryLifterIsLiftingCreator

Query. `game.query.LifterIsLiftingCreator(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShouldCheckIfChildDirect` | bool | fixed |  |
| `Bool` | bool | out |  |

### QueryLifterIsStateBindWithLiftable

Query. `game.query.LifterIsStateBindWithLiftable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLifterIsStateNothing

Query. `game.query.LifterIsStateNothing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLifterIsStateOnlyLifting

Query. `game.query.LifterIsStateOnlyLifting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLifterIsStateSetup

Query. `game.query.LifterIsStateSetup(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Result` | bool | out |  |

### QueryLifterTryGetCurrentHandTypeFromCurrentKey

Query. `game.query.LifterTryGetCurrentHandTypeFromCurrentKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HandType` | int | out |  |

### QueryLikeLikeAttachBoneMatrix

Query. `game.query.LikeLikeAttachBoneMatrix(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Matrix` | ptr | out |  |

### QueryLikeLikeCalcLookPositon

Query. `game.query.LikeLikeCalcLookPositon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Positon` | vec3 | out |  |
| `isValid` | bool | out |  |

### QueryLikeLikeCalcWarpPos

Query. `game.query.LikeLikeCalcWarpPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Pos` | vec3 | out |  |

### QueryLikeLikeConfuseLookPos

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseTime` | float | in |  |
| `IsFirstStep` | bool | in | `0` |
| `TargetPos` | vec3 | out |  |
| `IsValid` | bool | out |  |

### QueryLikeLikeElectricBallShootPos

Query. `game.query.LikeLikeElectricBallShootPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Index` | int | in | `0` |
| `ShootPos` | vec3 | out |  |

### QueryLikeLikeIsNeckSwipe

Query. `game.query.LikeLikeIsNeckSwipe(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PreLookPos` | vec3 | in |  |
| `NextLookPos` | vec3 | in |  |
| `CheckLength` | float | in |  |
| `IsSwipe` | bool | out |  |

### QueryLikeLikeLookAroundPos

Query. `game.query.LikeLikeLookAroundPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | out |  |

### QueryLikeLikeOverWriteBasicAttackPos

Query. `game.query.LikeLikeOverWriteBasicAttackPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NonOverWritePos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |

### QueryLikeLikeRangeAttackGearCheck

Query. `game.query.LikeLikeRangeAttackGearCheck(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `IsGearFront` | bool | out |  |

### QueryLikeLikeWarpASDir

Query. `game.query.LikeLikeWarpASDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DegDir` | float | out |  |

### QueryLimitAngleTargetPos

Query. `game.query.LimitAngleTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `AngleUp` | float | in |  |
| `AngleDown` | float | in |  |
| `SubsAngle` | float | out |  |
| `IsOver` | bool | out |  |

### QueryLinePathDistToTarget

Query. `game.query.LinePathDistToTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PosA` | vec3 | in |  |
| `PosB` | vec3 | in |  |
| `PosP` | vec3 | in |  |
| `Distance` | float | out |  |
| `SquaredDistance` | float | out |  |

### QueryLinkBossIsBrainVerbAttributeOn

Query. `game.query.LinkBossIsBrainVerbAttributeOn(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOn` | bool | out |  |
| `BossPerceiveData` | ptr | out |  |

### QueryLizalfosCheckChemicalOff

Query. `game.query.LizalfosCheckChemicalOff(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOff` | bool | out |  |

### QueryLoDGetAreaNearDistance

Query. `game.query.LoDGetAreaNearDistance(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AreaNearDistance` | float | out |  |

### QueryLogicGetBool

Query; reads its owner (an actor: `"player"`). `game.query.LogicGetBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `Bool` | bool | out |  |

### QueryLogicGetF32

Query. `game.query.LogicGetF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `F32` | float | out |  |

### QueryLogicGetFromBase

Query. `game.query.LogicGetFromBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |

### QueryLogicGetS32

Query. `game.query.LogicGetS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `S32` | int | out |  |

### QueryLogicGetString

Query. `game.query.LogicGetString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `String` | string | out |  |

### QueryLogicGetVoidPtr

Query. `game.query.LogicGetVoidPtr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlugName` | string | in | `None` |
| `VoidPtr` | ptr | out |  |

### QueryLogicalConjunction

Query. `game.query.LogicalConjunction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | bool | in | `0` |
| `ValueB` | bool | in | `0` |
| `Result` | bool | out |  |

### QueryLogicalDisjunction

Query. `game.query.LogicalDisjunction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | bool | in | `0` |
| `ValueB` | bool | in | `0` |
| `Result` | bool | out |  |

### QueryLookIKIsInactiveAll

Query. `game.query.LookIKIsInactiveAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInactiveAll` | bool | out |  |

### QueryLumberTreeTrunkCalcForceDropPos

Query. `game.query.LumberTreeTrunkCalcForceDropPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HitPos` | vec3 | in |  |
| `ForceDropPos` | vec3 | out |  |

### QueryLynelCloseMoveTargetPos

Query. `game.query.LynelCloseMoveTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalPos` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `AvoidTargetDist` | float | in |  |

### QueryLynelLandBattleTagetToDirAndDist

Query. `game.query.LynelLandBattleTagetToDirAndDist(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |
| `Radius` | float | in |  |
| `TargetDir` | vec3 | in |  |
| `TargetDist` | float | in |  |
| `MinDistFromTarget` | float | in |  |
| `CurrentTargetPos` | vec3 | in |  |
| `Success` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryLynelThroughPos

Query. `game.query.LynelThroughPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentTargetPos` | vec3 | in |  |
| `ThroughDist` | float | in |  |
| `NextTargetPos` | vec3 | out |  |
