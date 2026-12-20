Phase 1 progress update — lifting proof expanded (private/local work only; no game bytes, lifted IR, or recompiled output leave the local machine):

- Production lifter: Remill v6.0.1 (pinned revision) built locally on host LLVM 22 and adopted as the production x86-32 -> LLVM IR lifter. The earlier tiny prototype remains only as pipeline proof.
- Volume: 30 functions now lifted to LLVM IR (10 selected exemplars + 20 extension candidates), after a slice-length audit against Ghidra body spans (slice length = max body end - start + 1; 6 slices originally cut short were re-lifted).
- Semantic validation: all 10 selected exemplars pass host-side semantic harness runs against the lifted IR (10/10; 276 checks total), covering scalar copy, SSO string ops, heap alloc/memcpy, vector insert/memmove, RB-tree erase, FP/SSE ctor, x87 floor, XML-ish parser + exception path, and a branchy predicate.
- AArch64 retarget: 28/30 lifted functions compile with clang --target=aarch64-linux-gnu -O2 -c into AArch64 objects. The two remaining ones (both x87-heavy) hit an LLVM AArch64 backend limitation lowering x86_fp80 ("do not know how to soften fp_extend" / "unsupported library call operation", at all optimization levels). Decision: accept as a known limitation for now, keep the host-validated IR, and revisit with an x87 lowering pass or C re-implementation.
- Lifter robustness finding: slices containing a self-recursive direct call make the Remill lifter allocate ~10 GB (OOM-killed on the host). Worked around by rewriting the in-slice self-call target to a sentinel external call and renaming the symbol back in the emitted IR; lifts now run under a 6 GiB address-space cap with timeout.
- No game data or derived code was added to the public repo; all lifted artifacts and scripts stay in the local excluded work directory.

Phase 1 gate: stays open — next is linking lifted objects into a runnable AArch64 runtime harness (no NDK/qemu/device here) and owner-side device evidence.
