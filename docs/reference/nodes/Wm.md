<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Wm

49 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteWmMoon

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableMoon` | bool | out |  |
| `MoonPos` | vec3 | out |  |
| `LunarAgeFrame` | float | out |  |
| `MoonScale` | float | out |  |
| `BlooodyMoonFrame` | float | out |  |

### ExecuteWmRequestImmTrans

Execute. `game.execute.WmRequestImmTrans(params?, owner?)`.

### ExecuteWmRequestMagicWeather

Execute. `game.execute.WmRequestMagicWeather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MagicWeatherType` | int | in |  |
| `IsReserveOnly` | bool | in | `0` |
| `IsSuccess` | bool | out |  |

### ExecuteWmResetDisableLensFlare

Execute. `game.execute.WmResetDisableLensFlare(params?, owner?)`.

### ExecuteWmResetEnvPaletteForFlowchart

Execute. `game.execute.WmResetEnvPaletteForFlowchart(params?, owner?)`.

### ExecuteWmResetRelativeWindForFlowchart

Execute. `game.execute.WmResetRelativeWindForFlowchart(params?, owner?)`.

### ExecuteWmResetWindForFlowchart

Execute. `game.execute.WmResetWindForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsImmTrans` | bool | in | `0` |

### ExecuteWmSetBloodyMoonTransitionForTimeline

Execute. `game.execute.WmSetBloodyMoonTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromBloodyMoonRate` | float | in |  |
| `ToBloodyMoonRate` | float | in |  |
| `TransitionFrame` | float | in |  |

### ExecuteWmSetClimateForTimeline

Execute. `game.execute.WmSetClimateForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClimateType` | int | in |  |

### ExecuteWmSetCloudAlphaTransitionForTimeline

Execute. `game.execute.WmSetCloudAlphaTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromAlpha` | float | in |  |
| `ToAlpha` | float | in |  |
| `TransitionFrame` | float | in |  |
| `IsMulAlpha` | bool | in | `1` |
| `SpecifiedLayerNo` | int | in | `-1` |

### ExecuteWmSetCloudShadowOffForTimeline

Execute. `game.execute.WmSetCloudShadowOffForTimeline(params?, owner?)`.

### ExecuteWmSetCloudShadowPos

Execute. `game.execute.WmSetCloudShadowPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CloudShadowPosX` | float | in |  |
| `CloudShadowPosY` | float | in |  |

### ExecuteWmSetCloudShape

Execute. `game.execute.WmSetCloudShape(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ShapeSeed` | int | in | `32767` |
| `PosX` | float | in |  |
| `PosY` | float | in |  |

### ExecuteWmSetDemoPaletteForTimeline

Execute. `game.execute.WmSetDemoPaletteForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DemoPaletteName` | string | in |  |

### ExecuteWmSetDemoPaletteTransitionForTimeline

Execute. `game.execute.WmSetDemoPaletteTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PrevDemoPaletteName` | string | in |  |
| `CurrDemoPaletteName` | string | in |  |
| `RateFrame` | float | in |  |
| `RateStart` | float | in |  |
| `RateEnd` | float | in |  |

### ExecuteWmSetDepthShadowTransitionForTimeline

Execute. `game.execute.WmSetDepthShadowTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FromLightDarknessRate` | float | in |  |
| `ToLightDarknessRate` | float | in |  |
| `TransitionFrame` | float | in |  |

### ExecuteWmSetDisableLensFlare

Execute. `game.execute.WmSetDisableLensFlare(params?, owner?)`.

### ExecuteWmSetEnvPalette

Execute. `game.execute.WmSetEnvPalette(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnvPaletteName` | string | in |  |

### ExecuteWmSetEnvPaletteForFlowchart

Execute. `game.execute.WmSetEnvPaletteForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnvPaletteName` | string | in |  |
| `EnvTimeTableName` | string | in |  |
| `ChangeSpeed` | [EnvPaletteChangeSpeed](../enums.md#envpalettechangespeed) | in | `Normal` |

### ExecuteWmSetEnvPaletteForTimeline

Execute. `game.execute.WmSetEnvPaletteForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EnvPaletteName` | string | in |  |
| `EnvTimeTableName` | string | in |  |
| `ChangeSpeed` | [EnvPaletteChangeSpeed](../enums.md#envpalettechangespeed) | in | `Immediate` |

### ExecuteWmSetEnvPaletteTransitionForTimeline

Execute. `game.execute.WmSetEnvPaletteTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PrevEnvPaletteName` | string | in |  |
| `CurrEnvPaletteName` | string | in |  |
| `RateFrame` | float | in |  |
| `RateStart` | float | in |  |
| `RateEnd` | float | in |  |

### ExecuteWmSetLunarAgeForTimeline

Execute. `game.execute.WmSetLunarAgeForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LunarAge` | int | in |  |

### ExecuteWmSetRelativeWindForFlowchart

Execute. `game.execute.WmSetRelativeWindForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WindScale` | float | in |  |

### ExecuteWmSetSkyPaletteForTimeline

Execute. `game.execute.WmSetSkyPaletteForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SkyPaletteType` | int | in |  |

### ExecuteWmSetSkyRenderingParamForTimeline

Execute. `game.execute.WmSetSkyRenderingParamForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOverwriteMieSymmetrical` | bool | in | `0` |
| `MieSymmetrical` | float | in |  |
| `IsOverwriteMieAmplifier` | bool | in | `0` |
| `MieAmplifier` | float | in |  |

### ExecuteWmSetSunMoonModelInvisibleForTimeline

Execute. `game.execute.WmSetSunMoonModelInvisibleForTimeline(params?, owner?)`.

### ExecuteWmSetTime

Execute. `game.execute.WmSetTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TimeHour` | int | in | `0` |
| `TimeMin` | int | in | `0` |

### ExecuteWmSetTimeTransitionForTimeline

Execute. `game.execute.WmSetTimeTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFromNow` | bool | in | `0` |
| `FromHour` | int | in | `0` |
| `FromMin` | int | in | `0` |
| `IsToNow` | bool | in | `0` |
| `ToHour` | int | in | `0` |
| `ToMin` | int | in | `0` |
| `DurationDay` | int | in | `0` |
| `TransitionFrame` | float | in |  |
| `IsTimeReverse` | bool | in | `0` |

### ExecuteWmSetWeatherTransitionForTimeline

Execute. `game.execute.WmSetWeatherTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeatherPrevType` | int | in |  |
| `WeatherType` | int | in |  |
| `WeatherRateFrame` | float | in |  |
| `WeatherRateStart` | float | in |  |
| `WeatherRateEnd` | float | in |  |

### ExecuteWmSetWindForFlowchart

Execute. `game.execute.WmSetWindForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `Speed` | float | in |  |
| `IsImmTrans` | bool | in | `0` |

### ExecuteWmSetWindForTimeline

Execute. `game.execute.WmSetWindForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `Speed` | float | in |  |
| `IsImmTrans` | bool | in | `0` |

### ExecuteWmSetWindTransitionForTimeline

Execute. `game.execute.WmSetWindTransitionForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Azimuth` | float | in |  |
| `Elevation` | float | in |  |
| `SpeedStart` | float | in |  |
| `SpeedEnd` | float | in |  |
| `TransitionFrame` | float | in |  |

### ExecuteWmSetWorldBaseParamForTimeline

Execute. `game.execute.WmSetWorldBaseParamForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTime` | bool | in | `0` |
| `TimeHour` | int | in | `0` |
| `TimeMin` | int | in | `0` |
| `IsWeather` | bool | in | `0` |
| `Weather` | int | in |  |

### ExecuteWmSetWorldShadowForTimeline

Execute. `game.execute.WmSetWorldShadowForTimeline(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Density` | float | in |  |

### ExecuteWmSun

Execute. `game.execute.WmSun(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CamPos` | vec3 | in |  |
| `ModifiedCamPos` | vec3 | out |  |

### OneShotWmFixLostFog

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmFixLostFog(params?, owner?)`.

### OneShotWmOverwriteWeatherForecast

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmOverwriteWeatherForecast(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeatherType` | int | in |  |
| `Duration` | int | in |  |

### OneShotWmResetClimateForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmResetClimateForFlowchart(params?, owner?)`.

### OneShotWmResetDisableLayerChangingForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmResetDisableLayerChangingForFlowchart(params?, owner?)`.

### OneShotWmResetFogDensityForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmResetFogDensityForFlowchart(params?, owner?)`.

### OneShotWmResetLostFog

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmResetLostFog(params?, owner?)`.

### OneShotWmResetWeatherForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmResetWeatherForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsImmTrans` | bool | in | `0` |

### OneShotWmSetClimateForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmSetClimateForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClimateType` | int | in |  |

### OneShotWmSetDisableLayerChangingForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmSetDisableLayerChangingForFlowchart(params?, owner?)`.

### OneShotWmSetFogDensityForFlowchart

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmSetFogDensityForFlowchart(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FogDensity` | float | in |  |
| `IsMul` | bool | in | `1` |
| `Near` | float | in |  |
| `Far` | float | in |  |

### OneShotWmSetUsePlayerPosForEvent

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.WmSetUsePlayerPosForEvent(params?, owner?)`.

### OneShotWmSetWeatherForFlowchart

OneShot; reads its owner (an actor: `"player"`). refused: it crashes the game run by itself (checked live).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeatherType` | int | in |  |
| `IsImmTrans` | bool | in | `0` |

### QueryWmIsBloodyMoonDay

Query. `game.query.WmIsBloodyMoonDay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryWmIsValidMagicWeather

Query. `game.query.WmIsValidMagicWeather(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MagicWeatherType` | int | in |  |
| `Bool` | bool | out |  |
