<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Enemy_Dragon_Light_001

## Enemy_Dragon_Light_001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventChangeEnableASPartial` | 1 | `IsEnable:bool` `IsWaitEnd:bool` |
| action | `EventDoNothing` | 1 | `IsWaitEnd:bool` |
| action | `EventDragonBeginRailMove` | 1 |  |
| action | `EventDragonControlHoldingActorVisible` | 2 | `BindBoneName:string` `IsVisible:bool` `IsWaitEnd:bool` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventDragonEndRailMove` | 5 |  |
| action | `EventDragonMoveToRelativeTargetPos` | 3 | `ASName:string` `DecelerationStartDistance:float` `IsAllSlot:bool` `IsWaitEnd:bool` `MoveSpeed:float` `TargetPos:float[]` |
| action | `EventDragonMoveToTargetPos` | 1 | `ASName:string` `DecelerationStartDistance:float` `IsAllSlot:bool` `IsWaitEnd:bool` `MoveSpeed:float` `StopWhenLeave:bool` `TargetPos:float[]` |
| action | `EventDragonRotateFixHorizontal` | 4 |  |
| action | `EventDragonWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| action | `EventGoOffstageForUser` | 3 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventPlayAS` | 29 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTriggerDragonCancelProhibitDropItem` | 2 |  |
| action | `EventTriggerDragonChangeEnableTailBone` | 2 | `IsEnable:bool` |
| action | `EventTriggerDragonRequestCreateHairActor` | 1 |  |
| action | `EventTriggerDragonSetHairVisiblityStep` | 2 | `Step:int` |
| action | `EventTriggerEmitXLink` | 2 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerParticipateEvent` | 5 |  |
| action | `EventTriggerSoundDisableSpMode` | 1 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerSoundEnableSpMode` | 1 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerXLinkFadeByKey` | 1 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventWarpToTargetActor` | 4 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 3 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
