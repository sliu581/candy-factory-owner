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
  multi-station factories are built. *(MOB-01: a provisional mobile budget now exists from the start,
  see "Mobile performance budget" below; the stress test before staff and multi-station factories
  stays.)*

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

Target: **eight players per server**, in any mix of supported devices (decisions 2026-12-15: phones, tablets and PCs; Xbox and
PlayStation at release): eight
owned plots, eight Grandpas, plus customers, employees and growing factories. The scale rules above apply unchanged; capacity is proven with measurements
against a recorded baseline (server heartbeat and memory, client p50/p95 frame time on desktop and a
real phone), never assumed. `Players.MaxPlayers` is an experience setting and changes only with
Stone's announced yes (rule 11).

## Platforms and devices (approved 2026-12-15)

From Stone's mobile-first requirements (`DECISIONS.md`, 2026-12-15); details and reasoning in
`docs/briefs/MOB-01-mobile-first.md`.

- **Mobile first.** Phone usability, touch and mobile performance come before desktop convenience;
  every brief plans, builds and verifies on the phone first.
- **One server for all devices.** Phone, tablet and PC players share the same servers (Roblox's
  default; no separate matchmaking), eight per server in any mix. Xbox and PlayStation are in scope
  for release and join the same servers where platform policies and player settings permit
  (decision 2026-12-15, M5). Console availability is an experience setting, not enabled now.
- **Landscape only** on phones and tablets, both rotations, designed for two hands (decision
  2026-12-15, M3).
- **TV and controller only.** Every screen is readable at TV distance inside TV-safe margins and
  fully operable with a controller alone (M5). When console hardware verification starts is open
  (M10).
- **One progression.** Gameplay, economy and progression are identical on every platform, and an
  account's progress carries between devices. The business save is one profile per account (the
  save rules above); nothing in it depends on the device. Real cross-device persistence does not
  exist until VS-04 (real saving), and nothing before VS-04 may claim it works.
- **Input.** Touch, keyboard and mouse, and gamepad, through the Input Action System, with layouts
  and prompts chosen from `UserInputService.PreferredInput`. No core interaction needs hover, a
  keyboard shortcut or precise pointing.
- **Style B is preserved.** Mobile constraints change how it is built, not what the player is
  promised; a consequential player-visible reduction needs alternatives and Stone's approval
  (engineering standard 1).
- **Reference phone:** Stone's iPhone 15 Pro (high-end; never stands in for the minimum).
  Minimum-class verification is pending, with no purchase commitment.

## Mobile performance budget (decision 2026-12-15, MOB-01 M4; provisional targets)

**Targets**, not measurements: none of these numbers has been measured. Each is provisional until a
representative baseline exists on the device it names, and any revision is a `DECISIONS.md` row. A
target becomes an **acceptance criterion** only when an approved milestone brief names it; before a
representative baseline exists, missing a target triggers a report and a decision, not an automatic
failure. **Measurements** are recorded with device, scene, commit, method, date and sample length.

| Measure | Minimum phone | PC |
| --- | --- | --- |
| Client frame time, heaviest trial scene with eight players' worth of content | p50 ≤ 25 ms, p95 ≤ 33 ms | p95 ≤ 16.7 ms |
| Client memory (Performance Stats, total) | ≤ 900 MB peak; no out-of-memory crashes | Recorded |
| 30-minute session | p95 at minute 30 within 20% of minute 1 | n/a |
| Join to title screen | ≤ 10 s on Wi-Fi | Recorded |
| Network received per player | ≤ 50 KB/s average | Same |
| Server with eight players | Heartbeat ≥ 55 Hz sustained; memory not growing over 30 minutes | Same server |

Consoles: no target set. Console targets are proposed from a console baseline when console
verification starts (M10), never copied from the PC column.

Minimum phone class (decision 2026-12-15, M2): entry-level Android with 3 to 4 GB RAM (Galaxy A0x class) and
iPhone XR / iPhone 11 class. Until a minimum-class device is available, the minimum column is
unverified and every report says "not measured on a minimum-class device"; measurements on the
iPhone 15 Pro are reported as reference-phone results. Minimum-class verification is planned before
the VS-02 art budget is fixed; obtaining a device needs Stone's separate approval.

## Performance schedule (decision 2026-12-14, ENG-01; revised by MOB-01, decision 2026-12-15)

