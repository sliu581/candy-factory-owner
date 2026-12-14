# Development log

Newest first. One entry per working session or milestone step: what changed, evidence, what's next.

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
