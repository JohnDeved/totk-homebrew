<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_AncientDoctor

## Npc_AncientDoctor

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleWarpToAnchor` | 5 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToObjectGreeting` | 8 | `GreetType:int` `IsWaitEnd:bool` `TurnType:argument` |
| action | `EventNPCTurnToTarget` | 22 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 19 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` |
| action | `EventTalk` | 300 | `ASName:string` `ChangeMstxtForActor:bool` `ChoiceCancelNo:int` `ChoiceDefaultNo:int` `ChoiceLabel1:int` `ChoiceLabel2:int` `ChoiceLabel3:int` `ChoiceLabel4:int` `ChoiceNumber:int` `EndDialogOption:int` `IsAnimeDriven:bool` `IsAnonymous:bool` `IsCloseDialog:bool` `IsNotBecomeSpeaker:bool` `IsNotOpenIfSkipedMostRecent:bool` `IsOverrideStyle:bool` `IsPlayASAllSlot:bool` `IsWaitEnd:bool` `MessageId:string` `NotPlayLipSyncAnim:bool` `OverrideStyle:int` |
| action | `EventTriggerAIScheduleSetIsRequestSetPostTalkTimer` | 5 |  |
| action | `EventTriggerAIScheduleSetKeepPostWaitOnChangeActionSchedule` | 10 |  |
| action | `EventTriggerBalloonMessage` | 2 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerBecomeSpeaker` | 6 |  |
| action | `EventTriggerChangeAIScheduleEquipState` | 1 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 13 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 32 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 6 |  |
| action | `EventTriggerRequestLookAtTheFront` | 6 |  |
| action | `EventTriggerSetHaveTalked` | 7 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventTriggerSetRecentTalkFlag` | 11 | `IsReflectWhenSleep:bool` `value:bool` |
| action | `EventUnequipWeapon` | 7 | `IsWaitEnd:bool` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryHasControllerSet` | 6 |  |
| query | `EventQueryIsOnRecentTalkFlag` | 7 |  |
| query | `EventQueryNeedEquipWeapon` | 7 |  |
