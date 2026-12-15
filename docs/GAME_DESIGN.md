# Candy Factory Owner
## Master game design & engineering handoff · v0.4

**Working title · Roblox · 15 December 2026 · Creative director review draft**

> **v0.4 (15 Dec 2026, mobile-first and cross-platform; MOB-01; reviewed and accepted with MOB-01).** Applies Stone's
> mobile-first requirements (see `DECISIONS.md`). Drafted by Claude for the lead designer, who owns
> this document and reviews the wording before merge. Changed passages: new "Platforms" in §2, §4
> (Style B on phones; taffy touch-first), §5 (input paragraph), §8 (VS-02a, VS-03, VS-04, VS-12
> rows), §9 (multiplayer row). Everything else is unchanged. Budgets, devices and test layers are in
> `ARCHITECTURE.md` and `docs/briefs/MOB-01-mobile-first.md`, not here.
>
> **v0.3 (14 Dec 2026, opening cinematic and Grandpa NPC system).** Applies the design update from
> Stone and the lead designer: the New Game cinematic, the sleeping Grandpa on a park bench, one
> live Grandpa NPC per player with cosmetics and a name tag, the premium store direction and eight
> players per server (see `DECISIONS.md`). Changed passages: §1 (marked historical), §3, §5, §7
> (cosmetics), §8, §9, §10. Everything else, including all tower decisions from v0.2, is unchanged.
> Approved intent is written here; proposed engineering solutions live in `ARCHITECTURE.md`
> ("Proposed" sections) and `docs/proposals/OPENING-GRANDPA-assessment.md`, not in this file.
> Cinematic choreography, dialogue, timings, animation and camera compositions come from a separate
> lead designer brief.
>
> **v0.2 (14 Dec 2026, starter tower revision).** Applies Stone's 11 tower decisions and the
> confirmed starter-tower direction (see `DECISIONS.md`), following the lead designer's review
> (`docs/design/TOWER-review-gpt.md`). Only the passages that the tower affects were changed; every
> other requirement is unchanged. The original proposal is kept in
> `docs/proposals/STARTER-TOWER-revision.md`. All tower dimensions are provisional until the VS-02a
> camera prototype validates them.

A player pulls their first tray of taffy by hand in the small candy tower Grandpa hands over. Much later, they watch the same candy travel through a factory they designed and spot a problem: the machines are running perfectly, but the shelf by the window is empty. They know exactly how to fix it because they used to do that job.

**The promise:** make candy, move it, and build a better way to do both. The player should recognize their own decisions in the business they end up running.

## 1. Claude, start here

> **Historical (v0.1).** This section records the first assignment. It was delivered (the opening
> technical proposal, approved 14 Dec 2026), and VS-01 has been built and accepted. It is no longer
> an active instruction: current work is set by `CLAUDE.md`, `docs/ROADMAP.md`, `docs/HANDOFF.md`
> and the approved brief for the active milestone. The role description in the first paragraph
> still applies.

I’m the lead designer (ChatGPT/Codex). You’re the lead programmer. Our creative director owns the vision, plays every milestone and decides what ships. I need you to turn the experience described here into predictable, testable behavior. Challenge any design that would make the game fragile or expensive. Explain the player-visible trade-off before changing it.

**First assignment: return a short technical proposal for the opening only. Stop before implementation.** The full game below is context, not a backlog to execute. If you have project access, report what actually exists; otherwise state what you’re assuming. Do not assume a blank project, a shared chat history or access to my files.

Please send me, via the director:

1. A state diagram from loading through title, starting or resuming a run, plot readiness, meeting Grandpa and choosing the tutorial. End at the first guided objective or independent control. Include back, interruption, failed load and repeat input.
2. A table of which decisions the server owns, what the interface needs to display, and which events I can use for camera, dialogue, sound and animation. Give one example payload for the tutorial choice. Use plain language alongside technical names.
3. The smallest reversible VS-01 change, a list of files or Studio objects you expect to touch, dependencies, a backup and rollback plan, and how to preview a new, returning and failed-load player without touching live saves.
4. The three biggest risks you see. For each, recommend the cheapest test. Ask only questions that block this first change. Separate decisions needed now from those safe to postpone.

**Do not** build all menus, author the final art, generate a town, implement paid features, change live data or publish. Wait for the director’s approval of the individual implementation brief. The next deliverable from design is the detailed opening specification, not a second competing implementation.

### How to read this document

- **Confirmed** — the director’s stated direction. Implementation details still need testing.
- **Proposed** — a design recommendation or example. Not permission to hard-code it.
- **Open** — a decision we have not made. Flag it when it becomes a dependency.
- **Deferred** — outside the trial, whether approved in principle or still speculative.

The latest explicit director decision wins. Log changes with a reason and affected milestone. If a brief conflicts with this document, surface it rather than silently combining both. All example numbers, names and economic rules are provisional unless marked confirmed.

