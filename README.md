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
your thumbs. The default HUD is touch-only — no permanent stick circles and no
on-screen pad buttons.

| Control | What it does |
|---|---|
| **Left half (floating stick)** | Appears where your left thumb lands; 8-way sector-latched move with rim-drag base. Fades when lifted — no permanent circle. |
| **Right half (floating stick)** | Appears under your right thumb; 4-way aim and fire, re-landing on the previous base within 1.2 s / 65 CSS px. |
| **Bottom item bar** | Active item with charge, pocket card/pill/active item and bomb count, plus Tainted second-item swap badges; twins share one bomb slot between Jacob and Esau. Tap active = use, tap pocket = use, tap bomb = drop; hold pocket = `Ctrl`; tap swap badges = `Ctrl`. Icons come from a locally generated HUD pack (vector fallback when absent). |
| **Trinket (bottom-left)** | Tap = `Ctrl` (drop/swap), hold = `Ctrl` until lift; works with either trinket slot. |
| **Active item (top-left)** | Hold to use (`Space`; twins use the twin action). |
| **Minimap (top-right)** | Tap latches `Tab` on/off; hold keeps `Tab` while held; holding while latched clears the latch. |
| **Pause paper `II`** | Tap next to the minimap for pause and pause options (`Esc`). |
| **Twin mark** | Beside the pause paper for The Forgotten/Soul (tap = `Ctrl`) or Jacob/Esau (hold = `Ctrl`); active/pocket corner hotspots are disabled for twins. |
| **Pocket corner (bottom-right)** | Tap = `Q`, hold = `Ctrl` (twins use the twin action); disabled for twins. |
| **Menus** | Tap a row/button to select and tap again to confirm (or one-tap confirm when rows are ≥40 CSS px apart), swipe to step the cursor, and tap the `< BACK` sticker, corner, or two-finger tap for `Esc`; per-screen row-walk/confirm, pause papers and options are wired. Cutscene-to-Enter skipping is not wired yet. |
| **Pad toggle icon** | Compact gamepad glyph always visible right of the active corner/BACK sticker; tap toggles the optional on-screen pad. |
| **Optional on-screen pad** | Hidden by default. When enabled: A/B/X/Y, L1/R1, STR, SEL, CTL, and R only during a run, with pressed feedback; persisted in app-private prefs (`isaac_touch` / `pad_visible`). Physical gamepads/keyboards remain independent of pad visibility. |
| **R** | Reset / restart the current run (`R`); visible and fires only on the optional pad while a run is active. |
| **CTL** | `Ctrl` — drop a trinket or card; swap items with Tainted Isaac / Tainted Lost-style mechanics. Exists only on the optional pad. |
| **STR + SEL** | Quit the game cleanly once per combo until released (`Start+Select` on a physical pad too) and push Steam Cloud saves when sync is enabled. |

The HUD icon pack is generated locally from your own game payload
(`python3 scripts/make_hud_assets.py`) and installed into the app-private
`files/game/hud-assets` directory by `scripts/device-install.sh`. It is never
committed or packed into the APK; when absent or undecodable the HUD falls back
to vector drawing. The verified 1.9.7.20.J514 memory offsets, HUD hit zones,
schema and icon pack details are documented in
[`docs/touch-hud.md`](docs/touch-hud.md) and
[`docs/touch-hud-spec.md`](docs/touch-hud-spec.md). The Steam Cloud menu entry
(`CLOUD` chip / long-press Select) and no-adb runbook are in
[`docs/steam-cloud-menu.md`](docs/steam-cloud-menu.md).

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

- **Steam Cloud sync** is opt-in and off by default (`sync_enabled=0` in the
  app-private `files/game/steam-cloud-settings.txt`; default conflict policy
  `Ask`). Provision the optional token once from the PC:

  ```sh
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py login
  python3 src/erofey88/sources/isaac-switch-native/host/steam_cloud_cm.py token-file
  bash scripts/push-steam-token.sh
  ```

  The token lives only in app-private `files/game/steam-token.txt` (mode `600`);
  `scripts/push-steam-token.sh` streams it over adb stdin, verifies the mode and
  never echoes it. Logs report token presence only, never the value or raw
  account id.
- **Steam Cloud control menu:** outside a run, tap the `CLOUD` chip at the top
  of the picture or hold the physical Select button for about 600 ms (short
  Select taps still reach the game; `Start+Select` remains clean quit). The
  `STEAM CLOUD` panel has Sync ON/OFF, Pull now, Push now, On conflict
  (`Ask` / `Keep phone` / `Keep Steam`), Token (`present` / `not installed` /
  `invalid`), Last result and Close. The open panel consumes all touch/pad
  input, is hidden/closed in a run, and an `Ask` conflict opens a Keep phone /
  Keep Steam / Cancel sync prompt. Settings and the last result are persisted
  atomically in the app-private game directory (not SharedPreferences).
