# HANDOFF — playable player input (#152)

Session state; durable record: `docs/HANDOFF.md` §43, `MAP.md`, `PROGRESS.md`.

## Goal

Turn the ANM2 runner into the first input-driven route: a real player document
walks with arrows/WASD, with body and head animated together.

## Changed files

- `src/platform/sdl_main.cpp`: `run_anm2(..., bool controllable)`, `play` route,
  direction switch, idle fallback, window-space pan, `playing` summary line.
- `README.md`: `play` command and controls; ANM2 row links #152.
- `docs/HANDOFF.md` §43.
- `HANDOFF.md` (this file).

## Verified

- `cmake --build build -j2 --target isaec_window` — exit 0.
- `./build/tests/isaec_tests` — 185 cases, 0 failed.
- Xvfb :98 + software renderer + XTest `d` 900 ms: `direction WalkDown`,
  `WalkRight`, `frames 360`, `playing WalkRight`, elapsed 6.045 s; capture
  shows Isaac facing right with head and body.
- `git diff --check` — clean.

## Open questions

- No `Idle*` animations exist in the player document; release keeps the walk
  pose. A real idle needs a different document or a composed state.
- The pan is window-space, not a room or camera. No collision, entities,
  gamepad, costume hiding, or non-walk states.
- Stacked on #149 (`feature/148-player-head-track`); merge #146, then #149,
  then this PR.

## Exact next step

Merge the stack, then give the `play` route a room: tile floor/walls from a
real stage layout, clamp the pan to walls, and report position in room
coordinates. That is vertical-slice stage 2.
