<!-- Made by tools/gen/reference.py from data/game (enums.txt): make docs. Not edited by hand. -->

# The game's enums

Each takes its members' names where the API takes it (`game.enum.<Name>.<Member>`, a native's or node's
enum argument by name). Game data's own enums (1967) are with their values:
[game data](gamedata/README.md).

## ActionVerb

`None` = 0, `Walk` = 1, `WalkBackwards` = 2, `Strafe` = 3, `Run` = 4, `Glide` = 5, `Floating` = 6, `Fly` = 7, `SideStep` = 8, `BackStep` = 9, `BackFlip` = 10, `Flee` = 11, `Crouch` = 12, `Jump` = 13, `WallSlip` = 14, `WallJump` = 15, `JumpToCeiling` = 16, `JumpOffCeiling` = 17, `WaterDive` = 18, `AirDive` = 19, `GuideDive` = 20, `TurnAround` = 21, `Turn` = 22, `Warp` = 23, `Ride` = 24, `RideRobot` = 25, `RideDragon` = 26, `RideJump` = 27, `GetOff` = 28, `GetOffRobot` = 29, `Surf` = 30, `Wakeboarding` = 31, `Land` = 32, `Fall` = 33, `SlippingDown` = 34, `Slide` = 35, `SlideLand` = 36, `Dance` = 37, `Sleep` = 38, `Eat` = 39, `Wait` = 40, `GetAngry` = 41, `PreLift` = 42, `Lift` = 43, `Carry` = 44, `PutCarriedObject` = 45, `Throw` = 46, `ThrowWeapon` = 47, `Manipulate` = 48, `Put` = 49, `Do` = 50, `Discover` = 51, `Scope` = 52, `TakingPhoto` = 53, `Observe` = 54, `PickUp` = 55, `HangingFlight` = 56, `Drawn` = 57, `Sheathed` = 58, `UseBow` = 59, `UseTool` = 60, `UseSpecialPower` = 61, `DebugMove` = 62, `CrouchMove` = 63, `CrouchStep` = 64, `LockOnWait` = 65, `LockOnMove` = 66, `Charge` = 67, `Clamber` = 68, `DashUp` = 69, `Climb` = 70, `ClimbLadder` = 71, `Hover` = 72, `HoverTurn` = 73, `HoverMove` = 74, `HoverDiscover` = 75, `HoverObserve` = 76, `HoverUseTool` = 77, `HoverLookAround` = 78, `HoverNotice` = 79, `HoverProvoke` = 80, `HoverWasteTime` = 81, `Creep` = 82, `CreepWalk` = 83, `CreepRun` = 84, `LookAround` = 85, `Search` = 86, `Notice` = 87, `Talk` = 88, `Listen` = 89, `Whistle` = 90, `Uproar` = 91, `WasteTime` = 92, `Provoke` = 93, `ParasailGlide` = 94, `AnimalGlide` = 95, `WaterfallClimbing` = 96, `Swim` = 97, `StandUp` = 98, `BreakFrozen` = 99, `AIScheduleBehavior` = 100, `Arrive` = 101, `Cower` = 102, `GetUp` = 103, `JumpOut` = 104, `Hide` = 105, `Dive` = 106, `QuickDive` = 107, `Appear` = 108, `Disappear` = 109, `SageSkillAwake` = 110, `SageSkillUse` = 111, `SageJumpSuper` = 112, `SageJumpSuperEnd` = 113, `PrepareWeapon` = 114, `CowerTurn` = 115, `Rolling` = 116, `Transform` = 117, `Vanish` = 118, `Summon` = 119, `Parry` = 120, `Stop` = 121, `OpenDoor` = 122, `TakeOff` = 123, `Landing` = 124, `Inhale` = 125, `PreparatoryOperation01` = 126, `PreparatoryOperation02` = 127, `PreparatoryOperation03` = 128, `BasicAttack` = 129, `LargeAttack` = 130, `JumpAttack` = 131, `RideJumpAttack` = 132, `RushAttack` = 133, `SpinAttack` = 134, `DodgeAttack` = 135, `ChargeAttack` = 136, `DashAttack` = 137, `RangedAttack` = 138, `RangedLargeAttack` = 139, `SneakAttack` = 140, `ThrustAttack` = 141, `HoverBasicAttack` = 142, `HoverRangedAttack` = 143, `JustAvoidAttack` = 144, `OrderAttack` = 145, `MoveAttack` = 146, `DisturbanceAttack` = 147, `SpecialAttack01` = 148, `SpecialAttack02` = 149, `SpecialAttack03` = 150, `InterruptSmallHit` = 151, `InterruptMediumHit` = 152, `InterruptHugeHit` = 153, `InterruptSmash` = 154, `InterruptStealthHit` = 155, `InterruptWeakPointHit` = 156, `InterruptCriticalHit` = 157, `InterruptHelmetHit` = 158, `InterruptDie` = 159, `InterruptGuard` = 160, `InterruptGuardAndRiposte` = 161, `InterruptGuardBreak` = 162, `InterruptGuardBreakShieldDrop` = 163, `InterruptGuardJustRepelled` = 164, `InterruptGuardJustRepelledWeaponDrop` = 165, `InterruptRepelled` = 166, `InterruptCombust` = 167, `InterruptFrozen` = 168, `InterruptParalyze` = 169, `InterruptGust` = 170, `InterruptWet` = 171, `InterruptLightChemical` = 172, `InterruptFall` = 173, `InterruptBigFall` = 174, `InterruptFallDamage` = 175, `InterruptAbyssFall` = 176, `InterruptDrown` = 177, `InterruptStruggle` = 178, `InterruptWaitForEventStart` = 179, `InterruptSpecialPower` = 180, `InterruptEaten` = 181, `Call` = 182, `InterruptThrown` = 183, `InterruptThrownToOnGround` = 184, `HornAttack` = 185, `TurnJump` = 186, `InterruptStrongFallDamage` = 187, `InterruptDown` = 188, `InterruptFrozenBreak` = 189, `MeanderRun` = 190, `WaterJump` = 191, `Dash` = 192, `FollowMove` = 193, `PreparePopup` = 194, `LeftHandAttack` = 195, `ThrowAwayShield` = 196, `Entrust` = 197, `CircleMove` = 198, `RideSled` = 199, `AttachChemical` = 200, `Recover` = 201, `Demoralized` = 202, `PreLaunch` = 203, `ConsecutiveAttack` = 204, `DrawnBow` = 205, `Surprise` = 206, `Struggle` = 207, `ForceDismount` = 208, `LockOnFrontMove` = 209, `LockOnBackMove` = 210, `FastStrafe` = 211, `QuickTurn` = 212, `InterruptThrowAwayShield` = 213, `Sit` = 214, `Stand` = 215, `WakeUp` = 216, `SearchUp` = 217, `LookSky` = 218, `HoverDash` = 219, `CancelSleep` = 220, `FollowSpecial` = 221, `InterruptFallFromRidable` = 222, `InterruptBrokenArmor` = 223, `InterruptReleaseMagic` = 224, `InterruptConfusion` = 225, `WarpAvoid` = 226, `FrozenInIce` = 227, `DeathDisappear` = 228, `ThrowMaterial` = 229, `LookSkySquat` = 230, `FeelCold` = 231, `FlapWings` = 232, `ChaseCommandRidable` = 233, `Metamorphose` = 234, `BattleCircleMove` = 235, `BattleRun` = 236, `InterruptSightDown` = 237, `InterruptSlip` = 238, `CampWait` = 239, `CampEat` = 240, `Shout` = 241, `ForceReturnHome` = 242, `Idle` = 243, `Defeat` = 244, `InterruptAncientWeaponDie` = 245, `AwaitingDeparture` = 246, `EndThreatend` = 247, `GuardKeep` = 248, `Doubt` = 249, `SpecialAttack04` = 250, `SpecialAttackPrepare` = 251, `Tired` = 252, `Dislike` = 253, `Deactive` = 254, `LandCharge` = 255, `InterruptCrashedByObject` = 256, `RideTelescopeBase` = 257, `EndConfusion` = 258, `FallAttack` = 259, `InterruptMiasmaDown` = 260, `InterruptShock` = 261, `Hunt` = 262, `GiveOrders` = 263, `EatCarriedItem` = 264, `InterruptDownDamage` = 265, `Confuse` = 266, `InterruptFed` = 267, `InterruptCling` = 268, `InterruptFlick` = 269, `Dig` = 270, `DislikeNeck` = 271, `LookAtTerror` = 272, `InterruptVacuumed` = 273, `InterruptGrabbed` = 274, `Strafe2` = 275, `SageJumpPrepare` = 276, `Ridden` = 277, `ZonauGearLapseAttack` = 278, `Damage` = 279, `ReturnToSafePosition` = 280, `SageJumpSuperStart` = 281, `ModelOnlyLOD` = 282, `InterruptQuickSand` = 283

