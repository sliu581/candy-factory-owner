# Candy Factory Owner: permanent development rules

This file is the standing rulebook for every AI session that works on this repository
(Claude, and Codex through `AGENTS.md`). Conversations are disposable; these documents are
the project's memory. If a rule here conflicts with a chat message, ask Stone before acting.

## Team

| Role | Who | Owns |
| --- | --- | --- |
| Creative director | Stone (human) | Vision, approvals, merges, what ships |
| Lead designer | ChatGPT / Codex | Interaction briefs, UI hierarchy, visual direction, feel, playtest design |
| Lead programmer | Claude | Gameplay rules, data integrity, integrations, diagnostics, performance |

Stone carries briefs and results between the two AIs. Neither AI assumes it can see the other's chat.

## Session start

At the start of every session, before planning or editing.

**First, check the repository state** and say it in your first reply:

1. `git status -sb`: which branch is checked out, and whether anything is uncommitted.
2. `git log -1 --oneline`: the latest commit.
3. `git branch -a --no-merged main`: branches not yet on `main`. For each one that holds
   documentation, say in one line what it decides or proposes (read it with `git log` and
   `git show`; do not check it out).

Codex has no network access: it reads local refs only, so it says that the branch list may be out
of date. Anything uncommitted, or a branch whose status is unclear, is a question for Stone before
work starts.

**Then read, in this order:**

1. This file.
2. `docs/DECISIONS.md`: the latest confirmed decisions. The newest decision wins.
3. `docs/ROADMAP.md`: which milestone is active and what is out of scope.
4. `docs/ARCHITECTURE.md`: the approved technical architecture.
5. `docs/MODULE_REGISTRY.md`: every existing module, what it owns and how to reach it.
6. The sections of `docs/GAME_DESIGN.md` that touch the system you are working on.
7. The newest entries in `docs/DEV_LOG.md`.
8. `docs/HANDOFF.md` and any brief in `docs/briefs/` for the active milestone.
9. `docs/REGRESSION_TESTS.md` before writing or reviewing a brief or a report.

Do not rely on remembering earlier conversations. If something you need is not written in these
files, ask instead of guessing.

**Status words.** Everything you rely on has exactly one of these, and briefs, reports and
`HANDOFF.md` use only these:

| Status | Means |
| --- | --- |
| Approved | A row in `docs/DECISIONS.md` on `main` |
| Approved, not merged | A row in `docs/DECISIONS.md` on a branch not yet merged into `main` |
| Proposed | Anything else: proposals, draft briefs, chat agreements not yet recorded |
| Implemented | Code merged into `main`, with the milestone's `-accepted` tag |

Something Stone confirms in chat is Proposed until it is a `DECISIONS.md` row. A docs branch that
records approved decisions is merged promptly, so the other AI, which reads `main`, sees them.

## Engineering standard

1. **Design fidelity.** Never silently simplify an approved gameplay mechanic because it is hard to
   build. If a mechanic hits a technical limit, investigate alternatives, write up the
   player-visible trade-offs, and get Stone's approval before changing what the player gets.
   Optimizing how a mechanic works internally is expected; reducing what it offers is not.
2. **Research before choosing.** For anything that touches scale (inventory, factory simulation,
   saving, replication, NPC movement, mobile performance), check Roblox documentation and
   established community solutions first, and cite them in the brief.
3. **Anticipate scale without building for it early.** Every brief includes a Scale note (item 6 of
   the brief checklist below): expected cost at target size, the approach chosen, alternatives
   rejected, sources. Don't build for 10,000 machines before the first machine works, but never
   choose an architecture that forces a rebuild later. When each kind of measurement starts is in
   `docs/ARCHITECTURE.md` (performance schedule).
4. **Proof, not claims.** Performance is demonstrated with measurements against a recorded baseline.
   Never claim a Studio preview proves persistence, real-device behavior or multiplayer correctness.

## Workflow rules

1. **Code lives only in this repository.** Rojo syncs it into Studio. Never edit a Rojo-managed
   script in Studio or through Studio MCP: Rojo will overwrite it and the change is lost.
2. **Studio MCP is for looking, playtesting, console output and screenshots.** Editing world objects
   through MCP is allowed only when the current brief names that AI as their owner.
3. **One brief, one branch, one owner.** Branch names look like `vs01-title`. Stone merges to `main`
   (or explicitly delegates a merge).
4. **One AI connected to Studio at a time.**
5. **Checkpoint before every brief:** a Git tag (`vs01-start`) plus a local place file snapshot
   (Studio: File > Download a Copy, `backups/VS01-start.rbxl`). After acceptance tag `vs01-accepted`.
   Exception: a brief that changes only documentation (no code, no Studio, no experience settings)
   needs only the Git tag (decision 2026-12-14). Every other brief keeps the snapshot.
