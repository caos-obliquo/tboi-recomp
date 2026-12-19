# tboi-recomp-private

Private/local static-recompilation workspace for the owner's Steam
`isaac-ng.exe` (target: Android arm64, tracked publicly as issue #225).

**Private only.** Nothing from this repository may be copied into the public
`tboi-recomp` clean-room repository. Large local toolchains, the Wine prefix,
the Ghidra project and game binaries are gitignored and must stay local.

## Start here

- `NEXT-SESSION.md` — current state and ordered TODO for the next session.
- `F1.1-INVENTORY.md` — full measured inventory and loader/OEP notes.
- `F1.2-LIFT.md` — lifter proof results and limitations.
- `skeleton/` — tiny guest-memory + lifted function + host harness proof.

## Layout

| Path | Purpose |
|---|---|
| `*.py` | local analysis/selection/lifter scripts |
| `ghidra_scripts/` | Ghidra headless scripts (`AnalyzeLoader.java`, `DumpInventory.java`) |
| `skeleton/` | private F1.2 proof: LLVM IR, objects, harness |
| `ghidra-functions.csv` | inventory export (21,561 functions) |
| `bind_925390_disasm.txt` | static disassembly of the `.bind` loader |
| `*.log`, `winedbg*_cmds.txt` | recorded probe logs and command files |

## Local tools

Ghidra 12.2 headless needs JDK 25. Exact commands are in
`NEXT-SESSION.md`. The game executable is read from the owner's local Steam
install; it is never committed.

## CI

`.github/workflows/ci.yml` runs only host-safe checks:

- reject tracked `tools/`, `wineprefix/`, Ghidra projects, `*.exe`, `*.dll`,
  `*.iso`;
- Python syntax check on the tracked scripts;
- compile `skeleton/isaec_lifted.ll` to an AArch64 object and run the host
  skeleton harness (expects `RESULT PASS`).

Ghidra and Wine runs are local-only, never CI.

## Workflow

- Use private issues for concrete static-recomp work; prefix findings with
  `finding:` when they record a measurement.
- One branch per issue; open a PR and squash-merge it (manual squash on this
  private repo: GitHub auto-merge/branch protection require GitHub Pro);
  delete the branch after merge.
- Public-safe status goes to the public tracker issue #225; raw game-derived
  material stays here.