## ActionVerbAttributes

`Attack` = 0, `Interrupt` = 1, `DamageReaction` = 2, `GuardSuccessReaction` = 3, `AttackGuardedReaction` = 4, `Crouch` = 5, `CancelCrouch` = 6, `SageSkill` = 7, `DeadlyAttack` = 8, `RangedAttack` = 9, `WaterfallClimbing` = 10, `ForbidInterrupt` = 11, `Notice` = 12, `JumpUpWind` = 13, `Swim` = 14, `Eat` = 15, `ConsiderBattlePresentation` = 16, `DoNotConsiderBattlePresentation` = 17, `HideLifeGauge` = 18, `DifficultToContributeToBattle` = 19, `MeleeCombatDifficult` = 20, `InAir` = 21, `Climb` = 22, `ChemicalDamageReaction` = 23, `FallDamageReaction` = 24, `ForbidAttackPermission` = 25, `Parasail` = 26, `WideAreaAttack` = 27, `DisableConstantEmitTerror` = 28, `InOutWaterJump` = 29, `Die` = 30, `SpecialPower` = 31, `JumpAttack` = 32, `Glide` = 33, `Intimidation` = 34, `KokkoAngry` = 35, `SneakAttack` = 36, `ChanceTimePresentation` = 37, `ForceUpdatePerception` = 38, `SmashedFlying` = 39, `Down` = 40, `MoveOnLookOutArea` = 41, `Surf` = 42, `UnneededConfusion` = 43, `SageTulinNotUseAirSageSkill` = 44, `CaveMasterNoCheckGround` = 45, `ForceDismount` = 46, `CreateLightFootprint` = 47, `ExcludeFromMetaAI` = 48, `ShieldAttachmentIgnoreOwnerHit` = 49, `DontCallModelOnlyLODAction` = 50, `IsPathfindingUserCalcSkip` = 51, `GanondorfFloorMiasmaAttack` = 52, `ForbidModelOnlyLOD` = 53, `NPCNoTerrorReaction` = 54, `ConsiderActivatePresentation` = 55, `ForbidSageCullingPause` = 56, `AllowModelOnlyLODWhenBusy` = 57, `LimitBattlePresentationByDistance` = 58, `Land` = 59, `KeepBattlePresentationIfActive` = 60, `NoBlink` = 61, `UseInverseForwardDir` = 62, `DodgeAttack` = 63

