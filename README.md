# tboi-recomp — Repentance+ on Android (recompiled, arm64)

Private static-recompilation workspace: build The Binding of Isaac: Repentance+
(PC 1.9.7.20.J514, Steam build 26934614) natively for Android arm64, on the
owner's own Steam copy.

**Private only.** Nicalis-derived code and game data never leave this repository;
nothing here is copied into the public clean-room `tboi-recomp` repository.
Public-safe status is tracked in public issue
[caos-obliquo/tboi-recomp#225](https://github.com/caos-obliquo/tboi-recomp/issues/225).

Base: `erofey88/isaac-repentance-plus-native-aarch64` v1.2 (source release,
commit `a3e86e9`), which lifts Repentance+ 1.9.7.20 to C and builds it for
aarch64 Linux. This workspace adds the Android platform layer (JNI, EGL/GLES3,
OpenSL/OpenAL Soft, AInputEvent touch + gamepad, APK packaging) and on-device
Steam Cloud save sync.

## State (2026-12-20)

| Milestone | Status |
|---|---|
| M0 workspace + inputs + Steamless | done |
| M1 lean podman aarch64 cross-build image | done |
| M2 Linux aarch64 baseline build (21m07s) | done |
| M3 Android arm64 APK build (NDK clang, no Gradle) | done |
| M4 first boot on Motorola Signature (Android 17) | done — intro → FILE SELECT at ~60 fps, touch works, OpenAL Soft up |
| M5 playable QA | **in progress** — PC save/mod import, mods on, touch/face-button fixes, on-screen Steam Cloud sync code |
| M6 packaging / release | in progress — debug APK

See [PLAN.md](PLAN.md) for details and open items, [CHANGELOG.md](CHANGELOG.md)
for the change history, and [NEXT-CHAT.md](NEXT-CHAT.md) for the handoff/next
steps.

## Layout

```
inputs/                            DRM-free PE (gitignored; 9,349,632 B,
                                   sha256 b29ce1c1…fd79ace)
src/erofey88/                      pinned base source v1.2 (gitignored clone)
android/                           Android platform layer + APK build driver
  android_jni.c                    JNI entry, env, game root, Steam sync hook
  android_steam_jni.c/.h           JNI bridge to Java SSLSocket for Steam CM TLS
  android_input.c                  touch + gamepad → XInput packet; key queue
  native_window_android.c          ANativeWindow + EGL/GLES3, 960x540 FBO, pause
  build_android.py                 entire APK build (NDK clang → javac/d8/aapt2/
                                   zipalign/apksigner)
  java/org/tboi/recomp/            IsaacActivity, ControlsView, NativeBridge,
                                   SteamTls
  AndroidManifest.xml
patches/                           tracked patch against the gitignored base clone
scripts/build-android.sh           build libisaac.so + tboi-recomp-debug.apk
scripts/build-darkos.sh            aarch64 Linux baseline build (podman)
scripts/device-install.sh          adb install + payload push + launch
scripts/sync-pc.sh                 manual PC saves + mods import over adb
scripts/push-steam-token.sh        install a steam-token.txt on the phone
scripts/verify-apk.py              APK inspection (alignment, ELF, JNI symbols)
build/, logs/, android/build/      generated (gitignored)
```

### Upstream patch

`src/erofey88` is a local clone and is gitignored. The Android additions to it
are captured in [`patches/0001-native-steamcm-android-tls.patch`](patches/0001-native-steamcm-android-tls.patch)
(`host/native/native_steamcm.c`: allow `__ANDROID__`, route TLS/HTTPS through
`android_steam_tls.h` → Java `SSLSocket`, platform RNG, no-op SSL service
init). Apply with `git -C src/erofey88 apply ../../patches/0001-native-steamcm-android-tls.patch`
after a fresh clone, or document a re-clone in a future `scripts/setup-base.sh`.

## Build & install

Requirements: `/home/caos/Android/ndk/29.0.14206865`,
`/home/caos/Android/build-tools/37.0.0`, JDK 21, adb, podman (rootless).

```sh
# full native build ~19 min; incremental when only Java/platform files changed
bash scripts/build-android.sh
bash scripts/build-android.sh --only steam   # one unit (substring match)
bash scripts/device-install.sh               # adb install + payload + launch
bash scripts/verify-apk.py
adb logcat -s IsaacRecomp
```

Outputs: `android/build/tboi-recomp-debug.apk` (debug-signed),
`android/build/libisaac.so`, `android/build/game-payload.tar`.

Phone payload lives in the app's internal storage (`/data/user/0/org.tboi.recomp/files/game/`:
`isaac.segs.bin`, `guest/`, `saves/`, `mods/`, optional `steam-token.txt`),
because adb-created files in `/sdcard/Android/data/...` are not readable by the
app under Android 17 FUSE. Access with `adb shell "run-as org.tboi.recomp …"`.

