# Proposal: the starter candy tower (documentation revision and technical impact)

> **Status: APPLIED on branch `tower-docs` (14 Dec 2026), pending Stone's merge into `main`.**
> Kept unchanged below as the historical record. What was actually adopted is in `DECISIONS.md`
> (Stone's 11 tower decisions) and in `GAME_DESIGN.md` v0.2. Corrections from the lead designer's
> review (`docs/design/TOWER-review-gpt.md`) that change this file's text:
> - Section 3, row "§6 starter kit": wrong. §6 never described a single room. The kit was kept and
>   a per-floor list added beside it.
> - Section 3, row "§4 references": the pre-Style B screenshots were **kept** for product handling
>   and readability; Style B governs the art only.
> - Section 4: superseded by `GAME_DESIGN.md` §3 v0.2. Every existing opening requirement was kept
>   (greeting, arrow, accept, reconsider, confirmed skip, Continue, failed load, guided 100%, sign
>   AND hours AND stock).
> - Section 7, Architecture: listed as "proposed, not approved" in `ARCHITECTURE.md`, with the
>   review's additions (stable instance ids, clearances, visitor above/below stock test).
> - Section 9, open questions 1 to 3: answered by decisions 8, 9 and 10. Question 4: the Style B
>   concept is now `docs/design/style-b-factory-concept.png`.
> - Section 10, Scale note: "negligible" was an assertion, not a measurement. Withdrawn; cost is
>   measured in VS-02a and VS-02.
> - Section 2: three of the four "still proposed" items were approved (decisions 2, 6, 7). Holding
>   underground production, wings and lifts for later progression was not a separate decision; it
>   matches Stone's earlier "underground is a possible later upgrade" and stays outside the trial.

**Original status: PROPOSED. Nothing in this file is approved or binding.** Written by Claude (lead
programmer) on 2026-12-14 for GPT's review and Stone's approval, based on `main` at `8142b5b`.
Once Stone approves, the changes below are applied to the named documents and this file is
marked "applied". UI-01 stays the active milestone. No implementation, Studio change or upload is
authorized by this file. All accepted VS-01 work is preserved.

## 1. What Stone has confirmed (2026-12-14)

| # | Confirmed direction |
| --- | --- |
| 1 | Every player inherits the same starter property for free. |
| 2 | It is a small, distinctive two-storey candy tower (raspberry dome, peppermint emblem, striped awning, teal entrance, cream-and-red architecture) based on Stone's cropped reference image. |
| 3 | Ground floor is the customer-facing candy shop. The factory workspace is the second floor. Underground production is a possible later upgrade. |
| 4 | Early limits come from business capacity, equipment and available space. |
| 5 | The art direction is **Style B (premium 3D candy world)**. The tower, the surrounding world and the interiors all follow it, even if the first versions are rougher than the final look. The design must leave room for that quality to grow. |
| 6 | The tone changes: nothing about the property is cramped, worn, faded or run-down. **Grandpa himself is still scruffy** (his appearance does not change). |
| 7 | **Rent exists, and upkeep exists.** Grandpa explains both in the tutorial. Upkeep grows with specific upgrades. |
| 8 | **VS-02 grows**: the tower plus the surrounding world, in Style B themes. |
| 9 | **Option C** (a fully physical, continuous building) is the target, using **a camera system I write**, sized to the tower's exact dimensions. |
| 10 | A **camera prototype comes first**, before any VS-02 coding. |
| 11 | The tutorial pacing is revised to fit the two floors. |

## 2. Still proposed (lead designer recommendations awaiting Stone's approval)

- Keep the original tower as the central feature through every later expansion.
- A physically walkable staircase between shop and workshop.
- Hold underground production, factory wings, goods lifts, dumbwaiters and related automation for
  later progression.
- Personal details in the shop that reflect Grandpa's history, in a well-kept, charming setting.

## 3. Conflicts in the current documents, and the proposed fix

| Where | Current text | Proposed text |
| --- | --- | --- |
| `GAME_DESIGN.md` opening (line 6) | "…by hand in Grandpa's cramped shop." | "…by hand in the small candy tower Grandpa hands over." |
| §2 (line 36) | "Start on equal terms with a worn but functioning shop." | "Start on equal terms with the same small, well-kept candy tower." |
| §3 (line 61) | "Everyone inherits the same starting layout." | Add: "…a free, identical two-storey candy tower: shop on the ground floor, workshop upstairs." |
| §4 synthesis (line 106) | "worn honey-colored wood, clean enamel, faded paint and one striped shop awning… Grandpa's shop should look old because the counter is worn where he works" | Style B direction: warm wood, glossy candy, striped awnings, soft lighting. Keep one or two personal touches of Grandpa's history (for example a favourite stool or a framed first sale), but no wear, fading or disrepair. |
| §4 references (lines 102 to 103) | Lists `image(1).webp` and the 14 December screenshot sequence (exterior, interior, catalogue) as the world and shop references; these predate Style B and the tower | Replace with the Style B concept art and the tower reference once Stone supplies originals (the links in the doc may not open for Claude). |
| §6 starter kit (lines 144 to 146) | Starter layout described as a single room | Split by floor (section 5 below). |
| §7 (line 175) | "wages, rent and upkeep create obligations" | Keep. Add: rent and upkeep apply to the inherited tower even though the property itself is free. Upkeep grows with specific upgrades. Grandpa explains both. Amounts and schedule remain open. |
| §8 VS-02 (line 193) | "One exterior and playable starter room" | See section 6. |
| `DECISIONS.md` row "Vertical-slice tutorial introduces only implemented systems" | No explanation of rent or upkeep before they exist | See open question 2 in section 9. |

## 4. Tutorial pacing for two floors (replaces §3 table rows and the "First guided batch" steps)

Proposed flow (wording to be tuned by design; two items depend on GPT's floor plan):

1. **Arrival.** Outside, in front of the tower. Grandpa greets the player there. The directional
   arrow points to Grandpa only on a fresh start.
2. **Accept.** Grandpa leads through the teal doors into the ground-floor shop, shows the window
   shelf, counter and open sign briefly, then leads up the stairs to the workshop. Grandpa moves
   along a short scripted path, not live pathfinding.
3. **Order.** First objective: open the ingredient catalogue. One accepted order, one charge, one
   visible delivery. *Where the delivery lands is set by GPT's floor plan.*
4. **Carry.** Collect the delivery and load the starter station. Water is free but fetched by hand.
   *Where the sink is set by GPT's floor plan.* The guided batch should need as few stair trips as
   the layout allows; the target is set from prototype measurements, not guessed now.
5. **Make.** Unchanged: guided taffy, 100% quality, no ruined ingredients.
6. **Move.** The finished tray goes into the hotbar, down the stairs, onto the window shelf. The
   shelf visibly fills. This trip down is the first demonstration of why a lift might matter later.
7. **Sell.** Unchanged.
8. **Understand.** Grandpa explains the day clock, **rent and upkeep** (upkeep grows with
   upgrades), and where to find the rest. Only systems that exist are shown as usable (open
   question 2).
9. **Release.** Unchanged.

Pacing check (a test, not a promise): count stair trips and seconds in the first guided batch on
desktop and phone. If the first batch drags, fix the layout (move the delivery point or sink)
before touching the tutorial rules.

## 5. Starter kit by floor (proposed replacement for the §6 test kit)

- **Ground floor, shop:** front window shelf, counter, open sign, entrance, stairs. Keep ordinary
  shelving outside the machine cap.
- **Upper floor, workshop:** one occupied station position out of two, space for one future
  helper but none hired, sink and water container, ingredient rack. Delivery point per GPT's plan.
- **Capacity limits** come from floor area and equipment, as Stone confirmed. The exact interior
  size is the biggest unknown and is supplied by GPT's floor plan.
- Underground production, wings, lifts and dumbwaiters are **future upgrades, not in the trial**.

## 6. VS-02 and the roadmap

Stone has confirmed that VS-02 grows to cover the tower and the surrounding world in Style B
themes, with room to improve later. The trial rule says "cut breadth before quality", so the
proposal protects the schedule by ordering the work:

| Step | Deliverable | Owner of world objects |
| --- | --- | --- |
| **VS-02a** (new, first) | Grey-box tower camera prototype: two floors, a staircase, the real interior dimensions, my own camera. Pass or fail against section 8. | Claude, named in its brief |
| **VS-02** (revised) | Exterior, ground-floor shop, staircase, upper workshop and the surrounding world, in Style B themes at a first-pass quality level. Delivery, sink and station reachable end to end. | Per its brief |
| **Property concept** (design) | Exterior front and three-quarter views, both floor interiors, a cutaway, expansion potential (GPT's list). | GPT |

- **VS-03** (spawn, camera, minimal HUD): the camera work is partly pulled forward into VS-02a.
  VS-03's criteria remain, and "no camera drift" now also covers indoor zones.
- **VS-04 to VS-12:** unchanged in order. Their criteria that mention "the room", "the shelf" or
  "the station" apply to the matching floor.

## 7. Technical impact

| Area | Impact | Proposal |
| --- | --- | --- |
| Two floors | Both floors are one connected plot. Server records are unchanged in kind. | Give each floor an id (`ground`, `upper`, later `basement`). Locations belong to a floor. |
| Placement and saving | Nothing about layout is saved yet, so nothing needs migrating. | Store each placed item as floor id, grid column, grid row, rotation and item id. Never store world positions. Add a layout version number. Decide before VS-04. |
| Construction grid | One grid per floor, in floor-local coordinates. | The prototype's interior size tells us the grid size. A floor may have blocked cells (stairs, walls). |
| Vertical transport | Carrying needs nothing new (inventory is server data). | Lifts and dumbwaiters are links between locations with a capacity and a travel time. Staff use those link times, not live pathfinding up stairs. |
| Plot foundation | The one decision that can force a rebuild if ignored. | Reserve the basement volume when plots are first built, even though no basement exists yet. |
| Expansion | The tower stays central. | Wings attach at fixed connection points around the tower. Decide the points before the plot layout is final. |
| Stairs on mobile | Visible steps can snag movement. | Test a hidden smooth ramp for collision under the visible steps. |
| Performance | A compact tower is cheap. | Measure on a phone emulator and a real device before claiming anything. |
| Streaming and visitors | Visitors may enter another owner's tower. | Visitors see the shop but cannot touch stock or settings (already confirmed). Two-owner test required. |

## 8. Camera prototype (VS-02a): what its brief will contain

This is an outline, not the brief. The brief is written after GPT's floor plan arrives and needs
Stone's approval, a checkpoint tag and a Studio snapshot, per `CLAUDE.md`.

**What Roblox gives us.** The default camera either moves toward the character when a wall is in
the way (Zoom) or turns blocking objects see-through for that player (Invisicam). The
orthographic camera is a Studio beta and cannot be used in a published game yet. Stone has decided
to try a custom camera, so the prototype replaces the default camera inside the tower.

**Goal.** Walking through a continuous two-floor tower at its real size feels comfortable on
mouse and keyboard, gamepad and touch.

**Pass criteria (to be confirmed in the brief):**
- No view where the camera sits inside a wall, the ceiling or the avatar.
- In the smallest room, the player can see the station, the sink and the way out.
- The doorway and stair transitions move the camera smoothly with no snap or sudden zoom.
- Touch camera rotation does not fight the room, and no camera drift on any input.
- Players can leave and re-enter without the camera sticking in an indoor mode.

**Fallback if it fails:** Option B (a separately built interior) or a fixed-angle indoor camera,
decided by Stone with design.

**Needs from design first:** floor plan with real dimensions in studs (avatar about 5 studs tall),
delivery landing point and sink location.

## 9. Open questions

1. **Order against UI-01:** does the camera prototype run before, alongside or after UI-01? UI-01
   is still the active milestone.
2. **Rent and upkeep before the finance milestone exists.** The tutorial rule says to introduce
   only implemented systems. Should Grandpa explain rent and upkeep in dialogue only (no bills
   charged in the trial), or should one simple bill exist in the trial?
3. **Rent details:** who is it paid to, how often, and does Grandpa's explanation include how
   much? (Amounts remain open; this is about the wording and where the player sees it.)
4. **Style B images:** Claude has not seen the Style B concept images, only Stone's cropped tower.
   Send the originals so VS-02's brief can reference them.
5. **Original reference links** in `GAME_DESIGN.md` §4 may not open for Claude (they need Stone's
   account). Same request.

## 10. Scale note (required by `CLAUDE.md`)

Expected cost at target size: a single compact tower per plot, two floors, a small interior. Server
memory and CPU are negligible for the structure itself (no per-machine scripts, per the approved
architecture). Network: no new traffic; the camera is client-only. Save requests: no change.
Mobile frame time is the real unknown, driven by Style B prop and lighting detail, and is measured
in VS-02a and VS-02 against a recorded baseline before any claim. Chosen approach: floors as
location groups in compact server data; client-only custom camera. Rejected: a separate interior
per player (Option B) for now, because it loses the continuous-property feel Stone wants; a
per-floor script per machine, because it conflicts with the approved architecture. Sources: Roblox
engine docs (`DevCameraOcclusionMode`, camera best-practice list) and the project's
`ARCHITECTURE.md`.

## 11. Rollback

This is a proposal file on branch `tower-proposal`. Rolling back means deleting the branch. No
approved document has been changed.
