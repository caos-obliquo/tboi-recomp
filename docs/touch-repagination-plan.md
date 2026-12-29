# Touchscreen controller repagination — plan (ONLY touchscreen controls)

Status: PLAN ONLY (no code changes yet). Scope: on-screen touch controller layout,
ergonomics and visibility. Not in scope: key semantics (already switched to the
reference key layout: move = WASD, fire = arrows), XInput, game code, Steam Cloud.

## Goal

Turn the touch controls into a proper on-screen controller for the phone:
thumb-reachable, comfortably sized, non-overlapping, readable, not covering the
important game picture — and still behaving like the browsing-of-isaac reference.

## Facts about today's layout (verified in source)

- Orientation: `sensorLandscape` locked (`android/AndroidManifest.xml`).
- Game picture: 16:9 (480×270 game units) letterboxed inside the display
  (`ControlsView.onSizeChanged` computes `viewX/viewY/viewW/viewH`, lines ~324-340).
  On a ~20:9 phone the **letterbox side bars are unused by any control**.
- Touch mapping: everything is converted to **480×270 game px** relative to the
  view rect (`toGameX/Y`, `gameToScreenX/Y`, lines ~572-579). No density scaling
  for buttons: a 28 game-px button is only ~28·(screenH/270) px but its layout
  was authored in game px, never in dp.
- Sticks: **invisible floating sticks** — left half = move (WASD keys), right
  half = fire (arrow keys). `STICK_RADIUS = 52` css px; base starts under the
  thumb; rim-drag moves the base; fire reland 1200 ms / 65 css px; sectors
  latched (8-way move, 4-way fire); fade on lift. No rest marker ("ghost").
- Optional on-screen pad (default **off**), toggled by a small glyph at
  `padToggleRect()` = game px 116..146 × 8..36:
  - A/B/X/Y 28×28 at (406,220) (438,188) (374,188) (406,156) — touching diamond,
    no gaps (`padRect()` lines ~2891-2905);
  - L1/R1 34×22 at y=140;
  - STR/SEL/R/CTL 28-34×20 in a strip at y=10.
  - No on-screen D-pad. All of it sits inside the 16:9 picture.
- HUD hotspots (art that is part of the game picture, from `hudLayout`):
  active corner, trinket/pocket corners, map, pause/twin paper marks; BACK
  sticker (`backLayout()`: game px 6,6, width max(52 css px)) and the pad toggle
  also live on the picture. Hotspot hit boxes grow with `44/scale` css px.
- Overlaps exist by construction: optional-pad diamond/edge buttons share rows
  with HUD hotspots at the top and sides; the left-half/right-half stick split
  starts at screen x = 50% including the top strip where the buttons are.

## Design rules (proposed)

1. **Layout in screen space (css/dp), not game px.** The whole display —
   including the letterbox side bars — is the control surface. Keep game coords
   only for things that must follow the game picture (HUD hotspots, BACK).
2. **Thumb zones** (landscape):
   - left thumb: bottom-left quadrant → move stick (base rests ~22% width, 70%
     height);
   - right thumb: bottom-right quadrant → fire stick (base rests ~78% width,
     70% height); face buttons A/B/X/Y in an arc above/right of the fire base;
   - top strip (top ~15%): modifier buttons only (START, SELECT, L1, R1,
     pad toggle, against the picture edge / side bars).
   Sticks must not start from the HUD/hotspot strip; taps there go to HUD first.
3. **Sizes (dp):** button ≥ 48 dp (target 56 dp on the face diamond), gap ≥ 8 dp;
   stick radius 52 css px; hit slop ≥ 8 dp on small marks.
4. **Hit priority (documented + tested):** optional pad toggle → pad buttons →
   HUD hotspots/BACK → sticks. No two *visible* targets may overlap.
5. **Visibility (needs confirmation — see questions):** a translucent controller
   (sticks as faint rings at rest, buttons semi-transparent, pressed feedback,
   fade when idle, hidden in cinematics/cutscenes, dimmed in menus as today).
6. **Letterbox bars** host L1/R1/START/SELECT people would otherwise hit by
   accident on the picture.
7. **State safety:** all held keys/buttons released on lift/cancel/pause (already
   done for sticks; extend to pad visual state); no sticky focus.

## Milestones

- **T1 — layout model + spec.** Extract a pure `TouchLayout` table (static,
  testable): screen size + density + safe insets → rects for sticks (rest/base
  bounds), face buttons, L1/R1, START/SELECT, pad toggle, BACK. Replace
  `padRect()`/`padToggleRect()`/`backLayout()` game-px constants with this.
  Update `docs/touch-hud-spec.md` §1/§3/§5.2. Tests in
  `scripts/test_touch_state.mjs`: no-overlap invariant at 16:9, 19.5:9, 20:9
  and two densities; min target sizes; monotonic scaling.
- **T2 — visible controller rendering.** Draw the new layout in `onDraw`
  (translucent vector shapes / sprites): face diamond A(bottom)/B(right)/X(left)/
  Y(top), L1/R1, START/SELECT, pad toggle; pressed feedback; fade. Sticks draw
  as faint home rings + knob.
- **T3 — stick ergonomics.** Home/ghost rings; base clamp to thumb zone (not
  over top strip); rest position; rim-drag and fire reland retuned to dp sizes.
- **T4 — HUD hotspot reconciliation.** Move/retune BACK sticker, map/pause/twin
  marks and item-bar slop to the new layout; assert priority rules in tests.
- **T5 — settings + persistence.** Pad visibility (existing
  `isaac_touch/pad_visible`), optional scale/opacity/fade preferences; a
  visible controller on/off toggle; defaults; verify `onPause`/resume.
- **T6 — device validation** (phone `0091035729`): install, screenshots of
  menu / run / pause / mods; touch tests: left stick walks, right stick shoots,
  both at once, face buttons while moving, no accidental pause/map/item taps,
  no overlap visually; run ~10 min; update `PLAN.md` + changelog; commit per T.

## Acceptance

- All controls reachable with two thumbs without shifting grip; ≥ 48 dp targets,
  ≥ 8 dp gaps; no two visible controls overlap at 16:9 and 20:9.
- Gameplay: walk + shoot simultaneously on touch; face-button shoot while
  walking; HUD hotspots still work; pause/resume releases everything.
- `node scripts/test_touch_state.mjs` passes (layout invariants + existing 2930
  assertions); device screenshots attached in `logs/`.
- Spec §1/§3/§5.2 matches code.

## Open questions (answer before T1/T2 start)

1. **Default look:** visible translucent controller on by default (recommended,
   phone-friendly), or keep the reference "invisible floating sticks + HUD
   hotspots" look and only fix sizes/positions?
2. **Letterbox bars:** may L1/R1/START/SELECT live in the side bars (recommended)
   or must everything stay inside the 16:9 picture?
3. **On-screen D-pad:** add an optional on-screen D-pad (move by dpad) or sticks
   only + face buttons?
