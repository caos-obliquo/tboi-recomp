# HANDOFF — ANM2 playback (#128), archive open (#130), interpolation (#135)

Session state; durable record: `docs/HANDOFF.md` §35–§37, `docs/anm2-format.md`.

## Goal

#128: advance root/layer/null ANM2 timelines from `Delay` at `Info@Fps`, honour
`Loop`, compose poses, deliver triggers once in `AtFrame` order, draw a real
document through `isaec_window anm2`. #130: stop `Archive::open` copying per
character. #135: blend keys marked `Interpolated`.

## Changed files

- `include/isaec/engine/animation.hpp`, `src/engine/animation.cpp` (new):
  `AnimationPlayer`, `LayerPose`, `NullPose`, current-key-to-next blending.
- `tests/test_anm2_player.cpp` (new): timing, loop, pose, trigger,
  interpolation, Delay negative control.
- `include/isaec/engine/renderer.hpp`: `DrawCall` rotation, pivot, RGB tint.
- `src/platform/sdl_main.cpp`, `src/platform/sdl_renderer.cpp`: `anm2` route,
  rotation/pivot/tint draws.
- `src/data/archive.cpp`, `tests/test_archive.cpp`: one sized read, open check.

## Verified commands and results

- `cmake --build build -j2 --target isaec_window isaec_tests` — exit 0.
- `./build/tests/isaec_tests` — `173 cases, 0 failed`; `git diff --check` clean.
- `xvfb-run -a build/isaec_window anm2 <repentance.a> 20 7205 - 90 1280 720
  <afterbirthp.a>` — 90 frames/draws/presented, frame 4 of 8, 5.2 s.
- `ISAEC_TBOI_ARCHIVE=<archive> ./build/tests/isaec_tests` — open 155.8 ms
  (`repentance.a`) and 293.4 ms (`afterbirthp.a`); decode counts unchanged.

## Open questions

- Interpolation is oracle-agreed, not captured from `isaac-ng.exe`; easing
  strings (`EaseIn`/`EaseOut`/`EaseInOut`) are unsupported.
- FPS conversion (`seconds * Fps`) is not runtime-verified.

## Exact next step

Prove the seconds-to-frames conversion at runtime before claiming FPS parity.
