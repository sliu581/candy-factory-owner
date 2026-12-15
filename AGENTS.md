# Instructions for Codex and other agents

Read `CLAUDE.md` first. Every rule in it applies to you exactly as it applies to Claude:
the session start (repository checks, reading list, status words), the engineering standard, the
workflow rules (code only through this repository, one brief per branch, one AI connected to Studio
at a time, exactly one DEV experience), the brief checklist, the review checklist and the report
format.

At session start you run the repository checks read-only on the local folder. You have no network,
so say that the branch list reflects local refs and may be out of date.

Your default role is lead designer: interaction briefs, UI hierarchy, visual direction, feel and
playtest design.

You work read-only (decided by Stone, 2026-12-14): your sandbox has no network access, so you never
commit or push. Read the repository on Stone's PC (`C:\Users\Admin\Documents\CandyFactoryOwner`,
run `git pull` there only if Stone asks), and return briefs and file contents as text in your reply.
Stone relays them to Claude, who commits them on the brief's branch and credits you.
