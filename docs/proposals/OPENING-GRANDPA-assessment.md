# Assessment: opening cinematic, Grandpa NPC system and eight-player servers

**Status: PROPOSED engineering assessment. Nothing in this file is approved or implemented.**
Written by Claude (lead programmer) on 2026-12-14 on branch `opening-docs`, in answer to the design
update relayed by Stone. The **approved design intent** is recorded in `DECISIONS.md` (five rows
dated 2026-12-14, top of the table) and `GAME_DESIGN.md` v0.3 §3 and §7. This file holds only
**proposed** solutions, conflicts, milestone impact and open decisions. No code, animation,
asset, upload or Studio change was made.

Inputs read: `CLAUDE.md`, `AGENTS.md`, every file in `docs/` on `main` (`5b02670`), branch
`tower-docs` (`9c6c057`: the 11 tower decisions, `GAME_DESIGN.md` v0.2, GPT's tower review and
plan) and branch `vs02a-brief` (`c1b12f2`: the draft VS-02a brief), plus the VS-01 report's
carry-forward items. **GPT's independent review of `tower-docs` and `vs02a-brief` has not arrived
yet.** This file does not answer, pre-empt or replace it; `opening-docs` is stacked on top of
`vs02a-brief` so the tower decisions are carried, not rewritten, and the VS-02a brief itself is
left untouched for that review.

---

## 1. Technical conflicts and dependencies