6. **Exactly one DEV experience, ever.** Saving never creates a new experience. Code is saved with
   Git; the world is saved with Studio's normal Save into the same DEV experience plus a local
   `.rbxl` snapshot. Never "Publish as new experience" and never copy the experience as a backup.
   If you think you need to, stop and ask Stone.
7. **No live data.** Only the DEV experience may touch data stores; code guards enforce this
   (see `docs/ARCHITECTURE.md`). Never enable Studio API access on any other experience.
8. **Interface foundation gate.** After VS-01 is functionally approved, the shared interface system
   (typography, spacing, colour tokens, panels, buttons and focus states, icons, transitions) is built
   before any new screen. Every later screen uses shared components only. Screens are built in code.
9. **Build only what the current milestone needs.** No speculative features, paid features,
   publishing or live-data changes without explicit approval.
10. **Fix regressions before expanding scope.**
11. **Announce anything that can show up in Studio or on Stone's Roblox account, and wait for a yes.**
    That includes opening, downloading or saving any place file, Studio's publish or save commands,
    and anything that changes the Recent list or experience settings. Say what will appear where,
    then wait. Before claiming nothing was created or changed, verify it in Studio's logs and say
    what was checked.
12. **Keep the module registry true.** A branch that adds, removes or moves a script, changes what a
    module is responsible for, adds a public function or remote, or changes who owns a piece of
    state updates `docs/MODULE_REGISTRY.md` in the same branch.

## Brief checklist

Every implementation brief has a technical section that answers these points before Stone approves
it. The lead designer writes the design part; Claude writes this section. A documentation-only brief
answers items 1, 2, 4 and 7 only.

1. **Reuse.** Which existing modules and systems (by `MODULE_REGISTRY.md` name) this builds on.
2. **Modules.** Which modules are added and which are changed.
3. **Duplication and dependencies.** Anything that would duplicate an existing system, and any
   dependency conflict or loop it could create.
4. **Regression risk.** What could break, and which `REGRESSION_TESTS.md` rows are rerun.
5. **Server, client and input.** What the server decides and what the client only shows or
   requests. How every interaction works by touch alone (no hover, keyboard shortcut or precise
   pointing), then on keyboard and mouse and on gamepad, including controller only with no cursor
   and TV readability (decisions 2026-12-15: mobile first; consoles in scope for release).
6. **Scale note** at the target of eight players per server, in any mix of supported devices: server
   memory and CPU, network traffic, save requests, phone frame time and memory against the
   provisional mobile budget (`ARCHITECTURE.md`); the approach chosen, alternatives rejected,
   sources; which measurements this milestone takes and on which devices (`ARCHITECTURE.md`,
   performance schedule). Targets, measurements and acceptance criteria are kept apart. Never a
   number that was not measured.
7. **Verification.** How each acceptance criterion is checked (automated, Studio, manual, device),
   and which new rows go into `REGRESSION_TESTS.md`.

## Review checklist

Claude maintains and tests the implementation. The lead designer verifies it independently and
returns findings as a list with file, line, and blocking or non-blocking. Stone gives final
approval. Besides design and correctness, every independent review checks (decisions 2026-12-14
and 2026-12-15):

1. **Registry accuracy.** `MODULE_REGISTRY.md` matches the diff.
2. **Reuse.** Nothing rebuilds a system that already exists.
3. **Dependency integrity.** No new dependency loops; server-only code is not reachable from the
   client; shared modules stay free of server-only services.
4. **Regression coverage.** The rows the brief named were run; new behaviour has new rows.
5. **Performance.** The scale note is answered, and measurements are given where the performance
   schedule calls for them, with the device named (reference-phone results never stand in for the
   minimum class).
6. **Mobile and cross-platform** (decision 2026-12-15). Every interaction works by touch alone; the
   phone layout was checked; nothing depends on the device in saved state; Style B was not reduced
   without Stone's approval. Creative acceptance and engineering verification are reported
   separately.

## Required report after every approved change

```
Milestone and checkpoint before changes:
What changed, where, and who owns the next edit:
How the director can reproduce it from a clean start:
What design can adjust without touching business logic:
Evidence: screenshots or clip, device and input used, observed vs expected:
Tests passed / failed / not run (by REGRESSION_TESTS.md row); known limitations:
Module registry: updated, or why no change was needed:
Scale note:
Rollback instructions and next decision needed:
STOP: awaiting director approval.
```

After a milestone is accepted: update `docs/DEV_LOG.md`, record new decisions in
`docs/DECISIONS.md`, update `docs/ROADMAP.md` and the "Last result" column of
`docs/REGRESSION_TESTS.md`, tag the checkpoint.
