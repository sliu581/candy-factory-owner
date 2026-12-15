# Development log

Newest first. One entry per working session or milestone step: what changed, evidence, what's next.

## 2026-12-15 · UI-01 brief approved

- Stone approved the UI-01 brief (revision 4, `026edba`) and all seven §15.1 decisions as GPT
  recommended; recorded as two `DECISIONS.md` rows. D11: UI-01b before VS-04.
- `ui01-brief` merged into `main` locally by Claude (not pushed). Next: announce the implementation
  checkpoint (tag `ui01-start`, place snapshot) and wait for Stone's yes.

## 2026-12-15 · UI-01 brief revision 4, design approval (documentation only)

- GPT's final targeted review of `f5fb975`: design approval granted; publishing blocker resolved.
  GPT recommends all seven §15.1 decisions to Stone.
- Two non-blocking housekeeping corrections made in §6.6.1 (no further GPT review needed): recovery
  when local review flags were set but nothing was published, with clean defaults restored after
  every session; independent verification of a restored baseline that predates `BuildLabel`.
- No code, Studio, uploads, publishing or settings. Next: Stone's §15.1 decisions and approval.

## 2026-12-15 · UI-01 brief revision 3 after GPT's re-check (documentation only)

- GPT re-checked `09a6e71`: compact layout, reduced motion, lifecycle, memory and reference D
  pass. One blocking correction: a Studio save does not reach the phone; Roblox separates saved
  and published versions.
- Brief §6.6.1 rewritten: two publishes to the existing private DEV experience (File > Publish
  only, never Publish As), each with Stone's separate yes; GameId/PlaceId and window checks before
  each; a `BuildLabel` shown on the phone; baseline published version recorded; restored state
  verified; recovery for interruption (off publish first, or Version History restore, which needs
  a publish too). New R-82. `ARCHITECTURE.md` performance-schedule sentence corrected likewise.
- Sources: Roblox Creator Hub pages on version history, collaboration and updating games (read
  2026-12-15).
- No code, Studio, uploads, publishing or settings. Next: GPT's final targeted check.

## 2026-12-15 · UI-01 brief revision 2 after GPT's review (documentation only)

- GPT reviewed `124dacf`: conditional design approval, three blocking corrections and two
  non-blocking improvements, all made in the brief (revision note in its header):
  1. Hardware verification: a device review path (DEV experience only, owner only, flag off by
     default, each session announced; corrected in revision 3 to publishes, not saves);
     the gallery guard is a pure `Environment` function with Lune tests (R-80).
  2. Safe areas measured, not assumed; a compact layout tier keeps every target and text minimum
     (spacing, then logo size to a floor, then panel body scrolling); R-81.
  3. Reduced motion: static loading fill, static dots, stationary press feedback; player-facing
     support reported only if the engine setting is readable, otherwise simulation only (R-74).
  Non-blocking: R-77 adds same-session lifecycle cycles; texture-memory estimate separated from
  the measured total client memory.
- GPT's recommendations noted against each §15.1 decision; Stone keeps final approval.
- Reference D located in GPT's Library (1,944,717 bytes). Stone showed a chat copy; its six states
  are described in brief §3.1 (pressed is a deeper face shade; disabled changes the trim too).
  The chat copy is not committed; the original is still required.
- No code, Studio, uploads or settings. Next: GPT re-checks the corrections; Stone's decisions.

## 2026-12-15 · UI-01 implementation brief drafted (documentation only)

- Branch `ui01-brief`, tag `ui01-brief-start` (`906e5e7`). New `docs/briefs/UI-01-interface-foundation.md`:
  Stage 09 handoff consolidated with the lead designer's specification and MOB-01; technical section
  (reuse, modules, dependencies, regression risk, server and client, scale note, verification),
  proposed rows R-60 to R-79, gates (font, assets), open decisions.
