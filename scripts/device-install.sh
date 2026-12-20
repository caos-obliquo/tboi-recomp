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
adb push "$tarball" "$ext/game-payload.tar" >/dev/null 2>&1 || true
adb shell "cd $ext && tar xf game-payload.tar && rm game-payload.tar" 2>/dev/null || true
if adb shell "run-as $pkg test -r $ext/isaac.segs.bin" 2>/dev/null; then
  echo "payload ok at $ext (external)"
else
  # adb shell creates the files as uid shell; Android's FUSE layer can deny the
  # app uid access to them, so extract into the app's own internal files dir.
  echo "app cannot read external payload; extracting into internal files/game ..."
  adb push "$tarball" /data/local/tmp/game-payload.tar
  adb shell chmod 644 /data/local/tmp/game-payload.tar
  adb shell "run-as $pkg sh -c 'mkdir -p files/game && cd files/game && tar xf /data/local/tmp/game-payload.tar'" || true
  adb shell "rm -f /data/local/tmp/game-payload.tar" || true
  adb shell "run-as $pkg test -r files/game/isaac.segs.bin" && echo "payload ok (internal)"
fi

echo "launching $pkg/.IsaacActivity"
adb shell am start -n "$pkg/.IsaacActivity"
echo "logs: adb logcat -s IsaacRecomp"
