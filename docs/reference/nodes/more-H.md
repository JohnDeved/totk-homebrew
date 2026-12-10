<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-H

65 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteHarnessCouplerConnection

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PivotLeft` | vec3 | in |  |
| `PivotRight` | vec3 | in |  |

### ExecuteHiddenKorokAppearTimeLimitGoal

Execute. `game.execute.HiddenKorokAppearTimeLimitGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BallInitScale` | float | in |  |
| `BallFarFromCenter` | float | in |  |
| `BallDiffusionRate` | float | in |  |
| `BallDiffusionFinishRate` | float | in |  |
| `CountBalls` | ptr | in |  |

### ExecuteHiddenKorokCalcTimeLimitGoalMtx

Execute. `game.execute.HiddenKorokCalcTimeLimitGoalMtx(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalUpOffset` | vec3 | in |  |
| `BallShrinkageRate` | float | in |  |
| `AppearSmokeScale` | float | in |  |
| `GoalScale` | float | in |  |
| `IsSuccess` | bool | in | `0` |
| `CameraEntity` | ptr | in |  |
| `CountBalls` | ptr | in |  |
| `AppearHandle` | ptr | in |  |

### ExecuteHiddenKorokCountdownTimeLimitGoal

Execute. `game.execute.HiddenKorokCountdownTimeLimitGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Count` | float | in |  |
| `RevisionCountLimit` | float | in |  |
| `BallInitScale` | float | in |  |
| `BallMinScale` | float | in |  |
| `CountBalls` | ptr | in |  |

### ExecuteHiddenKorokGoal

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GoalUpOffset` | vec3 | in |  |
| `GoalCenterPos` | vec3 | in |  |
| `StartPos` | vec3 | in |  |
| `DisrtaceStartToGoal` | float | in |  |
| `RevisionCountLimit` | float | in |  |
| `TraceSpeed` | float | in |  |
| `PlayerPos` | vec3 | in |  |
| `CameraEntity` | ptr | in |  |
| `RequestStartCountDown` | bool | in | `0` |
| `Clear` | bool | in | `0` |
| `StartCountDown` | bool | out |  |
| `AppearGoal` | bool | out |  |

### ExecuteHiddenKorokHaveTimeLimitCountBall

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CountBalls` | ptr | out |  |

### ExecuteHiddenKorokMoveOnRail

Execute. `game.execute.HiddenKorokMoveOnRail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StepRate` | float | in |  |
| `SpeedPerSec` | float | in |  |
| `CurrentPos` | vec3 | in |  |
| `FirstRailPint` | int | in | `0` |
| `TargetPos` | vec3 | out |  |
| `PassRailPoint` | bool | out |  |
| `WaitRailPoint` | bool | out |  |
| `PassFinalRailPoint` | bool | out |  |

### ExecuteHiddenKorokResetTimeLimitGoal

Execute. `game.execute.HiddenKorokResetTimeLimitGoal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BallInitScale` | float | in |  |
| `BallMinScale` | float | in |  |
| `BallExpansionRate` | float | in |  |
| `BallExpansionFinishRate` | float | in |  |
| `CountBalls` | ptr | in |  |

### ExecuteHitUnsummonSageArea

Execute. `game.execute.HitUnsummonSageArea(params?, owner?)`.

### ExecuteHorablinCalcCreepMoveNodeAndMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MoveTargetPos` | vec3 | in |  |
| `TargetPos` | vec3 | out |  |
| `TargetNormal` | vec3 | out |  |

### ExecuteHorablinCorrectPosition

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CorrectFrame` | float | fixed |  |

### ExecuteHorablinCreepMoveActionSeqFormChangeProcess

Execute. `game.execute.HorablinCreepMoveActionSeqFormChangeProcess(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `DesiredMoveType` | int | in |  |

### ExecuteHorablinCreepingMove

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDebugDraw` | bool | fixed |  |
| `DebugDrawFrame` | int | fixed |  |
| `TargetPos` | vec3 | in |  |
| `TargetYUp` | vec3 | in |  |
| `MoveSpeed` | float | in |  |
| `RunRotateSpeed` | float | in |  |

### ExecuteHorablinRayCastToGroundAndCacheResult

Execute. refused: it has member objects its constructor makes.

### ExecuteHorablinRotateCreepToHanging

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |
| `Vector` | vec3 | in |  |
| `TargetPos` | vec3 | in |  |
| `TargetDirY` | vec3 | in |  |
| `IsHold` | bool | in | `0` |
| `CurrentFrame` | float | in |  |
| `EndFrame` | float | in |  |

### ExecuteHorablinRotateHangingToCreep

Execute; reads its owner (an actor: `"player"`). refused: it reads its AI instance's own fields or links listeners into its owner.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mat33F` | ptr | in |  |

### ExecuteHorablinSetTargetBBCreepMoveActionSeqCommon

Execute. `game.execute.HorablinSetTargetBBCreepMoveActionSeqCommon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | string | fixed |  |
| `TargetAttackPos` | string | fixed |  |
| `TargetDist` | string | fixed |  |
| `TargetDistXZ` | string | fixed |  |
| `TargetSlot` | [TargetSlots](../enums.md#targetslots) | in | `Main` |

### ExecuteHorablinTurnAlongGround

Execute. `game.execute.HorablinTurnAlongGround(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetDir` | vec3 | in |  |
| `TurnSpeed` | float | in |  |

### HasDoActionClient

Query. `game.query.HasDoActionClient(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionType` | int | fixed |  |
| `HasClient` | bool | out |  |

### OneShotHiddenKorokFadeTimeLimitCountBall

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokFadeTimeLimitCountBall(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CountBalls` | ptr | in |  |

### OneShotHiddenKorokGimmickRequestGoawaySign

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokGimmickRequestGoawaySign(params?, owner?)`.

### OneShotHiddenKorokGimmickRequestRegisterSeeker

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokGimmickRequestRegisterSeeker(params?, owner?)`.

### OneShotHiddenKorokGimmickRequestShowSign

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokGimmickRequestShowSign(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShowSignByHomePos` | bool | in | `0` |

### OneShotHiddenKorokGimmickRequestVolatilityShowSign

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokGimmickRequestVolatilityShowSign(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Count` | float | in |  |

### OneShotHiddenKorokPrepareResetTimeLimitGoalOnFinishRest

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokPrepareResetTimeLimitGoalOnFinishRest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BallMinScale` | float | in |  |
| `CountBalls` | ptr | in |  |

### OneShotHiddenKorokSetTimeLimitGoalState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokSetTimeLimitGoalState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in | `GoalState` |
| `GoalState` | int | in |  |

### OneShotHiddenKorokSetTimeLimitTraceState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HiddenKorokSetTimeLimitTraceState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `KeyName` | string | in | `TraceBallState` |
| `TraceState` | int | in |  |

### OneShotHideObstructFocusRougeDead

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HideObstructFocusRougeDead(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Radius` | float | in |  |
| `Alpha` | float | in |  |

### OneShotHideShopMenuTotalNum

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HideShopMenuTotalNum(params?, owner?)`.

### OneShotHorablinChangeMoveType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinChangeMoveType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorablinMovingType` | int | in |  |

### OneShotHorablinInitAtCreate

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinInitAtCreate(params?, owner?)`.

### OneShotHorablinRequestAssigneCreepMovePath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinRequestAssigneCreepMovePath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `SearchDist` | float | in |  |

### OneShotHorablinRequestChangeImmediatelyCreateCreepMovePath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinRequestChangeImmediatelyCreateCreepMovePath(params?, owner?)`.

### OneShotHorablinRequestCreateCreepMovePath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinRequestCreateCreepMovePath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetUpperCeiling` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `RelayPos` | vec3 | in |  |
| `AvoidPosOffsetDist` | float | in |  |

### OneShotHorablinRequestExtendCreepMovePath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinRequestExtendCreepMovePath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTargetUpperCeiling` | bool | fixed |  |
| `IsExtendStartSelfPos` | bool | fixed |  |
| `TargetPos` | vec3 | in |  |
| `RelayPos` | vec3 | in |  |
| `AvoidPosOffsetDist` | float | in |  |

### OneShotHorablinRequestWithdrawCreepMovePath

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HorablinRequestWithdrawCreepMovePath(params?, owner?)`.

### OneshotHandIKSetExternalTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HandIKSetExternalTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in | `0` |
| `TargetPos` | vec3 | in |  |
| `TargetNormal` | vec3 | in |  |

### OneshotHelmetSetExOffset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.HelmetSetExOffset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotOffset` | vec3 | in |  |
| `TransOffset` | vec3 | in |  |

### QueryHackActorNameByLevelSensor

Query. `game.query.HackActorNameByLevelSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponName` | string | in |  |
| `AttachmentName` | string | in |  |
| `HackedWeaponName` | string | out |  |
| `HackedAttachmentName` | string | out |  |
| `WeaponExEffectType` | int | out |  |
| `WeaponExEffectValue` | int | out |  |

### QueryHackShopGoods

Query. `game.query.HackShopGoods(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `WeaponExEffectType` | int | out |  |
| `WeaponExEffectValue` | int | out |  |

### QueryHasAnyParasailPattern

Query. `game.query.HasAnyParasailPattern(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasAny` | bool | out |  |

### QueryHasAnyParasailPatternTargetPicture

Query. `game.query.HasAnyParasailPatternTargetPicture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasAny` | bool | out |  |

### QueryHasAnyParasailSubstituteCloth

Query. `game.query.HasAnyParasailSubstituteCloth(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasAny` | bool | out |  |

### QueryHasChallengeTargetPhotograph

Query. `game.query.HasChallengeTargetPhotograph(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `IgnoreShowedTarget` | bool | in | `0` |
| `HasPhotograph` | bool | out |  |

### QueryHasCombatRangeNPC

Query. `game.query.HasCombatRangeNPC(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasCombatRange` | bool | out |  |

### QueryHasEnoughMaterialsForDye

Query. `game.query.HasEnoughMaterialsForDye(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DyeColor` | [DyeColor](../enums.md#dyecolor) | in | `None` |
| `AnyColor` | bool | in | `0` |
| `Bool` | bool | out |  |

### QueryHasPerceptionReceiverComponent

Query. `game.query.HasPerceptionReceiverComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasPerceptionReceiver` | bool | out |  |

### QueryHasPictureWithFigureInfo

Query. `game.query.HasPictureWithFigureInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHasShootableComponent

Query. `game.query.HasShootableComponent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasShootable` | bool | out |  |

### QueryHasTargetPhotograph

Query. `game.query.HasTargetPhotograph(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `HasPhotograph` | bool | out |  |

### QueryHaveASCommand

Query. `game.query.HaveASCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ASCommond` | string | in |  |
| `IsExist` | bool | out |  |

### QueryHaveOpenedActionGuide

Query. `game.query.HaveOpenedActionGuide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionGuideType` | int | in |  |
| `IsOpened` | bool | out |  |

### QueryHavePlayedEvent

Query. `game.query.HavePlayedEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `Bool` | bool | out |  |

### QueryHaveSharedBB

Query. `game.query.HaveSharedBB(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsHave` | bool | out |  |

### QueryHaveTalked

Query. `game.query.HaveTalked(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHiddenKorokGimmickIsFindSign

Query. `game.query.HiddenKorokGimmickIsFindSign(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFind` | bool | out |  |

### QueryHorablinCalcBackStepTargetPos

Query. `game.query.HorablinCalcBackStepTargetPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Lookpos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryHorablinCalcGroundPosByShapeCast

Query. `game.query.HorablinCalcGroundPosByShapeCast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `TargetDirY` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `Position` | vec3 | out |  |
| `Normal` | vec3 | out |  |

### QueryHorablinCalcJumpTargetPosWithNoNavMeshBattle

Query. `game.query.HorablinCalcJumpTargetPosWithNoNavMeshBattle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredTargetPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `TargetPos` | vec3 | out |  |

### QueryHorablinIsAssignedMovePath

Query. `game.query.HorablinIsAssignedMovePath(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorablinIsAssignedPathFailure

Query. `game.query.HorablinIsAssignedPathFailure(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorablinMgrCalcSafeJumpOffPos

Query. `game.query.HorablinMgrCalcSafeJumpOffPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DesiredPos` | vec3 | in |  |
| `CheckDist` | float | in |  |
| `StartPosOffsetY` | float | in |  |
| `UseLineOfSight` | bool | in | `0` |
| `LOSTargetPos` | vec3 | in |  |
| `IsValid` | bool | out |  |
| `JumpOffPos` | vec3 | out |  |

### QueryHorablinMgrIsAssignedPathInRange

Query. `game.query.HorablinMgrIsAssignedPathInRange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetPos` | vec3 | in |  |
| `Range` | float | in |  |
| `MinApproachDistXZ` | float | in |  |
| `Rate` | float | in |  |
| `Bool` | bool | out |  |

### QueryHorablinMgrIsPathCreating

Query. `game.query.HorablinMgrIsPathCreating(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryHorablinPhysicsRayCastJumpableCeiling

Query. `game.query.HorablinPhysicsRayCastJumpableCeiling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartPos` | vec3 | in |  |
| `DesiredTargetPos` | vec3 | in |  |
| `CheckHeight` | float | in |  |
| `JumpableCeilingAngle` | float | in |  |
| `IsFoundCeilingJumpablePos` | bool | out |  |
| `CeilingJumpablePos` | vec3 | out |  |
| `JumpablePosNormal` | vec3 | out |  |
