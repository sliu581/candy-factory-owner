# Module registry

The map of every script and module in `src/`: what each one is responsible for, what it depends on,
what state it owns and how other code reaches it. Read it before planning a change, so existing
systems are reused instead of duplicated.

**The code is the authority.** This file says where things are and who owns them. It does not copy
signatures or message shapes: those are defined in each module's header comment and exported types,
which this file points to. If this file and the code disagree, the code wins and this file is fixed
in the same branch.

**When to update (required).** Any branch that adds, removes, renames or moves a script, changes
what a module is responsible for, adds a public function or remote, or changes who owns a piece of
state updates this file in the same branch. The lead designer's review checks the registry against
the diff (`CLAUDE.md`, review checklist).

Last checked against the code: 2026-12-14, `main` at `4a0e096` (ENG-01).

## Where code runs

Folder-to-Studio mapping is defined in `default.project.json` and explained in
`docs/ARCHITECTURE.md` (Rojo layout). Short form: `src/server` runs only on the server,
`src/client` only on the player's device, `src/shared` is readable by both, and `src/first` runs on
the device before anything else.

## Scripts and modules

| Module (path) | Runs on | Responsible for | Owns this state | Requires | Public interface (authority) | Tests |
| --- | --- | --- | --- | --- | --- | --- |
| `src/shared/Opening/OpeningStates.luau` | Shared (pure logic, no Roblox services) | The opening's rules: phases, allowed moves, request validation, duplicate-request handling, reply shape | None of its own. Defines the `Session` record that `OpeningService` holds | Nothing | Exported types and functions in the file; header comment. Constants `MAX_REQUEST_ID_LENGTH`, `MAX_REQUESTS_PER_SESSION`; stable `Reasons` strings | `tests/OpeningStates.spec.luau` (Lune) |
| `src/shared/Config/Environment.luau` | Shared (pure data and functions) | DEV experience ids, store name, the real-data-store guard, test scenarios and load timings | None (constants only) | Nothing | Constants and the functions `realStoresPermitted`, `resolveScenario`; header comment | `tests/Environment.spec.luau` (Lune) |
| `src/shared/Net/Remotes.luau` | Shared | Creates the remotes once (server) and finds them (client) | The `ReplicatedStorage.Remotes` folder | Nothing | Header comment lists every remote and its message shape; `Remotes.get(name)` | Studio playtests only |
| `src/server/Data/SaveGateway.luau` | Server | The only door to player saves. VS-01: in-memory store only; refuses writes after a failed load and refuses overwrites | Profiles (in memory), per-player load-attempt counters and last-load result, the write counter (mirrored to `DevSettings.WriteCount` in Studio) | `Environment` | `load`, `createProfile`, `markLoadFailed`, `getWriteCount`, `release`; header comment | Studio playtests (the module needs Roblox services) |
| `src/server/Opening/OpeningService.server.luau` | Server (script) | Runs one opening session per player: starts loads with a timeout, applies requests, pushes state, spawns the character at handoff. Sets `Players.CharacterAutoLoads = false` | Every player's opening `Session` and load token | `Environment`, `OpeningStates`, `Remotes`, `SaveGateway` | None (a script; nothing requires it). Talks to clients only through the remotes below | Studio playtests |
| `src/client/Opening/TitleController.client.luau` | Client (script) | Draws the title, failed-load and handoff screens in code, takes input (Input Action System plus button clicks), sends requests and shows only what the server confirms. Holds the camera still until handoff | What is on screen: shown phase and version, the pending request, gamepad focus | `OpeningStates` (types, `isNewer`), `Remotes`, `OpeningSignals`; takes over the `OpeningCover` ScreenGui | None (a script). Design-editable `TEXT` and `COLORS` tables at the top | Studio playtests |
| `src/client/Opening/OpeningSignals.luau` | Client | Presentation hooks for design (sound, animation, camera) that fire only after the server confirms a change | Its own handler lists | Nothing | Five signals listed in the header comment: `LoadingStarted`, `LoadFailed`, `TitleShown`, `TitleChoiceMade`, `HandoffReached` | Studio playtests |
| `src/first/LoadingCover.client.luau` | Client, first (ReplicatedFirst) | Draws the loading screen on the first frame and removes Roblox's default loading screen | The `OpeningCover` ScreenGui (handed over to `TitleController`) | Nothing | The ScreenGui's object names (`OpeningCover`, `Backdrop`, `LoadingView`), used by `TitleController` | Studio playtests |

## Remotes

Defined in `src/shared/Net/Remotes.luau`. Message shapes there and in `OpeningStates`'s `Request`
and `Reply` types are the authority.

| Remote | Direction | Sent by | Handled by | Purpose |
| --- | --- | --- | --- | --- |
| `OpeningRequest` | Client to server | `TitleController` | `OpeningService` | `titleChoice`, `retryLoad` or `sync`, always with a `requestId` |
| `OpeningState` | Server to client (one player) | `OpeningService` | `TitleController` | Every state change and every reply, with `stateVersion` |

## Data and dev settings

| Data | Defined in | Owner | Notes |
| --- | --- | --- | --- |
| Player profile `{ schemaVersion, createdAt }` | `SaveGateway.luau` (`Profile` type) | `SaveGateway` | In memory only until VS-04. Store name `PlayerData_dev_v1` in `Environment` |
| Opening session `{ state, replies, rememberedCount }` | `OpeningStates.luau` (`Session` type) | `OpeningService`, one per player | Lives for the player's time on the server |
| `ServerStorage.DevSettings` attributes `Scenario`, `WriteCount` | `default.project.json`, `Environment.luau` | Rojo creates it; `SaveGateway` reads `Scenario` and writes `WriteCount` | Ignored outside Studio |

## Known gaps

- No module yet has a design-owned config table separate from logic. UI-01 introduces shared
  interface tokens; the registry gains those modules when they exist.
- `OpeningService` and `SaveGateway` cannot be unit-tested with Lune because they need Roblox
  services. Their logic stays thin and the rules live in tested shared modules (see
  `docs/REGRESSION_TESTS.md`, automation policy).
