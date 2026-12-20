Phase 1 go/no-go — on-device evidence captured; verdict CONTINUE (private/local work only; no game bytes, lifted IR, or recompiled output leave the local machine):

- Owner connected an arm64 Android device (Android 17 / SDK 37, `arm64-v8a`) over USB. All 9 cross-built lifted-function harnesses plus the tiny skeleton harness were pushed to `/data/local/tmp/` and executed on the device: every harness printed `RESULT PASS` (the lifted-function harnesses `RESULT PASS (0 failures)`) and exited 0.
- This closes the F1.3/F1.4 gap: host x86_64 semantic PASS (10/10, 276 checks) is now backed by real arm64 Android on-device execution for all 9 functions that AArch64 can compile; the two remaining x87-heavy functions stay a documented known AArch64 limitation with a planned emulated/fallback path.
- F1.4 go/no-go report finalized privately: **CONTINUE**. Against the plan's Phase 1 kill criteria — a non-trivial call chain runs on arm64, blocker rate is well below the ~50% threshold (2/30 with a clear fallback) — the gate passes. The OpenGL/OpenAL/Steam/Lua shim path under Android is still unprobed and is carried forward as the main Phase 2 risk. Phase 1 gate closed with those caveats recorded.

Private branch/PR updated with the raw on-device capture and final report.
