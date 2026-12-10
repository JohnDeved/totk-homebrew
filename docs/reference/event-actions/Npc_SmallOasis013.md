<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_SmallOasis013

## Npc_SmallOasis013

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 1 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventGoOffstageForUser` | 2 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventPlayAS` | 3 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 9 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerBalloonMessage` | 3 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerEmitXLink` | 1 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerForceSetRecentTalkFlag` | 1 | `value:bool` |
| action | `EventTriggerHealLifeMax` | 1 |  |
| action | `EventTriggerParticipateEvent` | 1 |  |
| action | `EventTriggerRecoverFainted` | 1 |  |
| action | `EventTriggerRequestLookAtTheFront` | 1 |  |
| action | `EventWait` | 1 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWarpToTargetActor` | 2 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `YAngle:float` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryIsOnRecentTalkFlag` | 1 |  |