## AttackParamAttackTypes

`None` = 0, `Default` = 1, `Punch` = 2, `SubPunch` = 3, `Kick` = 4, `Tail` = 5, `Tongue` = 6, `Shootable` = 7, `Liftable` = 8, `CounterAttack` = 9, `ChargeAttack` = 10, `ShockWaveStrong` = 11, `ShockWaveSmash` = 12, `OneHandWeaponBasicStart` = 13, `OneHandWeaponBasic` = 14, `OneHandWeaponBasicFinish` = 15, `TwoHandWeaponBasicStart` = 16, `TwoHandWeaponBasic` = 17, `TwoHandWeaponBasicFinish` = 18, `ThrustWeaponBasicStart` = 19, `ThrustWeaponBasic` = 20, `ThrustWeaponBasicFinish` = 21, `OneHandWeaponJumpAttack` = 22, `TwoHandWeaponJumpAttack` = 23, `ThrustWeaponJumpAttack` = 24, `OneHandWeaponSpinAttack` = 25, `TwoHandWeaponSpinAttack` = 26, `ThrustWeaponSpinAttack` = 27, `OneHandWeaponDashAttack` = 28, `TwoHandWeaponDashAttack` = 29, `ThrustWeaponDashAttack` = 30, `OneHandWeaponStealthAttack` = 31, `ThrustWeaponStealthAttack` = 32, `TwoHandWeaponStealthAttack` = 33, `OneHandWeaponChargeAttack` = 34, `ThrustWeaponChargeAttack` = 35, `ThrustWeaponChargeAttackFinish` = 36, `TwoHandWeaponChargeAttack` = 37, `OneHandWeaponChargeAttackNoStamina` = 38, `ThrustWeaponChargeAttackNoStamina` = 39, `TwoHandWeaponChargeAttackNoStamina` = 40, `ThrustWeaponDodgeAttack` = 41, `TwoHandWeaponDodgeAttack` = 42, `SmallWeaponFallAttack` = 43, `ThrustWeaponFallAttack` = 44, `TwoHandWeaponFallAttack` = 45, `Horn` = 46, `HornStrong` = 47, `SmallWeaponThrowAttack` = 48, `ThrustWeaponThrowAttack` = 49, `TwoHandWeaponThrowAttack` = 50, `SmallWeaponLargeAttack` = 51, `TwoHandWeaponLargeAttack` = 52, `SmallWeaponConsecutiveAttack` = 53, `TwoHandWeaponConsecutiveAttack` = 54, `TwoHandTrustWeaponDoubleAttack` = 55, `TwoHandTrustWeaponDoubleAttackEnd` = 56, `TwoHandTrustWeaponTripleAttack` = 57, `TwoHandTrustWeaponTripleAttackEnd` = 58, `TwoHandTrustWeaponQuadrupleAttack` = 59, `TwoHandTrustWeaponQuadrupleAttackEnd` = 60, `SmallWeaponDoubleAttack` = 61, `SmallWeaponDoubleAttackEnd` = 62, `SmallWeaponTripleAttack` = 63, `SmallWeaponTripleAttackEnd` = 64, `SmallWeaponQuadrupleAttack` = 65, `SmallWeaponQuadrupleAttackEnd` = 66, `TwoHandTrustWeaponLargeAttack` = 67, `SmallWeaponSubBasicAttack` = 68, `ScrabuildPunch` = 69, `ScrabuildSubPunch` = 70, `Animal_Large` = 71, `Animal_Middle` = 72, `Animal_Huge` = 73, `LariatAttack` = 74, `SmallWeaponRodeoAttack` = 75, `ThrustWeapoRodeoAttack` = 76, `TwoHandWeaponRodeoAttack` = 77, `OneHandWeaponLariatAttack` = 78, `TwoHandWeaponLariatAttack` = 79, `ThrustWeaponLariatAttack` = 80, `OneHandWeaponRushAttack` = 81, `ThrustWeaponRushAttack` = 82, `TwoHandWeaponRushAttack` = 83, `OneHandWeaponRushAttackEnd` = 84, `ThrustHandWeaponRushAttackEnd` = 85, `TwoHandWeaponRushAttackEnd` = 86, `DungeonBossZonauUseSpecialParts` = 87, `OneHandWeaponFullChargeAttack` = 88, `AntiRidingAttackLeft` = 89, `AntiRidingAttackRight` = 90, `GiarLapseAttack` = 91, `SubGiarLapseAttack` = 92, `OneHandWeaponSageAttack` = 93, `DungeonBossGoronLegLeftFront` = 94, `DungeonBossGoronLegLeftBack` = 95, `DungeonBossGoronLegRightFront` = 96, `DungeonBossGoronLegRightBack` = 97, `ShieldBashAttack` = 98, `ThirdGiarLapseAttack` = 99, `AllDirectionAttack` = 100

