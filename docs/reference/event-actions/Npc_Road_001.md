<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_Road_001

## Npc_Road_001

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 2 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventAIScheduleWarpToAnchorAndSleep` | 1 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToTarget` | 3 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 1 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 48 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerChangeEmotion` | 1 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerParticipateEvent` | 1 |  |
| action | `EventTriggerSetHaveTalked` | 4 | `IsReflectWhenSleep:bool` `value:argument` |
| query | `EventQueryAIScheduleIsBattleEnemy` | 1 |  |
| query | `EventQueryCheckRankOfEnemyAttackedNPC` | 5 |  |
| query | `EventQueryCheckTerrorLevel` | 3 |  |
| query | `EventQueryHaveTalked` | 2 |  |
| query | `EventQueryHorseState` | 2 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 6 |  |
| query | `EventQueryResultOfNPCRescue` | 5 |  |