| # | Conflict or dependency | Where | Proposed handling |
| --- | --- | --- | --- |
| C1 | **Name tag spoils the reveal outside the cinematic.** The tag is hidden from the cinematic camera, but after spawning the player walks up to a sleeping NPC labelled `<You>'s GRANDPA` before waking him (step 8 "discovers his identity"). Other players' tags (`Bob's GRANDPA`) also give the joke away. | Design update §B, §C | Decision D2 below. Recommended: each client hides all Grandpa tags until that player has woken their own (client-local, no network cost). |
| C2 | **Tower-era "short scripted path, not live pathfinding"** vs the new "NPC navigation" for the bench-to-property walk. | `GAME_DESIGN.md` v0.2 §3 Accept row; tower proposal §4 | Recorded as superseded where they conflict (decision row). Proposed: PathfindingService outdoors; inside the tower, the same mover follows authored waypoints (or pathfinding links) for the stairs. |
| C3 | **Character is not spawned until the handoff** (VS-01 decision: `CharacterAutoLoads = false`). The cinematic runs with no character, so instance streaming has no character to stream around, and its shots cover the village, the park and a living-room set. | ARCHITECTURE, VS-01 decision | The server requests streaming around each shot (`Player:RequestStreamAroundAsync`, replication focus) before the client cuts to it. Must be **verified in a test** before the cinematic brief commits to shot locations; I have not tested streaming without a character. |
| C4 | **Camera ownership.** Title (VS-01), cinematic (VS-04), tower follow camera (VS-02a), station close-up (later) and dialogue framing all want the camera. The VS-02a brief only defines candidates and "restores default camera on exit". | VS-02a brief §2, §3 | One client camera controller with exclusive modes and explicit hand-over; the cinematic's last shot hands a pose to the follow camera with no snap. Proposed VS-02a additions in §4 below, **to apply after GPT's review**, not now. |
| C5 | **The old man in the cinematic is a live NPC.** For continuity he should be the player's own Grandpa on his real bench, so the player's Grandpa and bench must exist and be streamed before shot 5. Other players (and their Grandpas) may appear in a live aerial shot. | Design update §B.5, §C | Spawn the player's Grandpa when their profile loads, before the cinematic. Whether other players may appear in shots: decision D10. |
| C6 | **Arrival point.** The VS-02a brief and GPT's plan use an arrival point (+8, +34) and a Grandpa marker (−5, +22) in front of the tower. The player now spawns near a bench, not at the plot. | VS-02a brief §2, tower review | No change to VS-02a: those points remain the sightline test for arriving at the property behind Grandpa. Spawn location moves to VS-03 / VS-04. |
| C7 | **Returning-player title behaviour.** `GAME_DESIGN.md` §3 said "start a new run or continue", but the trial decision is Continue-only for an existing save. | GAME_DESIGN §3, DECISIONS | Fixed in v0.3. Continue never plays a cinematic that was completed or skipped; whether it replays one interrupted before it finished is open (D3). |
| C8 | **Profile safety comes first.** VS01-02 (explicit `hasSave`) and VS01-06 (no handoff without a created profile) block VS-04. The cinematic must not start until the profile exists, or a player could finish it with nothing saved. | VS-01 report | First VS-04 sub-brief (VS-04a). |
| C9 | **Cosmetics survive bankruptcy, resets and new playthroughs**, so they cannot live in the business save. | Design update §D | Separate account-level record (proposed in §3.8). Nothing built in the trial. |
| C10 | **Players.MaxPlayers = 8** is an experience setting, visible on Stone's account (rule 11). | Design update §E | Announce and change only with Stone's yes, proposed during VS-03. |
| C11 | **Interface foundation gate.** Dialogue panels, choice buttons, world name tags and cinematic transitions (fade, letterbox, skip hint) are new screens/components; rule 8 says later screens use shared components only. | CLAUDE.md rule 8 | Decision D11: include their tokens and component specs in UI-01, or add a small UI-01b before VS-04. |
| C12 | **Assets.** Grandpa's model, sleeping/waking/walking animations and the living-room set will need uploads (animations especially). None is authorized. | CLAUDE.md rules 9, 11 | Placeholders (default rig, built-in animations) in the system briefs; real assets via announced uploads in their own brief. |
| C13 | **Avatar joint upgrade.** From 18 Feb 2027 all R15 rigs use AnimationConstraint joints; code that edits Motor6Ds breaks. | Roblox best practices (2026-12-10) | Grandpa code never touches Motor6Ds; poses via animations / Animation Graph parameters only. |

---

## 2. Proposed intro state (server-owned, saved at checkpoints)

The server already owns "intro state" (ARCHITECTURE, Authority). Proposed values, in order:

| State | Saved? | Meaning | On rejoin (proposal, decision D5) |
| --- | --- | --- | --- |
| `cinematic` | yes, at New Game commit (after the profile is created) | New run started, cinematic not finished | Proposed, open under D3: Continue replays the interrupted cinematic once (skippable), then `grandpaAsleep`. A cinematic that was completed or skipped is never in this state and never replays automatically |
| `grandpaAsleep` | yes | Spawned, Grandpa still on the bench | Spawn near the bench, arrow to Grandpa, no cinematic |
| `walking` | yes, when woken | Woken and revealed; walking to the property | Grandpa is placed at the property, awake and waiting; arrow points to him. The walk is not repeated. |
| `offered` | yes, on arrival | Introduction done, tutorial offered | Grandpa at the property; the offer reopens when the player approaches him |
| `declinePending` | no (falls back to `offered`) | Player declined, sees confirm/reconsider | Treated as `offered` |
| `tutorial` (+ objective id) | yes | Accepted; existing resume rule applies | Existing rule: last safe objective |
| `skipped` / `completed` | yes | Final | Never replays the introduction |

Every transition is a request with a `requestId` and the existing duplicate protection; replies
carry `stateVersion`. Presentation (camera, dialogue, sound, animation) fires only after the server
confirms, as in VS-01.

---

## 3. Proposed Grandpa NPC system

### 3.1 Shape

- **One `GrandpaService` on the server** creates, places, moves and removes Grandpas. Each Grandpa
  is a record `{ ownerUserId, plotId, benchId, state, cosmetics }` plus one model cloned from a
  single template. No per-Grandpa scripts (fits the approved architecture).
- **Server-owned movement.** Grandpa's parts stay owned by the server so no client can move him.
- **Client presentation module** on each client: name tags, local hiding (cinematic, pre-reveal),
  dialogue display for the owner, the arrow. Clients never decide Grandpa state.
- **Animations** through an Animation Graph with a few server-set parameters (asleep, waking,
  walking speed, talking), per the current Roblox recommendation for NPCs; placeholders until
  assets are approved.

### 3.2 Ownership validation

- The owner is set by the server when the plot is assigned; the model carries a read-only
  `OwnerUserId` attribute for display.
- Every interaction (wake, talk, accept, decline, skip) is a server request checked for: requester
  is the owner, distance to Grandpa within range, state allows it, request id not seen before.
- The wake prompt exists on every Grandpa but each non-owner client hides it locally; the server
  still rejects non-owners. Whether visitors get a harmless flavour line when they interact with
  someone else's Grandpa: decision D8 (proposal: no interaction in the trial).

### 3.3 Several players joining at once

- Plot assignment is one server queue: each join takes the lowest free plot of eight; a plot and its
  bench are released only after the leaving player's save completes.
- Bench belongs to the plot (bench *n* for plot *n*), so two Grandpas can never claim one bench.
- A Grandpa is created when its owner's profile has loaded (not on join), because loading is
  asynchronous; a failed load creates no Grandpa (VS-01 failed-load screen stays in control).

### 3.4 Bench placement and overlap

- Eight fixed bench seats, spaced so sleeping Grandpas and their tags never overlap (proposal:
  at least 8 studs apart, tags offset).
- Layout choice is decision D6: **(a)** one shared park with eight benches (one strong cinematic
  location, but walk length differs per plot), or **(b)** a bench near each plot (equal walk length,
  fairer timing, eight smaller park corners). Recommendation: (b), or (a) with plots arranged so
  every bench-to-plot walk is within about 10% of the others.
- Proposed target walk length: 30 to 45 seconds at Grandpa's pace, set by design.

### 3.5 Navigation and interruptions

- The bench-to-plot path is computed on the server with `PathfindingService` (paths can be cached
  per bench and plot, since both are static) and followed waypoint by waypoint. Pathfinding
  modifiers keep him on footpaths.
- `Path.Blocked` ahead of Grandpa triggers a recompute (Roblox's documented pattern, also needed
  because streaming can change what blocks a path).
- **Grandpas do not collide with player characters or with each other** (collision groups), so
  players cannot body-block someone's Grandpa and Grandpas never pile up. He still collides with
  the world.
- Stuck detection: no progress for a few seconds → recompute; after repeated failure, move him to
  the next waypoint **only while his owner cannot see him**, otherwise wait. Last resort: place him
  at the property and point the arrow there. The player is never moved.
- Inside the tower (after acceptance), the same mover follows authored waypoints for the stairs,
  matching the tower note that staff use links rather than live pathfinding on stairs.

### 3.6 A player walking away while Grandpa leads (decision D4)

Proposal; the player's control is never touched:

| Distance from owner | Grandpa |
| --- | --- |
| up to ~12 studs | Walks at normal pace |
| 12 to ~25 studs | Slows down, glances back |
| beyond ~25 studs | Stops, turns, waves; short call-out line |
| beyond ~60 studs or out of range for ~20 s | Walks on to the property and waits by the door |

The arrow points at Grandpa for the whole walk. If the owner overtakes him and reaches the property
first, the introduction starts when Grandpa arrives. Distances and times live in a tuning table for
design.

### 3.7 Independent progress, respawn and rejoining

- Each player's intro state is separate server data; no dialogue or cinematic pauses the shared
  world or another player (existing requirement).
- **Character respawn mid-walk:** Grandpa pauses, the arrow re-points to him; spawn location follows
  VS-03's spawn rules. Proposed: respawn at the player's plot during and after the walk, at the bench
  area before waking.
- **Rejoin:** see §2. Grandpa is rebuilt from saved state, never replayed from the start (rejoin
  states proposed under decision D5). A completed or skipped cinematic never replays automatically;
  whether a cinematic interrupted before it finished replays is open (decision D3).
- **Owner leaves:** proposed (decision D7): his Grandpa leaves too (fade out), so the world only
  holds Grandpas of present players (at most eight).

### 3.8 Name tags and cosmetics

- **Tag:** a world-space billboard on Grandpa's head, text `<PlayerUsername>'s GRANDPA`. Usernames
  are already moderated by Roblox and need no filtering. Longest case (20-character username) is a
  layout test for UI-01. Username vs display name: decision D9 (the update says username).
