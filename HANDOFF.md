# HANDOFF — packed STB room lists (#156)

Session state; durable record: `docs/HANDOFF.md` §45,
`docs/reimplementation-references.md`.

## Goal

Draw a real room from the shipped `rooms.a` instead of only white-box geometry.
The packed payload is the binary STB room format; no room XML exists in any
archive.

## Changed files

- `include/isaec/data/rooms.hpp`, `src/data/rooms.cpp` (new): bounds-checked
  parser for the Rebirth/Repentance STB layout, restoring the stored `-1`
  coordinates and `width-2`/`height-2` dimensions.
- `src/platform/sdl_main.cpp`: new `room` route (`rooms.a entry index [frames]
  [width] [height]`) prints room metadata and draws floor, walls, door openings
  and spawn markers on the 64x64 white tile.
- `tests/test_rooms.cpp` (new, 5 cases), `tests/CMakeLists.txt`,
  `CMakeLists.txt`.
- `README.md`, `docs/HANDOFF.md` §45, `docs/reimplementation-references.md`,
  this file.

## Verified commands and results

- `cmake --build build -j2 --target isaec_tests isaec_window` — exit 0.
- `./build/tests/isaec_tests` — `190 cases, 0 failed` (185 baseline + 5).
- `xvfb-run`-style Xvfb :98, software renderer:
  `build/isaec_window room <game>/resources/packed/rooms.a 1 0 300 1280 720`
  prints `rooms entry 1, 572 rooms, showing index 0`, room type 0 variant 0
  difficulty 1, 15x9, 4 doors, 0 spawns, cell 64 px; capture shows the floor
  plan with four door gaps.
- All 13 packed lists parse to exact byte consumption except depths (entry 7,
  decoded 318,647 of 382,561 bytes; 443 of 503 rooms readable).
- `git diff --check` — clean.

## Open questions

- Tiles, props, entity types and room transitions are not decoded; the route
  draws a floor plan, not a playable stage.
- Entry 7 is truncated in the shipped archive.
- The `room` route and the `play` route are not joined yet.

## Exact next step

Review/merge the PR stack (#146 -> #149 -> #153 -> #155 -> this); then either
decode tile/prop records inside an STB room or join a parsed room to the
playable route. Runtime tick rate (#138) is still blocked on a user-supplied
Lua trace.
