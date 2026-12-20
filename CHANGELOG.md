# Changelog

## [0.1.0] — 2026-12-20

First playable Android arm64 build of repented Repentance+ 1.9.7.20.J514.

### Added
- Android platform layer: `ANativeWindow` + EGL/GLES3 (960x540 FBO letterbox,
  pause/resume), touch + physical gamepad input into the XInput packet, OpenAL
  Soft 1.24.3 (OpenSL backend), JNI entry with logcat pipe, internal storage
  game-root detection.
- Gradle-free APK build (`android/build_android.py`): NDK clang API 34, javac +
  d8 + aapt2 + zipalign (16 KB pages) + debug apksigner.
- Lean podman aarch64 baseline build script (`scripts/build-darkos.sh`).
- Device helpers: `scripts/device-install.sh` (APK + payload push through
  `run-as`), `scripts/sync-pc.sh` (PC saves + options + mods import),
  `scripts/verify-apk.py`.
- On-device Steam Cloud save sync: compiles upstream `native_steamcm`,
  `native_steamproto`, `native_steamsync`, `native_steamauth`, `native_qr`,
  `native_sha1`, `native_zip` for Android; TLS/HTTPS via Java `SSLSocket`
  (`SteamTls.java` + `android_steam_jni.c`); pull before game launch, push on
  exit in `android_jni.c`; `INTERNET` permission; `scripts/push-steam-token.sh`.
- Tracked upstream patch: `patches/0001-native-steamcm-android-tls.patch`.
- Documentation: README, PLAN, NEXT-CHAT handoff; this changelog.
- Port credit overlay: `RECOMP BY CAOS-OBLIQUO` bottom-left of the main menu
  paper only (MenuManager screen 3, polled from guest memory through
  `NativeBridge.menuScreen`), drawn in the game's own Team Meat 16-bold BMFont
  (`android/assets/`, `IsaacFont.java`) with a dark drop shadow, like
  the-browsing-of-isaac's "ported by xreamm" credit.
- App/repo icon: emo-hair pixel-art Isaac generated from a 32x32 grid by
  `scripts/make_icon.py` (SVG + 512px `docs/media/icon.png` + Android mipmaps
  48–192px), wired into `AndroidManifest.xml` (`android:icon`/`roundIcon`) and
  `aapt2` resource compile in `build_android.py`.
- Pretty project README: centered icon, shields.io badges, star-history chart,
  title/run screenshots and the current verification matrix.
- Release asset: `tboi-recomp-debug.apk` (54 MB, sha256
  `ae71f4d4b6d6a1e7cf10b7eb875fd4029ccc74c8292a89d3b1e3f00b8612eaaf`).

### Changed
- Repository cleaned for the Android-port project: removed the stale Phase 1
  feasibility workspace (Remill harness, Ghidra scripts, probe scripts/logs,
  `F1.*`/`GOALS`/`NEXT-SESSION` docs and `lifted/` artifacts). That material
  remains in git history and merged PRs #1–#3 only.
- CI refreshed: sanity checks reject tracked binaries/toolchains, compile the
  active Python files, `bash -n` all scripts, require project files, check the
  `INTERNET` permission, and reject tracked `.swarm/` state. Removed the old
  skeleton cross-compile job.
- Updated issue/PR templates for the Android port.
- Rewrote README for the current project state, release, Steam Cloud sync,
  latest-update runbook and verification matrix.

### Fixed
- Touch sticks: negative axes were dead (`pick()` compared signed values).
- On-screen face buttons: Xbox standard layout (A bottom, B right, X left,
  Y top); bits unchanged.
- Mods enabled (`ISAAC_NATIVE_MODS=1`, `ISAAC_NATIVE_MODS_DIR=<root>/mods`).
- `IsaacActivity.onCreate` no longer calls `hideSystemBars()` before
  `setContentView` (null-pointer crash on Android 17).
- Unpacked-exe canonical hash: zero offsets 653/693 after Steamless.
- Run-start crash: 1.9.7.20 function `0x0042e3e0` (`mov eax,[ecx+0x1340]; ret`)
  is listed in `gu/missing.txt`, so the indirect call from `0x008a60ba` trapped
  with `unresolved indirect call` and exited when a run started. Added
  `android/android_isaac_gaps.c` and an idempotent host_trap hook
  (`isaac_android_gap_call`) inserted by `android/build_android.py` after
  `isaac_lifted_dispatch`; a run now starts and plays at ~60 fps.

### Verification
- `libisaac.so` 52.2 MB, APK 53.7 MB (now 53.8 MB with Steam sync), 16 KB-aligned
  libs, JNI symbols present.
- Motorola Signature (Android 17, arm64-v8a): boots to FILE SELECT at ~60 fps
  (16–17 ms/frame); OpenAL Soft initialises; touch A advances; PC save import
  restores 22 saved files; mods 31 enabled (4 off), 5328 file entries, 77.5 MB.
- Steam sync offline path: missing token logs and skips without affecting boot.

### Known limitations
- On-device Steam Cloud sync not yet exercised with a real account token
  (login started; token push ready).
- `CONTINUE` greyed with imported gamestate; START title advance unverified.
- Audible audio, BT gamepad, pause/resume, 30-min soak untested.
- x87 80-bit lowering gap (2 upstream functions).
- Latest-version checker script not written yet.
