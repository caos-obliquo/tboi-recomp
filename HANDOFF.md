# HANDOFF — ANM2 spritesheet binding (#145)

Session state; durable record: `docs/HANDOFF.md` §41, `docs/anm2-format.md`,
`docs/roadmap.md`.

## Goal

Stop the ANM2 runner from binding every document to one CLI PNG entry, and stop
the case-sensitive base-name match that left shipped sheets unresolved.

## Changed files

- `src/platform/sdl_main.cpp`: `find_path_entry` / `find_sheet_entry` resolve a
  sheet path against the sheet archive and then the document archive using
  `resource_name_hash` (ASCII case folded) with four candidate prefixes; each
  resolved sheet is decoded once and selected per layer by `spritesheet_id`; the
  legacy CLI entry is the fallback.
- `README.md`, `docs/HANDOFF.md` §41.

## Verified commands and results

- `cmake --build build -j2 --target isaec_tests isaec_window` — exit 0.
- `./build/tests/isaec_tests` — `185 cases, 0 failed`.
- Headless run (Xvfb :98, `SDL_VIDEODRIVER=x11 SDL_RENDER_DRIVER=software`,
  `WAYLAND_DISPLAY` unset) with `afterbirthp.a` entry 99 and `graphics.a`:
  `sheet id 0 384 x 320`, `sheet id 1 192 x 64`, sprite box 72x66 at 4x.
- `git diff --check` — clean.

## Open questions

- The player document's WalkDown timeline has no head frames; head/body assembly
  across documents is not modelled, so the capture is a body, not a full Isaac.
- `big_isaac.png` in `afterbirthp.a` entry 4718 is undecodable mode 0x02 (#110).
- #144 remains open for the user to merge; its README/doc rows are not on `main`.

## Exact next step

Commit and open the #145 pull request with the evidence above, reply on #145,
then return to the #66 Linux/Android bring-up checklist.
