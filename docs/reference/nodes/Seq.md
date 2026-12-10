<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Seq

599 nodes, by name. How to call them: [the nodes](README.md).

### SeqCalcSavePlayerForward

Query. `game.seq.query.CalcSavePlayerForward(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `rad` | float | in |  |
| `forwad` | vec3 | out |  |

### SeqExecuteAddGameDataBase

Execute. `game.seq.execute.AddGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### SeqExecuteAddGameDataFloat

Execute. `game.seq.execute.AddGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | in |  |

### SeqExecuteAddGameDataInt

Execute. `game.seq.execute.AddGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in |  |

### SeqExecuteAddGameDataUInt

Execute. `game.seq.execute.AddGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqExecuteAddGameDataVector2

Execute. `game.seq.execute.AddGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqExecuteAddGameDataVector3

Execute. `game.seq.execute.AddGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | vec3 | in |  |

### SeqExecuteAddNonStructGameDataBase

Execute. `game.seq.execute.AddNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqExecuteAddNonStructGameDataFloat

Execute. `game.seq.execute.AddNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### SeqExecuteAddNonStructGameDataInt

Execute. `game.seq.execute.AddNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | in |  |

### SeqExecuteAddNonStructGameDataUInt

Execute. `game.seq.execute.AddNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqExecuteAddNonStructGameDataVector2

Execute. `game.seq.execute.AddNonStructGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqExecuteAddNonStructGameDataVector3

