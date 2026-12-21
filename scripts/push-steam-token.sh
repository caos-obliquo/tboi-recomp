#!/bin/bash
# Install the Steam Cloud refresh token on the phone for on-device sync.
#
#   scripts/push-steam-token.sh [path/to/steam-token.txt]
#
# Default source: src/erofey88/sources/isaac-switch-native/build/steam-cloud/steam-token.txt, written by
#   python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
#   python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
# The token is streamed over adb stdin into the app's private game folder as
# files/game/steam-token.txt (read by NativeBridge.start before the game starts).
# No temporary file is created and the token is never echoed.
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
grep -Eq '^steamid=.+' "$src" && grep -Eq '^token=.+' "$src" || {
  echo "$src does not look like a steam-token.txt (needs non-empty steamid= and token= lines)" >&2
  exit 1
}
src_size="$(wc -c < "$src" | tr -d '[:space:]')"

adb wait-for-device
adb shell am force-stop "$pkg" || true
adb exec-out "run-as $pkg sh -c 'umask 077; mkdir -p files/game; cat > files/game/steam-token.txt && chmod 600 files/game/steam-token.txt'" < "$src"
if ! mode_size="$(adb shell "run-as $pkg stat -c '%a %s' files/game/steam-token.txt" | tr -d '\r')"; then
  echo "steam token install verification failed: could not read installed file metadata" >&2
  exit 1
fi
case "$mode_size" in
  "600 $src_size") ;;
  *)
    echo "steam token install verification failed (expected mode 600 and size $src_size, got: $mode_size)" >&2
    exit 1
    ;;
esac
echo "steam token installed on $pkg as files/game/steam-token.txt (contents not printed)"