## 2. What players come here to do

**Confirmed.** Start on equal terms with the same small, well-kept candy tower: a compact business limited by money, equipment and space, not a neglected one. Learn a craft, turn the first batch into a sale, and grow into an owner who can rearrange a factory, specialize in a product or respond to a changing market. A newcomer should understand the next action without studying a manual. An experienced player should see several defensible ways to spend the same money.

| Core activity | First shift | Experienced owner | Question for playtesting |
|---|---|---|---|
| Manufacture | Collect water, prepare and pull taffy | Choose recipes and split work across equipment | Is the transformation satisfying even without an XP reward? |
| Move | Carry supplies and stock the window shelf | Assign routes, buffers and responsibilities | Can I see why a shelf is empty? |
| Construct | Fit another station into Grandpa’s tower | Trade floor space, travel time and upkeep against capacity | Can two layouts succeed for different reasons? |

The three activities feed one another. Faster production fills trays faster than a player can deliver them. A shorter route frees time but takes prime display space. Expansion solves the space problem and introduces a bill. A player should be able to explain what their next purchase fixes.

### Design pillars and their tests

| Pillar | What to look for |
|---|---|
| Ownership and expression | A visitor can recognize how this owner chose to run and decorate the shop. |
| Progression and discovery | The first few batches reveal a new recipe and a reason to try it. |
| Resourcefulness and information clarity | Before purchase, the player can predict the benefit, space required and recurring cost. |
| Automation and optimization | A repetitive action genuinely disappears; the owner has a new decision to make. |
| Risk and replayability | Failure follows a legible decision. A returning player can name what they would change. |
| Social aspiration | Visiting another plot teaches a layout trick without allowing interference. |

### Platforms (confirmed 15 Dec 2026)

- **Mobile first.** The phone is the primary platform. Phone usability, touch interaction and
  mobile performance come before desktop convenience. Tablets count as mobile; the phone is the
  design target.
- **One world for everyone.** Phone, tablet and PC players join and play together in the same
  servers, eight per server in any mix of devices. Xbox and PlayStation are in scope for release
  and join the same world where platform policies and player settings permit.
- **One business, any device.** Gameplay, economy and progression are identical on every platform,
  and a player's progress carries between their devices.
- **Touch comfort is the bar.** Every core interaction is comfortable on a phone without hover,
  keyboard shortcuts or precise pointing. Keyboard and mouse and gamepad stay fully supported;
  shortcuts may exist on desktop as extras, never as the only way.
- **Style B stays.** The premium look is preserved and built for phone limits from the start; a
  consequential visible reduction needs alternatives and the director's approval.
- **Landscape only** on phones and tablets, in both rotations, designed for two hands (confirmed
  15 Dec 2026).
- **TV and controller.** For the console release, every screen reads clearly on a TV from the sofa
  and works with a controller alone, no cursor (confirmed 15 Dec 2026).

**Design references, not templates.** From Schedule I, investigate the puzzle of limited specialists, output destinations and transport routes. From TCG Card Shop Simulator, take the appeal of rearranging a physical shop and finding value in interacting with the product itself. Do not reproduce their assets, layouts or content. An original reason to enjoy candy outside a sale remains open.

## 3. Grandpa’s inheritance: the opening experience

**Confirmed.** On a fresh playthrough, New Game opens with a short cinematic, and the player then finds their own Grandpa asleep on a park bench, wakes him and follows him to their plot. Grandpa is scruffy, funny, impossible to overlook and suspiciously happy to retire. Everyone inherits the same starting layout: a free, identical two-storey candy tower in Style B, with the shop on the ground floor and the workshop upstairs, standing on land leased from the town. The tower is well kept; Grandpa is the scruffy one. His surprise is that the shop and all its problems are now yours. He is the first person you meet, not a permanent pop-up. *(v0.3: replaces "the player arrives outside their own plot", the old immediate-arrival opening.)*

**Confirmed (tower).** A physically walkable straight staircase connects the floors; the interior is one continuous building (Option C), not a separate interior. Deliveries land on the ground floor near the foot of the stairs. The sink and water collection are upstairs. One standard carrying basket holds a whole batch's ingredients. The prototype starting size is the lead designer's 36-stud, 12-sided plan (`docs/design/tower-plan-01.png`), subject to VS-02a validation.

### The opening sequence (confirmed 14 Dec 2026)

1. The player selects **New Game**.
2. An introductory **cinematic** begins in a living room.
3. The cinematic transitions into **Candy Land**.
4. **Aerial shots** showcase the candy village, the surrounding scenery and the starter tower.
5. For comedic effect, the cinematic shows a **scruffy old man asleep on a park bench**.
6. The cinematic ends and the player spawns with **ordinary avatar controls**.
7. A **directional arrow** guides the player to their own assigned, sleeping Grandpa.
8. The player **wakes him manually** and discovers who he is.
9. Grandpa **walks from the bench to the player's starter property** using NPC navigation. The player keeps full movement control and follows voluntarily. **The player's control is never automated during the walk.**
10. At the property, Grandpa **introduces the business and offers the tutorial**.

