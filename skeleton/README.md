# Private F1.2 recompilation skeleton (never commit)

Private proof-of-concept for guest memory + lifted functions + harness. All
artifacts here derive from the owner's local `isaac-ng.exe` and MUST stay out of
the public repository.

## Files

- `../tiny_lifter.py` — narrow x86-32 subset decoder -> LLVM IR generator.
- `isaec_lifted.ll` — generated IR for `isaec_fn_0041e9a0`, `isaec_fn_0069ab50`.
- `isaec_lifted.aarch64.o` — `clang --target=aarch64-linux-gnu -c` object (AArch64).
- `isaec_lifted.host.o` — x86_64 host build of the same IR.
- `harness.c` — guest-memory array + external callee stub + semantic checks.
- `harness_host` — host executable (currently prints `RESULT PASS`, 8/8 checks).
- `harness.aarch64.o` — freestanding AArch64 object (no link: no sysroot/device).

## Reproduce

See `../F1.2-LIFT.md` for the exact commands and observed results.
