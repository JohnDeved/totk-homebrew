<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: HiddenKorok_EventStarter

## HiddenKorok_EventStarter

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventDoNothing` | 1 | `IsWaitEnd:bool` |
| action | `EventHiddenKorokWaitInPlayEvent` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayAS` | 4 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTriggerAppearHiddenKorok` | 1 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 1 | `EquipState:int` |
| action | `EventTriggerEmitXLink` | 1 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerHiddenKorokTurnToPlayer` | 1 |  |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventTriggerRequestRelocateRoundHiddenKorok` | 1 |  |
| action | `EventTriggerSetAppearOwnGameData` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 1 | `IsReflectWhenSleep:bool` `value:bool` |
| query | `EventQueryHiddenKorokHideType` | 1 | `HideType:int` |
| query | `EventQueryHiddenKorokIsWaitInPlayEvent` | 1 |  |
| query | `EventQueryHiddenKorokPlacementType` | 3 |  |
