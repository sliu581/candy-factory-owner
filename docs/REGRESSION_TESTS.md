# Regression tests

Every check that has to keep passing as the game grows. It builds up over the milestones: every
milestone adds the checks for what it built, and no check is removed without a `DECISIONS.md` row.
This file lists checks only. Work still to be done (carry-forward items, limitations) stays in the
milestone report and `ROADMAP.md`.

## How it is used

1. **Every brief** names, in its regression section (`CLAUDE.md`, brief checklist), the rows it
   reruns: all automated rows, plus every Studio and manual row for a system the brief touches.
2. **Every report** gives the result of each row it ran, and updates the "Last result" column.
   A row that was not run is reported as not run, never as a pass.
3. **New behaviour adds rows.** A fixed bug adds a test that fails on the old code (as for VS01-01).
4. **VS-12** (blind playtest and regression) reruns every row.
5. The lead designer's review checks that new behaviour has rows and that the rows the brief named
   were run.

Layers, cheapest first:

| Layer | Who runs it | Proves |
| --- | --- | --- |
| Automated | Claude, from the terminal (Lune, StyLua, Selene, Rojo) | Pure rules, formatting, lint, that the project builds |
| Studio | Claude through Studio MCP, or Stone by hand from the written steps | Behaviour that needs Roblox services, in the DEV place |
| Manual | Stone | What MCP cannot do (for example typing into Roblox chat) |
| Device | Stone on a real phone, tablet or controller: the reference phone (iPhone 15 Pro) from UI-01 on, and a minimum-class device when available | Real touch, real frame time and memory, real controllers. Reference-phone results never stand in for the minimum class |

A Studio preview never proves persistence, real-device behaviour or behaviour under real network
conditions (`CLAUDE.md`, engineering standard 4).

## Automation policy

- Unit tests run with Lune (`tests/`, runner `tests/run.luau`, helpers `tests/TestKit.luau`;
  decision 2026-12-14). No other test framework is added without Stone's approval.
- Rules that can be written without Roblox services (state machines, validation, economy maths,
  recipe steps, timers given a clock value) go in shared pure modules and get Lune tests, the same
  pattern as `OpeningStates`. Server scripts that need Roblox services stay thin and call those
  modules.
- A check moves from Studio to automated when its logic can be expressed as a pure function. Each
  brief says which of its new checks are automated and why the rest cannot be.

## Checks

"Last result" gives the milestone, date and result of the most recent run.

### Automated

| ID | Check | How | Expected | Origin | Last result |
| --- | --- | --- | --- | --- | --- |
| R-01 | Unit tests | `lune run tests/run` | All pass (54 at ENG-01) | VS-01 brief §7.1 | MOB-01, 2026-12-15: 54 passed, 0 failed |
| R-02 | Format | `stylua --check src tests` | No changes needed | VS-00 | MOB-01, 2026-12-15: clean |
| R-03 | Lint | `selene src tests` | 0 errors, 0 warnings | VS-00 | MOB-01, 2026-12-15: clean (Selene 0.33.0, std roblox) |
| R-04 | Project builds | `rojo build -o <file outside the repo>` | Builds | VS-00 | MOB-01, 2026-12-15: builds |

What R-01 covers today, by spec file:

- `tests/OpeningStates.spec.luau`: every allowed and forbidden move in the opening, failed load and
  retry, `sync`, duplicate request ids for the whole session (VS01-01), the 256-request cap, spam,
  stale replies, invalid payloads, no choice leaked before handoff.
- `tests/Environment.spec.luau`: the real-data-store guard (off in VS-01, DEV experience only),
  store name, load timing, scenario selection.

### Studio (DEV place, Rojo synced to the branch)

Set the scenario at `ServerStorage > DevSettings > Attributes > Scenario`, then press Play.
`DevSettings.WriteCount` shows the number of profile writes.

