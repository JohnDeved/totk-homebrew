<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_MercenarySoldier_Hylia002

## Npc_MercenarySoldier_Hylia002

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToAnchor` | 5 | `ASName:string` `ActionType:int` `AnchorType:int` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` `WaitCancelPathFinding:bool` |
| action | `EventAIScheduleWarpToAnchor` | 7 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToTarget` | 6 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 41 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` `SlotIdx:int` |
| action | `EventTriggerAIScheduleChangeArrivalAS` | 4 | `ASName:string` |
| action | `EventTriggerAIScheduleChangeTargetInstanceName` | 6 | `Action:int` `InstanceName:string` |
| action | `EventTriggerBalloonMessage` | 2 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 7 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 11 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 5 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 15 |  |
| action | `EventTriggerRecoverFainted` | 6 |  |
| action | `EventWait` | 11 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryAIScheduleCheckActorAction` | 3 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryIsDown` | 8 |  |
