# Candy Factory Owner

A Roblox candy factory owner game, built by a creative director (Stone) with two AI collaborators.
Start with `CLAUDE.md` (rules for everyone) and `docs/` (design, architecture, decisions, roadmap,
log).

## First-time setup on a computer (Windows)

1. Install [Git](https://git-scm.com/download/win) and [Rokit](https://github.com/rojo-rbx/rokit).
2. Clone this repository, open a terminal in its folder and run `rokit install`. That installs the
   exact Rojo, StyLua, Selene and Lune versions pinned in `rokit.toml`.
3. Install the Rojo plugin into Studio: `rojo plugin install`.
4. Open the DEV experience's place in Roblox Studio (there is exactly one; never create another).

## Everyday loop

1. In the repository folder run `rojo serve`.
2. In Studio, open the Rojo plugin and press **Connect**. Code in `src/` now appears in Studio and
   updates every time a file is saved.
3. Edit code only in the repository, never in Studio.
4. Press Play in Studio to test.
5. Before checking in: `stylua src tests` (format), `selene src tests` (lint) and
   `lune run tests/run` (unit tests).

## Where code goes in Studio

| Folder | Studio location |
| --- | --- |
| `src/server` | ServerScriptService > Server |
| `src/client` | StarterPlayer > StarterPlayerScripts > Client |
| `src/shared` | ReplicatedStorage > Shared |
| `src/first` | ReplicatedFirst > Opening (runs first: the loading cover) |

What each script does: `docs/MODULE_REGISTRY.md`. Checks to rerun: `docs/REGRESSION_TESTS.md`.

Everything else in the place (models, map, lighting) is edited in Studio and saved with Studio's
normal Save, plus a local snapshot in `backups/` before each milestone.

## Backup and rollback

- Before a milestone: `git tag vs01-start` and Studio > File > Download a Copy >
  `backups/VS01-start.rbxl`.
- To roll back code: `git switch main` (abandon the branch) or `git checkout <tag>`. Rojo resyncs
  Studio automatically.
- To roll back the world: open the matching `.rbxl` snapshot, or restore a version from the
  experience's version history.
