<!-- Made by tools/gen/reference.py from data/game (nodes.txt, enums.txt): make docs. Not edited by hand. -->

# Script nodes: more-Y

2 nodes, by name. How to call them: [the nodes](README.md).

### QueryYunboPuppetGetPreAttackInfo

Query. `game.query.YunboPuppetGetPreAttackInfo(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `SageSkillPrepareHomingWaitTime` | float | out |  |
| `SageSkillPrepareWaitTime` | float | out |  |

### QueryYunboPuppetPhysicsCctCheckWallHit

Query. `game.query.YunboPuppetPhysicsCctCheckWallHit(params?, owner?)`.

| Parameter | Type | Direction | Default |
| --- | --- | --- | --- |
| `WallAngleThreshold` | float | fixed |  |
| `IsHit` | bool | out |  |
| `ContactWallNormal` | vec3 | out |  |
| `ContactWallPoint` | vec3 | out |  |
| `IsHitRockOfMiasma` | bool | out |  |
| `IsHitDynamicActor` | bool | out |  |
| `ContactPointNum` | int | out |  |
