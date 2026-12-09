// The scripts' API, the part written by hand (src/scripts/game.base.d.ts). tools/gen/docs.py --dts appends the generated
// part: the natives by area (merged into Game), the game's enums, script nodes and game data paths. docs/js/api.md.
type Vec3 = [number, number, number];
/** an actor: its address, or "player" */
type Actor = number | "player";
type AnyString = string & {};
interface PouchItem { index: number; name: string; count: number; effect?: string; value?: number }
interface PatchContext {
  /** a register x0..x30 */
  x(i: number): number;
  setX(i: number, v: number): void;
  /** a prefix: return v at once (the function is not run) */
  ret(v: number): void;
  /** a postfix: the function's argument i */
  arg(i: number): number;
}
interface NodeState<N extends keyof ExecuteNodes> {
  state: string;
  done: boolean;
  head: string;
  outputs: Partial<ExecuteNodes[N]["out"]>;
}
interface Running<N extends keyof ExecuteNodes> {
  id: number;
  readonly state: string;
  readonly done: boolean;
  readonly outputs: Partial<ExecuteNodes[N]["out"]>;
  stop(): number;
  then(fn: (s: NodeState<N>) => void): void;
}
interface NodeFn {
  /** a Query or OneShot node run once: its outputs (throws why not) */
  <N extends keyof OneShotNodes>(name: N, params?: OneShotNodes[N]["in"], owner?: Actor): OneShotNodes[N]["out"];
  /** an Execute node over frames */
  start<N extends keyof ExecuteNodes>(name: N, params?: ExecuteNodes[N]["in"], owner?: Actor): Running<N>;
}
interface Events {
  frame: () => void;
  save_write: (path: string) => void;
  save_read: (path: string) => void;
  store_loaded: (slot: number) => void;
  pouch_changed: (e: { category: PouchCategoryMember; index: number; item: string; old: number; new: number }) => void;
  menu_open: () => void;
  menu_close: () => void;
}
interface Game {
  node: NodeFn;
  /** the game's enums: game.enum.PouchCategory.Bow */
  enum: Enums;
  /** at a script's top level: fn on each event */
  on<E extends keyof Events>(event: E, fn: Events[E]): boolean;
  /** fn on the game's main thread at its next frame */
  later(fn: () => void): void;
  /** a live number in the Zonai Hook panel (as <script>.<key>): a function reading it */
  value(key: string, title: string, lo: number, hi: number, fallback: number): () => number;
  patch: {
    hook(place: string, fn: (ctx: PatchContext) => void): boolean;
    prefix(place: string, fn: (ctx: PatchContext) => void): boolean;
    postfix(place: string, fn: (ctx: PatchContext) => void): boolean;
  };
  note(text: string, bad?: boolean): void;
}
declare const game: Game;
declare const console: { log(...parts: unknown[]): void };