Grandpa's identifying name tag is **hidden from the cinematic camera**, so the reveal is not spoiled. Choreography, dialogue, timings, animations and camera compositions are designed by the lead designer in a separate brief. The tutorial acceptance, rejection, reconsideration and confirmed-skip requirements below are unchanged.

| Moment | Player experience | Design requirement |
|---|---|---|
| Title | New Game without a save; Continue with one | Never mistake a failed load for a new player; a failed load offers retry, never a new game. Protect existing progress from accidental replacement. **During the trial a player with an existing save sees only Continue** (decision 2026-12-14); testers use preview scenarios instead of replacing a run. Continue never plays a cinematic that was completed or skipped. Whether Continue replays a cinematic that was interrupted before it finished is open (assessment D3). |
| Cinematic | Living room → Candy Land → aerial village, scenery and starter tower → sleeping old man on a bench | Name tags hidden from the cinematic camera. Ends in a clean handoff to ordinary control. A completed or skipped cinematic never replays automatically: it is part of the introduction, which Continue never replays (Continue row below). Still **open** (assessment D3): whether a cinematic interrupted before it finished replays on rejoin, whether it can be skipped the first time, and whether it can be replayed later from a menu. |
| Find Grandpa | Spawn with normal controls; an arrow points to their own sleeping Grandpa | Let the player walk. The arrow leads to the player's own Grandpa only on a fresh start, never to another player's. |
| Wake and reveal | Wake him manually; discover he is Grandpa | Player-initiated, never automatic. Only the owner can wake their own Grandpa. |
| Walk to the property | Grandpa walks from the bench to the starter property | NPC navigation. The player keeps full control, may follow, lag behind, overtake or wander. What Grandpa does when the player walks away: **open** (proposals in the assessment). |
| Greeting at the property | Grandpa introduces the business | Reveal the inheritance through the joke, then offer help. No forced lecture. |
| Accept | Follow Grandpa inside | First objective: open the ingredient catalogue. Use normal gameplay with guidance. Grandpa leads only after acceptance, waits off the walking line and never blocks the player; he points to the catalogue in the shop. The player can overtake or turn back at any time. *(v0.3: "along a short scripted path" is superseded where it conflicts with Grandpa using NPC navigation; how he moves inside the tower is an engineering choice proposed in the assessment.)* |
| Decline | Confirm the skip or reconsider | Confirming removes guidance and restores normal control. Reconsidering leads to the tutorial without restarting. |
| Continue | Resume the business | Never replay a completed or skipped introduction. Mid-tutorial resumption needs a rule, and so does leaving at any point between New Game and the tutorial choice (cinematic, before waking, during the walk): **open**, proposals in the assessment. |

