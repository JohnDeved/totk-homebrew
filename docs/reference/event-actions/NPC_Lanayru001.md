<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: NPC_Lanayru001

## NPC_Lanayru001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 6 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventBuyFromShopFor3DShop` | 1 | `IsWaitEnd:bool` |
| action | `EventCalcShopTradeNumAndPrice_All` | 1 | `IsWaitEnd:bool` |
| action | `EventInitFor3DShop` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayAS` | 4 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 63 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 8 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 2 |  |
| action | `EventTriggerChangeChoiceNumMsgFor3DShop` | 1 |  |
| action | `EventTriggerChangeEmotion` | 4 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 1 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 5 |  |
| action | `EventTriggerSetAttentionForbidSaleFor3DShop` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 2 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerShowShopInfoFor3DShop` | 1 |  |
| action | `EventWarpToTargetPosAndRot` | 2 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction14` | 1 |  |
| query | `EventQueryCheckPouchVacancyForBuying` | 1 |  |
| query | `EventQueryHaveTalked` | 4 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 3 |  |
| query | `EventQueryIsShopSoldOutFor3DShop` | 2 | `IsCheckRebuyItemInPouch:bool` |
| query | `EventQueryIsShopUIOnDecideAmount` | 1 |  |
