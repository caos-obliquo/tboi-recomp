# HANDOFF — renderer backend, blend modes, and the GL blend probe (#5)

Session state; durable record: `docs/HANDOFF.md` §40, `README.md` Progress,
`docs/binding-surface-findings.md` (addresses only).

## Goal

Give #5 a backend that draws real pixels, and find out which blend factors the
shipping game actually selects, so the engine's blend vocabulary is a recovered
rule instead of a design choice.

## What exists

- `feature/5-gpu-renderer-blend-modes` (PR #144, head `da82b5b`, 10/10 checks
  passing): `DrawCall` carries `blend`, rotation, pivot and RGB tint;
  `BlendMode::{alpha,additive,multiply}` is implemented in both
  `engine::Framebuffer` and `SdlRenderer` (`SDL_BLENDMODE_BLEND`/`ADD`/`MOD`);
  `NullRenderer` validates every call and stays valid for headless CI.
- This branch `fix/5-renderer-test-counts` sits on `da82b5b` and corrects two
  stale documents only; it changes no code and no test behaviour.

## Verified commands and results

Run in the PR source (`da82b5b`), on the two builds named:

- `cmake -S . -B /tmp/opencode/isaec-normal-issue5 -DCMAKE_BUILD_TYPE=Debug`
  then `cmake --build ... --target isaec_tests` then
  `/tmp/opencode/isaec-normal-issue5/tests/isaec_tests`
  — `206 cases, 0 failed`.
- `/tmp/opencode/isaec-asan-issue5` configured with
  `-DCMAKE_BUILD_TYPE=Debug -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer" -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address,undefined"`
  — `206 cases, 0 failed`, and `ctest` 1/1 passed.
- CI run 48515689735 / `asan-ubsan`: `ctest` 1/1 passed. The log does **not**
  print the test executable's internal case count.

## Retraction

The earlier claim "201 cases in the CI sanitizer job" is unsupported. The CI
log proves the run passed, not a 201-case total. Both fresh local
configurations above produce 206. `README.md` and `docs/HANDOFF.md` §40 were
corrected in this branch; #5 carries the same correction.

## Not established

- Which blend mode the shipping game selects per draw. The three modes are this
  engine's defined vocabulary, not a recovered game rule.
- Bilinear filtering, palette application, shaders, GPU rounding, vsync (#66).

## Blocked probe, and what would clear it

Static inspection of the installed `isaac-ng.exe` (PE x86, sha256
`c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a`) puts every
`glBlendFunc` reference in an epoxy lazy-resolution stub: the stub resolves the
pointer, caches it, and tail-jumps. Kuna finds no call xref to that stub either.
So the old "read the arguments at the `glBlendFunc` call sites" probe is not
operational yet — there is no application callsite identified to read.

Next probe, in order:

1. Establish how application GL calls reach epoxy dispatch (computed/register
   indirection through the global table), rather than assuming a direct call.
2. Only then recover the per-draw factors at the real caller.
3. Do not infer factors from resolver setup or from GL table targets that land
   inside unrelated mega-functions.

Full static evidence from the Ghidra session is outside the repo at
`/tmp/opencode/isaac-blend-evidence-latest.json` (35,118,935 bytes, 117 records,
2 unknowns). It is a static export, not a replay; it proves no runtime
invocation.

## Exact next step

Review and merge this docs branch, then merge PR #144 so #5's first four
acceptance criteria are on `main`; either continue the epoxy dispatch probe
above or move to a playability issue with a live target. Root `HANDOFF.md` in
the original checkout `/home/caos/src/isaac-engine` was uncommitted and
user-owned; it was not touched.
