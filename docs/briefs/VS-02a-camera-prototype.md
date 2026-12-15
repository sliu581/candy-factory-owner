# VS-02a brief · Tower camera prototype

Status: **DRAFT for review.** Written by Claude (lead programmer) on 2026-12-14. Needs the lead
designer's review and Stone's approval. Per decision 8 it runs **after UI-01**; UI-01 stays the
active milestone. Nothing is built, changed in Studio or uploaded until Stone approves this brief
and the setup steps in §9 are done.

*Updated 2026-12-15 by MOB-01 (mobile first): §1, §7, §8 and §11 now make touch the main pass
input, require a measured session on the reference phone (Stone's iPhone 15 Pro), and propose
instance streaming from this milestone (MOB-01 decision M8, approved 2026-12-15; the place setting
changes only with Stone's announced yes once this brief is approved). Still a draft.*

Owner of implementation: Claude, including the grey-box geometry (built by code, see §5). The lead
designer reviews feel and readability from the evidence. Stone plays and decides.

Sources: `docs/DECISIONS.md` (VS-02a approval, tower decisions 1 to 8),
`docs/design/TOWER-review-gpt.md` (geometry and test plan), `docs/design/tower-plan-01.png`,
`GAME_DESIGN.md` v0.2 §3 and §8, `ARCHITECTURE.md`. Roblox: [Customize the
camera](https://create.roblox.com/docs/workspace/camera) (default third-person camera, occlusion
modes Zoom and Invisicam, `CameraType.Scriptable`, orthographic projection is a Studio beta that
published games cannot use yet), [Input Action
System](https://create.roblox.com/docs/input/input-action-system) (ContextActionService is being
sunset), [Input overview / PreferredInput](https://create.roblox.com/docs/input),
[Character Controller
Library](https://create.roblox.com/docs/characters/character-controller-library),
[Performance: design](https://create.roblox.com/docs/performance-optimization/design), the
[MicroProfiler / LibMP](https://github.com/Roblox/libmp) for frame times, and the community thread
on [custom camera collisions](https://devforum.roblox.com/t/custom-camera-collisions/425098) (why
the whole near-plane rectangle, not just the camera centre, must stay out of walls).

## 1. Goal

Prove, with measurements, that a **physically continuous two-floor tower at its planned size**
(36-stud 12-sided shell, two 11-stud storeys, straight stair) can be walked comfortably on phone
touch first, then mouse and keyboard and gamepad, with a camera that Claude writes (Option C). Validate or correct
the plan's dimensions before VS-02 builds the real tower.

This is a **disposable grey box**: no art, no new screens, no saving, no gameplay. The deliverable
is evidence and a recommendation, not shippable content.

## 2. What is built

**Grey-box tower**, all dimensions from `docs/design/TOWER-review-gpt.md`, origin at the shop floor
centre, +X right, +Z street, +Y up:

- 12-sided collision shell, outer face 18 and inner face 17 from the centre, wall 1. Shop floor Y0
  to ceiling 11, slab 11 to 12, workshop Y12 to ceiling 23, cap 23 to 24. A plain dome volume above
  the cap (crown near Y34) only so exterior proportions can be judged from the path.
- Front double door opening X −4 to 4, 9 high, flush sill, no door collision. Display window on the
  front-right face (6.5 × 7, sill 1.5). Upper side windows (6 × 6, sill Y15) on the −30° and +60°
  faces.
- Straight stair climbing toward −Z: clear X −10 to −4, Z +7.5 to −7.5, sixteen 0.75 rises and
  sixteen 0.9375 treads. Visible steps have no collision; a hidden smooth ramp (Y0 to Y12, 38.66°)
  carries the avatar. Floor opening X −10.25 to −3.75, Z −7.5 to 7.5. Bottom landing Z 7.5 to 13,
  top landing Z −13 to −7.5. Guards 0.25 thick, 3.5 high on exposed sides and the upper low-end
  edge, both stair exits open, underside enclosed.
- Flat coloured stand-in blocks (no collision unless the plan says the item blocks) for: drop mat,
  counter, window shelf, workshop A, empty B, sink and jug, ingredient rack, helper space, lift
  reserve. Labels float above them so screenshots are readable.
- Outside: a flat ground plane, a path from the arrival point (+8, +34) to the door, and a marker
  where Grandpa would stand (−5, +22), only to check door and window sightlines.
- A parcel stand-in (a small box welded to the avatar) for carry tests.

**Three camera candidates on identical geometry**, switchable during a test session by a dev-only
key or button (no player-facing screen):

| Candidate | What it is | Why it is tested |
| --- | --- | --- |
| A · Default | Roblox's default camera, untouched | The baseline every number is compared against |
| B · Tuned default | Default camera with indoor limits set while inside the tower: max zoom distance, Zoom vs Invisicam occlusion, camera offset | Shows how much a cheap configuration already solves, and is the ready fallback if C struggles on one input |
| C · Custom (target) | Claude's camera, `CameraType.Scriptable`, updated every render frame | Stone's decision 2026-12-14; expected winner |

Candidate C, starting values from the lead designer's plan (all in one tuning table, see §6):

- In rooms: 7 studs horizontal follow, camera 6.5 above the feet. On stairs: 4 and 5.5. Smooth
  blend between zones, no snap.
- Obstruction handling: a sphere cast from the focus point toward the desired camera position
  shortens the follow distance smoothly; the camera keeps **0.5 studs clearance** from solid
  surfaces, and the **four corners of the near plane** are checked, not only the centre.
- Look input through the **Input Action System** (one action, bindings for mouse, gamepad right
  stick and touch drag). If touch-drag look cannot be expressed as an InputAction binding, that one
  input falls back to `UserInputService`, and the report says why.
- Pitch limits so the camera never goes under the floor or through the ceiling slab.
- Restores the default camera cleanly on leaving the tower, on reset and on respawn.

## 3. Rules (what must always hold)

1. The camera is client-only. No new RemoteEvents, RemoteFunctions, attributes replicated for the
   camera, or save requests.
2. No forced facing: the camera never turns the avatar, and the avatar's controls are never taken
   away by the camera.
3. Leaving and re-entering, resetting, or dying never leaves the camera in an indoor mode outdoors
   or vice versa.
4. The prototype adds nothing to the title flow from VS-01: the character still spawns only at the
   New Game / Continue handoff (decision 2026-12-14), and then spawns at the arrival point.

## 4. Acceptance criteria (measured; numbers are proposals for review)

Each scripted route is run **ten round trips per input type** (mouse and keyboard, gamepad,
landscape touch) for every candidate. A per-frame probe on the client logs the measurements below
to the Output window; the report tabulates them.

| # | Criterion | How it is measured | Pass for C |
| --- | --- | --- | --- |
| 1 | No clipping | Frames where any near-plane corner or the camera centre is inside or closer than 0.5 studs to solid geometry (probe casts from the focus to each corner) | 0 frames on all routes |
| 2 | Avatar stays visible | Frames where the line from the camera to the avatar's head is blocked; longest blocked stretch | ≤ 1% of indoor frames, no stretch > 0.25 s |
| 3 | No snaps | Frames where the camera moves > 2 studs or turns > 15° in one frame without matching player input or a teleport/reset | 0 |
| 4 | No drift | Camera yaw and pitch change over 10 s standing still with no input, on each input type | < 0.5° |
| 5 | Stair comfort | Climb and descent time; falls; stuck events; visible foot contact with steps judged on video | 0 falls, 0 stuck; times recorded |
| 6 | Guards hold | 20 jump attempts at every guard edge and the upper low-end edge, standing and running | 0 falls into the opening (see §11, item 1) |
| 7 | Upper landing | At the top landing, workshop A is in view and unobstructed without any look input | Yes in ≥ 9 of 10 arrivals per input |
| 8 | Findability at A | Standing at A, the sink and the way back to the stairs are each found with one deliberate pan | Yes for each input (tester judgement, recorded) |
| 9 | Doorway | Crossing the sill straight and diagonally, in and out | Criteria 1 to 3 hold |
| 10 | Work view | Simulated station close-up at A, then return to play | Camera restores to follow with no snap; controls not trapped |
| 11 | Exit and re-entry | Leave, re-enter, reset inside, respawn | Never stuck indoors or outdoors |
| 12 | Avatar sizes | Smallest and largest standard avatar scales, with parcel | Criteria 1 to 6 hold |

The route list (each a round trip): arrival → door → drop mat; drop mat → stairs → upper landing →
A; A → sink → A; A → stairs down → window shelf; reverse halfway on the stair; stop on each landing;
rotate against each wall; overtake the Grandpa marker. These come from the lead designer's test
plan.

Candidates A and B are measured with the same table; they do not need to pass. Their numbers show
what C buys.

## 5. Where things live (Rojo, branch-only)

- All prototype code lives on branch **`vs02a-camera`** and is **not merged** to `main`. Only the
  report, the final tuning values and any approved dimension changes come back to `main`. Whether
  candidate C's camera module is carried into VS-03 (after review) or rewritten is decided at the
  end (§11, item 7).
- The grey box is **built by code at runtime** from one dimensions table, so nothing is added to the
  place file, nothing needs saving, and switching branches removes it completely. No Studio-owned
  world objects are created or edited.
- Expected files: `src/shared/TowerPrototype/Dimensions.luau` (every number in §2, one table),
  `src/server/TowerPrototype/BuildGreybox.server.luau`, `src/client/TowerCamera/` (candidates B and
  C, the switcher, the per-frame probe), `src/shared/TowerCamera/Tuning.luau`, and Lune unit tests
  for the pure maths (zone blending, clearance shortening, pitch limits).

## 6. What design can adjust without touching logic

Every dimension in `Dimensions.luau` (rebuild on next playtest) and every camera number in
`Tuning.luau`: follow distances and heights per zone, blend times, clearance, pitch limits, field of
view, the indoor settings for candidate B. Design proposes values; Claude applies them.

## 7. Testing on desktop and mobile

Touch is the main pass input (MOB-01). A criterion passes only if it passes on touch.

- **Real phone (required):** sessions on the reference phone, Stone's iPhone 15 Pro, in the DEV
  experience (private, owner only), covering every route and the touch measurements of §4. Getting
  the build onto the phone needs a Studio save or publish to the DEV experience: announced first,
  done only with Stone's yes (rule 11). The iPhone 15 Pro is high-end: its results are reported as
  reference-phone results and never as the minimum class. A minimum-class device is used if one is
  available (pending, no purchase commitment); otherwise the report says "not measured on a
  minimum-class device".
- **Touch, layout and controls:** Studio Device Simulator in **landscape** on three devices read
  from the simulator's current list: the newest iPhone, the newest iPad, and the lowest-resolution
  phone (currently a Samsung Galaxy A06 class device). The simulator checks layout and thumb reach;
  it does not prove phone performance, memory or real touch feel.
- **Mouse and keyboard:** Studio playtest on Stone's PC.
- **Gamepad:** Studio's controller emulator, plus a physical controller if Stone has one (open
  question in §11).
- Landscape only, both rotations (decision 2026-12-15, MOB-01 M3); portrait is not tested.

## 8. Performance

- **Baseline first:** candidate A on the grey box, recorded before any custom camera code runs.
- **Frame time:** MicroProfiler data via LibMP, p50 and p95 frame time over each route, on the
  reference phone (required) and desktop. Candidate C's own work per frame (marked with profiler
  labels) target: **≤ 0.3 ms at p95 on desktop**; its phone share of the provisional mobile budget
  (`ARCHITECTURE.md`) is proposed from the first reference-phone baseline and approved by Stone, not
  assumed. Targets, measurements and acceptance criteria are reported separately (MOB-01 §4).
- **Streaming (MOB-01 M8, approved 2026-12-15):** the grey box runs with instance streaming on; the tower
  streams as one unit (atomic or persistent model streaming, compared with evidence); rows R-54a
  (camera against walls not yet streamed in) and R-54b (stairs always present under the player)
  are run. Turning streaming on is a place setting, announced first and done only with Stone's yes.
- **Client memory:** total before and after entering the tower, recorded, no target yet.
- **Network:** count of remote messages caused by the camera: must be 0.
- **Server:** the grey box is static geometry; server memory and part count are recorded so VS-02's
  dressed tower has a comparison point.
- The grey box says nothing about Style B's real cost (props, lighting, textures). That is measured
  again in VS-02. No claim of "negligible" anywhere.

## 9. Setup, backup and rollback (each Studio step announced first, per rule 11)

At the start, after Stone's go:

1. `git pull` on `main`; tag **`vs02a-start`** and push it.
2. **Announce, then snapshot:** Studio File > Download a Copy → `backups/VS02a-start.rbxl`. (This
   makes Studio save the current DEV place version to Roblox first: same place, no new
   experience.)
3. Create branch `vs02a-camera` from `main`; connect Rojo.
4. Read `ServerStorage.DevSettings` and Studio's API access state and record them; neither is
   changed by this brief.

Rollback:

- **Code:** switch Rojo back to `main` (or delete `vs02a-camera`). Because the grey box is built at
  runtime, nothing remains in the place.
- **Place:** nothing Studio-owned is meant to change. If something did, restore from
  `backups/VS02a-start.rbxl` or the experience's version history, announced first.
- **Verification after rollback:** Studio Explorer shows no `TowerPrototype` or `TowerCamera`
  objects; a playtest on `main` behaves exactly like VS-01.

## 10. Out of scope

Art, materials, lighting design, Style B props, Grandpa (only a marker), dialogue, any screen or
HUD, deliveries, carrying logic, water, stations, saving, data stores, multiplayer and visitors
(VS-03 and later), the surrounding world, uploads of any kind, and changes to experience settings.

## 11. Open decisions (needed before or during VS-02a)

1. **Stair guards.** A default avatar jumps about 7 studs, so 3.5-stud guards can be jumped. The
   prototype tests three fixes and reports what each looks and feels like: (a) invisible collision
   above the visible guards (Claude's preference: nothing visible changes); (b) taller visible guards
   (design's call); (c) lower jump inside the tower (changes what the player can do: needs Stone's
   approval under the design-fidelity rule before it could ship). Stone chooses after the evidence.
2. **Character Controller Library.** Roblox now recommends its Luau character controller for new
   games instead of Humanoid movement. It changes how stairs, slopes and jumps behave. Switching is
   an experience setting (Avatar Settings), so it needs Stone's yes. Recommendation: VS-02a tests
   with the current default character; decide before VS-03 whether the project adopts the library,
   and if so repeat criteria 5 and 6 with it.
3. **"See everything" vs "find with one pan".** The proposal asked that in the smallest room the
   player can see the station, sink and way out at once; the lead designer proposes "each findable
   with one deliberate pan" (criterion 8). This brief uses the lead designer's version. Stone to
   confirm.
4. **Gamepad and phone available for testing.** Does Stone have a controller? *Phone answered
   2026-12-15:* Stone's iPhone 15 Pro is the reference phone; minimum-class verification pending,
   no purchase commitment.
5. **Before VS-02 production (not blocking VS-02a):** plot readiness definition, ~~target players
   per server~~, visitor access to the tower interior, ~~whether visitors see another owner's
   Grandpa~~, and the trial world boundary.
   *Answered 2026-12-14 (`DECISIONS.md`):* **eight players per server** (server capacity row), and
   **other players do see each owner's Grandpa**, as a live NPC with his equipped cosmetics and name
   tag (Grandpa NPC system row). How visitors may interact with someone else's Grandpa is still open
   (assessment D8). The other items in this point stay open.
6. **Dimension changes.** If the prototype shows a dimension should change (for example stair
   width or ceiling height), Claude proposes it with the evidence; nothing in the plan is changed
   without Stone's approval.
7. **What survives.** Carry candidate C's camera module into VS-03 after review, or rewrite it?
   Recommendation: carry it if it passes, since its tests and tuning table are the valuable part.
8. **Instance streaming (MOB-01 M8).** Recommendation: on from this prototype, so the camera and
   later client code are written to tolerate missing world objects from the start.
9. **Performance probe (MOB-01 M6).** Whether this brief's per-frame probe is built as the reusable
   DEV-only probe proposed in MOB-01 §9, or stays prototype-only.

Fallback (Option B separate interior, or a fixed-angle indoor camera) is considered **only if C
fails and only by Stone's decision** with design.

## 12. Report at the end

The required report from `CLAUDE.md`, plus: the measurement table from §4 for every candidate and
input; baseline and candidate p50/p95 frame times with device and geometry noted; the guard test
results; screenshots of each route's worst frame for C; a short clip per input type; a list of
dimension changes proposed (if any); and the recommendation. Then STOP for approval.

## 13. Scale note

- **Expected cost at target size:** one tower per plot; the camera runs only on each player's own
  client and only for their view, so it does not grow with the number of plots or players.
  Candidate C costs a few sphere and ray casts per frame (target ≤ 0.3 ms p95 on desktop, measured).
  Server memory and CPU: static geometry only; no scripts per tower. Network: none from the camera.
  Save requests: none. Mobile frame time: measured on the reference phone (required, MOB-01); the
  minimum class is reported as not measured unless a device is available; the emulator is for
  layout only.
- **Approach chosen:** a scripted camera with near-plane clearance checks, tuned per zone, input
  through the Input Action System; geometry built from one data table so dimensions can change
  without rework.
- **Alternatives rejected for now:** orthographic camera (Studio beta, published games cannot use
  it); Invisicam alone (walls fading in and out in a small round room is likely to read as broken,
  but it is still measured inside candidate B); a separate interior (Option B) because it loses the
  continuous building Stone chose; per-tower server scripts (conflicts with the approved
  architecture).
- **Sources:** listed at the top of this brief.
