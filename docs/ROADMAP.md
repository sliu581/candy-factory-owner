# Roadmap

Two-week vertical slice "Grandpa's Inheritance" (see `GAME_DESIGN.md` section 8). Each milestone is a
separate brief that needs Stone's approval before work starts. Cut breadth before quality.

| ID | Deliverable | Status |
| --- | --- | --- |
| VS-00 | Development environment, toolchain and dry run (change, sync, playtest, back up, roll back; Codex participation) | Done and accepted 2026-12-14 (tag `vs00-accepted`) |
| VS-01 | Loading and title (new, returning, failed-load; one input one transition; back and retry) | Done and accepted 2026-12-14 (tag `vs01-accepted`); merged to `main` |
| UI-01 | Interface foundation: typography, spacing, colour tokens, panels, buttons and focus states, icons, transitions; rebuild VS-01 title from it | Next: planning. Carries VS-01 items: focus warnings, safe area, loading tween, LoadingStarted guarantee, reference images |
| VS-02a | Camera prototype: grey-box two-floor tower at the plan's real dimensions, walkable staircase, Claude's custom camera compared with the default; disposable, no screens, no saving | Not started. Brief drafted for review on branch `vs02a-brief` (`docs/briefs/VS-02a-camera-prototype.md`), not approved. Runs after UI-01 |
| VS-02 | The starter tower (exterior, shop, staircase, workshop) and a representative surrounding Style B environment, first-pass quality | Not started. Waits for VS-02a approval |
| VS-03 | Spawn, camera and minimal HUD (integrates the VS-02a camera; no drift indoors either) | Not started |
| VS-04 | Walk to Grandpa and choose | Not started. Must fix first: no gameplay without a saved profile (VS01-06); explicit `hasSave` (VS01-02) |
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
tower.

Outside the trial: underground production, wings, goods lifts and dumbwaiters, full town, full recipe catalogue, advanced staff, large-scale building, final
bankruptcy rules, paid features, leaderboards.
