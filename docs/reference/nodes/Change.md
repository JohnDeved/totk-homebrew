<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Change

39 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteChangeCharaconLayer

Execute; reads its owner (an actor: `"player"`). `game.execute.ChangeCharaconLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Layer` | [LayerEntity](../enums.md#layerentity) | in |  |

### ExecuteChangeCharaconLayerHitMaskEntity

Execute; reads its owner (an actor: `"player"`). refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerHitMask` | [LayerHitMaskEntity](../enums.md#layerhitmaskentity) | in | `HitAll` |

### ExecuteChangeCircuitCheckPointAS

Execute. refused: it has member objects its constructor makes.

### ExecuteChangeCircuitCheckPointRot

Execute. `game.execute.ChangeCircuitCheckPointRot(params?, owner?)`.

### ExecuteChangeLayerGoronBossEntity

Execute. `game.execute.ChangeLayerGoronBossEntity(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRemove` | bool | in | `0` |

### ExecuteChangeMapLayerForMapOpenDemo

Execute. `game.execute.ChangeMapLayerForMapOpenDemo(params?, owner?)`.

### ExecuteChangeMassOnRiding

Execute. `game.execute.ChangeMassOnRiding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mass` | float | in |  |

### ExecuteChangeOwnedHorseListHorseSelect

Execute. `game.execute.ChangeOwnedHorseListHorseSelect(params?, owner?)`.

### ExecuteChangeOwnedHorseListStatusSelect

Execute. `game.execute.ChangeOwnedHorseListStatusSelect(params?, owner?)`.

### ExecuteChangeParasailPattern

Execute. `game.execute.ChangeParasailPattern(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PatternHash` | ptr | in |  |

### ExecuteChangeSageBattleGuardAnim

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PermissionResult` | int | in |  |
| `GuardPer` | int | in | `50` |
| `CheckTimeMin` | int | in | `30` |
| `CheckTimeRand` | int | in | `10` |

### OneShotChangeAlbumModeDetail

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAlbumModeDetail(params?, owner?)`.

### OneShotChangeAlbumModeList

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAlbumModeList(params?, owner?)`.

### OneShotChangeAllSensorLayerMask

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAllSensorLayerMask(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerHitMask` | int | in |  |

### OneShotChangeAppMenuOverlayMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAppMenuOverlayMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSpecialMode` | bool | in | `0` |

### OneShotChangeAttackedPersonSavedFlag

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAttackedPersonSavedFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BBValue` | bool | in | `0` |
| `GameDataValue` | bool | in | `0` |

### OneShotChangeChuchuBoneModifier

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeChuchuBoneModifier(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `0` |
| `ResetMoveBone` | bool | in | `0` |

### OneShotChangeCurrentCurrencyAccordingToShop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeCurrentCurrencyAccordingToShop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeNum` | int | in | `0` |
| `IsMinus` | bool | in | `0` |

### OneShotChangeDrawnSwordStateForPouchPlayer

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeDrawnSwordStateForPouchPlayer(params?, owner?)`.

### OneShotChangeEmotion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeEmotion(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EmotionType` | int | in |  |
| `IsActFaceOnly` | bool | in | `0` |

### OneShotChangeEnableCalcSkipRescue

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeEnableCalcSkipRescue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in | `0` |

### OneShotChangeEnableQuadrupedManeGrabbed

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeEnableQuadrupedManeGrabbed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in | `1` |
| `ManeGrabbedActorName` | string | in |  |

### OneShotChangeEquipmentForPouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeEquipmentForPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |

### OneShotChangeForbidJumpDamageBossRitoWeakPoint

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeForbidJumpDamageBossRitoWeakPoint(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | fixed |  |

### OneShotChangeForceNoHitModeRigidBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeForceNoHitModeRigidBody(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | in | `1` |
| `RigidBody` | ptr | in |  |

### OneShotChangeForceNoHitModeRigidBodyController

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeForceNoHitModeRigidBodyController(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoHit` | bool | in | `1` |
| `RigidBodyControllerName` | string | in |  |

### OneShotChangeForestLoadCenter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeForestLoadCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |

### OneShotChangeMergeTarLodCenter

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeMergeTarLodCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |

### OneShotChangeModelAlphaDrawTiming

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeModelAlphaDrawTiming(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPreEffect` | bool | in | `0` |
| `IsPostEffet` | bool | in | `0` |

### OneShotChangeModelDisplayDistanceTree

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeModelDisplayDistanceTree(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `ModelDisplayDistance` | int | in | `-1` |

### OneShotChangePartialForOpeningZelda

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangePartialForOpeningZelda(params?, owner?)`.

### OneShotChangePouch

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangePouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchType` | int | in |  |

### OneShotChangeScale

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Scale` | float | in |  |

### OneShotChangeSwarmRotateType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeSwarmRotateType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RotateType` | int | in |  |

### OneshotChangeAttackAngle

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeAttackAngle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### OneshotChangeEatAtLayerNoHit

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeEatAtLayerNoHit(params?, owner?)`.

### OneshotChangeForceNoHitMode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeForceNoHitMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsChangeEntity` | bool | fixed |  |
| `IsChangeSensor` | bool | fixed |  |
| `IsNoHit` | bool | in | `1` |
| `IgnoreCharactorCtrl` | bool | in | `0` |
| `IgnoreExternal` | bool | in | `0` |

### OneshotChangeNavmeshCharacterType

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeNavmeshCharacterType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CharactorType` | string | in |  |

### OneshotChangeNoHitEntityRigidBody

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.ChangeNoHitEntityRigidBody(params?, owner?)`.
