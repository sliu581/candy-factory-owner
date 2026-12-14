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

## Read before working

At the start of every session, before planning or editing:

1. This file.
2. `docs/DECISIONS.md`: the latest confirmed decisions. The newest decision wins.
3. `docs/ROADMAP.md`: which milestone is active and what is out of scope.
4. `docs/ARCHITECTURE.md`: the approved technical architecture.
5. The sections of `docs/GAME_DESIGN.md` that touch the system you are working on.
6. The newest entries in `docs/DEV_LOG.md`.
7. `docs/HANDOFF.md` and any brief in `docs/briefs/` for the active milestone.

Do not rely on remembering earlier conversations. If something you need is not written in these
files, ask instead of guessing.

## Engineering standard

1. **Design fidelity.** Never silently simplify an approved gameplay mechanic because it is hard to
   build. If a mechanic hits a technical limit, investigate alternatives, write up the
   player-visible trade-offs, and get Stone's approval before changing what the player gets.
   Optimizing how a mechanic works internally is expected; reducing what it offers is not.
2. **Research before choosing.** For anything that touches scale (inventory, factory simulation,
   saving, replication, NPC movement, mobile performance), check Roblox documentation and
   established community solutions first, and cite them in the brief.
3. **Anticipate scale without building for it early.** Every brief includes a Scale note: expected
   cost at target size (server memory and CPU, network traffic, save requests, mobile frame time),
   the approach chosen, alternatives rejected, sources. Don't build for 10,000 machines before the
   first machine works, but never choose an architecture that forces a rebuild later.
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
   (Studio: File > Save to File As, `backups/VS01-start.rbxl`). After acceptance tag `vs01-accepted`.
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

## Required report after every approved change

```
Milestone and checkpoint before changes:
What changed, where, and who owns the next edit:
How the director can reproduce it from a clean start:
What design can adjust without touching business logic:
Evidence: screenshots or clip, input used, observed vs expected:
Tests passed / failed / not run; known limitations:
Scale note:
Rollback instructions and next decision needed:
STOP: awaiting director approval.
```

After a milestone is accepted: update `docs/DEV_LOG.md`, record new decisions in
`docs/DECISIONS.md`, update `docs/ROADMAP.md`, tag the checkpoint.
