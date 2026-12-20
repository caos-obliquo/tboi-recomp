<div align="center">

<img src="docs/media/icon.png" width="160" alt="TBOI Recomp emo-hair Tainted Lost icon" />

# TBOI Recomp — Repentance+ on Android

**Play The Binding of Isaac: Repentance+ natively on an Android arm64 phone — recompiled from your own Steam copy.**

[![Android arm64](https://img.shields.io/badge/platform-Android%20arm64-3ddc84?style=for-the-badge&logo=android&logoColor=white)](#)
[![Repentance+ 1.9.7.20.J514](https://img.shields.io/badge/Repentance%2B-1.9.7.20.J514-b03a2e?style=for-the-badge&labelColor=1d1512)](#)
[![Stars](https://img.shields.io/github/stars/caos-obliquo/tboi-recomp?style=for-the-badge&logo=github&color=d7c9a7&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/stargazers)
[![Forks](https://img.shields.io/github/forks/caos-obliquo/tboi-recomp?style=for-the-badge&logo=github&color=7d7263&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/forks)
[![Last commit](https://img.shields.io/github/last-commit/caos-obliquo/tboi-recomp?style=for-the-badge&color=7d7263&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/commits/main)

[Public tracker](https://github.com/caos-obliquo/tboi-recomp/issues/225) ·
[Plan](PLAN.md) · [Changelog](CHANGELOG.md) · [Handoff](NEXT-CHAT.md)

</div>

<p align="center">
  <img src="docs/media/screenshot-title.png" width="49%" alt="Title screen on Android" />
  <img src="docs/media/screenshot-run.png" width="49%" alt="In-run gameplay on Android" />
</p>

> **Private workspace.** Nicalis-derived code and game data never leave this
> repository and are never copied into the public clean-room
> [`caos-obliquo/tboi-recomp`](https://github.com/caos-obliquo/tboi-recomp).
> The public repo carries the public-safe tracker only; this private repo is
> the Android port built on
> [`erofey88/isaac-repentance-plus-native-aarch64`](https://github.com/erofey88/isaac-repentance-plus-native-aarch64)
> v1.2 (commit `a3e86e9`).

## What this is

- **Android arm64 port** of the static-recompiled Repentance+ 1.9.7.20.J514
  (Steam build 26934614) on top of the-browsing-of-isaac lift.
- **JNI + EGL/GLES3 + OpenAL Soft (OpenSL)** platform layer: 960×540 FBO
  letterboxed to the display, touch/gamepad input, Android lifecycle/pause,
  internal-storage payload.
- **Gradle-free APK build**: NDK clang API 34, javac + d8 + aapt2 + zipalign
  (16 KB pages) + debug apksigner, now with a custom app/repo icon.
- **On-device Steam Cloud save sync** (code + offline path verified; real-token
  pull/push pending) and a **latest-version re-lift runbook**.
- **Port credit** `RECOMP BY CAOS-OBLIQUO` drawn with the game's own Team
  Meat 16-bold BMFont on the title screen and main menu paper.

## Star history

<a href="https://www.star-history.com/#caos-obliquo/tboi-recomp&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=caos-obliquo/tboi-recomp&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=caos-obliquo/tboi-recomp&type=Date" />
    <img alt="Star history" src="https://api.star-history.com/svg?repos=caos-obliquo/tboi-recomp&type=Date" width="640" />
  </picture>
</a>

## Current state (2026-12-20)

| Milestone | Status |
|---|---|
| M0 workspace + pinned inputs + Steamless | **done** — PE/Steam hashes matched |
| M1 lean podman aarch64 cross-build image | **done** |
| M2 Linux aarch64 baseline build | **done** — 21m07s |
| M3 Android arm64 APK build (NDK clang, no Gradle) | **done** — debug APK 53.8 MB |
| M4 first boot on Motorola Signature (Android 17) | **done** — intro → FILE SELECT at ~60 fps, touch advances, OpenAL Soft up |
| M5 playable QA | **in progress** — PC save/mod import (22 files; 31 mods), mods enabled, touch/face fixes, run-start gap fixed; audio, BT pad, pause/resume, 30-min soak not verified |
| M6 packaging / release | **done** — icon/README refreshed; [v0.1.0 release](https://github.com/caos-obliquo/tboi-recomp-private/releases/tag/v0.1.0) published with the debug APK; on-device QR sign-in still open |
| Steam Cloud sync (Goal 1) | code + offline path verified; **real-token sync run pending** (issue #9) |
| "Last update" policy (Goal 2) | 1.9.7.20.J514 is the current PC release; runbook below; `scripts/check-latest.sh` still TODO (issue #10) |
| Touch HUD redesign (browsing-style) | **open** — issue #13 |

Current debug APK (after icon/gap/credit changes):
`android/build/tboi-recomp-debug.apk` — 53.8 MB, sha256
`e795047ad283336a2e8b7b3af2f4449ded6ed3bf78f536a4bc9ce0d3dd50ceb8`.

Detailed milestone history and remaining checks are in [PLAN.md](PLAN.md);
change history is in [CHANGELOG.md](CHANGELOG.md); the session handoff is
[NEXT-CHAT.md](NEXT-CHAT.md). Older Phase 1 feasibility experiments were removed
from the tree in the v0.1.0 cleanup and remain in git history (PRs #1–#3).

## Repository layout

```
README.md, PLAN.md, CHANGELOG.md, NEXT-CHAT.md   project docs
LICENSE                                          GPL-3.0 (base source)
docs/media/                                      icon + screenshots used in this README
android/                                         Android platform layer + APK build
  android_jni.c                                  JNI entry, env, game root, Steam sync hook,
                                                 menu-screen credit state
  android_steam_jni.c, android_steam_tls.h       JNI bridge to Java SSLSocket (Steam CM TLS)
  android_isaac_gaps.c                           missing 1.9.7.20 functions (0x0042e3e0)
  android_input.c/.h                             touch + gamepad → XInput packet, key queue
  native_window_android.c                        ANativeWindow + EGL/GLES3, 960x540 FBO, pause
  build_android.py                               whole build: NDK clang → javac/d8/aapt2/
                                                 zipalign/apksigner
  res/mipmap-*/ic_launcher.png                   generated app icon (scripts/make_icon.py)
  assets/teammeatfont16bold*                     Team Meat BMFont for the menu credit
  java/org/tboi/recomp/                          IsaacActivity, ControlsView, NativeBridge,
                                                 SteamTls, IsaacFont
  AndroidManifest.xml                            minSdk 30, targetSdk 34, INTERNET, icon
patches/0001-native-steamcm-android-tls.patch    patch for the gitignored upstream clone
scripts/build-android.sh                         build libisaac.so + tboi-recomp-debug.apk
scripts/build-darkos.sh                          aarch64 Linux baseline build (podman)
scripts/device-install.sh                        adb install + payload push + launch
scripts/sync-pc.sh                               manual PC saves + mods import over adb
scripts/push-steam-token.sh                      install steam-token.txt on the phone
scripts/verify-apk.py                            APK inspection (alignment, ELF, JNI symbols)
scripts/make_icon.py                             regenerate app/repo icon (exact Tainted Lost + emo hair)
scripts/icon_assets/                             icon source refs (screenshot sprite, emo hair mask)
docker/Dockerfile.darkos                         alternative darkos image for a normal Docker host
.github/workflows/ci.yml                         repo sanity + syntax CI
```

Generated or owner-local data is gitignored and never committed:
`inputs/` (DRM-free PE), `src/` (pinned upstream clone), `build/`, `logs/`,
`android/build/`, `android/vendor/`, `android/debug.keystore`, `tools/`,
`*.exe`, `*.dll`, `*.iso`.

### Upstream patch

`src/erofey88/` is a local clone and is gitignored. The Android additions to it
are tracked as
[`patches/0001-native-steamcm-android-tls.patch`](patches/0001-native-steamcm-android-tls.patch)
(`host/native/native_steamcm.c`: allow `__ANDROID__`, route TLS/HTTPS through
`android_steam_tls.h` → Java `SSLSocket`, platform RNG, no-op SSL service
init). Apply after a fresh clone:

```sh
git -C src/erofey88 apply ../../patches/0001-native-steamcm-android-tls.patch
```

## Build and install

Requirements: Android NDK `29.0.14206865`, build-tools `37.0.0`, JDK 21, adb,
rootless podman (for the baseline darkos build), `rsvg-convert` only when
regenerating icons, and the pinned inputs under `inputs/`, `src/erofey88/` and
`build/isaac-work/`.

```sh
# Full native build ~19 min; incremental when only Java/platform files changed.
bash scripts/build-android.sh
bash scripts/build-android.sh --only steam          # one unit (substring match)
bash scripts/build-android.sh --skip-java --skip-apk
bash scripts/device-install.sh                      # adb install + payload + launch
python3 scripts/verify-apk.py                       # alignment / ELF / JNI checks
adb logcat -s IsaacRecomp                           # native + JNI logs
python3 scripts/make_icon.py                        # regenerate icon mipmaps
```

Outputs: `android/build/tboi-recomp-debug.apk` (debug-signed),
`android/build/libisaac.so`, `android/build/game-payload.tar`.

Phone payload lives in the app's internal storage
(`/data/user/0/org.tboi.recomp/files/game/`: `isaac.segs.bin`, `guest/`,
`saves/`, `mods/`, optional `steam-token.txt`) because adb-created files under
`/sdcard/Android/data/...` are not readable by the app on Android 17 FUSE.
Access with `adb shell "run-as org.tboi.recomp …"`.

Manual PC profile import (saves, options, mods) still works over adb via
`bash scripts/sync-pc.sh`; it is separate from Steam Cloud sync.

## On-device Steam Cloud save sync (Goal 1)

The upstream Switch Steam Cloud engine is compiled for Android and runs on the
phone. No PC or adb is needed at sync time.

- Sync is on by default; `ISAAC_STEAM_SYNC=0` disables it.
- Token file: `<game>/steam-token.txt` (`steamid=…` + `token=…`, mode 600),
  provisioned once from the PC with the upstream helper:

  ```sh
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
  bash scripts/push-steam-token.sh
  ```

  The helper never prints the token. `push-steam-token.sh` validates the two
  lines, pushes through `/data/local/tmp` and writes it with `run-as`.
- On launch `android_jni.c` calls `isaac_steamsync_pull()` before
  `isaac_native_main` and `isaac_steamsync_push()` after it returns. Log prefix
  `[steam-sync]` on logcat tag `IsaacRecomp`. A missing token logs a skip and
  the game boots normally.
- Transport: CM websocket over TLS through Java `SSLSocket` (system trust store
  + hostname verification, `SteamTls.java` / `android_steam_jni.c`); cloud file
  bodies move over HTTPS to Steam's S3 URLs. `INTERNET` permission is declared.
- Safety: nothing is deleted; overwritten/conflicting copies are backed up under
  `saves/save_backups/steam-<date>/`. On-screen conflict prompting and QR
  sign-in on the phone screen are not wired yet (token is provisioned from the PC;
  `ask = NULL` uses the engine's newest-wins fallback).

**Verified:** offline boot with no token (`[steam-sync] pull: no token file …
(sync skipped)`), then normal game boot. **Pending:** a full pull/push run
against a real account token (QR login timed out once; see private issue #9).

## "Last update" policy (Goal 2)

The build must always match the latest official Steam Repentance+ PC release.
Current target: **1.9.7.20.J514**, Steam build **26934614**
(`isaac-ng.exe` sha256 `c8337b95…9426a`, DRM-free PE sha256
`b29ce1c1…fd79ace`, PE size 9,349,632 B). Version definitions live in
`src/erofey88/sources/isaac-switch-native/host/versions/<ver>/version.json`.

Repeatable update procedure (runbook; `scripts/check-latest.sh` is still to be
written — issue #10):

1. Check the latest build: wiki.gg `Version_History` or
   `steamcmd +login anonymous +app_info_update 1 +app_info_print 250900 +quit`.
2. Refresh the Steam copy; run Steamless v3.1.0.5
   (`~/recomp-work/steamless/`) and zero file offsets 653 and 693 of the unpacked
   exe (wine-mono mangles two section-name bytes); verify `pe.sha256`.
3. If no `host/versions/<ver>/version.json` exists, port the upstream
   the-browsing-of-isaac `prepare-input.py` definitions and re-lift (~25k
   functions, hours).
4. Rebuild: `bash scripts/build-darkos.sh` (M2, podman) then
   `bash scripts/build-android.sh` (M3).
5. Update the version in this README, `PLAN.md` and `CHANGELOG.md`.
6. Run the phone smoke test and `scripts/verify-apk.py`.

## CI

`.github/workflows/ci.yml` runs on push/PR:
- rejects tracked toolchains (`tools/`, `wineprefix/`, `ghidra-proj*/`) and game
  binaries (`*.exe`, `*.dll`, `*.iso`);
- `py_compile` on `android/build_android.py` and `scripts/verify-apk.py`;
- `bash -n` on every script under `scripts/`;
- checks the expected top-level project files exist;
- checks the manifest declares `INTERNET` and no `.swarm/` state is tracked.

## Known issues / open work

- Browsing-style touch HUD redesign (floating sticks + item bar with active
  item/pocket/bombs, tappable HUD) is tracked in issue #13.
- Steam Cloud sync not yet exercised with a real token on the phone (#9).
- `CONTINUE` is greyed with the imported PC gamestate; START on the title screen
  did not advance in one synthetic test (A works).
- Audible audio, Bluetooth gamepad, pause/resume and 30-minute soak/thermals are
  untested.
- x87 80-bit lowering gap (2 upstream functions) unchanged.
- QR sign-in and conflict UI are PC-only/not wired on device.
- `scripts/check-latest.sh` is not written yet (#10).
- Achievements tracking is not wired yet (#8); the local Steam cache shows the
  profile's achievements.

## License

Base source is GPL-3.0; see [LICENSE](LICENSE).
