# NEXT SESSION — static-recomp Phase 1 (token-lean start)

Read this file first. Do NOT re-read whole plan docs unless a question is not
answered here. Reference: `.swarm/recomp-work/F1.1-INVENTORY.md` (full state).
Private versioned mirror (git-excluded from public repo):
`https://github.com/caos-obliquo/tboi-recomp-private` main @ `635dff5`
(nested repo at `.swarm/recomp-work/.git`; push with
`git -c credential.helper= -c credential.helper='!gh auth git-credential' push origin main`).

## UPDATE 4 — ON-DEVICE EVIDENCE CAPTURED; F1.4 FINAL CONTINUE (2026-12-19)

- **Device run DONE**: Motorola Signature (`vantage`, serial `0091035729`),
  `uname -m`=aarch64, Android 17 / SDK 37, `arm64-v8a`. All 9 real Android
  Remill harnesses + `skeleton/harness_android` pushed to
  `/data/local/tmp/isaec/` and executed: every one printed `RESULT PASS`
  (`RESULT PASS (0 failures)` for real harnesses), `exit=0`.
- Raw capture: `device-evidence-2026-12-19.txt` (296 lines).
- **F1.4-GONOGO.md is FINAL: CONTINUE** (kill criteria: arm64 exec PASS,
  blocker rate 2/30 below 50%; shim path still unprobed — Phase 2 risk).
