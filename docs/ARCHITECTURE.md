# Architecture

Approved by Stone on 14 Dec 2026 (opening technical proposal, VS-01). Changes need a new entry in
`DECISIONS.md`.

## Toolchain

| What | Source of truth | Backup | Rollback |
| --- | --- | --- | --- |
| Game code, config tables | This Git repository (GitHub, private), synced into Studio by Rojo | Every commit on GitHub | Revert, or check out the last checkpoint tag |
| World, models, art | Place in the single DEV experience | Local `.rbxl` snapshot before each brief + the experience's version history | Reopen the snapshot or restore a version |
| Design docs, decisions | `docs/` in this repository | Git | Git |
| Player data | Data stores of the DEV experience only | Not needed during the trial | Wipe and reseed test profiles |

Tools are pinned in `rokit.toml` (Rojo, StyLua, Selene). Studio's built-in MCP server is used by AI
agents for inspection, playtests, console output and screenshots.

## Rojo layout

`default.project.json` maps only these folders; everything else in the place is Studio-owned.

| Repository folder | Studio location |
| --- | --- |
| `src/server` | `ServerScriptService.Server` |
| `src/client` | `StarterPlayer.StarterPlayerScripts.Client` |
| `src/shared` | `ReplicatedStorage.Shared` |
| `src/first` | `ReplicatedFirst.Opening` (runs before anything else: first-frame loading cover) |
| (no folder) | `ServerStorage.DevSettings`, a Configuration with dev-only attributes (`Scenario`) |

## Data safety

Three independent layers:

1. **One separate DEV experience** with Studio API access enabled. No production experience exists
   during the trial. When one is created, Studio API access stays off there.
   DEV experience: "Candy Factory Owner [DEV]", experience (universe) id `10787551656`, place id
   `93606170392212`. Studio API access is **OFF** through VS-01, which uses an in-memory store only
   behind the layer-2 guard. VS-04 switches it on, and only in this experience (decision
   2026-12-14).
2. **Code guard.** The save module knows the DEV experience id and refuses to open real data stores
   anywhere else, falling back to an in-memory store with a loud warning. Store names carry
   environment and version, e.g. `PlayerData_dev_v1`.
3. **Fake data by default.** In Studio, saves use an in-memory store unless the dev-only switch
   `ServerStorage.DevSettings.UseRealDevData` is set. `DevSettings.Scenario` selects test profiles:
   `fresh`, `returning`, `failedLoad`, `slowLoad` (VS-01); `midTutorial` arrives with VS-04.

Save rules: one save module is the only door; never save after a failed load; update-style writes,
never blind overwrites; one server holds a profile at a time (evaluate ProfileStore before VS-04).

## Authority

The server owns every decision that matters (profile status, new vs returning, plot assignment,
intro state, objectives, money, stock). Clients display state and send requests. Every request
carries a `requestId`; repeats are ignored. Replies carry a `stateVersion` so stale replies are
dropped. Presentation hooks fire on the client only after the server confirms a change.

## Foreseeable scale decisions

- Factory state lives on the server as compact data records, updated in batches on a shared clock,
  not as one script per machine.
- Clients receive only changes, only for plots they can see, and animate visuals locally.
- Saves are one profile per player, written on a timer and at key moments, never once per action.
- Customers and workers are lightweight server agents with client-drawn, pooled models.
- Performance budgets (server and mobile client) and a stress test are defined before staff and
  multi-station factories are built.

## Proposed for the starter tower (NOT approved; decide before VS-04)

From the starter tower proposal and the lead designer's review. Listed here so they are not lost;
none of this is binding until Stone records a decision. The approved architecture above is
unchanged.

- **Floors as location groups.** Each floor has an id (`ground`, `upper`, later `basement`); every
  location belongs to a floor. Plot-relative axes (origin at the shop floor centre, +X right, +Z
  street, +Y up).
- **Layout records, never world positions.** A placed item is stored as a stable instance id
  (separate from its item type), floor id, grid cell, rotation and item type, plus a layout version
  number. One grid per floor in floor-local coordinates, with blocked cells (stairs, walls, the
  lift column) and required interaction clearances and accessible routes.
- **Server-side authority unchanged.** Carry ownership, floor, interaction range, transfers and
  duplicate protection stay on the server. Required test: a visitor standing directly above or
  below another owner's stock cannot reach it.
- **Vertical transport** (later): lifts and dumbwaiters are links between locations with a capacity
  and a travel time; staff use link times and respect route availability, not live pathfinding up
  stairs.
