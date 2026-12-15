# Roadmap

Two-week vertical slice "Grandpa's Inheritance" (see `GAME_DESIGN.md` section 8). Each milestone is a
separate brief that needs Stone's approval before work starts. Cut breadth before quality.

| ID | Deliverable | Status |
| --- | --- | --- |
| VS-00 | Development environment, toolchain and dry run (change, sync, playtest, back up, roll back; Codex participation) | Done and accepted 2026-12-14 (tag `vs00-accepted`) |
| VS-01 | Loading and title (new, returning, failed-load; one input one transition; back and retry) | Done and accepted 2026-12-14 (tag `vs01-accepted`); merged to `main`. Not reopened by the opening cinematic: New Game now leads into VS-04's cinematic instead of straight to the plot |
| UI-01 | Interface foundation: typography, spacing, colour tokens, panels, buttons and focus states, icons, transitions; rebuild VS-01 title from it | **Active: planning, no brief approved.** Creative direction through Stage 07 creatively accepted (2026-12-15); later creative stages are recorded with the UI-01 implementation brief. Implementation brief drafted for review (`docs/briefs/UI-01-interface-foundation.md`, branch `ui01-brief`); Stages 01 to 08 creatively accepted (Approved, not merged); four of the five reference originals in `docs/design/ui01/` (D located in the lead designer's Library; the original file is still to be supplied). GPT's review: conditional design approval; its three blocking corrections are made in revision 2, awaiting its re-check. The brief is phone-first: touch-only completion, safe area, minimum text and tap-target size, phone transition cost, and the first device check on the iPhone 15 Pro (rows R-41, R-44 to R-46), both landscape rotations, and controller-only and TV-size layout in Studio (R-57, simulation). Carries VS-01 items: focus warnings (VS01-05), safe area, loading tween (VS01-03), LoadingStarted guarantee (VS01-04), reference images. New from the opening update: the component sheet should also define the dialogue panel and choices, Grandpa speech bubble, world name tag (long-username test), arrow/waypoint marker and cinematic transitions (fade, letterbox, skip hint); built here or in a small UI-01b before VS-04 (open decision D11) |
| ENG-01 | Development workflow reinforcement (documentation only): module registry, regression tests, brief and review checklists, session-start checks, performance schedule | Done and accepted 2026-12-15 (tag `eng01-accepted`); merged to `main`. A side task: UI-01 stays the active game milestone and the order is unchanged |
| MOB-01 | Mobile-first and cross-platform requirements across the documents (documentation only): platforms, provisional mobile budget, devices, testing schedule, eight-player verification layers, streaming failure cases, cross-device persistence tests | Done and accepted 2026-12-15 (tag `mob01-accepted`); merged to `main`. Decisions M1 to M10 recorded (M7 is decided before VS-03). A side task: UI-01 stays the active game milestone |
| VS-02a | Camera prototype: grey-box two-floor tower at the plan's real dimensions, walkable staircase, Claude's custom camera compared with the default; disposable, no screens, no saving | Not started. Brief drafted for review (`docs/briefs/VS-02a-camera-prototype.md`, on `main` since the `opening-docs` merge), not approved; GPT's review pending. Runs after UI-01. Proposed addition after that review: hand-over between a scripted (cinematic or dialogue) camera and the follow camera with no snap. MOB-01: touch is the main pass input, a measured reference-phone session is required, and instance streaming is on from here (M8, decision 2026-12-15; the place setting changes only with Stone's announced yes) |
| VS-02 | The starter tower (exterior, shop, staircase, workshop) and a representative surrounding Style B environment, first-pass quality | Not started. Waits for VS-02a approval. Proposed extra scope for the opening (needs Stone's approval, D13): eight plot slots with the same tower, park benches, navigable bench-to-plot routes, cinematic sightlines, a small living-room set and a low-detail village backdrop for the aerial shots. Not the finished Candy Land map. MOB-01: the Style B art budget is set here, measured on the phone (minimum-class device strongly recommended first) |
| VS-03 | Spawn, camera and minimal HUD (integrates the VS-02a camera; no drift indoors either) | Not started. Now also: eight plots per server, plot and bench assignment, spawn rules (bench area for a new run, own plot for Continue), Players.MaxPlayers 8 (experience setting, announced first), multi-owner test. MOB-01: first phone and PC in one real DEV server, Studio network simulator with a mobile profile, phone HUD layout |
| VS-04 | Cinematic, wake Grandpa, follow him and choose | Not started. Must fix first: no gameplay without a saved profile (VS01-06); explicit `hasSave` (VS01-02). **Proposed split** (D15, each its own brief): VS-04a safe profile and intro state; VS-04b Grandpa NPC foundation (needs VS-03); VS-04c cinematic player and handoff (needs the VS-02a camera and UI-01 transitions); VS-04d wake, reveal and walk (needs VS-02 routes); VS-04e introduction and tutorial choice. Cinematic choreography comes from a separate lead designer brief. MOB-01: cross-device persistence tests R-50 to R-53 with real saves; cinematic and eight Grandpas measured on the phone |
| VS-05 | Ingredient ordering | Not started, needs provisional economy |
| VS-06 | Delivery, carrying and water | Not started |
| VS-07 | One complete taffy process | Not started |
| VS-08 | Tray to hotbar to shelf | Not started |
| VS-09 | First customer | Not started |
| VS-10 | XP and level 2 | Not started |
| VS-11 | One meaningful upgrade | Not started |
| VS-12 | Blind playtest and regression | Not started |

Order (decision 2026-12-14): UI-01, then VS-02a, then VS-02. VS-04 to VS-12 keep their order;
criteria that mention "the room", "the shelf" or "the station" apply on the matching floor of the
tower. The VS-04 split, the D-numbered open decisions and the reasoning behind them are in
`docs/proposals/OPENING-GRANDPA-assessment.md` (proposed, not approved).

Server target (decision 2026-12-14): eight players per server, proven by measurement; any mix of
supported devices (decisions 2026-12-15: phones, tablets and PCs; Xbox and PlayStation at release).

Device testing (MOB-01, decision 2026-12-15): from UI-01 on every milestone, not only VS-12. One
genuine eight-client mixed session around VS-06 if test access is approved (M7). Details in
`ARCHITECTURE.md` (performance schedule).

Outside the trial: underground production, wings, goods lifts and dumbwaiters, the finished Candy
Land map and full town, full recipe catalogue, advanced staff, large-scale building, final
bankruptcy rules, paid features including the Grandpa cosmetics store (direction confirmed, not
built), leaderboards. Xbox and PlayStation are in scope for release (M5) but are not enabled during
the trial; screens are built TV-readable and controller-operable from UI-01 on.
