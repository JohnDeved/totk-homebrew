<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: LastRiddenAnimal_ForEvent

## LastRiddenAnimal_ForEvent

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDoNothing` | 1 | `IsWaitEnd:bool` |
| action | `EventGoOffstageCouplerWithCombinedActor` | 10 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsSleepXLink:bool` `IsVisibleHorse:bool` `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 25 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventHorseConnectCouplerTo` | 1 | `AliasEntity:int` `IsWaitEnd:bool` `PivotPosLocal:float[]` `TargetActorInstanceName:string` `TargetActorName:string` |
| action | `EventHorseDisconnectCouplerFrom` | 2 | `IsWaitEnd:bool` `IsWaitForComplete:bool` |
| action | `EventHorseEquipHorseTack` | 1 | `Actor:string` `HorseTack:int` `IsWaitEnd:bool` |
| action | `EventHorseEquipHorseTackFromGameData` | 4 | `GameDataKey:string` `HorseTackType:int` `IsWaitEnd:bool` |
| action | `EventHorseWarpToNearAnchor` | 20 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventResetChemicalStateNeutral` | 2 | `IsWaitEnd:bool` |
| action | `EventTriggerBackToStageCouplerWithCombinedActor` | 3 |  |
| action | `EventTriggerGoOffstageCouplerWithCombinedActor` | 3 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsSleepXLink:bool` `IsVisibleHorse:bool` |
| action | `EventTriggerRequestRideMe` | 2 | `RidingMode:int` `SeatIndex:int` `TargetActorInstanceName:string` `TargetActorName:string` |
| action | `EventTriggerSetHorseTackNameToGameData` | 1 | `GameDataKey:string` `HorseTackType:int` |
| action | `EventWait` | 2 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWaitState` | 9 | `HasToCue:bool` `IsAngryEnable:bool` `IsEatEnable:bool` `IsLoveEnable:bool` `IsNoMorph:bool` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 10 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryHorsePower` | 1 |  |
| query | `EventQueryRidableIsRidden` | 17 | `IsCheckRiderType:bool` `RiderType:int` |
