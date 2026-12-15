# VS-01 Loading and title: implementation report

Prepared by Claude (lead programmer) on 2026-12-14 for GPT's independent review and Stone's approval.
Branch `vs01-title`, head `83e54b9`. Nothing has been merged to `main`. UI-01 has not been started.

```
Milestone and checkpoint before changes:
  VS-01. Checkpoint: Git tag vs01-start (main 8e288c5) plus the place file
  backups/VS01-start.rbxl (Studio: File > Download a Copy).

What changed, where, and who owns the next edit:
  Code (Claude owns it):
  - src/first/LoadingCover.client.luau draws the loading screen on the very first frame.
  - src/client/Opening/ holds TitleController (screens and input) and OpeningSignals
    (five hooks for design).
  - src/server/Opening/OpeningService.server.luau is the server-side state machine
    host; it creates the character only at handoff.
  - src/server/Data/SaveGateway.luau is an in-memory store; real data stores stay off
    until VS-04.
  - src/shared/Opening/OpeningStates.luau holds the pure rules; Config/Environment.luau
    holds the DEV-only guard and scenarios; Net/Remotes.luau holds the remotes.
  - tests/ holds 51 Lune unit tests.
  Next edit: design (GPT) reviews; Stone approves. UI-01 then restyles these screens
  using the shared components.

How the director can reproduce it from a clean start:
  1. In a terminal in the repo: `rojo serve`. In Studio: Plugins > Rojo > Connect.
  2. Explorer > ServerStorage > DevSettings > Properties > Attributes > Scenario.
     Set it to fresh, returning, failedLoad or slowLoad.
  3. Press Play (F5).

What design can adjust without touching business logic:
  - The TEXT and colour tables at the top of TitleController and LoadingCover.
  - The OpeningSignals hooks (LoadingStarted, LoadFailed, TitleShown, TitleChoiceMade,
    HandoffReached), for sound or animation.
  - The scenario timings in Config/Environment.luau.
```

## Evidence: what was tested, and what happened

All tests ran in Studio on 2026-12-14, in the DEV experience (place 93606170392212), with Rojo
synced to the branch's code.

### Verified (passed)