When each kind of measurement starts. Provisional project-wide targets are in the mobile budget
above (M4); acceptance criteria appear only in a milestone's brief, are approved with
that brief, and are checked against a recorded baseline. Results go in the milestone's report; this
section lists where each baseline lives once it exists. A separate performance document is created
only if the measurements outgrow this. *(MOB-01 replaces "Nothing measured" for UI-01 and "Before
VS-12" as the first phone measurement, per requirement 7.)*

| Milestone | First measured here | Baseline recorded in |
| --- | --- | --- |
| VS-01 | Nothing measured: screens only, covered by the brief's scale note | n/a |
| UI-01 | First device check: the rebuilt screens on the reference phone (and a minimum-class device if available): touch-only completion, safe area, text and tap-target size, transition frame time, and the client memory floor of the near-empty place; both landscape rotations; controller-only and TV-size layout in Studio (simulation, R-57) | UI-01 report |
| VS-02a | First 3D client baseline on desktop **and the reference phone** (required): Roblox's default camera on the grey-box tower, then the custom camera's own cost per frame (p50 and p95 frame time), client memory in and out of the tower; server memory and part count of the grey box; streaming failure cases for camera and stairs (if streaming is approved, M8) | VS-02a report (brief not yet approved) |
| VS-02 | The dressed Style B scene on the phone: streaming, client memory, rendering, compared with the VS-02a grey box; a 30-minute session; the art budget is set here (minimum-class device strongly recommended before it is fixed) | VS-02 report |
| VS-03 | First server baseline with eight plots and several players: server heartbeat, server memory, network traffic per player; first phone and PC in one real DEV server; Studio network simulator with a mobile profile | VS-03 report |
| VS-04 | Server cost of eight live Grandpas moving with navigation at once; the cinematic and eight Grandpas on the phone; cross-device persistence tests (R-50 to R-53) | VS-04 report (or its sub-briefs if the proposed split is approved) |
| VS-07 onward | Server cost of the factory on the shared clock, per station, as stations are added, and its phone frame time | Each milestone's report |
| Around VS-06 | One genuine eight-client mixed session, if test access is approved (M7, decided before VS-03) | That milestone's report |
| Before staff and multi-station factories | Server and mobile budgets confirmed against baselines, and the stress test required above | Its own brief |
| VS-12 | Every device across the whole trial | VS-12 report |
| Before console release | Console hardware: TV readability, controller-only play, frame time and memory, mixed play (M10) | Its own brief |

Rules: measure on the phone always and on desktop where useful; the Studio emulator never stands in
for phone frame time or memory. A milestone that touches an already-measured area re-measures it
and compares with the baseline. If a measurement cannot be taken, the report says "not measured" and
why. Each device session needs the current code **published** to the existing DEV experience
(File > Publish, never Publish As; a save alone does not reach devices, and running servers keep
their old version), announced first and done only with Stone's yes (rule 11). The UI-01 brief
(§6.6.1) gives the procedure: ids checked before publishing, a build label verified on the device,
and recovery if a session is interrupted. *(Corrected on `ui01-brief`, 2026-12-15: it previously
said "a Studio save or publish".)*

## Mobile and cross-platform (decisions 2026-12-15, MOB-01)

Full reasoning: `docs/briefs/MOB-01-mobile-first.md`. None of these authorizes a Studio action,
place or experience setting, test access change or purchase; each still needs its brief and Stone's
announced yes.

- **Instance streaming from VS-02a (M8).** All client code tolerates missing world objects: never an
  unbounded wait on a world object, state read from server data, rebuilt when an object streams back
  in. The player's own tower streams as one unit (atomic or persistent model streaming, chosen in
  VS-02a with evidence). The server requests streaming around cinematic shots and the spawn point.
  Failure cases: brief §6, rows R-54a to R-54d. A place setting, changed only with Stone's yes.
- **Cross-device persistence tests in VS-04:** immediate device switch, session locking, failed load
  across devices, stale save (R-50 to R-53).
- **Four verification layers** (brief §7): Studio multi-client test; simulated-owner workload;
  genuine eight-client sessions; performance probe. Simulated-owner results are workload results and
  never stand in for networking, replication, persistence or concurrency.
- **Future engineering work (M6: direction approved, not the build), each in its own brief:** simulated owners
  (DEV-only, guarded like `DevSettings.Scenario`); a reusable DEV-only performance probe
  (generalizing the VS-02a probe).
- **Test access for genuine multi-client sessions (M7):** decided before VS-03.

## Proposed for mobile and cross-platform (NOT approved)

- **Device settings separate from the business save.** Per-device preferences (camera
  sensitivity, graphics) never live in the business profile, so switching devices or resetting a
  business never mixes them up.
- **Evaluate before VS-03** (experience settings, Stone's yes): the Character Controller Library
  (already open in VS-02a §11) and Server Authority (client prediction, which keeps a phone
  player's own movement responsive under mobile network lag).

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