- Private commit on branch `docs/225-f14-android-crossbuild` (PR #2 open);
  public repo untouched apart from one public-safe #225 comment.
- Remaining Phase 2 work: x87 fallback (Unicorn-style / f80 pass), indirect-call
  strategy (33,104 sites), Android shim probes, start F2 against the plan.

## UPDATE 3 — Android cross-build done; F1.4 draft; device evidence PENDING (2026-12-19)

- **x87 decision closed**: GlobalISel also crashes; no cheap f80 lowering. Known
  AArch64 x86_fp80 limitation; planned fallback = Unicorn-style emulated path
  (or small f80 pass) for the 2 x87 funcs (0x40a0d0, 0x40a300). Not a blocker.
- **NDK r29 installed** (Pkg.Revision 29.0.14206865) at
  `.swarm/recomp-work/tools/android-ndk-r29` (gitignored). NDK clang 21 can't
  parse Remill IR (`nocreateundeforpoison`); host clang 23 does `-c` IR ->
  `lifted/0x<fn>.android.o`, NDK links. Script: `build_android_harness.sh`.
- **9/10 Android harnesses built** (ELF64 AArch64 PIE, Android 24):
  `remill-harness/harness_{40b890,40c090,416840,4223a0,430a60,435350,4431a0,4d5850,6b3500}_android`;
  0x40a300 fails as expected. `skeleton/harness_android` also built.
- **No device attached** (`adb devices -l` empty) — on-device evidence PENDING
  owner (connect Motorola Signature, approve RSA, run exes in /data/local/tmp;
  exact steps in `F1.4-GONOGO.md` §5). Never fabricate; host x86_64 doesn't count.
- **F1.4 draft** at `F1.4-GONOGO.md` (verdict left PENDING device evidence;
  provisional lean CONTINUE). F1.2-LIFT.md UPDATE 3 and F1.1-INVENTORY UPDATE 3
  updated.

## UPDATE 2 — F2 Remill spike COMPLETE (2026-12-19 late session)

- **10/10 selected funcs host-validated PASS** (`remill-harness/`): 0x435350
  13/13, 0x40c090 9/9, 0x40b890 10/10, 0x4223a0 16/16, 0x430a60 30/30,
  0x4d5850 26/26, 0x4431a0 75/75, 0x40a300 37/37, 0x416840 32/32, 0x6b3500
  28/28. Shared `harness_remill.h`; `ws_table.h` (whitespace table VA 0xb3e660).
- **30 functions lifted** (10 selected + 20 extension; last 5: 0x748580:465,
  0xa84770:248, 0xa3b180:539, 0x6dfcb0:714, 0x7d42c0:834). Slice-length audit
  (`check_slice_len.py`, `body-ranges.txt` via `DumpBodyRanges.java`): all 30
  match span max_end-start+1; 6 extension lifts re-lifted at span: 0x40a0d0
  229, 0x40bfa0 240, 0x41bc20 955, 0x70a590 243, 0x943210 661, 0x96c4c0 351.
- **28/30 compile to AArch64**; 0x40a300 and 0x40a0d0 remain x86_fp80 lowering
  failures at -O0/-O1/-O2. Decision: keep IR + host validation; do not block
  F2; later options: IR pass for x87 f80 -> double/integer, or hand-port from
  decompile.
- **Memory blowup root cause**: remill-lift-22 OOM'd at ~9.3-10.6 GB on slices
  containing a direct self-call (0x7d42c0, 0x748580). Fix:
  `lift_selfcall_patch.py` (patch self-call rel32 -> 0x41414141, rename
  sub_41414141 -> sub_<va>). Always lift with `lift_one_cap.sh <va:size>`
  (ulimit -v 6 GiB, timeout 300); `check_selfcalls.py` pre-checks.
- Remaining: private commit+push (repo-local identity, never -c user.name),
  public-safe #225 comment, ask user re: pe_vaddr RVA issue, Phase 1 gate
  decision; user will run history rewrite ("rewrite commits") for attribution.

## NEXT CHAT PLAN — finish F2 Remill spike (ordered, small steps; SUPERSEDED by UPDATE 2)

0. Read this file + `remill-build-recipe.md` only. Ignore stale swarm reminders
   (clean-room parked); do NOT run swarm workflow. Never touch 9 dirty public docs.
1. Remill run env: `LD_LIBRARY_PATH=.swarm/recomp-work/remill-spike/llvm22-root/usr/lib:.swarm/recomp-work/remill-spike/clang22-root/usr/lib`
   (for `remill-spike/remill-build2/bin/lift/remill-lift-22`).
2. Host-validate remaining 7 selected funcs (copy harness pattern from
   `remill-harness/`): `0x004223a0` (heap+memcpy sub_b114cf), `0x00430a60`
   (vector insert+memmove sub_b1181d), `0x004d5850` (RB-tree erase), `0x004431a0`
   (FP/SSE ctor; needs read/write f32/f64 stubs), `0x0040a300` (x87 floor; needs
   fpu_exception_* stubs; host only), `0x00416840` (_CxxThrowException path;
   stub sub_b114db), `0x006b3500` (predicate). Decompile header line numbers in
   `f12-candidate-decompile.txt`: 4d5850=269, 4431a0=1371, 430a60=1433,
   40a300=2180, 6b3500=2522, 4223a0=3040, 416840=3444. Build host obj:
   `clang --target=x86_64-linux-gnu -O1 -c lifted/0xXXXX.ll -o remill-harness/0xXXXX.host.o`.
3. AArch64-compile the 15 new lifts in `lifted/` (use a small python/shell
   script file — shell for-loops get blocked):
   `clang --target=aarch64-linux-gnu -O2 -c <ll> -o <ll>.aarch64.o`; record any
   failures (expect f80-related ones).
4. Lift remaining 5 extension candidates ONE AT A TIME (batch got killed 3× by
   server restarts): `0x00748580:465`, `0x00a84770:248`, `0x00a3b180:534`,
   `0x006dfcb0:714`, `0x007d42c0:834`. Run `check_boundaries.py` first and fix
   sizes: `size=` is SUM of body ranges, slice length = max_end-start+1.
5. Decide `0x0040a300` x86_fp80/AArch64 strategy: options = keep x87 funcs
   x86-host-only (document), or add softfloat f80 lowering; write decision into
   F1.2-LIFT.md.
6. Update F1.2-LIFT.md per-function results (all 10 + extension: lifted /
   aarch64 / host-validated) and F1.1-INVENTORY.md if needed; commit+push
   private repo.
7. Public issue tracker (public repo): post public-safe Nicalis-free comment on
   #225 (Remill spike: built, 10 lifted, 3 host-validated, 9/10 aarch64, f80
   gap, slice-length rule). Open new public issue for `tools/pe_vaddr.py` RVA
   bug (`read_va`/`va_to_offset` expect RVA; absolute VA silently reads
   garbage; fix + self-test). Ask user before posting if not already authorized.
