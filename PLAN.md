# TBOI Repentance+ — Android recomp plan

Goal: **play Repentance+ recompiled, on the phone, ASAP.** Target device: Motorola Signature
(Android 17, arm64-v8a).

Base project: `src/erofey88` = erofey88/isaac-repentance-plus-native-aarch64 source release v1.2
(commit `a3e86e9`), which lifts Repentance+ 1.9.7.20 (Steam build 26934614) to C and compiles it
for aarch64 Linux. Android is not a supported target yet — the port is a platform-layer swap.

## Fixed inputs (already verified)

| Input | Value |
|---|---|
| Steam folder | `~/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth` |
| Steam `isaac-ng.exe` | 9,539,592 B, sha256 `c8337b95…9426a` (1.9.7.20.J514, matches repo `steam.exe_sha256`) |
| DRM-free PE | `inputs/isaac-ng.exe.unpacked.exe`, 9,349,632 B, sha256 `b29ce1c1…fd79ace` (matches `pe.sha256`) |
| Source | `src/erofey88` @ `a3e86e9710123588946b94e0abb36a7848e87a4` (+ upstream checkout fetched at build time) |
| Steamless | `~/recomp-work/steamless/release/Steamless.CLI.exe` (v3.1.0.5), prefix `~/recomp-work/steamless-prefix` |
| Host | Arch Linux x86_64, 12 CPU, 14 GB RAM, 19 GB free on `/` |

Machine-generated copies (`inputs/`, `build/`, `logs/`, `.venv/`, `src/`) are gitignored.

## Milestones

| # | Milestone | Exit test | Status |
|---|---|---|---|
| M0 | Workspace + inputs + source + Steamless proof | input hashes match; repo cloned | **done** |
| M1 | Build environment (cross toolchain) | `build_all.py --check-only` passes on this host | **done** |
| M2 | Linux aarch64 baseline build | `dist_aarch64/.../isaac.aarch64` = ELF64 AArch64, ~54.9 MB, SHA256SUMS complete | **done** (61.6 MB PIE, 21m07s; libs copy pending) |
| M3 | Android project scaffold (NDK) | Gradle+NDK builds `libisaac.so` linked against host/ + lifted C | |
| M4 | First boot on phone | menu renders, 1 run, touch input | |
| M5 | Playable QA | save/continue, audio, 30-min soak, controller | |
| M6 | Package | `tboi-recomp.apk`, game files loaded from user folder, README | |

Fast fallback while M1–M4 run: `tboi.online` (WASM recomp, plays in Android Chrome now) or
GameNative (Steam route) — both require nothing from this repo.

## M1 — build environment — DONE (2026-12-20)

Container route used, with two workarounds for this host:
- `podman build` fails here (`mount overlay over build context: no such device`); rootless **podman
  run** works with an isolated root + `--storage-driver=vfs`.
- So the image was built without buildah: `podman run python:3.12-slim-bookworm`, apt-install
  `patch`, venv + pinned pip deps, then the arm64 multiarch packages (`gcc-aarch64-linux-gnu`,
  `libc6-dev-arm64-cross`, `libsdl2-dev:arm64`, `libopenal-dev:arm64`, `libgles-dev:arm64`,
  `libegl-dev:arm64`, `libglvnd-dev:arm64`, `pkg-config`, `file`), then `podman cp` upstream
  (`src/upstream` @ 22be498) and `host/` in, then `podman commit` → `localhost/isaac-darkos-lite`
  (916 MB, in `.podman/`).
- Alternative `docker/Dockerfile.darkos` kept for a normal docker host.

Check: `scripts/build-darkos.sh --check-only` → `Game v1.9.7.20; executable, game folder, disk and
memory are fine.` (must run as container root — rootless podman maps it to the host user; `-u`
breaks `/work` writes).

The earlier Route B notes (host-native zig/uv) are now unused.

## M2 — Linux aarch64 baseline — DONE (2026-12-20)

Built with `podman … run --entrypoint /opt/isaac/venv/bin/python localhost/isaac-darkos-lite
/opt/isaac/host/build_all.py --profile darkos` (mounts: `inputs/isaac-ng.exe.unpacked.exe` →
`/input`, Steam game dir → `/game`, `build/isaac-work` → `/work`). Run #4: **21 min 07 s**
(tables 2m58, starts 22s, lift 5m19, index 6s, compile 12m21). Log: `logs/build-darkos-4.log`.

Output: `build/isaac-work/out/sd-card` (1.1 GB):
- `ports/isaac-repentance/isaac.aarch64` — 61,582,384 B, ELF64 AArch64 PIE, BuildID `740b02df…`,
  sha256 `98742fffafd3947db7a0202187f5e99ece5afa1c217667e70daa932c58b5e472`
- `isaac.segs.bin` 8,811,965 B; `guest/` (resources + `savedatapath.txt`); `gamecontrollerdb.txt`;
  launcher `ports/IsaacRepentance.sh`, README.txt, УСТАНОВКА.txt
- **Pending**: `libs.aarch64/` (openal/sndio/bsd/md) copy from build_darkos.sh post-step not done;
  sd-card not yet copied to `dist_aarch64/`; ELF not yet run (no aarch64 test host).

Not runnable on Android as-is: needs KMSDRM + ALSA + glibc.

## M3–M4 — Android platform layer (what replaces KMSDRM/ALSA/glibc)

From `sources/isaac-switch-native/host/` (~37 host files) + `host/native/`:
- NDK clang + bionic sysroot; ET_EXEC→PIE/loader; 16 KB page alignment (Android 15+).
- Video: `ANativeWindow` + EGL + GLES 3.0 (replaces KMSDRM); keep fixed 960x540, letterboxed 16:9.
- Audio: AAudio (min API 26) or OpenSL ES (replaces ALSA); OpenAL Soft can stay with a null/AAudio backend.
- Input: SDL2 Android backend or direct `AInputEvent`; on-screen sticks/buttons + BT gamepad (`gamecontrollerdb.txt`).
- Storage: `getFilesDir`/SAF for `savedatapath.txt`, saves, `guest/` resources (no game data in APK).
- Lifecycle: pause/resume EGL context loss; JNI entry point.
- Reuse chenxukk PITFALLS: ART low-4 GiB image-base shift, `access()` on FUSE, version script,
  x87 double-vs-80-bit gap, mods untested (PITFALLS.md / LIMITATIONS.md).

## Cost/effort estimate

M1–M2: 0.5–1 day (mostly env/disk). M3–M4: 1–3 days NDK-skilled. M5–M6: 1–2 weeks polish.
