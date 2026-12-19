# Static-recompilation plan (private/local, active direction)

Status: **active direction**, decided 2026-12-19.

This public document is the public-safe summary of the private master plan. The
clean-room playable-slice engine in this repository is **parked** as a
fallback/reference while the owner pursues a private/local, BO2-mac-style static
recompilation of their own Steam copy of *The Binding of Isaac: Repentance*
(`isaac-ng.exe`) to Android arm64.

## Goal

A **private/local native Android arm64 build** that runs the owner's own
`isaac-ng.exe` through static translation: lift the original 32-bit x86 machine
code to LLVM IR/ARM64, add hand-written platform shims, and load the owner's
game files at runtime. The first meaningful milestone is **boot + responsive
input** — not another static frame and not a full parity promise.

Full Repentance+ content parity is the long-term destination, not a near-term
promise.

## Hard boundary

- This public repository is and remains **GPL-3.0-only clean-room**. It contains
  **no Nicalis-derived code, assets, game data, decompiled/lifted output, or
  recompiled output**, and never will.
- Generated recompiled code, lifted IR, game data, derived shims, build
  artifacts, and all static-recompilation work stay **local/private/gitignored**
  (for example under a private `.recomp-work/` directory, never tracked here).
- Only the owner's installed binary and assets are read locally; outputs are for
  private/local use, not distribution.
- Public-repo changes are limited to clean-room docs, tooling, format notes,
  scripts, manifests, and CI that carry no Nicalis bits.
- No game APKs/assets are downloaded from third-party sites.
- The parked clean-room history and branches are left intact for reference.

## Known facts about the owned binary

Measured from the owner's own Steam install, 2026-12-19:

- `isaac-ng.exe`: PE32 i386 GUI executable, **9,539,592 bytes**, sha256
  `c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a`.
- Imports include: `OPENGL32.dll`, `OpenAL32.dll`, `Lua5.3.3r.dll`,
  `steam_api.dll`, `EOSSDK-Win32-Shipping.dll`, `WINMM.dll`, `KERNEL32.dll`,
  `USER32.dll`, `GDI32.dll`, `ole32.dll`, `bcrypt.dll`, `libcurl.dll`, and the
  MSVC/UCRT runtime DLLs (`MSVCP140.dll`, `VCRUNTIME140.dll`,
  `api-ms-win-crt-*`).
- It is a native 32-bit x86 Windows C++ game using **OpenGL** (not Direct3D),
  **OpenAL**, **Lua 5.3.3**, and Steam/EOS — it is **not Unity/IL2CPP**.
- Room data `rooms.a` is 655,906 bytes, sha256
  `c6e4495b77a4ceb6742d7efeaf60a205844c08d739bcea7a95cda0d10428634e`.

## Precedents and why they differ

- **`adrbn/bo2-mac`** — real x86→ARM64 static recompilation: Ghidra inventory →
  Remill v6.0.1 → LLVM IR → custom passes → clang `-O2` (~150k functions),
  hand-written Win32 shims, D3D→Metal translation, Unicorn fallback, coroutine
  threading. This is the closest architectural precedent.
- **`M-HT/SR`** — older static-recompiler prior art.
- **`0xl0cal/repentogxm`** — static recompilation of this same game's PC binary
  to PS Vita ARM; shipping evidence that the approach can work on a handheld.
- **`the-browsing-of-isaac`** — x86→WebAssembly recompilation running in
  Chromium (WASM/Chromium lag observed by the owner); useful reference for
  platform/input/format observations, never a source of Nicalis-derived code.
- **`SilksongAndroid`** — a Unity/IL2CPP managed-assembly source port, **not**
  raw static recompilation. It cannot be used as an implementation precedent for
  a native C++ x86 binary.
- **`oh-ashen-one/bully-remake`** — a UE5 fan remake with importers, not static
  recompilation.
- **Zero-cost stopgaps** — GameNative/Winlator run the PC game through
  Wine+Box64. Reports put *Rebirth* around 60 FPS on an SD8G2-class device at
  1200×540 (~30 FPS on weaker phones), but this is configuration-dependent, not
  native, and not this project's deliverable.

## Target architecture (BO2-mac style)

1. **Lifter / recompiler (local tools, gitignored output)**
   - Analyze the PE32 binary with Ghidra headless: functions, call graph,
     imports, CRT entry.
   - Lift x86-32 with Remill (same family as bo2-mac) to LLVM IR; patch
     x87/floating-point/ABI issues; run custom LLVM passes to inline guest
     memory access and flags; compile with NDK clang for
     `aarch64-linux-android`.
   - Fall back to an interpreted x86 emulator (Unicorn-style) for
     missing/unsupported blocks, logged for visibility. Slower, but
     crash-tolerant.
   - Alternative spike if needed: M-HT/SR-style translation for the i386 PE
     slice.