- **Hiding:** the cinematic hides all Grandpa tags locally; per C1, tags are also hidden until the
  player's own reveal if Stone agrees.
- **Name tag cosmetics:** if they only change style (colour, frame, font), no text filtering is
  needed. If players can type their own text, Roblox requires server-side filtering with
  `TextService` and a one-per-minute limit: decision D12.
- **Ownership store (post-trial, proposed):** entitlements and the equipped selection live in a
  separate **account record** keyed by the player's UserId, never inside the business save, so
  bankruptcy, resets and new playthroughs cannot touch them. Purchases would use game passes
  (Roblox records ownership on the account) or developer products with an idempotent receipt
  handler writing to that record; which one is a post-trial choice. Cosmetics are applied by the
  server to the model, so everyone sees the same thing, and never feed any gameplay value.

### 3.9 Cinematic

- Client-only playback of a shot list authored by design (camera poses, timings, cuts, fades) in a
  data module, so GPT can tune it without logic changes.
- Server side: New Game commit → profile created (VS-04a) → Grandpa spawned on his bench →
  streaming requested for the shots → client plays → client reports "finished" or "skipped" →
  server spawns the character near the bench. A **server timeout** spawns the character anyway if
  the client never reports, so nobody is stuck in a cinematic.
- The living-room set is a separate small set placed away from the village (it never needs to be
  visible from gameplay).
- Skip and replay rules: decision D3.

---

## 4. Milestone impact

