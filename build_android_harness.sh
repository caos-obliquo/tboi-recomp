#!/usr/bin/env bash
# Build the host-validated Remill harnesses as Android arm64 executables.
# Host clang 23 lowers the LLVM IR (NDK clang 21 cannot parse newer IR
# attributes); NDK r29 clang 21 compiles/links the C harness against the
# Android sysroot.
set -u
cd "$(dirname "$0")"
NDK=tools/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin
API=24
rc=0
while read -r fn short; do
  ll="lifted/0x${fn}.ll"
  obj="lifted/0x${fn}.android.o"
  src="remill-harness/harness_${short}.c"
  out="remill-harness/harness_${short}_android"
  if ! clang --target=aarch64-linux-android${API} -O2 -fPIE -c "$ll" -o "$obj" 2>"$obj.log"; then
    echo "IR-FAIL $fn"; rc=1; continue
  fi
  if ! "$NDK/clang" --target=aarch64-linux-android${API} -O2 -fPIE -pie "$src" "$obj" -o "$out" 2>"$out.log"; then
    echo "LINK-FAIL $fn"; tail -5 "$out.log"; rc=1; continue
  fi
  echo "OK $out $(stat -c%s "$out") bytes"
done <<'EOF'
0040a300 40a300
0040b890 40b890
0040c090 40c090
00416840 416840
004223a0 4223a0
00430a60 430a60
00435350 435350
004431a0 4431a0
004d5850 4d5850
006b3500 6b3500
EOF
exit $rc
