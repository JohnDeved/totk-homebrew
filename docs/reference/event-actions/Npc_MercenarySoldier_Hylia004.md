<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Npc_MercenarySoldier_Hylia004

## Npc_MercenarySoldier_Hylia004

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventAIScheduleMoveToAnchor` | 2 | `ASName:string` `ActionType:int` `AnchorType:int` `DesiredGear:int` `ForceIsNotAlignmentWaitPosition:bool` `InstanceName:string` `IsAlignAnchorPos:bool` `IsTurnToAnchorRot:bool` `IsWaitEnd:bool` `WaitCancelPathFinding:bool` |
| action | `EventAIScheduleWarpToAnchor` | 5 | `ActionType:int` `AnchorType:int` `EnableArrivalState:bool` `ForceGetUpDuringSleep:bool` `InstanceName:string` `IsWaitEnd:bool` `ResetArrivalState:bool` |
| action | `EventNPCTurnToTarget` | 3 | `ActorName:string` `Direction:float` `EnableAutomaticallyPlayWaitASAfterTurn:bool` `FaceControlType:int` `InstanceName:string` `IsConfront:bool` `IsReleaseThreaten:bool` `IsWaitEnd:bool` `LookIKParameterVariationName:string` `LookingControllerName:string` `OffsetBase:int` `PosOffset:float[]` `Target:int` `WorldPos:float[]` |
| action | `EventPlayAS` | 24 | `ASName:string` `ForceFadeInFrame:float` `IsAllSlot:bool` `IsAnimeDriven:bool` `IsWaitEnd:bool` `Partial:string` `SlotIdx:int` |
| action | `EventTriggerAIScheduleChangeArrivalAS` | 2 | `ASName:string` |
| action | `EventTriggerAIScheduleChangeTargetInstanceName` | 2 | `Action:int` `InstanceName:string` |
| action | `EventTriggerBalloonMessage` | 2 | `DisplayFrame:int` `IsChallenge:bool` `IsDisplayInTerror:bool` `IsIgnoreDisplayKeepDepth:bool` `MessageID:string` `NotOverriddenByInterestBalloon:bool` |
| action | `EventTriggerChangeAIScheduleEquipState` | 5 | `EquipState:int` |
| action | `EventTriggerChangeEmotion` | 8 | `EmotionType:int` `IsActFaceOnly:bool` |
| action | `EventTriggerLookAtObject` | 2 | `ActorName:string` `Direction:float` `InstanceName:string` `OffsetBase:int` `PosOffset:float[]` `ResetArriveTransformFixed:bool` `Target:int` `WorldPos:float[]` |
| action | `EventTriggerParticipateEvent` | 9 |  |
| action | `EventTriggerRecoverFainted` | 5 |  |
| action | `EventWait` | 8 | `Frames:int` `IsWaitEnd:bool` |
| query | `EventQueryAIScheduleCheckActorAction` | 2 | `AIScheduleState:int` `ActionType:int` |
| query | `EventQueryIsDown` | 3 |  |
