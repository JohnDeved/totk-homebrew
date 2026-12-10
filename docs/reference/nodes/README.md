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
`oneshot`, `execute`. The logic graphs' Trigger nodes run once (`game.trigger.<Name>`: their work runs as
their `IsDrive` input rises), their Hold nodes over frames till stopped (`game.hold.<Name>`, as
`game.execute`). A refused node is one the invoker cannot build or run by itself; each page says why.

| Kind | Nodes | Run by the SDK |
| --- | --- | --- |
| Execute | 1789 | 1159 |
| Hold | 125 | 72 |
| OneShot | 1692 | 1592 |
| Operate | 16 | 0 |
| Query | 2578 | 2255 |
| Trigger | 24 | 23 |

| Family | Nodes |
| --- | --- |
| [AI](AI.md) | 137 |
| [AS](AS.md) | 104 |
| [Actor](Actor.md) | 166 |
| [BSA](BSA.md) | 87 |
| [Blackboard](Blackboard.md) | 39 |
| [Calc](Calc.md) | 69 |
| [Camera](Camera.md) | 34 |
| [Change](Change.md) | 39 |
| [Chemical](Chemical.md) | 57 |
| [Condition](Condition.md) | 30 |
| [Custom](Custom.md) | 34 |
| [Dragon](Dragon.md) | 43 |
| [Dungeon](Dungeon.md) | 99 |
| [Equipment](Equipment.md) | 97 |
| [Event](Event.md) | 103 |
| [Game](Game.md) | 35 |
| [Generic](Generic.md) | 106 |
| [Get](Get.md) | 219 |
| [Hold](Hold.md) | 126 |
| [Horse](Horse.md) | 54 |
| [Is](Is.md) | 213 |
| [Math](Math.md) | 159 |
| [Npc](Npc.md) | 39 |
| [Open](Open.md) | 45 |
| [Pathfinding](Pathfinding.md) | 48 |
| [Perception](Perception.md) | 163 |
| [Physics](Physics.md) | 365 |
| [Player](Player.md) | 178 |
| [Quadruped](Quadruped.md) | 54 |
| [Raumi](Raumi.md) | 48 |
| [Receive](Receive.md) | 31 |
| [Request](Request.md) | 60 |
| [Send](Send.md) | 54 |
| [Seq](Seq.md) | 599 |
| [Set](Set.md) | 200 |
| [Sound](Sound.md) | 49 |
| [Target](Target.md) | 55 |
| [Wm](Wm.md) | 49 |
| [Zonau](Zonau.md) | 63 |
| [more-A](more-A.md) | 113 |
| [more-B](more-B.md) | 76 |
| [more-C](more-C.md) | 190 |
| [more-D](more-D.md) | 153 |
| [more-E](more-E.md) | 60 |
| [more-F](more-F.md) | 96 |
| [more-G](more-G.md) | 58 |
| [more-H](more-H.md) | 65 |
| [more-I](more-I.md) | 38 |
| [more-J](more-J.md) | 7 |
| [more-K](more-K.md) | 54 |
| [more-L](more-L.md) | 149 |
| [more-M](more-M.md) | 110 |
| [more-N](more-N.md) | 54 |
| [more-O](more-O.md) | 50 |
| [more-P](more-P.md) | 72 |
| [more-Q](more-Q.md) | 2 |
| [more-R](more-R.md) | 158 |
| [more-S](more-S.md) | 282 |
| [more-T](more-T.md) | 111 |
| [more-U](more-U.md) | 32 |
| [more-V](more-V.md) | 10 |
| [more-W](more-W.md) | 103 |
| [more-X](more-X.md) | 15 |
| [more-Y](more-Y.md) | 2 |
| [more-Z](more-Z.md) | 14 |
