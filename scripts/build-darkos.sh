#!/usr/bin/env bash
# Run the aarch64 Linux ("darkos") build in the lean podman image.
# Usage: scripts/build-darkos.sh [--check-only]   (extra args go to build_all.py)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PODMAN=(podman --root "$ROOT/.podman/storage" --runroot "$ROOT/.podman/run" --storage-driver=vfs)
IMAGE="localhost/isaac-darkos-lite"
GAME="${ISAAC_PC_DIR:-$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth}"
EXE="$ROOT/inputs/isaac-ng.exe.unpacked.exe"

mkdir -p "$ROOT/build/isaac-work" "$ROOT/logs"
exec "${PODMAN[@]}" run --rm --network none --entrypoint /opt/isaac/venv/bin/python \
  -v "$EXE":/input/isaac-ng.unpacked.exe:ro \
  -v "$GAME":/game:ro \
  -v "$ROOT/build/isaac-work":/work \
  -e CC=aarch64-linux-gnu-gcc \
  "$IMAGE" \
  /opt/isaac/host/build_all.py --profile darkos "$@"