8. Phase 1 gate decision after 10/10 validated-or-documented + 20-50 slice;
   never claim Android/device execution without NDK/device evidence.
9. Leave swarm bookkeeping untouched (4.1 Stage A unproven; old worktrees).

## UPDATE — F2 Remill spike (2026-12-19, session cut short by server restarts)

- **Remill v6.0.1 BUILT AND WORKS** (Option A confirmed): pinned commit
  `0e324aee8c67a63ec759ef379dcfafa0b3cb1448`. LLVM 22 from Arch archive
  (`llvm22`, `llvm-libs22`, `clang22` 22.1.8) extracted under
  `.swarm/recomp-work/remill-spike/` (`llvm22-root/usr`, `clang22-root/usr`);
  deps superbuild `deps-build` + `remill-install`; main build `remill-build2`.
  Binary: `remill-spike/remill-build2/bin/lift/remill-lift-22`; semantics
  bitcode: `remill-build2/lib/Arch/X86/Runtime/x86.bc` (target name `x86`,
  NOT `semantics`). Run needs
  `LD_LIBRARY_PATH=<spike>/llvm22-root/usr/lib:<spike>/clang22-root/usr/lib`.
- **Driver**: `python3 .swarm/recomp-work/remill_lift.py <out_dir> <va_hex:size> ...`
  -> `<out_dir>/0x<va8>.ll/.bc/.log`. Uses public `tools/pe_vaddr.py`, which
  expects an **RVA**, not a VA: call `pe.read_va(pe.va_to_rva(va), size)`.
  BUG in public tool: `read_va`/`va_to_offset` silently accept an absolute VA
  and read shifted garbage (no error). Fixed locally in `remill_lift.py`,
  `dump_slice.py`, `select_f12.py`; re-ran `select_f12.py` ->
  `f1.2-candidates.txt` updated (old -> `.old.txt`).
- **10 selected functions lifted** to `.swarm/recomp-work/lifted/`; **9/10
  compile for AArch64** (`clang --target=aarch64-linux-gnu -O2 -c`).
  **0x0040a300 FAILS** AArch64 codegen: backend errors
  `do not know how to soften fp_extend` / `unsupported library call operation`
  from `x86_fp80` (x87) lowering on AArch64 (also clang 22 and -O0) —
  x86-host-only until an f80/softfloat strategy exists.
- **Slice-length rule**: decompile `size=` = SUM of body-range bytes; the
  lifted slice must span `min_start .. max_end`, length = max_end - start + 1.
  Corrected 0x0040c090 -> **157** bytes, 0x0040b890 -> **184** bytes (earlier
  154/170 truncated instructions and caused spurious `__remill_error`). Other
  8 slices verified exact. Always `check_boundaries.py` new funcs.
- **Host harness** `.swarm/recomp-work/remill-harness/`: `harness_435350.c`,
  `harness_40c090.c`, `harness_40b890.c` + remill runtime stubs
  (State 3504 bytes, guest 32 MiB flat). Build host obj:
  `clang --target=x86_64-linux-gnu -O1 -c lifted/0xXXXX.ll -o remill-harness/0xXXXX.host.o`.
  **PASS**: 0x00435350 13/13, 0x0040c090 9/9, 0x0040b890 10/10 (Semantics:
  copy/flag-bits; animation-name lookup w/ SSO+mask; animation lookup
  param_2 -> sub_409ae0 else sub_409c40, not-found -> sub_a2ac20(1,...)).
- **x86 semantics mapping**: `__remill_missing_block` = control flow leaves
  the lifted byte slice (dynamic ret/continuation outside) — NOT an instruction
  gap; `__remill_function_return` = `ret`. Direct calls become external
  `sub_<addr>` declarations. Intrinsic stubs needed per function are listed in
  harness files.
