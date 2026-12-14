# VS-01 brief · Loading and title

Status: **approved by the lead designer 2026-12-14**; awaiting Stone's authorization.
Owner of implementation: Claude. No code is written until Stone approves this brief.

Sources: `docs/GAME_DESIGN.md` §3 and §8 (VS-01 row), `docs/ARCHITECTURE.md`, `docs/DECISIONS.md`
(Continue-only for existing saves, placeholder title, screens in code, interface foundation gate).

## 1. Goal

A player joining the DEV experience sees a loading screen, then a title screen that correctly tells
apart a **new** player, a **returning** player and a **failed load**. One deliberate choice causes
exactly one transition to a safe stopping point. Nothing about Grandpa, the plot or the economy is
built yet.

## 2. What the player sees

| Case | Screen | Buttons | Result of the button |
| --- | --- | --- | --- |
| Loading | "Getting your shop ready…" with an indeterminate animation (never a fake percentage) | none | — |
| New player (load succeeded, no save) | Title: "Candy Factory Owner" as plain centred text | **New Game** | Handoff label: "New Game — test handoff reached." |
| Returning player (save found) | Title: "Candy Factory Owner" as plain centred text | **Continue** only (decision 2026-12-14) | Handoff label: "Continue — test handoff reached." |
| Failed load (error or timeout) | "We couldn't load your shop. Please try again." (never promises progress is safe) | **Retry** | Back to Loading; never offers New Game |

- Back (Esc, gamepad B) closes a panel if one is open; on the title it does nothing. It never resets
  or quits.
- No buttons for features that don't exist (no Settings, Shop, Credits).
- The handoff label is a plain text line, not a button. It marks where VS-04 will continue.
- After a button is pressed it immediately shows a pending state (disabled, "…") until the server
  answers. Repeated clicks never restart a transition.
- No flash of the unfinished world: the loading screen covers the view from the first frame.
- No movement or gameplay behind the title: character controls and camera input are disabled
  until the handoff.
- Visuals are placeholders on purpose. After VS-01 is functionally approved, UI-01 builds the shared
  interface system and the title is rebuilt from it.

## 3. Rules the server enforces

- The server alone decides `profileStatus` (`loading`, `ready`, `failed`) and `isNewPlayer`.
  `isNewPlayer` is true only after a **successful** load that found no save.
- A failed load never writes anything and never shows New Game.
- Every request from the client carries a `requestId`. A repeated id returns the same answer and
  changes nothing. Replies carry `stateVersion`; the client ignores older replies.
- Choices that don't fit the current state (e.g. New Game for a returning player) are rejected with a
  reason and change nothing.
- Choosing New Game in VS-01 creates the new profile only in the in-memory store (see §5).

## 4. Messages between client and server

Client → server `OpeningRequest`:

```json
{ "requestId": "p1-0003", "action": "titleChoice", "choice": "newGame" }
```

`action` is `titleChoice` (`newGame` or `continue`) or `retryLoad`.

Server → client `OpeningState`:

```json
{ "requestId": "p1-0003", "accepted": true, "profileStatus": "ready", "isNewPlayer": true,
  "phase": "handoff", "stateVersion": 3 }
```

`phase` is `loading`, `title`, `loadFailed` or `handoff`.

### Events design can hook into (client-side, fire only after the server confirms)

`Opening.LoadingStarted`, `Opening.LoadFailed`, `Opening.TitleShown` (with `isNewPlayer`),
`Opening.TitleChoiceMade` (`newGame` / `continue`), `Opening.HandoffReached`.

## 5. Data in VS-01 (no live data, no real data stores)

- Saves go through one module, `SaveGateway`, which in VS-01 uses an **in-memory store only**. Studio
  API access stays **OFF**. Real DEV data stores, session locking and ProfileStore come in VS-04.
- The guard is built now: `SaveGateway` knows DEV experience id 10787551656 and refuses real data
  stores anywhere else.
- Dev-only switch `ServerStorage.DevSettings.Scenario` picks the test profile: `fresh`,
  `returning`, `failedLoad`, `slowLoad` (8 seconds). It is ignored outside Studio.
- Consequence, stated plainly: VS-01 does **not** prove that saves persist between sessions. That
  proof belongs to VS-04.

