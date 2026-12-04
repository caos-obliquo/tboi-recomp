# HANDOFF — ANM2 framebuffer compositing (#139)

Session state; durable record: `docs/HANDOFF.md` §39, `docs/anm2-format.md`,
`docs/roadmap.md`.

## Goal

Stop treating backend source-over as the ANM2 runner's compositor. Layers now
composite into `isaec::engine::Framebuffer`, an engine-defined RGBA8 target, and
the runner uploads one composed frame per presentation.

## Changed files

- `include/isaec/engine/framebuffer.hpp`, `src/engine/framebuffer.cpp` (new):
  clear, source-over, multiplicative tint, alpha, nearest scale, pivot at
  destination, clockwise rotation, clipping, bounded writes.
- `include/isaec/engine/renderer.hpp`: pure-virtual `update_texture`.
- `include/isaec/platform/{sdl_renderer,null_renderer}.hpp` and their `.cpp`:
  `update_texture` implemented in both backends.
- `src/platform/sdl_main.cpp`: the `anm2` route clears/composites/uploads/presents
  one quad; reports `framebuffer <w> x <h>` and `composited <n>`.
- `tests/test_framebuffer.cpp` (new), `tests/CMakeLists.txt`, `CMakeLists.txt`.
- `docs/anm2-format.md`, `docs/HANDOFF.md` §39, `docs/roadmap.md`, `README.md`.

## Verified commands and results

- `cmake --build build -j2 --target isaec_tests isaec_window` — exit 0.
- `./build/tests/isaec_tests` — `185 cases, 0 failed` (173 baseline + 12).
- `xvfb-run -a -s '-screen 0 1280x720x24' build/isaec_window anm2
  <repentance.a> 20 7205 - 90 1280 720 <afterbirthp.a>` — `frames 90`,
  `composited 90`, `draws 90`, `presented 90`, `triggers 0`, `textures 0 live`,
  1.606 s, animation frame 7 (wall-clock dependent).
- `git diff --check` — clean.

## Open questions

- Pixel parity with the game is not claimed. Bilinear filtering, palettes,
  shaders and GPU rounding are unmodelled (#139).
- #138 remains open: static analysis proves one frame per update tick and that
  `Info@Fps` is ignored, but the tick rate is not runtime-captured. A
  user-supplied `Sprite:GetFrame()` trace is still the named probe.
- The runner's frame index varies with wall-clock `dt`; it is not a golden value.

## Exact next step

Review/merge the #139 pull request. Then either supply the #138 runtime capture
or move to the next roadmap item (#5 real GPU renderer) without claiming ANM2
pixel parity.
