# Touch HUD reference-parity specification (Android)

Status: **reference-parity specification (Task 1.1) with Phase 2 implementation
record**. Sections §1–§7 describe the browser reference and the
verified-1.9.7.20.J514 offset policy; the implementation notes and §8 mapping
record what shipped in Phase 2 (`ControlsView.java`/`TouchState`, local icon
pack, direct menus, optional pad toggle) and what remains for on-device Task
4.2. Game art stays local-only (see the art boundary below). Related docs:
[`docs/touch-hud.md`](touch-hud.md),
[`docs/steam-cloud-menu.md`](steam-cloud-menu.md) (Cloud menu and
[no-adb mobile runbook](steam-cloud-menu.md#6-no-adb-mobile-only-runbook)) and
[`docs/steam-achievements.md`](steam-achievements.md).

Sources (read-only, pinned the-browsing-of-isaac checkout):

- `scripts/recomp/web/touch_controls.mjs` — pointer handling, HUD layout,
  sticks, item bar, direct menus, BACK sticker, portrait pad.
- `scripts/recomp/web/touch_game.mjs` — read-only guest views, menu/pause
  cursors, options, twin roles, haptics.
- `scripts/recomp/web/touch_input.mjs` — 8-way/4-way stick sectors, frame-paced
  key chords, twin action bindings.
- `scripts/recomp/assets/page_assets.py` (`build_hud`, `card_fronts`,
  `_paper_mark`) — HUD icon atlas, pocket frames, card fronts, marks, charge bar.
- `logs/browsing-readme.md`, `logs/browsing-touch-survey.md` — reference notes
  and measured layout summary for this repo.

Pinned reference identity for every line citation below: this repository's
`src/upstream/` copy of `chiikabu/the-browsing-of-isaac` (identical to
`build/isaac-work/upstream/`), commit
`22be498c60aad2f8abcf010cd408422385fb58a3` — `touch_controls.mjs` 1075 lines,
`touch_game.mjs` 214 lines, `touch_input.mjs` 160 lines, `page_assets.py`
668 lines. Do not cite line numbers from any other checkout.

Target payload: Repentance+ **1.9.7.20.J514** (unpacked PE sha256
`b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`).
Current baseline: `docs/touch-hud.md` and
`android/java/org/tboi/recomp/ControlsView.java` (Phase 2/3 implementation;
the Task 1.1 notes below originally inspected PR #21).

Coordinate model: game picture is **480×270 game px** (rendered to 960×540).
Game/HUD geometry below is in game px, mapped through the letterboxed viewport.
Gesture constants in the browser reference are **CSS px**; Android converts
them through display density in `TouchState` (`density`-scaled css px), verified
by `scripts/test_touch_state.mjs`.

Art boundary: every atlas/sheet in §2 is derived at build/runtime **only from
the user's own local game payload**. No game art, extracted atlas, or
game-derived binary data is committed to this repository or packaged into the
APK. Where the payload does not provide art, the HUD must fall back to vector
panels/text badges.

---

## 1. Floating sticks

Derived from `scripts/recomp/web/touch_controls.mjs` and
`scripts/recomp/web/touch_input.mjs`.

### 1.1 Constants (reference CSS px / ms)

| Constant | Value | Meaning |
|---|---|---|
| `STICK_RADIUS` | 52 css px | base to rim (full push) |
| `TAP_SLOP` | 14 css px | travel before a tap becomes a drag |
| `HOLD_MS` | 450 ms | press duration that counts as a hold |
| `SWIPE_STEP` | 34 css px | menu swipe step |
| `FINGER` | 40 css px | row pitch below which rows are two-tap |
| `RELAND_MS` | 1200 ms | fire-stick base reuse window |
| `PAD_REPEAT` | `[380, 130]` ms | portrait menu pad initial/repeat delay |
| base clamp margin | `STICK_RADIUS + 8` = 60 css px | base stays inside screen |
| reland radius | `STICK_RADIUS × 1.25` = 65 css px | thumb near previous fire base |

### 1.2 Appearance and lifecycle

- **No idle circles in landscape.** A stick appears only where a thumb lands
  in game mode and fades/is hidden on lift (`showStick(stick, false)` clears the
  shown state). There is no permanent left/right circle overlay.
- **Look (reference CSS):** base is a 104 css px circle (r = 52) with
  `rgba(0,0,0,.16)` fill and a 2 px `rgba(255,255,255,.22)` ring; the knob is a
  44 css px circle (r ≈ 0.42·r) with `rgba(255,255,255,.26)` fill and a 1 px
  `rgba(0,0,0,.22)` outline. Held opacity is 1; the lift fade is 200 ms
  (`FADE_MS`, `.touch-stick` transition .2s). Android mirrors this in
  `drawStick` (`stickBase`/`stickEdge` paints: `0x29000000`, `0x42FFFFFF`,
  `0x38FFFFFF`, `0x38000000`) and scales by density.
- **Touch half selection:** a non-HUD touch in game mode chooses the left stick
  if `clientX < innerWidth / 2`, otherwise the right stick. If that stick is
  already owned by another pointer, the other stick is tried; if both are busy
  the new pointer is ignored (no click-through to a stick).
- **Base under the thumb:** the base is placed at the touch point clamped
  inside `[margin, innerWidth − margin] × [y0, innerHeight − margin]`. In
  portrait the top bound is the bottom of the picture plus
  `STICK_RADIUS × 0.6` (~31.2 css px), so sticks live in the deck under the
  picture and touches **inside the picture** in portrait are ignored
  (`startStick` drops the pointer when portrait and `cy < picture bottom`).
- **Rim-drag base:** while dragging, if thumb distance `length > STICK_RADIUS`,
  the base is dragged behind the thumb by `(length − STICK_RADIUS)` (clamped to
  screen), keeping the rim one radius away so turning around is always one
  radius of travel. The knob follows the clamped vector; `stick.x/stick.y` are
  `dx/STICK_RADIUS`, `dy/STICK_RADIUS` in `[-1, 1]`.
- **Knob/vector:** knob offset is the clamped `(dx, dy)`; vector is recomputed
  after any base drag.
- **Lift:** clear the pointer, zero the vector, record `last = {base, time}`,
  reset the direction latch, release the stick's owned keys, then hide (landscape)
  or return to rest (portrait).
- **Fire-stick reland:** `relandBase` only applies to the **fire/right** stick:
  if the last lift was ≤ 1200 ms ago and the new touch lands ≤ 65 css px from
  the previous base, that previous base is reused (`placeStick(again.x, again.y)`)
  instead of the clamped touch point. The move stick always starts a fresh base
  under the thumb. Resting sticks are **not** steering origins.
- **Portrait rest:** in game mode when portrait, both sticks rest under the
  picture: `x = innerWidth × 0.27` (move) / `0.73` (fire),
  `y = min(innerHeight − STICK_RADIUS − 36, max(below + STICK_RADIUS + 40, deckTop + deckH × 0.64))`,
  where `below` is the item-bar bottom when the bar is shown, else the picture
  bottom. A lifted stick returns to this rest position. Landscape has no
  resting sticks.

### 1.3 Direction semantics

`createStickDirection` uses a sector table with hysteresis (degrees) so a thumb
does not flick between neighbours.

| Stick | Sectors | Sector keys (clockwise from +x / right; y down) | Enter deadzone | Release deadzone | Boundary hold |
|---|---|---|---|---|---|
| Move (left) | 8 × 45° | `d`, `d+s`, `s`, `a+s`, `a`, `a+w`, `w`, `d+w` | 0.25 | 0.20 | 6° |
| Fire/aim (right) | 4 × 90° | `right`, `down`, `left`, `up` | 0.12 | 0.09 | 8° |

- A latched sector is kept until the angle leaves its half-width plus `hold`
  degrees; otherwise the nearest sector is selected by `round(angle / width)`.
- Returning inside the release radius clears the sector (`[]`), so a thumb
  brought back near centre stops Isaac rather than walking slowly.
- Fire has exactly four directions (`right/down/left/up`): never two fire keys
  at once, and a diagonal thumb fires the nearest quarter sector.
- The older `stickKeys()` helper (0.18 deadzone, `Math.SQRT2 − 1` axis-ratio
  test for 22.5° diagonal boundaries) is not used by `createTouchControls`;
  parity should use the latched sector tables above.
- **Icon press to stick:** if a touch that hit a tap/hold-only HUD/bar item
  moves beyond `TAP_SLOP` before its hold timer fires and has no `down`
  behaviour, the pending press is cancelled and converted into a stick started
  at the original press point (`pointer.sx, sy`). The conversion requires
  `!pointer.does.down`; icons whose `behaviour()` has an immediate `down`
  (active, bomb, map, and the twin mark while `twinRole() === 'freeze'`) do
  not convert.

### 1.4 Mode and visibility rules

- Touching the game is only `'game'` mode while a run is running (or holding
  `game` through a room transition when the previous mode was `game`), not
  paused/dead, not blocked, and the document/page is visible and focused.
- HUD bar, marks and item hotspots are shown only when
  `mode === 'game' && !cinematic` (game's own full-screen moments — boss VS
  card, trapdoor fall, nightmare — draw no HUD).
- Menus, pause and death papers use direct menu handling instead of sticks.

**Open (Task 4.2):** the Android implementation converts CSS-px constants
through display density in `TouchState`/`ControlsView` (`density`-scaled css
px) and verifies the math in `scripts/test_touch_state.mjs`; the manifest still
locks landscape (`IsaacActivity` requests sensor landscape), so portrait
rest/pad behavior remains reference-only pending the product decision. Floating
sticks, rim drag, reland, sector latching and icon-to-stick conversion are
implemented in Phase 2.

---

## 2. HUD hotspots, item bar, and icon atlas

### 2.1 HUD hit geometry (`hudLayout`)

`HUD OFFSET` is the game's option `o`, clamped to `[0, 1]` (reference default
on the web page is 1). With `right = 480 − 20o`, `top = 12o`, `left = 20o`:

| Region | Formula (game px) | At `o = 1` (x..x+w, y..y+h) | At `o = 0` |
|---|---|---|---|
| minimap | `x=right−66, y=top, w=66+20o, h=56` | 394..480 × 12..68 | 414..480 × 0..56 |
| pause paper | `x=map.x−29, y=top+1, w=26, h=25` | 365..391 × 13..38 | 385..411 × 1..26 |
| twin mark | `x=map.x−57, y=top+1, w=26, h=25` | 337..363 × 13..38 | 357..383 × 1..26 |
| active item | `x=max(0, left−12), y=top, w=52, h=40` | 8..60 × 12..52 | 0..52 × 0..40 |
| trinket | `x=left+4, y=270−16o−44, w=56, h=44+16o` | 24..80 × 210..270 | 4..60 × 226..270 |
| pocket/card/pill | `x=480−16o−56, y=270−6o−50, w=56+16o, h=50+6o` | 408..480 × 214..270 | 424..480 × 220..270 |

Measured art bounds at `o = 1`: minimap 400..452 × 14..50 (recorded in
`logs/browsing-touch-survey.md`); active item 28..56 × 14..44 with Schoolbag's
second item 12..26, trinket 48..64 × 236..252, and pocket items
418..462 × 226..258 (from the `touch_controls.mjs` `hudLayout` comment,
~lines 45-48, not the survey). Hit boxes are generous and move inward with the
HUD offset like the game's own HUD.

- Pause/twin paper marks are drawn at **half** their 52×49 sprite size:
  **26×25 game px**. The marks sheet is drawn 1:1 at 2× canvas resolution;
  pressed state shifts the mark down 2 canvas px (1 game px).
- **Small-mark thumb growth:** pause/twin marks expand their hit region to
  44 css px wide (or tall, whichever is smaller): per mark
  `grow = max(4, (44 / scale − min(w, h)) / 2)` game px; when several match,
  the nearest mark centre wins.
- Other hotspot padding: minimap `inside(..., 4)` game px; active, trinket and
  pocket boxes hit at their exact layout bounds (marks and map checked first).
- **Priority:** pause/twin marks → minimap → active item → trinket → pocket.
  Active and pocket corner hotspots are **disabled when twins are present**
  (the corner cannot name which brother); trinket still works (reads either of
  the main player's two trinkets). Hotspots only exist while the HUD is shown.
- The HUD overlay canvas covers only the marks bounds (not a transparent
  full-frame layer), and is hidden when marks are not shown; this avoids a
  full-screen compositor blend.

### 2.2 Hotspot actions

| Hotspot | On press | On lift | Notes |
|---|---|---|---|
| active | `press(owner, 'space', control=false)` (held until lift) | release | twins use `twinAction(who, 'item')` — §4 |
| pocket | — | tap (`quick`) or hold (`hold`): tap = `tap(owner, 'q')`, hold = `setKeys(owner, ['ctrl'])` | twins use `twinAction(who, 'pocket')` |
| trinket | — | tap = `tap(owner, 'ctrl')`, hold = `setKeys(owner, ['ctrl'])` | works with either trinket slot |
| swap-active / swap-pocket badge | — | tap = `tap(owner, 'ctrl')` | badges only |
| bomb (bar) | `tap(owner, 'e')` on touch down | — | immediate |
| pause paper | — | `tap(owner, 'escape')` | |
| map | `setKeys(owner, ['tab'])` on down | tap toggles latched `tab` (`touch:map`); hold keeps `tab` only while held; a hold while latched clears the latch | `quick` = lift < 450 ms and not held |
| twin mark | freeze: `setKeys(owner, ['ctrl'])`; switch: tap `ctrl` | release | §4 |

`quick` for hold/tap distinction is duration `< HOLD_MS` and `!pointer.held`.
Holding a hold-capable hotspot fires at 450 ms, marks `held`, and vibrates 20 ms;
a normal hotspot press vibrates 10 ms. A hold gesture does not also fire `tap`.

### 2.3 Item bar: slots and ordering (`planBar`)

Bar is drawn in game px at `BAR_K = 4` canvas scale; **slot width `SLOT = 44`,
slot height `SLOT_H = 36`, badge size `BADGE = 16`**. `planBar` returns items
with `x = slot × 44`, `y = 0`; badges are 16×16 and overlap their parent slot's
corner rather than consuming a full slot.

**Single player order:**

1. active item (`player.actives[0]`), if present;
2. swap-active badge at the **left** corner of the active slot, offset
   `x = slot×44 + 1`, if `player.actives[1]` exists and not twins;
3. pocket slot (`player.pockets[0]`) if it has `id > 0` or kind is
   `POCKET_ACTIVE` — shown only when a non-active pocket has an item, or for
   `POCKET_ACTIVE` when the matching active slot exists (`player.actives[2]`
   for pocket slot 0; the pocket item itself is a placeholder and the HUD
   draws that active item);
4. swap-pocket badge at the **right** corner of the pocket slot, offset
   `x = slot×44 + (44 − 16 − 1) = +27`, if `player.pockets[1]` is shown, not
   twins, and active slot `player.actives[3]` exists when kind is
   `POCKET_ACTIVE`;
5. bomb slot if `player.bombs > 0 || player.goldenBomb`.

**Twins order (Jacob + Esau, when players[0] is Jacob and an Esau player is
found):**

- No swap badges at all and no separate bomb after each player.
- Jacob's slots: active (if present), pocket (if shown).
- Esau's block begins with the **shared bomb slot**, placed only if
  `players[0].bombs > 0 || players[0].goldenBomb` (Jacob's counters; the bar
  names `player = list[0]`, and bomb count/golden come from Jacob). Then Esau's
  active (if present) and pocket (if shown). Result order:
  `Jacob active, Jacob pocket, bomb, Esau active, Esau pocket`.
- `who` is `'jacob'` for index 0 and `'esau'` for index 1; `planBar()` emits
  no trinket slots for any bar, single or twins (trinkets are HUD-corner
  hotspots only).
- The Phase 2 implementation confirms the shared-bomb rule from the reference:
  the twins bomb slot is shown when `players[0]` (Jacob's) bombs > 0 or golden
  flag is set, and placed before Esau's slots; a golden flag only on Esau does
  not light the slot. This preserves the reference quirk rather than
  inventing different behavior.

**Slot art/layout inside the 44×36 cell:**

- Pressed feedback: the pressed slot (kind + `who` if any) is drawn **1 game
  px lower**.
- 32×32 art is vertically centred at `item.y + down + (36 − 32) / 2 = +2`.
- **Active:** `fraction = clamp(charge / max, 0, 1)` when `max > 0`; `null`
  for no active/max ≤ 0. `charged = fraction !== null && !special`. Icon x =
  `item.x + (44 − (charged ? 42 : 32)) / 2`; collectible 32×32 at x; if charged
  the charge bar is drawn at `x + 30`, same `cy`.
- **Charge bar:** source spec `size [16, 32]`, `pivot [8, 16]`; empty cell
  `[0, 0]`, full cell `[16, 0]`. Fill is bottom-up `round(26 × fraction)` px
  inside the 26-px well (source rows 3..28): draw empty 16×32, then the full
  strip slice of height `fill` at destination `y + 29 − fill`. Overlay (max
  notches) drawn when the active item's exact `max` is in
  `{1,2,3,4,5,6,8,12}` and the item is **not timed**; overlay cells:
  `1→[48,32]`, `2→[32,32]`, `3→[16,32]`, `4→[0,32]`, `5→[64,0]`,
  `6→[48,0]`, `8→[64,32]`, `12→[32,0]`. Special/timed items with no max hide
  the bar.
- **Pocket slot:** if the pocket slot holds a pocket active (kind 2), draw
  the collectible from `player.actives[2]` at 32×32. This is the only 32×32
  pocket slot: `player.actives[3]` is drawn only in the 16×16 swap-pocket
  badge below, and `pockets[1]` is the 16×16 swap-pocket badge, not a second
  32×32 slot. Otherwise:
  - held **card face** when `size ≥ 24`, kind ≠ pill, and `fronts.cards[id]`
    exists: crop from `hud-cardfronts.png` at 1.5× its 16×24 crop (→ 24×36),
    centred in the slot;
  - otherwise use the pocket table: pills table for kind pill (0), cards table
    for card/rune (1), fallback `cards['1']` (card id 1, THE_FOOL — the shared
    card-back HUD frame, not a "?" card; the `"?"`/`qcard` alias refers to id
    48 `Q_CARD` → Mystery Card face, `page_assets.py:291`), drawn at 32×32.
- **Bomb slot:** use `goldenBomb` cell when `player.goldenBomb` and the
  spec provides it, else the normal bomb pickup cell. Draw the pickup frame
  centred at `x = item.x + (44 − sw) / 2`, same `cy`. Count string is
  `padStart(2, '0')` of `min(99, bombs)`, drawn at
  `x + 26 − round(textWidth(count) / 2), cy + 17` (the bomb pickup occupies
  6..26 × 8..30 of its 32×32 cell, so the count overlaps its lower right).
  Numbers use the HUD BMFont: white glyphs with the font's black edge; missing
  glyph advances 4 game px.
- **Swap-active badge:** 16×16 collectible icon from `player.actives[1]` at
  `item.x`, `item.y + down`.
- **Swap-pocket badge:** 16×16 pocket icon at `item.x`, `item.y + down`; if
  pocket active, draw the collectible from `player.actives[3]`; otherwise the
  pocket table at size 16 (card fronts are not used at badge size because
  `16 < 24`).

**Bar placement:**

- Landscape: `barScale = stageScale` (`stage css width / 480`); horizontally
  centred on the stage; top at `stageBottom − (plan.height + 2) × scale`, so
  the bar has height `plan.height × scale` and its bottom edge sits at
  `stageBottom − 2 × scale` (2 game px above the picture bottom, sitting over
  the bottom wall).
- Portrait: `barScale = clamp(min(innerWidth / 260, deckHeight / 140), 1.4, 2.4)`;
  centred in the deck under the picture; top at
  `deckTop + clamp(deckH × 0.04, 8, 24)` css px.
- Bar is hidden when art is not ready, there are no items, or the HUD is not
  shown. Draw refresh key includes item identities/charges/kinds, bombs and
  golden flags, both active ids, pressed set, scale, orientation, mode and
  cinematic flag.

**Bar hit testing (`barHit`):** only when visible; badges are tested **first**
with padding `max(4, 16 − 4 × scale) / 2` css px, then normal slots with
padding `max(4, 16 − 4 × scale)` css px. Untouched bar hits nothing.

### 2.4 Icon atlas and sheets (`build_hud`)

Art is resolved from the user's payload archives in the engine mount order:
`afterbirthp.a`, `afterbirth.a`, `graphics.a`, `config.a`, `fonts.a`,
`animations.a` (the first archive containing a key wins). The reference
`build_hud` requires `items.xml`, `pocketitems.xml` and `entities2.xml`; if
those read as missing it returns empty (art unavailable → fallback), while a
missing required HUD file is a build error. The hardened local generator added
in Task 1.3 (`8e7358d`, `scripts/make_hud_assets.py`) treats any missing or
unreadable required input (including those XMLs) as a non-zero
`make_hud_assets:` build error.

Source files copied/generated (never committed):

| Output | Source in payload | Format/geometry |
|---|---|---|
| `hud-actives.png` | `items.xml` `<active gfx=...>` under `(gfxroot or gfx/items/)/collectibles/` | 16 columns × 32×32 cells; rows = ceil(n/16); each icon cropped to first 32×32; cells keyed by item id; `hud.json` cell `32` and per-id `{at, max}` where `max` comes from `maxcharges` (informational only). The web reference reads live max/timed/special charge info from its 1.9.7.17 ItemConfig (`touch_game.mjs:84-98`), not from ActiveItemDesc; the Android 1.9.7.20 target reads max charge from ActiveItemDesc `+0x1c` per §7.1 |
| `hud-pocket.png` | `resources/gfx/ui/ui_cardspills.png` | raw sheet; frames are 6-int `[x,y,w,h,pivot_x,pivot_y]` from each pocket item's `HUD` animation on that sheet (`_anm2_hud_frame`; `hud.json` stores all six) |
| `hud-bombs.png` | entities `5.40.1` (bomb) and `5.40.4` (golden bomb), `Idle` frame sheet | 64×32: bomb cell `[0,0,min(w,32),min(h,32)]`, golden cell `[32,0,...]` |
| `hud-chargebar.png` | `resources/gfx/ui/ui_chargebar.png` | raw charge-bar sheet; spec cells below |
| `hud-cardfronts.png` | `gfx/ui/ui_cardfronts.png` + `ui_cardfronts.anm2` | required; raw sheet + per-card crop `[x,y,w,h]`; per-card crops must cover ALL card fronts in the payload (card faces are not optional) |
| `hud-marks.png` | `gfx/ui/pausescreen.png` + `gfx/ui/backselectwidget.png` | generated glyph marks and trimmed BACK sticker; 208×96 sheet |
| `hud-font.fnt` / `hud-font_0.png` | `resources/font/pftempestasevencondensed.fnt` + `_0.png` | BMFont glyph atlas for item counts |
| `hud.json` | generated manifest | format `"isaac-touch-hud-2"` |

**Completeness requirement:** the generated pack must cover complete sets from
the user-owned payload: ALL active-item icons from `items.xml`
(`hud-actives.png`), bomb + golden bomb cells (`hud-bombs.png`), and ALL card
fronts (`hud-cardfronts.png` + `hud.json` `fronts` map). A missing asset entry
is a build error. Task 1.3 (`8e7358d`) implements this generator; outputs go
to ignored `android/build/hud-assets` (never committed, never packed into the
APK). The runtime loader and vector fallback shipped in Phase 2 (see below).

Data details:

- **Pocket cards/runes:** entities id `"5"`, variant `"300"`, subtype =
  `pockets.xml` `pickup`, anm2path in `entities2.xml`; read the first visible
  frame of animation `HUD` on the layer whose sheet is `ui_cardspills.png`.
  Entries from `<card>`/`<rune>` with `id` and `pickup`.
- **Pills:** entities id `"5"`, variant `"70"`, subtype = pill colour from
  `1..14` and `2049..2062` (28 colours) → same `HUD` frame on
  `ui_cardspills.png`.
- **Card fronts:** `ui_cardfronts.anm2` animation names `^\d+_…` matched to
  `pockets.xml` `<card name>` string keys using two normalizations:
  - card name key: strip `#`, lowercase, strip `_name`/`_r`, strip leading
    `the_`/`a_`, remove underscores, alias `qcard → mysterycard`;
  - animation key: lowercase, strip leading digits + underscore, strip leading
    `the`.
  When no exact key matches, a prefix-match fallback applies; the `len(f) >= 6`
  predicate applies to the animation key only, not the card-name key
  (`page_assets.py:304`). ALL card fronts present in the payload
  (`gfx/ui/ui_cardfronts.png` + `ui_cardfronts.anm2`) must be extracted and
  included: card faces are **not** optional, and nothing may be silently
  omitted. A card that has a front animation in the payload but is missing
  from the generated pack is a build error; runes/souls with no front
  animation are reported in the build summary (not treated as an error, not
  silently skipped).
- **Bombs:** read entity variants `5.40.1` and `5.40.4`, first visible `Idle`
  frame, crop the top-left 32×32.
- **Marks:** `PAPER_MARKS`: `pause` crop `(245, 168, 52, 49)` (KICK) and
  `twin` crop `(245, 103, 52, 49)` (INVITE) from `pausescreen.png`. Check the
  paper face colour `(199,178,154)` at `(w//2, h//3)`; erase the word pixels
  (rows 4..39, columns 5..w−6; Python `range(5, w - 5)`) by replacing only
  fully opaque pixels (`alpha == 255`) whose RGB != `(0,0,0)` with paper
  (`page_assets.py:258-262`); pure-black and non-opaque pixels are preserved
  (the reference cleanup keeps 23 opaque pure-black border pixels at x 45–46,
  y 4–19). Draw a replace glyph in ink
  `(54,47,45)`: pause = two vertical bars spanning x 16..21 and 28..33,
  y 11..29 (6 px wide each, face centre 25,20); twin = two ellipses spanning
  (12,14)–(24,26) and (26,14)–(38,26).
  Put pause at cell `[0,0,52,49]`, twin at `[56,0,52,49]`, BACK at
  `[112,0,w,h]`.
  BACK comes from `backselectwidget.png` crop `(0, 0, 96, 96)` trimmed to its
  non-transparent bounding box (`back.width/height`).
- **Charge bar spec:** `"size":[16,32],"pivot":[8,16],"empty":[0,0],
  "full":[16,0]`, overlays map above; sheet `hud-chargebar.png`.
- **`hud.json` shape:** `actives {sheet, cell, items:{id:{at,max}}}`,
  `pocket {sheet, cards, pills, fronts {sheet, cards}}`,
  `bombs {sheet, bomb, goldenBomb}`, `marks {sheet, pause, twin, back}`,
  `chargebar {...}`, `font {fnt, png}`.

**Android implementation (generator in Task 1.3, runtime loader shipped in
Phase 2):** resolve these only from the user's local game payload, never
committed or packed. `scripts/make_hud_assets.py` reads the payload archive
names/resource keys above into ignored `android/build/hud-assets`, and
`scripts/device-install.sh` pushes the pack to app-internal
`files/game/hud-assets`. `ControlsView.ensureHudAssets()` calls
`HudAssets.load()` once at construction; it requires format `isaac-touch-hud-2`
and all sheets plus the BMFont to exist, decode and parse (all-or-nothing).
When loaded, the HUD uses the pack for active-item icons and swap badges,
pocket card fronts/frames and pill frames, bomb/golden-bomb art, pause/twin/
BACK marks, charge-bar cells and the BMFont bomb count; per-art guards fall
back to vector drawing when a cell or icon is missing. If the pack is absent,
invalid, or decoding fails, the game stays playable with the vector fallback
(panels/labels/shape icons for slots and HUD controls, no crash), logs
`[touch] HUD asset pack unavailable at files/game/hud-assets; using vector
fallback` once. The reference's `backOn()` requires `art.ready &&
hud.marks.back`, so with missing payload art the reference shows **no** BACK
sticker; when art is unavailable, Android's vector fallback draws a corner
`< BACK` sticker with the same placement, hit box and Escape action as §3.4
(an Android vector-fallback divergence from the art-dependent reference),
while two-finger tap remains active. Android system-back handling is still not
implemented. Do not copy any art into the repo for tests.

---

## 3. Menus and papers

### 3.1 Mode and routing

- `mode` is `off | game | menu`: unavailable → `off`; paused or all players
  dead → `menu`; running (or preserving `game` through a room transition) →
  `game`; otherwise `menu`.
- In `menu`, pointer down is classified in this order: BACK sticker (only when
  it is the first pointer) → portrait pad (only when first pointer) → menu
  pointer. A menu pointer stores an anchor at press; its tap is evaluated at
  the **press point**.
- In `game`, pointer down checks item-bar hit, then HUD hotspot (unless
  cinematic), otherwise starts a stick.
- A page hook (`onMenuTap(gx, gy, startX, startY)`) runs before the engine
  `menuTap`; returning `'keyboard'` summons the seed keyboard; truthy consumes
  the tap. A page menu whose `state.menu` is a string falls through to generic
  confirm.

### 3.2 Row tap rules: select vs confirm

Constants: `FINGER = 40` css px; row-walk `limit = 14` presses; walk retry wait
= 10 native frames; confirm guard after paper appears = 32 frames; after
cursor moved = 12 frames.

- `rowTapConfirms(target, cursor, pitchCss)` is true when
  `target === cursor` **or** `pitchCss ≥ 40 css px` (the stage-scaled row
  pitch in CSS px; `pitchCss = pitchGamePx × stageScale`).
- Rows with pitch **closer than 40 css px**: first tap selects/lands the cursor
  on the row (no confirm), a second tap on the already-selected row confirms.
- Rows at least 40 css px apart: one tap walks to the row and confirms.
- Walk sequence: send the movement key needed (up/down/left/right), reading
  the game's cursor after each press. The next key is sent as soon as the game
  cursor changes; while the cursor is unchanged, the walker retries after
  `nav.wait = frame + 10` (a 10-frame retry wait, `touch_controls.mjs:561`
  `stepWalk`). Abort when `keyFor` returns nothing, or when the next key is the
  opposite of the last key (cursor skipped the target, e.g. disabled
  `CONTINUE`) — stop where the game put the cursor. Confirm once
  cursor === target after settle guards.
- A tap between rows does nothing where `nearestRow(rows, gy, reach)` returns
  `−1`; reach is in game px (15 for main menu, 13 for pause paper).
- `confirm()` waits for paper settle then sends the confirm key (`enter`)
  without moving the cursor.

**Implemented:** Android derives the stage scale from the letterboxed picture
width vs the drawable (`stageScaleCss` in `ControlsView.java`) and the harness
uses the same CSS-px stage-scale conversion (`scripts/test_touch_state.mjs`).

### 3.3 Swipe

- From the menu pointer anchor, when `max(|dx|, |dy|) ≥ 34 css px`: mark
  swiped, cancel any walk, emit one direction key on the dominant axis:
  `dx < 0 → 'right'`, `dx > 0 → 'left'`, `dy < 0 → 'down'`, `dy > 0 → 'up'`;
  reset the anchor to the current point so another 34 px steps again.
- If a page hook consumes the swipe at the start point (scrollable paper),
  emit no key. Swiped pointers never count as taps.

### 3.4 BACK: sticker, corner tap, two-finger tap, Android back

- **Sticker screens:** `BACK_SCREENS = {GAME(3), CHARACTER(5), CHALLENGES(7),
  STATS(9), OPTIONS(10), MODS(16), ONLINE(19)}`. Shown in menu mode when not
  running, not a cutscene, and either `state.menu === 'edit-file'` or the
  screen is in `BACK_SCREENS` and `state.menu` is not a string. Not shown on
  TITLE (nowhere to go) or SAVES (the file screen draws its own BACK paper).
- **Art dependency and Android fallback:** the reference's `backOn()` requires
  `art.ready && hud.marks.back`; with missing payload art the reference shows
  **no** sticker. When art is unavailable, Android's vector fallback draws a
  corner `< BACK` sticker with the same placement, hit box and Escape action as
  below (an Android vector-fallback divergence from the art-dependent
  reference), while two-finger tap remains active; Android system back is not
  wired yet.
- Placement: landscape `x = stage.x + 6 × scale`, `y = stage.y + 6 × scale`,
  `w = max(52, (source width / 2) × scale)`, height preserves the trimmed
  aspect. Portrait: `w = clamp(60, innerWidth × 0.18, 84)` css px, `x = 12`,
  `y = pictureBottom + 12` (in the deck). Hit padding 10 css px; press slides
  the sticker down 2 px; action = Escape; a press released off the sticker is
  cancelled.
- **Two-finger tap:** if the second pointer touches down and lifts without
  moving in `< 400 ms`, emit Escape and cancel any walk.
- **Android back:** the browser reference arms a history entry when in game, in
  a non-title menu, or paused-in-run; popstate emits Escape. Android system
  back dispatch is **not wired yet**: `ControlsView`/`IsaacActivity` do not map
  `KEYCODE_BACK`/predictive back to Escape, so the Activity's default back
  behavior remains in force until a later task defines the Activity-level
  dispatcher. Touch users have the BACK sticker and two-finger tap.

### 3.5 Per-screen layouts (game px, 480×270 picture)

Screen ids from `touch_game.mjs`: TITLE 1, SAVES 2, GAME 3, CHARACTER 5,
CHALLENGES 7, STATS 9, OPTIONS 10, MODS 16, ONLINE 19.

| Screen | Tap geometry and action |
|---|---|
| **Title (1)** | Any tap confirms (`enter`). No BACK. |
| **File select / SAVES (2)** | Hit priority: BACK paper `{x:0,y:200,w:76,h:70}` → Escape; SELECT paper `{x:392,y:192,w:88,h:78}` → confirm (`enter`); file columns `[35..160)`, `[175..305)`, `[318..445)` for y `25..215`; EDIT FILE strip `x 110..360, y 222..268` → target 3. Walk cursor keys: target 3 → `down`; current cursor 3 → `up`; current < target → `right`; else `left`; confirm `enter`. |
| **Main menu / GAME (3)** | Rows y = `68, 90, 113, 136, 158, 180` (22 px pitch; NEW RUN … OPTIONS) in x `120..345`, y `40..215`; nearest row within 15 px; `chooseRow` pitch 22 game px (confirm threshold via `22 × scale ≥ 40`); MODS paper `x 330..465, y 150..210` → `Tab`. **Precedence:** the MODS paper is checked **before** row walking, so the overlap x `330..345`, y `150..210` sends `Tab`, not a row walk (`touch_controls.mjs:598-599`). |
| **Options (10)** | Only x `120..365`; scroll `= (menu.viewY finite ? viewY : −1080) + 1080`; row `= round((gy − 72 − scroll) / 20)`; valid rows `0..22` (23 rows, 20 px pitch). If row ≠ options cursor: walk up/down to row, no confirm. If row = cursor: row 0 (`CONTROLS`) confirms; other rows send `left` when `gx < 262`, else `right`. |
| **MODS (16)** | Tab paper `x 270..415, gy < 80` → `Tab` (PRESS TAB TO ENABLE MODS). List paper `x 70..320, y 20..240` → confirm (`enter` on the game's current cursor, which swipe moves). **Precedence:** the Tab paper is checked **before** the list paper, so the overlap x `270..320`, y `20..80` sends `Tab` (`touch_controls.mjs:616-617`). No per-row direct hit geometry in the reference. |
| **Character select (5)** | Seed entry open: tap `x 140..320, gy < 140` re-summons keyboard, any other tap sends Escape. Seed name paper `x 340..475, y 30..105` → `Tab` then focus the hidden input (keyboard must open inside the user tap). Difficulty column `x 350..480, y 112..200`: `target = clamp(round((gy − 136) / 21), 0, 3)` (rows start y=136, 21 px pitch); walk difficulty up/down only, no confirm. Lower-left `gx < 120, gy ≥ 205` → Escape. Centre confirm `x 205..275, y 60..175` → confirm (`enter`). Left arrow `x 120..205, y 40..200` → `left`; right arrow `x 275..350, y 40..200` → `right`. |
| **Challenges (7), Stats (9), Online (19)** | No specialised geometry in `touch_controls.mjs`: taps fall through to generic confirm (`enter`), swipes send arrows, BACK sticker is shown. **Open (Task 4.2):** if parity demands row tapping on the challenges/stats/
online papers, measure their row boxes and extend the harness; do not invent
geometry. They currently fall back to generic confirm (`enter`). |
| **Pause paper, state 1** | Rows (bottom-centre) y = `188, 208, 226, 245` (OPTIONS, MY STUFF!, RESUME GAME, EXIT GAME), 19 px pitch; nearest within 13 px; `chooseRow` pitch 19 game px. A tap well clear of the paper (`gx < 140` or `gx ≥ 365` or `gy < 150`) → Escape (resumes); near margin x `140..165` or `340..365` does nothing; rows live x `165..340`. If the pause state cannot be read, the tap sends confirm (reference fallback `confirm()`). |
| **Pause options, state 2** | A tap outside the paper (`gx < 105` or `gx ≥ 380`) → Escape (back to pause paper); `gx` in `105..135` or `350..380` does nothing; usable x `135..350`. Row `= round((gy − 72 − pause.optionsScroll) / 23)` (23 px pitch); `row < 0` does nothing. If row ≠ options cursor: walk up/down to row, no confirm. If row = cursor: row 0 (`CHANGE CONTROLLER`) confirms; other rows send `left` if `gx < 262`, else `right`. Other pause states (`state !== 1 && !== 2`) → Escape. |
| **Cutscene** | A tap emits `enter` to skip (before page hook and menu tap). No HUD hotspots or bar are active during a cinematic. |
| **Mod browser / page papers** | Handled by `onMenuTap` page hooks (e.g. Mods browser, EDIT FILE), which may return `'keyboard'` or consume the tap; otherwise page-string menus fall through to confirm. Not specified further here. |

**Transitions:** `viewSettled` (`menu.viewY === lastViewY`, set in `refresh()`)
is consulted only inside `menuTap` (~line 582), after the paused/running
branches and the `state.menu` string check. While false, `menuTap` returns
`true` (tap swallowed) for any tap that reaches that line: page-string menus
and `state.running` returned false earlier and reach generic confirm, cutscene
taps and page `onMenuTap` hooks run before `menuTap`, and pause-paper taps
(`pauseTap`) are not gated. Swipes (`swipe`, ~lines 956-965) emit their
direction key immediately with no `viewSettled` check, and row walks
(`stepWalk`, ~lines 550-569) pace by `nav.wait = frame + 10` regardless of
settle. Confirm is delayed 32 frames after a screen/paper change and 12 frames
after cursor movement.

**Portrait menu pad** (reference behavior, if portrait is enabled): a circular
pad in the deck under the picture (`padHome`, ~lines 723-727): returns `null`
when `deckH < STICK_RADIUS × 2 + 60` (164 css px); otherwise centre
`x = innerWidth / 2`,
`y = max(deckTop + STICK_RADIUS + 30, min(innerHeight − STICK_RADIUS − 36, deckTop + deckH × 0.5))`,
with hit radius 1.7 × 52 = 88.4 css px. Holding steers the game cursor (deadzone
0.4, release 0.3, hold 10°; initial repeat 380 ms, subsequent 130 ms) by
emitting direction keys; a press that neither moves nor exceeds 450 ms
confirms. Hidden for cutscenes, mod browser and seed entry. The Android
manifest/Activity still locks sensor landscape; portrait support remains the
portrait support decision (Task 4.2; landscape-only for now).

---

## 4. Second character / twins semantics

The browser reference reads all players from the game vector and exposes
`who` for twin actors. Player type ids in the reference build:
`PLAYER_FORGOTTEN = 16`, `PLAYER_SOUL = 17`, `PLAYER_JACOB = 19`,
`PLAYER_ESAU = 20`. These are game enum IDs, not memory offsets; Task 1.2
(`3f4cbe2`) left them reference-derived/unverified on 1.9.7.20 (see §4.1,
§7.2). Pocket item kinds: `POCKET_PILL = 0`, `POCKET_CARD = 1`,
`POCKET_ACTIVE = 2`.

### 4.1 Twin role mark (`twinRole`)

- Main player is Jacob → role **`freeze`**.
- Main player is Forgotten or Soul → role **`switch`**.
- Otherwise no twin mark.
- The twin mark sits immediately left of the pause paper (see §2.1) and is
  drawn only in game mode, not cinematic, when art is ready. It is tapped as
  the `twin` hotspot:
  - `freeze` (Jacob/Esau): press-and-hold emits `ctrl` for as long as the
    pointer is held (released on lift/cancel);
  - `switch` (Forgotten/Soul): tap emits `ctrl`.
- Task 1.2 (`3f4cbe2`) re-checked the 1.9.7.20 PE: `0x0043a333` and
  `0x005d9893` reach `Player+0x13c0` but do not prove player-type semantics,
  so the player-type slot stays gated at 0 (`CAP_PLAYER_TYPE` clear). The
  reference type ids (`16/17/19/20`) remain reference-derived, not verified;
  the 1.9.7.17 offsets are not reused (§7).

### 4.2 Pair detection and bar behavior

- Twins are active in the bar when `players[0]` is Jacob and the run's player
  list contains an Esau; the two bar actors are `who = 'jacob'` (players[0])
  and `'esau'` (found Esau).
- With twins: active/pocket slots are per brother, keyed by `who` for pressed
  feedback and input binding; no swap badges; no per-brother bomb slot; one
  shared bomb slot between Jacob's and Esau's slots (§2.3). Corner HUD hotspots
  for active/pocket are disabled when twins are present.
- Forgotten/Soul is a single-player shape (no separate Esau bar split): only
  the twin role mark (`switch`) and normal single-player bar apply.

### 4.3 Twin action bindings (`twinAction`)

`betterTwins` is the game's “better twin controls” option
(`Manager` option, reference field `OPT_TWIN_BETTER`, 1.9.7.17 only). Each
binding is `{key, control}`; `control: true` means “hold Ctrl in the same
native poll as the key” via the frame-paced input layer, not a separate Ctrl
tap.

| Action | `betterTwins = false` | `betterTwins = true` |
|---|---|---|
| `jacob-item` | `space` | `space` |
| `esau-item` | `q` | `space + ctrl` |
| `jacob-pocket` | `space + ctrl` | `q` |
| `esau-pocket` | `q + ctrl` | `q + ctrl` |

- **Active slot:** with twins, touch down presses the twin key (held until
  lift; the active item stays held while the thumb is down). Without twins,
  touch down presses `space`.
- **Pocket slot:** with twins, tap uses the twin binding; hold emits Ctrl
  (`setKeys(['ctrl'])`). Without twins, tap = `q`, hold = Ctrl.
- **Twin mark:** `freeze` = hold Ctrl; `switch` = tap Ctrl.
- **Tainted/second-item swaps:** swap-active and swap-pocket badges: tap
  `ctrl`; trinket: tap `ctrl`, hold Ctrl; pocket hold: Ctrl. Tainted
  characters' second active/pocket items appear as 16 px corner badges on
  their slots (§2.3), not full slots.

---

## 5. Input pacing and controller coexistence

### 5.1 Native key pacing (`touch_input.mjs`)

Placeholder posture: every touch action is expressed as one of the game's
keyboard keys and delivered to the native Win32 keyboard path, paced on native
frames (`GAME_FRAME`, 30 logic frames/s in the reference).

- Input is an owner-based key queue: each pointer/gesture has a unique owner;
  `setKeys(owner, keys)` adds/removes held keys with reference counts so two
  fingers/owners cannot steal each other's keys.
- `tap(owner, key, control)` enqueues `{key, control, hold:false}`;
  `press(owner, key, control)` enqueues with `hold:true`; `release(owner)`
  clears that owner's keys and releases its hold flag.
- Queue execution: a key that is already held is not re-pressed; the active
  action waits (if a previous key-up poll is needed) then holds down for at
  least 2 native frames before releasing, so the game sees a clean edge. A
  modifier (`control: true`) asserts `ctrl` in the same native poll as the
  action and keeps it until the action is consumed/released (`BOIOS-84`:
  do not restore Ctrl until the native consumer has seen the action release).
  The reference comment notes the PE uses the front pocket before handling
  Ctrl's swap, so modifier-only polls must not rotate the reserve.
- During native frame gaps (throttled browser) a 50 ms timer still ticks if
  frames stall > 90 ms; Android must guarantee no key stays held when frames
  stop (pause/resume/cancel).

### 5.2 Android sources and coexistence contract

From `android/android_input.c` / `ControlsView.java`:

- **Source 0 = touch overlay**; **source 1 = physical gamepad/keyboard**.
  They are combined, not mutually exclusive:
  - buttons = `source0.buttons | source1.buttons`;
  - each axis = `deadzone(pick(source0.axis, source1.axis))` where `pick`
    chooses the larger **absolute** magnitude (zero loses to both signs; equal
    keeps source 0); deadzone is `|v| < 8000 → 0`;
  - triggers = max of the two sources; axes/buttons are clamped to
    XInput ranges; packet counter increments every poll.
- **Touch bits:** A `0x1000`, B `0x2000`, X `0x4000`, Y `0x8000`, L1 `0x0100`,
  R1 `0x0200`, START `0x0010`, SELECT `0x0020`; touch d-pad directions are
  bits `0x0001..0x0008` where applicable. The touch source must be zeroed on
  lift/cancel/pause.
- **Touch sticks (reference layout):** the floating move stick emits keyboard
  keys `a/d/w/s` (8 sectors; diagonals hold two keys) and the fire stick emits
  arrow keys `up/down/left/right` (4 sectors) — identical to the reference
  host's `touch_input.mjs` (`stickKeys`, `MOVE_KEYS`, `FIRE_KEYS`). Keys are
  edge-triggered: a key-down/up is sent only when the sector set changes, and
  every held key is released on lift/cancel/pause (`syncStickKeys` /
  `TouchState.stickKeyBits`; key codes in `TouchState.STICK_KEYS`). The touch
  source never sends stick XInput axes or stick d-pad bits — `setTouch` carries
  only the optional-pad button bits.
- **Physical pad:** A/B/X/Y, L1/R1, START/SELECT, thumbl/thumbr bits
  `0x0040/0x0080`, L2/R2 sent as triggers (`255` when pressed), d-pad hat and
  both analog sticks; keyboard key events go through the Android keycode →
  Win32 VK/scancode ring queue delivered once per presented frame in order.
  Physical pad/keyboard remains active while the optional touch pad is off.
- **Optional on-screen pad (shipped contract):**
  - Default **off**. The reference has no visible buttons by default; the TBOI
    Recomp HUD does not show a permanent button overlay unless the user enables
    the optional pad toggle.
  - When enabled, it exposes A/B/X/Y, L1/R1, STR, SEL, CTL and R with pressed
    feedback. R is available **only during a run** (and only when the pad is
    enabled); CTL, STR and SEL exist **only** in this optional pad and are
    never shown/fired from the default HUD.
  - A compact always-visible gamepad toggle glyph (`padToggleRect` game px
    `116..146 x 8..36`, highlighted while enabled) toggles the pad; it is
    checked before pad buttons, HUD hotspots, BACK, menu taps and sticks.
    Visibility persists in app-private SharedPreferences `isaac_touch` /
    `pad_visible` (default `false`), restored by `IsaacActivity.onCreate` and
    written on `onPause`. A hidden pad draws no buttons and routes no pad
    touches; physical pad/keyboard input (source 1) continues regardless.
  - STR+SEL still quits cleanly (also pushing Steam Cloud saves when Sync is on)
    and latches once per combo until the combo releases. The clean-quit check
    uses the combined pressed mask (touch + physical).
- **Haptics (reference):** vibration follows Options → RUMBLE. The detector
  emits screen-shake rise (`strength` = shake timer), damage-cooldown rise
  (`strength` = cooldown) and collectible-count rise (`strength` = count gain);
  `hapticPattern(events)` (~lines 205-214) takes the max for that frame:
  damage 90 ms, shake `clamp(strength×6, 25, 160)` ms, item gain 35 ms, tap
  12 ms (the helper supports `tap`, though the detector emits only
  shake/damage/item). Every frame `touch_controls.mjs` calls
  `vibrate(hapticPattern(events))` (~line 859), which calls
  `navigator.vibrate(ms)` when `ms > 0` and RUMBLE is on. The comment's
  "strongest wins and does not restart a weaker running vibration"
  (`touch_game.mjs` ~203-204) is intent only: no state tracks a running
  vibration, so a weaker frame pattern is not suppressed.
  **Open (Task 4.2):** running-vibration behavior is not implemented on
  Android yet; add only after the 1.9.7.20 Rumble/shake/cooldown fields receive
  verified table evidence (currently not in the verified offset table and kept
  gated). No haptic feedback is emitted by the current HUD.

---

## 6. Phase 2/3 implementation status vs the browsing reference

The table below records what shipped in Phase 2/3 (`ControlsView.java` +
`TouchState`, `NativeBridge.java`, `android_jni.c`, `scripts/make_hud_assets.py`)
versus the Task 1.1 reference notes. On-device validation is still Task 4.2.

| Area | Browsing reference (§) | Shipped implementation | Remaining / gated |
|---|---|---|---|
| Floating sticks | Appear under thumb; rim-drag base; sector-latched 8-way move / 4-way fire; fire reland 1.2 s / 65 px; fade on lift; portrait rest (§1) | Pointer ownership, density-scaled base clamp, rim-drag, sector latch/hysteresis, 1200 ms/65 px fire reland, fade on lift, icon-to-stick conversion (`TouchState.Stick`/`startStick`) | Portrait rest/menu pad not enabled (manifest locks sensor landscape); on-device feel in Task 4.2 |
| Item bar | 44×36 game-px slots at 4× art, 16 px corner badges; local game icons, card fronts, bomb pickup + BMFont count, 16×32 charge bar/notches (§2.3–2.4) | `barPlan` slot/badge ordering (single/twins shared bomb from players[0], swap badges only non-twins), `barHit` padding, charge fill/notches, local `isaac-touch-hud-2` loader (`HudAssets`/`HudManifest`/`HudFont`) with vector fallback | Real-art rendering check on device (Task 4.2); no art committed |
| HUD overlay | Invisible hit zones over real HUD; real pause/twin marks; map hold/latch, pocket/trinket hold; twin mark (§2.1–2.2, §4) | `hudLayout(o)` hit zones, mark growth/priority, map hold/latch, active/pocket/trinket/twin hotspots, twin/pause marks (pack art or vector), no permanent panels; gated cursor/pause fields fail closed | Cutscene HUD suppression waits for a verified 1.9.7.20 cinematic signal |
| Direct menus | Row-tap select vs confirm ≥40 CSS px; cursor walk (10-frame retry, 14 max, skip disabled rows); 34 CSS px swipes; BACK sticker; two-finger tap; per-screen layouts incl. pause paper/options; seed keyboard (§3) | `menuTap` per-screen geometry (title/saves/main/options/mods/character, generic confirm), row walk with retry/limit/opposite-key abort, `rowTapConfirms`, `swipeDirection`, BACK lift/Esc sticker, two-finger tap, pause paper/options, paper/cursor settle guards | Android system-back dispatcher and which-screen seed keyboard are not wired; challenges/stats/online have no specialised row geometry (generic confirm) |
| Cutscene | Tap emits `enter` skip; no HUD/bar/hotspots during cinematic (§3.5) | `stCinematic` stays false (no verified 1.9.7.20 source); HUD/menu otherwise follow screen state | Add verified cinematic signal before enabling skip/suppression |
| Portrait / menu pad | Resting sticks in deck, portrait menu pad with repeat and tap-confirm, deck bar layout (§1.2, §3.5) | Landscape-locked manifest; reference layout documented only | Portrait support/product decision open; verify on device 4.2 |
| Controller coexistence | No on-screen buttons by default; optional pad is a separate opt-in (§5.2) | Touch-only default; compact pad toggle persisted (`isaac_touch`/`pad_visible`, default off); optional pad A/B/X/Y/L1/R1/STR/SEL/CTL plus R in-run only; hidden pad routes nothing; physical pad/keyboard source 1 independent; STR+SEL clean-quit latch | Physical pad/ROG/Bluetooth and audio checks in Task 4.2 |
| Haptics | Rumble-gated vibration (§5.2) | None | Rumble/shake/cooldown offsets remain gated until 1.9.7.20.J514 evidence |
| State snapshot | Players/types, twin role, pause/menu cursors/scroll, HUD offset/rumble/better-twins, active flags (§7) | Schema v1 142 ints (`NativeBridge.STATE_LEN`) wired through `TouchState` for verified groups; guarded bounds (`android_guest_ok`, `0x1bab0` Game span, `0x17c0` player span, <=16-byte vector); gated fields (player type/twin role, pause/menu/options, HUD offset/rumble/better-twins, active flags) stay fixed zero slots behind capability bits | Add PE instruction evidence for gated fields before reading them; never copy 1.9.7.17 offsets |
| Offsets | 1.9.7.17 reference offsets are reference-only; 1.9.7.20 verified table in `docs/touch-hud.md` | `android_jni.c`/`NativeBridge.java` implement only the verified 1.9.7.20.J514 table (16-bit max charge, screen-id inference, numeric ids reference-derived); `scripts/test_touch_state.mjs` static-checks no 1.9.7.17 constants | Add instruction evidence for gated fields before reading them |

---

## 7. Offsets

### 7.1 1.9.7.20.J514 — the only offsets allowed in Android code

Copied from the verified table in `docs/touch-hud.md` (checked against
`inputs/isaac-ng.exe.unpacked.exe`, sha256
`b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`). No other
1.9.7.20 offset is defined by this spec. Task 1.2 (`3f4cbe2`) verified and
implemented this set in `android_jni.c`/`NativeBridge.java`; any additional
parity field requires new 1.9.7.20.J514 instruction evidence recorded in
`docs/touch-hud.md` before Android reads it.

| Meaning | Address / offset | Evidence (from docs/touch-hud.md) |
|---|---|---|
| `Game*` global | `0x00c9a5f8` | `0x004304a8` loads Game before walking `+0x1baa8` |
| `Manager*` global | `0x00c9b194` | `0x006f1a70` loads Manager, forms `+0x2a6d4` ItemConfig |
| `MenuManager*` global | `0x00c9b9a4` | screen id at `+0x40` (existing credit poll, verified on device) |
| Player vector | `Game +0x1baa8` begin / `+0x1baaac` end | `0x004304b0`/`0x004304b6`, `0x0041a28a` etc. |
| `ActiveItemDesc[4]` | Player `+0x1580`, stride `0x20` | `0x006f1a53`, `0x0050c47b` (slot << 5) |
| active id / charge | desc `+0x00` / `+0x08` | `0x005c4759` / `0x0050c47e` |
| active max charge | desc `+0x1c` | `0x005c5cee` copies ItemConfig item `+0x74` word there |
| `PocketItem[4]` | Player `+0x17a0`, stride `0x08` `{id, kind}` | `0x005bf3fd`..`0x005bf444` accesses the four 8-byte slots at `+0x17a0`..`+0x17bc` (highest `+0x17bc`) |
| `Trinket[2]` | Player `+0x16c0`, stride `0x04` | `0x005c432a` `lea eax,[edi+0x16c0]`, count `2` (`0x005c4330` `mov ecx,2`), loop reads `(%eax)`; `0x005c4487` `add eax,0x4` stride |
| bombs / golden bomb | Player `+0x1364` / `+0x1361` | `0x00430c32` / `0x00430bd6` |
| `ItemConfig` | Manager `+0x2a6d4` | `0x006f1a70`, getter `0x00737810` (item MaxCharges field `+0x74`); verification only, HUD reads max from desc `+0x1c` |

Open offset verification (gated by Task 1.2, `3f4cbe2`): all parity fields not
listed above (run/running flag or reliable in-run signal, player type and full
player iteration beyond count, active charge type/timed/special flag, second
pocket/active semantics, options HUD offset, Rumble and better-twins controls,
pause state/cursor/options cursor/options scroll, menu screen/cursor/viewY per
screen, character seed-entry/difficulty/cursor) are fixed schema slots that
stay 0 and are never read from guest memory until new instruction evidence
against the 1.9.7.20 unpacked PE is added. The WIP assumptions (`stash@{0}`)
were removed/gated in `3f4cbe2`; see `docs/touch-hud.md`.

### 7.2 1.9.7.17 web reference — reference-only, NEVER reused

The browsing checkout's `touch_game.mjs` binds all of these to its own 1.9.7.17
web lift (`tools/isaac-ng.unpacked.exe`, sha256
`5129DF723E645DAAEA59514394195F3EA1DCE1671BB0433D724648A845017200`). They are
recorded **only** to document the reference's reading logic. **Do not reuse,
copy, or translate any of these addresses for Android.** The 1.9.7.20 PE has
different globals and some field offsets (`logs/browsing-touch-survey.md`).

| Group | Reference (1.9.7.17 only) |
|---|---|
| globals | `Manager* 0x00c7169c`, `Game* 0x00c71678`, `MenuManager* 0x00c72a20` |
| Manager options | `HUD offset float +0x2a388`, `Rumble byte +0x2a38e`, `better twins dword +0x2a3d4`, `ItemConfig +0x2a404`; ItemConfig `MaxCharges +0x74`, `ChargeType +0xac` |
| Game | players vector `+0x1baa8`; shake timeout `+0x26508`; pause state `+0x23a74`; pause cursor `+0x23a7c`; pause options cursor `+0x2402c`; pause options scroll `+0x2403c`; logic frame `+0x264f8` (30/s) |
| Player | dead `+0x173`; golden bomb `+0x1361`; bombs `+0x1364`; damage cooldown `+0x13bc`; player type `+0x13c0`; actives `+0x1580` stride `0x20` (charge `+0x8`, battery `+0xc`, subcharge `+0x10`); trinkets `+0x16c0`; collectibles vector `+0x16c8`; pockets `+0x17a0` stride `0x8` (`{id, kind}`) |
| MenuManager | screen `+0x40`; viewY `+0x48`; save cursor `+0x2f8`; game cursor `+0xb94`; options cursor `+0xced4`; character state at `+0x1530` (`+0x4` seed entry, `+0xc` difficulty, `+0x14` character wheel) |

Reference-derived enum values (not verified memory offsets): player type ids
`PLAYER_FORGOTTEN 16`, `PLAYER_SOUL 17`, `PLAYER_JACOB 19`, `PLAYER_ESAU 20`;
pocket kinds `0/1/2`; menu screen ids `1/2/3/5/7/9/10/16/19`. Task 1.2
(`3f4cbe2`) left these values reference-derived and gated player type at 0
(`CAP_PLAYER_TYPE` clear); screen ids are used only by the documented in-run
inference/menu routing and are not PE-verified enum semantics.

---

## 8. Implementation / verification mapping

| Spec section | Implementation scope | Local harness checks (no device) | On-device |
|---|---|---|---|
| §1 Sticks | Touch pointer roles, base drag/clamp, sector tables, reland, portrait | Golden vectors for both sector tables (angles around every boundary, hold/release degrees, centre reset), reland at 1200 ms / 65 px edges, clamp/drag math, icon-to-stick conversion | **Deferred to Task 4.2** |
| §2 HUD/bar | `hudLayout(o)` offsets, hotspot priority/growth, bar plan/draw/hit, atlas builder from user payload, fallback | `hudLayout` at `o=0`, `o=1`, and fractional offsets against table formulas; single/twins slot ordering vectors; charge fill/notch cells; badge hit padding; atlas manifest/file list golden checks with synthetic fixture metadata only (no game art committed); missing-asset fallback | **Deferred to Task 4.2** |
| §3 Menus | Direct pointer handler, row walk, swipe, BACK, per-screen layouts, pause/cutscene, back dispatch | Frame-stepped walk simulations against table geometries incl. disabled-row stop, 2-tap vs 1-tap at 39.9/40 css px pitch, swipe step anchor, paper settle guards; per-screen hit tables | **Deferred to Task 4.2** |
| §4 Twins | Player list/type read, twin role, HUD mark, twin action table, bar ordering | Twin action matrix for both `betterTwins` values; twin/single/forgotten/soul role vectors; shared-bomb ordering; badge/hotspot disabling semantics | **Deferred to Task 4.2** |
| §5 Input/coexistence | Frame-paced key queue, source 0/1 combine, optional pad toggle/gating, haptics | Chord queue unit tests (modifier + action ordering, release edge, owner refcount), combine `pick` for negative axes/ties/deadzone, quit latch; optional pad default-off and R gating tests | **Deferred to Task 4.2** |
| §6 PR #21 gaps | Phase 2 closed the stick/bar/menu/pad gaps; residual scope below | Harness covers the closed areas; residual items are not asserted by a device | **Deferred to Task 4.2** |
| §7 Offsets | Task 1.2 (`3f4cbe2`) verified/gated 1.9.7.20 offsets and schema v1 (142 ints); remaining fields stay gated until PE evidence | Reader tests with guarded invalid pointers; no 1.9.7.17 addresses present | **Deferred to Task 4.2** |

Residual open items after Phase 2/3: PE evidence for the gated 1.9.7.20 parity
fields (player type/twin role, pause/menu cursors, HUD offset/rumble/better
twins, active flags) and enum confirmation; Android back dispatcher; haptics;
cutscene HUD suppression/cinematic gate; portrait support decision; specialised
challenges/stats/online row geometry (not in reference). Phase 2 shipped the
touch redesign, icon pack + vector fallback, optional pad toggle/gating and
`scripts/test_touch_state.mjs`; Phase 3 shipped the Steam Cloud menu entry and
[no-adb runbook](steam-cloud-menu.md#6-no-adb-mobile-only-runbook) plus
achievement local tracking (`docs/steam-achievements.md`). On-device validation
(touch feel, real art, controller coexistence, haptics) is deferred to Task
4.2.
