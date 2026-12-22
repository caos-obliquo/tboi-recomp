<div align="center">

<img src="docs/media/banner.webp" width="100%" alt="TBOI Recomp — Repentance+ recompiled for Android" />

**The Binding of Isaac: Repentance+ — natively recompiled for Android arm64.**

[![Release](https://img.shields.io/github/v/release/caos-obliquo/tboi-recomp?style=for-the-badge&color=b03a2e&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/releases/latest)
[![Stars](https://img.shields.io/github/stars/caos-obliquo/tboi-recomp?style=for-the-badge&logo=github&color=d7c9a7&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/stargazers)
[![Forks](https://img.shields.io/github/forks/caos-obliquo/tboi-recomp?style=for-the-badge&logo=github&color=7d7263&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/forks)
[![Last commit](https://img.shields.io/github/last-commit/caos-obliquo/tboi-recomp?style=for-the-badge&color=7d7263&labelColor=1d1512)](https://github.com/caos-obliquo/tboi-recomp/commits/main)
[![License](https://img.shields.io/badge/license-GPL--3.0-d7c9a7?style=for-the-badge&labelColor=1d1512)](LICENSE)
[![Made with OpenCode](https://img.shields.io/badge/made%20with-OpenCode-d7c9a7?style=for-the-badge&labelColor=1d1512)](https://opencode.ai)
[![DeepSeek only](https://img.shields.io/badge/models-DeepSeek%20only-7d7263?style=for-the-badge&labelColor=1d1512)](https://www.deepseek.com)

[Download APK](https://github.com/caos-obliquo/tboi-recomp/releases/latest) ·
[History](HISTORY.md) · [Changelog](CHANGELOG.md) · [Plan](PLAN.md) · [Issues](https://github.com/caos-obliquo/tboi-recomp/issues)

</div>

<p align="center">
  <img src="docs/media/gameplay.webp" width="820" alt="TBOI Recomp running on Android: title screen, character select and an in-run game" />
</p>

An unofficial static-recompilation of **Repentance+ 1.9.7.20.J514** (Steam build
26934614) that runs the game natively on Android arm64 phones. It reads the game
files from your own Steam copy (imported once over adb), renders through
EGL/GLES3, plays audio with OpenAL Soft, supports touch and physical gamepads,
loads mods, and can sync saves through Steam Cloud.

This project builds on the recompilation work of
[`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)
and [`erofey88/isaac-repentance-plus-native-aarch64`](https://github.com/erofey88/isaac-repentance-plus-native-aarch64).
It ships **no Steam game data** — you must own The Binding of Isaac: Repentance+
on Steam to supply the game files locally.

<p align="center">
  <img src="docs/media/screenshot-title.png" width="49%" alt="Title screen on Android" />
  <img src="docs/media/screenshot-character.png" width="49%" alt="Character select on Android" />
</p>

## What this is

- **Native Android arm64 port** of the static-recompiled Repentance+ build:
  JNI + EGL/GLES3, 960×540 FBO letterboxed to the display, touch and gamepad
  input, Android lifecycle handling and an internal-storage payload.
- **Gradle-free APK build**: NDK clang, javac + d8 + aapt2 + zipalign (16 KB page
  alignment) + debug apksigner, all driven by `android/build_android.py`.
- **Steam Cloud save sync** compiled in from the upstream Switch host (TLS via
  Java `SSLSocket`); a PC or adb is not needed at sync time.
- **Mods and saves**: loads the same `mods/` and `saves/` layout as the PC build.
- **Latest-update policy**: the build tracks the latest official Steam
  Repentance+ release, with a documented re-lift runbook below.
- **Port credit**: `RECOMP BY CAOS-OBLIQUO` in the game's Team Meat 16-bold
  BMFont on the title screen and main-menu paper.

## On a phone

The touch layout follows
[`the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac):
the game's own HUD is the button set, and the virtual sticks appear only under
your thumbs.

| Control | What it does |
|---|---|
| **Left half (floating stick)** | Appears where your left thumb lands; 8-way move. Fades when lifted — no permanent circle. |
| **Right half (floating stick)** | Appears under your right thumb; aim and fire tears. |
| **Bottom item bar** | Active item with charge, pocket card/pill/active item, trinket and bomb count. Tap active = use, tap pocket = use, tap bomb = drop. Hold pocket/trinket = `Ctrl` (drop/swap); tap swap badges = `Ctrl`. |
| **Minimap (top-right)** | Tap for the map (`Tab`), hold to keep it held. |
| **Pause paper `II`** | Tap next to the minimap for pause (`Esc`). |
| **Active item (top-left)** | Tap to use (`Space`). |
| **Trinket / pocket corner** | Tap trinket = swap (`Ctrl`), hold = drop/swap; tap pocket = use (`Q`), hold = `Ctrl`. |
| **Menus** | Tap a row/button to pick it, tap again to choose; swipe to scroll; `< BACK` corner = `Esc`; tap title/cutscene to advance. |
| **Pad buttons (optional)** | A / B / X / Y, L1 / R1, STR, SEL, R and CTL remain on screen with pressed feedback. |
| **R** | Reset / restart the current run (`R`). |
| **CTL** | `Ctrl` — drop a trinket or card; swap items with Tainted Isaac / Tainted Lost-style mechanics. |
| **STR + SEL** | Quit the game cleanly (and push Steam Cloud saves). |

The memory offsets and HUD hit zones used for the 1.9.7.20.J514 build are
documented in [`docs/touch-hud.md`](docs/touch-hud.md).

<p align="center">
  <img src="docs/media/screenshot-run.png" width="82%" alt="In-run gameplay on Android" />
</p>

## On a controller

A physical gamepad works alongside the touch overlay. The Android input layer
maps the standard Xbox layout (`A/B/X/Y`, `L1/R1`, `START/SELECT`, d-pad and
both analog sticks) into the same XInput packet the recomp uses internally.
Bluetooth gamepads are supported by the platform; wired/USB-C controllers work
out of the box.

## Saves, mods and Steam Cloud

- **Saves** live under the app's internal game folder:
  `/data/user/0/org.tboi.recomp/files/game/saves/` (hidden from adb by Android
  17 FUSE; use `run-as` or the helper scripts).
- **Mods** live under `files/game/mods/`. Workshop mods imported from the PC
  build, plus Lua mods, load through the upstream mod engine.
- **Manual PC import** over adb:

  ```sh
  bash scripts/sync-pc.sh            # saves + options + mods
  bash scripts/sync-pc.sh saves
  bash scripts/sync-pc.sh mods
  ```

- **Steam Cloud sync** is opt-in and off by default (the persisted Cloud
  setting starts disabled). Provision a token once from the PC:

  ```sh
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
  bash scripts/push-steam-token.sh
  ```

  On launch the app pulls newer cloud saves before starting the game and pushes
  after a clean quit (`[steam-sync]` in `adb logcat -s IsaacRecomp`). Conflicting
  local copies are backed up under the app-private
  `files/game/steam-cloud-backup/<UTC-timestamp>/`; nothing is deleted. A
  deferred or conflicting pull leaves saves untouched and invalidates any
  previous pull marker, and the automatic clean-quit push is skipped while an
  unresolved conflict is recorded, so a conflict cannot upload over the cloud
  copy. Set `ISAAC_STEAM_SYNC=0` to disable sync. The token is never printed.
  On-device QR sign-in and the Java conflict panel are not wired yet.

## Install

1. Grab the latest debug-signed APK from
   [Releases](https://github.com/caos-obliquo/tboi-recomp/releases/latest) and
   sideload it on an arm64 Android phone (minSdk 30 / Android 11+; tested on
   Android 17).
2. Copy your own Repentance+ game payload once over USB with adb. The helper
   installs the APK, pushes the payload into the app's internal storage and
   launches it:

   ```sh
   bash scripts/device-install.sh
   ```

3. Optional: import your PC saves and mods with `scripts/sync-pc.sh`, or set up
   Steam Cloud as described above.

APK inspection and alignment checks:

```sh
python3 scripts/verify-apk.py
adb logcat -s IsaacRecomp
```

## Build it yourself

Requirements: Android NDK `29.0.14206865`, build-tools `37.0.0`, JDK 21, adb,
rootless podman (for the Linux aarch64 baseline build), `rsvg-convert` only for
icon regeneration, and the pinned inputs under `inputs/`, `src/erofey88/` and
`build/isaac-work/` (not committed; see [PLAN.md](PLAN.md) for how the input is
prepared). Three upstream host patches are tracked and must be applied in
order to a fresh upstream clone (`src/erofey88`):

1. [`patches/0001-native-steamcm-android-tls.patch`](patches/0001-native-steamcm-android-tls.patch)
   — Android TLS/HTTPS transport for Steam Cloud.
2. [`patches/0002-steam-achievements-android.patch`](patches/0002-steam-achievements-android.patch)
   — optional `isaac_fs_set_persist_observer` hook used by `android_jni.c` for
   local achievement unlock capture. Without it `libisaac.so` fails to link.
3. [`patches/0003-steamsync-conflict-defer.patch`](patches/0003-steamsync-conflict-defer.patch)
   — Steam Cloud conflict defer/cancel semantics and cancellation checks in
   `native_steamsync.{c,h}`. Without it the Android Cloud menu cannot link its
   ask/cancel hooks.

```sh
git -C src/erofey88 apply ../../patches/0001-native-steamcm-android-tls.patch
git -C src/erofey88 apply ../../patches/0002-steam-achievements-android.patch
git -C src/erofey88 apply ../../patches/0003-steamsync-conflict-defer.patch
```

All three patches can be checked without touching the tree first:

```sh
git -C src/erofey88 apply --check ../../patches/0001-native-steamcm-android-tls.patch
git -C src/erofey88 apply --check ../../patches/0002-steam-achievements-android.patch
git -C src/erofey88 apply --check ../../patches/0003-steamsync-conflict-defer.patch
```

```sh
# Full native build ~19 min; incremental when only Java/platform files changed.
bash scripts/build-android.sh
bash scripts/build-android.sh --only steam          # one unit (substring match)
bash scripts/build-android.sh --skip-java --skip-apk
bash scripts/build-darkos.sh                        # Linux aarch64 baseline (optional)
bash scripts/device-install.sh                      # adb install + payload + launch
python3 scripts/verify-apk.py                       # alignment / ELF / JNI checks
python3 scripts/make_icon.py                        # regenerate icon mipmaps
python3 scripts/make_readme_media.py                # regenerate banner + gameplay preview
```

Outputs: `android/build/tboi-recomp-debug.apk` (debug-signed),
`android/build/libisaac.so`, `android/build/game-payload.tar`.

## Latest-update policy

The build must always match the latest official Steam Repentance+ PC release.
Current target: **1.9.7.20.J514**, Steam build **26934614**
(`isaac-ng.exe` sha256 `c8337b95…9426a`, DRM-free PE sha256
`b29ce1c1…fd79ace`, PE size 9,349,632 B). Version definitions live in
`src/erofey88/sources/isaac-switch-native/host/versions/<ver>/version.json`.

Repeatable update procedure:

1. Check the latest build on wiki.gg `Version_History` or with
   `steamcmd +login anonymous +app_info_update 1 +app_info_print 250900 +quit`.
2. Refresh the Steam copy, run Steamless v3.1.0.5, and verify `pe.sha256`.
3. If no `host/versions/<ver>/version.json` exists, port the upstream
   `prepare-input.py` definitions and re-lift (~25k functions).
4. Rebuild: `bash scripts/build-darkos.sh` then `bash scripts/build-android.sh`.
5. Update the version in this README, `PLAN.md` and `CHANGELOG.md`.
6. Run the phone smoke test and `scripts/verify-apk.py`.

## Repository layout

```
README.md, PLAN.md, CHANGELOG.md, NEXT-CHAT.md   project docs
LICENSE                                          GPL-3.0 (base source)
NOTICE.md                                        legal / attribution notice
docs/media/                                      banner, gameplay preview, screenshots, icon
docs/touch-hud.md                                touch layout + verified 1.9.7.20 offsets
android/                                         Android platform layer + APK build
  android_jni.c                                  JNI entry, env, game root, Steam sync hook,
                                                 menu-screen credit state
  android_steam_jni.c, android_steam_tls.h       JNI bridge to Java SSLSocket (Steam CM TLS)
  android_isaac_gaps.c                           missing 1.9.7.20 functions (0x0042e3e0)
  android_input.c/.h                             touch + gamepad → XInput packet, key queue
  native_window_android.c                        ANativeWindow + EGL/GLES3, 960x540 FBO, pause
  build_android.py                               NDK clang → javac/d8/aapt2/zipalign/apksigner
  res/mipmap-*/ic_launcher.png                   generated app icon (scripts/make_icon.py)
  assets/teammeatfont16bold*                     Team Meat BMFont for the menu credit
  java/org/tboi/recomp/                          IsaacActivity, ControlsView, NativeBridge,
                                                 SteamTls, IsaacFont
  AndroidManifest.xml                            minSdk 30, targetSdk 34, INTERNET, icon
patches/0001-native-steamcm-android-tls.patch    upstream patches (0001-0003, apply in order)
scripts/build-android.sh                         build libisaac.so + tboi-recomp-debug.apk
scripts/build-darkos.sh                          aarch64 Linux baseline build (podman)
scripts/device-install.sh                        adb install + payload push + launch
scripts/sync-pc.sh                               manual PC saves + mods import over adb
scripts/push-steam-token.sh                      install steam-token.txt on the phone
scripts/verify-apk.py                            APK inspection (alignment, ELF, JNI symbols)
scripts/make_icon.py                             regenerate app/repo icon
scripts/make_readme_media.py                     regenerate banner + gameplay preview
scripts/icon_assets/                             icon source refs
docker/Dockerfile.darkos                         alternative darkos image for a normal Docker host
.github/workflows/ci.yml                         repo sanity + syntax CI
```

Generated or owner-local data is gitignored and never committed: `inputs/`
(DRM-free PE), `src/` (pinned upstream clone), `build/`, `logs/`,
`android/build/`, `android/vendor/`, `android/debug.keystore`, `tools/`,
`*.exe`, `*.dll`, `*.iso`.

## Known issues / open work

- Touch HUD (floating sticks, item bar, tappable HUD, tap/swipe menus;
  issue #17): implemented and locally build-verified; updated on-device
  screenshots and final on-phone smoke test are pending when the phone is
  reconnected.
- Steam Cloud sync has not yet been exercised with a real account token on the
  phone (#10).
- `CONTINUE` can be greyed with an imported PC gamestate; `scripts/check-latest.sh`
  is not written yet (#9).
- Achievements tracking is not wired yet (#8).
- Audible audio, Bluetooth gamepad, pause/resume and 30-minute soak/thermals
  have not been fully verified.
- The x87 80-bit lowering gap (2 upstream functions) remains.

## Star History

<a href="https://www.star-history.com/?type=date&repos=caos-obliquo%2Ftboi-recomp">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=caos-obliquo/tboi-recomp&type=date&theme=dark&legend=top-left" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=caos-obliquo/tboi-recomp&type=date&legend=top-left" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=caos-obliquo/tboi-recomp&type=date&legend=top-left" />
 </picture>
</a>

## Credits

**Built with OpenCode + DeepSeek only.** Every line of this port, tooling,
README, and release was produced using OpenCode and DeepSeek models — no Claude,
no GPT.

This port stands on the work of several projects and communities:

- **[`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)**
  (GPL-3.0) — static recompilation to WebAssembly, the touch-control layout that
  inspired the HUD roadmap, and the port-credit presentation.
- **[`erofey88/isaac-repentance-plus-native-aarch64`](https://github.com/erofey88/isaac-repentance-plus-native-aarch64)**
  v1.2 — native aarch64 lift and the Switch/Steam Cloud host groundwork used as
  the base for this Android port.
- **[`caos-obliquo/tboi-recomp-cleanroom`](https://github.com/caos-obliquo/tboi-recomp-cleanroom)**
  (GPL-3.0) — the earlier clean-room C++17 Android engine and platform research
  that informed the Android build, input and lifecycle work.
- **[`TeamREPENTOGON/REPENTOGON`](https://github.com/TeamREPENTOGON/REPENTOGON)**
  (GPL-2.0) — function signatures, game API documentation and reference notes
  used throughout the lift, input and mod work.
- **Android port, packaging, icon and docs:** caos-obliquo.
- **The Binding of Isaac: Repentance+:** © Nicalis, Inc. / Edmund McMillen.
  This is an unofficial fan project, not affiliated with or endorsed by Nicalis,
  Edmund McMillen or Valve.

## License and legal

The source code in this repository is licensed under **GPL-3.0**; see
[LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).

This is an unofficial recompilation for interoperability and preservation. It
contains **no game content needed to play**; it loads the game files from a
legitimate Steam copy you own. The Binding of Isaac, its names, artwork, music
and other game assets remain the property of their respective copyright holders.
Small identification assets in this repository (app icon and the menu-credit
font bitmap) are included only for identification/interoperability and remain
the property of their owners; if you are a rights holder and want something
removed, open an issue or contact the maintainer. Please do not sell the APK or
redistribute game data. If you like the game, buy it on Steam.
