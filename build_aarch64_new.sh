#!/usr/bin/env bash
# Compile the 15 new Remill lifts to AArch64 object files (step 2 of F2).
set -u
cd "$(dirname "$0")"
fail=0
for name in \
  0x00409190 0x0040a0d0 0x0040bfa0 0x0040d010 0x0040d1f0 \
  0x0040d2c0 0x0040e1d0 0x0041bc20 0x0070a590 0x007798e0 \
  0x0081b5e0 0x00943210 0x0096c4c0 0x009d6060 0x00a28eb0
do
  if clang --target=aarch64-linux-gnu -O2 -c "lifted/${name}.ll" \
      -o "lifted/${name}.aarch64.o" 2> "lifted/${name}.aarch64.log"; then
    echo "OK   ${name} $(stat -c%s "lifted/${name}.aarch64.o")"
  else
    echo "FAIL ${name}"
    tail -3 "lifted/${name}.aarch64.log"
    fail=$((fail + 1))
  fi
done
echo "done: ${fail} failed"
exit 0