| # | Brief §7 item | Input used | Observed | Expected |
|---|---|---|---|---|
| 1 | Unit tests | `lune run tests/run.luau` | 51 passed, 0 failed. Disabling one rule (newGameNotAllowed) made exactly one test fail. | All pass; tests catch a broken rule |
| 2a | fresh | Mouse click on New Game | Title showed New Game only. No character and no movement before the click. The button went to "…" and inactive at +0.72 s, handoff at +0.78 s, character spawned at +1.42 s. Console: "created profile … write #1", "accepted -> handoff (v3)". | New Game, then handoff with one write |
| 2b | returning | Keyboard Return | Continue only. A forged New Game request was rejected (newGameNotAllowed). Handoff reached; no write. | Continue only, no write |
| 2c | failedLoad | Mouse on Retry; gamepad B | Showed "We couldn't load your shop. Please try again." with Retry only. A forged New Game was rejected (notOnTitle). B did nothing. Retry failed again while the scenario stayed failedLoad. After the scenario was switched to fresh, Retry led to the title (v6). WriteCount stayed 0. | Retry only, no writes, Retry recovers |
| 2d | slowLoad | Gamepad A (emulated) | "Getting your shop ready…" with a moving bar and no percentage, no character for 8 s, then the title appeared. | Loading screen with no percentage |
| 3 | Spam | 20 different request ids plus 20 copies of one id, all fired in one frame after the title | 40 replies: 1 accepted, 39 rejected (20 rejected as "notOnTitle"; 19 copies of a repeated id were answered from the cache and logged "repeated requestId, ignored"). WriteCount 1, one character. | Exactly one transition and one write |
| 4 | Failed load writes | See 2c | WriteCount 0 throughout. | 0 |
| 5 | Input | Mouse, keyboard Return, Studio Controller Emulator A, Device Simulator iPhone 17 Pro tap | All four reached handoff. The tap registered as UserInputType.Touch; A as Gamepad1. With a gamepad, the button shows a focus ring. | All four reach handoff |
| 6 | Two players | Studio local server, 2 players | Player2 chose New Game first: Player2 got a profile (write #1) and a character, while Player1 stayed on its own title (v2, New Game, no character). Then Player1 chose: write #2, Player1's handoff. | Independent openings |
| 7b | No movement behind the title | All scenarios | No character exists before handoff (CharacterAutoLoads off; server checked it each time). | Cannot move |
| 7c | Pending state | Mouse click | The button showed "…" and could not be pressed while waiting for the server. | Visible pending state |
| 7d | No percentage | slowLoad | Indeterminate bar only. | No percentage |

Studio Script Analysis: 0 errors, 0 warnings. selene: 0 errors, 0 warnings. stylua: clean.

### Partly verified

- **7a, no world flash on join.** The loading cover is built by a ReplicatedFirst script before the
  default loading screen is removed, and every screenshot taken during loading shows only the cover.
  I could not capture the literal first rendered frame: MCP screenshots start about 1 s after Play.
  A slow-motion screen recording on a real device would close this gap.

### Not run

- Real phones, tablets and physical controllers (the brief says to report these as not run).
- Real data stores and persistence across sessions (out of scope until VS-04). A Studio preview
  proves nothing about persistence.
- Behaviour under real network latency (no network simulation was used).

### Failed, then fixed during this testing

1. **A mouse nudge during a gamepad press removed the focus**, so the A press did nothing. Fix: focus
   is only ever *added* when a gamepad is the preferred input, never taken away by a mouse move.
2. **The engine refused the first focus attempts right after joining**, and the refused call froze
   the thread that made it, so the retry silently stopped. Fix: each try is deferred into its own
   thread and repeated every 0.2 s for up to 5 s. It now lands within about 0.4 s. The engine
   prints "Setting GuiService.SelectedObject to invalid GuiObject" twice in that window. The
   behaviour works, but the cause of the early rejections is not diagnosed, so the warning is
   **not proven harmless** (corrected after the lead designer's review). Recorded as technical debt
   for UI-01.

Both fixes were re-tested in the scenarios above after the change (commit `83e54b9`).

## Deviations from the brief (for the reviewer)

- **The Input Action System (InputContext, InputAction, InputBinding) replaces
  ContextActionService.** Roblox's current best-practice list names it as the replacement. Confirm
  binds to Return, KeypadEnter and ButtonA; Back (ButtonB) is bound and does nothing, so B cannot
  leave a screen. The player-visible behaviour is unchanged.
- **PlayerModule `GetControls()` is not used** (also listed as being phased out). Movement is
  blocked because no character exists before handoff.
- **The gamepad focus ring shows only when a gamepad is in use.** Mouse, keyboard and touch players
  see no ring, which is standard Roblox behaviour.

## Known limitations

- The profile is created after the state moves to handoff, in the same server step. With the
  in-memory store this cannot fail. VS-04 must write first and confirm second, with a retry path.
- Server logs are not rate-limited. A player spamming requests makes one log line each. That is
  fine for DEV; it should be throttled before any public test.
- Esc opens Roblox's own menu. That is by design and cannot be overridden.
- On a phone, the temporary line "New Game — test handoff reached." sits under the Roblox top-bar
  buttons. It is a test-only line that VS-02 replaces; the title and loading screens themselves are
  clear of the top bar.
- The Workspace decal `rbxassetid://203785492` logs "Asset type does not match". It was already in
  the place and is not part of this milestone.

## Scale note

Per player: one session table (under 1 KB) and at most 64 remembered request ids. *(Correction
added 2026-12-14 in ENG-01: superseded by the VS01-01 fix below. A session now remembers up to 256
request ids, `MAX_REQUESTS_PER_SESSION`, worst case well under 100 KB per player during the
opening.)* Network: one
request and one reply per action, a few hundred bytes. Save requests: one profile write per new
player, none for returning players. Client: one ScreenGui with about 12 objects and a single tween
loop while loading, so the cost on mobile frame time is negligible. Approach: a server-authoritative
state machine with request ids. Rejected alternatives: a client-side state machine (it can be
forged; GPT's brief §3) and ContextActionService (being phased out). Sources: the Roblox best
practices list (Input Action System, PreferredInput) and the Roblox Creator docs for InputContext
and GuiService.SelectedObject.

## Rollback

- Code: `git switch main`. The branch `vs01-title` is untouched until merge, and `vs01-start` marks
  the starting point.
- World: `backups/VS01-start.rbxl`. The only world change is the `ServerStorage.DevSettings`
  object, which Rojo manages.
- Studio was restored after testing: Scenario fresh, default viewport, test mode Test, player count
  0. The Controller Emulator panel is still docked on the right and can be closed.

## Lead designer review (2026-12-14, relayed by Stone)

Reviewed the report against the approved brief and `GAME_DESIGN.md`. No blocking design defects.
Recommends acceptance, subject to Stone's approval. All acceptance criteria pass except first-frame
world visibility (partially verified); real devices not tested and real saving deferred to VS-04,
as planned. GPT reviewed this report only: no independent source-code check or playtest, because
its Codex workspace does not contain the repository.

Proposed split of testing work (not yet a decision): Claude owns implementation correctness,
automated tests and basic functional checks; GPT owns independent review, targeted regression
checks, enjoyment and presentation; Stone owns final creative acceptance. Neither AI repeats the
other's full test pass. Only one AI can drive Studio at a time, so GPT's checks are written as
playtest scripts that Claude or Stone runs.

### Carry forward

| Item | Milestone |
| --- | --- |
| Controller focus warnings: diagnose why the engine rejects the first `SelectedObject` attempts; replace the retry loop with focus handling in the shared navigation system | UI-01 |
| Mobile safe-area handling (Roblox top-bar buttons) | UI-01 |
| Visual reference images: get the originals from Stone (they are in private ChatGPT links) before visual sign-off | UI-01 |
| First-frame world visibility: finish verifying | UI-01 or VS-02 |
| Physical device testing (phone, tablet, controller) | Before VS-12 *(correction added 2026-12-15 in MOB-01: superseded by the mobile-first decision; the reference phone is tested from UI-01 on, see `REGRESSION_TESTS.md` R-41)* |
| A player never enters gameplay without a successfully initialized and saved profile: write first, confirm second, with a retry path | VS-04 |
| Throttle server logs before any public test | Before any public test |
| Design answers needed: "plot readiness", players per server, what visitors see | Before the VS-02 / VS-03 briefs |
| ~~Codex workspace: point it at the repository folder~~ Resolved 2026-12-14: GPT reads the repository directly by path | Done |
| VS01-02: a successful load without an explicit `hasSave` counts as a new player. Require `hasSave == false` for New Game; treat an incomplete result as a failed load | VS-04 (before real saving) |
| VS01-03: the loading bar's infinite tween is hidden, not stopped. Pause on load end, resume on Retry, dispose at handoff | UI-01 |
| VS01-04: `LoadingStarted` fires only from a loading-phase reply, so a fast load can skip it. Define and guarantee the initial loading event before sound or animation depends on it | UI-01 |
| VS01-06: if profile creation fails, handoff still happens (same item as the VS-04 row above) | VS-04, blocking |
| ~~Check: Enter pressed while typing in Roblox chat on the title must not select~~ Passed (Stone, by hand, 2026-12-14) | Done |

## Lead designer code review (2026-12-14) and fixes

GPT reviewed the code on `vs01-title` at `1e79883`. One blocking finding, five non-blocking ones
(tracked in the carry-forward table above; VS01-05 is the focus debt already listed).

### VS01-01 (blocking): duplicate protection expired. Fixed.

**Problem.** Each session remembered only the last 64 request ids. Once an id was forgotten,
sending it again was treated as new. GPT reproduced it: a rejected New Game resent after 64 other
requests was accepted and created a profile, and the first Retry resent after 65 failed attempts
started another load. This broke brief §3 ("a repeated id returns the same answer and changes
nothing").

**Fix** (`src/shared/Opening/OpeningStates.luau`). No answered id is ever forgotten during the
session. To keep memory bounded, one session answers at most 256 distinct ids
(`MAX_REQUESTS_PER_SESSION`). After that every new id is rejected with the new reason
`tooManyRequests` and changes nothing. The cap never resets, so resending such an id gets the same
rejection. The §3 guarantee now holds for the whole session. Worst case is 256 small replies per
player (well under 100 KB), only during the opening.

**Player-visible trade-off.** A client that sends more than 256 distinct requests in one opening
can't act again until it rejoins. An honest player can't get there: the game sends one request per
deliberate press and waits for the answer, and every Retry also waits for a load. Only a modified
client would reach the cap. **Stone approved the cap on 2026-12-14** (see `DECISIONS.md`). The
alternative was to switch request ids to a sequence number and
reject old ones as stale. That would have changed the message format in the brief, and forgotten
ids would get a different answer, so it was not chosen.

**Evidence.**

| Test | Before the fix | After the fix |
| --- | --- | --- |
| Rejected New Game resent after 200 other requests | Fails (accepted, profile created) | Same rejection, no change |
| First Retry resent after 100 failed attempts | Fails (starts a load) | Same reply, no load |
| No id forgotten up to the cap | Fails | Passes |
| Past the cap: new id rejected `tooManyRequests` three times, no change; old ids still answered from memory | Fails | Passes |
| Whole suite (`lune run tests/run`) | 50 passed, 4 failed | **54 passed, 0 failed** |

selene, stylua and `rojo build` are clean. Rojo synced the fix into Studio before the checks below.

**Re-check (2026-12-14).** GPT independently reviewed `baa1a2c` and `69f71c9`. All 54 unit tests
pass, and both original reproductions pass against the fix. **VS01-01 closed; no blocking code
findings remain.** The non-blocking carry-forward items stand.

### Studio checks requested by the lead designer

Run 2026-12-14 in the DEV place with the Studio Controls Emulator (generic gamepad). The A button
was held with a mouse press on the emulator.

| Check | Input used | Observed | Result |
| --- | --- | --- | --- |
| Hold A through a failed Retry and the return to the error screen | Scenario failedLoad; A held 4 s | One `retryLoad accepted`, load failed again (v4), no second retry | Pass |
| Retry with A, release after a successful title appears | Scenario switched to fresh on the server; A held 4 s | Retry accepted, title shown (v6) with New Game focused; release did nothing (no handoff, no character). A separate press then started New Game (write #1, v7) | Pass |
| Enter while typing in Roblox chat on the title | Tried `/`, text, Return through Studio MCP | MCP keys never reached the game, so Stone ran it by hand: the chat message sent and the title stayed | Pass (Stone, manual) |
| First rendered frames before the cover | — | **Not run.** MCP recording can only start after Play begins, as before | Still partially verified |

Studio was left in Edit mode with Scenario `fresh`, as it was before the checks.

**Manual chat check for Stone (about 1 minute):** set Scenario to `fresh`, press Play, wait for
New Game, press `/`, type anything, press Enter. Expected: the message sends and the title stays.
New Game must not start.

## Acceptance

**Accepted by Stone on 2026-12-14** after the lead designer's code review and re-check (VS01-01
closed, no blocking findings) and Stone's manual chat check (passed). Tagged `vs01-accepted`.
Accepted with the documented limitations: first-frame visibility partly verified, no real-device
testing, real saving deferred to VS-04, and the carry-forward items above.

Merged into `main` by Claude on Stone's explicit delegation. Next: UI-01 planning (interface foundation).
