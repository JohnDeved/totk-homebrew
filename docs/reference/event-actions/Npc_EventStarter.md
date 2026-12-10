<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_EventStarter

## Npc_EventStarter

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToAnchor` | 13 | `ASName:string` `ActionType:int` `AnchorType:int` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` `WaitCancelPathFinding:bool` |
| action | `EventAIScheduleMoveToPos` | 5 | `ASName:string` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `IsAlignPos:bool` `IsTurnToRot:bool` `IsWaitEnd:bool` `Pos:float[]` `Rot:float` |
| action | `EventAIScheduleWarpToAnchor` | 14 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventBuyFromShop` | 6 | `IsWaitEnd:bool` |
| action | `EventBuyFromShopFor3DShop` | 8 | `IsWaitEnd:bool` |
| action | `EventBuyFromShopForPictureBookPhoto` | 2 | `IsWaitEnd:bool` |
| action | `EventCalcShopScrapTarget` | 1 | `IsWaitEnd:bool` |
| action | `EventCalcShopTradeNumAndPrice_All` | 31 | `IsWaitEnd:bool` |
| action | `EventCalcShopTradeNumAndPrice_NumberChoice` | 14 | `IsWaitEnd:bool` |
| action | `EventCloseDyeShopUI` | 4 | `IsWaitEnd:bool` |
| action | `EventCloseParasailPatternSelectUI` | 2 | `IsWaitEnd:bool` |
| action | `EventClosePlacementShopUI` | 6 | `IsWaitEnd:bool` |
| action | `EventCloseShopMenuUIForHorseCustomize` | 4 | `IsWaitEnd:bool` |
| action | `EventCloseShopMenuUIForMinusRupeeExchange` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseShopMenuUIForSelectFailureCook` | 2 | `IsWaitEnd:bool` |
| action | `EventCloseShopUI` | 6 | `IsWaitEnd:bool` |
| action | `EventCraftSignboardAddSupport` | 1 | `IsWaitEnd:bool` |
| action | `EventCraftSignboardEndCheckStanding` | 2 | `IsWaitEnd:bool` |
| action | `EventCraftSignboardSetGameDataClear` | 1 | `IsWaitEnd:bool` |
| action | `EventCraftSignboardSetPhysicsDynamic` | 1 |  |
| action | `EventCraftSignboardSetPhysicsStatic` | 3 |  |
| action | `EventCraftSignboardStartCheckStanding` | 2 | `IsWaitEnd:bool` |
| action | `EventCraftSignboardWhenClear` | 1 |  |
| action | `EventDecidePlantableCrop` | 1 | `IsWaitEnd:bool` |
| action | `EventDisableRecentTalkFlag` | 122 | `IsWaitEnd:bool` |
| action | `EventFollowToTargetActor` | 1 | `ActorName:string` `InstanceName:argument` `IsWaitEnd:bool` `PositionOffset:float[]` `Posture:int` `XZDegOffset:float` |
| action | `EventGoOffstageForUser` | 3 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventHouseShopDecreaseNumProductInStock` | 3 | `DecreaseNum:int` `HouseUnitType:argument` `IsWaitEnd:bool` |
| action | `EventInitFor3DShop` | 8 | `IsWaitEnd:bool` |
| action | `EventInitFor3DShopExchange` | 2 | `ExchangeActorName:string` `ExchangeActorNum:int` `IsWaitEnd:bool` |
| action | `EventNPCChangePostureWithAS` | 4 | `IsWaitEnd:bool` `Posture:int` |
| action | `EventNPCTurnToObjectGreeting` | 58 | `GreetType:int` `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToObjectNow` | 1 | `IsWaitEnd:bool` `TurnType:int` |
| action | `EventNPCTurnToTarget` | 583 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventOpenDyeShopSelectArmorUI` | 2 | `IsWaitEnd:bool` |
| action | `EventOpenDyeShopSelectColorUI` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenDyeShopSelectMaterialUI` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenParasailPatternSelectUI` | 2 | `IsFocusToUnownedPattern:bool` `IsShowGuide:bool` `IsWaitEnd:bool` |
| action | `EventOpenShopBuyUI` | 2 | `IsWaitEnd:bool` |
| action | `EventOpenShopMenuUIForHorseCustomize` | 3 | `IsWaitEnd:bool` `Type:int` |
| action | `EventOpenShopMenuUIForSelectFailureCook` | 2 | `ActorName:string` `IsAllFailureCook:bool` `IsWaitEnd:bool` |
| action | `EventOpenShopMenuUIForSelectPlantableCrop` | 1 | `GameDataName:string` |
| action | `EventOpenShopScrapUI` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenShopSellUI` | 8 | `IsWaitEnd:bool` |
| action | `EventPlayAS` | 82 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventRemoveSelectFailureCook` | 1 | `IsWaitEnd:bool` |
| action | `EventRequestAndWaitPathQuery` | 1 | `AnchorType:int` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventScrapTarget` | 1 | `IsWaitEnd:bool` |
| action | `EventSellToShop` | 4 | `IsWaitEnd:bool` |
| action | `EventSetCraftSignboardReward` | 3 | `IsWaitEnd:bool` `RewardNumber:int` |
| action | `EventSetShopMessageDialogNumberChoice` | 9 | `IsWaitEnd:bool` `MaxSelectBtnIndex:int` |
| action | `EventTakeSelectOwnedHorse` | 3 | `IsAutoIgnition:bool` `IsUseHarness:argument` `IsWaitEnd:bool` |
| action | `EventTalk` | 11427 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTalkWithInstanceNameLabel` | 13 | `IsWaitEnd:bool` `MstxtName:string` |
| action | `EventTriggerAIScheduleSetForceCancelEventContinueArrivalAS` | 62 | `Value:bool` |
| action | `EventTriggerAIScheduleSetIsRequestSetPostTalkTimer` | 8 |  |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 25 |  |
| action | `EventTriggerBalloonMessage` | 2148 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 37 |  |
| action | `EventTriggerCalcShopTradeItemPaymentMaterialTotalNum` | 12 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 8 | `EquipState:int` |
| action | `EventTriggerChangeChoiceNumMsgFor3DShop` | 12 |  |
| action | `EventTriggerChangeEmotion` | 55 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerChangeParasailPatternAsSelectResult` | 1 |  |
| action | `EventTriggerCloseHouseBuildingUI` | 2 |  |
| action | `EventTriggerEmitXLink` | 21 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerErasePauseMask` | 2 |  |
| action | `EventTriggerForceSetRecentTalkFlag` | 13 | `value:bool` |
| action | `EventTriggerHideShopMenuTotalNum` | 9 |  |
| action | `EventTriggerLookAtObject` | 170 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerNPCChangePosture` | 13 | `IsPlayCurrentAS:bool` `IsWaitEnd:bool` `Posture:int` |
| action | `EventTriggerOpenHouseBuildingUI` | 1 |  |
| action | `EventTriggerParticipateEvent` | 13 |  |
| action | `EventTriggerPushPauseMask` | 3 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRecallSubstituteClothInPouch` | 2 |  |
| action | `EventTriggerRequestLookAtTheFront` | 13 |  |
| action | `EventTriggerResetDyeDecidedColor` | 2 |  |
| action | `EventTriggerResetPauseControllerCameraForUI` | 1 |  |
| action | `EventTriggerResetSelectFailureCook` | 2 |  |
| action | `EventTriggerSetAttentionForbidSaleFor3DShop` | 10 |  |
| action | `EventTriggerSetHaveTalked` | 121 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 81 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetSoldGoodsFor3DShop` | 4 |  |
| action | `EventTriggerSetVolatileGeneralPurposeFlag` | 85 | `Value:bool` |
| action | `EventTriggerShowShopInfoFor3DShop` | 9 |  |
| action | `EventTriggerSoundDisableSpMode` | 1 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerSoundEnableSpMode` | 1 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerTalk` | 5 | `EndDialogOption:int` `IsEndDialogOptionAuto:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` |
| action | `EventTriggerXLinkFadeByKey` | 5 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventUnequipWeapon` | 28 | `IsWaitEnd:bool` |
| action | `EventWait` | 79 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWaitDyeShopUIInput` | 2 | `IsWaitEnd:bool` |
| action | `EventWaitParasailPatternSelectInput` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitShopUIInput` | 18 | `IsWaitEnd:bool` |
| action | `EventWarpOwnedHorse` | 1 | `InstanceName:string` |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 3 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 7 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryAIScheduleCheckActorAction` | 109 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryAIScheduleCheckActorAction14` | 483 |  |
| query | `EventQueryAIScheduleCheckActorAction14_2` | 39 |  |
| query | `EventQueryAIScheduleGetChaseState` | 7 |  |
| query | `EventQueryAIScheduleIsArriveTransformFixed` | 21 |  |
| query | `EventQueryAIScheduleIsArrivedAtRainAnchor` | 16 |  |
| query | `EventQueryAIScheduleIsMovingFromRainAnchorToDefaultAnchor` | 5 |  |
| query | `EventQueryAIScheduleIsWokeUp` | 6 | `Type:int` |
| query | `EventQueryAvoidDuplicationRandomChoice2` | 6 |  |
| query | `EventQueryAvoidDuplicationRandomChoice3` | 5 |  |
| query | `EventQueryCheckPlacedItemNumber` | 17 |  |
| query | `EventQueryCheckPouchVacancyForBuying` | 21 |  |
| query | `EventQueryCheckTerrorLevel` | 107 |  |
| query | `EventQueryCraftSignboardSwitchOnTalk` | 2 |  |
| query | `EventQueryDragonExistInSky` | 1 |  |
| query | `EventQueryExistsNearestWoodStorage` | 1 |  |
| query | `EventQueryFollowingObjectTroubleKind` | 1 |  |
| query | `EventQueryGetTemperature` | 2 |  |
| query | `EventQueryHasAnyParasailSubstituteClothInPouch` | 1 |  |
| query | `EventQueryHasControllerSet` | 33 |  |
| query | `EventQueryHaveTalked` | 258 |  |
| query | `EventQueryHorseCustomizeResult` | 3 |  |
| query | `EventQueryIsBattle` | 81 |  |
| query | `EventQueryIsDown` | 76 |  |
| query | `EventQueryIsDyeShopSelectColorUIInput` | 1 |  |
| query | `EventQueryIsDyeShopSelectMaterialUIInput` | 1 |  |
| query | `EventQueryIsFollowToTargetActor` | 17 | `ActorName:string` `InstanceName:string` |
| query | `EventQueryIsIndoor` | 81 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 1662 |  |
| query | `EventQueryIsPathQuerySuccess` | 1 |  |
| query | `EventQueryIsShopSoldOut` | 26 | `ExcludeItemNotForSale:bool` |
| query | `EventQueryIsShopSoldOutFor3DShop` | 72 | `IsCheckRebuyItemInPouch:bool` |
| query | `EventQueryIsShopUIInput` | 15 |  |
| query | `EventQueryIsShopUIOnDecideAmount` | 33 |  |
| query | `EventQueryIsShopUIOnDecideGoods` | 8 |  |
| query | `EventQueryIsTravelerWait` | 119 |  |
| query | `EventQueryNeedEquipWeapon` | 28 |  |
| query | `EventQueryNewsPaperIsSameAffiliationStableHostelType` | 21 | `AffiliationStableHostelType:int` `GDName:string` `UseLastArticleIndex:bool` |
| query | `EventQueryOrderedBranch` | 20 | `EnableSaveResultGameData:bool` `IsChoiceRandom:bool` `Key:string` `SaveResultGameDataName:string` `SaveResultGameDataName2:string` |
| query | `EventQueryOwningObjectPlayerInterference` | 43 | `IsCheckBrokenInterferedOnly:bool` |
| query | `EventQueryParasailPatternSelectResult` | 1 |  |
| query | `EventQueryPouchCategoryFor3DShop` | 1 |  |
| query | `EventQueryResultOfNPCRescue` | 1 |  |
| query | `EventQuerySelectedFailureCook` | 2 |  |
| query | `EventQueryTalkMainChallengeComplate` | 1 |  |
| query | `EventQueryTravelerCheckStateOfShelterFromRain` | 107 |  |
| query | `EventQueryTravelerDirection` | 113 |  |
| query | `EventQueryTravelerMovingBetweenCheckPoint` | 469 | `BackCheckPointName:string` `ForwardCheckPointName:string` |
| query | `EventQueryTravelerPrevCheckPoint` | 255 | `CheckPointName:string` |
| query | `EventQueryVolatileGeneralPurposeFlagOn` | 80 |  |
