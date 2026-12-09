<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Game

35 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteGameBalanceAllowModelOnlyLOD

Execute; reads its owner (an actor: `"player"`). `game.execute.GameBalanceAllowModelOnlyLOD(params?, owner?)`.

### ExecuteGameBalanceSetForbidRangedAttack

Execute. `game.execute.GameBalanceSetForbidRangedAttack(params?, owner?)`.

### ExecuteGameModelCtrlMimicry

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OnLeaveReset` | bool | fixed |  |
| `SearchMatEnterOnly` | bool | fixed |  |
| `Ratio` | float | in |  |

### ExecuteGamePhysicsControllerSetNoHitAutoReset

Execute. `game.execute.GamePhysicsControllerSetNoHitAutoReset(params?, owner?)`.

### OneShotGameBalanceChangeAttackInterval

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceChangeAttackInterval(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `key` | string | in |  |

### OneShotGameBalanceForceStartNewAttackInterval

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceForceStartNewAttackInterval(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | float | in |  |

### OneShotGameBalanceOverwriteGlobalPlayerNoAttackTime

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceOverwriteGlobalPlayerNoAttackTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Time` | int | in | `-1` |

### OneShotGameBalanceReleaseReserveInteraction

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceReleaseReserveInteraction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ID` | ptr | in |  |
| `Type` | int | in |  |

### OneShotGameBalanceReleaseReserveInteractionAll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceReleaseReserveInteractionAll(params?, owner?)`.

### OneShotGameBalanceReleaseReserveInteractionExcept

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceReleaseReserveInteractionExcept(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ID` | ptr | in |  |

### OneShotGameBalanceRequestReserveInteraction

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceRequestReserveInteraction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ID` | ptr | in |  |
| `ReserveInteractionType` | int | in |  |
| `TimerLength` | float | in |  |

### OneShotGameBalanceResetAttackInterval

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceResetAttackInterval(params?, owner?)`.

### OneShotGameBalanceSetForbidAttackPermission

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceSetForbidAttackPermission(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotGameBalanceSetIsIgnoreAttackInterval

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceSetIsIgnoreAttackInterval(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### OneShotGameBalanceSetSwiftAttack

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceSetSwiftAttack(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSwiftAttack` | bool | in | `1` |

### OneShotGameBalanceStartNewAttackInterval

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceStartNewAttackInterval(params?, owner?)`.

### OneShotGameBalanceStartNewAttackIntervalWithoutCheckActive

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameBalanceStartNewAttackIntervalWithoutCheckActive(params?, owner?)`.

### OneShotGameDataChangeDungeonState

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameDataChangeDungeonState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StateStr` | string | in |  |

### OneShotGameDataSetDayTimeStruct

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameDataSetDayTimeStruct(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |

### OneShotGameModelControllerEnableDepthShadowOnly

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameModelControllerEnableDepthShadowOnly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotGameModelControllerSetDeathEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameModelControllerSetDeathEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectValue` | float | in |  |

### OneShotGameModelControllerSetIceEffect

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameModelControllerSetIceEffect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectValue` | float | in |  |

### OneShotGameModelControllerSetVisible

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.GameModelControllerSetVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in | `0` |

### QueryGameBalanceGetAttackAngle

Query. `game.query.GameBalanceGetAttackAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AttackAngle` | float | out |  |

### QueryGameBalanceGetNumberOfTargeters

Query. `game.query.GameBalanceGetNumberOfTargeters(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Number` | int | out |  |

### QueryGameBalanceIsBattleLODMgrMode

Query. `game.query.GameBalanceIsBattleLODMgrMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsBattleLODMgrMode` | bool | out |  |

### QueryGameBalanceIsForceChangeRecommendationTarget

Query. `game.query.GameBalanceIsForceChangeRecommendationTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceChange` | bool | out |  |

### QueryGameBalanceIsMatchPermissionRequestResult

Query. `game.query.GameBalanceIsMatchPermissionRequestResult(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PermissionRequestResultA` | int | in |  |
| `PermissionRequestResultB` | int | in |  |
| `IsMatch` | bool | out |  |

### QueryGameBalanceIsReceivingAvoidJust

Query. `game.query.GameBalanceIsReceivingAvoidJust(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReceivingAvoidJust` | bool | out |  |

### QueryGameDataCalcCheckPointOpenNum

Query. `game.query.GameDataCalcCheckPointOpenNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGameDataCalcDungeonClearNum

Query. `game.query.GameDataCalcDungeonClearNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGameDataCheckElapsedTime

Query. `game.query.GameDataCheckElapsedTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |
| `ElapsedHour` | int | in | `0` |
| `IsOver` | bool | out |  |

### QueryGameDataEnumValueByAffiliationStableHostel

Query. `game.query.GameDataEnumValueByAffiliationStableHostel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | ptr | out |  |

### QueryGameDataGetCheckPointNum

Query. `game.query.GameDataGetCheckPointNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |

### QueryGameDataGetDungeonNum

Query. `game.query.GameDataGetDungeonNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Num` | int | out |  |