## AttackPermissionType

`Normal` = 0, `NoLimit` = 1, `NoLimitButOnlyAllowRangedAttacks` = 2, `NoLimitButOnlyAllowInsideRangedAttacks` = 3, `Melee` = 4, `Ranged` = 5, `NoAttackInterval` = 6

## BrainVerb

`None` = 0, `Wait` = 1, `WaitAtCamp` = 2, `MoveTo` = 3, `Sleep` = 4, `Alerted` = 5, `EnemyDiscovered` = 6, `EnemySearch` = 7, `Lookout` = 8, `Eat` = 9, `Hunt` = 10, `InvestigateSuspiciousActivity` = 11, `LandBattle` = 12, `UnderWaterBattale` = 13, `FlyingBattle` = 14, `HangingBattle` = 15, `ReturnToHomePosition` = 16, `TurnTo` = 17, `Wander` = 18, `Patrol` = 19, `Escape` = 20, `ToArms` = 21, `GiveOrders` = 22, `TakeOrders` = 23, `Demoralized` = 24, `SageSkill` = 25, `Rodeo` = 26, `Ridden` = 27, `ObstacleDiscovered` = 28, `GiveUp` = 29, `Hide` = 30, `MoveToSafePosition` = 31, `WaitOnRidable` = 32, `AttackAnchor` = 33, `Follow` = 34, `SpringOut` = 35, `ReturnFromDamage` = 36, `WanderOnRidable` = 37, `GetUp` = 38, `BreakingUp` = 39, `Hiding` = 40, `FollowSpecial` = 41, `Confuse` = 42, `FrozenInIce` = 43, `InaccessibleToTarget` = 44, `SightDown` = 45, `EnemyLost` = 46, `ForceReturnHome` = 47, `Defeat` = 48, `BreakeSuspicious` = 49, `BattlingAllyDiscovered` = 50, `SuspiciousIindividualDiscovered` = 51, `ConfuseBattle` = 52, `UnidentifiedTerrorDiscovered` = 53, `SuspiciousIindividualNotice` = 54, `BattleLODMgrMode` = 55, `SpringOutAppear` = 56, `ReturnFromEventAI` = 57

