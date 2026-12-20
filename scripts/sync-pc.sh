#!/bin/bash
# Import the PC Steam profile (Repentance+ saves) and mods into the phone app.
#
#   scripts/sync-pc.sh            # saves + mods
#   scripts/sync-pc.sh saves      # saves only
#   scripts/sync-pc.sh mods       # mods only
#
# Saves: Steam userdata/<id>/250900/remote/rep+persistentgamedataN.dat and
# rep+gamestateN.dat -> native names under saves/documents/my games/...  (via
# the upstream host/import_pc_saves.py; also copies options.ini and mod data).
# Mods:  <game>/mods/ -> files/game/mods/ (the app enables ISAAC_NATIVE_MODS).
# The app must be installed and USB debugging connected.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
pkg=org.tboi.recomp
what="${1:-all}"
steam="${STEAM:-$HOME/.local/share/Steam}"
game="$steam/steamapps/common/The Binding of Isaac Rebirth"
stage="$root/logs/pc-sync"
mkdir -p "$stage"

adb wait-for-device
adb shell am force-stop "$pkg" || true

push_tar() {   # push_tar <local tar> <dest relative to files/game/>
  adb push "$1" /data/local/tmp/sync.tar >/dev/null
  adb shell chmod 644 /data/local/tmp/sync.tar
  adb shell "run-as $pkg sh -c 'mkdir -p files/game/$2 && cd files/game/$2 && tar xf /data/local/tmp/sync.tar'" 2>&1 | grep -v "^$" || true
  adb shell "rm -f /data/local/tmp/sync.tar" >/dev/null 2>&1 || true
}

if [ "$what" = all ] || [ "$what" = saves ]; then
  imp="$root/src/erofey88/sources/isaac-switch-native/host/import_pc_saves.py"
  python3 "$imp" --out "$stage/saves" --game "$game"
  if [ -d "$stage/saves/data" ]; then
    tar -C "$stage/saves" -cf "$stage/saves.tar" documents data
  else
    tar -C "$stage/saves" -cf "$stage/saves.tar" documents
  fi
  push_tar "$stage/saves.tar" saves
fi

if [ "$what" = all ] || [ "$what" = mods ]; then
  if [ ! -d "$game/mods" ]; then
    echo "no mods folder at $game/mods" >&2
    exit 1
  fi
  tar -C "$game/mods" -cf "$stage/mods.tar" .
  push_tar "$stage/mods.tar" mods
fi

adb shell am start -n "$pkg/.IsaacActivity" >/dev/null
echo "synced ($what) and launched $pkg"
