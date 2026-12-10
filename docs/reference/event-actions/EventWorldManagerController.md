<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: EventWorldManagerController

## EventWorldManagerController

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventTriggerFixLostFog` | 2 |  |
| action | `EventTriggerResetLostFog` | 1 |  |
| action | `EventTriggerSetDiffuseAttenuate` | 20 | `MultiplyValue:float` |
| action | `EventTrigger_OverwriteWeatherForecast` | 2 | `Duration:int` `WeatherType:int` |
| action | `EventTrigger_RequestImmTrans` | 2 |  |
| action | `EventTrigger_SetTime` | 45 | `TimeHour:int` `TimeMin:int` |
| action | `EventTrigger_StartBloodyMoonEventWorldMgr` | 1 |  |
| action | `EventTrigger_UsePlayerPos` | 2 |  |
| action | `Event_ResetClimateForFlowchart` | 3 |  |
| action | `Event_ResetDisableGrassForFlowchart` | 4 | `IsWaitEnd:bool` |
| action | `Event_ResetDisableLayerChangingForFlowchart` | 2 |  |
| action | `Event_ResetDisableLensFlareForFlowchart` | 1 | `IsWaitEnd:bool` |
| action | `Event_ResetEnvPaletteForFlowchart` | 3 | `IsWaitEnd:bool` |
| action | `Event_ResetFogDensityForFlowchart` | 1 |  |
| action | `Event_ResetRelativeWindForFlowchart` | 2 | `IsWaitEnd:bool` |
| action | `Event_ResetWeatherForFlowchart` | 2 | `IsImmTrans:bool` |
| action | `Event_ResetWindForFlowchart` | 13 | `IsImmTrans:bool` `IsWaitEnd:bool` |
| action | `Event_SetClimateForFlowchart` | 3 | `ClimateType:int` |
| action | `Event_SetCloudShadowPos` | 1 | `CloudShadowPosX:float` `CloudShadowPosY:float` `IsWaitEnd:bool` |
| action | `Event_SetCloudShape` | 1 | `IsWaitEnd:bool` `PosX:float` `PosY:float` `ShapeSeed:int` |
| action | `Event_SetDisableGrassForFlowchart` | 4 | `IsDisableNarrowFovExtend:bool` `IsDraw:bool` `IsWaitEnd:bool` |
| action | `Event_SetDisableLayerChangingForFlowchart` | 2 |  |
| action | `Event_SetDisableLensFlareForFlowchart` | 1 | `IsWaitEnd:bool` |
| action | `Event_SetEnvPaletteForFlowchart` | 4 | `ChangeSpeed:int` `EnvPaletteName:string` `EnvTimeTableName:string` `IsWaitEnd:bool` |
| action | `Event_SetFogDensityForFlowchart` | 1 | `Far:float` `FogDensity:float` `IsMul:bool` `Near:float` |
| action | `Event_SetRelativeWindForFlowchart` | 1 | `IsWaitEnd:bool` `WindScale:float` |
| action | `Event_SetWeatherForFlowchart` | 8 | `IsImmTrans:bool` `WeatherType:int` |
| action | `Event_SetWindForFlowchart` | 12 | `Azimuth:float` `Elevation:float` `IsImmTrans:bool` `IsWaitEnd:bool` `Speed:float` |
| query | `EventQueryCheckDuringBloodyMoon` | 3 |  |
| query | `EventQueryCheckTime` | 109 | `CompareOparator:int` `Hour:int` `Minute:int` |
| query | `EventQueryIsAfterBloodyMoonDay` | 1 |  |
| query | `EventQueryIsBloodyMoonDay` | 4 |  |
| query | `EventQueryIsCurrentTimeInSpecifiedTimeRange` | 4 | `EndTme:int` `StartTime:int` |
| query | `EventQueryTimeDivision` | 644 |  |
| query | `EventQueryWeather` | 1005 | `IsCheckRainRate:bool` |
| query | `EventQueryWorldGetLunarAge` | 2 |  |
| query | `EventQuery_IsBloodyMoonDay` | 14 |  |