**Proposed dialogue for tone, not final copy** (written before the bench wake-up existed; the wake and identity-reveal lines come from the lead designer's cinematic brief)

> Grandpa: “Good news! I finally found somebody to run this place.”  
> Grandpa: “You. Here’s the key.”  
> Grandpa: “Want me to show you how to pull a batch before I retire?”
>
> **Show me** · **I’ve got this**  
> If declined: “You sure? Last time you helped, we sold the spoon.”  
> **Show me after all** · **Skip tutorial**

**Proposed safeguards.** Use a deliberate, separate confirmation for replacing a run. A load error offers retry, never an automatic reset. Resume an interrupted tutorial at the last safe objective with completed purchases and batches intact. No local dialogue should pause the shared town. Protect the first lesson from an expense deadline or arriving at closing time. The precise protection ends only by an approved rule.

### First guided batch → first independent batch

1. **Order.** Grandpa points to Catalogue → Ingredients. Sugar and corn syrup cost cash. Select quantities with minus, plus or direct entry; show the total before confirmation. One accepted order produces one charge and a visible delivery immediately at the plot, on the ground-floor delivery point near the foot of the stairs.
2. **Carry.** Identify the delivery, collect it and load the starter workstation upstairs. One standard carrying basket holds the whole batch's ingredients, so the first batch needs one climb. Water is free but must be fetched by hand when required, from the upstairs sink with a reusable jug. The tutorial cannot automate it. Pickup limits beyond the one basket are open. An interrupted carry must never lose goods.
3. **Make.** Perform the same recipe actions used later. Grandpa’s speech bubbles and contextual prompts guide the correct sequence. A wrong attempt gets a helpful correction, never ruined ingredients. The first guided batch finishes at **100% quality**. Skipping does not silently apply that protection.
4. **Move.** Open the station output, transfer the finished tray into the hotbar, carry it down the stairs and put it on a compatible shelf (the window shelf in the shop). The display visibly fills. The first batch needs two one-way stair crossings in total (up with ingredients, down with the tray); actual time and extra trips are measured in playtests, and a slow first batch is fixed by layout before tutorial rules. Dragging must have an equivalent non-drag interaction. If the destination is full, the tray stays where it was.
5. **Sell.** Make shop status obvious. Let a passing customer notice, enter and purchase when the shop is open and stocked. Show the shelf change and cash received as one understandable event. Manual checkout is open.
6. **Understand.** Explain the day/night clock without waiting for a whole server day. Briefly show where to find trends, the index, equipment, hiring, property upgrades and finances via the avatar. Introduce systems in context as available; never point to a dead button in the trial. **Approved exception:** Grandpa explains in dialogue that the town charges weekly ground rent for the land and that upkeep grows with specific upgrades. No bill is charged in the trial, and no button, panel or figure may suggest these costs are already active.
7. **Release.** Remove prompts, restore all ordinary controls and observe the second batch without coaching. A few batches should reach level 2. The first independent action is a better tutorial test than a completion badge.

**Open:** character creation, what Grandpa does after the lesson (he is a recurring character, see below; his day-to-day role is not designed yet), exact dialogue, whether a returning player can replay help and how the first sale works at night. No second tutorial-only economy or manufacturing path.

### Grandpa, the recurring character (confirmed 14 Dec 2026)

Grandpa is a recurring character, not a disposable tutorial NPC.

- **Every player has exactly one individually assigned Grandpa.**
- All Grandpas share the **same default character design and personality**.
- Grandpas are **live NPCs in the multiplayer world**. Players can **see other players' Grandpas and their equipped cosmetics**.
- Grandpa's **appearance is customizable**; customization never changes gameplay or grants an advantage.
- Each Grandpa has an **overhead name tag**. Default format: `<PlayerUsername>'s GRANDPA` (example: `ChatGPT's GRANDPA`).
- Built as **one reusable NPC system**, not separately programmed characters.

Behaviour the design must still settle (proposals, not decisions, are in `docs/proposals/OPENING-GRANDPA-assessment.md`): who can interact with someone else's Grandpa, simultaneous joins, bench placement and overlap, navigation interruptions, independent tutorial progress, rejoining and respawning, a player walking away during the walk, whether name tags are hidden before the player's own reveal (not only from the cinematic camera), and where Grandpa is when his owner is offline.

## 4. What quality means on screen

**Confirmed direction.** Build a small, nearly release-quality interface foundation early. Establish type, icons, spacing, panel depth, feedback and navigation on real screens. Do not spend the trial building every future tab.

### Visual references supplied by the director

**Confirmed: art direction is Style B, a premium 3D candy world.** It governs the interface, the tower, the interiors and the surrounding world. First versions may be rougher; the design must leave room for quality to grow. **Phones (v0.4):** Style B is judged on a phone first, including how it looks at the lower graphics quality Roblox picks automatically on weaker phones. Phone limits change how the look is built (streaming, lightweight distant scenery, shared materials and textures), not what the player is promised.

- **Style B concept:** `docs/design/style-b-factory-concept.png`. It shows the business as it may look after expansion (chimneys, pipes, side towers, glass tanks). The **starter tower is its central piece**: raspberry dome with berries, peppermint emblem, teal entrance doors, striped awning, cream-and-red architecture. The starter tower must be immediately recognizable inside any later expansion. The surrounding meadow, trees, winding path and candy-lined planting set the tone for the trial's surroundings.
- **Starter tower plan:** `docs/design/tower-plan-01.png`, with dimensions in `docs/design/TOWER-review-gpt.md`. A design study; Studio validation pending (VS-02a).
- The references below predate Style B. They stay valid for readability, product handling and interaction, not for the art style.
- **World and readability:** [image(1).webp](https://chatgpt.com/library?file_id=libfile_fde3_f-685f9a7dd6188191857d1f4dc31bd2c9_40c3d357e814819191c9badbb00604ac&account_id=personal). Look at the bright sky, layered trees, winding paths and readable outlined type against a busy world. Keep that sense of depth. The settings panel and unrelated HUD items are not our layout.
- **Shop, catalogue and hands-on work:** the director’s 14 December screenshot sequence, filenames beginning “Screenshot 2026-12-14 024…”. The exterior establishes scale, the interior separates work and storage, and the catalogue puts the object and price together. In close-up, rings gather in a scoop, the weight changes on transfer, a bag fits into a box and a tool follows a seam. The important lesson is that the object visibly responds throughout the gesture. These are references, not a requirement for a pink map, wholesale resale, random boxes, shipping, paid helpers or sticker bonuses.
- Links may require the director’s account. If Claude cannot view them, ask for the originals before visual sign-off. Do not infer access. Use original artwork, interface composition and interactions.

**Proposed synthesis (Style B).** Outdoors: bright green surroundings, curved paths, layered trees and deep blue-green outlines. The tower: cream-and-red architecture, raspberry dome, peppermint emblem, teal trim and doors, a striped awning, soft warm lighting. Inside: warm wood, glossy candy and clean enamel, well kept rather than worn. Let sugar-white panels and saturated fruit-colored controls stand out against quieter work surfaces. **Confirmed:** the shop carries charming personal details from Grandpa's history (for example a favourite stool or a framed first sale), so it feels lived in because of who worked there, not because anything is faded or broken; exact props are design's choice. Grandpa himself stays scruffy. Reserve the strongest motion for the current action.

### Taffy interaction study — proposed, not a locked minigame

Frame the work surface close enough to see the texture. Show one action at a time. Anchor one end of a glossy ribbon on a hook. As the player pulls, the middle thins, the highlight stretches and the sound tightens. Guide it back to fold; the rope thickens and turns lighter. On the final fold, cut it into pieces that settle in the tray. Return to the same room with that tray ready to move.

Design it for touch first (v0.4): one thumb drags the free end while the camera holds still, with targets sized for a phone screen; then mouse, which drags the same way. For controller, test holding to grip, moving the stick to pull and releasing to fold. Offer generous snap zones and a button alternative. In the guided batch, a short pull springs back gently with a cue. No lost quality. Test whether people enjoy the second pull before adding more steps. A progress bar alone cannot substitute for the candy changing shape.

**What I need from Claude:** expose grip, stretch amount, fold accepted, correction, cut, tray ready and interaction exit separately. I can then tune camera, deformation, animation and sound without changing inventory logic. A cancelled view must not consume ingredients twice, duplicate a tray or leave the camera locked.

## 5. Interface and progression

**Confirmed priorities.** Keep the shop visible. The top-left avatar shows level and progression title, with cash and XP easy to read. Selecting the portrait opens finances. Teach that shortcut. Group related functions instead of adding a permanent icon for every system. Show time, day and open/closed status; keep the hotbar reachable. Premium purchases must be separate from business purchases. World name tags, dialogue and cinematic transitions are future shared interface components (see `ROADMAP.md`, UI-01).

| Proposed destination | What the player needs to know or do |
|---|---|
| Catalogue | Order ingredients; compare stations, shelves and furniture by cost, capacity, footprint and purpose. |
| Management | Hire, assign and diagnose staff; compare property and operating upgrades. |
| Candy Index | Browse five tiers or switch to today’s active trends. |
| Build | Place, rotate, move and inspect. Preview valid space before committing. |
| Avatar → Finances | See cash, receipts, recurring costs, next deadline and what will remain after it. |

Use bold rounded lettering, clear outlines, illustrated icons and a readable focus state. Design for phone touch first, then mouse and keyboard and gamepad, each individually *(v0.4: replaces "tablet touch")*. On a phone the movement stick, jump button, camera drag and hotbar share two thumbs: lay out the HUD for thumb reach and keep the hotbar reachable without covering the controls. No hover-only facts, no action that needs a keyboard shortcut, no target that needs precise pointing. Test a long player name, large balance, the smallest phone layout in landscape, controller back action and switching input during a prompt. Closing a panel returns control to its origin. During close-ups remove unrelated HUD clutter.

**Confirmed:** levels and XP unlock recipes and ingredients, not gacha. Level 1 begins with taffy. Level 2 reveals caramel and new ingredients quickly. Each unlock names what changed and offers a path to inspect it. A recipe unlock gives permission, not necessarily free stock. “Grandpa’s Apprentice” is an example starter title; title intervals and level cap are open.

**Discovery vs planning.** Show the full ingredient collection as entries, with locked appearances blacked out. The candy index uses circular silhouettes until unlocked. Whether to hide names is open. Equipment is different: explain what it will do before the player invests. Level-up feedback must never interrupt a timed action.

### Shared trends — confirmed display, open economics

All players on a server share the same active candies. The active feed shows only today’s selections with name, portrait and three ring segments. One yellow segment means stage 1, two orange mean stage 2, three red mean maximum. Unfilled segments stay gray. Include stage text so color is not the only signal. No price graphs or simulated stock charts.

Any tier can trend. Higher tiers should have more opportunities for strong trends, without leaving beginners with no practical decision. **Open:** duration (one or two days, occasionally longer), frequency, weighting, demand versus price, settlement time, and how a locked recipe appears in the feed. **Proposal:** hide its portrait, show level required, and test a sale-time bonus against demand-only changes separately. A business should be viable without a lucky trend.

## 6. Factory, retail and automation

### Starting kit and recipe families

**Confirmed:** one persistent personal plot, a shared starter layout, a manual Common workstation, a way to collect water, a delivery point and a retail display. Common recipes should share equipment where practical; higher tiers add capabilities rather than automatically making early equipment obsolete.

**Proposed test kit:** one occupied station position out of two, space for one future helper but none hired, a sink and container, ingredient rack, window shelf, counter, open sign and cash for several basic batches. Test five to eight batches of purchasing power before fixing dollar values. Keep ordinary shelving outside the machine cap. No employee or automatic water at spawn.

**The test kit by floor** (positions from `docs/design/tower-plan-01.png`; provisional until VS-02a):

- **Ground floor, shop:** entrance, open sign (usable from inside), window shelf behind the display glass, counter (no mandatory checkout implied), delivery point near the foot of the stairs, stairs.
- **Upper floor, workshop:** the occupied Common station (A) and the empty second position (B), helper space (empty), sink and reusable water jug, ingredient rack (optional surplus storage, never a compulsory detour).
- **Reserved, not built:** a goods-lift column on both floors, an east wing connection on the ground floor, and the volume below the ground slab for a possible basement. Underground production, wings, lifts and dumbwaiters are future upgrades, not in the trial.
- Capacity limits come from money, floor area and equipment. Inaccessible slivers (for example behind the stairs) never count as build space.

| Recipe | Proposed work sequence | Purpose |
|---|---|---|
| Taffy · level 1 | Sugar + corn syrup + manually collected water → mix, heat, cool, pull, fold, cut | Teach the physical loop and expose the cost of a trip. |
| Soft caramel · level 2 | Reuse sugar and syrup; add butter and cream → stir, cook, pour, set, cut | Reward familiarity but replace pulling with a distinct action. |

These are game abstractions. Taffy inputs are confirmed. Exact caramel inputs, recipe quantities, timing, error tolerance, quality scoring, batch size, packaging and the number of sellable units per tray remain open. The trial can announce caramel without building its entire minigame; do not imply it is playable if it is not.

**Confirmed tiers:** Common, Uncommon, Rare, Epic, Legendary. Later recipes should justify higher value through more demanding processing, equipment or logistics. Test whether a skilled taffy specialist can compete with a diverse shop. Keep progression interesting after automation by giving the owner decisions about product mix, throughput, labor and floor space.

### Construction and hiring

**Confirmed direction.** A grid with varied footprints, rotation and editing makes layout a real decision. Each floor has its own grid; the original tower stays the architectural centre through every expansion, and wings attach around it (confirmed). Preview current use, free area, station and worker limits, next price, new weekly upkeep and an image of the upgraded building. Example only: 2 → 4 stations, 1 → 2 workers. Capacity alone never promises that a particular machine fits.

**Proposed automation puzzle.** A maker operates assigned stations and delivers their finished output to a chosen nearby destination. A runner handles explicit supply and restock routes. A direct station-to-station handoff could save a runner but require a tighter layout. Separate role limits, transfer rules and travel time so we can test which constraint makes choices interesting. Roles, routes, conveyors, counts and pay are not locked.

**Example diagnosis:** the shelf is empty, the cutter is idle and a full tray blocks the cooling bench. Selecting it should say “Output rack full” and identify the rack. The owner can clear it, redirect the output or buy storage. Hiring another maker is not the answer. If testers cannot identify the blockage, fix the feedback before adding more machines.

**First upgrade candidate:** automatic water feed. Before purchase, show exactly which trip it removes. After purchase, the next compatible batch runs without fetching water. The player still has to make and stock candy. Compare trips and time saved against cost; skipping the upgrade should make sense for some strategies without making it a trap.

### Customers and other players

**Confirmed:** pedestrians move along the street, sometimes stop at the window, and may leave. Closed doors or empty shelves cannot produce sales. Visitors may study other businesses but cannot take stock, change settings, block production or cause damage. No PvP or griefing.

**Proposed:** visible production near a window increases interest, not guaranteed sales. Test with identical shops before adding a bonus. A window machine should compete with a shorter route to storage. **Open:** manual checkout, pricing freedom, queues, customer patience, decoration effects, staff after closing and what an owner does overnight. Leaderboards are deferred.

## 7. Financial risk, recovery and continuity

**Confirmed intent:** poor expansion can cost a business. Ingredients consume cash; wages, rent and upkeep create obligations. **Confirmed (tower):** the tower is inherited outright, but it stands on town-owned leased land with a weekly ground rent; upkeep is separate, grows with specific upgrades and is itemized. **Proposed:** rent falls due per seven active business days with no offline accrual. Rates are open. No charge may exist until the player gets a readable forecast, a due date, onboarding protection, and a shortfall and recovery path. In the trial, rent and upkeep are explained in dialogue only (§3 step 6). At an unpaid deadline, suspend normal operation for that owner and offer two recovery choices. Do not freeze the server.

1. **Partial liquidation.** Preview proceeds and remaining shortfall. Sell selected assets, then resume the same business if viable.
2. **Full sale.** Confirm surrender of the business, preview the actual payout and restart at the original property with retained level, XP and sale proceeds. This is not a voluntary fresh save.

**Open and blocking before economy implementation:** cash is not net worth. If cash is zero but machinery has value, selling can help; if total assets already fall short of debt, a discounted sale cannot guarantee recovery. Do not add cash to a net-worth figure that already includes it. The suggested 25% is not approved.

**Proposal to test:** trigger recovery on unpaid bills, display the shortfall, and check that the owner still has a path to another sale. A player who owes 100 and has 70 is short 30. Selling the sole workstation for 35 pays the bill but may strand them. Block that outcome or guarantee an operable starter kit and first batch after full sale. Decide debt handling, valuation basis, retained unlocks and what happens when supplies run out before a deadline. Neither recovery path should require Robux.

**Confirmed direction (14 Dec 2026), not implemented in the trial:** the initial premium store focuses on **Grandpa cosmetic skins** and **Grandpa name tag cosmetics**. Target price for a Grandpa skin: **49 Robux**, subject to final approval; name tag prices are undecided. Purchased cosmetics **belong to the player's account** and survive bankruptcy, business resets and new playthroughs. Cosmetics never grant a gameplay advantage, and no recovery path may require Robux.

**Deferred:** implementing any monetization during the vertical-slice trial, multiple paid save slots, daily rewards and any other premium item. Grandpa should be funny and lovable by default. No monetization is needed to prove the loop. No paid recipe lottery.

## 8. Vertical slice · Grandpa’s Inheritance

**Trial rule:** two weeks is a feasibility review, not a promise to finish this list. Cut breadth before quality. First review the opening through the tutorial choice; play the lesson in later increments. Each row is a separate brief, not standing authorization. Milestone numbers preserve the team’s existing shorthand.

| ID | Narrow deliverable | Demonstrate before moving on |
|---|---|---|
| VS-01 | Loading and title | First-time, returning and failed-load previews are distinct. One deliberate selection causes one transition. Back and retry work. No fake functional buttons. Stop at a safe handoff. |
| UI-01 | Interface foundation (active) | Shared typography, spacing, colour tokens, panels, buttons and focus states, icons and transitions; the VS-01 title rebuilt from them. Every later screen uses these components only. Carries the VS-01 items listed in `ROADMAP.md`. Future dialogue, world name tags and cinematic transitions must fit this system (`ROADMAP.md`). |
| VS-02a | Camera prototype (grey box, disposable) | On the real tower dimensions, a continuous two-floor interior with a walkable staircase is comfortable on phone touch first, then mouse and keyboard and gamepad, with a measured session on a real phone (v0.4). No new screens, no saving. Pass criteria in its brief. Runs after UI-01. |
| VS-02 | The starter tower and its surroundings | Exterior, ground-floor shop, staircase, upper workshop, detailed frontage and a representative surrounding Style B environment, at first-pass quality. Leaves room for what the opening needs (park benches, a navigable bench-to-plot route, cinematic sightlines); the exact environmental scope is proposed in `ROADMAP.md` and needs Stone's approval. From arrival, a new tester can identify the shop entrance and front window. Trace delivery → stairs → station and sink → stairs → shelf without obstruction. Starts only after VS-02a is approved. |
| VS-03 | Spawn, camera and minimal HUD | Owners arrive at different plots; the architecture targets eight players per server in any mix of supported devices and is tested with more than two, including a phone and a PC in the same real server (v0.4). Avatar, cash and level read cleanly; no UI traps or camera drift across target inputs, outdoors and inside the tower. Integrates the VS-02a camera. |
| VS-04 | Cinematic, wake Grandpa, follow him and choose | No gameplay without a saved profile. New Game plays the cinematic and hands over to ordinary control; the player finds, wakes and follows their own Grandpa with no automated control. Test accept, decline then reconsider, confirmed skip and returning save, and that progress follows the player between devices (v0.4). One player’s cinematic, Grandpa and dialogue never affect another. Stop at the first objective. Proposed split into smaller briefs: `ROADMAP.md`. |
| VS-05 | Ingredients only | Adjust quantity three ways; reject invalid or unaffordable orders. Double input cannot cause an accidental duplicate purchase. |
| VS-06 | Delivery, carrying and water | An order arrives at the correct plot; a visitor cannot collect it. Full storage never loses goods. Water costs time, not cash. |
| VS-07 | One complete taffy process | Guided play always reaches 100%. Repeat without guidance. Interrupt and return without another charge or duplicate output. |
| VS-08 | Tray to hotbar to shelf | Each transfer changes both ends once. A full shelf leaves the remainder accessible. |
| VS-09 | First customer | Closed and empty cases produce no sale. One valid purchase consumes stock and pays once. |
| VS-10 | XP and level 2 | A few batches reveal caramel once. Locked ingredient art stays hidden until earned. Rejoining does not repeat rewards. |
| VS-11 | One meaningful upgrade | Player predicts its effect, buys it and notices the missing chore on the next batch. |
| VS-12 | Blind playtest and regression | A new player reaches a sale, starts another batch and identifies a reason to continue without the team explaining it, on a phone as well as a PC (v0.4). |

**Outside this trial:** full town, complete recipe catalogue, advanced employees, large-scale building, final bankruptcy rules, paid features and leaderboards. A worker or a second playable recipe is a later test, not a prerequisite for the first verdict.

### Two-week review

Watch a newcomer play without coaching. Record what they did, the point of hesitation, the next thing they expected and whether they wanted another attempt. Ask “What would you change in your shop?” before suggesting upgrades. Check the actual time spent on polish, bugs and integration. Do not treat an unfinished milestone as evidence that the gameplay is fun or unfun.

- **Continue** if the director approves the visual standard, the tested interaction feels good on repeat, and a small change can be made without breaking the last checkpoint.
- **Revise** if testers know what they want but the controls, camera or instructions get in the way. Repeat the same test after one targeted change.
- **Pause** if the quality bar requires unsustainable effort or the core action remains dull after focused revisions. If only the title is ready, report presentation evidence only; the gameplay verdict is still open.

## 9. Engineering support I need throughout production

**Proposed division of work.** Claude owns gameplay rules, data integrity, integrations, diagnostics and performance. I own the interaction brief, UI hierarchy, visual direction, feel, review and playtest design. The director assigns who edits each shared screen or object before work starts. We never both edit the same implementation in parallel. The director transfers briefs and results between sessions; neither assistant should assume access to the other’s chat.

| When this work is approved | Claude supplies | Design can then evaluate |
|---|---|---|
| Opening | Safe previews for fresh, returning, interrupted and unavailable saves; clear ownership of camera and controls | Composition, transition timing, dialogue pacing and recovery |
| HUD and catalogue | Display-ready values, loading/empty/error states and reversible test balances | Long labels, locked cards, quantity controls and focus behavior |
| Manufacturing | Named action signals, adjustable timing, deterministic test batches and a safe reset | Tactile response, animation timing, audio and difficulty |
| Stock and sales | A trace of one order through delivery, batch, shelf and sale | Missing items, duplicate payouts and whether changes are visible |
| Construction and staff | Placement rejection reasons, route and blockage inspection, adjustable capacities | Whether players can fix bottlenecks without a guide |
| Economy and saves | Isolated scenarios for deadlines, recovery, reconnects and repeated actions | Fairness, lost progress and recovery without a soft lock |
| Multiplayer and scale | Tests up to the eight-player target (eight plots, eight Grandpas) with phones and PCs mixed, unauthorized visitor checks and measured cost of extra customers, employees or machines, on a real phone (v0.4) | Whether the town stays responsive on a phone while shops grow |

Keep money, ownership, stock and reward decisions authoritative and separate from visual effects. Show us how to tune values without rewriting logic. Build only what the current milestone consumes. Never claim a simulated preview proves persistence, actual hardware behavior or multiplayer correctness.

### Required return after each approved change

    Milestone and checkpoint before changes:
    What changed, where, and who owns the next edit:
    How the director can reproduce it from a clean start:
    What design can adjust without touching business logic:
    Evidence: screenshots or clip, input used, observed vs expected:
    Tests passed / failed / not run; known limitations:
    Rollback instructions and next decision needed:
    STOP — awaiting director approval.

Before editing, verify a restorable backup. After the director accepts a milestone, record the stable checkpoint, decisions and remaining defects. Do not overwrite the last good version. Fix regressions before expanding scope.

## 10. Next decisions for the director

Only the first two questions belonged in the first opening brief (VS-01, now accepted). Preserve the rest for the design interview.

1. **What does the title reveal?** Proposed: a view of the Style B candy tower, for example through its display window with Grandpa turning the sign (v0.3 caution: the title must not give away that the scruffy old man is Grandpa, or the bench reveal is spoiled); use a simpler still composition if necessary to test readability first. (VS-01 shipped a plain placeholder title; the reveal is a later design brief, and UI-01 rebuilds the title on the shared components.)
2. **What should New Game do when a run exists?** *Answered for the trial (decision 2026-12-14):* a player with a save sees only Continue; testers use preview scenarios. Never silently overwrite progress. Paid slots need no decision now.
3. **How does a station feel?** Compare a close-up physical pull against a simpler guided interaction. Decide when ordinary quality can drop.
4. **What is a tray worth?** Set pieces per tray, shelf units, packaging and checkout before balancing prices.
5. **After automation, what does the owner still love doing?** Test specialization, redesign and product discovery before expanding the catalogue.

**End of v0.1.** No implementation, publication or monetization approval is implied. The next handoff is Claude’s opening proposal plus the director’s choices, followed by a single VS-01 brief.
