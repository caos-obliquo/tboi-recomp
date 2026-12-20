#!/bin/bash
# Install the Steam Cloud refresh token on the phone for on-device sync.
#
#   scripts/push-steam-token.sh [path/to/steam-token.txt]
#
# Default source: src/erofey88/sources/isaac-switch-native/build/steam-cloud/steam-token.txt, written by
#   python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
#   python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
# The file is pushed into the app's private game folder as files/game/steam-token.txt
# (read by NativeBridge.start before the game starts). The token is never echoed.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
pkg=org.tboi.recomp
src="${1:-$root/src/erofey88/sources/isaac-switch-native/build/steam-cloud/steam-token.txt}"

if [ ! -f "$src" ]; then
  echo "no token file at $src" >&2
  echo "run: python3 $root/src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login" >&2
  echo "then: python3 $root/src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file" >&2
  exit 1
fi
grep -q '^steamid=' "$src" && grep -q '^token=' "$src" || {
  echo "$src does not look like a steam-token.txt (needs steamid= and token= lines)" >&2
  exit 1
}

adb wait-for-device
adb shell am force-stop "$pkg" || true
adb push "$src" /data/local/tmp/steam-token.txt >/dev/null
adb shell chmod 600 /data/local/tmp/steam-token.txt
adb shell "run-as $pkg sh -c 'cat /data/local/tmp/steam-token.txt > files/game/steam-token.txt && chmod 600 files/game/steam-token.txt'"
adb shell "rm -f /data/local/tmp/steam-token.txt" >/dev/null 2>&1 || true
echo "steam token installed on $pkg as files/game/steam-token.txt (contents not printed)"
