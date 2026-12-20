#!/bin/bash
# M4 helper: install the debug APK on a USB-connected phone and push the
# game payload (isaac.segs.bin + guest/ from the M2 output) to the app.
#
#   scripts/device-install.sh            # install + push + launch
#   scripts/device-install.sh --push-only
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
apk="$root/android/build/tboi-recomp-debug.apk"
payload="$root/build/isaac-work/out/sd-card/ports/isaac-repentance"
tarball="$root/android/build/game-payload.tar"
pkg=org.tboi.recomp

adb wait-for-device
if [ "${1:-}" != "--push-only" ]; then
  adb install -r "$apk"
fi

if [ ! -f "$payload/isaac.segs.bin" ] || [ ! -d "$payload/guest" ]; then
  echo "payload missing at $payload (run the M2 build first)" >&2
  exit 1
fi
if [ ! -f "$tarball" ] || [ "$payload/isaac.segs.bin" -nt "$tarball" ]; then
  tar -C "$payload" -cf "$tarball" isaac.segs.bin guest
fi
ls -la "$tarball"

ext=/sdcard/Android/data/$pkg/files/game
adb shell "mkdir -p $ext"
if adb push "$tarball" "$ext/game-payload.tar" 2>/dev/null; then
  echo "extracting into $ext ..."
  adb shell "cd $ext && tar xf game-payload.tar && rm game-payload.tar"
else
  echo "external files push failed; falling back to run-as (debuggable app)"
  adb push "$tarball" /data/local/tmp/game-payload.tar
  adb shell "run-as $pkg sh -c 'mkdir -p files/game && cd files/game && tar xf /data/local/tmp/game-payload.tar'"
fi

echo "launching $pkg/.IsaacActivity"
adb shell am start -n "$pkg/.IsaacActivity"
echo "logs: adb logcat -s IsaacRecomp"
