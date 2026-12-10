<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: PouchSystemActor

## PouchSystemActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventTriggerAddOrRemovePouchContent` | 134 | `Actor:string` `AttachmentActor:string` `EffectType:int` `EffectValue:int` `IsEquipDIrect:bool` `IsSetOnlyEquipIndex:bool` `Num:int` |
| action | `EventTriggerAddOrRemovePouchContentByGameData` | 1 | `GameDataName:argument` `Num:int` |
| action | `EventTriggerAddOrRemovePouchContentWithNumGameData` | 2 | `Actor:string` `IsReverse:bool` `NumGameData:string` |
| action | `EventTriggerChangePouch` | 6 | `ChangeType:int` |
| action | `EventTriggerClearPouch` | 5 | `ClearType:int` |
| action | `EventTriggerConversionPouchContentAll` | 1 |  |
| action | `EventTriggerExpandPouch` | 3 | `PouchCategory:int` |
| action | `EventTriggerRemoveFoodFromPouch` | 2 | `Actor:string` `Effect:int` |
| action | `EventTriggerRemovePouchContentAll` | 11 | `Actor:string` |
| action | `EventTriggerRemovePouchContentInEquip` | 8 | `Actor:string` `IsExcludeAttached:bool` `RemoveNum:int` |
| action | `EventTriggerSetNeedKorokNutsNumToGameDataInt` | 1 | `GameDataInt:string` `PouchCategory:argument` |
| action | `EventTriggerSetSageSoulSummonOn` | 2 | `ActorName:argument` |
| query | `EventQueryCanAddToPorch` | 254 | `Actor:string` `Num:int` |
| query | `EventQueryCanAddToPorchByGameData` | 6 | `GameDataForActorName:string` `Num:int` |
| query | `EventQueryCheckHasManifactureArmor` | 3 |  |
| query | `EventQueryCheckPouchContentCategory` | 5 | `ActorName:argument` |
| query | `EventQueryCheckSellResult` | 3 |  |
| query | `EventQueryHasDyeMaterial` | 1 |  |
| query | `EventQueryHasDyeableArmor` | 4 |  |
| query | `EventQueryHasDyedArmor` | 1 |  |
| query | `EventQueryHasMaterialToDyeInSelectedColor` | 1 |  |
| query | `EventQueryHasPouchContentByCategory` | 24 | `Category:int` `Count:int` |
| query | `EventQueryIsAutoBuilderDraft` | 1 | `ActorName:argument` |
| query | `EventQueryIsEquippedWithDyeableArmor` | 1 |  |
| query | `EventQueryIsEquippedWithDyedArmor` | 8 |  |
| query | `EventQueryIsExistInPouch` | 396 | `Actor:string` `IsExcludeAttached:bool` `IsExcludeAttachment:bool` `Num:int` |
| query | `EventQueryIsExistInPouchForFood` | 26 | `Actor:string` `Effect:int` `Num:int` |
| query | `EventQueryIsExistInPouchForNpcGarden` | 1 | `GrowActorName:string` |
| query | `EventQueryIsExistInPouchWithNumGameData` | 4 | `Actor:string` `NumGameData:string` |
| query | `EventQueryIsKorokNuts` | 3 | `ActorName:argument` |
| query | `EventQueryIsMasterSword` | 1 | `ActorName:argument` |
| query | `EventQueryIsMaxEnergyUpPouchContent` | 1 | `ActorName:argument` |
| query | `EventQueryIsMaxLifeUpPouchContent` | 2 | `ActorName:argument` |
| query | `EventQueryIsMaxStaminaUpPouchContent` | 1 | `ActorName:argument` |
| query | `EventQueryIsNotPushPouchContent` | 2 | `ActorName:argument` |
| query | `EventQueryIsNotPushPouchContentByGameData` | 1 | `GameDataName:argument` |
| query | `EventQueryIsPouchContent` | 121 | `ActorName:string` |
| query | `EventQueryIsPouchContentForCooking` | 68 | `Number:int` |
| query | `EventQueryIsPouchExpandNumMax` | 18 | `PouchCategory:int` |
| query | `EventQueryIsRupee` | 1 | `ActorName:argument` |
| query | `EventQueryIsSageSoul` | 2 | `ActorName:argument` |
| query | `EventQueryIsSmallKey` | 2 | `ActorName:argument` |
| query | `EventQueryIsSpiritOrb` | 3 | `ActorName:argument` |
| query | `EventQueryIsTreasureMap` | 1 | `ActorName:argument` |
| query | `EventQueryIsTreasureMapContentAlreadyGet` | 1 | `ActorName:argument` |
