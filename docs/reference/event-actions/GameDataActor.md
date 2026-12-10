<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: GameDataActor

## GameDataActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDoNothing` | 1 | `IsWaitEnd:bool` |
| action | `EventTriggerAddOrSubGameDataFloat` | 8 | `GameDataName:string` `Index:int` `Value:float` |
| action | `EventTriggerAddOrSubGameDataInt` | 193 | `GameDataName:string` `Index:int` `Value:int` |
| action | `EventTriggerCalcAndWriteCaveMasterMedalNum` | 1 | `AllNumGameData:string` `DefeatNumGameData:string` `DependenceLocation:string` `RestNumGameData:string` |
| action | `EventTriggerCalcAndWriteCaveWellNum` | 1 | `AllNumGameData:string` `VisitNumGameData:string` |
| action | `EventTriggerCopyGameDataFloat` | 10 | `DstGameDataIndex:int` `DstGameDataName:string` `SrcGameDataIndex:int` `SrcGameDataName:string` |
| action | `EventTriggerCopyGameDataInt` | 72 | `DstGameDataIndex:int` `DstGameDataName:string` `SrcGameDataIndex:int` `SrcGameDataName:string` |
| action | `EventTriggerCopyGameDataString64` | 3 | `DstGameDataName:string` `Index:int` `SrcGameDataName:string` `SrcIndex:argument` |
| action | `EventTriggerExcludeNextTalkChoice` | 182 | `ChoiceExcludeGameData1:string` `ChoiceExcludeGameData2:string` `ChoiceExcludeGameData3:string` `ChoiceExcludeGameData4:string` `ChoiceExcludeGameData5:string` `IsInvertGameData1:bool` `IsInvertGameData2:bool` `IsInvertGameData3:bool` `IsInvertGameData4:bool` `IsInvertGameData5:bool` |
| action | `EventTriggerMultiplyGameDataInt` | 2 | `GameDataNameA:string` `GameDataNameB:string` `GameDataNameC:string` |
| action | `EventTriggerSetDayTimeStruct` | 7 | `GameDataName:string` |
| action | `EventTriggerSetEquipShoulderBeltGameData` | 3 | `IsDisp:bool` |
| action | `EventTriggerSetEquipWaistBeltGameData` | 3 | `IsDisp:bool` |
| action | `EventTriggerSetGameDataBool` | 5745 | `GameDataName:string` `Index:int` `Value:bool` |
| action | `EventTriggerSetGameDataEnum` | 47 | `GameDataName:string` `Index:int` `Value:string` |
| action | `EventTriggerSetGameDataFloat` | 9 | `GameDataName:string` `Index:int` `Value:float` |
| action | `EventTriggerSetGameDataInt` | 342 | `GameDataName:string` `Index:int` `Value:int` |
| action | `EventTriggerSetGameDataString64` | 18 | `GameDataName:string` `Index:int` `Value:string` |
| action | `EventTriggerSubGameDataInt` | 8 | `GameDataA:string` `GameDataB:string` |
| action | `EventWait` | 10 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryBranchByDyeColor` | 3 |  |
| query | `EventQueryCheckElapsedTime` | 3 | `ElapsedHour:int` `GameDataName:string` |
| query | `EventQueryCheckHaveTalked` | 3 | `ActorName:string` |
| query | `EventQueryCheckIsGet` | 107 | `ActorName:string` |
| query | `EventQueryCompareGameDataFloat` | 21 | `GameDataA:string` `GameDataB:string` `Operator:int` |
| query | `EventQueryCompareGameDataInt` | 110 | `GameDataA:string` `GameDataB:string` `Operator:int` |
| query | `EventQueryGameDataIntBranch` | 23 | `GameDataName:string` |
| query | `EventQueryHavePlayedEvent` | 70 | `EventName:string` |
| query | `EventQueryIsDefeatCaveMaster` | 35 | `Location:string` |
| query | `EventQueryIsEmptyGameDataString64` | 1 | `GameDataName:string` `Index:int` |
| query | `EventQueryIsGameDataBool` | 5601 | `GameDataName:string` `Index:int` |
| query | `EventQueryIsGameDataBoolExp` | 2673 | `GameDataName:string` |
| query | `EventQueryIsGameDataEnum` | 187 | `GameDataName:string` `Index:int` `Value:string` |
| query | `EventQueryIsGameDataFloat` | 42 | `GameDataName:string` `Index:int` `Value:float` |
| query | `EventQueryIsGameDataInt` | 682 | `GameDataName:string` `Index:int` `Value:int` |
| query | `EventQueryIsGameDataString64` | 145 | `GameDataName:string` `Index:int` `Value:string` |
| query | `EventQueryIsTitleMuralEnable` | 1 |  |
| query | `EventQueryMiniGameBallBringDisappearReason` | 11 | `GdDisappearReason:string` |
| query | `EventQueryNpcGardenCurrentState` | 6 | `GdNpcGardenCurrentState:string` |
| query | `EventQueryNpcGardenGrowthProgress` | 3 | `GdNpcGardenInfo:string` |
| query | `EventQueryNpcGardenIsSameCrop` | 1 | `GdNpcGardenInfo:string` |
