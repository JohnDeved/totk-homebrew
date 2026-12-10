<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: ChallengeSystemActor

## ChallengeSystemActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDisapperRitoPlazaSnow` | 1 | `IsWaitEnd:bool` |
| action | `EventDisapperRitoVillageSnow` | 1 | `IsWaitEnd:bool` |
| action | `EventDoNothing` | 2 | `IsWaitEnd:bool` |
| action | `EventExecuteProgressChallengeStep` | 922 | `ChallengeName:string` `IsIgnoreChallengeProgressUI:bool` `IsIgnoreCompletedChallenge:bool` `IsWaitEnd:bool` `StepName:string` |
| action | `EventExecuteRollbackChallengeStep` | 59 | `ChallengeName:string` `ChallengeStep:string` `IsIgnoreChallengeProgressUI:bool` `IsIgnoreCompletedChallenge:bool` `IsWaitEnd:bool` |
| action | `EventRequestBreakawaySubstanceSage` | 1 |  |
| action | `EventRequestSageBreakAway` | 2 | `SageType:int` |
| action | `EventSageOfSoulLightPreActorChange` | 1 | `IsWaitEnd:bool` |
| action | `EventShowFinish` | 44 | `IsNewRecords:bool` `IsWaitEnd:bool` |
| action | `EventSwitchVisiblePlacementHyruleCastle` | 6 | `IsWaitEnd:bool` `Switch:bool` |
| action | `EventTriggerDisapperAbnormalWeather` | 1 |  |
| action | `EventTriggerEnableShowFloatRecordUpdate` | 2 | `FloatBestScore:string` `IsFinishedFirstTake:string` |
| action | `EventTriggerEnableShowRecordUpdate` | 8 | `IntBestScore:string` `IsFinishedFirstTake:string` |
| action | `EventTriggerMiniGameCalcElapsedTime` | 3 | `ElapsedTimerMilliSecond:string` `ElapsedTimerMinute:string` `ElapsedTimerSecond:string` `ElapsedTimerValue:string` `LimitTimerValue:string` |
| action | `EventTriggerMiniGameFloatBestScoreSetting` | 4 | `FloatBestScore:string` |
| action | `EventTriggerMiniGameIntBestScoreSetting` | 11 | `IntBestScore:string` |
| action | `EventTriggerMiniGameTimerSetting` | 28 | `IsCountDown:bool` `TimerLimit:int` |
| action | `EventTriggerMiniGameTimerStart` | 42 |  |
| action | `EventTriggerMiniGameTimerStop` | 85 |  |
| action | `EventTriggerProgressChallengeStep` | 267 | `ChallengeName:string` `IsIgnoreChallengeProgressUI:bool` `IsIgnoreCompletedChallenge:bool` `StepName:string` |
| action | `EventTriggerResetMiniGameScore` | 15 |  |
| action | `EventTriggerRollbackChallengeStep` | 24 | `ChallengeName:string` `ChallengeStep:string` `IsIgnoreChallengeProgressUI:bool` `IsIgnoreCompletedChallenge:bool` |
| action | `EventTriggerSelectChallenge` | 24 | `ChallengeName:string` `IsRestoreWhenEventEnd:bool` |
| action | `EventTriggerSetIsShowSheikahCameraTarget` | 16 | `ChallengeName:string` `StepName:string` `TargetActorName:string` |
| action | `EventTriggerShortenCreateRadiusExceptMiasmaSwarm` | 12 | `IsEnable:bool` |
| action | `EventTriggerShowChallengeProgressUI` | 3 | `ChallengeName:string` `ChallengeStep:string` |
| action | `EventTriggerShowMiniGameScoreNum` | 15 | `MiniGameScoreIconType:int` |
| action | `EventTriggerShowReadyGo` | 2 | `HasCountIn:bool` |
| action | `EventTriggerShowTimerUI` | 26 | `MeasureType:int` |
| action | `EventTriggerUnshowMiniGameScoreNum` | 26 |  |
| action | `EventTriggerUnshowTimerUI` | 55 |  |
| action | `EventWait` | 5 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryHasChallengeTargetPhotograph` | 72 | `ChallengeName:string` `IgnoreShowedTarget:bool` `StepName:string` |
| query | `EventQueryHasTargetPhotograph` | 65 | `TargetActorName:string` |
| query | `EventQueryInputSageType` | 4 | `SageType:argument` |
| query | `EventQueryIsSageInCamera` | 1 | `SageType:argument` |
| query | `EventQueryIsShowSheikahCameraTarget` | 44 | `ChallengeName:string` `StepName:string` `TargetActorName:string` |
| query | `EventQueryMasterSwordChallengeResultState` | 2 |  |
| query | `EventQueryMiniGameTimeOver` | 22 |  |
| query | `EventQuerySpecialChallengeResultState` | 3 | `GameDataName:string` |
| query | `EventQueryZeldaCatchChallengeResultState` | 1 |  |