2. **Runtime / shims (own private code, no Nicalis code)**
   - Minimal ELF loader and guest memory mapping (32-bit address model on arm64).
   - Win32 ABI shims: kernel32/user32/gdi32/ole32/winmm/bcrypt/msvcrt/ucrt,
     thread/TLS/SEH basics with single-thread coroutine scheduling first, then
     worker threads with ARM barriers.
   - `OPENGL32.dll` → Android EGL/GLES path (or a private GL-on-GLES shim);
     `OpenAL32.dll` → AAudio/OpenSL; official MIT-licensed Lua 5.3.3 built as a
     private shim; Steam/EOS as stubs/offline-first.
   - Game data is loaded at runtime only from the owner's supplied files, never
     embedded or tracked.
   - Touch input overlay + controller mapping: virtual left stick,
     fire/item/pause/restart, rotation; reuse clean-room input design later.
3. **Verification oracle**
   - Run the original executable through Wine/Proton locally; record
     deterministic input/tick states/outputs; differential-test lifted code
     against that oracle.
   - Per-function harness tests with known inputs; crash reports carry guest
     PC/block ID; no hidden data exfiltration.

## Phased milestones and go/no-go gates

All work stays private/local. Public repo only gains docs/tools/scripts that
carry no Nicalis bits.

### Phase 0 — Optional $0 stopgap (1–4 hours today)

If the owner wants to play on the phone before the build exists, test
GameNative/Winlator with the owned Steam copy and record FPS/heat/config. This
is a stopgap only: it is not evidence that the recompiler works.

### Phase 1 — Feasibility spike (zero budget, 10–14 working days, hard kill gate)

Deliverable: a written report plus a small runnable proof; **no commitment to the
full game**.

- **F1.1 (1–2 days) Binary inventory:** Ghidra PE32 function/import/CRT map;
  count functions; identify a thin slice through `main`/CRT/init or a
  self-contained pure function plus one OpenGL/OpenAL call boundary; list
  hazards (indirect calls/jumps, SEH, x87, TLS, threads, callbacks).
- **F1.2 (3–5 days) Lifting proof:** install/open-source Remill + LLVM + Ghidra;
  lift 20–50 representative functions to LLVM IR; inspect IR; compile for
  aarch64 Linux/Android with the NDK; build a runner and execute on the attached
  Android arm64 device (or Linux first for arithmetic); compare outputs to the
  native Windows/in-oracle computation.
- **F1.3 (2–3 days) Runtime boundary proof:** minimal guest-memory/ABI shim
  letting one lifted function call another and receive Win32 stdcall arguments;
  create a private harness binary that runs on Android arm64.
- **F1.4 (1 day) Go/no-go report:** measure how many chosen functions lift
  cleanly; count blocker classes and estimated effort; recommend CONTINUE/STOP.
- **Kill criteria (STOP, spend nothing):** cannot get a non-trivial call chain
  running on arm64 within about 10–14 days; blocker rate >~50% of sampled
  functions without a clear fix; or no viable path to OpenGL/OpenAL/Steam/Lua
  shims under Android.

### Phase 2 — Private boot prototype (only after Phase 1 CONTINUE)

Rough estimate: **3–6+ months** of focused work; risk remains high; no promise.

- Recompile CRT/WinMain/init/event loop to arm64; implement the needed
  Win32/OpenGL/OpenAL/Lua/Steam shims.
- Target: the app launches on Android, opens a window, draws at least one frame,
  and responds to touch/keyboard/pad input; logs guest PC/interpreter fallbacks;
  packages only for private/local install; no tracked game bytes.

### Phase 3 — Gameplay slice and beyond (long-term, optional)

- Expand recompilation coverage, worker threads, shaders, audio, and assets;
  differential-test against the original.
- Full Repentance+ parity is **not promised**; it could take **1–2+ years** solo
  or never happen. Do not spend money expecting a 15–30-day finish.

## Budget and model rules

- Spend **$0** until Phase 1 F1.4 returns CONTINUE.
- Use free/cheap models and local tools only.
- No paid credits solely for architecture essays; a stronger paid model only
  becomes worth considering after a passing feasibility report.
- Keep session context/handoff files concise so new chats can resume; guard
  memory/context usage.

## Ready-to-paste kickoff prompt for a fresh chat

```text
Read .swarm/handoff-static-recomp.md, .swarm/static-recomp-plan.md, and
docs/static-recomp-plan.md.
We are executing the private/local BO2-style static-recompilation pivot for the
owner's own Steam isaac-ng.exe -> Android arm64. No Nicalis-derived code, assets,
or recompiled output may enter this public repository; keep all recompiled
artifacts private/gitignored. The clean-room engine is parked/fallback.

Execute only Phase 1 F1.1 (binary inventory) now: produce a bounded report of the
PE32 inventory (functions, imports, CRT entry, thin slice, hazards) and stop for
review before F1.2. Budget $0. Use a cheap/free model. Do not promise a
full-game timeline. Record exact measurements and never commit Nicalis bits to
the public repo.
```

## Verification checklist for any related change

- `git status --short` shows only intended public doc/tool files; no game files,
  recompiled code, archives, or backup artifacts staged.
- `rg -ni 'nicalis|isaac-ng|steamapps'` appears only in docs that explicitly
  state private/local/owned use (no code or assets).
- Every new doc states the public/private boundary and avoids stale clean-room
  "active plan" claims.
- Public docs link to this plan; old clean-room plan docs are marked
  parked/superseded for the active direction.
- No deletions of old worktrees or branches without explicit confirmation that
  content is preserved.