## 6. Files

| Path | Purpose |
| --- | --- |
| `src/shared/Opening/OpeningStates.luau` | Pure state machine: phases, allowed moves, rejection reasons |
| `src/shared/Net/Remotes.luau` | Defines `OpeningRequest` and `OpeningState` once |
| `src/shared/Config/Environment.luau` | DEV experience id, store names, dev switches |
| `src/server/Data/SaveGateway.luau` | Only door to saves: guard, in-memory store, scenarios |
| `src/server/Opening/OpeningService.server.luau` | Loads profiles, applies choices, deduplicates requests |
| `src/client/Opening/OpeningSignals.luau` | The design hook events |
| `src/client/Opening/TitleController.client.luau` | Builds the placeholder screens in code, sends choices |
| `tests/` + a test runner | Unit tests for every allowed and forbidden move |
| Remove `DryRun` scripts and `BuildInfo` | Replaced by the above |

Studio objects created by code at runtime only. The one Studio-side object is
`ServerStorage.DevSettings` (attributes), created by Claude through Rojo, not by hand.

## 7. Tests before review

1. Unit tests for the state machine: every move, every forbidden move, duplicate `requestId`,
   stale `stateVersion`.
2. Four scenario playtests (`fresh`, `returning`, `failedLoad`, `slowLoad`), each with a screenshot.
3. Spam test: a script fires the title choice 20 times in one frame; exactly one transition.
4. Failed load: write counter stays 0; Retry then succeeds when the scenario is switched.
5. Input: mouse, keyboard, gamepad (Studio emulation) and touch (Studio device emulator) reach the
   handoff. Real phones and controllers are reported as "not run".
6. Two-player test in Studio's local server: each player's opening is independent.
7. Design criteria: no world flash on join (screenshot of first frame), character cannot move behind
   the title, pending state visible after a click, loading animation shows no percentage.

## 8. Scale note

The opening runs once per join, so the cost is small: one profile load per player, two remote
messages per choice, no per-frame work. The parts built here that must scale later are the
`SaveGateway` boundary and the request/reply pattern; both are designed so VS-04 can swap the
in-memory store for ProfileStore without touching the opening logic. Sources: Roblox data store
guidance (https://create.roblox.com/docs/cloud-services/data-stores).

## 9. Setup steps at the start (announced per rule 11)

- On Stone's PC: `git pull`, tag `vs01-start` (tags must be pushed from the PC), branch
  `vs01-title`.
- Place snapshot: Studio **File > Download a Copy** to `backups/VS01-start.rbxl`. This saves a local
  file and also makes Studio save the current version of the DEV place to Roblox (same experience,
  no new one). It may add a card to Studio's Recent list.
- Connect Studio's MCP server to Claude Code on Stone's PC (restart of Claude needed once).

## 10. Out of scope

Arrival, Grandpa, plot assignment, HUD, real saving, final visuals, sound, settings, monetization.

## 11. Lead designer answers (2026-12-14)

1. Wording as in §2.
2. The five hook events are sufficient. Presentation code stays separate from profile handling, so
   camera, music, loading animation and transitions can change without touching it. Buttons show a
   pending state right after selection.
3. "Candy Factory Owner" as plain readable centred text; final typography, branding, backgrounds,
   sound and cinematics are reserved for UI-01.

Extra acceptance criteria from design: no flash of the unfinished world during loading; no movement
or interaction behind the title; repeated clicks never restart a transition; the progress animation
never pretends to measure a percentage. These are added to §7.

## 12. Approved additions during implementation (2026-12-14)

Proposed by Claude, approved by the lead designer (relayed by Stone):

1. **First-frame cover.** `src/first/LoadingCover.client.luau` runs in ReplicatedFirst and draws the
   loading screen before anything else, so the unfinished world never flashes.
   `TitleController` takes over that screen.
2. **`sync` request.** `OpeningRequest` also accepts `action = "sync"`: it returns the current state
   and changes nothing. The client sends it once at start so it never misses the first state push.
3. **No character until the handoff.** The server sets `Players.CharacterAutoLoads = false` and
   spawns the character once, when New Game or Continue is accepted. VS-03/VS-04 build on this.
