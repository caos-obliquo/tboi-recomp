# Project history

How TBOI Recomp went from a recompilation experiment to a playable Android
arm64 build of *The Binding of Isaac: Repentance+*. For the current feature
list, install steps and controls, see [README.md](README.md). Release-by-release
changes live in [CHANGELOG.md](CHANGELOG.md).

## Starting point

The project builds on existing recompilation and native-host work rather than a
from-scratch lift:

- [`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)
  proved the static-recompilation approach and documented its WebAssembly host
  and touch-control model.
- [`erofey88/isaac-repentance-plus-native-aarch64`](https://github.com/erofey88/isaac-repentance-plus-native-aarch64)
  v1.2 provided the native aarch64 Linux lift of Repentance+ 1.9.7.20.J514 and
  the Switch/Steam Cloud host code.
- [`caos-obliquo/tboi-recomp-cleanroom`](https://github.com/caos-obliquo/tboi-recomp-cleanroom)
  explored the Android side in a clean-room C++17 engine and produced platform,
  input and lifecycle notes used here.
- [`TeamREPENTOGON/REPENTOGON`](https://github.com/TeamREPENTOGON/REPENTOGON)
  supplied function signatures, API documentation and reference material.

The goal was simple: run the recompiled game natively on an Android arm64 phone,
using game files supplied by the player's own Steam copy, with no game data
shipped in the repository or APK.

## Milestones

### M0 — Inputs and verification

The exact Repentance+ 1.9.7.20.J514 Steam build (26934614) was pinned and
verified: the Steam executable hash matched the upstream definition, and the
Steamless-unpacked PE matched the expected SHA-256 and size. Build inputs and
generated work directories were kept out of git.

### M1 — Reproducible aarch64 build environment

A container-based Linux aarch64 cross-build environment was assembled with the
upstream host tooling, pinned Python dependencies, multilib libraries and SDL2,
OpenAL and GLES/EGL headers. Rootless Podman was used with an isolated image so
the build was reproducible without modifying the host toolchain.

### M2 — Linux aarch64 baseline

The upstream lift was compiled for aarch64 Linux first. This validated the
recompilation pipeline, produced the segment image and guest resources, and
created a reference implementation of the host before porting it to Android.

### M3 — Android arm64 platform layer

Android support was implemented as a platform-layer replacement:

- **Window and graphics:** `ANativeWindow`, EGL and OpenGL ES 3.0 replace
  KMSDRM. The 960×540 framebuffer is letterboxed to the display, and the EGL
  context and FBO survive pause/resume.
- **Input:** touch and physical gamepad input are packed into the 16-byte XInput
  state the recompiled game expects. Android key events are converted to the
  Win32 virtual-key/scancode pair used by the game.
- **Audio:** OpenAL Soft is built for Android with the OpenSL ES backend.
- **Storage and lifecycle:** the game payload lives in the app's internal
  storage; Android pause/resume and clean quit hooks are handled through JNI.
- **Build:** the APK is built without Gradle, using NDK clang, `javac`, `d8`,
  `aapt2`, `zipalign` with 16 KB page alignment and a debug keystore.

The first APK was a debug-signed, single-activity build with the game files
imported separately from the user's own copy.

### M4 — First boot on a phone

The first device boot reached the intro cutscene and FILE SELECT at roughly
60 fps. Two early issues were fixed:

- Calling the system-bar helper before `setContentView` caused a null-pointer
  crash on Android 17.
- Game files created over adb in external storage were unreadable by the app
  under Android's FUSE rules; the install helper now stages them through
  `run-as` into internal storage.

### M5 — Playable build

Several gameplay-blocking issues were found and fixed:

- **Touch sticks:** negative axes were discarded because of an incorrect
  comparison, making down/left movement dead.
- **Face-button layout:** the on-screen diamond was rearranged to the standard
  Xbox layout (A bottom, B right, X left, Y top).
- **Mods:** the mod engine was enabled and pointed at the game's `mods/`
  directory; PC saves, options and mod data can be imported over adb.
- **Run start:** a missing 1.9.7.20 function (`0x0042e3e0`) caused a trap when a
  run began. It is supplied by `android/android_isaac_gaps.c` and reached
  through an idempotent host hook.
- **Steam Cloud:** the upstream Steam Cloud host modules were compiled for
  Android, with TLS handled by Java `SSLSocket`. Saves are pulled before launch
  and pushed after a clean quit; token provisioning is a manual step.
- **Port credit:** `RECOMP BY CAOS-OBLIQUO` is drawn in the game's Team Meat
  BMFont on the title screen and main-menu paper.

### M6 — Packaging, icon and public release

- The app icon was generated from a pixel-art Tainted Lost design with the
  emo-hair silhouette; the hair was later reduced so the face stays dominant.
- The project documentation, CI checks and issue/PR templates were rewritten
  for the Android port.
- **v0.1.0** published the first playable debug APK.
- **R** and **CTL** on-screen buttons were added for reset/restart and for
  drop/swap actions used by Tainted characters.
- **v0.2.0** published the community release: refreshed README with banner,
  badges, animated gameplay preview and screenshots, a legal notice, sanitized
  local data, and the rebuilt APK.
- The repository became public at
  [`caos-obliquo/tboi-recomp`](https://github.com/caos-obliquo/tboi-recomp).
  The earlier clean-room repository was preserved as
  [`caos-obliquo/tboi-recomp-cleanroom`](https://github.com/caos-obliquo/tboi-recomp-cleanroom).
- Built with OpenCode + DeepSeek only: every line of this port, tooling,
  README and release was produced using OpenCode and DeepSeek models — no
  Claude, no GPT.

## How the build is managed

Every release follows the same loop:

1. **Pin the game version.** Check the latest official Repentance+ PC release
   and compare it with the version definitions in the upstream host tree.
2. **Prepare inputs.** Refresh the Steam copy, unpack the executable with
   Steamless and verify the expected hashes.
3. **Build the baseline.** Run the Linux aarch64 build to regenerate the lifted
   C and segment image.
4. **Build Android.** Compile the native library and APK with
   `bash scripts/build-android.sh`.
5. **Verify.** Inspect the APK with `python3 scripts/verify-apk.py`, install it
   on an arm64 device and run the smoke test.
6. **Document.** Update the version, README, CHANGELOG and release notes.

The repository intentionally keeps only source, scripts and documentation.
Game binaries, generated build output, local logs, toolchains and debug
keystores are gitignored. CI checks rejected paths, script syntax, required
files and manifest permissions.

## Lessons and constraints

- Android requires its own windowing, audio and lifecycle layer; the lifted game
  code stays shared with the Linux host.
- Some game files must live in internal storage because Android's storage
  sandbox blocks adb-created external files.
- The recompilation gap for missing version-specific functions is handled
  explicitly rather than by patching generated code.
- Steam credentials stay on the user's device and are never committed or
  printed; the repository contains no game assets or account data.
- The project is unofficial and non-commercial. Players must own the game on
  Steam and supply their own files.

## Current state

The current release adds the public documentation, the R/CTL controls and the
browsing-style touch HUD (floating sticks, tappable HUD, item bar, tap/swipe
menus). Remaining work is tracked in the issue tracker: on-device verification
and refreshed screenshots for the touch HUD, real-token Steam Cloud
verification, the latest-version checker and achievements support.