## CameraShakePatternType

`OneTimeShake` = 0, `Converge00` = 1, `Converge01` = 2, `Sin00` = 3, `Sin01` = 4, `Stairs00` = 5, `CeilingClipper` = 6

## ChemicalAffiliation

`Natural` = 0, `Normal` = 1, `Fire` = 2, `Ice` = 3, `Electric` = 4

## ChemicalType

`Normal` = 0, `Fire` = 1, `Electric` = 2, `Ice` = 3, `Water` = 4

## CompareOperator

`Equal` = 0, `NotEqual` = 1, `GreaterThan` = 2, `GreaterThanOrEqualTo` = 3, `LessThan` = 4, `LessThanOrEqualTo` = 5

## Currency

`Rupee` = 0, `CaveMasterMedal` = 1, `MinusRupee` = 2, `Zonanium` = 3, `BigZonanium` = 4

## DeathReason

`AI` = 0, `AttachmentUseEffect` = 1, `AncientWeapon` = 2, `ChemicalCriticalHitFire` = 3, `ChemicalCriticalHitIce` = 4, `Drowned` = 5, `Eaten` = 6, `PickedUp` = 7, `Exploded` = 8, `Burned` = 9, `Frozen` = 10, `Electrified` = 11, `Unequiped` = 12, `FallIntoAbyss` = 13, `Boiled` = 14, `PhysicsKinematicCollision` = 15, `LifeDepleted` = 16, `LifeCondition` = 17, `Melt` = 18, `Crushed` = 19, `ImaginaryAutoBuildedActorDeath` = 20

## DyeColor

`None` = 0, `Blue` = 1, `Red` = 2, `Yellow` = 3, `White` = 4, `Black` = 5, `Purple` = 6, `Green` = 7, `LightBlue` = 8, `Navy` = 9, `Orange` = 10, `Pink` = 11, `Crimson` = 12, `LightYellow` = 13, `Brown` = 14, `Gray` = 15

## DynamicEquipmentSlot

`Weapon` = 0, `SubWeapon` = 1, `ThirdWeapon` = 2, `Bow` = 3, `Shield` = 4, `Tool` = 5, `SubTool` = 6, `Helmet` = 7

## EnemyClass

`NormalEnemy` = 0, `StrongEnemy` = 1, `MiniBoss` = 2, `Boss` = 3

## EnvPaletteChangeSpeed

`Slow` = 0, `Normal` = 1, `Fast` = 2, `VeryFast` = 3, `Immediate` = 4

## EquipmentState

`Unequiped` = 0, `EquipedDrawn` = 1, `EquipedSheathed` = 2, `Thrown` = 3

## Gear

`Gear0` = 0, `Gear1` = 1, `Gear2` = 2, `Gear3` = 3, `Gear4` = 4

## LayerEntity

`Object` = 0, `SmallObject` = 1, `GroundObject` = 2, `Player` = 3, `Friendly` = 4, `Character` = 5, `HugeCharacter` = 6, `Water` = 7, `GroundHighRes` = 8, `GroundHighResSmooth` = 9, `GroundHighResRough` = 10, `GroundStaticTree` = 11, `HitOnlyGround` = 12, `CharacterSight` = 13, `CameraSight` = 14, `CameraBody` = 15, `NoHit` = 16, `CustomReceiver` = 17, `Fluid` = 18, `UltraHandBlocker` = 19, `Smoke` = 20, `Gas` = 21, `Tar` = 22, `LowTree` = 23, `IK` = 24, `RiddenRaumiGolem` = 25

## LayerHitMaskEntity

