# UI-01 brief · Interface foundation and opening presentation

Status: **Proposed. Consolidated implementation brief for the lead designer's independent review,
then Stone's approval.** Nothing in it is implemented. It authorizes no code, Studio action, asset
upload, place or experience setting, publishing or purchase until Stone approves it, and even then
every Studio-visible step is announced first and waits for Stone's yes (`CLAUDE.md` rule 11).

Written by Claude (lead programmer) on 2026-12-15. Design part: the lead designer's UI-01 Stage 09
handoff (15 December 2026), which supersedes earlier UI mockups and provisional notes, plus the
lead designer's consolidated UI-01 specification (§§1 to 23) where it does not conflict with Stage
09. Technical part (§§9 to 15): Claude, answering the `CLAUDE.md` brief checklist.

Brief branch: `ui01-brief` (documentation only), checkpoint tag `ui01-brief-start` on `main` at
`906e5e7`. The implementation gets its own branch and full checkpoint after approval (§14).

## 0. Inputs and their status

| Input | Status |
| --- | --- |
| Interface foundation gate (`CLAUDE.md` rule 8), screens built in code, Style B | Approved |
| VS-01 behaviour: server authority, one choice one transition, failed load never fresh, Continue only for saves, no character before handoff | Implemented (`vs01-accepted`) |
| Mobile first, cross-platform, eight owners in any supported device mix, M1 to M10 (landscape only in both rotations; Xbox and PlayStation in scope for release; provisional mobile budget; R-57 TV/controller simulation from UI-01) | Approved (MOB-01, `mob01-accepted`) |
| Stage 07 interaction and motion feel | Approved (`DECISIONS.md` 2026-12-15) |
| Stages 01 to 08 creatively accepted, including the tablet, desktop, ultrawide and navigation standards | Approved, not merged (row added on this branch from the Stage 09 handoff) |
| Everything else in this brief: font choices, minimum viewport, text sizes, scaling limits, asset strategy, module plan, new regression rows | Proposed |

Creative acceptance (how it looks, moves and feels) and engineering verification (that it works on
touch, within budget, on named devices, without regressions) are recorded separately (MOB-01 §4).

### 0.1 Conflicts resolved in favour of Stage 09 (for the lead designer to confirm)

1. **Reference G.** The consolidated specification lists a seventh reference, "Approved Stage 08.1
   landscape mobile composition". Stage 09 says to use only the five references plus Factory-B.
   This brief follows Stage 09: G is not a source. The Stage 08 composition rules are carried as
   text (§3, §7). If G exists as a file Stone wants used, it must be supplied with the others.
2. **Lettering.** `GAME_DESIGN.md` §5 still says "bold rounded lettering". Stage 09 and the
   specification §11 approve traditional serif for primary buttons and headings and clean sans for
   body. Fredoka One is superseded. `GAME_DESIGN.md` is the lead designer's document; this brief
   recommends that sentence be updated, and does not edit it.
3. **Loading copy.** VS-01 used "Getting your shop ready…". Stage 09 approves "Getting your shop
   ready." with a full stop. This brief uses the Stage 09 copy.
4. **D11 (dialogue, name tag, arrow, cinematic transitions).** Stage 09 excludes the cinematic,
   Grandpa and any gameplay HUD. Proposal: UI-01 defines tokens that those components will reuse
   (type scale, colours, panel, motion), builds none of them, and D11 is answered "a small UI-01b
   before VS-04". Needs Stone's answer (§15).

## 1. Goal and player experience

Build the reusable visual and interaction foundation of Candy Factory Owner (Vanilla Heritage over
Style B) and apply it to the accepted VS-01 opening. A player sees a covered first frame, then the
Grand Entrance, then exactly one appropriate action. Existing server authority, test saves,
character timing and handoff stay as they are. VS-02a follows UI-01.

| State | Presentation and behaviour |
| --- | --- |
| Joining or retrying | The world is covered from the first frame, including while art loads. Gold-edged cream track with a moving raspberry fill, no percentage. Caption "Getting your shop ready." No fake delay |
| Confirmed fresh | The track and caption are replaced in place by **New Game** |
| Confirmed returning | Same placement, **Continue** only |
| Retrieval failed or timed out | The entrance is dimmed and softened. Panel: heading "No Shop to Load", body "Please try again.", action **Retry** only. No dismiss, creation, write or gameplay. Repeated failure returns here. Success follows the server result and needs a fresh press |
| Request pending | Three waiting dots, repeat activation locked, button geometry unchanged. One accepted action yields one transition. Existing recovery behaviour kept |

The approved failure heading could read as "you have no save". It is kept, and comprehension is
checked in testing (§13, R-75). A failed retrieval is never treated as fresh. The known
profile-creation persistence fix stays in VS-04 (VS01-06). Cross-device persistence cannot be
certified in UI-01.

## 2. Scope

**In scope:** shared design configuration (typography, palette, spacing, component dimensions,
motion, focus); components (button family with five variants and six states, panel, medallion,
loading track, opening scene); responsive layout and safe areas for phone, tablet, desktop,
ultrawide and TV; shared focus and navigation; the VS-01 opening rebuilt from these; a
development-only component gallery; the VS-01 carry-forward items VS01-03, VS01-04 and VS01-05;
the first device check on the reference phone (MOB-01).

**Out of scope:** the opening cinematic, Grandpa, any gameplay HUD, functioning menu destinations
(Settings, Save and the other medallions do nothing outside the gallery), real saves, load
simulation tools, console enablement, purchasing, selling or upgrading systems, VS-04's
profile-creation fix, and any change to server rules or remotes.

## 3. Art direction and asset sources

Sources, in this order, plus `docs/design/style-b-factory-concept.png` (Factory-B):

