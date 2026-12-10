<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Custom

34 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteCustomHouseControlAddHouseUnit

Execute. `game.execute.CustomHouseControlAddHouseUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleXZ` | float | in |  |
| `HouseUnitType` | int | in |  |
| `Num` | int | in | `0` |

### ExecuteCustomHouseControlAddHouseUnitFromRequestToAddHouseUnit

Execute. `game.execute.CustomHouseControlAddHouseUnitFromRequestToAddHouseUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IncreaseOwnHouseUnitNum` | bool | in | `0` |

### ExecuteCustomHouseControlClearAllRequestToAddHouseUnit

Execute. `game.execute.CustomHouseControlClearAllRequestToAddHouseUnit(params?, owner?)`.

### ExecuteCustomHouseControlCreateSampleUnit

Execute. `game.execute.CustomHouseControlCreateSampleUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `AngleXZ` | float | in |  |
| `HouseUnitType` | int | in |  |
| `OffsetPos` | vec3 | in |  |

### ExecuteCustomHouseControlDeleteSampleUnit

Execute. `game.execute.CustomHouseControlDeleteSampleUnit(params?, owner?)`.

### ExecuteCustomHouseControlEraseAllHouseUnitInRespawnArea

Execute. `game.execute.CustomHouseControlEraseAllHouseUnitInRespawnArea(params?, owner?)`.

### ExecuteCustomHouseControlEraseHouseUnitAll

Execute. `game.execute.CustomHouseControlEraseHouseUnitAll(params?, owner?)`.

### ExecuteCustomHouseControlIncreaseOwnHouseUnitNum

Execute. `game.execute.CustomHouseControlIncreaseOwnHouseUnitNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `IncreaseNum` | int | in | `0` |

### ExecuteCustomHouseControlRegisterHorseToLastAccessedHorseRoom

Execute. `game.execute.CustomHouseControlRegisterHorseToLastAccessedHorseRoom(params?, owner?)`.

### ExecuteCustomHouseControlRequestChangeMode

Execute. `game.execute.CustomHouseControlRequestChangeMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseMode` | int | in |  |

### ExecuteCustomHouseControlRequestToAddHouseUnit

Execute. `game.execute.CustomHouseControlRequestToAddHouseUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `DesiredColumn` | int | in | `0` |
| `DesiredRow` | int | in | `0` |
| `AngleXZ` | float | in |  |
| `Num` | int | in | `0` |

### ExecuteCustomHouseControlUnregisterHorseFromLastAccessedHorseRoom

Execute. `game.execute.CustomHouseControlUnregisterHorseFromLastAccessedHorseRoom(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsAutoIgnition` | bool | in | `0` |
| `IsWithHarness` | bool | in | `0` |

### ExecuteCustomHouseControlUpdateRespawnAreaVacantLotInfo

Execute. `game.execute.CustomHouseControlUpdateRespawnAreaVacantLotInfo(params?, owner?)`.

### OneshotCustomPerceptionParam

OneShot; reads its owner (an actor: `"player"`). `game.oneshot.CustomPerceptionParam(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Type` | [SenseTypes](../enums.md#sensetypes) | in | `Sight` |
| `Key` | string | in |  |

### QueryCustomHouseControlCanPutAddedHouseUnit

Query. `game.query.CustomHouseControlCanPutAddedHouseUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |

### QueryCustomHouseControlCanPutAsManyHouseUnitAsSpecifidNum

Query. `game.query.CustomHouseControlCanPutAsManyHouseUnitAsSpecifidNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `Num` | int | in | `0` |
| `CanPut` | bool | out |  |

### QueryCustomHouseControlCheckIsAnyHouseUnitInRespawnArea

Query. `game.query.CustomHouseControlCheckIsAnyHouseUnitInRespawnArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `value` | bool | out |  |

### QueryCustomHouseControlCheckIsAnyHouseUnitStationary

Query. `game.query.CustomHouseControlCheckIsAnyHouseUnitStationary(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `StationaryVelocity` | float | in |  |
| `StationaryAngularVelocity` | float | in |  |
| `IsStationary` | bool | out |  |

### QueryCustomHouseControlCheckIsAnyOtherObjectsInBuildArea

Query. `game.query.CustomHouseControlCheckIsAnyOtherObjectsInBuildArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasAnyOther` | bool | out |  |

### QueryCustomHouseControlCheckIsAnyOtherObjectsInRespawnArea

Query. `game.query.CustomHouseControlCheckIsAnyOtherObjectsInRespawnArea(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasAnyOther` | bool | out |  |

### QueryCustomHouseControlCheckIsOutSideOfBuildAreaCombinedParts

Query. `game.query.CustomHouseControlCheckIsOutSideOfBuildAreaCombinedParts(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasProtruded` | bool | out |  |

### QueryCustomHouseControlCheckIsThereObjectsInHouseUnit

Query. `game.query.CustomHouseControlCheckIsThereObjectsInHouseUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasObject` | bool | out |  |

### QueryCustomHouseControlCheckIsThereObjectsInSampleUnit

Query. `game.query.CustomHouseControlCheckIsThereObjectsInSampleUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HasObject` | bool | out |  |

### QueryCustomHouseControlCountUsedHouseUnitNum

Query. `game.query.CustomHouseControlCountUsedHouseUnitNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `UsedHouseUnitNum` | int | out |  |

### QueryCustomHouseControlCountUsedHouseUnitNumAll

Query. `game.query.CustomHouseControlCountUsedHouseUnitNumAll(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Count` | int | out |  |

### QueryCustomHouseControlGetCurrentMode

Query. `game.query.CustomHouseControlGetCurrentMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseMode` | int | out |  |

### QueryCustomHouseControlGetDynamicHouseUnitActorName

Query. `game.query.CustomHouseControlGetDynamicHouseUnitActorName(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `ActorName` | string | out |  |

### QueryCustomHouseControlGetHouseUnitTypeText

Query. `game.query.CustomHouseControlGetHouseUnitTypeText(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `String` | string | out |  |

### QueryCustomHouseControlGetNextMode

Query. `game.query.CustomHouseControlGetNextMode(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseMode` | int | out |  |

### QueryCustomHouseControlGetOwnHouseUnitNum

Query. `game.query.CustomHouseControlGetOwnHouseUnitNum(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseUnitType` | int | in |  |
| `OwnHouseUnitNum` | int | out |  |

### QueryCustomHouseControlIsAllHouseUnitLaunched

Query. `game.query.CustomHouseControlIsAllHouseUnitLaunched(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `HouseMode` | int | in |  |
| `IsLaunched` | bool | out |  |

### QueryCustomHouseControlIsExistHorseInSampleUnit

Query. `game.query.CustomHouseControlIsExistHorseInSampleUnit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsExist` | bool | out |  |

### QueryCustomHouseControlIsLastRequestToAddHouseUnitSuccessful

Query. `game.query.CustomHouseControlIsLastRequestToAddHouseUnitSuccessful(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `IsSuccessful` | bool | out |  |

### QueryCustomHouseControlIsThereHorseRoomWithHorseInIt

Query. `game.query.CustomHouseControlIsThereHorseRoomWithHorseInIt(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | out |  |