`HitAll` = 0, `HitToCharacterAndObject` = 1, `HitToBlockable` = 2, `HitToGroundForObject` = 3, `GuardianBeam` = 4, `BeltConveyor` = 5, `Player` = 6, `PlayerClimb` = 7, `PerimeterAnalyser` = 8, `RagdollRolling` = 9, `Horse` = 10, `HitToWater` = 11, `Surfing` = 12, `BulletBody` = 13, `WeaponBody` = 14, `Motorcycle` = 15, `NoHitPlayer` = 16, `FilterPlayer` = 17, `FilterCameraSight` = 18, `FilterCameraBody` = 19, `FilterCharacterSight` = 20, `FilterHugeCharacter` = 21, `FilterGround` = 22, `FilterWater` = 23, `FilterGroundAndWater` = 24, `FilterSmallObject` = 25, `HitOnlyLiving` = 26, `HitOnlyPlayer` = 27, `HitOnlyPlayerAndGround` = 28, `HitOnlyAnimal` = 29, `HitOnlyCameraBody` = 30, `HitOnlyHugeCharacter` = 31, `HitOnlyGround` = 32, `HitOnlyGroundAndWater` = 33, `HitOnlyNonObjectGround` = 34, `HitOnlyObject` = 35, `HitOnlyObjectWithoutSmallObject` = 36, `HitOnlyGroundAndObjectWithoutSmallObject` = 37, `HitOnlyGroundAndObjectAndWater` = 38, `NoHit` = 39, `ChmBomb` = 40, `ThroughGround` = 41, `ThroughGroundAndGroundObject` = 42, `ThroughGroundAndWaterAndGroundObject` = 43, `BowSearchTarget` = 44, `Beam` = 45, `FloatingWater` = 46, `GroundForCharacterController` = 47, `FluidHitGround` = 48, `FluidHitObject` = 49, `ZonauGolemFidingScraBuildTarget` = 50, `FireWoodBarrier` = 51, `Smoke` = 52, `CanBeMiasma` = 53, `FilterCamera` = 54, `WeaponTargetFromCamera` = 55, `Default` = 56, `HitOnlyFriendly` = 57, `ReverbEnvironmentCheck` = 58, `Ragdoll` = 59, `PlayerFollowClimbing` = 60, `AirWallSageEnable` = 61, `AirWallSageBlockable` = 62, `FootIK` = 63, `SoundOcclusion` = 64, `BeamThroughFriendly` = 65, `ZonauBlockMaster` = 66, `InvisibleHiddenKorok` = 67, `HitOnlyCharacterSight` = 68, `ShrineEntrance` = 69, `LumberedTreeGiant` = 70, `DrakeIcicle` = 71, `ShootableStateChange` = 72, `ShootableStateChangeWithoutWater` = 73, `FallFloorStart` = 74, `EntityAtReceipt` = 75, `FilterCharacterSeries` = 76, `NpcAttachGround` = 77, `CheckStackLink` = 78, `HitOnlySmallObject` = 79, `CharacterWhenSmashOrSleep` = 80, `HitOnlyCharacter` = 81, `GroundForHorseRiddenByPlayer` = 82, `HorseJump` = 83, `HitOnlyPlayerAndFriendly` = 84, `InvertHitOnlyPlayer` = 85, `DestructibleActor` = 86, `BokoblinBossSitBody` = 87, `HitToWaterAndTar` = 88, `EnemyWarp` = 89, `FootStep` = 90, `FilterSmallObjectAndCamera` = 91, `HitOnlyTar` = 92, `ObjectAndSmallObject` = 93, `FilterPlayerExceptForRiddenRaumiGolem` = 94, `HitOnlyCharacterTypes` = 95, `HitOnlyPlayerAndNonObjectGround` = 96, `FilterSmallObjectAndWater` = 97, `SearchSafetyPlace` = 98, `HitOnlyCameraBodyAndSight` = 99, `CheckCorrectGroundPenetrationForPlayer` = 100, `FilterPlayerAndCameraSight` = 101, `HitOnlyCharacterAndObject` = 102, `PlayerClimbLadderUp` = 103, `FilterObject` = 104, `HorseSafetyCheck` = 105, `HitToCharacterExceptPlayer` = 106, `DefaultCharacterController` = 107, `FilterPlayerCharacter` = 108, `HitOnlyGroundAndObjectAndWaterCharacter` = 109, `InvertHitOnlyPlayerCharacter` = 110, `HitOnlyNonObjectGroundCharacter` = 111, `FilterWaterCharacter` = 112, `PlayerRagdoll` = 113, `Treant` = 114, `CheckEnoughSpaceForPlayer` = 115, `InvisibleHiddenKorokBlockable` = 116, `TravelerHorseSafetyCheck` = 117, `FilterGroundAndCameraSight` = 118, `FilterGroundAndObject` = 119, `HitAutoBuilderDisplay` = 120, `HitOnlyGroundForCorrectMtx` = 121, `HitOnlyGroundAndWaterNoGroundObject` = 122, `HorseRagDoll` = 123, `ZombieWhenSleep` = 124, `MiasmaSwarmFluidHiding` = 125, `NpcAttachGroundAndPlayer` = 126, `SoulSageRagdoll` = 127, `HitOnlyGroundWithoutRough` = 128

