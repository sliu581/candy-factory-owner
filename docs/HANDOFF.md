# Handoff: everything that happened before the first Code-tab session

Written 2026-12-14 (Stone's time 8:40 AM Pacific) at the end of a multi-hour planning and setup
session between Stone (creative director), Claude (lead programmer) and ChatGPT/Codex (lead
designer). It moves the work from a claude.ai project thread to a Claude Code session on Stone's PC.
Read `CLAUDE.md` first; this file gives the story and the current state behind it. Section 1 is
kept current and is the only part that describes the present state; sections 3 to 6 are history
from before VS-01 started, and section 8 keeps earlier versions of section 1.

## 1. Where things stand right now

Last updated 2026-12-15, on branch `ui01-brief` (UI-01 brief in review; until it is merged, `main`
shows the post-MOB-01 version of this section). **A new session runs
the session-start checks in `CLAUDE.md` and confirms this state with Stone before doing anything.**
Status words are the four defined in `CLAUDE.md`. Earlier versions of this section, kept for
history only, are in section 8.

| Item | Status | State |
| --- | --- | --- |
| VS-00 setup and dry run | Implemented | Accepted, tag `vs00-accepted`. |
| VS-01 loading and title | Implemented | Accepted, tag `vs01-accepted`, merged into `main`. Report and carry-forward list: `docs/reports/VS-01-implementation-report.md`. Not reopened by the opening cinematic. |
| UI-01 interface foundation | Proposed (active milestone, brief in review) | **The active game milestone.** Implementation brief `docs/briefs/UI-01-interface-foundation.md` on branch `ui01-brief`. GPT's review of `124dacf`: conditional design approval with three blocking corrections, made in revision 2 (brief header); awaiting GPT's re-check, then Stone. Nothing implemented, uploaded or changed in Studio. Stages 01 to 08 creatively accepted (Approved, not merged). References A, B, C and E in `docs/design/ui01/`; D (New Game state sheet) located in GPT's Library and its states read from a chat copy, but the original file is not yet in the repository. C1 edge check run: slightly translucent body and faint speckling, cleanup awaits Stone (brief §3.1). Inherits the VS-01 carry-forward items listed in `ROADMAP.md`. |
| ENG-01 workflow reinforcement | Implemented (documentation only) | Accepted by Stone 2026-12-15 on GPT's recommendation, tag `eng01-accepted`, merged into `main`. All review findings (ENG01-01 to 03, OPENING-01 and 02) closed. Its rules are now in `CLAUDE.md`, `MODULE_REGISTRY.md`, `REGRESSION_TESTS.md` and the performance schedule in `ARCHITECTURE.md`. A side task: it does not change the milestone order. |
| MOB-01 mobile first and cross-platform | Implemented (documentation only) | Accepted by Stone 2026-12-15 on GPT's recommendation, tag `mob01-accepted`, merged into `main`. Decisions M1 to M10 recorded in `DECISIONS.md` (M7, test access, is decided before VS-03). Landscape only (both rotations); Xbox and PlayStation in scope for release (not enabled); provisional mobile budget; streaming from VS-02a. None authorizes a Studio action, setting change, test access change or purchase. |
| `opening-docs` (tower decisions, VS-02a draft, opening and eight players) | Approved decision rows are on `main` | Merged into `main` 2026-12-14 by Claude on Stone's delegation (`6b1b7d2`; includes the former `tower-docs` and `vs02a-brief` branches). GPT has since reviewed it and accepted the direction; findings OPENING-01 and 02 are fixed on `eng01-workflow`. Proposals in `docs/proposals/` and the "proposed" sections of `ARCHITECTURE.md` stay Proposed. |
| Starter candy tower | Approved (11 tower decisions in `DECISIONS.md`) | Free, identical two-storey Style B tower; dimensions provisional until VS-02a validates them. Plan and concept: `docs/design/`. The branch `tower-proposal` holds the first draft of the proposal only; it is superseded by `docs/proposals/STARTER-TOWER-revision.md` on `main` and can be deleted. |
| VS-02a camera prototype | Proposed (draft brief, not approved) | `docs/briefs/VS-02a-camera-prototype.md`. Runs after UI-01 (tower decision 8). Open decisions in its §11. Needs Stone's approval, a checkpoint tag and Studio snapshot before any work. |
| Opening cinematic and Grandpa NPC system | Approved design rows; implementation Proposed | Decisions in `DECISIONS.md`; reasoning, proposed VS-04 split and open decisions D1 to D15 in `docs/proposals/OPENING-GRANDPA-assessment.md`. Eight players per server is Approved. |
| Waiting on | | GPT: design approval of the UI-01 brief granted (review of `f5fb975`); revision 4 housekeeping needs no further GPT review. Stone: brief §15.1 decisions (D11, reference G, C1 cleanup candidate, font gate, layout numbers, gallery and device review path; GPT's recommendations are noted there) and the original file of reference D (`Vintage New Game Button State Sheet.png`, 1,944,717 bytes) in `docs/design/ui01/` before visual sign-off. GPT: the cinematic brief (choreography, dialogue, timings, animation, cameras). Stone: decisions D1 to D15 (grouped by when needed in the assessment); M7 before VS-03. |
| Devices | | Reference phone: Stone's iPhone 15 Pro. Minimum-class (low-end) device: pending, no purchase commitment. Physical controller: unknown (VS-02a §11 item 4). Xbox and PlayStation hardware: none available (M10). |
| Studio state | | Edit mode. `ServerStorage.DevSettings` Scenario is `fresh`. Studio API access is OFF. |
| Studio MCP | | Connected to Claude Code on Stone's PC; used for playtests, console output and screenshots. |
| Lead designer access | | Codex reads the repository directly at `C:\Users\Admin\Documents\CandyFactoryOwner` (read-only, local refs only). It cannot drive Studio. |
| Next action | | Stone answers the seven §15.1 decisions (GPT recommends all) and approves `docs/briefs/UI-01-interface-foundation.md`; then the brief branch is merged and the implementation checkpoint (§14) is announced. No implementation until then. |

Working rules worth repeating: Claude owns git; Stone merges to `main` (or delegates it explicitly, as
for VS-01); anything that shows up in Studio or on Stone's Roblox account is announced first and
waits for a yes; GPT works read-only and reads the checked-out branch of Stone's repository folder,
so keep `main` checked out unless Stone says otherwise.

## 2. The people and how they work together

- **Stone**: creative director and owner. Plays and approves every milestone, merges, decides. Not a
  programmer: explain in plain language, give exact click paths, never assume terminal knowledge.
  Prefers that Claude does things itself rather than handing over instructions, but every step that
  can show up in Studio or on the Roblox account must be announced first (rule 11).
- **ChatGPT / Codex (lead designer)**: writes the game design and interaction briefs and reviews.
  Runs in the Codex desktop app on Stone's PC. Its sandbox has **no network access**, so it cannot
  clone, pull or push. Decision 2026-12-14: Codex works read-only, returns text, Stone pastes it to
  Claude, Claude commits it. Codex's workspace is `C:\Users\Admin\Documents\ChatGPT\Candy Factory
  Owner Simulator`, not the repository, but it can read the repository directly by path; the
  `AGENTS.md` in its workspace tells it to (confirmed 2026-12-14). It never writes to the repository.
- **Claude (lead programmer)**: rules, data integrity, integrations, diagnostics, performance; also
  sets up tooling and does all git work.

## 3. Timeline of what was decided (all 2026-12-14)

1. Stone shared the master design doc (`docs/GAME_DESIGN.md`, v0.1 by the lead designer). It asked
   Claude for an opening technical proposal and forbids building the full game.
2. Claude reviewed it (gaps, contradictions, misreadable terms). Answers from Stone and design:
   - Shop sales need **both** the open sign and opening hours (hours themselves still open).
   - The vertical-slice tutorial introduces only systems that exist; later steps wait.
   - Clock and economy values are design's job, set before VS-05; they must not block VS-01 to VS-04.
3. Claude wrote the opening technical proposal. Stone approved all five recommendations:
   toolchain (GitHub + Rojo + Studio MCP), separate DEV experience, Continue-only for existing saves,
   placeholder title for VS-01, screens built in code.
4. Stone's conditions added as standing rules: the **interface foundation gate** (UI-01 builds the
   shared UI system right after VS-01 is functionally approved, before any other screen) and
   **exactly one DEV experience, ever** (Stone's account was previously littered with experiences
   created by repeated "publish as new"; this must never happen again).
5. The **engineering standard** was adopted (design fidelity, research before choosing, anticipate
   scale, proof not claims). See `CLAUDE.md`. Stone's wording: Claude must not be lazy or cheat; it
   must find the engineering that makes the design possible, and never silently simplify a mechanic.
6. Docs are the permanent memory: conversations are disposable; each milestone may start a fresh
   chat that reads `CLAUDE.md` and `docs/`.
7. Setup (VS-00) and dry run done (details in `docs/DEV_LOG.md`). Codex read-only decision. Rule 11.

## 4. Environment facts (verified)

- PC: Windows, user folder `C:\Users\Admin`, repository clone at
  `C:\Users\Admin\Documents\CandyFactoryOwner` (not in OneDrive).
- GitHub: `sliu581/candy-factory-owner`, private. Git credentials on the PC work (browser sign-in
  happened once during a push). `gh` CLI and Node are **not** installed and not needed.
- Tools via Rokit (`rokit.toml`): Rojo 7.7.1, StyLua 2.7.0, Selene 0.33.0, all trusted and working.
- Roblox Studio 0.750 is installed with the Rojo plugin. Its menus differ from older guides:
  "Save to File" is **File > Download a Copy**; the command bar is the input strip at the bottom;
  experience IDs are easier to read with `print(game.GameId, game.PlaceId)` than through settings.
- DEV experience: **"Candy Factory Owner [DEV]"**, experience (universe) id **10787551656**, place id
  **93606170392212**, private, created 2026-12-14 08:08. Studio API access to data stores is **OFF**
  (it stays off through VS-01; VS-04 turns it on for this experience only). Team Create is on
  (Studio default; fine with Rojo). Local snapshot `backups/VS00-start.rbxl` exists (gitignored).
- Studio MCP is **connected** to Claude Code (done at the start of VS-01). It is Studio's built-in
  MCP server (Assistant > … > Manage MCP Servers > Enable Studio as MCP server; docs:
  https://create.roblox.com/docs/en-us/studio/mcp). Connecting it needed a Claude Code restart.
- Git tags on GitHub: `vs00-start`, `vs00-accepted` (on commit aaee0da), `vs01-start`.

## 5. Lessons from this session (do not repeat)

- **Rule 11 incident.** Opening the local backup `.rbxl` to test restore added a "VS00-start.rbxl"
  card to Studio's Recent list. Stone thought a new experience had been created. Studio logs proved it
  was only a local file (one `publishAsNewUniverse` event all day, the DEV one). The real mistakes:
  not warning beforehand, and saying "nothing else was created" before checking. Always announce,
  then verify in `%LOCALAPPDATA%\Roblox\logs` before claiming anything about the account.
- "Download a Copy" makes Studio save the current DEV place version to Roblox first (same place, not
  a new one). Announce it.
- Two Claude sessions answering Stone at once (a planning thread plus a Remote Control session)
  produced conflicting instructions and confused Stone. Keep one voice.
- Stone can't find settings from vague menu descriptions. Prefer doing it yourself (with
  announcement) or give exact, verified click paths.

## 6. Start of VS-01 checklist (historical: completed, VS-01 accepted; not an instruction)

1. `git pull` on `main`. Create and push tag `vs00-accepted` at aaee0da if it is missing.
2. Announce, then snapshot: Studio File > Download a Copy → `backups/VS01-start.rbxl`.
3. Tag `vs01-start` on `main`, push it; create branch `vs01-title`.
4. Offer to connect Studio MCP to this Claude Code session (needs a restart; explain to Stone).
5. Build exactly what `docs/briefs/VS-01-loading-and-title.md` says, including all tests in §7 of
   the brief, then send the required report from `CLAUDE.md` and STOP for approval.

## 7. Open design questions parked for later milestones

From the review of `GAME_DESIGN.md` (not blocking VS-01):
- Definition of "run" (assumed: the player's one save) and "plot readiness" (needed by VS-03/VS-04).
- Opening hours on the clock; real-time length of a day; what happens while the owner is offline.
- Units per tray, prices, starting cash: one provisional config table before VS-05.
- Quality scoring and what quality affects; whether "never ruined ingredients" applies outside the
  guided lesson; which protection skipping the tutorial removes.
- Trends: per server or global daily seed (global recommended, avoids server-hopping).
- ~~Plots and players per server; what visitors see of another player's Grandpa.~~ Answered
  2026-12-14: eight players per server; everyone sees every Grandpa and his cosmetics (see
  `DECISIONS.md`). Interaction with someone else's Grandpa is still open (assessment D8).
- Inventory model (hotbar size, carry limits, overflow).
- Bankruptcy maths (25% not approved; avoid stranding a player with no station).
- The visual reference images live in private ChatGPT links and unshared screenshots; ask Stone for
  the originals before UI-01 visual sign-off.

## 8. Earlier states of section 1 (history only; superseded by section 1)

Kept so nothing is lost. Branch statuses, "waiting on" items and questions below were current when
written and are now answered or superseded; do not act on them.

*Previous section 1, as last updated 2026-12-15 after MOB-01 was accepted and merged (only the rows
the UI-01 brief changed):* UI-01 planning only, no brief; waiting on Claude's UI-01 brief; next action:
Claude prepares the consolidated UI-01 brief.

*Previous section 1, as last updated 2026-12-15 on branch `mob01-mobile-first` while MOB-01 was in
review (only the rows its acceptance changed):*

| Item | Status | State |
| --- | --- | --- |
| UI-01 interface foundation | Proposed (active milestone, planning only) | **The active game milestone.** No brief approved; nothing implemented, uploaded or changed in Studio. Art direction Style B is Approved. Creative direction through Stage 07 is creatively accepted (Approved, not merged: `DECISIONS.md` 2026-12-15); engineering verification comes with the implementation brief. Later creative stages are recorded with the UI-01 implementation brief. The implementation brief follows MOB-01's merge and is phone-first. GPT's mockups and UI-01 notes are in GPT's own workspace. Open technical points: focus-ring hit area, scenery image size limit (untested; needs one announced test upload before final art), logo as an image, one scaled design canvas. No uploads authorized. Inherits the VS-01 carry-forward items listed in `ROADMAP.md`. |
| MOB-01 mobile first and cross-platform | Proposed (in review, documentation only) | Branch `mob01-mobile-first`, tag `mob01-start`, brief `docs/briefs/MOB-01-mobile-first.md`. Stone's seven requirements, the iPhone 15 Pro as reference phone and the Stage 07 creative acceptance are recorded as `DECISIONS.md` rows on the branch (Approved, not merged). The provisional mobile budget, minimum phone classes (M2), simulated owners and probe direction (M6), test access timing (M7), streaming from VS-02a (M8) and console verification (M10) are recorded as rows (2026-12-15). Landscape only (M3), consoles in scope for release (M5) and the widened device mix are recorded as rows (Approved, not merged), from the UI-01 Stage 09 handoff. Waiting on GPT's independent review of `git diff mob01-start..mob01-mobile-first`, then Stone. |
| Waiting on | | GPT: independent review of MOB-01; then the UI-01 implementation brief (after MOB-01's merge); the cinematic brief (choreography, dialogue, timings, animation, cameras). Stone: decisions D1 to D15 (grouped by when needed in the assessment); the original visual reference images before UI-01 visual sign-off. |
| Next action | | GPT reviews the MOB-01 diff; Claude fixes findings; Stone answers the open M items and approves the merge. Then GPT's UI-01 implementation brief, written against the brief checklist in `CLAUDE.md` (now phone-first). |

*Previous section 1, as last updated 2026-12-15 after ENG-01 was accepted and merged (only the
rows MOB-01 changed):* UI-01: no brief approved; GPT's mockups and notes in its own workspace. Waiting
on: Stone, decisions D1 to D15; GPT, the cinematic brief and the UI-01 brief; Stone, the original
visual reference images. Next action: GPT's UI-01 brief, written against the new brief checklist.

*Previous section 1, as last updated 2026-12-14 after the opening cinematic and Grandpa NPC design
update and the `opening-docs` merge:*

**ENG-01 (2026-12-14, in progress):** documentation-only workflow reinforcement on branch
`eng01-workflow` (checkpoint tag `eng01-start`, tag only, as allowed for docs-only briefs). Adds
`docs/MODULE_REGISTRY.md` and `docs/REGRESSION_TESTS.md`, session-start checks, status words, brief
and review checklists in `CLAUDE.md`, and a performance schedule in `ARCHITECTURE.md`. Status:
**awaiting GPT's independent review, then Stone's approval.** GPT's review of the merged
`opening-docs` (diff `5b02670..6b1b7d2`) is also still pending. UI-01 stays the active milestone.

**Merged 2026-12-14:** `opening-docs` (with `vs02a-brief` and `tower-docs` stacked under it) was
merged into `main` by Claude on Stone's explicit delegation. The approved decision rows are on `main`.
The proposals in `docs/proposals/`, the "proposed" sections of `ARCHITECTURE.md` and the VS-02a brief
are **still not approved**; merging did not change their status. Next: ENG-01 (documentation-only
workflow reinforcement), which waited for this merge.

**Update (opening cinematic, Grandpa NPC system, eight players; branch `opening-docs`,
documentation only):**

- Stone and GPT approved a new opening: New Game → cinematic (living room → Candy Land → aerial
  village, scenery and starter tower → scruffy old man asleep on a bench) → ordinary controls →
  arrow to the player's own sleeping Grandpa → manual wake and reveal → Grandpa walks to the
  property by NPC navigation, the player follows freely (control never automated) → introduction
  and tutorial offer. Also approved: one live, individually assigned Grandpa per player with
  cosmetics and a `<PlayerUsername>'s GRANDPA` name tag; a premium store direction (Grandpa skins
  at a 49 Robux target, name tag cosmetics; account-owned; not built in the trial); **eight players
  per server**. Recorded in `DECISIONS.md` (five new rows) and `GAME_DESIGN.md` v0.3.
- Branch **`opening-docs`** is stacked on `vs02a-brief` (which is on `tower-docs`), so merging it
  merges all three. It changes `GAME_DESIGN.md`, `DECISIONS.md`, `ROADMAP.md`, `ARCHITECTURE.md`
  (approved capacity + a "proposed" Grandpa section), this file and `DEV_LOG.md`, and adds
  `docs/proposals/OPENING-GRANDPA-assessment.md` (conflicts, proposed solutions, VS-04 split,
  environment scope, decisions D1 to D15). The VS-02a brief is **unchanged**, waiting for GPT's
  review; a camera hand-over addition is proposed for after it.
- Still pending and not answered here: **GPT's independent review of `tower-docs` and
  `vs02a-brief`.** GPT should also review `opening-docs`.
- Waiting on: Stone's decisions D1 to D15 (in the assessment, grouped by when they are needed);
  GPT's cinematic brief (choreography, dialogue, timings, animation, cameras); GPT's UI-01 brief.
- Nothing implemented: no code, animations, assets, uploads, Studio or experience-setting changes.
  Read-only Studio MCP calls only (studio list, best-practice list, Roblox documentation).
- UI-01 stays active, then VS-02a, then VS-02. VS-01 stays accepted.

**Earlier update (tower decisions applied, on branches, not merged):**

- Stone approved 11 tower decisions, recorded in `DECISIONS.md` on branch **`tower-docs`**:
  `GAME_DESIGN.md` v0.2, `ROADMAP.md` (VS-02a added), a "proposed, not approved" tower section in
  `ARCHITECTURE.md`, the original proposal marked applied in `docs/proposals/`, and GPT's review,
  floor plan and the Style B concept copied into `docs/design/`. All dimensions stay provisional
  until VS-02a validates them.
- The VS-02a camera prototype brief is drafted for review on branch **`vs02a-brief`** (built on
  `tower-docs`): `docs/briefs/VS-02a-camera-prototype.md`. Not approved. Order: UI-01 first, then
  VS-02a, then VS-02 (decision 8).
- UI-01 stays the active milestone; GPT's next design priority is the Style B logo and interface
  components.
- Waiting on: GPT's review of both branches; Stone's merge; GPT's UI-01 brief; the open decisions
  in the VS-02a brief §11.
- The table below is the state before this update; rows on the tower, camera prototype, "waiting
  on", "confirmed by Stone" and "next action" are superseded by the bullets above.

| Item | State |
| --- | --- |
| VS-00 setup and dry run | **Done and accepted** (tag `vs00-accepted`). |
| VS-01 loading and title | **Accepted by Stone 2026-12-14** (tag `vs01-accepted`) and **merged into `main`**. Checkpoint `vs01-start`, snapshot `backups/VS01-start.rbxl`. Report: `docs/reports/VS-01-implementation-report.md`. |
| UI-01 (the active milestone) | **Planning only. No UI-01 brief is approved, nothing is implemented, uploaded or changed in Studio.** GPT made mockups (title, loading, failed load, component sheet, widescreen versions; its files are in its own workspace, not this repository). Stone chose art direction **Style B** (premium 3D candy world). The proposed look, fonts (Fredoka One, Builder Sans Bold), tokens and focus-ring approach are in GPT's UI-01 notes; the open technical points are the focus-ring hit area, the scenery image size limit (**untested; needs one announced test upload before final art**), logo as an image, and one scaled design canvas. No uploads are authorized. |
| Starter candy tower | A new direction from Stone: a free, identical, two-storey candy tower (shop on the ground floor, workshop upstairs, underground a possible later upgrade), in Style B. **Proposal file: `docs/proposals/STARTER-TOWER-revision.md` on branch `tower-proposal`** (commit `ffe33f0`, **not merged, not approved**; read it with `git show origin/tower-proposal:docs/proposals/STARTER-TOWER-revision.md`). It lists what Stone confirmed, the conflicts with `GAME_DESIGN.md`, a revised tutorial flow, VS-02 and roadmap changes and the technical impact. No approved document has been changed by it yet. |
| Camera prototype (VS-02a) | **Approved by Stone as the first step before any VS-02 coding. Not started, no brief.** Goal: Option C, a physically continuous two-floor tower with a custom camera sized to the real interior. Fallback if it fails: a separate interior or a fixed-angle indoor camera. Needs a brief naming Claude as owner of the world objects, a checkpoint tag and Studio snapshot, and Stone's go-ahead. |
| Waiting on | (1) GPT: floor plan with real dimensions in studs (avatar is about 5 tall), where deliveries land, where the sink goes. (2) GPT: review of the tower proposal. (3) Stone: the Style B concept images (Claude has never seen them; links in `GAME_DESIGN.md` §4 need Stone's account). (4) Stone's answers: does the camera prototype go before, alongside or after UI-01? Does Grandpa explain rent and upkeep in dialogue only (suggested) or does one simple bill exist in the trial? Who is rent paid to and how often? |
| Confirmed by Stone (not yet in `DECISIONS.md`) | Rent and upkeep both exist (Grandpa explains both; upkeep grows with specific upgrades). VS-02 grows to the tower plus the surrounding world in Style B themes, rougher at first with room to improve. The property is no longer worn, cramped or faded; Grandpa himself is still scruffy. Record these in `DECISIONS.md` when the proposal is applied. |
| Studio state | Edit mode. `ServerStorage.DevSettings` Scenario is `fresh`. Studio API access is OFF. |
| Studio MCP | **Connected** to Claude Code on Stone's PC; used for VS-01 playtests, console output and screenshots. |
| Lead designer access | **Resolved 2026-12-14.** Codex reads the repository directly at `C:\Users\Admin\Documents\CandyFactoryOwner` (read-only); its own workspace `AGENTS.md` now points there. GPT can review code, docs and Git history, not only reports. It still cannot drive Studio. |
| Next action | Get GPT's floor plan and review of the tower proposal, plus Stone's answers above. Then: apply the approved changes to `GAME_DESIGN.md`, `ROADMAP.md`, `DECISIONS.md` and `ARCHITECTURE.md`; write the camera prototype brief; GPT writes the UI-01 brief. The VS-01 carry-forward list (in the VS-01 report) is what UI-01 inherits. |
