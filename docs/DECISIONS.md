# Decisions

Confirmed decisions, newest first. The newest decision wins. Add a row whenever Stone approves
something; never delete rows (mark them superseded instead).

| Date | Decision | Decided by | Affects |
| --- | --- | --- | --- |
| 2026-12-14 | `vs01-title` merged into `main` by Claude on Stone's explicit delegation. | Stone | VS-01 |
| 2026-12-14 | VS-01 accepted (tag `vs01-accepted`) with documented limitations: first-frame visibility partly verified, no real-device testing, real saving in VS-04, carry-forward items in `docs/reports/VS-01-implementation-report.md`. UI-01 planning may begin. | Stone, on the lead designer's recommendation | VS-01, UI-01 |
| 2026-12-14 | Review workflow: the lead designer reads the repository directly (read-only) and reviews code, not only reports; findings come back as a list with file, line and blocking or non-blocking; Claude fixes, and GPT re-checks only the fixes. Studio checks GPT wants are written as steps that Claude or Stone runs. | Stone | All |
| 2026-12-14 | Duplicate-request protection (fix for review finding VS01-01): a server session remembers every answered request id for its whole life, and accepts at most 256 distinct ids (`MAX_REQUESTS_PER_SESSION`). Past the cap, new ids are rejected with `tooManyRequests` and change nothing; the player must rejoin. Brief §3's guarantee is unchanged. Applies to the opening only; each later gameplay request system sets and justifies its own limit in its brief (lead designer's re-check). | Stone; scope per lead designer | VS-01 |
| 2026-12-14 | VS-01 additions approved: (1) first-frame loading cover in ReplicatedFirst (`src/first`); (2) a `sync` request so the client never misses the first state push; (3) no character until the handoff (`Players.CharacterAutoLoads = false`, the server spawns it on New Game / Continue). | Lead designer, relayed by Stone | VS-01, VS-03, VS-04 |
| 2026-12-14 | Unit tests run with Lune 0.11.2 (pinned in `rokit.toml`), a standalone Luau runtime: pure logic is tested from the terminal without Studio; anything that needs Roblox services is covered by Studio playtests. | Claude, delegated by Stone and lead designer | All |
| 2026-12-14 | Studio API access (real DEV data stores) stays OFF through VS-01 and is switched on in VS-04, in the DEV experience only. Supersedes "until the VS-01 save guard exists" in the DEV experience row below. | Stone, lead designer | VS-01, VS-04 |
| 2026-12-14 | VS-01 brief approved. `vs01-brief` merged into `main` by Claude on Stone's explicit delegation. | Stone, lead designer | VS-01 |
| 2026-12-14 | Codex works read-only: its app sandbox has no network, so it reads the repository on Stone's PC and writes design briefs; Stone relays them and Claude commits them. Codex does not push. | Stone | All |
| 2026-12-14 | Any step that can show up in Studio or on Stone's Roblox account (opening, downloading or saving place files, publish/save commands, experience settings) is announced first and waits for Stone's yes. Added after the backup-restore test put a local file on Studio's Recent list without warning. | Stone | All |
| 2026-12-14 | DEV experience created fresh (no older experience reused): "Candy Factory Owner [DEV]", experience (universe) id `10787551656`, place id `93606170392212`, private. Studio API access stays OFF until the VS-01 save guard exists (superseded: OFF until VS-04, see above). Team Create is on (Studio default). | Stone | All |
| 2026-12-14 | Project docs in this repository are the permanent memory. Conversations are disposable; each milestone starts a fresh conversation that reads `CLAUDE.md` and these docs. | Stone | All |
| 2026-12-14 | Engineering standard adopted: design fidelity (no silent simplification), research before choosing, anticipate scale, proof by measurement. See `CLAUDE.md`. | Stone, lead designer | All |
| 2026-12-14 | Exactly one DEV experience. Saving never creates a new experience; code via Git/Rojo, world via normal Studio Save plus local `.rbxl` snapshots. | Stone (project owner) | All |
| 2026-12-14 | Interface foundation gate: after VS-01 is functionally approved, build the shared interface system before any further screens. Placeholder visuals are fine for VS-01 only. | Stone | VS-02 onward |
| 2026-12-14 | Screens are built in code in this repository. | Stone | All UI |
| 2026-12-14 | During the trial, a player with an existing save sees only Continue; testers use preview scenarios instead of replacing a run. | Stone | VS-01 |
| 2026-12-14 | VS-01 uses a plain placeholder title; the shop-window reveal comes later as a design brief. | Stone | VS-01 |
| 2026-12-14 | Separate DEV experience plus code guard plus fake data by default; no live data during the trial. | Stone | All |
| 2026-12-14 | Toolchain: private GitHub repository, Rojo, Studio MCP for inspection and playtests, one owner per brief. | Stone | All |
| 2026-12-14 | Shop sales require both the open sign and the clock's opening hours. Opening hours themselves are still open. | Stone | VS-09 |
| 2026-12-14 | Vertical-slice tutorial introduces only implemented systems; future tutorial steps wait for their systems. | Stone, lead designer | VS-04 to VS-12 |
| 2026-12-14 | Clock and economy values are owned by design and set before VS-05; their absence must not block earlier milestones. | Stone, lead designer | VS-05 onward |