- Stages 01 to 08 creative acceptance recorded (`DECISIONS.md`, Approved, not merged).
- Stone supplied reference originals: A, B, C and E copied to `docs/design/ui01/`; D (New Game
  state sheet) missing. C1 edge check: body alpha 252 to 253, about 126,000 faint speckle pixels;
  cleanup proposed, awaiting Stone; no pixel changed.
- Roblox docs researched (cited in the brief); not documented and to be verified in implementation:
  UI image size limit, `Activated` cancel on drag-off, `SelectedObject` refusal cause,
  `LandscapeSensor` rotations, TV-safe margins.
- No code, Studio, uploads or settings. Next: GPT's independent review of the brief.

## 2026-12-15 · MOB-01 accepted and merged

- GPT re-reviewed `23bb0fd`: findings 1 to 3 closed; GPT recommended acceptance. Stone approved
  GPT's recommendations for M2, M4, M6, M7, M8 and M10; recorded as `DECISIONS.md` rows that keep
  separate authorization for Studio actions, settings, test access and purchases (`a12ae8a`).
- R-48 clarified (Stone): a visitor may walk alongside another player's Grandpa but never control,
  wake or redirect him or advance his owner's tutorial.
- `mob01-mobile-first` merged into `main` by Claude on Stone's explicit approval; tag
  `mob01-accepted`. `GAME_DESIGN.md` v0.4 accepted with it.
- Checks (R-01 to R-04): `lune run tests/run` 54 passed; StyLua clean; Selene 0.33.0 (std
  roblox) 0 errors, 0 warnings; `rojo build` builds. No code changed; registry unchanged.
- No Studio action, setting, upload, publishing or purchase.
- Next: Claude's consolidated UI-01 implementation brief from GPT's Stage 09 handoff, for GPT's
  review and Stone's approval. No implementation until then.

## 2026-12-15 · MOB-01 reconciled with the UI-01 Stage 09 handoff (documentation only)

