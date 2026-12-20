# tboi-recomp — Repentance+ on Android (recompiled)

Workspace for turning the Repentance+ 1.9.7.20 static-recompilation (base:
`erofey88/isaac-repentance-plus-native-aarch64`) into an Android build.

See [PLAN.md](PLAN.md) for milestones, inputs and the build-environment plan.

## Layout

```
inputs/isaac-ng.exe.unpacked.exe   DRM-free PE (9,349,632 B, sha256 b29ce1c1…fd79ace)
inputs/SHA256SUMS.txt              its checksum
src/erofey88/                      source release v1.2 (a3e86e9) — pinned clone
android/                           Android platform layer (NDK/JNI/Java) + build driver
scripts/build-android.sh           build libisaac.so + tboi-recomp-debug.apk
scripts/verify-apk.py              static check of the APK (alignment, ELF, JNI symbols)
scripts/device-install.sh          adb install + push payload + launch
build/                             generated (work dir, dist_aarch64, apk output)
logs/                              build logs
docs/                              notes, findings
```

Everything machine-generated is gitignored (see `.gitignore`).

## State (2026-12-20)

- M0 done: inputs verified, source cloned, Steamless toolchain tested
  (`~/recomp-work/steamless/`, prefix `~/recomp-work/steamless-prefix`).
- M1 done: podman + lean arm64 image (`localhost/isaac-darkos-lite`, vfs storage).
- M2 done: Linux aarch64 baseline built in 21m07s
  (`build/isaac-work/out/sd-card/ports/isaac-repentance/isaac.aarch64`).
- M3 done: Android arm64 build — NDK clang (API 34) compiles all 128 units,
  `android/build/libisaac.so` 52.2 MB + OpenAL Soft (OpenSL) 1.5 MB →
  `android/build/tboi-recomp-debug.apk` 53.7 MB (16 KB-page aligned, signed debug).
- M4 next: first run on the phone (connect via USB, run `scripts/device-install.sh`,
  then `adb logcat -s IsaacRecomp`).
- Play-now fallback: `https://tboi.online` in Chrome (WASM recomp), or GameNative.

## Quick checks

```sh
sha256sum inputs/isaac-ng.exe.unpacked.exe
# expect b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace
```