| Milestone | Impact | Proposal |
| --- | --- | --- |
| **UI-01** (active) | Dialogue panel with choices, Grandpa speech bubble, world name tag, arrow/waypoint marker, cinematic transitions (fade, letterbox, skip hint) are future components that must come from the shared system. | Add their tokens and specs to the UI-01 component sheet so they are consistent; build them in UI-01 or a small UI-01b before VS-04 (decision D11). Add a long-username tag to UI-01's test list. |
| **VS-02a** | The tower camera must accept hand-over from a scripted camera and give it back. | After GPT's review, add to the brief: one camera controller with modes; candidate C starts from a supplied pose and blends in; test "scripted shot → follow camera" with no snap (criterion 3) and "follow → dialogue framing → follow". No other change. |
| **VS-02** | Scene needs benches, a navigable bench-to-plot route, cinematic sightlines and a living-room set. | Environmental scope in §5. |
| **VS-03** | Eight plots, plot assignment, spawn rules (bench area for a new run, own plot for Continue), MaxPlayers 8, a multi-owner test. | Plot and bench slots designed together; plot assignment queue from §3.3; layout records stay plot-relative (already proposed), so a player can occupy any of the eight slots. |
| **VS-04** | Grows from "walk to Grandpa and choose" to profile safety, cinematic, NPC system, wake, walk, introduction and choice. | Split below. |

### Proposed VS-04 split (each its own brief, branch, test and approval)

