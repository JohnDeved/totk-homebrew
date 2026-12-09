<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: Blackboard

39 nodes, by name. How to call them: [the nodes](README.md).

### ExecuteBlackboardSetActor

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Actor` | ptr | in |  |

### ExecuteBlackboardSetBool

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Bool` | bool | in | `0` |

### ExecuteBlackboardSetBoolToShared

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SharedBlackboardName` | string | fixed |  |
| `IsGlobalBB` | bool | fixed |  |
| `Bool` | bool | in | `0` |

### ExecuteBlackboardSetF32

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `F32` | float | in |  |

### ExecuteBlackboardSetS32

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `S32` | int | in | `0` |

### ExecuteBlackboardSetString

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `String` | string | in | `0` |

### ExecuteBlackboardSetToBase

Execute. refused: it has member objects its constructor makes.

### ExecuteBlackboardSetToSharedBase

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SharedBlackboardName` | string | fixed |  |
| `IsGlobalBB` | bool | fixed |  |

### ExecuteBlackboardSetU32

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U32` | ptr | in |  |

### ExecuteBlackboardSetU8

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `U8` | ptr | in |  |

### ExecuteBlackboardSetVec3fToBlackBoard

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Vector` | vec3 | in |  |

### ExecuteBlackboardSetVoidPtr

Execute. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `VoidPtr` | ptr | in |  |

### QueryBlackboardGetActor

Query. `game.query.BlackboardGetActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `Actor` | ptr | out |  |

### QueryBlackboardGetBool

Query; reads its owner (an actor: `"player"`). `game.query.BlackboardGetBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardType` | int | fixed |  |
| `BlackboardKey` | string | fixed |  |
| `Bool` | bool | out |  |

### QueryBlackboardGetBoolFromCreatorShared

Query. `game.query.BlackboardGetBoolFromCreatorShared(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | in |  |
| `IsValid` | bool | out |  |
| `Bool` | bool | out |  |

### QueryBlackboardGetBoolNoError

Query. `game.query.BlackboardGetBoolNoError(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `Bool` | bool | out |  |

### QueryBlackboardGetF32

Query. `game.query.BlackboardGetF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `F32` | float | out |  |

### QueryBlackboardGetF32FromActor

Query. `game.query.BlackboardGetF32FromActor(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `F32` | float | out |  |

### QueryBlackboardGetF32FromActorForOunce

Query. `game.query.BlackboardGetF32FromActorForOunce(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `BlackboardKeyForOunce` | string | fixed |  |
| `shouldUseOunceKey` | bool | in | `0` |
| `F32` | float | out |  |

### QueryBlackboardGetF32FromShared

Query. `game.query.BlackboardGetF32FromShared(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `SharedBBName` | string | fixed |  |
| `IsGlobalBB` | bool | fixed |  |
| `F32` | float | out |  |

### QueryBlackboardGetFromBase

Query. `game.query.BlackboardGetFromBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |

### QueryBlackboardGetFromSharedBase

Query. `game.query.BlackboardGetFromSharedBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `SharedBBName` | string | fixed |  |
| `IsGlobalBB` | bool | fixed |  |

### QueryBlackboardGetS32

Query. `game.query.BlackboardGetS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `S32` | int | out |  |

### QueryBlackboardGetS32FromShared

Query. `game.query.BlackboardGetS32FromShared(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `SharedBBName` | string | fixed |  |
| `IsGlobalBB` | bool | fixed |  |
| `S32` | int | out |  |

### QueryBlackboardGetString

Query. `game.query.BlackboardGetString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `String` | string | out |  |

### QueryBlackboardGetU32

Query. `game.query.BlackboardGetU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `U32` | ptr | out |  |

### QueryBlackboardGetU8

Query. `game.query.BlackboardGetU8(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `Output` | ptr | out |  |

### QueryBlackboardGetVec3f

Query. `game.query.BlackboardGetVec3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardKey` | string | fixed |  |
| `BlackboardType` | int | fixed |  |
| `Vector` | vec3 | out |  |

### QueryBlackboardHaveBool

Query. `game.query.BlackboardHaveBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `BlackboardType` | int | fixed |  |
| `BlackboardKey` | string | fixed |  |
| `Bool` | bool | out |  |

### QueryBlackboardOverwriteParamAddBase

Query. `game.query.BlackboardOverwriteParamAddBase(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |

### QueryBlackboardOverwriteParamAddBool

Query. `game.query.BlackboardOverwriteParamAddBool(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `Bool` | bool | in | `0` |

### QueryBlackboardOverwriteParamAddF32

Query. `game.query.BlackboardOverwriteParamAddF32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `F32` | float | in |  |

### QueryBlackboardOverwriteParamAddLastDamageAttackId

Query. refused: it has member objects its constructor makes.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |

### QueryBlackboardOverwriteParamAddNoRespawnGmdHash

Query. `game.query.BlackboardOverwriteParamAddNoRespawnGmdHash(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |

### QueryBlackboardOverwriteParamAddS32

Query. `game.query.BlackboardOverwriteParamAddS32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `S32` | int | in | `0` |

### QueryBlackboardOverwriteParamAddString

Query. `game.query.BlackboardOverwriteParamAddString(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `String` | string | in | `0` |

### QueryBlackboardOverwriteParamAddStringIfBBKeyExists

Query. `game.query.BlackboardOverwriteParamAddStringIfBBKeyExists(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `BBKey` | string | in |  |

### QueryBlackboardOverwriteParamAddU32

Query. `game.query.BlackboardOverwriteParamAddU32(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `U32` | ptr | in |  |

### QueryBlackboardOverwriteParamAddVec3f

Query. `game.query.BlackboardOverwriteParamAddVec3f(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `Key` | string | fixed |  |
| `OverwriteParam` | ptr | in |  |
| `Vector` | vec3 | in |  |
