<!-- Made by tools/gen/reference.py from data/game (events.txt): make docs. Not edited by hand. -->

# Events

The game's named events (7263, `RSDB/EventSetting`): talks, cutscenes, system demos. Each plays an
entry point of an event flowchart; [what the flowcharts' actors do](../event-actions/README.md) has their
actions. A script starts one with `game.event.request(name)` (`game.seq.oneshot.RequestEvent`): it takes
control of the game, and one that waits for the player (a message) waits till they go on.
`game.event.playing()` and `game.event.played(name)` ask about them ([what a mod can do](../../game.md)).

Resident (always loaded): `BreakawayWarpFromSageElectric`, `BreakawayWarpFromSageFire`, `BreakawayWarpFromSageSoul`, `BreakawayWarpFromSageWater`, `BreakawayWarpFromSageWind`, `DefaultBootEvent`, `DmF_SY_Camp`, `DmF_SY_Cooking`, `DmF_SY_FallDown`, `DmF_SY_FallDownReturn`, `DmF_SY_GameOver`, `DmF_SY_Get`, `DmF_SY_HideCharaDiscovery`, `DmF_SY_PadEnd`, `DmF_SY_PadEndAndWarp`, `DmF_SY_PadStart`, `DmF_SY_ScopeEnd`, `DmF_SY_ScopeStart`, `DmF_SY_SleepBed`, `DmF_SY_SmallDungeon2Go`, `DmF_SY_SmallDungeon4Return`, `DmF_SY_Treasurebox`, `DmF_SY_TreasureboxFull`, `DmF_SY_WarpIn`, `DmF_SY_WorldReset`, `DmF_SY_WorldResetForMemoryShortage`, `Dm_GA_0028`, `Dm_GA_0030`, `Dm_GA_0032`, `Dm_SY_0009`, `OpenActionGuideScreenArrowAttachment`, `OpenActionGuideScreenBow`, `OpenActionGuideScreenMaterialShortCut`, `OpenActionGuideScreenShield`, `OpenActionGuideScreenThrowMaterial`, `OpenActionGuideScreenWeapon`, `PlayerCeilingClipper`, `PlayerCeilingClipperFromUnderground`.

| Kind | Events |
| --- | --- |
| [NPCTalk](NPCTalk.md) | 2426 |
| [NPCNear](NPCNear.md) | 1913 |
| [NPCTalkNearObstacleHideEvent](NPCTalkNearObstacleHideEvent.md) | 708 |
| [other](other.md) | 598 |
| [FlowchartEvent](FlowchartEvent.md) | 264 |
| [FlowchartWithIgnoreDissentPlay](FlowchartWithIgnoreDissentPlay.md) | 255 |
| [NearObstacleHideWithIgnoreDissentPlayEvent](NearObstacleHideWithIgnoreDissentPlayEvent.md) | 216 |
| [NPCGatherNear](NPCGatherNear.md) | 185 |
| [NPCGatherTalk](NPCGatherTalk.md) | 183 |
| [NearObstacleHideEvent](NearObstacleHideEvent.md) | 149 |
| [ObstacleHideEvent](ObstacleHideEvent.md) | 93 |
| [NpcBuyPlacementShop](NpcBuyPlacementShop.md) | 79 |
| [ObstacleHideWithIgnoreDissentPlayEvent](ObstacleHideWithIgnoreDissentPlayEvent.md) | 71 |
| [AllHideEvent](AllHideEvent.md) | 66 |
| [SubEvent](SubEvent.md) | 57 |
