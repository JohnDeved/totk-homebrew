<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: AsbObj_BalloonEnvelopeBase_A_03

## AsbObj_BalloonEnvelopeBase_A_03

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventTriggerCombinedActorConnectBondImmediate` | 1 | `ActorName:string` `InstanceName:string` `OtherPos:float[]` |
| action | `EventTriggerCombinedActorDeleteExcept` | 1 | `InstanceName:string` |
| action | `EventTriggerErasePauseMask` | 13 |  |
| action | `EventTriggerParticipateEvent` | 1 |  |
| action | `EventTriggerPhysicsSetLinearAndAngularVelocityZero` | 1 |  |
| action | `EventTriggerPushPauseMask` | 12 | `IsCloth:bool` `IsFrameEndCalc:bool` `IsPhysics:bool` |
| action | `EventTriggerRequestChemicalRequestExtinguish` | 1 | `IsRequestToAllCombinedActors:bool` |
| action | `EventTriggerRequestChemicalRequestIgnite` | 1 |  |
| action | `EventWarpToHomeMatrix` | 1 | `IsWaitEnd:bool` |
| action | `EventWarpToSpecifyMatrixWithCombinedActor` | 3 | `IsWaitEnd:bool` `Pos:float[]` `RotAngle:float` `RotAxis:int` |
| action | `EventWarpToTargetPosAndRot` | 1 | `IsWaitEnd:bool` `Position:float[]` `YAngle:float` |
| query | `EventQueryActorIsRotYTiltOverAngle` | 2 | `Angle:float` |
| query | `EventQueryCheckNoObjectDirY` | 1 | `Length:float` `Offest:float[]` `Radius:float` |
| query | `EventQueryChemicalIsBurning` | 2 |  |
| query | `EventQueryConnectedByBondConstraint` | 5 | `ActorName:string` `AdjustPointIndexSelf:int` `AdjustPointIndexTarget:int` `IsCheckAdjustPoint:bool` `IsLimitActor:bool` |
| query | `EventQueryWarpToSafeSpaceWithCombinedActor` | 1 | `BasePos:float[]` `BaseRot:float[]` `EndHeightOffset:float` `IsEnableFailDelete:bool` `IsEnableHitPlayer:bool` `StartHeightOffset:float` |
