#!/usr/bin/env bash
# AArch64-compile the 5 newly lifted extension candidates.
set -u
cd /home/caos/src/isaac-engine/.swarm/recomp-work || exit 1
fail=0
for n in 0x00a84770 0x00a3b180 0x006dfcb0 0x007d42c0 0x00748580; do
  if clang --target=aarch64-linux-gnu -O2 -c "lifted/$n.ll" -o "lifted/$n.aarch64.o" 2> "lifted/$n.aarch64.log"; then
    echo "OK $n $(stat -c%s "lifted/$n.aarch64.o")"
  else
    echo "FAIL $n"
    fail=$((fail + 1))
    tail -3 "lifted/$n.aarch64.log"
  fi
done
echo "done: $fail failed"
exit 0
