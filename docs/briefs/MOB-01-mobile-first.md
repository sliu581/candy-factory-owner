# MOB-01 brief · Mobile-first development and cross-platform multiplayer

Status: **Accepted 2026-12-15** (tag `mob01-accepted`), on the lead designer's recommendation after
review; merged into `main`.
Documentation only: no code, no Studio, no experience settings, no uploads, no purchases, no test
access changes. Written by Claude (lead programmer) on 2026-12-15 from Stone's mobile-first
decision and the lead designer's ten conditions (§3). Checkpoint: Git tag `mob01-start` only
(documentation-only exception, decision 2026-12-14). Branch `mob01-mobile-first`.

UI-01 stays the active game milestone. The lead designer's UI-01 creative stages continue
separately, and their acceptance is recorded with the UI-01 implementation brief, not here; that
brief follows the merge of this branch.

**Reconciled 2026-12-15 with the UI-01 Stage 09 handoff** (Stone's answers, relayed by the lead
designer): M3 answered (landscape only, both rotations), M5 answered (Xbox and PlayStation in
scope for release), and the supported device mix widened to every supported device. Recorded as
`DECISIONS.md` rows of that date (Approved, not merged). New open item M10 (console and TV
verification). Nothing else in this brief changed status.

Sources: Stone's requirements (2026-12-15, `DECISIONS.md`); the lead designer's review of the
MOB-01 assessment (relayed by Stone, 2026-12-15); `ARCHITECTURE.md`; `GAME_DESIGN.md` v0.3;
`REGRESSION_TESTS.md`; the VS-02a draft brief; `docs/proposals/OPENING-GRANDPA-assessment.md`.
Roblox: [Design for performance](https://create.roblox.com/docs/performance-optimization/design)
(pick a baseline low-end device and watch frame rate and memory throughout development; low-end
phones crash on out-of-memory), [Test on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)
(the Studio emulator checks layout and controls but is not accurate for memory),
[Improve performance](https://create.roblox.com/docs/performance-optimization/improving),
[Memory consumption](https://create.roblox.com/docs/projects/performance-optimization/memory),
[Instance streaming](https://create.roblox.com/docs/workspace/streaming),
[SLIM distant models](https://create.roblox.com/docs/workspace/streaming/slim) (beta),
[Input overview / PreferredInput](https://create.roblox.com/docs/input),
[Input Action System](https://create.roblox.com/docs/input/input-action-system),
[Roblox mobile system requirements](https://en.help.roblox.com/hc/sv/articles/203625474-Roblox-Mobile-System-Requirements)
(public sources disagree on the iOS minimum and give no reliable RAM figure), and the Roblox Studio
best-practices list (2026-12-10).

## 1. Goal

Bring every project document in line with Stone's mobile-first and cross-platform requirements
before the UI-01 implementation brief is written, so that every later brief is planned, built and
verified phone-first. MOB-01 changes what the documents require and when things are measured. It
changes no approved gameplay mechanic and no approved visual direction.

## 2. The requirements (Approved, not merged: `DECISIONS.md` row 2026-12-15)

Stone's wording of 2026-12-15, endorsed in full by the lead designer the same day. The lead
designer's recovered summary says "any combination of supported devices" in item 3; which devices
are supported is set in §5.3 (consoles: decision M5, answered 2026-12-15: in scope for release).

1. Mobile is the primary development platform. Phone usability, touch interaction and mobile
   performance take priority over desktop convenience.
2. Full cross-platform multiplayer: mobile and PC players join and play together in the same
   servers.
3. Eight simultaneous players per server, in any mix of mobile and PC devices.
4. Shared gameplay, economy and progression across platforms; account progression carries between
   devices.
5. Every core gameplay interaction is comfortably achievable on mobile without hover, keyboard
   shortcuts or precise mouse input.
6. The premium Style B visual ambition is preserved; architecture and optimization are designed
   around mobile constraints from the beginning.
7. Real mobile performance testing starts early, not at VS-12.

*Widened 2026-12-15 (M5, `DECISIONS.md`):* items 2 and 3 cover every supported device: phones,
tablets and PCs now, Xbox and PlayStation at release, eight owners per server in any supported mix.

## 3. The lead designer's conditions and where each is met

| # | Condition | Where |
| --- | --- | --- |
| 1 | Numbers are provisional until representative baselines exist; targets, measurements and acceptance criteria are distinct | §4, §5; `ARCHITECTURE.md` (mobile budget) |
| 2 | Approved Style B fidelity is preserved; a consequential player-visible reduction needs alternatives and Stone's approval | §5.4; `ARCHITECTURE.md`; `GAME_DESIGN.md` §4 |
| 3 | Simulated-owner workload testing is distinct from genuine eight-client testing | §7 |
| 4 | Real cross-device persistence stays unimplemented until VS-04; device switching, session locking, failed-load protection and stale-save tests are planned | §7.3; `REGRESSION_TESTS.md` R-50 to R-53 |
| 5 | Touch, keyboard, mouse and gamepad supported; landscape-only mobile recommended; dedicated console release deferred pending Stone. *Stone answered 2026-12-15: landscape only in both rotations; Xbox and PlayStation in scope for release* | §5.3; decisions M3, M5 |
| 6 | Streaming recommended from VS-02a, with camera, staircase, cinematic and missing-instance failure cases | §6; VS-02a draft §8, §11 |
| 7 | Simulated owners and the reusable performance probe stay proposed future work; nothing implemented here | §9 |
| 8 | UI-01 stays the active game milestone; Stage 08 continues; the UI-01 implementation brief follows this merge | Status line; `ROADMAP.md` |
| 9 | The approved visual direction through Stage 07 is preserved; creative acceptance is recorded separately from engineering verification | §4; `DECISIONS.md` row 2026-12-15 |
| 10 | The completed diff returns for the lead designer's independent review before merge | §11 |

## 4. Words used from now on

These complement the four status words in `CLAUDE.md`; they do not replace them.

| Word | Means | Who sets it |
| --- | --- | --- |
| **Target** | A number we aim for. Provisional until a representative baseline exists on the device it names; it may then be revised, by a `DECISIONS.md` row | Proposed by Claude, approved by Stone |
| **Measurement** | A number actually recorded, always with device, scene, build (commit), method, date and sample length. Never estimated, never copied from another device | Whoever ran it; goes in the milestone report |
| **Acceptance criterion** | A pass/fail check named in an approved milestone brief. A target becomes a criterion only when a brief says so. Before a representative baseline exists, missing a target triggers a report and a decision, not an automatic failure | The milestone brief |
| **Creative acceptance** | Stone (on the lead designer's recommendation) accepts how something looks, moves and feels | Stone, lead designer |
| **Engineering verification** | Claude shows with tests and measurements that it works: on touch, within budget, on the named devices, without regressions; the lead designer checks it independently | Claude, then the lead designer |

Both are needed for a milestone to be accepted, and they are recorded separately. Creative
acceptance of a design (for example UI-01 through Stage 07) does not claim it already meets the
mobile budget; engineering verification never overrules creative acceptance without Stone.

## 5. Platforms, budget and devices

### 5.1 What is free and what is work

Roblox puts phone, tablet and computer players into the same servers by default; cross-platform
play needs no separate matchmaking. Player saves are already one profile per account (approved
architecture), not per device. The work is in four places: touch-first controls and screens, a
phone performance budget, real low-end-phone testing from the start, and a way to verify eight
players without eight people every time (§7).

### 5.2 Provisional mobile budget (targets; decision M4)

All of these are **targets**, not measurements. None has been measured. The first representative
baseline (UI-01 for the screens, VS-02a for 3D, VS-02 for the Style B scene, VS-03 for the server)
tests whether each is realistic, and any revision comes back to Stone. Each milestone brief turns
the relevant ones into its own acceptance criteria and splits them into its share (for example the
camera's slice of the frame).

**Consoles and TV: no target is set.** No console hardware is available. Console targets are
proposed when console verification starts (M10), from a console baseline, never copied from the PC
column.

| Measure | Minimum phone | PC |
| --- | --- | --- |
| Client frame time in the heaviest trial scene with eight players' worth of content | p50 ≤ 25 ms, p95 ≤ 33 ms (steady 30 fps) | p95 ≤ 16.7 ms (60 fps) |
| Client memory (Roblox Performance Stats, total) | ≤ 900 MB peak; zero out-of-memory crashes in device sessions | Recorded, no target |
| 30-minute session | p95 frame time at minute 30 within 20% of minute 1 (heat throttling, leaks) | n/a |
| Join to title screen | ≤ 10 s on Wi-Fi | Recorded |
| Network received per player | ≤ 50 KB/s average over a session | Same |
| Server, eight players | Heartbeat ≥ 55 Hz sustained; server memory not growing over 30 minutes | Same server |

### 5.3 Devices, inputs and orientation (decisions M2, M3, M5)

- **Minimum supported phone (provisional):** an entry-level Android phone with 3 to 4 GB RAM,
  Galaxy A0x class (the lowest-resolution phone class in Studio's Device Simulator list), and an
  iPhone XR / iPhone 11 class iPhone (A12/A13 chip). The exact Android model is fixed when Stone
  chooses a test phone. Older devices may still play; the project does not optimize for them.
  Tablets count as mobile; the phone is the design target.
- **Reference phone:** Stone's iPhone 15 Pro (confirmed by Stone 2026-12-15). It is a high-end
  phone, so its measurements show how the game runs at the top of the range and catch gross
  problems early; they say nothing about the minimum. Every report that measures on it says so.
- **Minimum-class verification: pending, no purchase commitment** (Stone, 2026-12-15). Until a
  minimum-class device is available (bought, borrowed or a tester's), the "minimum phone" column of
  §5.2 stays unverified and every report states "not measured on a minimum-class device". The
  Studio Device Simulator still checks layout and thumb reach on the smallest screens, but never
  stands in for memory or frame time. When minimum-class verification starts is part of decision
  M2; it should be before the VS-02 art budget is fixed, because that is where Style B's real cost
  appears.
- **Inputs:** touch, keyboard and mouse, and gamepad are all supported. Touch leads design and
  acceptance. Nothing may depend on hover, a keyboard shortcut or precise pointing; shortcuts may
  exist as extras on desktop.
- **Orientation (answered, M3):** landscape only on phones and tablets, in both rotations, so the
  notch or cutout may be on either side. Layouts assume two hands; on the title, the action sits
  within the left thumb's reach. No portrait.
- **Consoles (answered, M5):** Xbox and PlayStation are in scope for release. Every screen is
  therefore readable on a TV at viewing distance inside TV-safe margins and fully operable with a
  controller alone (no cursor); consoles, phones and PCs play together where platform policies and
  player settings permit. PC gamepad support is the starting point. Roblox's console requirements
  are researched and cited in the first brief that plans console verification. When that starts
  and on which hardware is open (M10); until then every report says "not verified on console
  hardware". Release scope does not enable anything now. Console availability is an experience
  setting and changes only with Stone's announced yes (rule 11).

### 5.4 Style B under mobile constraints

Style B stays the approved direction. Mobile constraints change **how** it is built (instance
streaming, SLIM stand-ins for distant scenery, built-in materials where they match the look, shared
textures, pooled effects), not **what the player is promised**. If a budget cannot be met without a
consequential player-visible reduction, Claude stops, investigates alternatives, writes up the
player-visible trade-offs and asks Stone (engineering standard 1). Roblox lowers graphics quality
automatically on weaker devices. From VS-02 on, creative acceptance reviews Style B on the
reference phone (required), including at a lowered graphics quality, and on a minimum-class device
at its automatic quality once one is available; until then the report says the minimum-class look
is not verified.

## 6. Instance streaming (decision M8)

**Recommendation:** turn on instance streaming from VS-02a, so all client code is written to
tolerate missing world parts from the first 3D milestone. Roblox's own guidance names streaming as
the main memory, join-time and frame-rate tool for most places; adding it later would mean
revisiting every client script that assumes the world is present. Turning it on is a place setting:
announced first and done only with Stone's yes (rule 11), inside VS-02a, not here.

Failure cases each brief must handle and test (rows R-54a to R-54d in `REGRESSION_TESTS.md`):

| Area | Failure | Required handling (proposed) |
| --- | --- | --- |
| **Camera** (VS-02a, VS-03) | Clearance casts find no wall because the wall is not streamed in yet, so the camera passes through where a wall will appear | The player's own tower streams as one unit that stays loaded while they are near or inside it (atomic or persistent model streaming, chosen in VS-02a with evidence); the camera treats a missing tower model as "hold the last safe pose" |
| **Staircase** (VS-02a, VS-02) | Stair treads or guards streamed out under a player, or not yet in when they arrive | Stairs are part of the tower unit; a player can never be on a floor whose collision is not present; tested on the reference phone (required) and on a minimum-class device when available, otherwise reported as not verified on the minimum class |
| **Cinematic** (VS-04) | The character does not exist yet, so nothing streams around it; an aerial shot plays before its scenery arrives | The server requests streaming around each shot before it plays; each shot has a timeout and a fallback (hold, skip to the next shot, or end the cinematic cleanly); distant village scenery uses lightweight stand-ins (SLIM beta, if available) |
| **Missing instance** (all client code) | A script waits forever for, or indexes, an object that is streamed out: another player's Grandpa, a station prompt, a shelf, the Grandpa arrow target | Client code never assumes a world object exists; it reads positions and state from server data, shows nothing (or a safe fallback) while the object is absent, and rebuilds when it streams back in. No unbounded waits on world objects |
| **Join and spawn** (VS-03, VS-04) | The spawn area is not streamed in when the character appears | The server requests streaming around the spawn point before spawning the character (it already spawns the character itself) |

The server always has the whole world (streaming is client-side only), so server rules, NPC
navigation and ownership checks are unaffected.

## 7. Verifying eight-player cross-platform behaviour

### 7.1 Four layers, and what each does not prove

| Layer | What it is | Proves | Does **not** prove |
| --- | --- | --- | --- |
| **A. Studio multi-client test** | Studio's local server with up to eight clients on Stone's PC | Game logic, ownership, interference between players, rough server cost | Phone performance, real network, persistence, Roblox's real servers |
| **B. Simulated-owner workload** (future, §9) | A DEV-only switch that adds seven simulated owners (plots, Grandpas, later factories and customers) to a real DEV server, so one real phone sees an eight-owner world | Client rendering and memory, and server CPU and memory, under an eight-owner **workload** on Roblox's real servers | Networking between eight real clients, replication to eight clients, concurrency between real players' requests, persistence |
| **C. Genuine eight-client sessions** | Eight real clients (people, or accounts Stone owns) on a mix of supported devices (phones and PCs; consoles once enabled) in one DEV server | Networking, replication, concurrency of real requests, cross-device play, server cost with real clients | Long-term persistence edge cases unless the session tests them; it is rare and expensive, so it is scheduled, not continuous |
| **D. Performance probe** (future, §9) | A DEV-only module through which every client reports frame time and memory | Comparable per-device records for every session | Anything by itself; it records layers A to C |

Simulated-owner results are always reported as workload results and never as eight-player
networking, replication, persistence or concurrency results.

### 7.2 Testing schedule (approved with this brief)

| Milestone | Device work |
| --- | --- |
| **UI-01** | First device check: rebuilt title, loading and components on the reference phone (iPhone 15 Pro), and on a minimum-class device if one is available (otherwise reported as not measured). Touch-only completion, safe area (Roblox top-bar buttons), minimum text and tap-target size, transition frame time, an empty-place client memory floor. R-40 (no world flash on join) closed with a slow-motion recording if possible. Both landscape rotations; controller-only completion and TV-size layout in Studio (simulation, not console hardware; R-57) |
| **VS-02a** | Phone baseline required; touch is the main pass input; streaming failure cases for camera and staircase |
| **VS-02** | Dressed Style B scene on the reference phone (required) and on a minimum-class device if available (strongly recommended before the art budget is fixed; otherwise reported as not verified); the art budget (textures, parts, lights, effects) is set here; 30-minute session; creative review at the automatic quality level |
| **VS-03** | First mixed real-server session (PC and phone in one DEV server, layer C with two clients); Studio network simulator with a mobile profile; layer A with eight clients |
| **VS-04** | Real saves arrive: device switching, session locking, failed-load protection and stale-save tests (§7.3); eight Grandpas and the cinematic's aerial shots on the reference phone (required) and on a minimum-class device if available, otherwise reported as not verified |
| **VS-07 onward** | Every new station re-measured on the reference phone (required) and on a minimum-class device when available |
| **Mid-trial (around VS-06)** | One genuine eight-client mixed session (layer C), if test access is approved (M7) |
| **VS-12** | Every regression row on every device |
| **Before console release** | Console hardware: TV readability, controller-only play, frame time and memory, mixed play with phones and PCs (M10) |

Device policy for every row above: the reference phone is required; a minimum-class device is used
only when one is available (pending, no purchase commitment, M2), and until then every report states
"not verified on a minimum-class device". No row is blocked by the missing device, and no
reference-phone result is reported as a minimum-class result.

Each device session needs the current code in the DEV place on Roblox, which means a Studio save
or publish to the DEV experience: announced first and done only with Stone's yes (rule 11).

### 7.3 Cross-device persistence (unimplemented until VS-04)

Real saving does not exist yet: VS-01 uses an in-memory store and Studio API access stays off until
VS-04 (decisions 2026-12-14). Nothing before VS-04 may claim cross-device progression works. VS-04
must plan and pass these, on real DEV data stores:

| Row | Test | Expected |
| --- | --- | --- |
| R-50 | **Immediate device switch:** play on PC, quit, join on the phone within seconds (and the reverse) | The latest progress is there, or the join waits safely for the previous server to release the profile; never an older copy, never a new game |
| R-51 | **Session locking:** the same account joins a second server while the first still holds the profile | Only one server holds the profile; the second waits or tells the player, and never writes |
| R-52 | **Failed load across devices:** a load fails on one device | Retry only, never New Game, never a write; the other device's progress is untouched |
| R-53 | **Stale save:** a slow or disconnected old session tries to write after a newer session has saved | The old write is refused; progress never goes backwards |

These build on the approved save rules (one door, never save after a failed load, update-style
writes, one server per profile, ProfileStore evaluated before VS-04).

## 8. Decisions for Stone

| ID | Decision | Recommendation |
| --- | --- | --- |
| M1 | ~~Confirm the seven requirements~~ *Answered 2026-12-15:* Stone's requirements, endorsed by the lead designer (§2) | Done |
| M2 | ~~Minimum supported phone classes (§5.3), and by which milestone minimum-class verification starts~~ *Answered 2026-12-15:* classes approved; verification planned before the VS-02 art budget is fixed; reference phone required; minimum class unverified until a device is available; obtaining one needs separate approval | Done |
| M3 | ~~Landscape only on phones~~ *Answered 2026-12-15:* yes, phones and tablets, both rotations, two-handed, title action within the left thumb's reach | Done |
| M4 | ~~The provisional budget (§5.2), and the amended rule that project-wide provisional targets live in `ARCHITECTURE.md` while acceptance criteria stay in briefs~~ *Answered 2026-12-15:* approved as provisional targets | Done |
| M5 | ~~Dedicated console release: deferred, or in scope~~ *Answered 2026-12-15:* Xbox and PlayStation in scope for release, with TV readability, controller-only operation and mixed-platform play where permitted; enabling consoles is not authorized now | Done |
| M6 | ~~Simulated owners and the probe as future engineering work, each in a later brief (§9)~~ *Answered 2026-12-15:* direction approved, not the build | Done |
| M7 | Test access for genuine multi-client sessions (testers' accounts, or second accounts Stone owns): an experience setting, announced first when needed. *Answered 2026-12-15:* decided before VS-03; nothing changes now | Deferred to before VS-03 |
| M8 | ~~Instance streaming on from VS-02a (§6)~~ *Answered 2026-12-15:* yes; the place setting changes inside VS-02a with Stone's announced yes | Done |
| M9 | ~~UI-01 implementation brief follows the merge of MOB-01~~ *Decided 2026-12-15* (`DECISIONS.md`, MOB-01 start row; the lead designer's condition 8): it follows MOB-01's merge | Done |
| M10 | ~~When console and TV verification starts, and on which hardware (none is available)~~ *Answered 2026-12-15:* simulated in Studio from UI-01 (R-57); hardware decided before console availability is enabled | Done |

All answered 2026-12-15 and recorded as `DECISIONS.md` rows (M7 by deciding when it is decided).
None of them authorizes a Studio action, setting change, test access change or purchase.

## 9. Future engineering work (direction approved, M6; not built by MOB-01)

- **Simulated owners** (layer B): DEV-only, guarded like `DevSettings.Scenario` (DEV experience
  only, off by default), never reachable in another experience. Suggested timing: with or right
  after VS-03, in its own brief.
- **Reusable performance probe** (layer D): generalizes the per-frame probe the VS-02a draft already
  plans into a DEV-only client module with a server collector. Suggested timing: VS-02a (as part of
  that brief) or a small brief of its own just before it.

Both need their own approved briefs, scale notes and registry entries.

## 10. Technical section (documentation-only brief: items 1, 2, 4 and 7)

1. **Reuse.** No module is touched. The plan builds on the approved architecture (server authority,
   one save module, one profile per account), the Input Action System and `PreferredInput` already
   used by `TitleController`, and the performance schedule from ENG-01.
2. **Modules.** None added or changed. Documents changed: `DECISIONS.md`, `GAME_DESIGN.md` (v0.4
   draft for the lead designer), `ARCHITECTURE.md`, `ROADMAP.md`, `REGRESSION_TESTS.md`, the VS-01 report (one dated correction),
   `CLAUDE.md`, `docs/briefs/VS-02a-camera-prototype.md` (still a draft), `HANDOFF.md`,
   `DEV_LOG.md`; this brief added. `MODULE_REGISTRY.md` unchanged (no code).
4. **Regression risk.** Code is unchanged, so behaviour cannot regress; automated rows R-01 to R-04
   are rerun as a check. Documentation risk: a rule changed in one file but not another, or a
   proposal read as approved. Mitigated by marking every unanswered item with its M number and by
   the lead designer's independent review.
7. **Verification.** Lead designer's independent review of the diff (`git diff
   mob01-start..mob01-mobile-first`), then Stone's answers to the open M items and approval. New rows:
   R-44 to R-49, R-50 to R-53, R-54a to R-54d, R-55 to R-57 (all "not yet run"); R-41 and R-43
   rescheduled.

## 11. Out of scope, checkpoint and rollback

Out of scope: any code, Studio action, place or experience setting (streaming, orientation, console
availability, `MaxPlayers`, Character Controller Library, Server Authority), uploads, purchases,
publishing, test access changes, and the UI-01 brief itself.

Checkpoint: tag `mob01-start` on `main` at `bea7263`. Rollback: delete the branch; `main` is
untouched until Stone merges (or explicitly delegates the merge) after the lead designer's review.
