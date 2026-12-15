> **Copy of the lead designer's tower review and floor plan notes**, committed by Claude on
> 14 Dec 2026 from GPT's workspace (`Tower-handoff.md`, with `Tower-plan.png` as
> `tower-plan-01.png` and `Factory-B.png` as `style-b-factory-concept.png`). Text unchanged below
> this note. Where it says "pending", Stone's 11 decisions in `DECISIONS.md` supersede it. Its
> own "no approval to edit" line was superseded by Stone's authorization of the same day.

# Grandpa’s tower | Design review for Claude

Stone is relaying a proposal for discussion. Please wait for explicit direction. No approval to edit shared records, change branches, start a brief, enter Studio, save, upload, implement or merge. UI-01 remains in planning. Reviewed tower-proposal at ffe33f0 against local main 8142b5b. The only difference was the proposal. At final check main was 5b02670. Only HANDOFF and DEV_LOG changed since 8142b5b. They confirm VS-02a as the first step before VS-02 production, with its brief and execution still pending. Rent, upkeep and the wider Style B setting are confirmed directions.

## Recommended revisions before adoption

- Keep the free, well-kept Style B tower, shop below, production above, scruffy Grandpa and continuous interior. Include finances among early constraints. Distinguish a compact, space-limited business from a neglected one. Keep the tower as the visual centre during expansion if Stone agrees. Keep personal props, stairs, wings, lift and all dimensions labelled proposed until decided. A prototype may test stairs without committing the final design.
- Lines 37–45 and 47–68. Amend specific passages of GAME_DESIGN §§2–4, 6–8. Preserve all unaffected requirements. §6 does not specify a single room. Retain the screenshot references for product handling and clarity. Style B governs art. Update the old window idea in §10 and keep the accepted opening intact. Style B still art can show the eventual business, with the starter tower immediately recognizable.
- Keep player-initiated greeting, own fresh-start arrow, accept, reconsider, confirmed skip, uninterrupted control, Continue, failed load, safe resumption, one player's dialogue never pausing others. No guided quality protection on skip. Preserve catalogue quantity controls and total, free manual water, corrections, guided 100%, non-drag transfer, full destinations retaining goods, one visible sale and payment with sign AND hours AND stock. Keep starting cash for several batches provisional. No covert night sale. Agree first-lesson time protection before the economy depends on it.
- Lines 84–99. Keep UI-01 first, including VS-01 carryovers. After separate approval, VS-02a would be a disposable geometry and camera test before production VS-02, no new screens or saving. VS-03 still owns integration, two plots, spawn and HUD. Keep VS-04 explicit hasSave and successful profile initialization before play. Preserve VS-02 arrival recognition and route all the way to the shelf. Confirm the world boundary with Stone. Suggested trial area includes frontage, winding approach, pedestrian route, landscaped edges and vista. A full town is deferred. Discuss concept views independently of implementation.
- Lines 105–113, 155–166. Floor-local layout and versioning fit the architecture. Use stable instance identities separate from item types, plot-relative axes, blocked cells, interaction clearances and accessible routes. Carry ownership, floor, range, transfers and duplicate protection stay server-side. Test a visitor directly above/below stock. Future staff must respect route availability. No new save requests or camera messages expected for a local camera. Measure world replication, streaming, memory and rendering separately. Do not assert negligible cost. Keep architecture changes subject to a decision. A proposal can simply remain unapplied.

## Geometry for a possible VS-02a

See Tower-plan.png beside this file. All measurements in studs. Local origin at shop floor centre. +X right on plan, +Z street, +Y up. Rectangles below give edge bounds, X then Z. Drawing grid 2 for reference only. No construction grid decision.

Regular 12-sided collision shell with rounded visual finish. Outer face distance from centre 18, inner 17. Width 36 flat to flat, maximum corner diameter 37.27. Wall 1. Clear width 34, gross inside 929.25 square studs per floor, upper opening removes 97.5 before guards and fittings. Shop Y0 to ceiling 11, slab 11–12, workshop Y12 to ceiling 23, cap 23–24. Test a raspberry dome above the cap, crown near Y34 and berries near Y37. Compare from the path before committing proportions. Projecting trim and awning need extra plot room.

Front face centred on +Z. Double door X −4…4, unobstructed height 9 below arch, flush sill, no swinging collision. Sign on left door glass at local X −2.5, Y4.5, usable from inside. Awning underside at least Y10. Display window on the adjacent front-right face (from +Z toward +X, 30 degrees). Use outward normal (0.5, 0.8660254) in X,Z. Clear 6.5 wide × 7 high, sill 1.5. Upper side glass 6 × 6, sill Y15, faces −30 and +60 degrees measured from +Z toward +X. Reserve central upper front for peppermint, teal trim and copper. No pipes across openings.

