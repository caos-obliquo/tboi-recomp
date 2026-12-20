#!/usr/bin/env bash
# Recompile the 6 re-lifted functions to AArch64 objects.
set -u
cd /home/caos/src/isaac-engine/.swarm/recomp-work || exit 1
for n in 0x0040a0d0 0x0040bfa0 0x0041bc20 0x0070a590 0x00943210 0x0096c4c0; do
  clang --target=aarch64-linux-gnu -O2 -c "lifted/$n.ll" -o "lifted/$n.aarch64.o" 2> "lifted/$n.aarch64.log"
  rc=$?
  if [ $rc -eq 0 ]; then
    echo "OK $n $(stat -c %s "lifted/$n.aarch64.o")"
  else
    echo "FAIL $n"
    tail -3 "lifted/$n.aarch64.log"
  fi
done
exit 0
