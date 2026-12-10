<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Open

45 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteOpenAutoBuilderScreenForDemo

Execute. `game.execute.OpenAutoBuilderScreenForDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetContent` | string | in |  |

### ExecuteOpenBossLifeGaugeForTransformDemo

Execute. `game.execute.OpenBossLifeGaugeForTransformDemo(params?, owner?)`.

### ExecuteOpenDyeUI

Execute. `game.execute.OpenDyeUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenType` | string | in |  |

### ExecuteOpenFinishUI

Execute. `game.execute.OpenFinishUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNewRecords` | bool | in | `0` |

### ExecuteOpenGetUI

Execute. `game.execute.OpenGetUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TargetName` | string | in |  |
| `TargetAttachmentName` | string | in |  |
| `IsSuccess` | bool | in | `1` |
| `IsOpenablePouch` | bool | in | `1` |
| `EffectType` | int | in |  |
| `EffectValue` | int | in | `-1` |

### ExecuteOpenGetUIForArmorUpgrade

Execute. `game.execute.OpenGetUIForArmorUpgrade(params?, owner?)`.

### ExecuteOpenGetUIForCooking

Execute. `game.execute.OpenGetUIForCooking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Number` | int | in | `0` |

### ExecuteOpenHorseCustomizeUI

Execute. `game.execute.OpenHorseCustomizeUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in |  |

### ExecuteOpenNumDisplay

Execute. `game.execute.OpenNumDisplay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IconPattern` | string | in |  |
| `CurrentNum` | int | in | `0` |
| `IsAutoClose` | bool | in | `0` |

### ExecuteOpenScreen

Execute. `game.execute.OpenScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### ExecuteOpenTreasureFullShortcutUI

Execute. `game.execute.OpenTreasureFullShortcutUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotOpenActionGuideScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenActionGuideScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionGuideType` | int | in |  |

### OneShotOpenActionGuideWithPictScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenActionGuideWithPictScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActionGuideCompanionOrderType` | int | in |  |

### OneShotOpenAdventureMemoryListOfChallengeLog

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenAdventureMemoryListOfChallengeLog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenType` | int | in |  |
| `OpenCondition` | int | in |  |

### OneShotOpenAlbumSelectUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenAlbumSelectUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | int | in |  |

### OneShotOpenAlbumSelectUIForChallengeTarget

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenAlbumSelectUIForChallengeTarget(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |
| `StepName` | string | in |  |
| `WithFigureTarget` | bool | in | `0` |

### OneShotOpenAppMenuOverlay

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenAppMenuOverlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |

### OneShotOpenAppOpenWindow

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenAppOpenWindow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pattern` | int | in |  |

### OneShotOpenChallengeLastUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenChallengeLastUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChallengeName` | string | in |  |

### OneShotOpenCloseShopGuide

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenCloseShopGuide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `is_open` | bool | in | `0` |

### OneShotOpenCompanionLifePartsScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenCompanionLifePartsScreen(params?, owner?)`.

### OneShotOpenCompanionMessageUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenCompanionMessageUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageID` | string | in |  |
| `SageType` | [SageType](../enums.md#sagetype) | in | `None` |

### OneShotOpenDoCommand

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenDoCommand(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DoActionType` | int | in |  |

### OneShotOpenExStaminaGauge

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenExStaminaGauge(params?, owner?)`.

### OneShotOpenGameTitleLogo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenGameTitleLogo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenOrder` | int | in |  |
| `IntervalFrame` | float | in |  |

### OneShotOpenGuideForOwnedHorseList

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenGuideForOwnedHorseList(params?, owner?)`.

### OneShotOpenHouseShopMenuScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenHouseShopMenuScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTakeOut` | bool | in | `0` |

### OneShotOpenInstantTips

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenInstantTips(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `InstantTipsType` | int | in |  |

### OneShotOpenInstantTipsWithPict

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenInstantTipsWithPict(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | in |  |

### OneShotOpenInstantTipsWithPictForAdventureMemory

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenInstantTipsWithPictForAdventureMemory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenCondition` | int | in |  |

### OneShotOpenMessageDialog

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenMessageDialog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessageID` | string | in |  |
| `IsEndDialogOptionAuto` | bool | in | `0` |
| `EndDialogOption` | int | in |  |
| `NotPlayLipSyncAnim` | bool | in | `0` |

### OneShotOpenPictureBookForBuyDirection

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenPictureBookForBuyDirection(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpenOverlay` | bool | in | `0` |
| `IsOpenPictureBook` | bool | in | `0` |
| `IsOpenBG` | bool | in | `0` |

### OneShotOpenPictureBookForGetDirection

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenPictureBookForGetDirection(params?, owner?)`.

### OneShotOpenPlacementShopInfoByName

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenPlacementShopInfoByName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |

### OneShotOpenPouchForExpandDemo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenPouchForExpandDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### OneShotOpenReadyGoScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenReadyGoScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasCountIn` | bool | in | `1` |

### OneShotOpenScopeUIForFirstUse

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenScopeUIForFirstUse(params?, owner?)`.

### OneShotOpenScreen

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsDirect` | bool | in | `0` |

### OneShotOpenShopMenuUIForSelectFailureCook

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenShopMenuUIForSelectFailureCook(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAllFailureCook` | bool | in | `0` |
| `ActorName` | string | in |  |

### OneShotOpenShopMenuUIForSelectPlantableCrop

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenShopMenuUIForSelectPlantableCrop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataName` | string | in |  |

### OneShotOpenStaffRoll

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenStaffRoll(params?, owner?)`.

### OneShotOpenSystemWindow

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenSystemWindow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |

### OneShotOpenTelescopeUI

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenTelescopeUI(params?, owner?)`.

### OneShotOpenTreasureFullSimpleInfo

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenTreasureFullSimpleInfo(params?, owner?)`.

### OneshotOpenNumDisplay

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.OpenNumDisplay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IconPattern` | string | in |  |
| `CurrentNum` | int | in | `0` |