Straight stair, climb toward −Z. X −10…−4 clear, Z +7.5 to −7.5. Floor opening X −10.25…−3.75, Z −7.5…7.5. Sixteen 0.75 rises, sixteen 0.9375 horizontal modules including the final top tread. Smooth collision slope endpoints Y0 and Y12, angle 38.66 degrees. Compare visible foot contact with steps. Bottom landing same clear X, Z 7.5…13. Top landing Z −13…−7.5. Both 6 × 5.5, turn toward +X. Guards 0.25 thick outside clear width, 3.5 high on exposed sides and upper low-end edge. Leave both exits open. Enclose underside, prevent side entry and falls. Full opening leaves at least 11 studs of vertical clearance over the walk, including landings. No overhead beam or hanging fixtures.

| Floor and item | X | Z | Use |
| --- | --- | --- | --- |
| Shop drop mat | −3…0 | 0…3 | Flush, visible nonblocking parcel, approach from +Z at (−1.5,5) |
| Shop counter | 3…10 | −5…−2 | Owner behind at (6,−7), buyer at (6,0). No mandatory checkout implied |
| Shop shelf | centre 7.625 | centre 13.207 | Parallel to display glass, tangential ±3.5, normal distance 14…16.5. Low display, approach from inside at (5.5,9.53) |
| Workshop A | 3…9 | −12…−7 | Common manual, work from (6,−4.5) |
| Workshop B | 10…15 | −4…2 | Empty rotated equivalent, face west, approach (7.5,−1) |
| Sink and jug | 5…11 | 5…8 | Jug dock at (6,5.5), fill from (7,2.5), face +Z |
| Ingredient rack | 0…5 | 10…13 | Approach (2.5,7.5). Optional surplus, no compulsory detour |
| Helper reserve | 1…5 | 0…4 | Empty standing and passing area, no worker at spawn |
| Both floors | −2…2 | −16…−12 | Keep clear for possible goods lift, no shaft cut |

East shop face Z −3…3 for a possible 6 × 9 wing connection. Upper east face needs B relocated before any similar connection. Hold the whole footprint below the ground slab Y −14…−1 free of unrelated infrastructure. No excavation or expansion in trial. Avoid treating inaccessible slivers behind stairs as usable build space.

## Player test and unanswered decisions

Try arrival at (+8,+34), Grandpa at (−5,+22), preserving window and door sightlines. He leads only after acceptance, waits off the walking line, and points to the catalogue in the shop. One ordinary order arrives on the mat. A standard carrier holds sugar and corn syrup for one batch together. Climb once to A, unload, collect and fill the reusable jug upstairs, return and pour. Dock the empty jug at A for reuse or carry it empty without consuming the tray slot. Make taffy, output to hotbar, descend once, stock and open. Show a customer notice the display, enter and buy. Customer path favours right, deliveries left. No blocking by NPCs or visitors. Test reversing, overtaking Grandpa, leaving and returning, interrupted carry, full shelf and a second unguided batch from the shop. A first batch needs two one-way stair crossings. Test actual time and extra trips. Future water feed removes filling, carrying and pouring. A lift would later move goods, not automatically remove all player travel.

Compare default and custom camera on identical geometry. Begin with 7 horizontal follow and camera Y6.5 above feet in rooms, 4 and Y5.5 on stairs, shorten smoothly at obstacles. Check screen edges as well as camera centre, target 0.5 clearance from solid surfaces. Look back down on ascent, reverse halfway, rotate against each wall, cross the sill diagonally, stop on each landing, simulate work view and restore, reset and re-enter. Try small and large avatars with parcel. No forced facing, trapped controls, clipping, drift, falls or lost target. At the upper landing A should be discoverable, at A the sink and return should each be findable with one deliberate pan. Stone to decide if replacing simultaneous visibility. Test mouse, gamepad and landscape touch. Record ten round trips per input, failures and excerpts, baseline and candidate p50/p95 frame times, device and geometry. Emulator is for layout. Real phone and dressed scene still required. Define plot readiness, player count target, visitor access and visibility of Grandpa before production. No fallback without Stone.

Recommend no trial debit. Ask Stone for a narrow future-cost dialogue exception or defer to a working finance lesson. Later, town land rent weekly per seven active business days, tower inherited outright on leased ground, no offline accrual, upgrade upkeep itemized separately. If land is inherited outright too, revise rent premise with Stone. No rates decided. Require readable forecast, due date, onboarding protection, shortfall and recovery before charging.

Local references for read-only inspection

- C:\Users\Admin\Documents\ChatGPT\Candy Factory Owner Simulator\Factory-B.png
- C:\Users\Admin\Pictures\Screenshots\Screenshot 2026-12-14 103238.png
- C:\Users\Admin\Pictures\Screenshots\Screenshot 2026-12-14 024*.png (13 files)
- Outdoor image(1).webp still unverified. No upload required.

Sources for the eventual brief include [Roblox camera controls](https://create.roblox.com/docs/workspace/camera), [Roblox performance guidance](https://create.roblox.com/docs/performance-optimization/design) and the [community discussion of camera edge clipping](https://devforum.roblox.com/t/custom-camera-collisions/425098). Local sources are the reviewed proposal, GAME_DESIGN §§2–8 and 10, DECISIONS, ROADMAP, ARCHITECTURE and VS-01 report carryovers.

Design review only. Geometry checked on paper. No Studio, hardware, gameplay or persistence verification. Await Stone’s decisions.
