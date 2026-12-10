<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_AncientAssistant003

## Npc_AncientAssistant003

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 2 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventBuyFromHouseShop` | 3 | `IsWaitEnd:bool` |
| action | `EventCalcShopTradeNumAndPrice_All` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseHouseShopUI` | 8 | `IsWaitEnd:bool` |
| action | `EventNPCTurnToTarget` | 15 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventSetShopMessageDialogNumberChoice` | 1 | `IsWaitEnd:bool` `MaxSelectBtnIndex:int` |
| action | `EventTalk` | 103 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerCalcTakeOutAllNumForHouseShopUI` | 1 |  |
| action | `EventTriggerCalcTakeOutChoiceNumForHouseShopUI` | 1 |  |
| action | `EventTriggerChangeEmotion` | 1 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerOpenHouseShopMenuScreen` | 2 |  |
| action | `EventTriggerOpenHouseShopMenuScreenForTakeOut` | 1 |  |
| action | `EventTriggerParticipateEvent` | 2 |  |
| action | `EventTriggerRefreshHouseShopUI` | 1 |  |
| action | `EventWaitHouseShopUIInput` | 2 | `IsWaitEnd:bool` |
| query | `EventQueryIsHouseShopUIInput` | 2 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 2 |  |
| query | `EventQueryIsShopSoldOut` | 4 | `ExcludeItemNotForSale:bool` |
| query | `EventQueryIsShopUIOnDecideAmount` | 1 |  |
| query | `EventQueryIsShopUIOnDecideGoods` | 1 |  |
