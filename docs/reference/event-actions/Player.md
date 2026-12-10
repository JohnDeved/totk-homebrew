<!-- Made by tools/gen/reference.py from data/game (event_actions.txt): make docs. Not edited by hand. -->

# Event actions: Player

## Player

| Kind | Name | Uses | Parameters |
| --- | --- | --- | --- |
| action | `EventCameraCollisionOffLiftingActor` | 1 |  |
| action | `EventCameraCollisionResetLiftingActor` | 1 |  |
| action | `EventDoNothing` | 32 | `IsWaitEnd:bool` |
| action | `EventGoOffstageForUser` | 199 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsRidingTargetGoOffstage:bool` `IsSleepXLink:bool` `IsWaitEnd:bool` |
| action | `EventPlayerAbyss` | 2 | `InvalidDamage:bool` `IsWaitEnd:bool` |
| action | `EventPlayerCeilingClipper` | 1 | `IsFromUnderGround:argument` `IsWaitEnd:bool` |
| action | `EventPlayerCeilingClipperCancel` | 1 | `IsFromUnderGround:argument` `IsWaitEnd:bool` |
| action | `EventPlayerClimbOff` | 62 | `IsWaitEnd:bool` |
| action | `EventPlayerConversate` | 27 | `EventGreetType:int` `IsWaitEnd:bool` |
| action | `EventPlayerCook` | 3 | `IsWaitEnd:bool` |
| action | `EventPlayerDie` | 2 | `IsWaitEnd:bool` |
| action | `EventPlayerDrown` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerFirstSkyIslandSpecialEvent` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerFreeMove` | 4 | `ASKeyName:string` `AccelerationDistance:float` `DecelerationDistance:float` `InitialVelocity:float` `IsCalcAngularVelocity:bool` `IsKeepAnm:bool` `IsWaitEnd:bool` `Pos:float[]` `PosX:float` `PosY:float` `PosZ:float` `PositionType:int` `RotParam:float` `RotTargetDeg:float` `RotationType:int` `TargetVelocity:float` |
| action | `EventPlayerFreeMoveAnchorForTitleRole` | 1 | `ASKeyName:string` `ASKeyNameSheathed:string` `ASKeyNameWithWeapon:string` `AccelerationDistance:float` `AnchorActorName:string` `AnchorInstanceName:string` `DecelerationDistance:float` `InitialVelocity:float` `IsCalcAngularVelocity:bool` `IsKeepAnm:bool` `IsWaitEnd:bool` `RotParam:float` `RotTargetDeg:float` `RotationType:int` `TargetVelocity:float` |
| action | `EventPlayerGlide` | 9 | `ASCommand:string` `IsWaitEnd:bool` |
| action | `EventPlayerGrabHand` | 1 | `ActorName:string` `FinishCount:float` `InstanceName:string` `IsWaitEnd:bool` `TargetOffsetPos:float[]` `TargetOffsetRotY:float` |
| action | `EventPlayerHorseGetOff` | 197 | `IsWaitEnd:bool` |
| action | `EventPlayerLaunch` | 3 | `ActorName:string` `EndAnmName:string` `InstanceName:string` `IsWaitEnd:bool` `MoveAnmName:string` `ReachFrame:float` `WorldOffset:float[]` |
| action | `EventPlayerLaunchFromWhirlpools` | 2 | `ActorName:string` `EndAnmName:string` `InstanceName:string` `IsWaitEnd:bool` `MoveAnmName:string` `ReachFrame:float` |
| action | `EventPlayerLiftInstantly` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventPlayerMasterSwordSpecialEvent` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerMove` | 13 | `DecSpeedDistance:float` `IsWaitEnd:bool` `MoveSpeed:float` `WorldPos:float[]` `WorldPosX:float` `WorldPosY:float` `WorldPosZ:float` |
| action | `EventPlayerMoveToAnchor` | 18 | `AnchorActorName:string` `AnchorInstanceName:string` `DecSpeedDistance:float` `IsWaitEnd:bool` `MoveSpeed:float` |
| action | `EventPlayerOffMotionTypeStatic` | 28 |  |
| action | `EventPlayerOffStopMode` | 25 |  |
| action | `EventPlayerOffSurfaceVelocityFloatWater` | 6 |  |
| action | `EventPlayerOnMotionTypeStatic` | 30 |  |
| action | `EventPlayerOnStopMode` | 34 | `StopAnm:bool` |
| action | `EventPlayerOnSurfaceVelocityFloatWater` | 6 |  |
| action | `EventPlayerParasailGlide` | 2 | `DoSleep:bool` `IsWaitEnd:bool` |
| action | `EventPlayerPlayASForFlowchart` | 1788 | `ASCommand:string` `ClothWarpMode:int` `ForceFadeFrame:float` `IsAllSlot:bool` `IsWaitEnd:bool` `KeepOneTimeAnm:bool` `UseAnmDriven:bool` |
| action | `EventPlayerPostAbyss` | 3 | `IsNoOffset:bool` `IsWaitEnd:bool` |
| action | `EventPlayerRecycle` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerRideControlStick` | 3 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventPlayerRideDragon` | 5 | `ASCommand:string` `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventPlayerRideRobot` | 1 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` |
| action | `EventPlayerRideSunazarashi` | 3 | `IsWaitEnd:bool` |
| action | `EventPlayerSavePrincess` | 2 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `ReachFrame:float` `TargetOffsetPos:float[]` `TargetOffsetRotY:float` |
| action | `EventPlayerSetHeadArmorInvisible` | 8 | `Flag:bool` |
| action | `EventPlayerStainCarryWait` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerStainWait` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerStopInAir` | 89 | `EnableCalcAnm:bool` `IsWaitEnd:bool` |
| action | `EventPlayerSweepAround` | 5 | `IsWaitEnd:bool` |
| action | `EventPlayerSwitchEquipment` | 16 | `DisarmBow:bool` `DisarmHeadGear:bool` `DisarmLowerArmor:bool` `DisarmShield:bool` `DisarmUpperArmor:bool` `DisarmWeapon:bool` `EquipmentArrowName:string` `EquipmentBowName:string` `EquipmentHeadGearName:string` `EquipmentLowerArmorName:string` `EquipmentShieldName:string` `EquipmentUpperArmorName:string` `EquipmentWeaponName:string` `IsWaitEnd:bool` |
| action | `EventPlayerTalk` | 149 | `HelloType:int` `IsWaitEnd:bool` |
| action | `EventPlayerTurnAndLook` | 919 | `ActorName:string` `Direction:float` `InstanceName:string` `IsWaitEnd:bool` `KeepTalkWait:bool` `OffsetBase:int` `PosOffset:float[]` `Target:int` `TurnFaceControlType:int` `WorldPos:float[]` |
| action | `EventPlayerTurnAndLookLastDoActor` | 4 | `IsWaitEnd:bool` `PosOffset:float[]` `TurnFaceControlType:int` |
| action | `EventPlayerTurnAndLookNow` | 20 | `ActorName:string` `Direction:float` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PosOffset:float[]` `Target:int` `TurnFaceControlType:int` `WorldPos:float[]` |
| action | `EventPlayerTurnCameraFront` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerUnequip` | 231 | `IsWaitEnd:bool` |
| action | `EventPlayerUpdateEquip` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerWait` | 223 | `IsWaitEnd:bool` |
| action | `EventPlayerWarpSafePos` | 1 | `IsWaitEnd:bool` |
| action | `EventPlayerWarpToGameDataSafePos` | 4 | `IsWaitEnd:bool` `SafePosGameDataVector3:string` `TargetPosGameDataVector3:string` `UseDemoWait:bool` |
| action | `EventPlayerWarpToNearAnchor` | 235 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `UseDemoWait:bool` |
| action | `EventPlayerWarpToNearAnchorWithRidableActor` | 83 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `UseDemoWait:bool` |
| action | `EventPlayerWarpToStarterLinkAnchor` | 133 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `NotChangeRot:bool` `UseDemoWait:bool` |
| action | `EventPlayerWarpToTargetActor` | 102 | `ActorName:string` `InstanceName:string` `IsWaitEnd:bool` `OffsetBase:int` `PositionOffset:float[]` `TargetActorKind:int` `UseDemoWait:bool` `YAngle:float` |
| action | `EventPlayerWarpToTargetActorAndOnGround` | 4 | `ActorName:string` `InstanceName:string` `IsIncludeWater:bool` `IsWaitEnd:bool` `OffsetBase:int` `OffsetY:float` `PositionOffset:float[]` `TargetActorKind:int` `UseDemoWait:bool` `YAngle:float` |
| action | `EventPlayerWarpToTargetPosAndRot` | 245 | `IsWaitEnd:bool` `Position:float[]` `UseDemoWait:bool` `YAngle:float` |
| action | `EventPlayerZonauSpecialEvent` | 1 | `IsWaitEnd:bool` |
| action | `EventTriggerBuffTemporaryDisable` | 1 |  |
| action | `EventTriggerCancelEquipmentUserRequestCreateEquipment` | 2 |  |
| action | `EventTriggerClearModelBindAndDependency` | 14 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerCopyMaxLifeToGameDataForSpecialEvent` | 1 | `GameDataName:string` |
| action | `EventTriggerCopyRealLifeToGameDataForSpecialEvent` | 2 | `GameDataName:string` `IsRealLife:bool` |
| action | `EventTriggerCopyStaminaToGameDataForSpecialEvent` | 2 |  |
| action | `EventTriggerDyeCurrentEquipArmor` | 2 |  |
| action | `EventTriggerEmitXLink` | 95 | `ELinkKey:string` `SLinkKey:string` |
| action | `EventTriggerEquipmentUserRequestChangeState` | 36 | `DynamicEquipmentSlot:int` `EquipmentState:int` |
| action | `EventTriggerEquipmentUserRequestCreateEquipmentIfUnequipped` | 2 | `AttachmentName:string` `DynamicEquipmentState:int` `EquipmentActorName:argument` `IsPushedPouchAndSpecifiedEquipIndex:bool` |
| action | `EventTriggerEquipmentUserRequestCreateStaticEquipment` | 1 | `AttachmentName:string` `DynamicEquipmentState:int` `EffectType:int` `EffectValue:int` `EquipmentActorName:string` |
| action | `EventTriggerEquipmentUserRequestSetVisible` | 10 | `DynamicEquipmentSlot:int` `IsVisible:argument` |
| action | `EventTriggerEquipmentUserRequestStaticEquipmentSetVisible` | 7 | `IsVisible:argument` `StaticEquipmentSlot:int` |
| action | `EventTriggerHealLifeMax` | 1 |  |
| action | `EventTriggerHealStaminaMax` | 10 |  |
| action | `EventTriggerModelBindWithDependency` | 14 | `ActorName:string` `BoneName:string` `InstanceName:string` `RotOffset:float[]` `TransOffset:float[]` |
| action | `EventTriggerParticipateEvent` | 201 |  |
| action | `EventTriggerPlayerClimbOff` | 13 |  |
| action | `EventTriggerPlayerGetOff` | 21 |  |
| action | `EventTriggerPlayerGoOffstageCouplerWithCombinedActor` | 1 | `ExecuteSetSpeedZeroEveryFrame:bool` `IsSleepXLink:bool` `IsVisibleHorse:bool` |
| action | `EventTriggerPlayerLookAtObject` | 501 | `ActorName:string` `Direction:float` `InstanceName:string` `PosOffset:float[]` `Target:int` `TurnFaceControlType:int` `WorldPos:float[]` |
| action | `EventTriggerPlayerRequestFallLiftActor` | 9 |  |
| action | `EventTriggerPlayerRequestGlide` | 9 |  |
| action | `EventTriggerPlayerRequestGravityPushForce` | 1 |  |
| action | `EventTriggerPlayerRequestKeepCrouch` | 3 |  |
| action | `EventTriggerPlayerRequestKeepLifting` | 24 |  |
| action | `EventTriggerPlayerRequestLookAtTheFront` | 32 |  |
| action | `EventTriggerPlayerRequestLookAtTheFrontLock` | 195 |  |
| action | `EventTriggerPlayerRequestNoAnmDie` | 2 |  |
| action | `EventTriggerPlayerRequestParasail` | 10 |  |
| action | `EventTriggerPlayerRequestScope` | 1 | `RequestEndEvent:bool` |
| action | `EventTriggerPlayerResetBoneControl` | 7 | `Type:int` |
| action | `EventTriggerPlayerRideRobot` | 1 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerPlayerSetMaxStamina` | 1 | `MaxStamina:float` |
| action | `EventTriggerPlayerSetModelWarpEffect` | 7 | `FadeFrame:float` `WarpEffectSetType:int` |
| action | `EventTriggerPlayerSetStickScaleFrame` | 1 | `Frame:float` `Scale:float` |
| action | `EventTriggerPlayerWarpToNearAnchorWithRidableActor` | 3 | `ActorName:string` `InstanceName:string` |
| action | `EventTriggerRemoveBreakLifeAll` | 9 |  |
| action | `EventTriggerRemoveBreakLifeAllAndHealMax` | 8 |  |
| action | `EventTriggerRequestFullWet` | 7 |  |
| action | `EventTriggerReserveEquipmentUserRequestCreateEquipment` | 1 |  |
| action | `EventTriggerSetExtraLifeLeaveExcess` | 8 | `ExtraLife:int` |
| action | `EventTriggerSetExtraOrderInput` | 3 | `ExtraOrder:int` |
| action | `EventTriggerSetExtraStaminaLeaveExcess` | 8 | `ExtraStamina:int` |
| action | `EventTriggerSetLifeForNakedDungeon` | 3 | `ChangeType:int` |
| action | `EventTriggerSetLifeForVSDragon` | 1 | `GameDataName:string` |
| action | `EventTriggerSetMaxLife` | 1 | `MaxLife:int` |
| action | `EventTriggerSoundDisableSpMode` | 7 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerSoundEnableSpMode` | 6 | `ActorSoundSpMode:int` `FadeTime:float` |
| action | `EventTriggerXLinkFadeByKey` | 27 | `ELinkKey:string` `IsKill:bool` `SLinkKey:string` |
| action | `EventWait` | 118 | `Frames:int` `IsWaitEnd:bool` |
| action | `EventWaitColorVariationChangeFinishedEquipment` | 2 | `IsWaitEnd:bool` |
| action | `EventWaitCreationFinishedEquipment` | 11 | `IsWaitEnd:bool` |
| action | `EventWarpOnGround` | 22 | `IsIncludeWater:bool` `IsWaitEnd:bool` `OffsetY:float` `UseDemoWait:bool` |
| action | `SetClothConstraintTypeForOunce` | 5 | `IsWaitEnd:bool` `Type:int` |
| query | `EventQueryCheckContactPlayer` | 2 |  |
| query | `EventQueryCheckIsEquippedDynamicEquipment` | 8 | `DynamicEquipmentSlot:int` |
| query | `EventQueryCheckPlayerAbyssType` | 4 | `AbyssType:int` |
| query | `EventQueryCheckPlayerState` | 576 | `State:int` |
| query | `EventQueryChkAttachmentActorTypeOfActorAttachedToEquippedShield` | 2 | `AttachmentActorType:int` |
| query | `EventQueryCurrentLife` | 5 | `Value:int` |
| query | `EventQueryEquipWeaponAttachmentActor` | 34 | `ActorFileName:string` `EquipmentSlot:int` |
| query | `EventQueryEquipWeaponSlotType` | 5 |  |
| query | `EventQueryEquipmentHasShieldEquipped` | 4 |  |
| query | `EventQueryIfActorAttachedToEquippedShieldHasSlipperinessTag` | 1 |  |
| query | `EventQueryIsAnyOfSlotNotEquip` | 1 |  |
| query | `EventQueryIsEquipArmor` | 188 | `ArmorName:string` `ArmorSlot:int` |
| query | `EventQueryIsEquipWeapon` | 39 | `WeaponName:string` `WeaponSlot:int` |
| query | `EventQueryIsEquipentAttachmentExist` | 2 | `EquipmentSlot:int` |
| query | `EventQueryIsOwnedHorseNear` | 23 | `Distance:float` |
| query | `EventQueryIsReserveEquipmentUserRequestCreateEquipment` | 4 |  |
| query | `EventQueryPlayerCancelCeilingClipper` | 2 |  |
| query | `EventQueryPlayerCheckRideHorse` | 224 | `ActorFileName:string` `IsRidingAny:bool` `Type:int` |
| query | `EventQueryPlayerEquipArmorSeries` | 616 | `CheckHead:bool` `CheckLower:bool` `CheckSeries:string` `CheckUpper:bool` |
| query | `EventQueryPlayerEquipLowerArmor` | 1 |  |
| query | `EventQueryPlayerMaxEnergy` | 2 |  |
| query | `EventQueryPlayerMaxLife` | 12 | `Value:int` |
