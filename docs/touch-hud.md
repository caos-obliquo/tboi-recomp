# Touch HUD: browsing-of-isaac model on Android

The Android overlay (`android/java/org/tboi/recomp/ControlsView.java`) follows
the touch model of
[`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)
while keeping the existing on-screen pad buttons, R and CTL reachable.

## Controls

- **Floating sticks:** touch the lower-left area to move (8 ways) or the
  lower-right area to aim/fire. A stick appears under your thumb and vanishes
  when you lift; there are no permanent stick circles.
- **Item bar:** bottom-centre slots show active item + charge, pocket
  card/pill/active item, trinket, and bombs. Tap a slot to use it; hold pocket
  or trinket to send `Ctrl` (drop/swap); tap swap badges to send `Ctrl`.
- **HUD taps:** top-right MAP (Tab; hold to keep it held), pause paper `II`
  beside it (Esc), top-left active item (Space), bottom-left trinket (tap/hold
  Ctrl) and bottom-right pocket item (tap Q, hold Ctrl).
- **Menus:** tap rows/buttons to select/confirm; swipe to step the cursor;
  corner `< BACK` sends Esc. Title/cutscene taps send Enter.
- **Pad buttons:** A/B/X/Y/L1/R1/STR/SEL/R/CTL remain as overlay buttons with
  pressed feedback. Physical gamepads and keyboards still work unchanged.
- **Clean quit:** STR+SEL still quits cleanly and pushes Steam Cloud saves.

## Verified memory offsets (1.9.7.20.J514)

All offsets were checked against `inputs/isaac-ng.exe.unpacked.exe`
(sha256 `b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`).
The web reference offsets belong to a different (1.9.7.17) PE and are not used.

| Meaning | Address / offset | Evidence |
|---|---|---|
| Game* global | `0x00c9a5f8` | `0x004304a8` loads Game before walking `+0x1baa8` |
| Manager* global | `0x00c9b194` | `0x006f1a70` loads Manager, forms `+0x2a6d4` ItemConfig |
| MenuManager* global | `0x00c9b9a4` | screen id at `+0x40` (existing credit poll, verified on device) |
| Player vector | Game `+0x1baa8` begin / `+0x1baaac` end | `0x004304b0`/`0x004304b6`, `0x0041a28a` etc. |
| ActiveItemDesc[4] | Player `+0x1580`, stride `0x20` | `0x006f1a53`, `0x0050c47b` (slot << 5) |
| active id / charge | desc `+0x00` / `+0x08` | `0x005c4759` / `0x0050c47e` |
| active max charge | desc `+0x1c` | `0x005c5cee` copies ItemConfig item `+0x74` word there |
| PocketItem[4] | Player `+0x17a0`, stride `0x08` `{id,kind}` | `0x005bf3fd`, `0x005c432a` adjacent uses |
| Trinket[2] | Player `+0x16c0` | `0x005c432a` (lea), `0x005c4759` |
| Bombs / golden | Player `+0x1364` / `+0x1361` | `0x00430c32` / `0x00430bd6` |
| ItemConfig | Manager `+0x2a6d4` | `0x006f1a70`, getter `0x00737810` (item MaxCharges field `+0x74`); used for verification only, HUD reads max from desc `+0x1c` |

The HUD hit boxes are generous thumb-sized regions derived from the reference
layout, offset inside the 480x270 game picture (mapped through the 16:9
letterboxed viewport, not the raw display):
- MAP: `404..472 x 8..44`
- pause `II`: `366..398 x 8..40`
- active: `6..62 x 8..44`
- trinket: `6..62 x 230..262`
- pocket: `418..474 x 230..262`

## Notes

- The item bar uses text badges (item id, charge/max, bomb count) and simple
  vector panels rather than game artwork, so no game assets are added to the
  repository.
- On-device verification and updated screenshots need the phone reconnected;
  build and Java/native compilation are verified locally.