## Steam Cloud save sync (Goal 1)

Host-side implementation of the upstream Switch Steam Cloud engine, now compiled
for Android (`android/AndroidManifest.xml` has `INTERNET`):

- Enable: `ISAAC_STEAM_SYNC=0` disables; default on.
- Token file: `<game>/steam-token.txt` (`steamid=…` + `token=…`, mode 600),
  provisioned from PC with the upstream helper:

  ```sh
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
  bash scripts/push-steam-token.sh
  ```

  The token is never printed by the helper or the push script.
- On launch `android_jni.c` runs `isaac_steamsync_pull()` before
  `isaac_native_main`, and `isaac_steamsync_push()` after it returns. Log prefix
  `[steam-sync]` on logcat tag `IsaacRecomp`. Missing token = sync skipped, game
  boots normally.
- Protocol: CM websocket over TLS (Java `SSLSocket`, system trust store +
  hostname verification through `SteamTls.java` / `android_steam_jni.c`), QR
  Web API helper available from the PC; no PC/adb needed at sync time.
- Conflicts currently have no on-screen prompt (`ask = NULL`), so the sync
  engine's fallback rule applies; nothing is ever deleted (backups under
  `saves/save_backups/steam-<date>/`).

Verified so far: offline boot path (`[steam-sync] pull: no token file … (sync
skipped)`). On-device sync with a real token still needs a login + test run.

## "Last update" policy (Goal 2)

The phone build must always match the latest official Steam Repentance+ PC
build. Current target: **1.9.7.20.J514**, Steam build **26934614**
(`steam.exe` sha256 `c8337b95…9426a`, DRM-free PE sha256
`b29ce1c1…fd79ace`). Version definitions live in
`src/erofey88/sources/isaac-switch-native/host/versions/<ver>/version.json`.

Update procedure (runbook; the check script is still to be written):
1. Check the latest build: wiki.gg `Version_History` or
   `steamcmd +login anonymous +app_info_update 1 +app_info_print 250900 +quit`.
2. Refresh the Steam copy, run Steamless v3.1.0.5 (`~/recomp-work/steamless/`),
   zero file offsets 653 and 693 of the unpacked exe (wine-mono mangles 2
   section-name bytes), verify `pe.sha256`.
3. If a new version has no `host/versions/<ver>/version.json`, port the
   upstream the-browsing-of-isaac `prepare-input.py` definitions and re-lift.
4. Rebuild: `bash scripts/build-darkos.sh` (M2, podman) then
   `bash scripts/build-android.sh` (M3).
5. Record the verified version here and in `PLAN.md`.

## Known issues / open items

- `CONTINUE` is greyed with the imported PC gamestate; START on the title screen
  did not advance in one synthetic test (A works).
- Audible audio, BT gamepad, pause/resume, 30-minute soak/thermals untested.
- x87 80-bit gap (2 upstream functions) unchanged.
- Steam Cloud QR sign-in on the phone screen is not wired yet (PC provisioning
  only); conflict UI not wired; real-token sync run pending.
- `scripts/check-latest.sh` not written yet.

## License

Base source is GPL-3.0; see [LICENSE](LICENSE).