| # | Reference (Stone's file name) | Use |
| --- | --- | --- |
| A | `image.webp`: exact C1 Candy Factory Owner logo | Runtime asset, never redrawn, regenerated or traced |
| B | `Candy Factory Grand Entrance Loading Screen.png` | Composition target. Contains baked-in UI: not a runtime asset as is |
| C | `Vintage confectionery button style guide.png` | Reference sheet only |
| D | `Vintage New Game Button State Sheet.png` | Reference sheet only |
| E | `Candy Factory Owner Icon Medallions.png` | Reference sheet only |

**Availability (checked 2026-12-15).** Stone supplied a folder of originals. They are now in
`docs/design/ui01/`:

| # | Repository file | Original | Size |
| --- | --- | --- | --- |
| A | `A-C1-logo.webp` | `image.webp` | 1254 × 1254, WebP with alpha |
| B | `B-grand-entrance-composite.png` | `efbe037e-…png` | 1671 × 941 (about 16:9) |
| C | `C-button-style-guide.png` | `downloa2d.png` | 1024 × 1536 |
| D | **missing** | — | — |
| E | `E-icon-medallions.png` | `download.png` (`download (1).png` is a byte-identical copy) | 1448 × 1086 |

**D, the New Game button state sheet, was not in the folder** and is still required before visual
sign-off. All five remain required for sign-off; the production sources in §4 are required before
the asset steps of implementation. Stage 07 temporary graphics are not runtime assets.

### 3.1 What the supplied references show (inspected 2026-12-15)

- **A, C1 logo: edge check run, issues flagged for Stone; no pixel changed.** Displayed over white,
  near-black, sky blue and cream grounds, and measured pixel by pixel:
  - The silhouette edge is crisp (about 6,600 partly transparent edge pixels) and showed no light
    fringe over the dark ground at the zoom inspected.
  - **The logo is not fully opaque.** Only 802 of about 910,000 visible pixels have full alpha; the
    body is at alpha 252 to 253 (about 1 % see-through). Invisible over light scenery; may slightly
    dull the logo over dark or busy grounds.
  - **Speckling in the transparent area.** About 126,000 pixels away from the silhouette carry alpha
    1 to 63 (106,000 of them alpha 1); about 19,500 of these are coloured. Faint grey marks were
    visible around the logo over white. This matches the speckling Stage 09 asked about.
  - Possible cleanup, for Stone to approve or refuse: set alpha ≤ 5 to zero outside the silhouette
    and alpha ≥ 248 to fully opaque inside it, leaving colour, shape and the edge band untouched.
    Nothing is changed without that approval.
- **B, Grand Entrance:** a composite with the logo, loading bar and caption baked in (its caption
  reads "Getting your shop ready…" with an ellipsis, not the approved full stop). It cannot be used
  at runtime. It is 1671 × 941: smaller than the reference phone's landscape screen (2556 × 1179
  pixels) and exactly 16:9, so it has no extra sky or ground for 4:3 tablets and no extra width for
  21:9 or 32:9. A clean, larger, extended scenery plate is still required (§4).
- **C, button style guide:** confirms the shared sign silhouette (scalloped, shaped ends), variant
  colours and a heavy, high-contrast transitional serif for labels. The labels are baked; the
  runtime buttons need the frames without labels (§4).
- **E, icon medallions:** confirms all twelve icons and also shows the panel language (stepped
  corners, gold edging, peppermint crest over the top edge). Icons and labels are baked on a shared
  background; runtime medallions need each icon and the frame separately, with transparency.

Composition rules (Stage 09):

- Low cobblestone approach, teal doors, red-and-cream striped awning, warm lanterns, peppermint
  ornament, right foreground lollipop and ribbon, bright sky and planting.
- C1 stays stationary on the left with a single action area immediately below. On a wide landscape
  phone the logo-and-action group is centred near the left quarter; the entrance stays readable on
  the right. Scenery and logo stay still through loading to title.
- Never stack live controls over baked labels.

Vanilla Heritage component language (Stage 09, specification §§4, 12 to 15):

- Buttons: sculpted sign silhouette with shaped ends, warm surfaces, fine dimensional trim, live
  labels. Variants: **primary** vanilla face, gold trim, deep teal label; **secondary** pale cream,
  taupe, cocoa; **confirmation** mint, gold, emerald; **destructive** blush, berry, dark raspberry;
  **special** honey, rich gold, cocoa. Active states keep the variant's identity; disabled is
  muted and inert. Destructive is never signalled by colour alone (label and icon carry it).
- Panels: stepped corners, slim gold edging, centred peppermint crest overlapping the top edge,
  deep teal serif heading, cocoa sans body, fine gold diamond divider, dimmed scene behind.
- Medallions: circular, cream ground, gold rim, dimensional icon. Stations (stand mixer),
  Furniture (upholstered chair), Property (domed candy shop), Upgrades (upward arrow), Workers
  (candy shop worker), Finances (gold coins), Tasks (clipboard and check), Inventory (wooden candy
  crate), Map (folded map and pin), Settings (teal gear), Save (teal and gold disk), System
  (peppermint candy).

## 4. Asset inventory, construction method and approvals

What each element needs, and whether code or an image draws it. "Upload" means a Roblox image
asset; every upload is announced first and waits for Stone's yes (rule 11), in the DEV
experience's ownership. No upload is authorized by this brief.