Execute. `game.seq.execute.AddNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | in |  |

### SeqExecuteApplyEnvSet

Execute. `game.seq.execute.ApplyEnvSet(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ModelSceneType` | int | in |  |
| `EnvSetName` | string | in |  |

### SeqExecuteAutoSaveMgrGameClearSave

Execute. `game.seq.execute.AutoSaveMgrGameClearSave(params?, owner?)`.

### SeqExecuteBancLoadMgrWaitForDeleteForestResourcesFinished

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.BancLoadMgrWaitForDeleteForestResourcesFinished(params?, owner?)`.

### SeqExecuteCalcUnusedAlbumSerialNumber

Execute. `game.seq.execute.CalcUnusedAlbumSerialNumber(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SerialNumber` | int | out |  |

### SeqExecuteCancelSleepMergeTarAndWaitResourceStable

Execute. `game.seq.execute.CancelSleepMergeTarAndWaitResourceStable(params?, owner?)`.

### SeqExecuteCheckNeedOpenInstantTipsWithPict

Execute. `game.seq.execute.CheckNeedOpenInstantTipsWithPict(params?, owner?)`.

### SeqExecuteClearMap

Execute. `game.seq.execute.ClearMap(params?, owner?)`.

### SeqExecuteClearScalableFontTextureCache

Execute. `game.seq.execute.ClearScalableFontTextureCache(params?, owner?)`.

### SeqExecuteCloseAndUnloadScreen

Execute. `game.seq.execute.CloseAndUnloadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsUnloadRequest` | bool | in |  |

### SeqExecuteCloseScreen

Execute. `game.seq.execute.CloseScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### SeqExecuteCommitSave

Execute. `game.seq.execute.CommitSave(params?, owner?)`.

### SeqExecuteCreateActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `InitPos` | vec3 | in |  |
| `IsSleep` | bool | in |  |
| `IsNoDeleteOnSwitchingMainAndMinus` | bool | in |  |
| `OverwriteParam` | ptr | in |  |
| `ActorLink` | ptr | out |  |

### SeqExecuteCreatePoolActors

Execute. `game.seq.execute.CreatePoolActors(params?, owner?)`.

### SeqExecuteDebugExecutePrintPropertyString

Execute. `game.seq.execute.DebugExecutePrintPropertyString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DebugPrintString` | string | fixed |  |
| `IsPrintWhenEnter` | bool | fixed |  |
| `IsPrintWhenUpdate` | bool | fixed |  |
| `IsPrintWhenLeave` | bool | fixed |  |

### SeqExecuteDefragmentationForTexture

Execute. `game.seq.execute.DefragmentationForTexture(params?, owner?)`.

### SeqExecuteDeleteActorByResetGimmick

Execute. `game.seq.execute.DeleteActorByResetGimmick(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CenterPos` | vec3 | in |  |
| `NoDeleteDistanceIfStable` | float | in |  |
| `ResetGimmickOption` | int | in |  |

### SeqExecuteDeleteAllActor

Execute. `game.seq.execute.DeleteAllActor(params?, owner?)`.

### SeqExecuteDeleteMap

Execute. `game.seq.execute.DeleteMap(params?, owner?)`.

### SeqExecuteDestroyTerrainSystem

Execute. `game.seq.execute.DestroyTerrainSystem(params?, owner?)`.

### SeqExecuteEventFadeOut

Execute. `game.seq.execute.EventFadeOut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNoPlayAnime` | bool | in |  |
| `Color` | int | in |  |
| `Length` | int | in |  |

### SeqExecuteFinalizeNavMeshMgr

Execute. `game.seq.execute.FinalizeNavMeshMgr(params?, owner?)`.

### SeqExecuteFinishSetupStaticCompoundBodyMgr

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.FinishSetupStaticCompoundBodyMgr(params?, owner?)`.

### SeqExecuteGenericDummyAction

Execute. `game.seq.execute.GenericDummyAction(params?, owner?)`.

### SeqExecuteGenericWaitFrame

Execute. `game.seq.execute.GenericWaitFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Frame` | int | fixed |  |

### SeqExecuteGetSelectChannelNo

Execute. `game.seq.execute.GetSelectChannelNo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChannelNo` | int | out |  |

### SeqExecuteInitializeActorPresenceJudge

Execute. `game.seq.execute.InitializeActorPresenceJudge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTurnToActorAll` | bool | in |  |

### SeqExecuteKeepRequestEvent

Execute. `game.seq.execute.KeepRequestEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `IsBancParamValue` | bool | in |  |

### SeqExecuteLoadAndOpenScreen

Execute. `game.seq.execute.LoadAndOpenScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### SeqExecuteLoadDevelopmentSave

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | string | in |  |

### SeqExecuteLoadFile

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FilePath` | string | in |  |
| `Data` | ptr | out |  |
| `Size` | int | out |  |
| `ResBinder` | ptr | out |  |

### SeqExecuteLoadLayoutArchive

Execute. `game.seq.execute.LoadLayoutArchive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArchiveCategory` | string | in |  |

### SeqExecuteLoadSaveData

Execute. `game.seq.execute.LoadSaveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoadType` | int | in |  |
| `Index` | int | in |  |

### SeqExecuteLoadTemporarySave

Execute. `game.seq.execute.LoadTemporarySave(params?, owner?)`.

### SeqExecuteLockScalableFont

Execute. `game.seq.execute.LockScalableFont(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Font` | string | in |  |
| `LockGlyphs` | string | in |  |

### SeqExecuteLockScalableFontGlitter

Execute. `game.seq.execute.LockScalableFontGlitter(params?, owner?)`.

### SeqExecuteLuaScript

Execute. `game.seq.execute.LuaScript(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScriptPath` | string | in |  |

### SeqExecuteOpenLoadingFade

Execute. `game.seq.execute.OpenLoadingFade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLoadingFromSaveData` | bool | in |  |

### SeqExecuteOpenScreen

Execute. `game.seq.execute.OpenScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### SeqExecuteOwnedHorseWaitCreateHorses

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.OwnedHorseWaitCreateHorses(params?, owner?)`.

### SeqExecutePlacementMgrUpdateRendering

Execute. `game.seq.execute.PlacementMgrUpdateRendering(params?, owner?)`.

### SeqExecutePorterConnectToNetwork

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### SeqExecutePorterShowAppGuide

Execute. `game.seq.execute.PorterShowAppGuide(params?, owner?)`.

### SeqExecutePorterWaitGetInsertableItemNum

Execute. `game.seq.execute.PorterWaitGetInsertableItemNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CanInsert` | bool | out |  |
| `IsProhibitedByRewind` | bool | out |  |

### SeqExecuteRequestBloodyMoonIfMemoryShortage

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.RequestBloodyMoonIfMemoryShortage(params?, owner?)`.

### SeqExecuteRequestCreateActorAutoPlacement

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.RequestCreateActorAutoPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MinNum` | int | in |  |
| `MaxNum` | int | in |  |
| `GroupRadius` | float | in |  |
| `OffsetY` | float | in |  |
| `IsMimic` | bool | in |  |
| `IsCorrectPlacement` | bool | in |  |

### SeqExecuteResetGameData

Execute. `game.seq.execute.ResetGameData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ResetType` | int | in |  |

### SeqExecuteResetGameDataAllForDebug

Execute. `game.seq.execute.ResetGameDataAllForDebug(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsShowOptionTelop` | bool | in |  |
| `IsKeepFormalFlag` | bool | in |  |

### SeqExecuteSaveFile

Execute. `game.seq.execute.SaveFile(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Data` | ptr | in |  |
| `Size` | int | in |  |
| `FilePath` | string | in |  |
| `IsNeedCommit` | bool | in |  |

### SeqExecuteSaveGameData

Execute. `game.seq.execute.SaveGameData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SlotIndex` | int | in |  |
| `SaveTarget0` | int | in |  |
| `SaveTarget1` | int | in |  |
| `ValidTargetNum` | int | in |  |

### SeqExecuteSavePictureBookTexture

Execute. `game.seq.execute.SavePictureBookTexture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TextureType` | string | in |  |
| `ActorName` | string | in |  |

### SeqExecuteSceneRequestCancelSleepResidentActors

Execute. `game.seq.execute.SceneRequestCancelSleepResidentActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CancelSleepPos` | vec3 | in |  |
| `CancelSleepRot` | vec3 | in |  |

### SeqExecuteSceneRequestSleepResidentActors

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.SceneRequestSleepResidentActors(params?, owner?)`.

### SeqExecuteSerializeCaption

Execute. `game.seq.execute.SerializeCaption(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SerializedCaption` | ptr | out |  |
| `Size` | int | out |  |

### SeqExecuteSetForbidTraverse

Execute. `game.seq.execute.SetForbidTraverse(params?, owner?)`.

### SeqExecuteSetGameDataBase

Execute. `game.seq.execute.SetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### SeqExecuteSetGameDataBinary

Execute. `game.seq.execute.SetGameDataBinary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |
| `Size` | int | in |  |

### SeqExecuteSetGameDataBool

Execute. `game.seq.execute.SetGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | in |  |

### SeqExecuteSetGameDataEnum

Execute. `game.seq.execute.SetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetGameDataFloat

Execute. `game.seq.execute.SetGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | in |  |

### SeqExecuteSetGameDataInt

Execute. `game.seq.execute.SetGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in |  |

### SeqExecuteSetGameDataString16

Execute. `game.seq.execute.SetGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqExecuteSetGameDataString32

Execute. `game.seq.execute.SetGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqExecuteSetGameDataString64

Execute. `game.seq.execute.SetGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqExecuteSetGameDataUInt

Execute. `game.seq.execute.SetGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetGameDataVector2

Execute. `game.seq.execute.SetGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetGameDataVector3

Execute. `game.seq.execute.SetGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | vec3 | in |  |

### SeqExecuteSetIsEnableUpdateSensor

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.SetIsEnableUpdateSensor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqExecuteSetNonStructGameDataBase

Execute. `game.seq.execute.SetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqExecuteSetNonStructGameDataBinary

Execute. `game.seq.execute.SetNonStructGameDataBinary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |
| `Size` | int | in |  |

### SeqExecuteSetNonStructGameDataBool

Execute. `game.seq.execute.SetNonStructGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | bool | in |  |

### SeqExecuteSetNonStructGameDataEnum

Execute. `game.seq.execute.SetNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetNonStructGameDataFloat

Execute. `game.seq.execute.SetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### SeqExecuteSetNonStructGameDataInt

Execute. `game.seq.execute.SetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | in |  |

### SeqExecuteSetNonStructGameDataString16

Execute. `game.seq.execute.SetNonStructGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqExecuteSetNonStructGameDataString32

Execute. `game.seq.execute.SetNonStructGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqExecuteSetNonStructGameDataString64

Execute. `game.seq.execute.SetNonStructGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqExecuteSetNonStructGameDataUInt

Execute. `game.seq.execute.SetNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetNonStructGameDataVector2

Execute. `game.seq.execute.SetNonStructGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqExecuteSetNonStructGameDataVector3

Execute. `game.seq.execute.SetNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | in |  |

### SeqExecuteSetSequenceCalcSystem

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.SetSequenceCalcSystem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLowPriority` | bool | in |  |

### SeqExecuteSetStaminaGaugeVisibleOffTemporary

Execute. `game.seq.execute.SetStaminaGaugeVisibleOffTemporary(params?, owner?)`.

### SeqExecuteSetupBancLoadMgr

Execute. `game.seq.execute.SetupBancLoadMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TraverseBasePos` | vec3 | in |  |

### SeqExecuteSuspend3DLayer

Execute. `game.seq.execute.Suspend3DLayer(params?, owner?)`.

### SeqExecuteTransferPrequelSaveData

Execute. `game.seq.execute.TransferPrequelSaveData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HorseDataBasePath` | string | in |  |

### SeqExecuteTraverseAround

Execute. `game.seq.execute.TraverseAround(params?, owner?)`.

### SeqExecuteUpdatePhotographNum

Execute. `game.seq.execute.UpdatePhotographNum(params?, owner?)`.

### SeqExecuteUpdatePlacementShopInfoScreen

Execute. `game.seq.execute.UpdatePlacementShopInfoScreen(params?, owner?)`.

### SeqExecuteUpdatePreActorFlag

Execute. `game.seq.execute.UpdatePreActorFlag(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `UpdateStaticPreActor` | bool | in |  |
| `UpdateDynamicPreActor` | bool | in |  |
| `UpdateDeadFlag` | bool | in |  |
| `ResetPreActorDeadFlag` | bool | in |  |
| `ResetDisableUntilUntraverse` | bool | in |  |

### SeqExecuteWaitAutoSave

Execute. `game.seq.execute.WaitAutoSave(params?, owner?)`.

### SeqExecuteWaitBootupBackgroundWorkMgr

Execute. `game.seq.execute.WaitBootupBackgroundWorkMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaitState` | int | in |  |

### SeqExecuteWaitCaptionMgrStable

Execute. `game.seq.execute.WaitCaptionMgrStable(params?, owner?)`.

### SeqExecuteWaitCreateActor

Execute. `game.seq.execute.WaitCreateActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWaitBaseProcRequestEmpty` | bool | in |  |

### SeqExecuteWaitCreateActorExceptModelCompose

Execute. `game.seq.execute.WaitCreateActorExceptModelCompose(params?, owner?)`.

### SeqExecuteWaitCreateTerrainSystem

Execute. `game.seq.execute.WaitCreateTerrainSystem(params?, owner?)`.

### SeqExecuteWaitEventStart

Execute. `game.seq.execute.WaitEventStart(params?, owner?)`.

### SeqExecuteWaitFadeSceneForGraphics

Execute. `game.seq.execute.WaitFadeSceneForGraphics(params?, owner?)`.

### SeqExecuteWaitFinishLoadLayoutArchive

Execute. `game.seq.execute.WaitFinishLoadLayoutArchive(params?, owner?)`.

### SeqExecuteWaitFinishedWorkAutoPlacement

Execute. `game.seq.execute.WaitFinishedWorkAutoPlacement(params?, owner?)`.

### SeqExecuteWaitGraphicsSetup

Execute. `game.seq.execute.WaitGraphicsSetup(params?, owner?)`.

### SeqExecuteWaitInitializeEventMgr

Execute. `game.seq.execute.WaitInitializeEventMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedWaitResidentEvent` | bool | in |  |

### SeqExecuteWaitLoadEventSetting

Execute. `game.seq.execute.WaitLoadEventSetting(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |

### SeqExecuteWaitLoadedGlobalResidentEvent

Execute. `game.seq.execute.WaitLoadedGlobalResidentEvent(params?, owner?)`.

### SeqExecuteWaitMapLowResTexStable

Execute. `game.seq.execute.WaitMapLowResTexStable(params?, owner?)`.

### SeqExecuteWaitNavMeshMgrStable

Execute. `game.seq.execute.WaitNavMeshMgrStable(params?, owner?)`.

### SeqExecuteWaitScalableFontUpdateCount

Execute. `game.seq.execute.WaitScalableFontUpdateCount(params?, owner?)`.

### SeqExecuteWaitScreenAnimEnd

Execute. `game.seq.execute.WaitScreenAnimEnd(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnimName` | string | in |  |
| `ScreenName` | string | in |  |

### SeqExecuteWaitScreenButtonInput

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `InputButton` | string | out |  |

### SeqExecuteWaitShortCutDecide

Execute. `game.seq.execute.WaitShortCutDecide(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### SeqExecuteWaitStaticCompoundBodyMgrStable

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.WaitStaticCompoundBodyMgrStable(params?, owner?)`.

### SeqExecuteWaitTeraRigidBodyMgrStable

Execute; reads its owner (an actor: `"player"`). `game.seq.execute.WaitTeraRigidBodyMgrStable(params?, owner?)`.

### SeqExecuteWaitTerrainResourceStable

Execute. `game.seq.execute.WaitTerrainResourceStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoadingPosition` | vec3 | in |  |
| `WaitLevelRendering` | int | in |  |
| `WaitLevelCollision` | int | in |  |

### SeqExecuteWaitVolumeStatsStable

Execute. `game.seq.execute.WaitVolumeStatsStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoadCenterPos` | vec3 | in |  |

### SeqGetPlayerPos

Query. `game.seq.query.GetPlayerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | out |  |

### SeqGetPrequelTimeDivision

Query. `game.seq.query.GetPrequelTimeDivision(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PrequelTimeDivision` | int | out |  |

### SeqOndeShotSetDoCommandForceCloseMode

OneShot. `game.seq.oneshot.SetDoCommandForceCloseMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForceClose` | bool | in |  |

### SeqOneShoSetWeaponName

OneShot. `game.seq.oneshot.SetWeaponName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WeaponType` | int | in |  |

### SeqOneShotAddGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### SeqOneShotAddGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | in |  |

### SeqOneShotAddGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in |  |

### SeqOneShotAddGameDataUInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqOneShotAddGameDataVector2

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqOneShotAddGameDataVector3

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | vec3 | in |  |

### SeqOneShotAddNonStructGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqOneShotAddNonStructGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### SeqOneShotAddNonStructGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | in |  |

### SeqOneShotAddNonStructGameDataUInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqOneShotAddNonStructGameDataVector2

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqOneShotAddNonStructGameDataVector3

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.AddNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | in |  |

### SeqOneShotAddPouchContent

OneShot. `game.seq.oneshot.AddPouchContent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | string | in |  |
| `Num` | int | in |  |
| `IsNeedEquip` | bool | in |  |

### SeqOneShotAdjustSceneHeap

OneShot. `game.seq.oneshot.AdjustSceneHeap(params?, owner?)`.

### SeqOneShotAfterDeleteAllActor

OneShot. `game.seq.oneshot.AfterDeleteAllActor(params?, owner?)`.

### SeqOneShotAllocTextureForIconCapture

OneShot. `game.seq.oneshot.AllocTextureForIconCapture(params?, owner?)`.

### SeqOneShotBancLoadMgrRequestDeleteForestResources

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.BancLoadMgrRequestDeleteForestResources(params?, owner?)`.

### SeqOneShotBaseSolverIterationNumFromSmallDungeonParam

OneShot. `game.seq.oneshot.BaseSolverIterationNumFromSmallDungeonParam(params?, owner?)`.

### SeqOneShotBootupBackgroundWorkMgrSetStartState

OneShot. `game.seq.oneshot.BootupBackgroundWorkMgrSetStartState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StartState` | int | in |  |

### SeqOneShotCancelSleepByResetGimmick

OneShot. `game.seq.oneshot.CancelSleepByResetGimmick(params?, owner?)`.

### SeqOneShotCarryMaterialFromMaterialRecipeCard

OneShot. `game.seq.oneshot.CarryMaterialFromMaterialRecipeCard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccess` | bool | out |  |

### SeqOneShotChallengeRegisterStepStartEvent

OneShot. `game.seq.oneshot.ChallengeRegisterStepStartEvent(params?, owner?)`.

### SeqOneShotChallengeSyncToGameData

OneShot. `game.seq.oneshot.ChallengeSyncToGameData(params?, owner?)`.

### SeqOneShotChangeAlbumModeDetail

OneShot. `game.seq.oneshot.ChangeAlbumModeDetail(params?, owner?)`.

### SeqOneShotChangeAlbumModeList

OneShot. `game.seq.oneshot.ChangeAlbumModeList(params?, owner?)`.

### SeqOneShotChangeAppMenuOverlayMode

OneShot. `game.seq.oneshot.ChangeAppMenuOverlayMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSpecialMode` | bool | in |  |
| `ModeType` | int | in |  |

### SeqOneShotChangeSaveChannel

OneShot. `game.seq.oneshot.ChangeSaveChannel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `channel_no` | int | in |  |

### SeqOneShotChangeScenery

OneShot. `game.seq.oneshot.ChangeScenery(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneryName` | string | in |  |
| `GameBancParam` | ptr | in |  |

### SeqOneShotChemicalElapseWorld

OneShot. `game.seq.oneshot.ChemicalElapseWorld(params?, owner?)`.

### SeqOneShotClearLODJudgeLayer

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ClearLODJudgeLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |

### SeqOneShotClearMemoryShortageFlags

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ClearMemoryShortageFlags(params?, owner?)`.

### SeqOneShotClearMessageLog

OneShot. `game.seq.oneshot.ClearMessageLog(params?, owner?)`.

### SeqOneShotClearPickUp

OneShot. `game.seq.oneshot.ClearPickUp(params?, owner?)`.

### SeqOneShotClearPouch

OneShot. `game.seq.oneshot.ClearPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PouchType` | int | in |  |

### SeqOneShotClearTextureCacheAll

OneShot. `game.seq.oneshot.ClearTextureCacheAll(params?, owner?)`.

### SeqOneShotCloseCompanionLifePartsScreen

OneShot. `game.seq.oneshot.CloseCompanionLifePartsScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDirect` | bool | in |  |

### SeqOneShotCloseInstantTipsAppMenu

OneShot. `game.seq.oneshot.CloseInstantTipsAppMenu(params?, owner?)`.

### SeqOneShotCloseMessageDialog

OneShot. `game.seq.oneshot.CloseMessageDialog(params?, owner?)`.

### SeqOneShotCloseNumDisplay

OneShot. `game.seq.oneshot.CloseNumDisplay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |
| `IsRequestCloseDelay` | bool | in |  |

### SeqOneShotClosePlayerStatus3DIfNeed

OneShot. `game.seq.oneshot.ClosePlayerStatus3DIfNeed(params?, owner?)`.

### SeqOneShotCloseScenery

OneShot. `game.seq.oneshot.CloseScenery(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `NextSceneryName` | string | in |  |
| `FadeTime` | float | in |  |

### SeqOneShotCloseScreen

OneShot. `game.seq.oneshot.CloseScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsDirect` | bool | in |  |

### SeqOneShotCreateAddSaveData

OneShot. `game.seq.oneshot.CreateAddSaveData(params?, owner?)`.

### SeqOneShotCreateModelScene

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.CreateModelScene(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SceneConfig` | string | in |  |
| `SceneEnv` | string | in |  |
| `EnvSet` | string | in |  |
| `ModelSceneType` | int | in |  |

### SeqOneShotCreateSceneComponent

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ComponentName` | string | in |  |

### SeqOneShotCreateTerrainSystem

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.CreateTerrainSystem(params?, owner?)`.

### SeqOneShotCtrlGuideSetIsEnebleInEvent

OneShot. `game.seq.oneshot.CtrlGuideSetIsEnebleInEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotDRequestCaptureBeforeShortCutBG

OneShot. `game.seq.oneshot.DRequestCaptureBeforeShortCutBG(params?, owner?)`.

### SeqOneShotDestroyBootupBackgroundWorkMgr

OneShot. `game.seq.oneshot.DestroyBootupBackgroundWorkMgr(params?, owner?)`.

### SeqOneShotDestroyPoolingActors

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.DestroyPoolingActors(params?, owner?)`.

### SeqOneShotDisableAutoPlacementMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.DisableAutoPlacementMgr(params?, owner?)`.

### SeqOneShotDisableMergeTarUseTraversePosCamera

OneShot. `game.seq.oneshot.DisableMergeTarUseTraversePosCamera(params?, owner?)`.

### SeqOneShotDoOnEventStartBalloonMessage

OneShot. `game.seq.oneshot.DoOnEventStartBalloonMessage(params?, owner?)`.

### SeqOneShotDoShortCutOutBefore

OneShot. `game.seq.oneshot.DoShortCutOutBefore(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsCancel` | bool | in |  |

### SeqOneShotDoneBloodyMoonWorldMgr

OneShot. `game.seq.oneshot.DoneBloodyMoonWorldMgr(params?, owner?)`.

### SeqOneShotDoneLoadingWorldMgr

OneShot. `game.seq.oneshot.DoneLoadingWorldMgr(params?, owner?)`.

### SeqOneShotEShopJump

OneShot. `game.seq.oneshot.EShopJump(params?, owner?)`.

### SeqOneShotEffectCloseSceneEnd

OneShot. `game.seq.oneshot.EffectCloseSceneEnd(params?, owner?)`.

### SeqOneShotEffectCloseSceneStart

OneShot. `game.seq.oneshot.EffectCloseSceneStart(params?, owner?)`.

### SeqOneShotEmitAppError

OneShot. `game.seq.oneshot.EmitAppError(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Error` | string | in |  |

### SeqOneShotEnable3DLayerBgOnly

OneShot. `game.seq.oneshot.Enable3DLayerBgOnly(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in |  |

### SeqOneShotEnableRestoreBG

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.EnableRestoreBG(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `Enable` | bool | in |  |

### SeqOneShotEnd

OneShot. `game.seq.oneshot.End(params?, owner?)`.

### SeqOneShotEndMonitorRecord

OneShot. `game.seq.oneshot.EndMonitorRecord(params?, owner?)`.

### SeqOneShotEndTraversedActorIgniteSimultaneouslySection

OneShot. `game.seq.oneshot.EndTraversedActorIgniteSimultaneouslySection(params?, owner?)`.

### SeqOneShotEventEnterSequence

OneShot. `game.seq.oneshot.EventEnterSequence(params?, owner?)`.

### SeqOneShotEventExistScene

OneShot. `game.seq.oneshot.EventExistScene(params?, owner?)`.

### SeqOneShotEventExitSequence

OneShot. `game.seq.oneshot.EventExitSequence(params?, owner?)`.

### SeqOneShotExtractSelectingSpecialParts

OneShot. `game.seq.oneshot.ExtractSelectingSpecialParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPouch` | bool | in |  |

### SeqOneShotFinalizeCaveMarkerMgr

OneShot. `game.seq.oneshot.FinalizeCaveMarkerMgr(params?, owner?)`.

### SeqOneShotFinalizeChemical

OneShot. `game.seq.oneshot.FinalizeChemical(params?, owner?)`.

### SeqOneShotFinalizeLightBallBudMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.FinalizeLightBallBudMgr(params?, owner?)`.

### SeqOneShotFinalizeVolumeStats

OneShot. `game.seq.oneshot.FinalizeVolumeStats(params?, owner?)`.

### SeqOneShotFinalizeWorldMgr

OneShot. `game.seq.oneshot.FinalizeWorldMgr(params?, owner?)`.

### SeqOneShotFinishSetupBancLoadMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.FinishSetupBancLoadMgr(params?, owner?)`.

### SeqOneShotFinishStartupLogo

OneShot. `game.seq.oneshot.FinishStartupLogo(params?, owner?)`.

### SeqOneShotForbitNextOpenDirectSound

OneShot. `game.seq.oneshot.ForbitNextOpenDirectSound(params?, owner?)`.

### SeqOneShotForceIntervalFrameFromSmallDungeonParam

OneShot. `game.seq.oneshot.ForceIntervalFrameFromSmallDungeonParam(params?, owner?)`.

### SeqOneShotFreeTextureForIconCapture

OneShot. `game.seq.oneshot.FreeTextureForIconCapture(params?, owner?)`.

### SeqOneShotGameSafetyMgrStartTempSaveRequest

OneShot. `game.seq.oneshot.GameSafetyMgrStartTempSaveRequest(params?, owner?)`.

### SeqOneShotGameSafetyMgrStopSafety

OneShot. `game.seq.oneshot.GameSafetyMgrStopSafety(params?, owner?)`.

### SeqOneShotGenericReserveBootEvent

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.GenericReserveBootEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BootEventName` | string | in |  |
| `IsBancParamValue` | bool | in |  |

### SeqOneShotGenericStartLoadGlobalResidentEvent

OneShot. `game.seq.oneshot.GenericStartLoadGlobalResidentEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ResidentEventListPath` | string | in |  |

### SeqOneShotInitializeAutoPlacementMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeAutoPlacementMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |
| `AutoPlacementSequencePath` | string | in |  |

### SeqOneShotInitializeCaveMarkerMgr

OneShot. `game.seq.oneshot.InitializeCaveMarkerMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotInitializeChallengeFollower

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeChallengeFollower(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotInitializeChallengeMgr

OneShot. `game.seq.oneshot.InitializeChallengeMgr(params?, owner?)`.

### SeqOneShotInitializeChemical

OneShot. `game.seq.oneshot.InitializeChemical(params?, owner?)`.

### SeqOneShotInitializeDebugSignBoard

OneShot. `game.seq.oneshot.InitializeDebugSignBoard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |

### SeqOneShotInitializeEnergyGaugeMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeEnergyGaugeMgr(params?, owner?)`.

### SeqOneShotInitializeFallJunkBox

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeFallJunkBox(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotInitializeLODModule

OneShot. `game.seq.oneshot.InitializeLODModule(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableCalcSkip` | bool | in |  |

### SeqOneShotInitializeLightBallBudMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeLightBallBudMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableSave` | bool | in |  |

### SeqOneShotInitializeNavMeshMgrAsSingleMode

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeNavMeshMgrAsSingleMode(params?, owner?)`.

### SeqOneShotInitializeNavMeshMgrAsTerrainMode

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeNavMeshMgrAsTerrainMode(params?, owner?)`.

### SeqOneShotInitializeOwnedHorseMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeOwnedHorseMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotInitializeStaticCompoundBodyMgr

OneShot. `game.seq.oneshot.InitializeStaticCompoundBodyMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetBasePos` | bool | in |  |
| `BasePos` | vec3 | in |  |

### SeqOneShotInitializeTeraRigidBodyMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.InitializeTeraRigidBodyMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSetBasePos` | bool | in |  |
| `BasePos` | vec3 | in |  |

### SeqOneShotInitializeVolumeStats

OneShot. `game.seq.oneshot.InitializeVolumeStats(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WorldParamName` | string | in |  |
| `GameBancParam` | ptr | in |  |

### SeqOneShotInitializeWorldMgr

OneShot. `game.seq.oneshot.InitializeWorldMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |

### SeqOneShotInitializeWorldMgrSaveData

OneShot. `game.seq.oneshot.InitializeWorldMgrSaveData(params?, owner?)`.

### SeqOneShotLavaSolidMgrReset

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.LavaSolidMgrReset(params?, owner?)`.

### SeqOneShotLayerViewport

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.LayerViewport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `MinX` | float | in |  |
| `MinY` | float | in |  |
| `MaxX` | float | in |  |
| `MaxY` | float | in |  |

### SeqOneShotLightBallBudMgrLoadFromGameData

OneShot. `game.seq.oneshot.LightBallBudMgrLoadFromGameData(params?, owner?)`.

### SeqOneShotLightBallBudMgrRequestCreateNeighborBuds

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.LightBallBudMgrRequestCreateNeighborBuds(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BasePos` | vec3 | in |  |

### SeqOneShotLoadBancLoadMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.LoadBancLoadMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TraverseBasePos` | vec3 | in |  |
| `IsRequestLoadStatic` | bool | in |  |
| `IsStopOnSleep` | bool | in |  |

### SeqOneShotLoadBancParam

OneShot. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BancParam` | string | in |  |

### SeqOneShotLoadScreen

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.LoadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |

### SeqOneShotManualSsetCaptionData

OneShot. `game.seq.oneshot.ManualSsetCaptionData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SaveSlotIndex` | int | in |  |

### SeqOneShotNotifyLoadStart

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.NotifyLoadStart(params?, owner?)`.

### SeqOneShotOnloadGameSaveDataWorldMgr

OneShot. `game.seq.oneshot.OnloadGameSaveDataWorldMgr(params?, owner?)`.

### SeqOneShotOpenAppMenuOverlay

OneShot. `game.seq.oneshot.OpenAppMenuOverlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |

### SeqOneShotOpenNumDisplay

OneShot. `game.seq.oneshot.OpenNumDisplay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |

### SeqOneShotOpenPauseMenuOverlay

OneShot. `game.seq.oneshot.OpenPauseMenuOverlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |

### SeqOneShotOpenPlacementShopInfoIfNecessary

OneShot. `game.seq.oneshot.OpenPlacementShopInfoIfNecessary(params?, owner?)`.

### SeqOneShotOpenRecipeCard

OneShot. `game.seq.oneshot.OpenRecipeCard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPushedX` | bool | in |  |

### SeqOneShotOpenScenery

OneShot. `game.seq.oneshot.OpenScenery(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `FadeTime` | float | in |  |

### SeqOneShotOpenScreen

OneShot. `game.seq.oneshot.OpenScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `Option` | int | in |  |

### SeqOneShotOpenSystemMessageDialog

OneShot. `game.seq.oneshot.OpenSystemMessageDialog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessagePath` | string | in |  |
| `LabelName` | string | in |  |

### SeqOneShotOpenSystemWindow

OneShot. `game.seq.oneshot.OpenSystemWindow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |
| `IsTitle` | bool | in |  |

### SeqOneShotOpenSystemWindowForChannelSelect

OneShot. `game.seq.oneshot.OpenSystemWindowForChannelSelect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Preset` | string | in |  |
| `PreSelectedChannenNo` | int | in |  |

### SeqOneShotOunceStepRateForSolverHardnessFromSmallDungeonParam

OneShot. `game.seq.oneshot.OunceStepRateForSolverHardnessFromSmallDungeonParam(params?, owner?)`.

### SeqOneShotPlacementMgrTryTurnToActorEventIfActorExists

OneShot. `game.seq.oneshot.PlacementMgrTryTurnToActorEventIfActorExists(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTryTurnToActorEvenIfActorExists` | bool | in |  |

### SeqOneShotPopCarryItemWhenRiding

OneShot. `game.seq.oneshot.PopCarryItemWhenRiding(params?, owner?)`.

### SeqOneShotPouchTargetSyncEquipmentIndex

OneShot. `game.seq.oneshot.PouchTargetSyncEquipmentIndex(params?, owner?)`.

### SeqOneShotPrepareUnloadAllScreens

OneShot. `game.seq.oneshot.PrepareUnloadAllScreens(params?, owner?)`.

### SeqOneShotPrintLoadLapTimeForPatrol

OneShot. `game.seq.oneshot.PrintLoadLapTimeForPatrol(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Label` | string | in |  |

### SeqOneShotReleaseDucking

OneShot. `game.seq.oneshot.ReleaseDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |
| `IsImmediately` | bool | in |  |
| `IsClearRefCount` | bool | in |  |

### SeqOneShotReleasePause

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ReleasePause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseType` | string | in |  |

### SeqOneShotReleaseWorld

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ReleaseWorld(params?, owner?)`.

### SeqOneShotReloadMapLowResTex

OneShot. `game.seq.oneshot.ReloadMapLowResTex(params?, owner?)`.

### SeqOneShotRemoveDangerousTar

OneShot. `game.seq.oneshot.RemoveDangerousTar(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PlayerPos` | vec3 | in |  |

### SeqOneShotRepairSaveData

OneShot. `game.seq.oneshot.RepairSaveData(params?, owner?)`.

### SeqOneShotRequestCancelGameScreenCapture

OneShot. `game.seq.oneshot.RequestCancelGameScreenCapture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Target` | int | in |  |
| `IsForce` | bool | in |  |

### SeqOneShotRequestCaptureShortCutBG

OneShot. `game.seq.oneshot.RequestCaptureShortCutBG(params?, owner?)`.

### SeqOneShotRequestCloseLoadingFade

OneShot. `game.seq.oneshot.RequestCloseLoadingFade(params?, owner?)`.

### SeqOneShotRequestDucking

OneShot. `game.seq.oneshot.RequestDucking(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DuckingName` | string | in |  |

### SeqOneShotRequestEvent

OneShot. `game.seq.oneshot.RequestEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `IsBancParamValue` | bool | in |  |

### SeqOneShotRequestInstantTips

OneShot. `game.seq.oneshot.RequestInstantTips(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TipsName` | int | in |  |

### SeqOneShotRequestOpenLocation

OneShot. `game.seq.oneshot.RequestOpenLocation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |

### SeqOneShotRequestPause

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.RequestPause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `PauseType` | string | in |  |

### SeqOneShotRequestPlayAnimationScreen

OneShot. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `AnimationName` | string | in |  |
| `IsReverse` | bool | in |  |

### SeqOneShotRequestResetLocation

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.RequestResetLocation(params?, owner?)`.

### SeqOneShotRequestSaveLoadIcon

OneShot. `game.seq.oneshot.RequestSaveLoadIcon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | in |  |
| `Reason` | int | in |  |

### SeqOneShotRequestSleepCarryBoxIfLiftingNothing

OneShot. `game.seq.oneshot.RequestSleepCarryBoxIfLiftingNothing(params?, owner?)`.

### SeqOneShotRequestStopAnimationScreen

OneShot. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `AnimationName` | string | in |  |
| `Frame` | float | in |  |

### SeqOneShotRequestUpdateCombinedIcon

OneShot. `game.seq.oneshot.RequestUpdateCombinedIcon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsForce` | bool | in |  |

### SeqOneShotRequestUpdateMinusFieldMapMaskAll

OneShot. `game.seq.oneshot.RequestUpdateMinusFieldMapMaskAll(params?, owner?)`.

### SeqOneShotResetAmiiboMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ResetAmiiboMgr(params?, owner?)`.

### SeqOneShotResetAreaCullingMgr

OneShot. `game.seq.oneshot.ResetAreaCullingMgr(params?, owner?)`.

### SeqOneShotResetBancWorkTime

OneShot. `game.seq.oneshot.ResetBancWorkTime(params?, owner?)`.

### SeqOneShotResetBattleInfo

OneShot. `game.seq.oneshot.ResetBattleInfo(params?, owner?)`.

### SeqOneShotResetCraftSignboardMgr

OneShot. `game.seq.oneshot.ResetCraftSignboardMgr(params?, owner?)`.

### SeqOneShotResetForbidAutoTraverse

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.ResetForbidAutoTraverse(params?, owner?)`.

### SeqOneShotResetForbidTraverse

OneShot. `game.seq.oneshot.ResetForbidTraverse(params?, owner?)`.

### SeqOneShotResetForceIntervalFrame

OneShot. `game.seq.oneshot.ResetForceIntervalFrame(params?, owner?)`.

### SeqOneShotResetForceTraverseInterval

OneShot. `game.seq.oneshot.ResetForceTraverseInterval(params?, owner?)`.

### SeqOneShotResetHintVoiceRequest

OneShot. `game.seq.oneshot.ResetHintVoiceRequest(params?, owner?)`.

### SeqOneShotResetInstantTips

OneShot. `game.seq.oneshot.ResetInstantTips(params?, owner?)`.

### SeqOneShotResetNumDisplay

OneShot. `game.seq.oneshot.ResetNumDisplay(params?, owner?)`.

### SeqOneShotResetPouchSystemButtonCursorIndex

OneShot. `game.seq.oneshot.ResetPouchSystemButtonCursorIndex(params?, owner?)`.

### SeqOneShotResetSageMgr

OneShot. `game.seq.oneshot.ResetSageMgr(params?, owner?)`.

### SeqOneShotResetSelectingSpecialParts

OneShot. `game.seq.oneshot.ResetSelectingSpecialParts(params?, owner?)`.

### SeqOneShotResetSimpleInfo

OneShot. `game.seq.oneshot.ResetSimpleInfo(params?, owner?)`.

### SeqOneShotResetSound

OneShot. `game.seq.oneshot.ResetSound(params?, owner?)`.

### SeqOneShotResetZonauRespawnTimer

OneShot. `game.seq.oneshot.ResetZonauRespawnTimer(params?, owner?)`.

### SeqOneShotResume3DLayer

OneShot. `game.seq.oneshot.Resume3DLayer(params?, owner?)`.

### SeqOneShotSaveLatestUseChannelNo

OneShot. `game.seq.oneshot.SaveLatestUseChannelNo(params?, owner?)`.

### SeqOneShotSceneRequestCreateResidentActors

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SceneRequestCreateResidentActors(params?, owner?)`.

### SeqOneShotSceneRequestDeleteResidentActors

OneShot. `game.seq.oneshot.SceneRequestDeleteResidentActors(params?, owner?)`.

### SeqOneShotSendOptionDataPlayReport

OneShot. `game.seq.oneshot.SendOptionDataPlayReport(params?, owner?)`.

### SeqOneShotSetBancLoadingInfoForPlayReport

OneShot. `game.seq.oneshot.SetBancLoadingInfoForPlayReport(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in |  |

### SeqOneShotSetBaseLocation

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetBaseLocation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LocationName` | string | in |  |

### SeqOneShotSetCameraPointerType

OneShot. `game.seq.oneshot.SetCameraPointerType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |

### SeqOneShotSetCaptionMgrCanReceiveLoadRequest

OneShot. `game.seq.oneshot.SetCaptionMgrCanReceiveLoadRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Value` | bool | in |  |

### SeqOneShotSetCaptionMgrLatestIndex

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetCaptionMgrLatestIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in |  |

### SeqOneShotSetCaveResourcePinning

OneShot. `game.seq.oneshot.SetCaveResourcePinning(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in |  |
| `LoadingPosition` | vec3 | in |  |

### SeqOneShotSetChallengeMgrSaveLoading

OneShot. `game.seq.oneshot.SetChallengeMgrSaveLoading(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `set` | bool | in |  |

### SeqOneShotSetClothCenter

OneShot. `game.seq.oneshot.SetClothCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |

### SeqOneShotSetControllerSupportAppletAutoOpen

OneShot. `game.seq.oneshot.SetControllerSupportAppletAutoOpen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetCpuBoostModeFastLoad

OneShot. `game.seq.oneshot.SetCpuBoostModeFastLoad(params?, owner?)`.

### SeqOneShotSetCpuBoostModeNormal

OneShot. `game.seq.oneshot.SetCpuBoostModeNormal(params?, owner?)`.

### SeqOneShotSetCurrentMinusMenuCategory

OneShot. `game.seq.oneshot.SetCurrentMinusMenuCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### SeqOneShotSetCurrentPlusMenuCategory

OneShot. `game.seq.oneshot.SetCurrentPlusMenuCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### SeqOneShotSetDefaultVoiceLanguage

OneShot. `game.seq.oneshot.SetDefaultVoiceLanguage(params?, owner?)`.

### SeqOneShotSetDisableEventRequest

OneShot. `game.seq.oneshot.SetDisableEventRequest(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in |  |

### SeqOneShotSetDisableMainEvent

OneShot. `game.seq.oneshot.SetDisableMainEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisable` | bool | in |  |

### SeqOneShotSetDisplayHeartGauge

OneShot. `game.seq.oneshot.SetDisplayHeartGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplay` | bool | in |  |
| `IsForDemo` | bool | in |  |

### SeqOneShotSetDisplayPlayerStatusWithoutHeartGauge

OneShot. `game.seq.oneshot.SetDisplayPlayerStatusWithoutHeartGauge(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplay` | bool | in |  |
| `IsDisplayMiasmaGuardGauge` | bool | in |  |

### SeqOneShotSetEnableDynamicSSAO

OneShot. `game.seq.oneshot.SetEnableDynamicSSAO(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetEnableModelSceneXluPass

OneShot. `game.seq.oneshot.SetEnableModelSceneXluPass(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in |  |

### SeqOneShotSetEnablePouchPlayer

OneShot. `game.seq.oneshot.SetEnablePouchPlayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | in |  |
| `IsEnable` | bool | in |  |

### SeqOneShotSetEnableRuntimeCapture

OneShot. `game.seq.oneshot.SetEnableRuntimeCapture(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |
| `Reason` | int | in |  |

### SeqOneShotSetEnableScreenButtonHitTest

OneShot. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsEnable` | bool | in |  |

### SeqOneShotSetEnableShowInstantTips

OneShot. `game.seq.oneshot.SetEnableShowInstantTips(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableShow` | bool | in |  |

### SeqOneShotSetEnableUpdateCharaDirectoryMgr

OneShot. `game.seq.oneshot.SetEnableUpdateCharaDirectoryMgr(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetEnableUpdateMap

OneShot. `game.seq.oneshot.SetEnableUpdateMap(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetFigureInfo

OneShot. `game.seq.oneshot.SetFigureInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ParentStruct` | ptr | in |  |

### SeqOneShotSetFootprintIsDead

OneShot. `game.seq.oneshot.SetFootprintIsDead(params?, owner?)`.

### SeqOneShotSetForbidAutoTraverse

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetForbidAutoTraverse(params?, owner?)`.

### SeqOneShotSetForceTraverseInterval

OneShot. `game.seq.oneshot.SetForceTraverseInterval(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Interval` | float | in |  |

### SeqOneShotSetGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### SeqOneShotSetGameDataBinary

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataBinary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |
| `Size` | int | in |  |

### SeqOneShotSetGameDataBool

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | in |  |

### SeqOneShotSetGameDataEnum

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | in |  |

### SeqOneShotSetGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | in |  |

### SeqOneShotSetGameDataString16

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqOneShotSetGameDataString32

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqOneShotSetGameDataString64

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | in |  |

### SeqOneShotSetGameDataUInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetGameDataVector2

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetGameDataVector3

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | vec3 | in |  |

### SeqOneShotSetGravityMasterScale

OneShot. `game.seq.oneshot.SetGravityMasterScale(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### SeqOneShotSetHeroPictureFlagOfPrequel

OneShot. `game.seq.oneshot.SetHeroPictureFlagOfPrequel(params?, owner?)`.

### SeqOneShotSetInstantTipsRequestAcceptable

OneShot. `game.seq.oneshot.SetInstantTipsRequestAcceptable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestAcceptable` | bool | in |  |

### SeqOneShotSetIsEnableSummonCompanionEnv

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetIsEnableSummonCompanionEnv(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetIsNeedUpdateDynamicCaptureIcon

OneShot. `game.seq.oneshot.SetIsNeedUpdateDynamicCaptureIcon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedClear` | bool | in |  |

### SeqOneShotSetIsOpenPictureBookDetail

OneShot. `game.seq.oneshot.SetIsOpenPictureBookDetail(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | in |  |

### SeqOneShotSetIsUpdatableChallengeLogGameData

OneShot. `game.seq.oneshot.SetIsUpdatableChallengeLogGameData(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUpdatable` | bool | in |  |

### SeqOneShotSetLODJudgeLayer

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetLODJudgeLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |

### SeqOneShotSetLayerVisible

OneShot. `game.seq.oneshot.SetLayerVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `IsVisible` | bool | in |  |

### SeqOneShotSetLoadingTipsIsEnableUpdateHighPriorityQueue

OneShot. `game.seq.oneshot.SetLoadingTipsIsEnableUpdateHighPriorityQueue(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneShotSetMapCurrentPos

OneShot. `game.seq.oneshot.SetMapCurrentPos(params?, owner?)`.

### SeqOneShotSetMapDataForCaption

OneShot. `game.seq.oneshot.SetMapDataForCaption(params?, owner?)`.

### SeqOneShotSetMapDataForWarpMarker

OneShot. `game.seq.oneshot.SetMapDataForWarpMarker(params?, owner?)`.

### SeqOneShotSetMapLayer

OneShot. `game.seq.oneshot.SetMapLayer(params?, owner?)`.

### SeqOneShotSetMessageScreen

OneShot. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `MessagePath` | string | in |  |
| `ScreenName` | string | in |  |
| `TextID` | string | in |  |
| `LabelName` | string | in |  |

### SeqOneShotSetMiniMapState

OneShot. `game.seq.oneshot.SetMiniMapState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMiniMap` | bool | in |  |

### SeqOneShotSetMinusMenuTitle

OneShot. `game.seq.oneshot.SetMinusMenuTitle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | in |  |

### SeqOneShotSetNavMeshMgrLoadBasePos

OneShot. `game.seq.oneshot.SetNavMeshMgrLoadBasePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoadBasePos` | vec3 | in |  |

### SeqOneShotSetNomalCameraRenderingModeForCameraPointer

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNomalCameraRenderingModeForCameraPointer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChangeMode` | bool | in |  |
| `IsForce` | bool | in |  |

### SeqOneShotSetNonStructGameDataBase

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqOneShotSetNonStructGameDataBinary

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataBinary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |
| `Size` | int | in |  |

### SeqOneShotSetNonStructGameDataBool

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | bool | in |  |

### SeqOneShotSetNonStructGameDataEnum

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetNonStructGameDataFloat

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | float | in |  |

### SeqOneShotSetNonStructGameDataInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | in |  |

### SeqOneShotSetNonStructGameDataString16

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqOneShotSetNonStructGameDataString32

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqOneShotSetNonStructGameDataString64

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | in |  |

### SeqOneShotSetNonStructGameDataUInt

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetNonStructGameDataVector2

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | in |  |

### SeqOneShotSetNonStructGameDataVector3

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | in |  |

### SeqOneShotSetOcclusionCullingFieldType

OneShot. `game.seq.oneshot.SetOcclusionCullingFieldType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Enable` | bool | in |  |

### SeqOneShotSetPlayDataUniqueID

OneShot. `game.seq.oneshot.SetPlayDataUniqueID(params?, owner?)`.

### SeqOneShotSetPlayerPos

OneShot; reads its owner (an actor: `"player"`). refused: it crashes the game run by itself (checked live).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `SetRidablePosIfRiding` | bool | in |  |

### SeqOneShotSetRenderingMode

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetRenderingMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RenderingMode` | int | in |  |

### SeqOneShotSetRenderingModeCamera

OneShot. `game.seq.oneshot.SetRenderingModeCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCameraMode` | bool | in |  |

### SeqOneShotSetRenderingModeUI

OneShot. `game.seq.oneshot.SetRenderingModeUI(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RenderingModeUI` | int | in |  |

### SeqOneShotSetSaveLoadScreen

OneShot. `game.seq.oneshot.SetSaveLoadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Mode` | string | in |  |
| `IsTitle` | bool | in |  |

### SeqOneShotSetSavedSelectedChallenge

OneShot. `game.seq.oneshot.SetSavedSelectedChallenge(params?, owner?)`.

### SeqOneShotSetScreenVisible

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetScreenVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsVisible` | bool | in |  |

### SeqOneShotSetSequenceInitializeEnd

OneShot. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnd` | bool | in |  |

### SeqOneShotSetSupportControllerStyle

OneShot. `game.seq.oneshot.SetSupportControllerStyle(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableHandheld` | bool | in |  |
| `IsEnableFullKey` | bool | in |  |
| `IsEnableJoyDual` | bool | in |  |
| `IsEnableJoyLeft` | bool | in |  |
| `IsEnableJoyRight` | bool | in |  |
| `IsJoyVertical` | bool | in |  |

### SeqOneShotSetTraverseBasePos

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetTraverseBasePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TraverseBasePos` | vec3 | in |  |

### SeqOneShotSetUsingWarpMarkerPos

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SetUsingWarpMarkerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `IsUpdatable` | bool | in |  |

### SeqOneShotSetValidAutoSave

OneShot. `game.seq.oneshot.SetValidAutoSave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsValid` | bool | in |  |

### SeqOneShotSetVisibleOfPlayerStatusScreenForProMode

OneShot. `game.seq.oneshot.SetVisibleOfPlayerStatusScreenForProMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `isVisible` | bool | in |  |

### SeqOneShotSetWorldMgrDebugMode

OneShot. `game.seq.oneshot.SetWorldMgrDebugMode(params?, owner?)`.

### SeqOneShotSetupCameraSystemWindow

OneShot. `game.seq.oneshot.SetupCameraSystemWindow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pattern` | string | in |  |

### SeqOneShotSetupForDevelopMonitorPlay

OneShot. `game.seq.oneshot.SetupForDevelopMonitorPlay(params?, owner?)`.

### SeqOneShotSetupShortCutBeforeFocus

OneShot. `game.seq.oneshot.SetupShortCutBeforeFocus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | string | in |  |

### SeqOneShotShooterResetShootableAll

OneShot. `game.seq.oneshot.ShooterResetShootableAll(params?, owner?)`.

### SeqOneShotSleepReverseRecorder

OneShot. `game.seq.oneshot.SleepReverseRecorder(params?, owner?)`.

### SeqOneShotSlideDraftLog

OneShot. `game.seq.oneshot.SlideDraftLog(params?, owner?)`.

### SeqOneShotStartMonitorRecord

OneShot. `game.seq.oneshot.StartMonitorRecord(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |

### SeqOneShotStartSound

OneShot. `game.seq.oneshot.StartSound(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `SLinkKey` | string | in |  |

### SeqOneShotStopMessageVoice

OneShot. `game.seq.oneshot.StopMessageVoice(params?, owner?)`.

### SeqOneShotSuspend3DLayer

OneShot. `game.seq.oneshot.Suspend3DLayer(params?, owner?)`.

### SeqOneShotSyncCharaDirectoryNoticeDisplayFlags

OneShot. `game.seq.oneshot.SyncCharaDirectoryNoticeDisplayFlags(params?, owner?)`.

### SeqOneShotSyncOptionData

OneShot. `game.seq.oneshot.SyncOptionData(params?, owner?)`.

### SeqOneShotSyncParasailPatternAsCurrent

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.SyncParasailPatternAsCurrent(params?, owner?)`.

### SeqOneShotSyncPouchContentForApp

OneShot. `game.seq.oneshot.SyncPouchContentForApp(params?, owner?)`.

### SeqOneShotTearDownOwnedHorseMgr

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.TearDownOwnedHorseMgr(params?, owner?)`.

### SeqOneShotTearDownStaticCompoundBodyMgr

OneShot. `game.seq.oneshot.TearDownStaticCompoundBodyMgr(params?, owner?)`.

### SeqOneShotTearDownTeraRigidBodyMgr

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

### SeqOneShotUnloadAllScreens

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.UnloadAllScreens(params?, owner?)`.

### SeqOneShotUnloadBancParam

OneShot; reads its owner (an actor: `"player"`). refused: no run of its own (it is driven by others' frames).

### SeqOneShotUnloadFile

OneShot. `game.seq.oneshot.UnloadFile(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ResBinder` | ptr | in |  |

### SeqOneShotUnloadLayoutArchive

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.UnloadLayoutArchive(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ArchiveCategory` | string | in |  |

### SeqOneShotUnloadScreen

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.UnloadScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsUnloadRequest` | bool | in |  |

### SeqOneShotUnlockScalableFont

OneShot. `game.seq.oneshot.UnlockScalableFont(params?, owner?)`.

### SeqOneShotUpdateActorOnBloodyMoon

OneShot. `game.seq.oneshot.UpdateActorOnBloodyMoon(params?, owner?)`.

### SeqOneShotXLinkModuleReset

OneShot. `game.seq.oneshot.XLinkModuleReset(params?, owner?)`.

### SeqOneshotEnableAutoConnectSpy

OneShot. `game.seq.oneshot.EnableAutoConnectSpy(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | in |  |

### SeqOneshotRequestLoadAndSerializeCaption

OneShot; reads its owner (an actor: `"player"`). `game.seq.oneshot.RequestLoadAndSerializeCaption(params?, owner?)`.

### SeqOneshotSetVisibleDebugTelop

OneShot. `game.seq.oneshot.SetVisibleDebugTelop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsVisible` | bool | in |  |

### SeqQueryBlackboardOverwriteParamAddBase

Query. `game.seq.query.BlackboardOverwriteParamAddBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |

### SeqQueryBlackboardOverwriteParamAddBool

Query. `game.seq.query.BlackboardOverwriteParamAddBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `Bool` | bool | in |  |

### SeqQueryBlackboardOverwriteParamAddF32

Query. `game.seq.query.BlackboardOverwriteParamAddF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `F32` | float | in |  |

### SeqQueryBlackboardOverwriteParamAddS32

Query. `game.seq.query.BlackboardOverwriteParamAddS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `S32` | int | in |  |

### SeqQueryBlackboardOverwriteParamAddString

Query. `game.seq.query.BlackboardOverwriteParamAddString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `String` | string | in |  |

### SeqQueryBlackboardOverwriteParamAddU32

Query; reads its owner (an actor: `"player"`). `game.seq.query.BlackboardOverwriteParamAddU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `U32` | ptr | in |  |

### SeqQueryCalcMapLayer

Query. `game.seq.query.CalcMapLayer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Pos` | vec3 | in |  |
| `Layer` | int | out |  |

### SeqQueryCalcNewLogTargetIndex

Query. `game.seq.query.CalcNewLogTargetIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ContentIndex` | int | out |  |
| `LogIndex` | int | out |  |
| `IsNeedSlide` | bool | out |  |

### SeqQueryCalcStringHashMurMur3

Query. `game.seq.query.CalcStringHashMurMur3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcHashOnInit` | bool | fixed |  |
| `String` | string | in |  |
| `MurMur3Hash` | ptr | out |  |

### SeqQueryChannelNo

Query. `game.seq.query.ChannelNo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChannelNo` | int | out |  |

### SeqQueryCheckEnableUseAmiibo

Query. `game.seq.query.CheckEnableUseAmiibo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableUseAmiibo` | bool | out |  |

### SeqQueryClosablePictureBook

Query. `game.seq.query.ClosablePictureBook(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCheckDetail` | bool | in |  |
| `IsCheclkActionWindow` | bool | in |  |
| `IsClosable` | bool | out |  |

### SeqQueryControllerGetMask

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerIndex` | int | in |  |
| `ControllerUserName` | string | in |  |
| `ControllerHoldMask` | ptr | out |  |
| `ControllerReleaseMask` | ptr | out |  |
| `ControllerRepeatMask` | ptr | out |  |
| `ControllerTrigMask` | ptr | out |  |
| `ControllerTrigWithRepeatMask` | ptr | out |  |

### SeqQueryControllerGetStick

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerIndex` | int | in |  |
| `ControllerUserName` | string | in |  |
| `LeftStick` | ptr | out |  |
| `RightSitck` | ptr | out |  |

### SeqQueryControllerHoldMaskChecker

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerHoldMask` | ptr | in |  |
| `HoldA` | bool | out |  |
| `HoldB` | bool | out |  |
| `HoldX` | bool | out |  |
| `HoldY` | bool | out |  |
| `HoldL` | bool | out |  |
| `HoldR` | bool | out |  |
| `HoldZL` | bool | out |  |
| `HoldZR` | bool | out |  |
| `HoldPlus` | bool | out |  |
| `HoldMinus` | bool | out |  |
| `HoldUp` | bool | out |  |
| `HoldDown` | bool | out |  |
| `HoldLeft` | bool | out |  |
| `HoldRight` | bool | out |  |
| `HoldLSPush` | bool | out |  |
| `HoldRSPush` | bool | out |  |

### SeqQueryControllerReleaseMaskChecker

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerReleaseMask` | ptr | in |  |
| `ReleaseA` | bool | out |  |
| `ReleaseB` | bool | out |  |
| `ReleaseX` | bool | out |  |
| `ReleaseY` | bool | out |  |
| `ReleaseL` | bool | out |  |
| `ReleaseR` | bool | out |  |
| `ReleaseZL` | bool | out |  |
| `ReleaseZR` | bool | out |  |
| `ReleasePlus` | bool | out |  |
| `ReleaseMinus` | bool | out |  |
| `ReleaseUp` | bool | out |  |
| `ReleaseDown` | bool | out |  |
| `ReleaseLeft` | bool | out |  |
| `ReleaseRight` | bool | out |  |
| `ReleaseLSPush` | bool | out |  |
| `ReleaseRSPush` | bool | out |  |

### SeqQueryControllerTrigMaskChecker

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ControllerTrigMask` | ptr | in |  |
| `TrigA` | bool | out |  |
| `TrigB` | bool | out |  |
| `TrigX` | bool | out |  |
| `TrigY` | bool | out |  |
| `TrigL` | bool | out |  |
| `TrigR` | bool | out |  |
| `TrigZL` | bool | out |  |
| `TrigZR` | bool | out |  |
| `TrigPlus` | bool | out |  |
| `TrigMinus` | bool | out |  |
| `TrigUp` | bool | out |  |
| `TrigDown` | bool | out |  |
| `TrigLeft` | bool | out |  |
| `TrigRight` | bool | out |  |
| `TrigLSPush` | bool | out |  |
| `TrigRSPush` | bool | out |  |

### SeqQueryConvertEventNameForSage

Query. `game.seq.query.ConvertEventNameForSage(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EventName` | string | in |  |
| `ConvertedEventName` | string | out |  |

### SeqQueryCreate3DLayer

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerID` | int | in |  |
| `IsCreateVisible` | bool | in |  |

### SeqQueryCtrlGuideIsEnebleInEvent

Query. `game.seq.query.CtrlGuideIsEnebleInEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### SeqQueryExtractFileName

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Path` | string | in |  |
| `FileName` | string | out |  |

### SeqQueryFigureInfo

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Data` | ptr | out |  |
| `Size` | int | out |  |

### SeqQueryFindAlbumEmptyIndex

Query. `game.seq.query.FindAlbumEmptyIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `EmptyIndex` | int | out |  |
| `IsExistEmptyIndex` | bool | out |  |

### SeqQueryFindAlbumIndex

Query. `game.seq.query.FindAlbumIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | in |  |

### SeqQueryFindAlbumLastValidIndex

Query. `game.seq.query.FindAlbumLastValidIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LastValidIndex` | int | out |  |
| `LastValidIndexGameDataIndex` | int | out |  |

### SeqQueryGameDataGetManualSaveIndex

Query. `game.seq.query.GameDataGetManualSaveIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Index` | int | out |  |

### SeqQueryGenericConcatString

Query. `game.seq.query.GenericConcatString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Input0` | string | in |  |
| `Input1` | string | in |  |
| `Input2` | string | in |  |
| `Output` | string | out |  |

### SeqQueryGetActivePouchTabCategory

Query. `game.seq.query.GetActivePouchTabCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActivePouchTabCatagory` | int | out |  |

### SeqQueryGetAutoPlacementRayCastHitMaterial

Query; reads its owner (an actor: `"player"`). `game.seq.query.GetAutoPlacementRayCastHitMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `DynamicMaterial` | int | out |  |

### SeqQueryGetAutoPlacementVStatsWaterDist

Query. `game.seq.query.GetAutoPlacementVStatsWaterDist(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WaterMat` | int | out |  |

### SeqQueryGetBoolFromGameBancParam

Query. `game.seq.query.GetBoolFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | bool | out |  |

### SeqQueryGetBoolFromWorldMgrParam

Query. `game.seq.query.GetBoolFromWorldMgrParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WorldMgrParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | bool | out |  |

### SeqQueryGetCameraFocusActorInfo

Query. `game.seq.query.GetCameraFocusActorInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ActorName` | string | out |  |

### SeqQueryGetChangePauseMenuTypeOfPouch

Query. `game.seq.query.GetChangePauseMenuTypeOfPouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OpenType` | string | out |  |

### SeqQueryGetClimateOutdoor

Query. `game.seq.query.GetClimateOutdoor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ClimateType` | int | out |  |

### SeqQueryGetCurrentActionGuideType

Query. `game.seq.query.GetCurrentActionGuideType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | int | out |  |

### SeqQueryGetCurrentCalcAIType

Query; reads its owner (an actor: `"player"`). `game.seq.query.GetCurrentCalcAIType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcAIType` | int | out |  |

### SeqQueryGetCurrentCalcAITypeNear

Query; reads its owner (an actor: `"player"`). `game.seq.query.GetCurrentCalcAITypeNear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CalcAIType` | int | out |  |

### SeqQueryGetCurrentGameBancParam

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | out |  |

### SeqQueryGetCurrentLocation

Query. `game.seq.query.GetCurrentLocation(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Location` | string | out |  |

### SeqQueryGetCurrentMinusMenuCategory

Query. `game.seq.query.GetCurrentMinusMenuCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Category` | int | out |  |

### SeqQueryGetCurrentTime

Query. `game.seq.query.GetCurrentTime(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Hour` | int | out |  |
| `Minute` | int | out |  |
| `IsOnDayChange` | bool | out |  |

### SeqQueryGetCurrentWorldMgrParam

Query. `game.seq.query.GetCurrentWorldMgrParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WorldMgrParam` | ptr | out |  |

### SeqQueryGetDate

Query. `game.seq.query.GetDate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Year` | int | out |  |
| `Month` | int | out |  |
| `Day` | int | out |  |
| `Hour` | int | out |  |
| `Minute` | int | out |  |
| `Second` | int | out |  |

### SeqQueryGetForestType

Query; reads its owner (an actor: `"player"`). `game.seq.query.GetForestType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ForestType` | int | out |  |

### SeqQueryGetGameDataBase

Query. `game.seq.query.GetGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |

### SeqQueryGetGameDataBool

Query. `game.seq.query.GetGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | out |  |

### SeqQueryGetGameDataBoolDirect

Query. `game.seq.query.GetGameDataBoolDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | out |  |

### SeqQueryGetGameDataBoolExp

Query. `game.seq.query.GetGameDataBoolExp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | bool | out |  |

### SeqQueryGetGameDataEnum

Query. `game.seq.query.GetGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetGameDataFloat

Query. `game.seq.query.GetGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | float | out |  |

### SeqQueryGetGameDataInt

Query. `game.seq.query.GetGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | out |  |

### SeqQueryGetGameDataIntDirect

Query. `game.seq.query.GetGameDataIntDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | int | out |  |

### SeqQueryGetGameDataString16

Query. `game.seq.query.GetGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | out |  |

### SeqQueryGetGameDataString32

Query. `game.seq.query.GetGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | out |  |

### SeqQueryGetGameDataString64

Query. `game.seq.query.GetGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | string | out |  |

### SeqQueryGetGameDataStruct

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetGameDataUInt

Query. `game.seq.query.GetGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetGameDataVector2

Query. `game.seq.query.GetGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetGameDataVector3

Query. `game.seq.query.GetGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `Value` | vec3 | out |  |

### SeqQueryGetGameFrameStepRate

Query. `game.seq.query.GetGameFrameStepRate(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameFrameStepRate` | float | out |  |

### SeqQueryGetIsPlayerRidingTargetGearLimited

Query. `game.seq.query.GetIsPlayerRidingTargetGearLimited(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLimited` | bool | out |  |

### SeqQueryGetLatestSaveIndex

Query. `game.seq.query.GetLatestSaveIndex(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SaveFileIndex` | int | out |  |

### SeqQueryGetNonStructGameDataBase

Query. `game.seq.query.GetNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqQueryGetNonStructGameDataBool

Query. `game.seq.query.GetNonStructGameDataBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### SeqQueryGetNonStructGameDataBoolDirect

Query. `game.seq.query.GetNonStructGameDataBoolDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### SeqQueryGetNonStructGameDataBoolExp

Query. `game.seq.query.GetNonStructGameDataBoolExp(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | bool | out |  |

### SeqQueryGetNonStructGameDataEnum

Query. `game.seq.query.GetNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetNonStructGameDataFloat

Query. `game.seq.query.GetNonStructGameDataFloat(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | float | out |  |

### SeqQueryGetNonStructGameDataInt

Query. `game.seq.query.GetNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | out |  |

### SeqQueryGetNonStructGameDataIntDirect

Query. `game.seq.query.GetNonStructGameDataIntDirect(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | int | out |  |

### SeqQueryGetNonStructGameDataString16

Query. `game.seq.query.GetNonStructGameDataString16(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | out |  |

### SeqQueryGetNonStructGameDataString32

Query. `game.seq.query.GetNonStructGameDataString32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | out |  |

### SeqQueryGetNonStructGameDataString64

Query. `game.seq.query.GetNonStructGameDataString64(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | string | out |  |

### SeqQueryGetNonStructGameDataStruct

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetNonStructGameDataUInt

Query. `game.seq.query.GetNonStructGameDataUInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetNonStructGameDataVector2

Query. `game.seq.query.GetNonStructGameDataVector2(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | ptr | out |  |

### SeqQueryGetNonStructGameDataVector3

Query. `game.seq.query.GetNonStructGameDataVector3(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |
| `Value` | vec3 | out |  |

### SeqQueryGetPlayerBuffLevel

Query. `game.seq.query.GetPlayerBuffLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `buff` | int | in |  |
| `Level` | int | out |  |

### SeqQueryGetPlayerBurnLevel

Query. `game.seq.query.GetPlayerBurnLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Level` | int | out |  |

### SeqQueryGetPlayerColdLevel

Query. `game.seq.query.GetPlayerColdLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Level` | int | out |  |

### SeqQueryGetPlayerHeatLevel

Query. `game.seq.query.GetPlayerHeatLevel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Level` | int | out |  |

### SeqQueryGetPlayerRidingTargetCurrentGear

Query. `game.seq.query.GetPlayerRidingTargetCurrentGear(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CurrentGear` | int | out |  |

### SeqQueryGetRayCastBaseDir

Query. `game.seq.query.GetRayCastBaseDir(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Y` | int | out |  |

### SeqQueryGetRayCastHitPosDynamicSubMaterial

Query; reads its owner (an actor: `"player"`). `game.seq.query.GetRayCastHitPosDynamicSubMaterial(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SubMaterial` | int | out |  |

### SeqQueryGetS32FromGameBancParam

Query. `game.seq.query.GetS32FromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | int | out |  |

### SeqQueryGetSelectedOptionType

Query. `game.seq.query.GetSelectedOptionType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `OptionType` | int | out |  |

### SeqQueryGetShortCutBGRestFrame

Query. `game.seq.query.GetShortCutBGRestFrame(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `RestFrame` | int | out |  |

### SeqQueryGetStartPosFromGameBancParam

Query. `game.seq.query.GetStartPosFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `Pos` | vec3 | out |  |
| `Rot` | vec3 | out |  |

### SeqQueryGetStringFromGameBancParam

Query. `game.seq.query.GetStringFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | string | out |  |

### SeqQueryGetTemperatureAtAutoPlacePos

Query. `game.seq.query.GetTemperatureAtAutoPlacePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Temperature` | float | out |  |

### SeqQueryGetTemperaturePlayerPos

Query. `game.seq.query.GetTemperaturePlayerPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Temperature` | float | out |  |

### SeqQueryGetTraverseBasePos

Query. `game.seq.query.GetTraverseBasePos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `TraverseBasePos` | vec3 | out |  |

### SeqQueryGetVector3fFromGameBancParam

Query. `game.seq.query.GetVector3fFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | vec3 | out |  |

### SeqQueryGetVector3iFromGameBancParam

Query. `game.seq.query.GetVector3iFromGameBancParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameBancParam` | ptr | in |  |
| `ParamName` | string | in |  |
| `Value` | ptr | out |  |

### SeqQueryHasChallengeMarkNotSelectingAndHavingDistination

Query. `game.seq.query.HasChallengeMarkNotSelectingAndHavingDistination(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasChallengeMarkNotSelectingAndHavingDistination` | bool | out |  |

### SeqQueryInvertBool

Query. `game.seq.query.InvertBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in |  |

### SeqQueryIsAddCreateAutoPlacement

Query. `game.seq.query.IsAddCreateAutoPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAddCreate` | bool | out |  |

### SeqQueryIsAwayFromBoundaryEdges

Query; reads its owner (an actor: `"player"`). `game.seq.query.IsAwayFromBoundaryEdges(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CheckLength` | float | in |  |

### SeqQueryIsCarryBoxActorsCreationFinishedAll

Query. `game.seq.query.IsCarryBoxActorsCreationFinishedAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinish` | bool | out |  |

### SeqQueryIsCaveAutoPlacement

Query. `game.seq.query.IsCaveAutoPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCaveCreate` | bool | out |  |

### SeqQueryIsCaveStreamingCompleteOrStable

Query. `game.seq.query.IsCaveStreamingCompleteOrStable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LoadingPosition` | vec3 | in |  |
| `IsCompleteOrStable` | bool | out |  |

### SeqQueryIsChallengeLogMemoryCategory

Query. `game.seq.query.IsChallengeLogMemoryCategory(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMemoryCategory` | bool | out |  |

### SeqQueryIsChangeGameDataBase

Query. `game.seq.query.IsChangeGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataName` | string | in |  |
| `ParentStruct` | ptr | in |  |
| `IsChange` | bool | out |  |

### SeqQueryIsChangeNonStructGameDataBase

Query. `game.seq.query.IsChangeNonStructGameDataBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqQueryIsChangeNonStructGameDataEnum

Query. `game.seq.query.IsChangeNonStructGameDataEnum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqQueryIsChangeNonStructGameDataInt

Query. `game.seq.query.IsChangeNonStructGameDataInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `GameDataIndex` | int | in |  |
| `GameDataFullName` | string | in |  |

### SeqQueryIsClosableLoadListScreen

Query. `game.seq.query.IsClosableLoadListScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsClosableMinusMenuByBbutton

Query. `game.seq.query.IsClosableMinusMenuByBbutton(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsClosablePouch

Query. `game.seq.query.IsClosablePouch(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsClosablePouchByBbutton

Query. `game.seq.query.IsClosablePouchByBbutton(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsCpuBoostModeFastLoad

Query. `game.seq.query.IsCpuBoostModeFastLoad(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFastLoad` | bool | out |  |

### SeqQueryIsCreatingAutoBuilderActors

Query. `game.seq.query.IsCreatingAutoBuilderActors(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCreating` | bool | out |  |

### SeqQueryIsDisplayHeartGaugeOnDemo

Query. `game.seq.query.IsDisplayHeartGaugeOnDemo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsDisplay` | bool | out |  |

### SeqQueryIsEnableRandomPlayerStatus

Query. `game.seq.query.IsEnableRandomPlayerStatus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### SeqQueryIsEnableTransitionFromAlbum

Query. `game.seq.query.IsEnableTransitionFromAlbum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableTransition` | bool | out |  |

### SeqQueryIsEnableUseFootprintMode

Query. `game.seq.query.IsEnableUseFootprintMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnableUseFootprintMode` | bool | out |  |

### SeqQueryIsEqualU32

Query. `game.seq.query.IsEqualU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | ptr | in |  |
| `ValueB` | ptr | in |  |
| `IsEqual` | bool | out |  |

### SeqQueryIsExistSave

Query. `game.seq.query.IsExistSave(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### SeqQueryIsExistSaveWithChannel

Query. `game.seq.query.IsExistSaveWithChannel(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `channel_no` | int | in |  |
| `is_exist` | bool | out |  |

### SeqQueryIsExistScreen

Query. `game.seq.query.IsExistScreen(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `IsExist` | bool | out |  |
| `IsExsitOnMemory` | bool | out |  |

### SeqQueryIsGetWindowClosable

Query. `game.seq.query.IsGetWindowClosable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsHeartGaugeAtCenter

Query. `game.seq.query.IsHeartGaugeAtCenter(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCenter` | bool | out |  |

### SeqQueryIsHitTestEnable

Query. `game.seq.query.IsHitTestEnable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `Bool` | bool | out |  |

### SeqQueryIsLayerVisible

Query. `game.seq.query.IsLayerVisible(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `LayerTag` | int | in |  |
| `IsVisible` | bool | out |  |

### SeqQueryIsLoadingPause

Query; reads its owner (an actor: `"player"`). `game.seq.query.IsLoadingPause(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsLoadingPause` | bool | out |  |

### SeqQueryIsMapClosable

Query. `game.seq.query.IsMapClosable(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsClosable` | bool | out |  |

### SeqQueryIsMinusFieldAutoPlacement

Query; reads its owner (an actor: `"player"`). `game.seq.query.IsMinusFieldAutoPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsMinusField` | bool | out |  |

### SeqQueryIsNearSoftFixedActor

Query. `game.seq.query.IsNearSoftFixedActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Threshold` | float | in |  |
| `IsNear` | bool | out |  |

### SeqQueryIsNeedChangePauseMenuType

Query. `game.seq.query.IsNeedChangePauseMenuType(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeed` | bool | out |  |

### SeqQueryIsNeedCloseShopInfo

Query. `game.seq.query.IsNeedCloseShopInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedClose` | bool | out |  |

### SeqQueryIsNeedMaterialShortcutFocus

Query. `game.seq.query.IsNeedMaterialShortcutFocus(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedMaterialShortcutFocus` | bool | out |  |

### SeqQueryIsNeedOpenBossLife

Query. `game.seq.query.IsNeedOpenBossLife(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedOpen` | bool | out |  |

### SeqQueryIsNeedPouchToSystem

Query. `game.seq.query.IsNeedPouchToSystem(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedpouchToSystem` | bool | out |  |

### SeqQueryIsNeedTransitionToAppSelectItemMenu

Query. `game.seq.query.IsNeedTransitionToAppSelectItemMenu(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### SeqQueryIsNeedTransitionToRecipeCard

Query. `game.seq.query.IsNeedTransitionToRecipeCard(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedOpen` | bool | out |  |

### SeqQueryIsNeedUpdateAppMenuOverlay

Query. `game.seq.query.IsNeedUpdateAppMenuOverlay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsNeedUpdate` | bool | out |  |

### SeqQueryIsOpenRecipeLog

Query. `game.seq.query.IsOpenRecipeLog(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | out |  |

### SeqQueryIsOpenWeaponStatusWindow

Query. `game.seq.query.IsOpenWeaponStatusWindow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpen` | bool | out |  |

### SeqQueryIsOpenableLargeDungeonMap

Query. `game.seq.query.IsOpenableLargeDungeonMap(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOpenableLargeDungeonMap` | bool | out |  |

### SeqQueryIsOunce

Query. `game.seq.query.IsOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsOunce` | bool | out |  |

### SeqQueryIsPlayerCalcState

Query. `game.seq.query.IsPlayerCalcState(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCalcState` | bool | out |  |

### SeqQueryIsPlayerCarryAny

Query. `game.seq.query.IsPlayerCarryAny(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `CarryAny` | bool | out |  |

### SeqQueryIsPlayerCarryBoxMode

Query. `game.seq.query.IsPlayerCarryBoxMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsCarryMode` | bool | out |  |

### SeqQueryIsPlayerEnableUpdateRestartPos

Query. `game.seq.query.IsPlayerEnableUpdateRestartPos(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### SeqQueryIsPlayerEnableWeaponChange

Query. `game.seq.query.IsPlayerEnableWeaponChange(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEnable` | bool | out |  |

### SeqQueryIsPlayerEquipmenyYigaSeries

Query. `game.seq.query.IsPlayerEquipmenyYigaSeries(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsEquipment` | bool | out |  |

### SeqQueryIsPlayerRiding

Query. `game.seq.query.IsPlayerRiding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRiding` | bool | out |  |

### SeqQueryIsPlayerSelfieMode

Query. `game.seq.query.IsPlayerSelfieMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSelfieMode` | bool | out |  |

### SeqQueryIsPlayerThrow

Query. `game.seq.query.IsPlayerThrow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsThrow` | bool | out |  |

### SeqQueryIsPlayerUsingBow

Query. `game.seq.query.IsPlayerUsingBow(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsing` | bool | out |  |

### SeqQueryIsPlayingAnim

Query. `game.seq.query.IsPlayingAnim(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnimName` | string | in |  |
| `ScreenName` | string | in |  |
| `IsPlaying` | bool | out |  |

### SeqQueryIsPlayingMainEvent

Query. `game.seq.query.IsPlayingMainEvent(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsIncludeRequest` | bool | in |  |
| `IsIncludePrepare` | bool | in |  |
| `IsPlayingMainEvent` | bool | out |  |
| `EventType` | int | out |  |

### SeqQueryIsPouchScrolling

Query. `game.seq.query.IsPouchScrolling(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsScrolling` | bool | out |  |

### SeqQueryIsPouchTargetEquipmentUserCreationFinishedAll

Query. `game.seq.query.IsPouchTargetEquipmentUserCreationFinishedAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinish` | bool | out |  |

### SeqQueryIsPurchasedOunceUpgrade

Query. `game.seq.query.IsPurchasedOunceUpgrade(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPurchased` | bool | out |  |

### SeqQueryIsRequestedCloseShortCut

Query. `game.seq.query.IsRequestedCloseShortCut(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestedCloseShortCut` | bool | out |  |

### SeqQueryIsReverseRecorderRewinding

Query. `game.seq.query.IsReverseRecorderRewinding(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRewinding` | bool | out |  |

### SeqQueryIsRunningOunce

Query. `game.seq.query.IsRunningOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRunningOunce` | bool | out |  |

### SeqQueryIsRuntimeCapturing

Query. `game.seq.query.IsRuntimeCapturing(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRuntimeCapturing` | bool | out |  |

### SeqQueryIsRuntimeCapturingByWithdrawFromItemBox

Query. `game.seq.query.IsRuntimeCapturingByWithdrawFromItemBox(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRuntimeCapturing` | bool | out |  |

### SeqQueryIsScreenAnimMin

Query. `game.seq.query.IsScreenAnimMin(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AnimName` | string | in |  |
| `ScreenName` | string | in |  |
| `IsMin` | bool | out |  |

### SeqQueryIsScreenClosed

Query. `game.seq.query.IsScreenClosed(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ScreenName` | string | in |  |
| `Bool` | bool | out |  |

### SeqQueryIsSheikahCameraTargetPictureBookActor

Query. `game.seq.query.IsSheikahCameraTargetPictureBookActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsPictureBookActor` | bool | out |  |

### SeqQueryIsShortCutReservedDrop

Query. `game.seq.query.IsShortCutReservedDrop(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsReservedDrop` | bool | out |  |

### SeqQueryIsSkyAutoPlacement

Query; reads its owner (an actor: `"player"`). `game.seq.query.IsSkyAutoPlacement(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSky` | bool | out |  |

### SeqQueryIsSpecialPartsCreationFinishedAll

Query. `game.seq.query.IsSpecialPartsCreationFinishedAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsFinished` | bool | out |  |

### SeqQueryIsTrigBloodyMoon

Query. `game.seq.query.IsTrigBloodyMoon(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsTrigBloodyMoon` | bool | out |  |

### SeqQueryIsUsingCameraPointer

Query. `game.seq.query.IsUsingCameraPointer(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsing` | bool | out |  |

### SeqQueryIsUsingSheikahCamera

Query. `game.seq.query.IsUsingSheikahCamera(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsing` | bool | out |  |

### SeqQueryIsUsingTelescope

Query. `game.seq.query.IsUsingTelescope(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsUsing` | bool | out |  |

### SeqQueryIsWaterFall

Query; reads its owner (an actor: `"player"`). `game.seq.query.IsWaterFall(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsWaterFall` | bool | out |  |

### SeqQueryIsZonauRespawnDay

Query. `game.seq.query.IsZonauRespawnDay(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRespawnDay` | bool | out |  |

### SeqQueryLogicalConjunction

Query. `game.seq.query.LogicalConjunction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | bool | in |  |
| `ValueB` | bool | in |  |
| `Result` | bool | out |  |

### SeqQueryLogicalDisjunction

Query. `game.seq.query.LogicalDisjunction(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ValueA` | bool | in |  |
| `ValueB` | bool | in |  |
| `Result` | bool | out |  |

### SeqQueryMakeOverwriteParam

Query. refused: it has member objects its constructor makes.

### SeqQueryMathLessF32

Query. refused: no run of its own (it is driven by others' frames).

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |
| `F32Base` | float | in |  |
| `Bool` | bool | out |  |

### SeqQueryMathLessS32

Query. `game.seq.query.MathLessS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in |  |
| `S32Base` | int | in |  |
| `Bool` | bool | out |  |

### SeqQueryPlayerSearchSafetyPlace

Query; reads its owner (an actor: `"player"`). `game.seq.query.PlayerSearchSafetyPlace(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Position` | vec3 | in |  |
| `IsRiding` | bool | in |  |
| `IsSuccess` | bool | out |  |

### SeqQuerySelectChannelNo

Query. `game.seq.query.SelectChannelNo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `ChannelNo` | int | out |  |

### SeqQueryStringFormatInt

Query. `game.seq.query.StringFormatInt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BaseString` | string | in |  |
| `Int` | int | in |  |
| `FormatString` | string | out |  |

### SetOneShotSetRequestableSimpleInfo

OneShot. `game.seq.oneshot.SetOneShotSetRequestableSimpleInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsRequestable` | bool | in |  |
