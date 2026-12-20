#!/bin/bash
# M3: Android arm64 build of the recompiled Repentance+.
# Run from anywhere: scripts/build-android.sh [--jobs N] [--skip-java] [--only NAME]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
exec python3 "$root/android/build_android.py" "$@"