| Element | Needed source | Built as | Scaling | Notes |
| --- | --- | --- | --- | --- |
| C1 logo | Original C1 at full resolution with clean alpha (supplied 1254 × 1254 file has the issues in §3.1) | One `ImageLabel` | Uniform scale only (`ScaleType.Fit`), never stretched | Edge check over light and dark grounds before production acceptance, including the coloured speckling near the silhouette Stage 09 flags. Any cleanup is proposed to Stone first and preserves the original |
| Grand Entrance scenery | Clean scenery without baked UI or logo, wider and taller than 16:9 so tablets (4:3) gain vertical scenery and ultrawide (21:9, 32:9) gains horizontal scenery without stretching | Full-bleed `ImageLabel`(s), cover-fit around a focal point on the entrance | Uniform scale, cropped, never stretched | If only the composite exists, a clean plate must be produced by the art source, not by Claude. See §4.1 for size and tiling |
| Softened scenery (failed state) | Generated from the clean scenery as a small, blurred copy (Claude can produce it with an image tool once the original exists, as a derivative, shown to Stone first) | Second `ImageLabel`, cross-faded | Same as scenery | Roblox cannot blur 2D UI at runtime (`BlurEffect` blurs the 3D view only), so softness must be in the image. A small (about 256 px) copy upscales into a soft image cheaply |
| Button faces, trims, shadows (5 variants) | Separable control art with no labels: face, trim and shadow layers per variant, or one neutral face with variant trims | `ImageLabel` layers with 9-slice (`ScaleType.Slice`, `SliceCenter`) so labels of any length stretch only the centre | 9-slice | Shaped sign ends stay in the unscaled corners. Pressed is the same art shifted 2 units with reduced shadow; disabled is a muted tint; hover is a slight brightness lift. Live `TextLabel` on top |
| Focus outline | Ring art following the sign silhouette: teal stroke, ivory gap | `SelectionImageObject`, 9-slice | 9-slice | Independent of the invisible hit padding (§8.4) |
| Panel body, crest, divider | Separable panel art: stepped-corner body, gold edge, peppermint crest, diamond divider | 9-slice body, crest and divider as fixed images | 9-slice body | Heading and body are live text |
| Loading track | Track with gold edge, raspberry fill | Code (`UICorner`, `UIStroke`, `UIGradient`) first; image only if code cannot match the reference's dimensional gold | Stretch along X | No percentage. The fill moves by tween |
| Waiting dots | None | Code (three small circles) | — | Animated in sequence; static under reduced motion (§6.5) |
| Medallions (12) | Separate transparent icon art and a medallion frame | Frame image plus icon image from one sprite sheet (`ImageRectOffset` and `ImageRectSize`) | Uniform | Shown only in the development gallery in UI-01 |

The documentation read does not say whether 9-slice works inside a sprite-sheet rectangle. If it
does not, buttons and panels use one image per layer instead of a shared sheet (a few more
textures, same memory). This is tested at the first asset step.

### 4.1 Image size, memory and loading

