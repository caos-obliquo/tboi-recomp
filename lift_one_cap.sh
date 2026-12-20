#!/usr/bin/env bash
# Lift one function under a hard address-space cap so a lifter memory blowup
# fails with bad_alloc/ulimit instead of OOM-killing the whole host/session.
# Usage: bash lift_one_cap.sh <va_hex:size> [cap_kb=6291456]
set -u
cd /home/caos/src/isaac-engine/.swarm/recomp-work || exit 1
spec="$1"
cap_kb="${2:-6291456}"
va="${spec%%:*}"
log="lifted/${va}.lift.log"
(
  ulimit -v "$cap_kb"
  timeout 300 python3 remill_lift.py lifted "$spec"
) > "$log" 2>&1
rc=$?
echo "lift $spec rc=$rc (cap_kb=$cap_kb)"
tail -8 "$log"
exit 0
