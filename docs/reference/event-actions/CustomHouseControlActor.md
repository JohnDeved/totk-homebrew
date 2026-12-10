<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: CustomHouseControlActor

## CustomHouseControlActor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventCstmHouseCtrlAddHouseUnitFromRequestToAddHouseUnit` | 4 | `IncreaseOwnHouseUnitNum:bool` `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlClearAllRequestToAddHouseUnit` | 6 | `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlIncreaseAsManyOwnHouseUnitAsGameDataIntValue` | 3 | `GameDataName:string` `HouseUnitType:argument` `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlRegisterHorseToLastAccessedHorseRoom` | 1 | `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlReqDeathAllActorInBldAreaExceptHouseUnit` | 1 | `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlRequestToAddAsManyHouseUnitAsGameDataIntValue` | 25 | `AngleXZ:float` `DesiredColumn:int` `DesiredRow:int` `GameDataName:string` `HouseUnitType:argument` `IsWaitEnd:bool` |
| action | `EventCstmHouseCtrlUnregisterHorseFromLastAccessedHorseRoom` | 3 | `IsAutoIgnition:bool` `IsWaitEnd:bool` `IsWithHarness:bool` |
| action | `EventCstmHouseCtrlUpdateRespawnAreaVacantLotInfo` | 1 | `IsWaitEnd:bool` |
| action | `EventCustomHouseControlCreateSampleUnit` | 1 | `HouseUnitType:argument` `IsWaitEnd:bool` `OffsetPos:float[]` `YAngle:float` |
| action | `EventCustomHouseControlDeleteSampleUnit` | 2 | `IsWaitEnd:bool` |
| action | `EventCustomHouseControlEraseAllHouseUnitInRespawnArea` | 1 | `IsWaitEnd:bool` |
| action | `EventCustomHouseControlEraseHouseUnitAll` | 1 | `IsWaitEnd:bool` |
| action | `EventCustomHouseControlRequestChangeMode` | 3 | `HouseMode:int` `IsWaitEnd:bool` |
| action | `EventTriggerCustomHouseControlCountUsedHouseUnitNum` | 18 | `HouseUnitType:int` |
| action | `EventTriggerParticipateEvent` | 1 |  |
| query | `EventQueryCstmHouseCtrlBranchByUsedHouseUnitNumAllAddGdtInt` | 2 | `ComparisonValue:int` `GameDataName:string` |
| query | `EventQueryCstmHouseCtrlCanPutAddedHouseUnit` | 1 |  |
| query | `EventQueryCstmHouseCtrlCheckIsAnyOtherObjectsInRespawnArea` | 3 |  |
| query | `EventQueryCstmHouseCtrlCheckIsOutSideOfBuildAreaCombinedParts` | 2 |  |
| query | `EventQueryCstmHouseCtrlIsExistHorseInSampleUnit` | 1 |  |
| query | `EventQueryCstmHouseCtrlIsLastRequestToAddHouseUnitSuccessful` | 3 |  |
| query | `EventQueryCstmHouseCtrlIsThereHorseRoomWithHorseInIt` | 1 |  |
| query | `EventQueryCustomHouseControlBranchByUnusedHouseUnitNum` | 36 | `ComparisonValue:int` `HouseUnitType:int` |
| query | `EventQueryCustomHouseControlBranchByUsedHouseUnitNumAll` | 4 | `ComparisonValue:int` |
| query | `EventQueryCustomHouseControlCheckIsAnyHouseUnitStationary` | 2 | `StationaryAngularVelocity:float` `StationaryVelocity:float` |
| query | `EventQueryCustomHouseControlCheckIsAnyOtherObjectsInBuildArea` | 3 |  |
| query | `EventQueryCustomHouseControlCheckIsThereObjectsInHouseUnit` | 1 |  |
| query | `EventQueryCustomHouseControlCheckIsThereObjectsInSampleUnit` | 1 |  |
| query | `EventQueryCustomHouseControlGetCurrentMode` | 1 |  |