- **Extension slice (interrupted)**: lifted/ now has **25 .ll** = 10 originals
  + 15 new (0x00409190, 0x0040a0d0, 0x0040bfa0, 0x0040d010, 0x0040d1f0,
  0x0040d2c0, 0x0040e1d0, 0x0041bc20, 0x0070a590, 0x007798e0, 0x0081b5e0,
  0x00943210, 0x0096c4c0, 0x009d6060, 0x00a28eb0). **5 not lifted yet**
  (server restarted 3×): 0x00748580:465, 0x00a84770:248, 0x00a3b180:534,
  0x006dfcb0:714, 0x007d42c0:834 — lift ONE at a time next session (sizes
  from candidates may be short for multi-range funcs; boundary-check).
  **No AArch64 .o yet for the 15 new lifts** (only the 9 originals).
- **NOT YET DONE** (session closed before): F1.2-LIFT.md and F1.1-INVENTORY.md
  were NOT updated with the Remill spike results; private repo commit/push NOT
  done for these files; public #225 comment not posted. Do those first.

## One-paragraph state (2026-12-19, end of Ghidra-heavy session)

- Public repo untouched this session: 9 dirty docs files in working tree are
  owner's pre-existing edits — never commit/sweep them. (Public main `3c24ed0`,
  PR #226 merged.) Public #225 comment updated for the solid results below.
- Private work dir: `.swarm/recomp-work/` (git-excluded via `.git/info/exclude`).
- Ghidra 12.2 headless WORKS with JDK 25:
  `JAVA_HOME=.swarm/recomp-work/tools/jdk/jdk-25.0.5.1+2`.
  Project dir MUST NOT contain a dot-path element -> `/home/caos/recomp-work/ghidra-proj`.
- Inventory CSV: `/home/caos/recomp-work/ghidra-functions.csv` (21,561 fns;
  9,934 with callers; 33,104 indirect calls). Stats: `.swarm/recomp-work/inv_stats.py`.
