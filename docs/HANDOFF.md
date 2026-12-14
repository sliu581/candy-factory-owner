# Handoff: everything that happened before the first Code-tab session

Written 2026-12-14 (Stone's time 8:40 AM Pacific) at the end of a multi-hour planning and setup
session between Stone (creative director), Claude (lead programmer) and ChatGPT/Codex (lead
designer). It moves the work from a claude.ai project thread to a Claude Code session on Stone's PC.
Read `CLAUDE.md` first; this file gives the story and the current state behind it. Section 1 is
kept current; sections 3 to 6 are history from before VS-01 started.

## 1. Where things stand right now

Last updated 2026-12-14, after the lead designer's VS-01 review.

| Item | State |
| --- | --- |
| VS-00 setup and dry run | **Done and accepted** (tag `vs00-accepted`). |
| VS-01 loading and title | **Built and tested** on branch `vs01-title` (checkpoint tag `vs01-start`, snapshot `backups/VS01-start.rbxl`). Report: `docs/reports/VS-01-implementation-report.md`. GPT's code review found one blocking issue (VS01-01), now fixed with regression tests; **GPT re-checks the fix**, Stone runs the one manual chat check, **then Stone's acceptance.** |
| Studio MCP | **Connected** to Claude Code on Stone's PC; used for VS-01 playtests, console output and screenshots. |
| Lead designer access | **Resolved 2026-12-14.** Codex reads the repository directly at `C:\Users\Admin\Documents\CandyFactoryOwner` (read-only); its own workspace `AGENTS.md` now points there. GPT can review code, docs and Git history, not only reports. It still cannot drive Studio. |
| Next action | Stone accepts VS-01 → tag `vs01-accepted`, update DEV_LOG / DECISIONS / ROADMAP, Stone merges to `main`. Then UI-01 planning (see the carry-forward list in the VS-01 report). |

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

## 6. Start of VS-01 checklist (only after Stone says "go")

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
- Plots and players per server; what visitors see of another player's Grandpa.
- Inventory model (hotbar size, carry limits, overflow).
- Bankruptcy maths (25% not approved; avoid stranding a player with no station).
- The visual reference images live in private ChatGPT links and unshared screenshots; ask Stone for
  the originals before UI-01 visual sign-off.
