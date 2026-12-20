# TBOI Repentance+ → Android arm64 static recomp — real goals

Private/local workdir. Nothing here is committed to the public repo.

## Mission
Run the owner's Steam `isaac-ng.exe` (PE32 i386, sha256 c8337b95…426a) natively on
Android arm64 by static recompilation: Ghidra analysis → lifted IR → aarch64
machine code + hand-written Win32/OpenGL/OpenAL/Lua/Steam shims.

## Hard constraints
- Budget cap for this session: **$3 of the owner's limit** (cheap/free models only).
- Public repo stays clean-room GPL-3.0: no Nicalis-derived code, assets, lifted IR,
  decompiled bodies, or recompiled output committed. All work products live under
  `.swarm/recomp-work/` (git-excluded).
- No APK/asset downloads. Game data read only from the owner's install at runtime.
- Kill criteria (Phase 1): STOP if no non-trivial lifted call chain runs on arm64 in
  ~10–14 working days, or >~50% of sampled functions block without a clear fix.

## Current phase — Phase 1 feasibility spike (zero budget)
| Step | State | Deliverable |
|---|---|---|
| F1.1 inventory | DONE | measured PE/section/import/code metrics (this dir) |
| F1.2 lifting proof | IN PROGRESS | Ghidra export + 20–50 functions lifted to IR → arm64/aarch64 objects |
| F1.3 runtime boundary | TODO | guest-memory + stdcall ABI shim harness, one lifted fn calling another |
| F1.4 go/no-go | TODO | blocker-rate report, CONTINUE/STOP |

## Daily increments (upgrade every day)
1. Each day: pick the next smallest unblocked slice of F1.2/F1.3, land it as a
   script/artifact in this dir, record measured evidence in `DAILY_LOG.md`.
2. Never close a day without a measurement: counts, addresses, pass/fail.
3. If a step repeats a failure 3×, stop and simplify rather than add logic.

## Environment facts (measured)
- LLVM 23.1.7 + clang/opt/llc/lld; Java 21; cmake/ninja/make; wine; adb (no device
  attached currently); no NDK, no qemu-aarch64.
- kuna at ~/.local/bin/kuna (functions/decompile/xrefs/unpack/disassemble).
- Ghidra 12.2 at .swarm/recomp-work/tools/ghidra_12.2_PUBLIC (headless supported).
- Python: numpy only among checked; no unicorn/capstone/lief/pefile.