- DONE this session (all TODO #1-#5):
  1. `AnalyzeLoader.java` fixed + run -> `ghidra-loader-report.txt` (184K);
     `decode_loader.py` -> `loader-decoded.txt`; hash over config + header
     (hash field zeroed) + 0x2860 entry code + decrypted payload equals header
     expected `0x697590fc` (MATCH). Config = 34 strings; TEA-CBC payload
     (0x2ba98 bytes at VA 0xd27b70) is a PE32 Steam DRM wrapper (`inspect_inner.py`
     -> `inner-pe-info.txt`; temp `/home/caos/recomp-work/inner-pe.bin`, not in repo).
  2. Winedbg stall RESOLVED: anti-debug PEB check (`TEB=FS:[0x18]`; require
     `PEB=TEB+0x30 != 0` and `byte [PEB+2] BeingDebugged == 0`). winedbg sets
     BeingDebugged=1 -> at `0xd25e87` sets status `[EBP-1]=0x54 'T'`, jumps error
     handler `0xd273e5` -> MessageBoxA blocks under headless Xvfb and epilogue
     `0xd27a7c` is never reached. Software breakpoints inside the self-hashed
     entry region (`0xd25310..0xd27b70`, 0x2860 B) corrupt the hash -> status
     `'Q'` at `0xd26415`. Under plain Wine (BeingDebugged=0) checks pass, process
     lives ~0.16 s, exits code `0x35` (53) from the inner Steam wrapper's return
     (`0xd27072` path; TerminateProcess). OEP = runtime module base + `0x710b27`
     proven from decompiled header/loader logic (dynamic ASLR-safe: loader delta
     = entry VA arg - hdr[4], stores hdr[8]+delta at `[EBP-0x380]`; entry stub
     `ret`s to it); `0xb10b27` static -> `__security_init_cookie` ->
     `__tmainCRTStartup`. Main `.text` has NO mass-decrypt loop.
  3. Runtime `.text` identity PROVEN: at EntryPoint stop, 1024 dwords at
     `base+0x1000` read via winedbg `print *(unsigned int*)($eip - 0x924310 + 4*i)`;
     after applying 389 HIGHLOW base relocations to disk bytes, expected ==
     runtime `4096/4096` bytes, 0 mismatches (raw 3707/4096; e.g. disk operand
     `0x00b3b5e4` -> runtime `0x00e9b5e4`, delta `0x360000`); 1 type-0 reloc
     seen as padding. Files: `gen_text_cmds.py`, `winedbg-text.log`,
     `compare_runtime_text.py`, `runtime_text_compare.txt`.
  4. Production lifter DECISION: **Option A — build Remill** as production
     lifter (matches `docs/static-recomp-plan.md` + bo2-mac precedent; keeps
     Ghidra 12.2 as front end). Fallback B = Ghidra P-code -> LLVM IR. Option C
     tiny lifter kept only as pipeline proof, rejected for production.
     Feasibility gate OPEN (Remill not installed; no build attempted yet):
     first F2 action is a time-boxed pinned Remill build spike; if blocked,
     re-decide B. Written in F1.2-LIFT.md.
  5. F1.2 selection/decompilation: all 40 candidates batch-decompiled by
     `ghidra_scripts/DecompileCandidates.java` -> `f12-candidate-decompile.txt`
     (236K; 40/40 have 0 computed jumps; 0x0086xxxx virtual cluster deferred:
     31-45 computed calls, 66-795 callers). `f12_callgraph.py` -> `f12-callgraph.txt`.
     10 selected functions documented in F1.2-LIFT.md with call graph/liftability
     (0x00435350, 0x0040c090, 0x0040b890, 0x004223a0, 0x00430a60, 0x004d5850,
     0x004431a0, 0x0040a300, 0x00416840, 0x006b3500).
- Remaining open / next:
  1. Time-boxed Remill build spike (pinned revision); if blocked, implement
     fallback B (Ghidra P-code -> LLVM IR) decision.
  2. Lift the 10 selected functions (start 0x00435350 + 0x0040c090;
     004431a0/0040a300 are FP/SSE; 004223a0/00430a60 are heap/container;
     00416840 is exception-risk), validate against guest-memory host harness,
     then extend to a 20-50 function call-graph slice; defer 0x0086xxxx virtual
     dispatch until an indirect-call/vtable strategy exists.
  3. Android NDK link/device run only after an AArch64 binary exists; gate on
     owner device evidence.
  4. Optional: live OEP observation (avoid breakpoint inside hashed region or
     bypass BeingDebugged); NOT required for F1.2.
  5. Phase 1 gate / next public-safe step.
  6. Swarm bookkeeping (untouched): Stage A pre_check_batch for task 4.1 still
     needs green proof; old worktree `.swarm-worktrees/ses_d729.../4.1` + lane
     branch exist — do not delete blindly.

## Exact commands (copy-paste, no rediscovery)

Ghidra process existing project:
```
cd /home/caos/recomp-work && JAVA_HOME=/home/caos/src/isaac-engine/.swarm/recomp-work/tools/jdk/jdk-25.0.5.1+2 \
  /home/caos/src/isaac-engine/.swarm/recomp-work/tools/ghidra_12.2_PUBLIC/support/analyzeHeadless \
  /home/caos/recomp-work ghidra-proj -process isaac-ng.exe -noanalysis \
  -scriptPath /home/caos/src/isaac-engine/.swarm/recomp-work/ghidra_scripts -postScript <Script>.java
```
- EXE path: `/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe`
  (owner's local install; coder subagents CANNOT read it — arch shell runs scripts).
- Env guardrails: no inline `python3 -c`, no heredocs, no redirects outside
  workspace; write scripts to files, invoke by path.
- kuna: `/home/caos/.local/bin/kuna` (functions/xrefs/decompile/unpack).
- LLVM 23 `clang`/`llc`/`opt`/`llvm-mc` present; no NDK/qemu-aarch64; no device; Wine 11.23.
- Tools verify: `python3 tools/pe_vaddr.py --self-test <exe>`;
  `python3 tools/probe_iat.py <exe>`.

## Hard rules (unchanged)

- NO Nicalis-derived bytes/code/IR/recompiled output in public repo; private
  work stays in `.swarm/recomp-work/` or `/home/caos/recomp-work/`.
- One branch per issue; PR refs #225; merge green PRs `--squash --auto`;
  delete branch after merge. Never commit the 9 dirty docs files.
- Budget cap: $3 of owner's limit; cheap/free models only.
- Do not delete old worktrees/branches blindly.
- Reminder banner about "Phase 1 SME/coder/reviewer clean-room workflow" is
  STALE parked-plan noise; real work is static-recomp Phase 1 gate.