| ID | Check | Steps | Expected | Origin | Last result |
| --- | --- | --- | --- | --- | --- |
| R-10 | New player | Scenario `fresh`; click New Game | New Game only; no character before the click; one write; character spawns after handoff | VS-01 §7.2 | VS-01, 2026-12-14: pass |
| R-11 | Returning player | Scenario `returning`; wait for the title; **while still on the title**, send a forged New Game; then press Return | Continue only; the forged New Game is rejected with `newGameNotAllowed` and the title stays; Return reaches handoff with Continue; no write. (A forged New Game sent after handoff is rejected as `notOnTitle` and does not test this rule.) | VS-01 §7.2 | VS-01, 2026-12-14: pass (the recorded rejection reason was `newGameNotAllowed`, which the server gives only on the title) |
| R-12 | Failed load and recovery | Scenario `failedLoad`; press Retry; press gamepad B; send a forged New Game; switch scenario to `fresh`; press Retry | Retry only; B does nothing; forged New Game rejected (`notOnTitle`); Retry fails while `failedLoad`; recovers to the title after the switch; WriteCount 0 throughout | VS-01 §7.2, §7.4 | VS-01, 2026-12-14: pass |
| R-13 | Slow load | Scenario `slowLoad` | Loading screen with a moving bar and no percentage; no character for 8 s; then the title | VS-01 §7.2, §7.7 | VS-01, 2026-12-14: pass |
| R-14 | Spam | Scenario `fresh`; after the title shows, fire 20 different request ids and 20 copies of one id in one frame | Exactly one accepted transition, one write, one character | VS-01 §7.3 | VS-01, 2026-12-14: pass |
| R-15 | Every input method reaches handoff | Mouse; keyboard Return; Controller Emulator A; Device Simulator touch | All four reach handoff; gamepad shows a focus ring | VS-01 §7.5 | VS-01, 2026-12-14: pass |
| R-16 | Two players are independent | Scenario `fresh`; local server with 2 players; one chooses New Game first, then the other | Each player's opening, write and character are separate | VS-01 §7.6 | VS-01, 2026-12-14: pass |
| R-17 | Nothing moves behind the opening | Every scenario | No character exists before handoff | VS-01 §7.7 | VS-01, 2026-12-14: pass |
| R-18 | Pending state | Click the title button | Button shows "…" and cannot be pressed until the server answers | VS-01 §7.7 | VS-01, 2026-12-14: pass |
| R-19 | Held A through a failed Retry | Scenario `failedLoad`; hold A for 4 s | One `retryLoad` accepted; no second retry | Lead designer, VS-01 review | VS-01, 2026-12-14: pass |
| R-20 | Held A across a successful Retry | Start in `failedLoad`, switch to `fresh` on the server, hold A for 4 s, release | Title shown with New Game focused; release does nothing; a separate press starts New Game | Lead designer, VS-01 review | VS-01, 2026-12-14: pass |

### Manual (Stone)

| ID | Check | Steps | Expected | Origin | Last result |
| --- | --- | --- | --- | --- | --- |
| R-30 | Enter in Roblox chat does not select | Scenario `fresh`; Play; wait for New Game; press `/`, type anything, press Enter | The chat message sends; the title stays; New Game does not start | Lead designer, VS-01 review | VS-01, 2026-12-14: pass (Stone) |

### Open: partly verified or not yet run

These are tracked here so they are never mistaken for passes.

| ID | Check | Status | Needed by |
| --- | --- | --- | --- |
| R-40 | No world flash on join (first rendered frame shows only the cover) | Partly verified: every screenshot shows the cover, but MCP cannot capture the first frame. Needs a slow-motion recording on a real device | UI-01 or VS-02 |
| R-41 | Real phone, tablet and physical controller | Not run. *Rescheduled by MOB-01 (requirement 7):* reference phone from UI-01 and in every milestone after; minimum-class device when available; tablet and physical controller by VS-12; Xbox and PlayStation hardware before console release (M10) | UI-01 (first), every milestone |
| R-42 | Saves persist across sessions (real DEV data stores) | Not run; real saving starts in VS-04 | VS-04 |
| R-43 | Behaviour under real network latency | Not run. *MOB-01:* Studio network simulator with a mobile profile from VS-03 (partial: simulated); real mobile networks before any public test | VS-03 (simulated), before any public test (real) |

Added by MOB-01 (all not yet run; each milestone brief turns the relevant ones into steps and
acceptance criteria):

