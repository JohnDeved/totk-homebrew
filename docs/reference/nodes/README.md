<!-- Made by tools/gen/reference.py from data/game (nodes.txt): make docs. Not edited by hand. -->

# The game's script nodes

The game's AI and event scripts are built of nodes: small classes that ask something (Query), do something
once (OneShot) or over frames (Execute). The SDK builds and runs one by itself, on the game's main thread:

```ts
const here = game.query.GetResidentPlayerPos({}, "player"); // { Pos: [x, y, z], IsValid: true, ok: true }
game.query.BSAGetActionVerbID({ ActionVerb: "Run" }); // an enum by member: { ID: 4, ok: true }
game.execute.CctWaitUntilLanding({}, "player").then((s) => console.log(s.state));
```

In C: `sdk_nodes(h)` ([nodes](../../sdk/nodes.md)). A node that reads its owner needs an actor
(`"player"`, or an actor's address). The `Seq` nodes (the event sequences') are `game.seq.query`,
`oneshot`, `execute`. A refused node is one the invoker cannot build or run by itself; each page says why.

| Kind | Nodes | Run by the SDK |
| --- | --- | --- |
| Execute | 1789 | 1159 |
| OneShot | 1509 | 1419 |
| Query | 2565 | 2242 |

| Family | Nodes |
| --- | --- |
| [AI](AI.md) | 134 |
| [AS](AS.md) | 104 |
| [Actor](Actor.md) | 164 |
| [BSA](BSA.md) | 86 |
| [Blackboard](Blackboard.md) | 39 |
| [Calc](Calc.md) | 67 |
| [Camera](Camera.md) | 33 |
| [Change](Change.md) | 34 |
| [Chemical](Chemical.md) | 56 |
| [Custom](Custom.md) | 33 |
| [Dragon](Dragon.md) | 43 |
| [Dungeon](Dungeon.md) | 99 |
| [Equipment](Equipment.md) | 95 |
| [Event](Event.md) | 97 |
| [Game](Game.md) | 35 |
| [Generic](Generic.md) | 106 |
| [Get](Get.md) | 217 |
| [Horse](Horse.md) | 53 |
| [Is](Is.md) | 212 |
| [Math](Math.md) | 157 |
| [Npc](Npc.md) | 39 |
| [Open](Open.md) | 44 |
| [Pathfinding](Pathfinding.md) | 48 |
| [Perception](Perception.md) | 162 |
| [Physics](Physics.md) | 363 |
| [Player](Player.md) | 177 |
| [Quadruped](Quadruped.md) | 54 |
| [Raumi](Raumi.md) | 48 |
| [Receive](Receive.md) | 31 |
| [Request](Request.md) | 44 |
| [Send](Send.md) | 50 |
| [Seq](Seq.md) | 590 |
| [Set](Set.md) | 168 |
| [Sound](Sound.md) | 49 |
| [Target](Target.md) | 54 |
| [Wm](Wm.md) | 49 |
| [Zonau](Zonau.md) | 60 |
| [more-A](more-A.md) | 108 |
| [more-B](more-B.md) | 74 |
| [more-C](more-C.md) | 211 |
| [more-D](more-D.md) | 142 |
| [more-E](more-E.md) | 55 |
| [more-F](more-F.md) | 95 |
| [more-G](more-G.md) | 55 |
| [more-H](more-H.md) | 63 |
| [more-I](more-I.md) | 32 |
| [more-J](more-J.md) | 7 |
| [more-K](more-K.md) | 54 |
| [more-L](more-L.md) | 142 |
| [more-M](more-M.md) | 107 |
| [more-N](more-N.md) | 50 |
| [more-O](more-O.md) | 34 |
| [more-P](more-P.md) | 72 |
| [more-Q](more-Q.md) | 1 |
| [more-R](more-R.md) | 140 |
| [more-S](more-S.md) | 274 |
| [more-T](more-T.md) | 85 |
| [more-U](more-U.md) | 31 |
| [more-V](more-V.md) | 10 |
| [more-W](more-W.md) | 97 |
| [more-X](more-X.md) | 14 |
| [more-Y](more-Y.md) | 2 |
| [more-Z](more-Z.md) | 14 |
