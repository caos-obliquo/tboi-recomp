# HANDOFF — renderer blend modes and pixel-verified SDL backend (#5)

Session state; durable record: `docs/HANDOFF.md` §40, `docs/roadmap.md`,
`README.md`. Branch: `feature/5-gpu-renderer-blend-modes`.

## Goal

Make "a backend renders a textured quad with the game's blend modes" a measured
fact rather than a code-reading claim. Issue #5 also requires safe texture
lifetime and sanitizer coverage; both are now tested.

## Changed files

- `include/isaec/engine/renderer.hpp`: `enum class BlendMode {alpha, additive,
  multiply}` with explicit formulas, `DrawCall::blend` defaulting to `alpha`.
- `src/engine/framebuffer.cpp`, `include/isaec/engine/framebuffer.hpp`: the same
  three modes in the software compositor; multiply keeps destination alpha.
- `src/platform/sdl_renderer.cpp`, `include/isaec/platform/sdl_renderer.hpp`:
  per-draw `SDL_SetTextureBlendMode` (`BLEND`/`ADD`/`MOD`) and
  `read_pixels(std::vector<u8>&)` for pixel assertions/screenshots.
- `tests/test_sdl_renderer.cpp` (new): 7 dummy-video-driver cases with real
  pixel reads.
- `tests/test_null_renderer.cpp` (new): 5 lifecycle cases for the headless
  backend, which had no test before.
- `tests/test_framebuffer.cpp`: 4 blend-mode cases.
- `tests/CMakeLists.txt`: builds the SDL test and both backends when SDL exists.
- `.github/workflows/ci.yml`: installs `libsdl2-dev` in build, warnings and
  sanitizer jobs; before this, Linux CI never compiled `isaec_window`.
- `README.md`, `docs/roadmap.md`, `docs/HANDOFF.md` §40.

## Verified commands and results

- `cmake --build build -j2 --target isaec_tests isaec_window` — exit 0.
- `./build/tests/isaec_tests` — **201 cases, 0 failed** (185 + 16).
- `cmake -S . -B build-asan -DCMAKE_BUILD_TYPE=Debug
  -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"
  -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address,undefined"`, build, run —
  **201 cases, 0 failed** under ASan/UBSan.
- `git diff --check` — clean (rerun before commit).

## Open questions

- Which blend mode the shipping game selects per draw is **not established**.
  The three modes are the engine's vocabulary, not a recovered rule. Named
  probe in `docs/HANDOFF.md` §40: read the arguments at the game's
  `glBlendFunc` call sites.
- Bilinear filtering, palettes, shaders, GPU rounding and the vsync gate (#66)
  remain unmodelled.
- The SDL pixel tests exercise the software renderer under the dummy driver;
  the accelerated path on a real GPU is unverified.
- #138's runtime tick capture is still blocked on a user-supplied game trace.

## Exact next step

Review/merge the #5 pull request. Then either run the named `glBlendFunc` probe
on the exe, or continue the roadmap (ARCH000 loader, MiniZ 0x02, audio #64,
input #65, playtest box #79) without claiming pixel parity.