- **Plot foundation.** Reserve the volume below the ground slab (Y −14 to −1 in the plan) and the
  wing connection points when plots are first laid out, so a basement or wing never forces a
  rebuild.
- **Camera.** The tower camera is client-only: no new save requests or network messages.
- **Cost is measured, not asserted.** World replication, streaming, memory and rendering are
  measured separately (VS-02a for the grey box, VS-02 for the dressed scene).

## Server capacity (approved 2026-12-14)

Target: **eight players per server**: eight owned plots, eight Grandpas, plus customers, employees
and growing factories. The scale rules above apply unchanged; capacity is proven with measurements
against a recorded baseline (server heartbeat and memory, client p50/p95 frame time on desktop and a
real phone), never assumed. `Players.MaxPlayers` is an experience setting and changes only with
Stone's announced yes (rule 11).

## Performance schedule (decision 2026-12-14, ENG-01)

When each kind of measurement starts. It schedules the rules above; it adds no targets. A target
appears only in a milestone's brief, is approved with that brief, and is checked against a recorded
baseline. Results go in the milestone's report; this section lists where each baseline lives once
it exists. A separate performance document is created only if the measurements outgrow this.

| Milestone | First measured here | Baseline recorded in |
| --- | --- | --- |
| VS-01, UI-01 | Nothing measured: screens only, covered by the brief's scale note | n/a |
| VS-02a | First client baseline: Roblox's default camera on the grey-box tower, then the custom camera's own cost per frame (p50 and p95 frame time), client memory in and out of the tower; server memory and part count of the grey box | VS-02a report (brief not yet approved) |
| VS-02 | The dressed Style B scene: streaming, client memory, rendering, compared with the VS-02a grey box | VS-02 report |
| VS-03 | First server baseline with eight plots and several players: server heartbeat, server memory, network traffic per player | VS-03 report |
| VS-04 | Server cost of eight live Grandpas moving with navigation at once | VS-04 report (or its NPC sub-brief if the proposed split is approved) |
| VS-07 onward | Server cost of the factory on the shared clock, per station, as stations are added | Each milestone's report |
| Before staff and multi-station factories | Server and mobile budgets, and the stress test required above | Its own brief |
| Before VS-12 | Real phone and tablet frame time across the whole trial | VS-12 report |

Rules: measure on desktop and, wherever the brief says so, a real phone; the Studio emulator never
stands in for phone frame time. A milestone that touches an already-measured area re-measures it
and compares with the baseline. If a measurement cannot be taken, the report says "not measured" and
why.

## Proposed for the opening and the Grandpa NPC system (NOT approved; decide before VS-03/VS-04)

Full reasoning, edge cases and open decisions: `docs/proposals/OPENING-GRANDPA-assessment.md`.
Listed here so they are not lost; nothing below is binding until Stone records a decision.

- **Intro state** (server-owned, saved at checkpoints): `cinematic` → `grandpaAsleep` → `walking`
  → `offered` → `tutorial` / `skipped` / `completed`. Rejoining rebuilds from the saved state. A
  completed or skipped cinematic never replays automatically; whether one interrupted before it
  finished replays is open (assessment D3). New Game commits only after the profile exists (VS01-02,
  VS01-06).
- **One `GrandpaService`** on the server: one record per Grandpa (owner, plot, bench, state,
  cosmetics), one shared model template, no per-Grandpa scripts. Movement is server-owned; clients
  only present (name tags, local hiding, owner-only dialogue, arrow).
- **Ownership checks** on every Grandpa request: requester is the owner, in range, state allows
  it, request id unseen. Non-owner clients hide the wake prompt; the server rejects them anyway.
- **Plots and benches** are assigned together from one server queue (bench *n* belongs to plot
  *n*); released only after the leaving player's save completes. A Grandpa is created when his
  owner's profile has loaded and leaves with his owner (proposed).
- **Navigation:** `PathfindingService` on the server for the bench-to-plot walk (paths cacheable,
  recompute on `Path.Blocked`, stuck handling that never moves the player), authored waypoints for
  the tower stairs. Grandpas do not collide with player characters or each other.
- **Cinematic** is client-only playback of a design-authored shot list; the server requests
  streaming around each shot (the character does not exist yet), and spawns the character on
  "finished", "skipped" or a timeout. One client camera controller owns the camera, with explicit
  hand-over between title, cinematic, follow, dialogue and work views.
- **Cosmetics (post-trial):** entitlements and equipped selections live in a separate account
  record keyed by UserId, never in the business save, so bankruptcy, resets and new playthroughs
  never touch them. Applied by the server to the model; never read by gameplay code.
