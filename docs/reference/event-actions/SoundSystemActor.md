<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: SoundSystemActor

## SoundSystemActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventSoundChangeListenerPreset` | 110 | `FadeTime:float` `ListenerPresetName:string` |
| action | `EventSoundReleaseDucking` | 103 | `DuckingName:string` `DuckingName2:string` `DuckingName3:string` `IsClearRefCount:bool` `IsImmediately:bool` |
| action | `EventSoundRequestDucking` | 326 | `CommandLife:int` `DuckingName:string` `DuckingName2:string` `DuckingName3:string` |
| action | `EventSoundStartSound` | 160 | `IsIgnoreDucking:bool` `SLinkKey:string` |
| action | `EventSoundWaitForEventSoundFinished` | 8 | `IsWaitEnd:bool` |
| action | `EventStartBgm` | 11 | `BGMName:string` `IsWaitEnd:bool` `TimeoutFrame:int` |
| action | `EventStartSound` | 55 | `IsWaitEnd:bool` `SLinkKey:string` `TimeoutFrame:int` |
| action | `EventTriggerCancelForbidEmitIfOutsideView` | 21 |  |
| action | `EventTriggerForbidEmitIfOutsideView` | 21 | `IsIgnoreLODResult:bool` |
| action | `EventTriggerPrepareCueToOpeningNext` | 1 | `FadeTime:float` `SampleOffset:int` `StopDelay:float` |
| action | `EventTriggerRequestReplaceEventSkipDucking` | 4 |  |
| action | `EventTriggerResetReverbParamSnapshot` | 1 |  |
| action | `EventTriggerSetNpcVoiceFarMode` | 32 |  |
| action | `EventTriggerSetReverbParamSnapshot` | 1 | `SnapshotFilename:string` |
| action | `EventTriggerSoundBeginBgmEndReverb` | 1 | `EffectParamName:string` |
| action | `EventTriggerSoundBeginForbidDialogDucking` | 19 | `CommandLife:int` |
| action | `EventTriggerSoundControlBGM` | 165 | `ControlType:int` |
| action | `EventTriggerSoundControlBGMwithInput` | 20 | `BgmName:string` `ControlType2:int` |
| action | `EventTriggerSoundDisableReflectEffectSetting` | 2 |  |
| action | `EventTriggerSoundEnableReflectEffectSetting` | 2 |  |
| action | `EventTriggerSoundEndForbidDialogDucking` | 2 |  |
| action | `EventTriggerSoundForceUpdateOcclusion` | 1 |  |
| action | `EventTriggerSoundIgnoreSceneChangeError` | 1 |  |
| action | `EventTriggerSoundReadRiddle` | 58 | `IsWaitEnd:bool` |
| action | `EventTriggerSoundRequestWaitSetupNextEvent` | 10 |  |
| action | `EventTriggerSoundSceneBGMDisable` | 1 |  |
| action | `EventTriggerSoundSceneBGMEnable` | 1 |  |
| action | `EventTriggerSoundStopBGM` | 87 | `BGMName:string` `IsUseSuspendFade:bool` |
| action | `EventTriggerSoundStopOnMuteGroup` | 1 |  |
| action | `EventTriggerSoundStopPreDieBossSound` | 11 | `CtrlType:int` |
| action | `EventTriggerSoundStopSound` | 47 | `FadeFrame:int` `GroupName:string` `SLinkKey:string` |
| action | `EventTriggerStartBgmSimple` | 125 | `BGMName:string` `CommandLife:int` `IsReleaseDucking:bool` |
| action | `EventTriggerStartInGameBgm` | 66 | `IsControlSpotBgm:bool` `IsFadeIn:bool` `WithPlayableEvent:bool` |
| action | `EventTriggerStartSpotBgm` | 6 | `SpotBgmControlType:int` |
| action | `EventTriggerStopInGameBgm` | 237 | `CommandLife:int` `FadeType:int` `IsForceFadeTime:bool` `IsImmediateOnAutoOff:bool` `WithPlayableEvent:bool` |
| action | `EventWait` | 51 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryIsInGameBgmSuspend` | 2 |  |
