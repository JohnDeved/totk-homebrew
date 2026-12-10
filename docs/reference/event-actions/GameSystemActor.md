<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: GameSystemActor

## GameSystemActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventChangeAlbumModeDetail` | 28 | `IsWaitEnd:bool` |
| action | `EventChangeAlbumModeList` | 27 | `IsWaitEnd:bool` |
| action | `EventChangeMapLayerForMapOpenDemo` | 1 | `IsWaitEnd:bool` |
| action | `EventChangeModelDisplayDistanceSkyTree` | 1 | `IsWaitEnd:bool` |
| action | `EventChangeOwnedHorseListHorseSelect` | 1 | `IsWaitEnd:bool` |
| action | `EventChangeOwnedHorseListStatusSelect` | 1 | `IsWaitEnd:bool` |
| action | `EventClearActorsAroundAnchor` | 136 | `AnchorActorName:string` `AnchorInstanceName:string` `Height:float` `IsDeleteActor:bool` `IsExcludePlacedAroundAnchor:bool` `IsSweepOut:bool` `IsWaitEnd:bool` `Radius:float` |
| action | `EventCloseActionGuideScreen` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseActionGuideWithPictScreen` | 6 | `IsWaitEnd:bool` |
| action | `EventCloseAlbumSelectPictureUI` | 25 | `IsWaitEnd:bool` `withSound:bool` |
| action | `EventCloseAppOpenWindow` | 3 | `IsWaitEnd:bool` |
| action | `EventCloseCaveMasterMedalDisplay` | 8 | `IsWaitEnd:bool` |
| action | `EventCloseCouponDisplay` | 5 | `IsWaitEnd:bool` |
| action | `EventCloseDemoNicknameUI` | 21 | `IsWaitEnd:bool` |
| action | `EventCloseDoCommand` | 6 | `IsWaitEnd:bool` |
| action | `EventCloseEnergyMaterialDisplay` | 2 | `IsWaitEnd:bool` |
| action | `EventCloseGameOverReturnTitleCheckScreen` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseGetUI` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseHeartGaugeDemo` | 7 | `IsWaitEnd:bool` |
| action | `EventCloseKorokSeedDisplay` | 7 | `IsWaitEnd:bool` |
| action | `EventCloseMessageDialog` | 182 | `IsWaitEnd:bool` |
| action | `EventCloseMinusMenu` | 52 | `IsWaitEnd:bool` |
| action | `EventCloseMinusRupeeDisplay` | 9 | `IsWaitEnd:bool` |
| action | `EventCloseNewAutoBuilderDraft` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseNumDisplayForStatueVenus` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseOwnedHorseList` | 29 | `IsWaitEnd:bool` |
| action | `EventCloseOwnedHorseListForUpgrade` | 6 | `IsWaitEnd:bool` |
| action | `EventClosePlacementShopUI` | 1 | `IsWaitEnd:bool` |
| action | `EventClosePointCardDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventClosePouch` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseRupeeDisplay` | 279 | `IsWaitEnd:bool` |
| action | `EventCloseSpiritOrbDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseStaminaGaugeDemo` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseTelescopeUI` | 1 | `DirectClose:bool` `IsWaitEnd:bool` |
| action | `EventCloseTreasureFullShortcutUI` | 1 | `IsWaitEnd:bool` |
| action | `EventCloseZonaniumDisplay` | 7 | `IsWaitEnd:bool` |
| action | `EventClothRequestExtraWind` | 7 | `ActorName:string` `Azimuth:float` `Elevation:float` `InstanceName:string` `IsWaitEnd:bool` `Speed:float` |
| action | `EventCreateSunazarashiOnAnchor` | 8 | `AnchorActorName:string` `AnchorInstanceName:string` `IsWaitEnd:bool` `WithSled:bool` |
| action | `EventDeleteActorAtClearEnemyDungeon` | 1 | `IsWaitEnd:bool` |
| action | `EventDoNothing` | 6 | `IsWaitEnd:bool` |
| action | `EventEnterGameSafetySection` | 5 | `GameSafetySetting:string` `IsWaitEnd:bool` |
| action | `EventEntrustOutsideOwnedHorse` | 16 | `IsWaitEnd:bool` |
| action | `EventEventCircleWipeFadeIn` | 19 | `IsWaitEnd:bool` |
| action | `EventEventCircleWipeFadeOutFirst` | 21 | `IsWaitEnd:bool` |
| action | `EventEventCircleWipeFadeOutSecond` | 26 | `IsWaitEnd:bool` |
| action | `EventEventFadeIn` | 927 | `Color:int` `IsNoPlayAnime:bool` `IsWaitEnd:bool` `Length:int` |
| action | `EventEventFadeOut` | 1010 | `Color:int` `IsNoPlayAnime:bool` `IsWaitEnd:bool` `Length:int` |
| action | `EventInputHorseName` | 3 | `IsWaitEnd:bool` |
| action | `EventLoadingFadeOut` | 1 | `IsBlackFade:bool` `IsWaitEnd:bool` |
| action | `EventOpenActionGuideScreen` | 1 | `ActionGuideType:argument` `IsWaitEnd:bool` |
| action | `EventOpenActionGuideWithPictScreen` | 6 | `ActionGuideCompanionOrderType:int` `IsWaitEnd:bool` |
| action | `EventOpenAdventureMemoryListScreen` | 3 | `IsWaitEnd:bool` `OpenCondition:argument` `OpenType:int` |
| action | `EventOpenAlbumSelectPictureUIFromAllTarget` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenAlbumSelectPictureUIFromChallengeTarget` | 6 | `ChallengeName:string` `IsWaitEnd:bool` `StepName:string` `WithFigureTarget:bool` |
| action | `EventOpenAlbumSelectPictureUIFromChallengeTargetAndTargetActor` | 5 | `AdditionalTargetActor:string` `ChallengeName:string` `IsWaitEnd:bool` `StepName:string` `WithFigureTarget:bool` |
| action | `EventOpenAlbumSelectPictureUIFromFigureTargetAndTargetActor` | 4 | `AdditionalTargetActor:string` `IsWaitEnd:bool` |
| action | `EventOpenCaveMasterMedalDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenCouponDisplay` | 2 | `IsWaitEnd:bool` |
| action | `EventOpenDeadHorseList` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenDemoNicknameUI` | 21 | `DemoNicknameType:int` `IsWaitEnd:bool` `NameMessageLabel:string` `NicknameMessageLabel:string` |
| action | `EventOpenDoCommand` | 6 | `DoActionType:int` `IsWaitEnd:bool` |
| action | `EventOpenDungeonTitle` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenEnergyMaterialDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenGameOverReturnTitleCheckScreen` | 1 | `BottomButton:string` `IsWaitEnd:bool` `Text:string` `TopButton:string` |
| action | `EventOpenGameOverScreen` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenGetUIByActorName` | 2 | `ActorName:argument` `AttachmentActorName:argument` `EffectType:argument` `EffectValue:argument` `IsEnableOpenPouch:argument` `IsSuccess:argument` `IsWaitEnd:bool` |
| action | `EventOpenGetUIByGameData` | 1 | `GameDataName:argument` `IsSuccess:argument` `IsWaitEnd:bool` |
| action | `EventOpenGetUIForArmorUpgrade` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenGetUIForCooking` | 1 | `IsWaitEnd:bool` `Number:argument` |
| action | `EventOpenInstantTips` | 7 | `InstantTipwType:int` `IsWaitEnd:bool` |
| action | `EventOpenInstantTipsWithPictForAdventureMemory` | 4 | `OpenCondition:argument` |
| action | `EventOpenKorokSeedDisplay` | 7 | `IsWaitEnd:bool` |
| action | `EventOpenLastWildHorseInfo` | 6 | `IsWaitEnd:bool` |
| action | `EventOpenMap` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenMessageDungeon` | 100 | `IsUnder:bool` `IsWaitEnd:bool` `IsWithAncientGlyph:bool` `MessageID:string` |
| action | `EventOpenMinusRupeeDisplay` | 4 | `IsWaitEnd:bool` |
| action | `EventOpenNumDisplayForStatueVenus` | 2 | `IsWaitEnd:bool` |
| action | `EventOpenOwnedHorseList` | 8 | `IsWaitEnd:bool` |
| action | `EventOpenOwnedHorseListForUpgrade` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenPointCardDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenPouchForExpand` | 3 | `Category:int` `IsWaitEnd:bool` |
| action | `EventOpenRupeeDisplay` | 125 | `IsWaitEnd:bool` |
| action | `EventOpenRupeeDisplayForCounterStop` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenSageWillDisplay` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenSmallKeyDisplay` | 3 | `IsWaitEnd:bool` |
| action | `EventOpenSpiritOrbDisplay` | 5 | `IsWaitEnd:bool` |
| action | `EventOpenStaminaGaugeDemo` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenTreasureFullShortcutUI` | 1 | `ActorName:argument` `IsWaitEnd:bool` |
| action | `EventOpenTreasureFullSimpleInfo` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenUpgradedOwnedHorseInfo` | 1 | `IsWaitEnd:bool` |
| action | `EventOpenZonaniumDisplay` | 2 | `IsWaitEnd:bool` |
| action | `EventPlayMaxEnergyExpansionDirecting` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayUIScreen` | 1 | `ClipIndex:int` `IsWaitEnd:bool` `ScreenName:string` |
| action | `EventPrepareOpenGameTitleLogo` | 1 | `IsWaitEnd:bool` |
| action | `EventRegisterLastWildHorse` | 7 | `IsLeaveRegisterHorse:bool` `IsWaitEnd:bool` |
| action | `EventReplacePictureAsAlbumSelect` | 23 | `IsWaitEnd:bool` `Key:string` |
| action | `EventRequestDeleteAllAutoPlacementActor` | 2 | `IsWaitEnd:bool` |
| action | `EventRequestSageSkillCancel` | 2 | `IsWaitEnd:bool` |
| action | `EventRequestSoulSageLightOrb` | 19 | `IsWaitEnd:bool` |
| action | `EventReserveBancChange` | 8 | `BootEventName:string` `FadePattern:int` `IsStartOnEvent:bool` `IsWaitEnd:bool` `NextBanc:string` `NextPosition:float[]` `NextStartPos:string` `NextStartRot:float[]` |
| action | `EventReserveBancChangeExitSmallDungeon` | 8 | `BootEventName:string` `IsWaitEnd:bool` |
| action | `EventReserveBancChangeSafetyPos` | 1 | `IsWaitEnd:bool` |
| action | `EventResetForbidTraverse` | 2 |  |
| action | `EventResetGimmick` | 118 | `IsResetCamera:bool` `IsWaitEnd:bool` `Option:int` |
| action | `EventResetModelDisplayDistanceSkyTree` | 1 | `IsWaitEnd:bool` |
| action | `EventResurrectHorse` | 1 | `IsWaitEnd:bool` |
| action | `EventSaveAndWaitTemporarySave` | 1 | `GameSafetySetting:string` `IsLastBattleRestartPos:bool` `IsWaitEnd:bool` |
| action | `EventSaveTemporarySave` | 1 | `GameSafetySetting:string` `IsWaitEnd:bool` |
| action | `EventSetEnergyGaugeMax` | 2 |  |
| action | `EventSetEventResult` | 4 | `EventResult:string` `IsWaitEnd:bool` |
| action | `EventSetForbidEnergyGaugeMax` | 8 |  |
| action | `EventSetForbidTraverse` | 1 | `IsWaitEnd:bool` |
| action | `EventSetSkyVisible` | 1 | `IsWaitEnd:bool` `SkyPrefabBaseName:string` `SkyPrefabBaseName1:string` |
| action | `EventShowCharaDirectory` | 1 | `IsWaitEnd:bool` |
| action | `EventShowHeartGaugeDemo` | 2 | `IsWaitEnd:bool` |
| action | `EventShowMap` | 29 | `CenterPos:float[]` `InShowIcon:bool` `IsShowChallenge:bool` `IsShowPlayerNavi:bool` `IsWaitEnd:bool` `ZoomLevel:int` |
| action | `EventShowMessageDialogArrowOnly` | 5 | `IsWaitEnd:bool` |
| action | `EventShowNearestTreasureMapTarget` | 1 | `InShowIcon:bool` `IsShowPlayerNavi:bool` `IsWaitEnd:bool` `ZoomLevel:int` |
| action | `EventShowNewAutoBuilderDraft` | 1 | `ActorName:argument` `IsWaitEnd:bool` |
| action | `EventShowPhotograph` | 55 | `Actor:string` `IsWaitEnd:bool` |
| action | `EventShowTreasureMapTarget` | 1 | `ActorName:argument` `InShowIcon:bool` `IsShowPlayerNavi:bool` `IsWaitEnd:bool` `ZoomLevel:int` |
| action | `EventStartPictureBookBuyDirection` | 2 | `IsWaitEnd:bool` |
| action | `EventStartPictureBookGetDirection` | 1 | `IsWaitEnd:bool` |
| action | `EventTalkWithSpeakerName` | 8 | `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsCloseDialog:bool` `IsWaitEnd:bool` `MessageId:string` `SpeakerActor:string` |
| action | `EventTraverseAroundAndWaitCreateActor` | 200 | `IsFastLoad:bool` `IsWaitEnd:bool` |
| action | `EventTriggerAddGameDataIntToRupee` | 5 | `GameDataName:string` `IsSignInverse:bool` |
| action | `EventTriggerAddMaxEnergyGauge` | 1 |  |
| action | `EventTriggerAddMaxLife` | 3 | `ActorName:string` `AddNum:int` `InstanceName:string` |
| action | `EventTriggerBeforehandLoadSkyOcclusionCulling` | 1 | `Enable:bool` |
| action | `EventTriggerCalcPictureBookCompleteRate` | 5 |  |
| action | `EventTriggerCalcPictureBookRegisterdEnemyNum` | 1 |  |
| action | `EventTriggerChangeForestLoadCenter` | 4 | `Position:float[]` |
| action | `EventTriggerChangeMergeTarLodCenter` | 3 | `Position:float[]` |
| action | `EventTriggerClearIsNeedOpenAtRequest` | 1 | `Category:int` |
| action | `EventTriggerClearIsNeedOpenAtRequestFromScale` | 1 |  |
| action | `EventTriggerCloseCompanionLifeGauge` | 27 | `IsDirect:bool` |
| action | `EventTriggerCloseExStaminaGauge` | 5 |  |
| action | `EventTriggerCloseGuideForOwnedHorseList` | 15 |  |
| action | `EventTriggerCloseSimpleInfo` | 6 |  |
| action | `EventTriggerControllerRumble` | 327 | `Length:float` `RumbleCall:string` |
| action | `EventTriggerCookingServe` | 5 | `MaterialActorName1:argument` `MaterialActorName2:argument` `MaterialActorName3:argument` `MaterialActorName4:argument` `MaterialActorName5:argument` |
| action | `EventTriggerCookingServeSpecifyGameData` | 2 | `MaterialActorNameArray:string` |
| action | `EventTriggerDecreaseRupee` | 1 | `Value:int` |
| action | `EventTriggerDeleteSelectNameActor` | 4 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerDestroyPrevMinusMapMask` | 1 |  |
| action | `EventTriggerDisableAreaCulling` | 32 |  |
| action | `EventTriggerDisableAutoSavePausing` | 10 |  |
| action | `EventTriggerDisableEventPhysicsPause` | 2 |  |
| action | `EventTriggerEmphasizeMapIcon` | 17 | `TargetIconName:argument` `TargetIconType:int` |
| action | `EventTriggerEmphasizeNearestTreasureMapTargetIcon` | 1 |  |
| action | `EventTriggerEmphasizeTreasureMapTargetIcon` | 1 | `ActorName:argument` |
| action | `EventTriggerEnableAreaCulling` | 11 | `IsIgnoreLODDisableOfAIPauseForEvent:bool` |
| action | `EventTriggerEnableCaveMarker` | 8 | `AreaID:int` |
| action | `EventTriggerEndNumDisplayAutoFocus` | 3 |  |
| action | `EventTriggerEnergyGaugeMgrStartAbyssZonauGearOff` | 1 |  |
| action | `EventTriggerEnterGameSafetySection` | 9 | `GameSafetySetting:string` |
| action | `EventTriggerEraseActorsAroundAnchor` | 33 | `AnchorActorName:string` `AnchorInstanceName:string` `Height:float` `IsEraseNPC:bool` `IsExcludePlacedAroundAnchor:bool` `Radius:float` |
| action | `EventTriggerExecuteEnergyGaugeExchange` | 1 |  |
| action | `EventTriggerExpandOwnedHorseList` | 4 |  |
| action | `EventTriggerForceCloseLocationIfNecessary` | 3 |  |
| action | `EventTriggerForceCloseUIScreen` | 6 | `ForceCloseScreen:int` |
| action | `EventTriggerForceUpdateSkyOcclusion` | 1 |  |
| action | `EventTriggerHealLifeMaxWithTarget` | 1 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerHideObstructFocusRougeDead` | 3 | `Alpha:float` `Radius:float` |
| action | `EventTriggerIgnoreCaveRateOcclusionCulling` | 4 | `Enable:bool` |
| action | `EventTriggerIncreaseRupee` | 149 | `Value:int` |
| action | `EventTriggerLeaveGameSafetySection` | 17 |  |
| action | `EventTriggerMasterSwordForcedResurrection` | 4 |  |
| action | `EventTriggerMoveAppOpenWindow` | 3 |  |
| action | `EventTriggerNextCookingOverwiteEffectLevel` | 1 | `EffectLevel:int` |
| action | `EventTriggerNextCookingOverwiteEffectTime` | 1 | `EffectTime:int` |
| action | `EventTriggerNextCookingOverwiteLifeRecover` | 2 | `IsBaseOnSelectedFailureCook:bool` `PlusLifeRecover:argument` |
| action | `EventTriggerNextCookingOverwitePrice` | 1 | `SellPrice:int` |
| action | `EventTriggerNoticeActionGuideScreenClosable` | 1 |  |
| action | `EventTriggerNoticeActionGuideWithPictScreenClosable` | 6 |  |
| action | `EventTriggerNoticeGetUIClosable` | 1 |  |
| action | `EventTriggerOneShotRequestInvokeTraverse` | 17 |  |
| action | `EventTriggerOpenAppOpenWindow` | 3 | `Pattern:int` |
| action | `EventTriggerOpenCompanionLifeGauge` | 2 |  |
| action | `EventTriggerOpenExStaminaGauge` | 2 |  |
| action | `EventTriggerOpenGameTitleLogo` | 1 | `IntervalFrame:float` `OpenOrder:int` |
| action | `EventTriggerOpenGuideForOwnedHorseList` | 10 |  |
| action | `EventTriggerOpenLocationUI` | 5 | `LocationName:string` |
| action | `EventTriggerOpenRupeeDisplay` | 1 |  |
| action | `EventTriggerOpenScopeUIForFirstUse` | 1 |  |
| action | `EventTriggerOwnedHorseSoundIgnoreDucking` | 1 |  |
| action | `EventTriggerOwnedHorseSoundIgnoreDuckingOff` | 1 |  |
| action | `EventTriggerPauseMgrRequestPause` | 2 | `PauseType:string` |
| action | `EventTriggerPlayerKeepRideOnGolem` | 25 |  |
| action | `EventTriggerPrepareEnergyGaugeExchange` | 1 |  |
| action | `EventTriggerRelocateTravelerRunningInBackGround` | 14 |  |
| action | `EventTriggerRemoveBreakLifeAllWithTarget` | 1 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerRemoveCurrentOwnedHorse` | 2 | `IsDelete:bool` |
| action | `EventTriggerRemoveOwnedHorse` | 4 |  |
| action | `EventTriggerRequestAutoSave` | 471 |  |
| action | `EventTriggerRequestChangeHorseTack` | 3 | `ActorName:string` `HorseTack:int` |
| action | `EventTriggerRequestDeleteLastRiddenAnimal` | 3 |  |
| action | `EventTriggerRequestRelocateAfterEvent` | 15 | `AnchorActorName:string` `AnchorInstanceName:string` `Height:float` `Radius:float` |
| action | `EventTriggerResetForestLoadCenter` | 4 |  |
| action | `EventTriggerResetMergeTarLodCenter` | 3 |  |
| action | `EventTriggerResetSmallKeyPrevNum` | 1 |  |
| action | `EventTriggerRollOverChallengeUI` | 10 | `IsRollOver:bool` |
| action | `EventTriggerSaveObjectsOfOwnedHorse` | 5 |  |
| action | `EventTriggerSendAttachAnmMessageToPlalyer` | 1 |  |
| action | `EventTriggerSendGetAnmMessageToPlalyer` | 4 |  |
| action | `EventTriggerSetAutoCloseHeartGaugeForProMode` | 2 | `IsAutoClose:bool` |
| action | `EventTriggerSetCtrlGuideIsEnebleInEvent` | 1 | `IsEnable:bool` |
| action | `EventTriggerSetDisplayEnergyGauge` | 5 | `IsDisplayEnergyGauge:bool` `IsDisplayExEnergyGauge:bool` `IsWaitEnd:bool` |
| action | `EventTriggerSetDisplayHeartGauge` | 46 | `IsDisplayAtLT:bool` `IsDisplayHeartGauge:bool` `IsDisplayHeartGaugeExtra:bool` |
| action | `EventTriggerSetDisplayTime` | 71 | `IsDisplay:bool` |
| action | `EventTriggerSetDungeonClear` | 1 |  |
| action | `EventTriggerSetDungeonEnter` | 1 |  |
| action | `EventTriggerSetEnableEnvMapAndSkyOcclusion` | 7 | `ApplyToSkyOcclusion:bool` `Enable:bool` |
| action | `EventTriggerSetEnableMiasmaRenderer` | 2 | `Enable:bool` |
| action | `EventTriggerSetIsOpenLocationInEvent` | 2 | `IsOpenLocation:bool` |
| action | `EventTriggerSetLastRiddenAnimalToHorseOfHorseInnChallenge001` | 3 |  |
| action | `EventTriggerSetMapChallengeFocusMode` | 2 | `IsEnable:bool` |
| action | `EventTriggerSetMessageAdditionalChoice` | 2 | `ChoiceLabel5:int` `ChoiceLabel6:int` |
| action | `EventTriggerSetMessageLogDisableSectionEnd` | 12 |  |
| action | `EventTriggerSetMessageLogDisableSectionStart` | 10 |  |
| action | `EventTriggerSetNumDisplayForcus` | 8 | `Type:int` |
| action | `EventTriggerSetOwnedHorseAS` | 1 | `Event:int` |
| action | `EventTriggerSetShowStaminaGauge` | 47 | `EventName:int` `IsDisplay:bool` `IsDisplayEx:bool` |
| action | `EventTriggerSetTraverseBasePos` | 15 | `BasePos:float[]` `BasePosIndex:int` |
| action | `EventTriggerSetTraverseBasePosByActorPos` | 2 | `Actor:string` `Index:int` `Instance:string` |
| action | `EventTriggerSetVisibleHeartGauge` | 8 | `IsDisplayHeartGauge:bool` |
| action | `EventTriggerSetVisibleStaminaGauge` | 6 | `IsDisplayHeartGauge:bool` |
| action | `EventTriggerSetupBeforeShowMapOpen` | 1 | `No:argument` `OffsetX:argument` `OffsetZ:argument` |
| action | `EventTriggerShowCompanionMessage` | 15 | `Frame:float` `MessageId:string` |
| action | `EventTriggerShowHUD` | 1 |  |
| action | `EventTriggerShowMap` | 6 | `CenterPos:float[]` `InShowIcon:bool` `IsShowChallenge:bool` `IsShowPlayerNavi:bool` `ZoomLevel:int` |
| action | `EventTriggerShowMapOpen` | 1 | `No:argument` |
| action | `EventTriggerStartMaxEnergyExpansionNotice` | 1 |  |
| action | `EventTriggerStartNumDisplayAutoFocusForStatueVenus` | 2 | `HeartLabel:int` `MessageID:string` `SageWillLabel:int` `StaminaLabel:int` |
| action | `EventTriggerUpgradeSelectOwnedHorse` | 1 |  |
| action | `EventUpdatePreActorInstanceVisibilityAll` | 1 |  |
| action | `EventWait` | 2579 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWaitAlbumSelectPictureUIInput` | 13 | `IsWaitEnd:bool` |
| action | `EventWaitCloseGetUI` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitCloseLoadingFade` | 3 | `IsWaitEnd:bool` |
| action | `EventWaitCompleteMessageDialog` | 2 | `IsWaitEnd:bool` |
| action | `EventWaitFinishAdventureMemoryDirection` | 3 | `IsWaitEnd:bool` |
| action | `EventWaitFinishPictureBookBuyDirection` | 3 | `IsWaitEnd:bool` |
| action | `EventWaitForActorPresence` | 88 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventWaitForActorPresenceCondition` | 1 | `ActorName:string` `IsWaitEnd:bool` `PresenceFlagNegate:bool` `PresenceGameDataName:string` |
| action | `EventWaitForActorPresenceNeedNotCalcState` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventWaitForDynamicSagePresence` | 8 | `IsWaitEnd:bool` `SageType:int` |
| action | `EventWaitForKeyInput` | 2 | `IsWaitEnd:bool` `KeyInputValue:int` |
| action | `EventWaitForSageOnGround` | 5 | `IsWaitEnd:bool` `SageType:int` |
| action | `EventWaitForSageSkillFinish` | 1 | `IsWaitEnd:bool` `SageType:int` |
| action | `EventWaitFrameOrInput` | 29 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWaitGameOverButton` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitGameOverReturnTitleCheckButton` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitHeartGaugeStable` | 27 | `IsWaitEnd:bool` |
| action | `EventWaitOwnedHorseListInput` | 9 | `IsWaitEnd:bool` |
| action | `EventWaitResourceStableForTerrainAndCave` | 6 | `IsWaitEnd:bool` |
| action | `EventWaitStableNumDisplay` | 19 | `IsWaitEnd:bool` |
| action | `EventWaitUpdate` | 7 | `IsWaitEnd:bool` `UpdateCount:int` |
| action | `EventWaitUpgradeOwnedHorseSelect` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitUpgradeStatusSelect` | 1 | `IsWaitEnd:bool` |
| action | `EventWaitWhileCreatingOwnedHorse` | 1 | `IsAutoIgnition:bool` `IsWaitEnd:bool` |
| action | `EventWarpFollowersBehindCamera` | 4 | `ActorName:string` `IsWaitEnd:bool` |
| action | `EventWarpSageFollowersFormationPos` | 13 | `Dist:float` `IsWaitEnd:bool` `Space:float` `isOverrideParam:bool` |
| action | `EventWarpSoulFollowersFormationPos` | 16 | `Dist:float` `IsOverrideParam:bool` `IsWaitEnd:bool` `Space:float` |
| action | `EventWarpSoulSageFormation` | 2 | `IsWaitEnd:bool` |
| action | `EventWorldResetByBloodyMoon` | 1 | `IsMemoryShortage:argument` `IsWaitEnd:bool` |
| action | `EventWriteDefeatHonorTargetRestNum` | 6 | `GameData:string` `IsWaitEnd:bool` `TargetDefeatHonor:string` |
| query | `EventQueryAlbumSelectPictureActorName` | 17 | `ActorName:string` |
| query | `EventQueryAlbumSelectPictureUIInput` | 7 |  |
| query | `EventQueryCheckActorName` | 13 | `ActorName:argument` `TargetName:string` |
| query | `EventQueryCheckCurrentBancWorkPath` | 27 | `BancWorkPath:string` |
| query | `EventQueryCheckHorseDeadCause` | 1 |  |
| query | `EventQueryCheckIsLastDungeon` | 1 |  |
| query | `EventQueryCheckIsMaxRegisteredHorseNum` | 5 |  |
| query | `EventQueryCheckIsOwnedHorseAssociated` | 42 | `CheckDistance:float` `IsRidden:bool` |
| query | `EventQueryCheckIsWildHorseAssociated` | 62 | `CheckDistance:float` |
| query | `EventQueryCheckNoObjectNearAnchor` | 33 | `AnchorActorName:string` `AnchorInstanceName:string` `Length:float` `Radius:float` |
| query | `EventQueryCraftSignboardIsCompleteAll` | 1 |  |
| query | `EventQueryDisplayModeIsPro` | 13 |  |
| query | `EventQueryEnemyActorLvByLevelSensor` | 1 | `ActorName:string` |
| query | `EventQueryEnergyGaugeExchangeReachLimit` | 1 |  |
| query | `EventQueryExistActor` | 24 | `ActorName:string` `IsCheckAttached:bool` `IsCheckEquipmentStand:bool` `IsCheckEquippedEnemy:bool` `IsCheckEquippedNPC:bool` `IsCheckGolemAttachment:bool` `IsCheckLife:bool` |
| query | `EventQueryExistEventStarter` | 2 |  |
| query | `EventQueryExistsDeadHorse` | 1 |  |
| query | `EventQueryGameOverReturnTitleCheckScreen` | 1 |  |
| query | `EventQueryGameOverScreen` | 1 |  |
| query | `EventQueryHasRuppe` | 98 | `Value:int` |
| query | `EventQueryHasRuppeSpecifyGameData` | 2 | `Value:string` |
| query | `EventQueryHasSmallKey` | 1 |  |
| query | `EventQueryHaveOpenedActionGuide` | 3 | `ActionGuideType:int` |
| query | `EventQueryIsClearDungeon` | 4 |  |
| query | `EventQueryIsDistanceBetweenActorsClose` | 78 | `ActorNameA:string` `ActorNameB:string` `CheckDistance:float` `InstanceNameA:string` `InstanceNameB:string` `IsTargetPlayingAllEvent:bool` |
| query | `EventQueryIsEnterDungeon` | 5 |  |
| query | `EventQueryIsExistRegisteredHorseAny` | 10 |  |
| query | `EventQueryIsExistUpgradableHorse` | 1 |  |
| query | `EventQueryIsFirstCook` | 1 |  |
| query | `EventQueryIsFollowers` | 1 | `ActorName:string` |
| query | `EventQueryIsGetAdventureMemory` | 5 |  |
| query | `EventQueryIsHorseTackEquipped` | 6 | `HorseTack:int` `TackActorName:string` |
| query | `EventQueryIsKorokComplete` | 4 |  |
| query | `EventQueryIsLastRiddenAnimalOwnedHorse` | 13 |  |
| query | `EventQueryIsOpenAllCheckPoint` | 1 |  |
| query | `EventQueryIsOpenCannon` | 30 | `TowerNo:int` |
| query | `EventQueryIsOpenSpecifiedCheckPoint` | 5 | `CheckPointIndex:int` |
| query | `EventQueryIsOpenUnderGroundMap` | 2 |  |
| query | `EventQueryIsOwnedHorseListInput` | 9 |  |
| query | `EventQueryIsOwnedHorseOneOrNot` | 4 |  |
| query | `EventQueryIsSuccessInputHorseName` | 3 |  |
| query | `EventQueryNothing` | 17 |  |
| query | `EventQueryPictureBookRegisteredEnemyNum` | 1 | `CompareValue:int` |
| query | `EventQueryRandomChoice2` | 272 |  |
| query | `EventQueryRandomChoice3` | 109 |  |
| query | `EventQueryRandomChoice4` | 80 |  |
| query | `EventQueryRandomChoice5` | 20 |  |
| query | `EventQueryRandomChoice6` | 5 |  |
| query | `EventQueryRandomChoice7` | 2 |  |
| query | `EventQueryRandomChoice8` | 3 |  |
| query | `EventQueryRandomChoiceExceptOnFlag` | 4 | `CheckFlag0:string` `CheckFlag1:string` `CheckFlag2:string` `CheckFlag3:string` `CheckFlag4:string` `CheckFlag5:string` `CheckFlag6:string` `CheckFlag7:string` `CheckFlag8:string` `CheckFlag9:string` |
| query | `EventQueryRidableGetOffForInitPlayState` | 2 | `IsRidableGetOff:argument` |
| query | `EventQuerySmallDungeonType` | 5 |  |
| query | `EventQueryTalkChoice2` | 1526 |  |
| query | `EventQueryTalkChoice3` | 520 |  |
| query | `EventQueryTalkChoice4` | 241 |  |
| query | `EventQueryTalkChoice8` | 1 |  |
| query | `EventQueryUnequipForInitPlayState` | 2 | `IsUnequip:argument` |
| query | `EventQueryUpgradeOwnedHorseSelect` | 2 |  |
| query | `EventQueryUpgradeStatusSelect` | 1 |  |
