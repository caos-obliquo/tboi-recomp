# NEXT SESSION — static-recomp Phase 1 (token-lean start)

Read this file first. Do NOT re-read whole plan docs unless a question is not
answered here. Reference: `.swarm/recomp-work/F1.1-INVENTORY.md` (full state).
Private versioned mirror (git-excluded from public repo):
`https://github.com/caos-obliquo/tboi-recomp-private` main @ `__SESSION_HEAD__`
(nested repo at `.swarm/recomp-work/.git`; push with
`git -c credential.helper= -c credential.helper='!gh auth git-credential' push origin main`).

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
