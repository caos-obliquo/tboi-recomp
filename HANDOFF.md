# HANDOFF — playable room (#154)

Session state; durable record: `docs/HANDOFF.md` §43-§44, `MAP.md`, `PROGRESS.md`.

## Goal

Give the input-driven player route a boundary: a plain room, a clamped centre,
and a reported room position.

## Changed files

- `src/platform/sdl_main.cpp`: room geometry, white-tile room fills, room-space
  clamping (72 px inset), `position` summary line.
- `README.md`: play route now describes the room and the position line.
- `docs/HANDOFF.md` §44.
- `HANDOFF.md` (this file).

## Verified

- `./build/tests/isaec_tests` -> 185 cases, 0 failed.
- Xvfb + XTest hold `d`: `room 896 x 467 at 192, 126, wall 16`, final
  `position 808, 233 (room px)`, capture shows Isaac fully inside the room.
- `git diff --check` clean.

## Open questions

- White-box room only: no stage tiles, doors, obstacles, camera or entity
  collision. Clamping is on the sprite centre, not its bounds.
- Stacked branch chain: #146 -> #149 -> #153 -> this PR. Merge in that order.

## Exact next step

Load a real stage layout and replace the white-box room with its floor/walls,
then place the player at the stage spawn point. That needs the ARCH000 runtime
room path, so #1/#2 is the gate.
