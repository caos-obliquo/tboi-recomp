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
| M1 | Build environment (cross toolchain) | `build_all.py --check-only` passes on this host | next |
| M2 | Linux aarch64 baseline build | `dist_aarch64/.../isaac.aarch64` = ELF64 AArch64, ~54.9 MB, SHA256SUMS complete | |
| M3 | Android project scaffold (NDK) | Gradle+NDK builds `libisaac.so` linked against host/ + lifted C | |
| M4 | First boot on phone | menu renders, 1 run, touch input | |
| M5 | Playable QA | save/continue, audio, 30-min soak, controller | |
| M6 | Package | `tboi-recomp.apk`, game files loaded from user folder, README | |

Fast fallback while M1–M4 run: `tboi.online` (WASM recomp, plays in Android Chrome now) or
GameNative (Steam route) — both require nothing from this repo.

## M1 — build environment (the current blocker)

`build_darkos.sh` expects Docker (not installed). `podman 6.2.1` is installed but its graph driver
fails on this filesystem (`overlay` unsupported over ext4) and only `vfs` is available without
`fuse-overlayfs`; disk is at 95% (19 GB free) so a vfs-expanded devkitA64 image (~7.35 GB) is risky.

Route A — container (preferred if storage cooperates)
1. Try isolated rootless podman: `podman --root ./.podman/storage --runroot ./.podman/run --storage-driver=vfs …`
   (or install `fuse-overlayfs` / docker — needs sudo, ask first).
2. Build image: `docker build --build-arg WITH_DARKOS=1 -t isaac-darkos -f docker/Dockerfile .`
   (shim: put a `docker -> podman` wrapper on PATH; scripts only call `docker build/run/image`/`cat`).
3. Run `GAME=… EXE=…/inputs/isaac-ng.exe.unpacked.exe tools/build_darkos.sh`.

Route B — host-native (no container)
1. `uv venv --python 3.12 .venv`; install `pypcode==4.0.1 capstone==5.0.9 pefile pillow brotli`.
2. Fetch pinned upstream (`xreamm1/the-browsing-of-isaac` @ `22be498c…`), Lua 5.3.3 tarball.
3. Download Zig 0.17.1 **linux-x86_64**, use `zig cc -target aarch64-linux-gnu` (replaces `zigcc.exe`).
4. Fetch Debian bookworm arm64 sysroot libs (SDL2, OpenAL, GLESv2, EGL, KHR header) like the
   Dockerfile's `--add-architecture arm64` apt step, into a local sysroot.
5. Run `host/build_all.py --profile darkos` with env pointing at the above (patched wrapper around
   `build_port.py`, which is Windows-only today).

Expected cost: image download + build ≈ few GB, full build ≈ 13 min on 16 GB (stage times in
BUILDING.md: tables 2:56, lift 5:34, compile 4:01, plus tools download ~350 MB).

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
