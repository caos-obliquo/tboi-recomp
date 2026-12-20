# Remill v6.0.1 build recipe (private/local, LLVM 22)

Spike dir: `.swarm/recomp-work/remill-spike/` (1.7G, gitignored — build artifacts).
Remill pinned commit: `0e324aee8c67a63ec759ef379dcfafa0b3cb1448` (tag v6.0.1).

## Toolchain (LLVM 22 from Arch Linux Archive)

Downloaded into `remill-spike/`:
- https://archive.archlinux.org/packages/l/llvm22/  (llvm22 + llvm-libs22, 22.1.8-2)
- https://archive.archlinux.org/packages/c/clang22/ (clang22, 22.1.8-1)

Extracted to `remill-spike/llvm22-root/usr` and `remill-spike/clang22-root/usr`.
Host clang 23 cannot build remill (remill supports LLVM 17-22).

## Build steps

1. Clone remill at 0e324aee into `remill-spike/remill`.
2. Superbuild deps (gflags, glog, googletest, mbuild, xed):
   ```
   cmake -G Ninja -S remill/dependencies -B deps-build \
     -DUSE_EXTERNAL_LLVM=ON \
     -DCMAKE_PREFIX_PATH:PATH=$SPIKE/llvm22-root/usr \
     -DCMAKE_INSTALL_PREFIX:PATH=$SPIKE/remill-install \
     -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++
   cmake --build deps-build --parallel 12
   ```
3. Main remill build (`remill-build2`):
   ```
   cmake -G Ninja -S remill -B remill-build2 \
     -DCMAKE_BUILD_TYPE=Release \
     -DCLANG_PATH=$SPIKE/clang22-root/usr/lib/llvm22/bin/clang++ \
     -DCMAKE_PREFIX_PATH="$SPIKE/remill-install;$SPIKE/llvm22-root/usr" \
     -DCMAKE_C_COMPILER=$SPIKE/clang22-root/usr/lib/llvm22/bin/clang \
     -DCMAKE_CXX_COMPILER=$SPIKE/clang22-root/usr/lib/llvm22/bin/clang++
   cmake --build remill-build2 --target remill-lift-22
   cmake --build remill-build2 --target x86 x86_avx   # semantics bitcode
   ```
   Outputs: `remill-build2/bin/lift/remill-lift-22`,
   `remill-build2/lib/Arch/X86/Runtime/x86.bc`.

## Run

```
export LD_LIBRARY_PATH=$SPIKE/llvm22-root/usr/lib:$SPIKE/clang22-root/usr/lib
$SPIKE/remill-build2/bin/lift/remill-lift-22 \
  --os windows --arch x86 --address 0x435350 --entry_address 0x435350 \
  --bytes <hex> --ir_out out.ll --bc_out out.bc
```

Wrapper: `python3 .swarm/recomp-work/remill_lift.py <out_dir> <va_hex:size> ...`
(uses `tools/pe_vaddr.py` with RVA, see F1.2-LIFT.md).