## LayerSensor

`Object` = 0, `SmallObject` = 1, `Player` = 2, `Enemy` = 3, `EnemyZonau` = 4, `NPC` = 5, `Friendly` = 6, `Animal` = 7, `TgtHitAll` = 8, `PlayerAttack` = 9, `EnemyAttack` = 10, `EnemyZonauAttack` = 11, `NPCAttack` = 12, `FriendlyAttack` = 13, `AttackAll` = 14, `ChemicalObject` = 15, `ChemicalElement` = 16, `InDoor` = 17, `StaticGeneralArea` = 18, `QueryOnly` = 19, `Tree` = 20, `Camera` = 21, `NoHit` = 22, `CustomReceiver` = 23, `PerceptionSensor` = 24, `PerceptionEmitter` = 25, `Miasma` = 26, `Fluid` = 27, `ForbidAutoPlacementArea` = 28, `SpecialChemical` = 29, `GeneralArea` = 30, `Tar` = 31

## MemoryType

`Any` = 0, `EatItem` = 1, `Weapon` = 2, `Shield` = 3, `BattleTarget` = 4, `InvestigateTarget` = 5, `BreakTarget` = 6, `ConfusionBattleTarget` = 7, `ChangeBattleTarget` = 8, `Horse` = 9, `ActiveFriend` = 10, `Hearing` = 11, `EscapeDevote` = 12, `SuspiciousTarget` = 13, `Boss` = 14, `AboveFortFriend` = 15, `PickUpFailed` = 16, `OriginallyPossession` = 17, `IgnoreTargetTarget` = 18, `LastAttacker` = 19, `PickUpFailedEatItem` = 20

## PouchCategory

`Weapon` = 0, `Bow` = 1, `Arrow` = 2, `Shield` = 3, `Armor` = 4, `Material` = 5, `Food` = 6, `SpecialParts` = 7, `KeyItem` = 8, `Rupee` = 9, `Grain` = 10, `SpecialPower` = 11

## PouchReason

`PickUp` = 0, `Make` = 1, `Use` = 2, `Put` = 3, `Break` = 4, `Sell` = 5, `Buy` = 6, `Scrap` = 7, `Upgrade` = 8, `Event` = 9, `Script` = 10, `ScraBuild` = 11, `AutoBuilder` = 12

## Result

`None` = 0, `Busy` = 1, `Success` = 2, `Failure` = 3

## RiderType

`None` = 0, `Player` = 1, `NPC` = 2, `Enemy` = 3, `Sled` = 4

## SageType

`None` = 0, `Zora` = 1, `Goron` = 2, `Gerudo` = 3, `Rito` = 4, `Zonau` = 5

## SenseTypes

`System` = 0, `Sight` = 1, `Hearing` = 2, `Terror` = 3, `Intuition` = 4, `Sensor` = 5

## SubType