| ID | Check | Status | Needed by |
| --- | --- | --- | --- |
| R-44 | Touch only: every screen and every core interaction of the milestone can be completed by touch alone, with no hover, keyboard shortcut or precise pointing | Not run | UI-01, then every milestone |
| R-45 | Phone layout: safe area clear of Roblox's top-bar buttons, minimum text and tap-target size, smallest phone in landscape, both rotations with the cutout on either side (Device Simulator for layout, reference phone for real touch) | Not run | UI-01, then every new screen |
| R-46 | Phone frame time and memory against the provisional mobile budget (`ARCHITECTURE.md`), reported with device, scene and commit; minimum class reported as "not measured" until a device is available | Not run | UI-01, then every milestone |
| R-47 | 30-minute phone session: p95 frame time at minute 30 compared with minute 1; no out-of-memory crash | Not run | VS-02 |
| R-48 | Mixed devices: a phone and a PC in one real DEV server see each other and every multiplayer system that exists at that milestone (VS-03: avatars, plots, spawn), and neither can affect the other's business. Grandpa checks are added from VS-04: each player sees the other's Grandpa; a visitor may walk alongside another player's Grandpa, but can never control, wake or redirect him or advance his owner's tutorial; shelf, customer and later checks are added when those systems are implemented | Not run | VS-03, extended from VS-04 |
| R-49 | Mobile network: Studio network simulator with a mobile profile (latency, packet loss); no lost or duplicated request, readable feedback while waiting | Not run | VS-03 |
| R-50 | Immediate device switch: play on PC, quit, join on the phone within seconds (and the reverse) | Not run. Expected: latest progress present, or the join waits safely for the old server to release the profile; never an older copy, never New Game | VS-04 |
| R-51 | Session locking: the same account joins a second server while the first holds the profile | Not run. Expected: only one server holds it; the second waits or informs and never writes | VS-04 |
| R-52 | Failed load across devices: a load fails on one device | Not run. Expected: retry only, never New Game, never a write; the other device's progress untouched | VS-04 |
| R-53 | Stale save: an old, slow or disconnected session tries to write after a newer one saved | Not run. Expected: old write refused; progress never goes backwards | VS-04 |
| R-54a | Streaming, camera: tower walls not yet streamed in; the camera never passes through where a wall will appear | Not run (needs streaming, M8) | VS-02a |
| R-54b | Streaming, staircase: stair treads and guards are always present under a player, on the reference phone and, when available, a minimum-class phone (otherwise reported as not verified) | Not run (needs streaming, M8) | VS-02a, VS-02 |
| R-54c | Streaming, cinematic: every shot's scenery is present before it plays, or its timeout and fallback run cleanly | Not run (needs streaming, M8) | VS-04 |
| R-54d | Streaming, missing instance: world objects streaming out and back in never stall a script, error or leave stale UI. Each milestone tests the objects that exist then: VS-03 other players' avatars, plots and any prompts; from VS-04 other players' Grandpas and the arrow target; from VS-08 shelves; later systems when implemented | Not run (needs streaming, M8) | VS-03, extended from VS-04 and VS-08 |
| R-55 | Genuine eight-client session: eight real clients, supported devices mixed (consoles once enabled), in one DEV server; networking, replication and concurrent requests | Not run (needs test access, M7, decided before VS-03) | Around VS-06, VS-12 |
| R-56 | Simulated-owner workload: one real phone in a real DEV server with seven simulated owners; client frame time and memory, server heartbeat and memory. A workload result only, never a networking, replication, persistence or concurrency result | Not run (needs the simulated-owner tool: M6 approves the direction; its own brief builds it) | After the tool's own brief |
| R-57 | TV and controller only: every screen of the milestone completed with a controller alone, no cursor; focus always visible and never stranded; text readable at TV distance; interactive content inside TV-safe margins. Studio controller emulator and a TV-size window until console hardware is available, reported as simulation | Not run. Added 2026-12-15 (M5) | UI-01 (simulated), then every new screen; console hardware before release (M10) |

## Notes for the next milestone

- **UI-01 rebuilds the title and loading screens**, so it reruns R-10 to R-20 and R-30, and adds
  rows for the shared components (focus, safe area, transitions). After MOB-01 it also runs R-41
  (reference phone), R-44, R-45, R-46 and R-57 (simulated) for the first time, and reruns R-15 by touch on the real
  phone, not only in the Device Simulator.
- **VS-04 replaces the in-memory store**, so it reruns R-10 to R-17 against real DEV data stores and
  closes R-42. After MOB-01 it also runs R-50 to R-53 (cross-device persistence).