- **Backups and gating:** before every explicit pull/push replace from the
  Cloud menu (`Pull now` / `Push now`), the native worker copies all six local
  phone-side slot files (`persistentgamedata1-3.dat`, `gamestate1-3.dat`) to
  app-private `files/game/steam-cloud-backup/<UTC-timestamp>/` with a
  metadata-only manifest. The automatic startup pull instead backs up only each
  slot it replaces via the upstream engine under
  `saves/save_backups/steam-<timestamp>/`, and the automatic clean-quit push
  replaces no local saves and writes no local backup. The Steam cloud copy is
  never pre-downloaded before a replace, so for `Keep phone` (`keep_local`) only
  the local-side backup exists and nothing is silently overwritten. Automatic
  startup pull and clean-quit push run only when Sync is ON;
  `ISAAC_STEAM_SYNC=0` is the hard override. A deferred or unresolved conflict
  leaves saves untouched, invalidates any previous pull marker and skips the
  automatic clean-quit push until resolved in the menu; a missing or corrupt
  `saves/steam-sync-state.txt` baseline defers rather than overwrite. Offline,
  timeout, missing/invalid token and disabled states report fixed categories
  and never claim success.
- **Token and sign-in boundary:** on-device QR sign-in/token entry is not
  implemented yet, so first-time token provisioning still needs a PC/adb step;
  without a token the game stays playable offline and the panel shows
  `Token: not installed`. The full phone-only menu workflow and the older-PC
  version-mismatch caveat are in the
  [no-adb mobile runbook](docs/steam-cloud-menu.md#6-no-adb-mobile-only-runbook).
- **Version mismatch:** this build targets the verified 1.9.7.20.J514 payload
  only. An older PC build or a save from another version may have different
  bytes/definitions; back up first, leave conflict policy on `Ask`, and do not
  claim cross-version save safety.

## Steam achievements

Local unlock tracking and backfill run offline in `android/android_achievements.c`:
the native core parses achievement definitions (`steam_name`, text, gfx,
description) from your own payload archives (`afterbirthp.a` first, then the
documented mount order), validates `persistentgamedataN.dat` (magic, section
count, payload bounds, CRC), maps unlocked local ids to stable `steam_name` keys
and writes an atomic app-private queue (`isaac-achievements-queue-v1.txt`). Save
writes are observed and clean quit rescans the saves directory.

- **Default local-only:** no verified Steam CM achievement transport is installed
  by default (`android_achievements_set_transport(NULL)` at startup). Flushes
  stay `deferred/unverified`, no network achievement call is made and nothing is
  marked confirmed. Only a verified transport installed after a live probe can
  send and confirm pending entries; Steam Web API unlock calls are a no-go.
- **Stable IDs and backfill:** queue keys are the definitions' `steam_name`
  values. For example Tainted Lost is local id `484` → `The Baleful`; The Lamb
  ids `41`, `348`, `221`, `239` are resolved from the local definitions, never
  from a hardcoded list or the PC-imported staging save.
- **Absent local state is re-earned:** an unlock is enqueued only when the
  device's own validated local save byte says unlocked; absent, unreadable or
  rejected state, or a definition missing from the payload, is skipped and never
  fabricated. An older laptop/PC build or a not-fully-updated phone build can
  expose different definition/save sets, so achievements absent from local state
  must be re-earned.
- See [`docs/steam-achievements.md`](docs/steam-achievements.md) for the
  protocol, privacy rules, backfill/re-earn policy and the deferred live CM
  probe (Task 4.2 / issue #8).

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
   Steam Cloud as described above (the
   [no-adb mobile runbook](docs/steam-cloud-menu.md#6-no-adb-mobile-only-runbook)
   covers operating the Cloud menu, pulls/pushes and conflict prompts once a
   token is installed).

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
# On a fresh upstream clone, check first that all three patches apply cleanly
# (--check fails once a patch is already applied), then apply them in order:
git -C src/erofey88 apply --check ../../patches/0001-native-steamcm-android-tls.patch
git -C src/erofey88 apply --check ../../patches/0002-steam-achievements-android.patch
git -C src/erofey88 apply --check ../../patches/0003-steamsync-conflict-defer.patch

git -C src/erofey88 apply ../../patches/0001-native-steamcm-android-tls.patch
git -C src/erofey88 apply ../../patches/0002-steam-achievements-android.patch
git -C src/erofey88 apply ../../patches/0003-steamsync-conflict-defer.patch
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
python3 scripts/make_hud_assets.py                  # build the local HUD icon pack (needs payload + Pillow)
```

Outputs: `android/build/tboi-recomp-debug.apk` (debug-signed),
`android/build/libisaac.so`, `android/build/game-payload.tar`.

Local deterministic checks (no phone, adb, network, game data or real token):

```sh
python3 -m py_compile android/build_android.py scripts/verify-apk.py \
  scripts/make_icon.py scripts/make_hud_assets.py \
  scripts/test_achievements.py scripts/test_steam_cloud.py
python3 scripts/test_achievements.py     # achievement core parser/queue/transport mock
python3 scripts/test_steam_cloud.py      # token install, Cloud settings, conflict bridge
node scripts/test_touch_state.mjs        # touch HUD/menu/Cloud-menu harness
```

The touch harness prints `MODE: JAVA` and compiles/probes `ControlsView.java`
when `javac` is available (using `android.jar` from `ANDROID_HOME` when present,
otherwise generated compile-only Android stubs) and falls back to a clearly
labelled JS mirror only when `javac` is missing. CI runs the same Python syntax
check, both Python test scripts and the Node harness on every push and pull
request.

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
docs/touch-hud.md                                touch HUD, icon pack + verified 1.9.7.20 offsets
docs/touch-hud-spec.md                           browsing-of-isaac parity specification
docs/steam-cloud-menu.md                         Cloud menu design, failure table + no-adb runbook
docs/steam-achievements.md                       achievement protocol, backfill/re-earn policy
android/                                         Android platform layer + APK build
  android_jni.c                                  JNI entry, env, game root, Steam sync + Cloud menu
  android_steam_jni.c, android_steam_tls.h       JNI bridge to Java SSLSocket (Steam CM TLS)
  android_achievements.c/.h                      local achievement parser, queue, gated transport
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
patches/0002-steam-achievements-android.patch    persist observer hook for local unlock capture
patches/0003-steamsync-conflict-defer.patch      Cloud conflict defer/cancel + ask bridge
scripts/build-android.sh                         build libisaac.so + tboi-recomp-debug.apk
scripts/build-darkos.sh                          aarch64 Linux baseline build (podman)
scripts/device-install.sh                        adb install + payload + optional HUD pack push + launch
scripts/sync-pc.sh                               manual PC saves + mods import over adb
scripts/push-steam-token.sh                      install steam-token.txt on the phone
scripts/verify-apk.py                            APK inspection (alignment, ELF, JNI symbols)
scripts/make_icon.py                             regenerate app/repo icon
scripts/make_hud_assets.py                       generate local HUD icon pack from the payload
scripts/make_readme_media.py                     regenerate banner + gameplay preview
scripts/test_achievements.py                     offline achievement core/queue/transport tests
scripts/test_steam_cloud.py                      offline token/Cloud settings/conflict tests
scripts/test_touch_state.mjs                     deterministic touch HUD/menu/Cloud-menu harness
scripts/icon_assets/                             icon source refs
docker/Dockerfile.darkos                         alternative darkos image for a normal Docker host
.github/workflows/ci.yml                         repo sanity + syntax/tests CI
```

Generated or owner-local data is gitignored and never committed: `inputs/`
(DRM-free PE), `src/` (pinned upstream clone), `build/`, `logs/`,
`android/build/`, `android/vendor/`, `android/debug.keystore`, `tools/`,
`*.exe`, `*.dll`, `*.iso`.

## Known issues / open work

- Touch HUD (floating sticks, item bar, tappable HUD, tap/swipe menus,
  optional pad toggle, local icon pack with vector fallback; issue #17):
  implemented and covered by the offline harness and confirmed by the local
  APK build/verify; updated on-device screenshots and the smoke test are
  deferred to Task 4.2 when the phone is reconnected.
- Steam Cloud control menu and automatic sync are implemented and offline
  tested; a real-token run on the phone has not been performed yet (#10).
- Achievements: local definitions/save parser, stable-ID queue/backfill and the
  default-off verified-gated transport are implemented and offline tested; the
  live Steam CM achievement probe/transport and on-device validation are pending
  (Task 4.2 / issue #8). Absent local state must be re-earned, never fabricated.
- Build status: the APK was built and verified locally with
  `bash scripts/build-android.sh` → `android/build/tboi-recomp-debug.apk`
  (~54.0 MB) and `python3 scripts/verify-apk.py` (pass); no phone/adb smoke
  test has been run for this phase yet (Task 4.2).
- `CONTINUE` can be greyed with an imported PC gamestate; `scripts/check-latest.sh`
  is not written yet (#9).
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
