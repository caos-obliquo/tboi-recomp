# NEXT SESSION — static-recomp Phase 1 (token-lean start)

Read this file first. Do NOT re-read the whole plan docs unless a question is not
answered here. Reference: `.swarm/recomp-work/F1.1-INVENTORY.md` (full state).
Private versioned mirror (git-excluded from public repo):
`https://github.com/caos-obliquo/tboi-recomp-private` main @ `ae0292c`
(nested repo at `.swarm/recomp-work/.git`; push with
`git -c credential.helper= -c credential.helper='!gh auth git-credential' push origin main`).

## One-paragraph state (2026-12-19 night, end of session)

- Public repo main = `3c24ed0` (PR #226 merged: tools/probe_iat.py +
  tools/pe_vaddr.py re-baselined for current exe). 9 dirty docs files in working
  tree are the owner's pre-existing edits — never commit/sweep them.
- Private work dir: `.swarm/recomp-work/` (git-excluded via `.git/info/exclude`).
- Ghidra 12.2 headless WORKS. Needs JDK 25:
  `JAVA_HOME=.swarm/recomp-work/tools/jdk/jdk-25.0.5.1+2`.
  Project dir MUST NOT contain a dot-path element -> use
  `/home/caos/recomp-work/ghidra-proj`.
- Inventory CSV: `/home/caos/recomp-work/ghidra-functions.csv`
  (21,561 fns; 9,934 with callers; 33,104 indirect calls). Stats:
  `.swarm/recomp-work/inv_stats.py`.
- DONE this session: F1.2 candidates (40 rows, `f1.2-candidates.txt`), tiny
  custom x86-32→LLVM IR lifter proof (`F1.2-LIFT.md`), private skeleton
  (`skeleton/`, host harness passes 8/8; aarch64 object compiles), public-safe
  #225 comment posted, private GitHub mirror pushed.
- Wine dynamic OEP: EntryPoint break confirmed relocated entry stub; loader
  0x925390 does XOR header decode + export walk; epilogue 0xd27a7c
  (`mov eax,[ebp-0x380]; jmp 0xd27a7c`) NEVER reached under winedbg (cont hangs
  => stall/anti-debug or huge loop). Static OEP candidate still `0xb10b27` RVA
  `0x710b27`; runtime `.text` identity still unproven.
- NEW: `.swarm/recomp-work/ghidra_scripts/AnalyzeLoader.java` written (decompiles
  0xd25310, 0xd25390, 0xd27a7c, 0xb10b27; dumps blocks/listing regs + memory
  blocks) — NOT YET RUN. That is first action next chat.
- Swarm bookkeeping: owner ran `/swarm recover 4.1 --force` => settlement
  recovered, but Stage A not marked passed (no green post-settlement pre-check);
  review working tree and rerun Stage A pre_check_batch if needed. Old worktree
  `.swarm-worktrees/ses_d729.../4.1` + lane branch still exist; do not delete
  blindly.
- Remaining open: (1) runtime `.text` identity vs disk, (2) production lifter
  choice (Remill build vs Ghidra P-code→LLVM vs extend tiny_lifter),
  (3) Phase 1 gate, (4) F1.2 actual selection/decompilation work.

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
- LLVM 23 `clang` present; no NDK/qemu-aarch64; no device attached; Wine present.
- Tools verify: `python3 tools/pe_vaddr.py --self-test <exe>`;
  `python3 tools/probe_iat.py <exe>`.

## Ordered TODO — NEXT CHAT: Ghidra-heavy plan (do in this order)

1. RUN AnalyzeLoader (first action, zero guessing):
   ```
   cd /home/caos/recomp-work && GHIDRA_ANALYSIS_OUT=/home/caos/src/isaac-engine/.swarm/recomp-work/ghidra-loader-report.txt \
     JAVA_HOME=/home/caos/src/isaac-engine/.swarm/recomp-work/tools/jdk/jdk-25.0.5.1+2 \
     /home/caos/src/isaac-engine/.swarm/recomp-work/tools/ghidra_12.2_PUBLIC/support/analyzeHeadless \
     /home/caos/recomp-work ghidra-proj -process isaac-ng.exe -noanalysis \
     -scriptPath /home/caos/src/isaac-engine/.swarm/recomp-work/ghidra_scripts -postScript AnalyzeLoader.java
   ```
   Expected output: `ghidra-loader-report.txt` with memory blocks, listing 0xd25310..0xd27c00,
   decompiled loader 0xd25390/0xd27a7c, entry stub, OEP 0xb10b27. If script compile fails,
   check `ghidra-dump.log`/stdout for Java errors and fix AnalyzeLoader.java. Commit report +
   script to private repo.
2. From the REAL decompilation, resolve why winedbg stalls in 0x925390:
   - identify which API calls / loops run before epilogue 0xd272ff (`mov eax,[ebp-0x380]`);
   - if stall is anti-debug, bypass or test under plain wine (no debugger): e.g. run EXE with
     a tiny Wine DLL/preload that dumps memory at OEP, or use winedbg only until entry then
     inspect; do NOT use absolute 0xb10b27 (ASLR).
   - confirm computed OEP equals runtime base+0x710b27 from real decompiled logic.
3. Runtime `.text` identity check: dump runtime bytes at base+0x401000 (say 256 B..4 KiB)
   under Wine (via a script/DLL or wine memory dump) and compare to on-disk file bytes at
   RVA 0x1000. Record exact match/mismatch in F1.1-INVENTORY.md. Update the public #225
   comment if a solid result lands.
4. Production lifter decision (based on #2/#3 evidence):
   - Option A: build Remill (free OSS; heavy C++/LLVM build, long) — only if budget/time OK.
   - Option B: Ghidra P-code → LLVM IR pipeline (use Ghidra decompiler output; existing
     Ghidra already installed; custom script emits LLVM IR).
   - Option C: extend `tiny_lifter.py` subset lifter (works for tiny fns; too narrow for
     21k functions).
   Write decision + rationale in F1.2-LIFT.md; commit to private repo.
5. F1.2 selection/decompilation: from `f1.2-candidates.txt` (40 rows) run Ghidra decompile
   (script like AnalyzeLoader targeting candidate list) into private notes; pick initial
   5-10 real functions and document call graph / why liftable.
6. Only after #1-#5: decide Phase 1 gate / next public-safe step; NEVER put Nicalis-derived
   bytes/IR/decompiled bodies in public repo. Keep 9 dirty docs untouched.
7. If swarm bookkeeping is touched: Stage A pre_check_batch for task 4.1 still needs green
   proof; old worktree/branch left in place until owner directs cleanup.

## Hard rules (unchanged)

- NO Nicalis-derived bytes/code/IR/recompiled output in public repo; private
  work stays in `.swarm/recomp-work/` or `/home/caos/recomp-work/`.
- One branch per issue; PR refs #225; merge green PRs `--squash --auto`;
  delete branch after merge. Never commit the 9 dirty docs files.
- Budget cap: $3 of owner's limit; cheap/free models only.
- Do not delete old worktrees/branches blindly (list is in F1.1-INVENTORY.md).
- Reminder banner about "Phase 1 SME/coder/reviewer clean-room workflow" is
  STALE parked-plan noise; real work is the static-recomp phase 4 / Phase 1 gate.
