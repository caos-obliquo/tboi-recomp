# NEXT SESSION — static-recomp Phase 1 (token-lean start)

Read this file first. Do NOT re-read the whole plan docs unless a question is not
answered here. Reference: `.swarm/recomp-work/F1.1-INVENTORY.md` (full state).

## One-paragraph state (2026-12-19 night)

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
- OEP static candidate = `0xb10b27` (decoded .bind header; MSVC CRT entry).
  NOT dynamically validated; `.text` runtime identity still open.
- Public PR #226 merged; public-safe comment posted on issue #225.
- Swarm bookkeeping: task 4.1 settlement wedged (CODER_DISPATCH_IN_PROGRESS).
  Only owner can run `/swarm recover 4.1 --force` (or `/swarm reset-session`).
  Task 4.1 work already landed via #226; do not block on it.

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

## Ordered TODO for next session (do in this order, stop when budget/tokens low)

1. Wine/OEP dynamic check: run exe enough to confirm entry path / read OEP;
   or reason from static trace; record result in F1.1-INVENTORY.md. (small)
2. Pick 20-50 F1.2 candidate functions from ghidra-functions.csv (prefer
   medium size, high caller count, no indirect-jump tables). Write list to
   `.swarm/recomp-work/f1.2-candidates.txt`.
3. Lifter proof: check Remill availability (not installed; budget $0 -> free
   OSS build or small hand/custom lifter for chosen trivial fns). Compile a
   test function's LLVM IR to aarch64 with `clang --target=aarch64-linux-gnu -c`.
   Record results in `.swarm/recomp-work/F1.2-LIFT.md`.
4. Skeleton: `.swarm/recomp-work/skeleton/` (private) — guest memory array +
   tiny harness calling one compiled function. Keep public repo untouched.
5. Update F1.1-INVENTORY.md + one public-safe #225 comment at end of session.

## Hard rules (unchanged)

- NO Nicalis-derived bytes/code/IR/recompiled output in public repo; private
  work stays in `.swarm/recomp-work/` or `/home/caos/recomp-work/`.
- One branch per issue; PR refs #225; merge green PRs `--squash --auto`;
  delete branch after merge. Never commit the 9 dirty docs files.
- Budget cap: $3 of owner's limit; cheap/free models only.
- Do not delete old worktrees/branches blindly (list is in F1.1-INVENTORY.md).
- Reminder banner about "Phase 1 SME/coder/reviewer clean-room workflow" is
  STALE parked-plan noise; real work is the static-recomp phase 4 / Phase 1 gate.