- Stone's answers relayed in the lead designer's Stage 09 handoff: M3 yes (landscape only on
  phones and tablets, both rotations, two hands, title action within the left thumb's reach); M5
  in scope (Xbox and PlayStation at release, TV readability, controller-only, mixed-platform play
  where permitted; enabling consoles not authorized now); device mix widened to every supported
  device. Three `DECISIONS.md` rows on the branch (Approved, not merged).
- Replaced the console-deferral recommendation everywhere; new open item M10 (when and on which
  hardware console and TV verification starts); console budget column left unset; new row R-57
  (TV and controller only, simulated from UI-01); R-41, R-45, R-55 widened; schedule rows added.
- UI-01 Stage 01 to 08 creative acceptance is kept out of this diff, as the handoff asks; it is
  recorded with the UI-01 brief. Stage 08 "in progress" wording removed.
- No code, Studio, experience settings, uploads or publishing. Registry unchanged (no code).
- Next: the lead designer's independent review of `mob01-start..mob01-mobile-first`; Stone's
  answers to M2, M4, M6 to M8, M10; merge; then the UI-01 implementation brief.

## 2026-12-15 · MOB-01 mobile first and cross-platform drafted (documentation only)

- Stone's mobile-first decision (seven requirements, endorsed by GPT). Claude's assessment found 12
  conflicts or gaps (phone testing only before VS-12, "tablet touch", no platform section, no
  mobile budget, streaming undecided, touch not a checklist item). GPT approved a documentation-only
  brief with ten conditions; Stone authorized the branch.
- Branch `mob01-mobile-first` from tag `mob01-start` (`bea7263`). New brief
  `docs/briefs/MOB-01-mobile-first.md`. Changed: `DECISIONS.md` (four rows), `GAME_DESIGN.md`
  (v0.4 draft for GPT), `ARCHITECTURE.md` (platforms, provisional budget, revised performance
  schedule, proposed streaming and test layers), `ROADMAP.md`, `REGRESSION_TESTS.md` (R-41 and
  R-43 rescheduled; R-44 to R-56 added, all not run), `CLAUDE.md` (brief and review checklists,
  report evidence line), VS-02a draft, `HANDOFF.md`, one dated correction in the VS-01 report.
- Reference phone: Stone's iPhone 15 Pro. Low-end verification pending, no purchase commitment.
- No code, Studio, experience settings, uploads, purchases or test access changes. Registry
  unchanged (no code).
- Next: GPT's independent review of the diff; Stone's answers to M2 to M8; merge; then the UI-01
  implementation brief.

## 2026-12-15 · ENG-01 accepted and merged

- Stone approved on GPT's recommendation (all findings closed). `eng01-workflow` merged into `main`
  by Claude on Stone's explicit approval; tag `eng01-accepted`.
- From now on: session-start repository checks, status words, the brief and review checklists, rule
  12 (keep the module registry true) and the regression list apply to every brief.
- Next: GPT's UI-01 brief. UI-01 stays the active milestone.

## 2026-12-14 · ENG-01 workflow reinforcement drafted (documentation only)

- Branch `eng01-workflow` from tag `eng01-start` (`4a0e096`). No code, Studio or experience changes.
- New: `docs/MODULE_REGISTRY.md` (8 scripts and modules, 2 remotes, data and owners, checked
  against the code) and `docs/REGRESSION_TESTS.md` (rows R-01 to R-43 from VS-01's tests, the
  lead designer's checks and the open items).
- `CLAUDE.md`: repository checks and status words at session start; registry and regression file
  in the reading list; docs-only checkpoint exception; rule 12 (keep the registry true); brief
  checklist (absorbs the scale note); review checklist; report template lines. `AGENTS.md` points
  Codex to the same rules.
- `ARCHITECTURE.md`: performance schedule, VS-02a onward, no invented targets.
- Drift fixed: `README.md` lacked `src/first`; the VS-01 report's scale note still said 64 request
  ids (now a dated correction); the roadmap still placed the VS-02a brief on its old branch.
- Checks: `lune run tests/run` 54 passed; StyLua, Selene and `rojo build` clean (code unchanged).
- GPT's independent reviews of ENG-01 and the merged `opening-docs`: direction accepted, rule 12
  kept. Fixed on the same branch: ENG01-01 (blocking; R-11 now sends the forged New Game while the
  returning player is still on the title), ENG01-02 (R-14 and R-16 name scenario `fresh`),
  ENG01-03 (`HANDOFF.md` section 1 rewritten as one current table using the status words; earlier
  versions moved to a new section 8), OPENING-01 (a completed or skipped cinematic never replays
  automatically; interrupted-cinematic recovery stays open under D3; no new decision), OPENING-02
  (VS-02a §11 item 5 marks eight players and Grandpa visibility as answered). VS-02a stays an
  unapproved draft.
- GPT's re-check: ENG01-01 to 03 and OPENING-02 closed; R-11's original pass stands. OPENING-01
  still had four absolute "Continue never plays the cinematic" or "except the unfinished cinematic"
  statements (`GAME_DESIGN.md` Title row; assessment C7, Rejoin bullet, VS-04c row). Each now says
  a completed or skipped cinematic never replays and interrupted replay is open under D3.
- GPT verified `5a5a750`; one last wording fix in the VS-04c row (it no longer rules out optional
  manual replay from a menu, which stays open under D3). All findings closed; GPT recommends merge.
- Next: Stone's approval to merge `eng01-workflow`.

## 2026-12-14 · `opening-docs` merged into `main`

- Merged by Claude on Stone's delegation (merge commit on `main`; clean, `main` was an ancestor).
  This brings `tower-docs`, `vs02a-brief` and `opening-docs` onto `main`. Documentation only.
- Proposals and the VS-02a brief are still not approved. GPT's reviews of them are still pending.
- Next: ENG-01. Claude's proposed approach went to GPT for review. Stone answered its open
  questions: tag-only checkpoints for docs-only briefs, the performance schedule in
  `ARCHITECTURE.md`, and standing review items for GPT.

## 2026-12-14 · Opening cinematic and Grandpa NPC system: docs reconciled (nothing built)

- Design update from Stone and GPT: New Game cinematic, sleeping Grandpa on a park bench, manual
  wake and reveal, Grandpa walks to the property by NPC navigation with the player in full control,
  one live Grandpa per player with cosmetics and a name tag, premium store direction (not built in
  the trial), eight players per server.
- Branch `opening-docs` (stacked on `vs02a-brief`, keeps all 11 tower decisions): five decision
  rows; `GAME_DESIGN.md` v0.3 (§1 marked historical, §3 new opening sequence and Grandpa section,
  Continue-only title for existing saves, §7 cosmetics, §8 UI-01 row added and VS-02/03/04 rows,
  §9 eight-player tests, §10 answered question and spoiler caution); `ROADMAP.md`;
  `ARCHITECTURE.md` (approved capacity, proposed Grandpa section); `HANDOFF.md` (§6 marked
  historical, §7 question answered); new `docs/proposals/OPENING-GRANDPA-assessment.md`.
- Main findings: the name tag also spoils the reveal outside the cinematic; streaming without a
  character during the cinematic needs a test; one camera controller must own title, cinematic,
  follow and dialogue views; VS-04 proposed as five briefs (VS-04a to VS-04e).
- The VS-02a brief is unchanged; GPT's pending review of `tower-docs` and `vs02a-brief` is not
  answered or replaced.
- No implementation, Studio changes, uploads or merges. Read-only Studio MCP calls only (studio
  list, best-practice list, Roblox documentation for pathfinding and streaming).
- Next: Stone's decisions D1 to D15, GPT's reviews and cinematic brief, the UI-01 brief.

## 2026-12-14 · Tower decisions applied to the docs; VS-02a brief drafted (nothing built)

- GPT delivered its tower review and floor plan (36-stud, 12-sided tower, two floors, straight
  stair). Stone approved 11 tower decisions; his list supersedes the review's "pending" wording.
- Branch `tower-docs`: decisions recorded, `GAME_DESIGN.md` v0.2 (only tower-affected passages
  changed, all other requirements kept), `ROADMAP.md` gains VS-02a, `ARCHITECTURE.md` gains a
  "proposed, not approved" tower section, the proposal is marked applied, GPT's review, plan and
  Style B concept are copied into `docs/design/`.
- Branch `vs02a-brief` (on top of `tower-docs`): the camera prototype brief for review.
- Claude's engineering review of the plan: geometry checks out on paper (shell, floor area, stair
  slope, headroom, landings fit inside the walls). Concerns: 3.5-stud guards can be jumped by a
  default avatar; the brief adds a tuned-default camera as a third candidate. Both are tests in
  the brief, not design changes.
- No implementation, Studio changes, uploads or merges. Read-only Studio MCP calls only (studio
  list, best-practice and documentation lookups).

## 2026-12-14 · UI-01 planning and the starter candy tower (nothing built)

- GPT's UI-01 mockups reviewed for buildability: fonts exist as engine fonts, controls can be built
  from live shapes, the focus ring needs a ring-sized hit area, the logo is better as an image, one
  scaled canvas keeps outlines consistent. The scenery image size limit could not be verified from
  the docs; one announced test upload is needed before final art. Stone chose art direction Style B.
- Stone introduced the free, identical two-storey candy tower. Claude assessed it against
  `GAME_DESIGN.md`, `ROADMAP.md`, `DECISIONS.md` and `ARCHITECTURE.md` and wrote
  `docs/proposals/STARTER-TOWER-revision.md` on branch `tower-proposal` (`ffe33f0`). Proposal only.
- Stone approved a camera prototype (VS-02a) as the first step before VS-02 coding, using Claude's
  own camera system (Option C). Rent and upkeep confirmed. VS-02 scope grows to the tower and the
  surrounding world in Style B themes.
- No implementation, uploads or Studio changes. `main` carries only this log and `HANDOFF.md`
  changes.
- Next: GPT's floor plan and review, Stone's answers, then apply the approved changes and write the
  camera prototype brief. See `HANDOFF.md` section 1.

## 2026-12-14 · VS-01 accepted

- Loading and title built on `vs01-title` with unit tests (Lune) and Studio playtests through Studio
  MCP. Full results: `docs/reports/VS-01-implementation-report.md`.
- Lead designer reviewed the report (not the code: Codex's workspace lacks the repository) and
  recommends acceptance. Review and carry-forward items are recorded in the report.
- Correction: the controller-focus warning was called harmless without proof; now recorded as
  technical debt for UI-01.
- `HANDOFF.md` section 1 brought up to date (it still said no VS-01 code existed).
- Codex access resolved: GPT reads the repository directly by path (its workspace `AGENTS.md`
  points there). Checked afterwards: `git status` clean, no files added or changed.
- GPT code review: one blocking finding (VS01-01, duplicate protection expired after 64 requests).
  Fixed with whole-session memory plus a 256-request cap; 4 regression tests added (54 pass; the
  new ones fail on the old code). GPT's Studio checks: two pass, the chat-Enter check needs Stone
  by hand, first-frame still partial. Details in the report.
- Stone approved the 256-request cap. GPT re-checked the fix independently: VS01-01 closed, no
  blocking findings left.
- Stone's manual chat check passed (Enter in chat did not select on the title).
- **VS-01 accepted by Stone**, tag `vs01-accepted`. Merged to `main` by Claude on Stone's delegation. Next: UI-01 planning.

## 2026-12-14 · VS-00 complete, awaiting approval

- Codex check: Codex read AGENTS.md and CLAUDE.md on Stone's PC and restated the key rules correctly.
  Its sandbox cannot reach GitHub, so Codex works read-only and Claude commits its briefs (see
  DECISIONS.md).
- Setup branch merged to `main`. Rule 11 added (announce anything visible in Studio or on the Roblox
  account first) after the backup-restore test added a local file to Studio's Recent list without
  warning; Studio logs confirmed only one experience was created.
- Open item for VS-01: connect Studio MCP to Claude Code on Stone's PC.

## 2026-12-14 · VS-00 dry run passed

- DEV experience "Candy Factory Owner [DEV]" created (experience 10787551656, place 93606170392212),
  private, Studio API access OFF. Local snapshot `backups/VS00-start.rbxl` saved and reopened
  successfully. Team Create is on (Studio default).
- Tools on Stone's PC: Git 2.56, Rokit 1.2.0, Rojo 7.7.1, StyLua 2.7.0, Selene 0.33.0; format, lint
  and build all clean.
- Dry run (Rojo connected to Studio, playtests read from the Output window):
  - `main` at tag `vs00-start`: server and client printed `dry-run-v1`.
  - Branch `vs00-setup`, marker changed (commit a98d32d): both printed `dry-run-v2`.
  - Rollback with `git switch main`: both printed `dry-run-v1` again.
- Not yet done: Studio MCP is not connected to any AI (Studio was driven directly instead; MCP needs
  a Claude Code restart to load). Codex participation not yet verified.
- Next: Stone merges `vs00-setup`, Codex check, then approval to start VS-01.

## 2026-12-14 · VS-00 setup started

- Repository skeleton created: rules (`CLAUDE.md`, `AGENTS.md`), docs, Rojo project, lint and format
  config, and a dry-run script (`src/server/DryRun.server.luau`) whose printed build marker proves
  that sync, playtest and rollback work.
- Next: install tools on Stone's PC, connect Studio and Rojo, create the DEV experience, run the dry
  run, verify Codex can follow the workflow. VS-01 waits for Stone's approval of the setup.
