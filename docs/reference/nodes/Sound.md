<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Sound

49 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteSoundEnvIndoorDistanceOverwrite

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IndoorDistOnMinusZ` | float | in |  |
| `IndoorDistOnPlusZ` | float | in |  |
| `IndoorDistHoldDistanceMinusZ` | float | in |  |
| `IndoorDistHoldDistancePlusZ` | float | in |  |

### ExecuteSoundGanondrofBattleArea

Execute. refused: it has member objects its constructor makes.

### ExecuteSoundHoldDucking

Execute. `game.execute.SoundHoldDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |

### ExecuteSoundNpcGoron033

Execute. `game.execute.SoundNpcGoron033(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAtBaseCamp` | bool | in | `0` |

### ExecuteSoundPortal

Execute. `game.execute.SoundPortal(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpened` | bool | in | `0` |

### ExecuteSoundWaitForEventSoundFinishded

Execute. refused: it has member objects its constructor makes.

### OneShotSoundBeginBgmEndReverb

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundBeginBgmEndReverb(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EffectParamName` | string | in |  |

### OneShotSoundBeginForbidDialogDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundBeginForbidDialogDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CommandLife` | int | in |  |

### OneShotSoundBgmIgnoreDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundBgmIgnoreDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |

### OneShotSoundChangeBgmDetachOnFade

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundChangeBgmDetachOnFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `IsEnabled` | bool | in | `0` |

### OneShotSoundChangeForbidEmitIfOutsideView

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundChangeForbidEmitIfOutsideView(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |
| `IsGeneral` | bool | in | `0` |
| `IsIgnoreLODResult` | bool | in | `0` |

### OneShotSoundChangeIgnoreDuckingVolume

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundChangeIgnoreDuckingVolume(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |

### OneShotSoundChangeListenerPreset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundChangeListenerPreset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ListenerPresetName` | string | in |  |
| `FadeTime` | float | in |  |

### OneShotSoundControlCurrentBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundControlCurrentBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestNextCutState` | bool | in | `0` |
| `IsRequestMain` | bool | in | `0` |
| `IsRequestOutro` | bool | in | `0` |

### OneShotSoundEndForbidDialogDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundEndForbidDialogDucking(params?, owner?)`.

### OneShotSoundForceUpdateOcclusion

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundForceUpdateOcclusion(params?, owner?)`.

### OneShotSoundIgnoreSceneChangeError

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundIgnoreSceneChangeError(params?, owner?)`.

### OneShotSoundOverrideFootstepParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundOverrideFootstepParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Speed` | float | in |  |
| `SoundMaterial` | string | in |  |
| `Key` | string | in |  |

### OneShotSoundPauseActorSound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundPauseActorSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseFlag` | bool | in | `0` |
| `FadeTime` | float | in |  |

### OneShotSoundReleaseDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundReleaseDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |
| `DuckingName2` | string | in |  |
| `DuckingName3` | string | in |  |
| `IsImmediately` | bool | in | `0` |
| `IsClearRefCount` | bool | in | `0` |

### OneShotSoundReleaseDuckingDirectReset

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundReleaseDuckingDirectReset(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |
| `TargetGroupName` | string | in |  |

### OneShotSoundRequestBattleBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundRequestBattleBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsStart` | bool | in | `1` |

### OneShotSoundRequestBgmEntryNode

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundRequestBgmEntryNode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `EntryNodeName` | string | in |  |

### OneShotSoundRequestDucking

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundRequestDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |
| `DuckingName2` | string | in |  |
| `DuckingName3` | string | in |  |
| `CommandLife` | int | in |  |

### OneShotSoundRequestWaitSetupNextEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundRequestWaitSetupNextEvent(params?, owner?)`.

### OneShotSoundResetBattleBgmInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundResetBattleBgmInfo(params?, owner?)`.

### OneShotSoundResetBgmSystem

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundResetBgmSystem(params?, owner?)`.

### OneShotSoundSetBgmGlobalPropertyFloat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBgmGlobalPropertyFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmPropertyName` | string | in |  |
| `F32` | float | in |  |

### OneShotSoundSetBgmGlobalPropertyInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBgmGlobalPropertyInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmPropertyName` | string | in |  |
| `S32` | int | in | `0` |

### OneShotSoundSetBgmLocalPropertyFloat

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBgmLocalPropertyFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `BgmPropertyName` | string | in |  |
| `F32` | float | in |  |

### OneShotSoundSetBgmLocalPropertyInt

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBgmLocalPropertyInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `BgmPropertyName` | string | in |  |
| `S32` | int | in | `0` |

### OneShotSoundSetBgmLocalPropertyString

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBgmLocalPropertyString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BgmName` | string | in |  |
| `BgmPropertyName` | string | in |  |
| `String` | string | in | `0` |

### OneShotSoundSetBossGaugeEnemyName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetBossGaugeEnemyName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in | `0` |

### OneShotSoundSetEnableEquipmentNoise

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetEnableEquipmentNoise(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |

### OneShotSoundSetReflectEffectSetting

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetReflectEffectSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |

### OneShotSoundSetReverbParamSnapshot

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundSetReverbParamSnapshot(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnabled` | bool | in | `0` |
| `SnapshotFilename` | string | in |  |

### OneShotSoundStartCameraAnimKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartCameraAnimKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneName` | string | in |  |

### OneShotSoundStartDungeonBGM

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartDungeonBGM(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### OneShotSoundStartInGameBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartInGameBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `fadeTime` | float | in |  |
| `WithPlayableEvent` | bool | in | `0` |

### OneShotSoundStartMsgKey

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartMsgKey(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageId` | string | in |  |
| `IsEnter` | bool | in | `0` |

### OneShotSoundStartSound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SLinkKey` | string | in |  |
| `IsIgnoreDucking` | bool | in | `0` |

### OneShotSoundStartSpotBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartSpotBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControlType` | int | in |  |

### OneShotSoundStartUISound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStartUISound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `SLinkKey` | string | in |  |

### OneShotSoundStopInGameBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStopInGameBgm(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `fadeTime` | float | in |  |
| `WithPlayeableEvent` | bool | in | `0` |
| `CommandLife` | int | in |  |
| `IsImmediateOnAutoOff` | bool | in | `0` |
| `IsForceFadeTime` | bool | in | `0` |

### OneShotSoundStopPreDieBossSound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStopPreDieBossSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CtrlType` | int | in |  |

### OneShotSoundStopSound

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundStopSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SLinkKey` | string | in |  |
| `GroupName` | string | in |  |
| `FadeFrame` | int | in | `-1` |

### OneShotSoundUpdateSpotBgm

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.SoundUpdateSpotBgm(params?, owner?)`.

### QuerySoundIsInGameBgmSuspend

Query. `game.query.SoundIsInGameBgmSuspend(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsInGameBgmSuspend` | bool | out |  |

### QuerySoundIsPlayableEventBGMPlaying

Query. `game.query.SoundIsPlayableEventBGMPlaying(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPlayableEvnetBGMPlaying` | bool | out |  |
