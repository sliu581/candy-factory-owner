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
| Device | Stone on a real phone, tablet or controller | Real touch, real frame time, real controllers |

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
| R-01 | Unit tests | `lune run tests/run` | All pass (54 at ENG-01) | VS-01 brief §7.1 | ENG-01, 2026-12-14: 54 passed, 0 failed |
| R-02 | Format | `stylua --check src tests` | No changes needed | VS-00 | ENG-01, 2026-12-14: clean |
| R-03 | Lint | `selene src tests` | 0 errors, 0 warnings | VS-00 | ENG-01, 2026-12-14: clean |
| R-04 | Project builds | `rojo build -o <file outside the repo>` | Builds | VS-00 | ENG-01, 2026-12-14: builds |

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
| R-41 | Real phone, tablet and physical controller | Not run | Before VS-12 |
| R-42 | Saves persist across sessions (real DEV data stores) | Not run; real saving starts in VS-04 | VS-04 |
| R-43 | Behaviour under real network latency | Not run | Before any public test |

## Notes for the next milestone

- **UI-01 rebuilds the title and loading screens**, so it reruns R-10 to R-20 and R-30, and adds
  rows for the shared components (focus, safe area, transitions).
- **VS-04 replaces the in-memory store**, so it reruns R-10 to R-17 against real DEV data stores and
  closes R-42.