| Brief | Deliverable | Depends on | Independently testable by |
| --- | --- | --- | --- |
| **VS-04a** Safe profile and intro state | Fix VS01-02 and VS01-06; real DEV data stores (Studio API access on, DEV only, with Stone's yes); evaluate ProfileStore; intro state from §2; `midIntro` preview scenarios | VS-01 | Unit tests and scenarios: new, returning, failed load, each intro state on rejoin; no gameplay without a saved profile |
| **VS-04b** Grandpa NPC foundation | Reusable `GrandpaService`, one template, eight bench slots, ownership, name tags, sleeping pose (placeholder), spawn/remove with owner, collision groups | VS-03 (plots), VS-04a | Multi-client local test: each player gets exactly one Grandpa on the right bench, tags correct, non-owners cannot interact, leaving removes him; server cost measured with eight |
| **VS-04c** Cinematic player and handoff | Shot-list player with placeholder shots on the existing scene, tag hiding, streaming per shot, timeout, skip/replay per D3, hand-over to the follow camera | VS-04a, VS-02a camera, UI-01 transitions | New Game → cinematic → ordinary control, on every input; A completed or skipped cinematic never replays automatically. Interrupted cinematic recovery and optional manual replay remain open under D3. |
| **VS-04d** Wake, reveal and walk | Arrow, owner-only wake, reveal dialogue (placeholder copy), bench-to-plot navigation, walk-away behaviour (D4), stuck handling, respawn and rejoin mid-walk | VS-04b, VS-02 route | Walk tests: follow, lag, overtake, wander off, reset mid-walk, rejoin mid-walk; eight walks at once; player input never overridden |
| **VS-04e** Introduction and tutorial choice | Introduction at the property; accept, decline, reconsider, confirmed skip; stop at the first objective | VS-04d, UI-01 dialogue | The original VS-04 tests: accept, decline then reconsider, confirmed skip, returning save; one player's choice never affects another |

VS-04b and VS-04c can run one after the other in either order; VS-04a goes first. The cinematic's
final choreography (GPT's brief) drops into VS-04c's shot list without code changes.

---

## 5. Environmental scope needed for a convincing cinematic (proposal, needs Stone's approval)

Build only what the camera and the walk need, at first-pass Style B quality, in line with tower
decision 11 (representative surroundings, no full town):

1. **Living-room set**: one small interior, dressed only for its shots.
2. **The starter plots**: eight plot slots with the identical tower (one model, placed eight
   times), plus frontage and the approach path (already in VS-02).
3. **Park and benches**: the eight bench seats (layout per D6), with enough park around them for
   the bench shot and the wake-up.
4. **Navigable walking routes** from each bench to its plot, clear of obstruction, also used by
   pedestrians later.
5. **Village silhouette for the aerial shots**: a ring of low-detail candy-village buildings,
   trees and hills placed where the composed shots look, as backdrop rather than enterable town.
   Static backdrop models are candidates for Roblox's SLIM distant-model rendering (currently a
   beta) to stay cheap.
6. **Skybox and distant scenery** for the vistas.

Shots are composed first (GPT's brief), and the set list is cut to what those shots see. Anything
an aerial shot shows that the player can later walk to must be at gameplay quality; anything only
seen from the air can stay backdrop.

---

## 6. Decisions Stone still needs to make

Needed before the UI-01 brief is final:
- **D11** Dialogue, name tag, arrow and cinematic-transition components: inside UI-01, or a small
  UI-01b before VS-04? (Recommended: specs in UI-01, build where the schedule fits.)

Needed before VS-02 / VS-03 briefs:
- **D1** Merge order: `opening-docs` sits on `vs02a-brief`, which sits on `tower-docs`. Merging it
  merges all three; GPT's pending review should land on the earlier two first.
- **D6** Bench layout: one shared park, or a bench near each plot? Target walk length?
- **D13** Approve the environmental scope in §5 (or cut it).
- **D14** When to change Players.MaxPlayers to 8 (proposed: during VS-03, announced first).

Needed before VS-04 briefs:
- **D2** Name tags before the reveal: (a) hide only your own until woken, (b) hide all Grandpa tags
  from you until you have woken yours (recommended), (c) show all.
- **D3** Cinematic: skippable the first time? Replay if interrupted before it finished (proposed:
  yes, once)? Replayable later from a menu? Not part of D3: a completed or skipped cinematic never
  replays automatically (`GAME_DESIGN.md` §3, Continue never replays a completed or skipped
  introduction).
- **D4** Walk-away behaviour (§3.6 proposal).
- **D5** Rejoin rules for each intro state (§2 proposal).
- **D7** Does a Grandpa leave the world with his owner (proposed), or stay on the plot?
- **D8** Can visitors interact with someone else's Grandpa at all (proposed: no, in the trial)?
- **D9** Username (as written) or display name on the tag?
- **D10** May other players and their Grandpas appear in a player's live cinematic shots?
- **D15** Approve the VS-04 split (§4).

Post-trial (not blocking):
- **D12** Name tag cosmetics: style only, or custom text (needs filtering and rate limits)?
- Game passes or developer products for cosmetics; final skin and name tag prices.
- What Grandpa does day to day after the lesson; whether a full sale or a new playthrough replays
  the cinematic and the bench wake-up.

---

## 7. Scale note

- **Expected cost at eight players:** at most eight Grandpa NPCs (full Humanoid rigs, server-owned
  physics), one path computation per walk, a handful of recomputes at most; name tags are static
  billboards; intro state adds a few saved fields to the existing profile write (no extra save
  requests: written at the existing checkpoints). The cinematic is client-only apart from start,
  finish and streaming requests. Network: Grandpa movement replicates like any character; eight is
  small. Mobile frame time: eight animated rigs plus the cinematic backdrop are the unknowns.
- **What must be measured, not assumed:** server heartbeat and memory with eight clients, eight
  Grandpas walking at once, customers and later employees added on top (their own budgets under the
  existing "lightweight agents" rule); client frame time p50/p95 during the aerial shots and in the
  park with eight Grandpas, on desktop and a real phone. Studio's multi-client local test covers
  logic and rough cost; a real eight-player measurement needs real accounts in the DEV experience,
  which is a limitation to plan for.
- **Approach chosen:** one server service with data records and a single template; server-owned
  movement; client-local presentation and hiding; account record separate from the business save.
- **Rejected:** per-Grandpa scripts (conflicts with the approved architecture); client-driven
  Grandpa movement (exploitable, desync between players); a scripted tween along a fixed line
  instead of navigation (contradicts the approved "NPC navigation" and breaks on obstacles);
  cosmetics inside the business save (would be wiped by bankruptcy or reset).
- **Sources:** Roblox [Character pathfinding](https://create.roblox.com/docs/characters/pathfinding)
  (blocked paths, modifiers, streaming caveats),
  [`Player:RequestStreamAroundAsync`](https://create.roblox.com/docs/reference/engine/classes/Player),
  [Instance streaming](https://create.roblox.com/docs/workspace/streaming),
  [SLIM distant models](https://create.roblox.com/docs/workspace/streaming/slim) (beta),
  [Text filtering](https://create.roblox.com/docs/ui/text-filtering),
  [Animation Graph editor](https://create.roblox.com/docs/animation/graph-editor),
  [AnimationConstraint](https://create.roblox.com/docs/reference/engine/classes/AnimationConstraint)
  (joint upgrade, 18 Feb 2027), Roblox Studio best-practices list (2026-12-10), and the project's
  `ARCHITECTURE.md`.

## 8. Rollback

Documentation only, on branch `opening-docs`. Rolling back means deleting the branch; `main`,
`tower-docs` and `vs02a-brief` are unchanged by it.
