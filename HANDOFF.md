# HANDOFF — ANM2 timing (#138)

Session state; durable record: `docs/HANDOFF.md` §38,
`docs/binding-surface-findings.md` §27, `docs/anm2-format.md`.

## Goal

Prove how the shipped game converts ANM2 playback into frames. The old player
used `seconds * Info@Fps`; `tools/probe_anm2_fps.py` shows the game has no
`Info`/`Fps` attribute name and advances one frame per update tick.

## Changed files

- `tools/probe_anm2_fps.py` (new): byte-pattern probe with string/xref positive
  controls and an unreferencable-address negative control.
- `include/isaec/engine/animation.hpp`, `src/engine/animation.cpp`:
  `update_ticks(n)` is the game rule; `update(seconds)` converts at the assumed
  60 Hz and carries the remainder. `Info@Fps` is no longer used for timing.
- `tests/test_anm2_player.cpp`: timing tests call `update_ticks` with whole
  ticks; the suite stays at 173 cases.
- `tools/README.md`, `docs/binding-surface-findings.md` §27,
  `docs/anm2-format.md`, `docs/HANDOFF.md` §38, `docs/roadmap.md`, `README.md`.

## Verified commands and results

- `python3 tools/probe_anm2_fps.py <isaac-ng.exe>` — 5/5 positive controls,
  negative control 0 hits, exactly one advance site at `0x0040a32e` in
  `0x0040a300`, literal `1.0f` stores only; exit 0.
- `cmake --build build -j2 --target isaec_window isaec_tests` — exit 0.
- `./build/tests/isaec_tests` — `173 cases, 0 failed`.
- `xvfb-run -a build/isaec_window anm2 <repentance.a> 20 7205 - 90 1280 720
  <afterbirthp.a>` — 90 frames/draws/presented, animation frame 1, 1.507 s.

## Open questions

- Update ticks per wall-clock second are not runtime-verified. 60 Hz is an
  assumption, not a measurement. #138 stays open pending a user-supplied
  `Sprite:GetFrame()` trace.
- Interpolation is oracle-agreed, not captured from `isaac-ng.exe`; easing
  strings (`EaseIn`/`EaseOut`/`EaseInOut`) are unsupported.
- Framebuffer compositing (#139) is the next work item.

## Exact next step

Provide the `Sprite:GetFrame()` runtime capture described in #138, or proceed
with #139 on its own branch. Do not claim FPS parity from the static probe.