`Rod` = 0, `NoThrowing` = 1, `ShatterWeapon` = 2, `ShatterWeaponLv2` = 3, `ShatterWeaponLv3` = 4, `ChemicalExplosionFire` = 5, `ChemicalExplosionIce` = 6, `ChemicalExplosionElectric` = 7, `ChemicalExplosionWater` = 8, `Torch` = 9, `LongThrow` = 10, `PowHammer` = 11, `Boomerang` = 12, `Katana` = 13, `Bone` = 14, `MasterSword` = 15, `ComboPlus` = 16, `RocketBooster` = 17, `BalloonFloat` = 18, `Beehive` = 19, `Spike` = 20, `AreaOfEffect` = 21, `SpWing` = 22, `TreeCutter` = 23, `Blunt` = 24, `Fan` = 25, `ChemicalAttackFire` = 26, `ChemicalAttackIce` = 27, `ChemicalAttackElectric` = 28, `FanShield` = 29, `ShieldCounter` = 30, `ShieldBash` = 31, `GuardEnhance` = 32, `Warm` = 33, `Cold` = 34, `Tree` = 35, `AtExpandSmall` = 36, `AtExpandLarge` = 37, `AtExpandExLarge` = 38, `Homing` = 39, `ShieldSurfingslipperinessUp` = 40, `ShieldSurfingslipperinessDown` = 41, `NoRotateYAxis` = 42, `IgnoreGravity` = 43, `Pile` = 44, `ExpandShockWave` = 45, `StealthAttackUp` = 46, `ShatterLevelUp` = 47, `ZonauEnergyEfficiencyUp` = 48, `DecreaseChargeAttackStamina` = 49, `FinishBlowUp` = 50, `IsEffectiveToGanonInfluenceEnemy` = 51, `AncientWeapon` = 52, `ChargeSpeedUp` = 53, `CriticalDamageUp` = 54, `HystericalStrength` = 55, `RushDamageUp` = 56, `LifeHeal` = 57, `Miasma` = 58, `AttachmentDamageUp` = 59, `WaterDamageUp` = 60, `WaterDamageUpElement` = 61, `IsEffectiveToWeakGanonInfluenceEnemy` = 62, `ShieldBashAnmChange` = 63, `Reuse` = 64, `ReuseSeed` = 65, `Floating` = 66, `RicketyDamageUp` = 67, `Spring` = 68, `Zonau` = 69, `BatteryUser` = 70, `GuardJustEnhance` = 71, `Octakos` = 72, `ZonauDamageUp` = 73, `CreateWind` = 74, `JumpUp` = 75, `HighDurability` = 76, `ChemicalIceInf` = 77, `ShieldSurfingSpring` = 78, `ConfuseEffect` = 79, `BluntWithAnyAttachment` = 80, `AttackUpByLife` = 81, `DefeatMiasma` = 82, `TorchNoBurning` = 83, `ChemicalExplosionBomb` = 84, `ShieldSurfingNoStaggerWithDeath` = 85, `ShatterLevelUpOnlyAim` = 86, `ImpressiveGrip` = 87, `ChemicalFireInf` = 88, `ChemicalElectricInf` = 89, `ChemicalExplosionLight` = 90, `UnlikeHammer` = 91, `UnlikeBat` = 92, `BoomerangZRotate` = 93

## TargetPosType

`ActorPos` = 0, `LookAtPos` = 1, `LookAtPosForLookIKWaist` = 2, `AttackPos` = 3

## TargetSlots

`Main` = 0, `TargetPosForMovement` = 1, `Sub` = 2, `Throw` = 3, `Escape` = 4, `Eat` = 5, `Investigate` = 6, `MetaAI` = 7, `TargetForLookIK` = 8, `Companion` = 9, `Hunt` = 10, `Chemical` = 11, `AIScheduleTarget` = 12, `SubBattleTarget_00` = 13, `SubBattleTarget_01` = 14, `RideTarget` = 15, `NextAttackTarget` = 16, `BattlingAlly` = 17

## TerrorEmitType

`Invalid` = 0, `Player` = 1, `NPC` = 2, `Enemy` = 3, `Impulse` = 4, `Insect` = 5, `Horse` = 6, `Animal` = 7, `Fire` = 8, `Ice` = 9, `Electric` = 10, `Bonfire` = 11, `Beam` = 12, `Mecha` = 13, `Aim` = 14, `Water` = 15, `KeyCrystalBeam` = 16, `LightFruit` = 17, `Smoke` = 18, `RaumiSage` = 19, `TerrorBomb` = 20, `Explosion` = 21, `LightBall` = 22, `PlayerCeilingClipper` = 23, `PlayerArmor` = 24, `ZonauGear` = 25, `KorokCarryPassenger` = 26, `AttackGrave` = 27, `LightningStrike` = 28

## WeaponRangeCalcMethod

`Auto` = 0, `Melee` = 1, `Range` = 2

## ZonauGolemForm

`SleepMode` = 0, `SearchMode` = 1, `BattleMode` = 2

## ZonauGolemWeaponType

`None` = 0, `SmallSword` = 1, `LargeSword` = 2, `ExtraLargeSword` = 3, `Spear` = 4, `LongSpear` = 5, `PillerSpObj` = 6, `ShooterSpObj` = 7, `Rod` = 8, `AttachedDefault` = 9, `Cannon` = 10