- **Size limit: unverified.** Roblox's texture page states support up to 4096 × 4096 for textures
  and that the engine loads lower-quality versions first and raises quality to suit the device
  (<https://create.roblox.com/docs/art/modeling/texture-specifications>). No page read states the
  limit for 2D UI images. `HANDOFF.md` already lists this as untested. **Proposal:** one announced
  test upload of a large scenery image before final art, then measure what the client actually
  displays. If UI images are capped below the scenery's needs, the scenery is split into tiles
  (for example two or three side by side).
- **Memory (estimate, not measured).** Uncompressed RGBA is 4 bytes per pixel: a 2048 × 1024 image
  is 8 MiB, a 1024 × 1024 image 4 MiB. Estimated opening set: scenery 8 to 16 MiB, logo 2 to 4 MiB,
  control sheet 4 MiB, softened scenery under 0.5 MiB; medallion sheet 4 MiB only when the gallery
  is open. Roughly 15 to 25 MiB of texture memory at most, against the provisional 900 MB minimum-
  phone total. The real figure is measured (R-46, empty-place memory floor) and replaces this
  estimate.
- **Loading.** The cover never waits for images: a flat sky-and-cream ground covers the first frame,
  and images fade in as they arrive (`ContentProvider:PreloadAsync`, which yields;
  <https://create.roblox.com/docs/reference/engine/classes/ContentProvider>). If an image fails to
  load, the flat ground and live text stay, and the opening works in full (R-78). No asset is
  loaded twice: every image id lives in one asset map.

### 4.2 Assets and approvals needed

1. The missing original D (New Game state sheet) in `docs/design/ui01/` (Stone); A, B, C and E are there.
2. Production sources: original C1 with alpha; clean, extended scenery; separable button, panel,
   crest, divider, focus-ring and medallion art (Stone, from the art source).
3. Stone's decision on any C1 edge cleanup, after the light-and-dark check.
4. One announced test upload (size limit), then the production uploads, each announced (rule 11).

## 5. Shared design configuration

One design-owned configuration module, read by every component; nothing else hard-codes a colour,
size, font or timing. Later screens reuse it.

| Group | Contents | Values |
| --- | --- | --- |
| Palette | Named colours: vanilla, ivory, cream, deep teal, raspberry, gold, caramel, cocoa, and each variant's face, trim and label; overlay dim | Sampled from the originals once supplied; provisional values until then |
| Typography | Families and weights per role; minimum and maximum sizes per role | §5.1 |
| Spacing | 4-unit base grid; action gap 8; panel padding; safe margins | Logical units |
| Components | Minimum hit areas: primary 180 × 56, secondary 140 × 48, medallion 56 × 56, close and utility 48 × 48; gap 8 | Stage 09, logical units after scaling |
| Motion | Press 90 ms inset; hover about 130 ms lift; panel entrance 200 ms rising 8 units; exit fade 160 ms (candidate); loading-to-title cross-fade | Stage 07; secondary timings are tuning values |
| Focus | Ring colour teal, gap ivory, thickness, corner shape per component | Stage 09 |
| Layout | Baseline canvas, scale limits, TV margin | §7 (proposals) |

### 5.1 Typography proposal (exact choices confirmed at the font gate)

Roblox does not allow importing fonts; built-in families and Creator Store fonts are available
(<https://create.roblox.com/docs/projects/assets>, <https://create.roblox.com/docs/reference/engine/enums/Font>).

| Role | Proposed | Alternatives considered |
| --- | --- | --- |
| Primary buttons and headings (serif) | **Merriweather**, Bold or heavier, built for screen reading at small sizes | Garamond (more vintage, thinner at 22 units on a phone); Bodoni (hairlines break up on low-density screens); Fondamento (calligraphic, poor legibility); Grenze Gotisch (blackletter, rejected); Creator Store serifs, reviewed at the gate with their licence terms |
| Body, captions, utility labels (sans) | **Builder Sans** (Medium, Bold), Roblox's own family, also used in Roblox's text-size examples | Source Sans Pro, Gotham/Montserrat, Nunito |

**Font gate.** The first implementation step renders these candidates in the development gallery
(§6.6) at the proposed minimum sizes on the smallest supported viewport and on the reference phone,
over the scenery and on the panel, with long labels. The screenshots go to the lead designer and
Stone, who pick the exact families before any component is styled further. The match to the
reference lettering is a visual judgement, not something Claude claims.

## 6. Components

All components are built in code (rule 8), from the configuration in §5, with live labels.

### 6.1 Button

- One button type with five variants and the states default, hover, pressed, focused, disabled and
  waiting. Changing state never changes the button's size or position, or its neighbours'.
- **Structure.** An invisible hit area (the interactive object) contains the visual sign. The hit
  area may extend beyond the sign to reach the minimum size, but never overlaps another button's
  hit area; the 8-unit gap is measured between hit areas. Measured bounds are recorded by a test
  (R-62).
- **Press.** Immediate feedback on touch down or mouse down: a 90 ms inset (shift down 2 units,
  shadow reduced). Activation happens on release inside. Dragging off cancels: the inset releases
  and nothing activates. Hit areas never move during a press.
- **Implementation of press.** Visual state follows `GuiObject.GuiState` (Idle, Hover, Press,
  NonInteractable; <https://create.roblox.com/docs/reference/engine/enums/GuiState>), so touch,
  mouse and gamepad share one visual path. Activation uses `GuiButton.Activated`. Roblox's reference
  does not document whether `Activated` is cancelled when the finger leaves before release, so the
  first implementation step tests it on touch and mouse (R-63). If it is not cancelled, the button
  tracks its own press (the one `InputObject` that began it) and activates only if that input ends
  inside the hit area.
- **Duplicate protection.** A button follows one press at a time; a second finger, a held key, a
  key repeat or a change of input device during a press never activates it. After any screen
  change a held input must be released and pressed again (keeps R-19, R-20).
- **Hover** lifts gently on pointer devices only, and is never required.
- **Waiting** shows three dots in place of the label, keeps the variant's colours, keeps the exact
  geometry, and refuses activation until the server answers.
- **Disabled** is muted and inert (`Interactable` false), and is never focusable.
- **Long labels.** The 9-slice centre stretches up to a maximum width; beyond it the label wraps to
  two lines at the same size, and only then shrinks, never below the role's minimum size (R-66).

### 6.2 Panel

Stepped-corner body, slim gold edge, crest overlapping the top edge, heading, divider, body,
action area, background dim, focus management (§8), responsive size, entrance 200 ms rising 8
units and exit fade (160 ms candidate). The failed-load dialog is its first production use; it has
no close control and Back does not dismiss it.

### 6.3 Medallion

Gold rim, cream ground, dimensional icon from the sprite sheet; hover, press, focus, selected and
disabled feedback; minimum 56 × 56. The asset map links the twelve names to their sheet cells.
No medallion does anything in UI-01 outside the gallery.

### 6.4 Loading track and opening scene

- Loading track: cream track with gold edge and a raspberry fill moving across it (indeterminate).
  Its tween is started when the track is shown, cancelled when it is hidden (not hidden while
  running: VS01-03), restarted only on Retry, and destroyed at handoff.
- Opening scene: flat ground, then scenery and logo as they load; stationary through loading and
  title. Dim and softened variant for the failed state.

### 6.5 Motion

A small motion helper runs every tween, tracks it per object, cancels a conflicting tween before
starting a new one, and stops all of a screen's tweens when it is hidden. Under reduced motion
(`GuiService.ReducedMotionEnabled`, <https://create.roblox.com/docs/reference/engine/classes/GuiService>)
travel and repeated effects are removed: panels and screens fade only, the loading fill is replaced
by a gently pulsing or static fill (to be agreed in the gallery), waiting dots are static, and the
press inset stays (clear feedback). A valid server action is never delayed to finish an animation.

### 6.6 Development gallery

A development-only screen showing every button variant in every state, long labels, panels, all
twelve medallions at use size, the loading track, font candidates and the focus ring. It is built
only when `RunService:IsStudio()` is true **and** a development flag is set (proposed: a
`ShowGallery` attribute, default false, on a Rojo-created `ReplicatedStorage.DevFlags`
configuration). Outside Studio the code never builds it, so normal players can never see it. It
opens over the opening without changing the opening's state.

## 7. Layout, safe areas and scaling

- **Two layers.** Full-bleed art in a `ScreenGui` that ignores insets; interactive content in a
  `ScreenGui` using `ScreenInsets = CoreUISafeInsets`, which keeps controls clear of device
  cutouts on either side and of Roblox's top-bar buttons
  (<https://create.roblox.com/docs/reference/engine/enums/ScreenInsets>,
  `GuiService:GetInsetArea`). The temporary handoff text sits inside the safe layer.
- **Orientation.** `StarterGui.ScreenOrientation = LandscapeSensor` set in the Rojo project
  (<https://create.roblox.com/docs/reference/engine/enums/ScreenOrientation>). The docs do not
  describe the values; both rotations are verified on the reference phone (R-67).
- **One logical canvas.** Components are laid out in logical units and a `UIScale` maps them to the
  screen. Proposed baseline **640 × 360 landscape** usable area. Scale = the smaller of (safe width
  / 640, safe height / 360), with limits:
  - **Minimum scale 1.0 on phones:** components are never shrunk below their logical size. On the
    smallest supported phone (proposed: about 667 × 375 points, iPhone SE class, plus the smallest
    Android in the Device Simulator) the safe area still holds the 640 × 360 canvas.
  - **Physical size argument (to verify on hardware):** Roblox UI units on phones are device points,
    so a 56-unit primary button is about 56 points tall, close to 9 mm on an iPhone, above the 44-point
    minimum Apple recommends for touch targets. The reference-phone check measures this (R-61).
  - **Desktop cap:** proposed maximum scale 1.5, so controls never grow oversized on large monitors.
  - **TV:** when `GuiService.ViewportDisplaySize` is Large (most TVs,
    <https://create.roblox.com/docs/production/publishing/console-guidelines>), proposed scale 1.5 to
    2.0, a 5 % margin on every edge for TV-safe area (Roblox's page gives no number; 5 % is the
    common title-safe convention, to be confirmed on hardware), and text at least the TV minimum.
  - Targets are never shrunk to make a layout fit. If a layout does not fit, the layout changes.
- **Proposed minimum text sizes at scale 1.0:** primary action 22, dialog heading 24, body and
  loading caption 16, supporting labels 14 (logical units). Proposals, not yet validated; checked at
  the font gate and on the reference phone.
- **Composition by aspect ratio.** The logo-and-action group anchors to the left of the safe area,
  centred near the left quarter on wide phones, with the action within reach of the left thumb in
  two-handed landscape. The scenery covers the screen around a focal point on the entrance: 4:3
  tablets reveal more vertical scenery; 16:9 and 16:10 desktops keep the reference composition;
  21:9 and 32:9 ultrawide extend scenery sideways while the logo group and entrance stay inside a
  central region (proposed: at most 16:9 wide for interactive content). Requires the extended
  scenery of §4. Nothing is stretched.

Test sizes: small landscape phones, modern wide phones, cutouts on either side, 4:3 tablet, 16:9,
16:10, 21:9, 32:9, and TV with controller (R-67 to R-70, R-57).

## 8. Input, focus and navigation

### 8.1 Inputs

- Touch, mouse, keyboard and gamepad. Touch leads design and acceptance (MOB-01). Nothing requires
  hover.
- Keyboard: Tab and Shift+Tab move focus; arrow keys navigate; Return activates. Gamepad: D-pad and
  left stick navigate; A/Cross confirms; B/Circle goes back only where dismissal is allowed (never
  on the title or the failed-load panel).
- Input through the existing Input Action System context (`TitleController`'s `OpeningContext`,
  moved into the shared navigation module). Chat input that is captured is ignored (keeps R-30).
- Prompts follow `UserInputService.PreferredInput` (KeyboardAndMouse, Gamepad, Touch;
  <https://create.roblox.com/docs/reference/engine/enums/PreferredInput>) and show device-appropriate
  glyphs (Xbox or PlayStation). Changing input never activates anything.

### 8.2 Focus

- Once the valid primary action is ready, it is focused once (gamepad and keyboard). Focus moves
  only between visible, interactable controls; it is never stranded on a hidden one.
- A modal panel keeps focus inside itself while open and restores the previous selection when a
  normal panel closes. The failed-load panel has no dismissal.

### 8.3 VS01-05: the initial `SelectedObject` warnings

VS-01 retried setting `GuiService.SelectedObject` because the engine refused the first attempts
right after joining ("Setting GuiService.SelectedObject to invalid GuiObject"), and a refused call
froze its thread. Roblox's reference does not document when a selection is refused. Plan:

1. Diagnose first, in Studio, with logging only: at each attempt record whether the target is
   visible, `Selectable`, a descendant of `PlayerGui`, has a non-zero `AbsoluteSize`, whether its
   `ScreenGui` is enabled, and whether `GuiService.GuiNavigationEnabled` is on. The VS-01 report's
   hypothesis is that the first attempts happen before the cover's layout is computed.
2. Replace the 25-try loop with one shared focus routine that selects only when those conditions
   hold, waiting on their change signals rather than a timer, and never from inside a deferred loop.
3. Pass when no warning is printed in 20 consecutive joins with a gamepad (R-64). The finding is
   written into the report.

### 8.4 Focus outline

The outline is the button's `SelectionImageObject`: a 9-slice ring in the sign's shape (teal,
ivory gap), positioned relative to the visual sign, not to the invisible hit area. The hit area is
therefore unchanged by focus, and the outline never claims a larger target than the real one.
Focus is visible only with keyboard or gamepad.

## 9. Technical design: mapping to existing modules

### 9.1 Reused unchanged (boundaries preserved)

| Module | Role in UI-01 |
| --- | --- |
| `OpeningService` | Unchanged. Still the only place opening decisions are made; spawns the character at handoff |
| `OpeningStates` | Unchanged. Phases, validation, replies, duplicate handling |
| `Remotes` | Unchanged. `OpeningRequest` and `OpeningState` only; no new remote |
| `SaveGateway` | Unchanged. No writes from UI-01 |
| `Environment` | Unchanged. Scenarios `fresh`, `returning`, `failedLoad`, `slowLoad` reused for every check |

### 9.2 Changed

| Module | Change |
| --- | --- |
| `LoadingCover` (`src/first`) | Builds the cover from the interface modules: flat ground on the first frame, scene and logo as they load, loading track and caption in the safe layer; preloads opening images. Still removes Roblox's default loading screen and still hands its `ScreenGui` to `TitleController` |
| `TitleController` (`src/client/Opening`) | Keeps its job (render server replies, send the one request, hold the camera). Its placeholder screens, `TEXT`/`COLORS`, focus loop and input context are replaced by the shared components, configuration and navigation. Failed state becomes the panel. Pending becomes the waiting state. Implements the `LoadingStarted` rule (§9.4) |
| `OpeningSignals` | Same five signals and API. Header documents the exactly-once rule for `LoadingStarted` |
| `default.project.json` | `StarterGui.ScreenOrientation = LandscapeSensor`; `ReplicatedStorage.DevFlags` with `ShowGallery = false` |
| `selene.toml` / tests | Unchanged unless a new pure module needs a test entry |

### 9.3 Added (proposed names)

The interface modules live in ReplicatedFirst so the first-frame cover can use them (a
ReplicatedFirst script cannot rely on ReplicatedStorage being replicated yet). Client scripts
require them from there.

| Module | Runs on | Responsible for |
| --- | --- | --- |
| `src/first/Interface/Theme.luau` | Client (pure data) | Design-owned configuration (§5) |
| `src/first/Interface/AssetMap.luau` | Client (pure data) | Every image id, sheet cell and slice centre; nothing else names an asset |
| `src/first/Interface/Layout.luau` | Client | Safe layers, scale computation and limits, TV detection, re-layout on viewport and inset changes (event driven, no per-frame work) |
| `src/first/Interface/Motion.luau` | Client | Tween ownership, cancel and stop-on-hide, reduced motion |
| `src/first/Interface/Button.luau` | Client | Button family (§6.1) |
| `src/first/Interface/Panel.luau` | Client | Panel (§6.2) |
| `src/first/Interface/Medallion.luau` | Client | Medallion (§6.3) |
| `src/first/Interface/LoadingTrack.luau` | Client | Loading track (§6.4) |
| `src/first/Interface/Navigation.luau` | Client | Input context, focus, modal trap, focus restore, input-change handling, held-input rule (§8) |
| `src/first/Interface/LayoutMath.luau` | Shared pure logic | Scale, clamp, safe-area and hit-gap arithmetic; unit-tested with Lune |
| `src/client/Interface/Gallery.client.luau` | Client (Studio only) | Development gallery (§6.6) |

Dependencies point one way: opening scripts → interface modules → `Theme`/`AssetMap`. Interface
modules require nothing from the opening and nothing from the server. No loop is created.

### 9.4 VS01-04: `LoadingStarted` exactly once per attempt

Today `LoadingStarted` fires only when a server reply moves the client into `loading`, so a fast
initial load (first reply already `title`) never fires it. Rule:

- **Initial attempt:** `TitleController` fires `LoadingStarted` once when it takes over the cover,
  before rendering the first reply, whatever that reply's phase is. The server started that attempt
  at join; the cover has been showing it.
- **Retry attempt:** fires once when the accepted `retryLoad` reply puts the client into `loading`.
  The server always answers an accepted retry with a `loading` reply before the result
  (`OpeningStates`), and replies to one player arrive in order, so this is reliable.
- **Never twice:** the client counts attempts; a repeated or older reply (the `sync` reply, a
  duplicate push) cannot fire it again.
- **Alternative rejected:** adding an attempt number to every server reply. It would work, but
  changes the shared state module and the message shape for a presentation concern that the client
  can settle alone.

R-71 tests fast load, slow load, failed load, Retry success and repeated Retry.

### 9.5 Server and client (checklist item 5)

The server decides everything it decides today (profile state, which action is valid, accepting a
request, spawning the character). The client only shows and requests: it draws the states, sends
`titleChoice` or `retryLoad` with a request id, and shows the waiting state until the server
answers. No presentation behaviour adds server traffic. Touch alone completes every opening path;
keyboard and mouse, gamepad and controller-only (TV) complete the same paths.

## 10. Brief checklist (technical section)

1. **Reuse.** `OpeningService`, `OpeningStates`, `Remotes`, `SaveGateway`, `Environment` unchanged;
   `LoadingCover`, `TitleController`, `OpeningSignals` extended (§9). Input Action System and
   `PreferredInput`, already used by `TitleController`, become the shared navigation module.
2. **Modules.** Added and changed as in §9.2 and §9.3. `MODULE_REGISTRY.md` updated in the same
   branch (rule 12), including its "Known gaps" line about the first design-owned config module.
3. **Duplication and dependencies.** No second state machine: the client keeps rendering server
   replies only. No second input context: the opening's context moves into `Navigation`. One asset
   map, one configuration. No server-only code reachable from the client; no shared module touches
   server services. ReplicatedFirst modules require nothing outside ReplicatedFirst.
4. **Regression risk.** Highest: duplicate activation through the new button press path; focus
   changes breaking held-input protection (R-19, R-20); first-frame cover regressing (R-40, R-17);
   chat Enter selecting (R-30). Rerun R-01 to R-04, R-10 to R-20, R-30. R-18's expected result
   changes from "…" to three waiting dots, with the same protection (no second request until the
   server answers).
5. **Server and client.** §9.5.
6. **Scale note.** §11.
7. **Verification.** §12 and §13.

## 11. Scale note (eight owners, any supported device mix)

- **Server memory and CPU:** unchanged. UI-01 adds no server code, remote or request. Eight players
  cost what VS-01 costs today.
- **Network:** unchanged per player (one `sync`, one choice or retry, the state pushes). Images load
  from Roblox's content delivery, per client, once.
- **Save requests:** none.
- **Client frame time:** event-driven layout (viewport and inset change signals), no per-frame
  polling; tweens exist only while their screen is visible and are cancelled on hide; one
  transparency overlay for the dim, not stacked layers. Transition frame time on the reference
  phone is measured (R-46), not estimated.
- **Client memory:** estimated 15 to 25 MiB of textures for the opening (§4.1, estimate); measured
  as the empty-place memory floor on the reference phone (R-46).
- **Approach chosen:** code-drawn components over a few 9-sliced, shared images; one configuration.
  **Alternatives rejected:** one flat image per button and state (many textures, baked labels,
  forbidden by Stage 09); pure code with no images (cannot reach the sculpted, dimensional
  reference; fidelity reduction needs Stone's approval); runtime UI blur (not available for 2D UI).
- **Measurements this milestone takes (MOB-01 schedule):** on the reference phone, touch-only
  completion, measured target and text sizes, transition frame time, empty-place memory floor, R-40
  slow-motion join recording. Minimum-class: not verified unless a device is available. Console
  hardware: none; R-57 is simulation only.
- **Sources:** Roblox docs cited inline; `docs/ARCHITECTURE.md` (mobile budget, performance
  schedule).

## 12. Implementation order and gates

1. **Checkpoint** (§14). Diagnose VS01-05 with logging only.
2. **Foundation without final art:** `Theme`, `AssetMap` (placeholder ids), `LayoutMath` with tests,
   `Layout`, `Motion`, `Navigation`, `Button`, `Panel`, `LoadingTrack`, `Medallion`, gallery. Grey
   stand-in art clearly marked.
3. **Font gate:** gallery screenshots at minimum sizes on the smallest viewport and reference phone;
   lead designer and Stone choose families.
4. **Opening rebuilt** on the foundation (still stand-in art): every state, VS01-03, VS01-04,
   VS01-05; full regression rerun.
5. **Asset gate:** originals and sources supplied; C1 edge check reported to Stone; announced test
   upload; production uploads (each announced).
6. **Final art in, device checks** on the reference phone; layout matrix; report.

Stages 2 to 4 need no upload, so engineering can proceed while art sources are gathered. Visual
sign-off cannot happen before stage 6.

## 13. Verification

### 13.1 Existing rows rerun

R-01 to R-04 (automated); R-10 to R-20 (Studio); R-30 (Stone, manual). Their procedures stay as in
`REGRESSION_TESTS.md`. R-18's expected result is updated to three dots. Forgery rejection (R-11,
R-12), zero writes on failed retrieval (R-12), slow load (R-13), spam (R-14), independent clients
(R-16) and nothing moving behind the title (R-17) must all still pass. MOB-01 rows run for the
first time: R-40 (attempted with slow-motion join recording), R-41 (reference phone), R-44, R-45,
R-46, R-57 (simulation).

### 13.2 New rows (added to `REGRESSION_TESTS.md` in the implementation branch, with evidence)

| ID | Check | Layer |
| --- | --- | --- |
| R-60 | Every component state in the gallery matches the references (visual review against A to E) | Visual review |
| R-61 | Measured hit areas and text sizes meet the minimums on the smallest viewport and reference phone | Studio, device |
| R-62 | No two hit areas overlap; 8-unit gap between actions; focus never changes hit bounds | Automated (`LayoutMath`), Studio |
| R-63 | Touch and mouse: press shows the inset at once; release inside activates; drag off cancels | Studio, device |
| R-64 | Gamepad: valid action focused once; no `SelectedObject` warning in 20 joins; focus never stranded | Studio |
| R-65 | Mixed inputs: switching input mid-screen or mid-press never activates; prompts follow the device | Studio, device |
| R-66 | Long labels wrap before shrinking and never go below the minimum text size | Studio |
| R-67 | Both landscape rotations with the cutout on either side; nothing interactive in unsafe areas | Device Simulator, device |
| R-68 | Tablet 4:3 and desktop 16:9, 16:10: composition preserved; scale cap respected | Studio |
| R-69 | Ultrawide 21:9, 32:9: scenery extends, interactive region stays central, nothing stretched | Studio |
| R-70 | TV layout: margins, text size, obvious focus, controller only (extends R-57) | Studio (simulation) |
| R-71 | `LoadingStarted` fires exactly once per attempt: fast, slow, failed, Retry success, repeated Retry; no duplicate from server replies | Studio (log) |
| R-72 | No hidden animation: no tween running on a hidden screen; loading tween restarts only on Retry; all disposed at handoff | Studio (instrumented) |
| R-73 | Transitions: loading to title replaced in place; panel entrance and exit; logo and scenery stationary | Studio, visual review |
| R-74 | Reduced motion: no travel or repeated effects; press feedback kept | Studio |
| R-75 | Failed-load comprehension: testers read "No Shop to Load" correctly as a temporary failure | Playtest (lead designer) |
| R-76 | Waiting and disabled states keep geometry and identity; disabled cannot activate or take focus | Studio |
| R-77 | Repeated openings (rejoin ten times): no accumulating connections, instances or tweens | Studio (counts) |
| R-78 | Images unavailable or slow: flat ground and live text; the opening completes | Studio (asset ids blanked) |
| R-79 | First frame shows only the cover (R-40 evidence) | Device recording |

### 13.3 Evidence

Captures of loading, fresh, returning, failed, pending and recovery; every button family and state;
long labels; reduced motion; medallions; both landscape rotations; phone, tablet, desktop,
ultrawide and TV/controller. Each capture is labelled simulation (Studio, Device Simulator,
controller emulator) or hardware (reference phone). Untested cases, unavailable minimum-class or
console hardware, and the eight-owner mixed-device test (tracked separately under MOB-01; a solo
phone test cannot certify live cross-play) are listed explicitly. The lead designer reviews the
diff and evidence independently; Stone decides acceptance.

## 14. Checkpoint, backup, rollback and expected diff

- **Checkpoint before implementation:** tag `ui01-start` on `main`, plus a local place snapshot
  `backups/UI01-start.rbxl` (Studio: File > Download a Copy). Downloading the copy shows in Studio,
  so it is announced first and waits for Stone's yes (rule 11).
- **Branch:** `ui01-foundation`.
- **Expected diff:** about eleven new modules (§9.3), three changed scripts, `default.project.json`,
  one Lune spec for `LayoutMath`, `MODULE_REGISTRY.md`, `REGRESSION_TESTS.md`, the UI-01 report,
  `DEV_LOG.md`. No server file changes.
- **Studio-visible steps (each announced, then a yes):** place snapshot; Rojo sync of the branch;
  the test upload and production uploads; the Studio save to the DEV experience needed for the
  reference-phone session.
- **Rollback:** checkout `ui01-start`, resync with Rojo, restore `backups/UI01-start.rbxl` if the
  place changed. Uploaded images stay in the account but are unused.

## 15. Open items

### 15.1 Stone's decisions

1. Approve this brief (after the lead designer's review).
2. D11: dialogue, name tag, arrow and cinematic-transition components in a small UI-01b before
   VS-04 (recommended), or inside UI-01.
3. Reference G: confirm it is not a source (§0.1).
4. C1 edge cleanup: approve or refuse the alpha cleanup proposed in §3.1 (the check found a slightly translucent body and faint speckling).
5. Font families, at the font gate.
6. Proposed layout numbers: 640 × 360 baseline, minimum scale 1.0 on phones, desktop cap 1.5, TV
   scale and 5 % margin, minimum text sizes. Confirmed or revised from the evidence at the gate.
7. The development gallery switch (§6.6).

### 15.2 Unavailable assets

Original D (New Game state sheet); a fully opaque, speckle-free C1 or Stone's approval of the cleanup in §3.1; clean extended scenery; separable button,
panel, crest, divider, focus-ring and medallion art. Visual sign-off waits for them; engineering
stages 1 to 4 do not.

### 15.3 Engineering risks

| Risk | Mitigation |
| --- | --- |
| UI image size limit lower than the scenery needs | Test upload first; tile the scenery |
| 9-slice inside sprite sheets unsupported | One image per layer |
| `Activated` not cancelled on drag-off | Own press tracking (§6.1) |
| `SelectedObject` refusal cause not found | Keep a single bounded, signal-driven retry and document it; no frozen threads |
| `LandscapeSensor` behaviour undocumented | Verify both rotations on the reference phone |
| `GuiService.ReducedMotionEnabled` is listed as hidden in the reference | Confirm it is readable from a client script at stage 2; if not, a reduced-motion option waits for a settings screen and the gallery tests the reduced path by a development switch |
| Merriweather or Builder Sans not matching the reference closely enough | Creator Store fonts at the gate; fidelity trade-offs go to Stone |
| No minimum-class or console hardware | Reported as not verified; R-57 and R-70 are simulation only |
| ReplicatedFirst size slowing the first frame | Interface modules are small code; images are never in ReplicatedFirst and never block the cover |

## Sources

Stage 09 handoff (lead designer, 15 December 2026) and the lead designer's consolidated UI-01
specification; `CLAUDE.md`; `docs/DECISIONS.md`; `docs/ARCHITECTURE.md` (mobile budget, performance
schedule); `docs/MODULE_REGISTRY.md`; `docs/REGRESSION_TESTS.md`; `docs/reports/VS-01-implementation-report.md`
(VS01-03 to VS01-06); `docs/briefs/MOB-01-mobile-first.md`.
Roblox: [Texture specifications](https://create.roblox.com/docs/art/modeling/texture-specifications),
[9-slice](https://create.roblox.com/docs/ui/9-slice),
[ImageLabel](https://create.roblox.com/docs/reference/engine/classes/ImageLabel),
[ScreenGui](https://create.roblox.com/docs/reference/engine/classes/ScreenGui),
[ScreenInsets](https://create.roblox.com/docs/reference/engine/enums/ScreenInsets),
[ScreenOrientation](https://create.roblox.com/docs/reference/engine/enums/ScreenOrientation),
[GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService),
[GuiObject](https://create.roblox.com/docs/reference/engine/classes/GuiObject),
[GuiState](https://create.roblox.com/docs/reference/engine/enums/GuiState),
[GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton),
[Font](https://create.roblox.com/docs/reference/engine/enums/Font),
[Assets](https://create.roblox.com/docs/projects/assets),
[Input and PreferredInput](https://create.roblox.com/docs/input),
[ContentProvider](https://create.roblox.com/docs/reference/engine/classes/ContentProvider),
[ReplicatedFirst](https://create.roblox.com/docs/reference/engine/classes/ReplicatedFirst),
[Console guidelines](https://create.roblox.com/docs/production/publishing/console-guidelines),
[Adaptive design](https://create.roblox.com/docs/production/publishing/adaptive-design)
(all read 2026-12-15). Not found in Roblox's documentation and therefore verified during
implementation: the UI image size limit, `Activated` cancellation on drag-off, the cause of
`SelectedObject` refusals, `LandscapeSensor`'s rotation behaviour, numeric TV-safe margins and
touch-target sizes. Apple's 44-point minimum touch target is from Apple's Human Interface Guidelines.
