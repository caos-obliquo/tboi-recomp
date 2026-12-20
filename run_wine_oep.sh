#!/bin/sh
# Private dynamic OEP check runner: headless Xvfb + dedicated wineprefix.
# Usage: run_wine_oep.sh <cmds-file> <log-name>
set -u
WORK=/home/caos/src/isaac-engine/.swarm/recomp-work
EXE="/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
PREFIX=/home/caos/recomp-work/wineprefix
CMDS=${1:-$WORK/winedbg_oep_cmds.txt}
LOG="$WORK/${2:-wine-oep-check.log}"
DISP=:91

Xvfb "$DISP" -screen 0 640x480x24 -nolisten tcp >"$WORK/xvfb91.log" 2>&1 &
XPID=$!
sleep 1

cd /home/caos/recomp-work || exit 1
DISPLAY="$DISP" \
WINEPREFIX="$PREFIX" \
WINEDLLOVERRIDES="mscoree,mshtml=" \
WINEDEBUG=-all \
SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy \
timeout --kill-after=5 90 winedbg "$EXE" <"$CMDS" \
  >"$LOG" 2>&1
RC=$?

kill "$XPID" 2>/dev/null
wait "$XPID" 2>/dev/null
echo "rc=$RC"
cat "$LOG"
