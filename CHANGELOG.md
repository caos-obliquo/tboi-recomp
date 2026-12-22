# Changelog

## [Unreleased]

### Added
- Browsing-of-isaac touch HUD redesign (Phase 2, `ControlsView.java` +
  `TouchState`/`NativeBridge.readGameState`): floating left/right sticks with
  rim-drag base, sector-latched 8-way move / 4-way fire and fire-stick reland
  (no permanent circles); bottom-centre item bar with active+charge, pocket
  card/pill/active, bomb/golden count and Tainted swap badges in reference
  slot/badge geometry (twins share one bomb slot); HUD hotspots and pause/twin
  marks at `hudLayout(o)`; per-screen direct menu taps, row-walk with settle
  guards, 34 CSS-px swipes, `< BACK` sticker and two-finger Esc; optional
  on-screen pad hidden by default behind the always-visible pad toggle
  (`isaac_touch` / `pad_visible`), with R visible/firing only in a run and
  CTL/STR/SEL only in the optional pad. Physical gamepad/keyboard input stays
  independent of pad visibility.
- Local HUD icon pack (`scripts/make_hud_assets.py` → ignored
  `android/build/hud-assets`, pushed by `scripts/device-install.sh` to
  `files/game/hud-assets`): `isaac-touch-hud-2` manifest, active/pocket/card/
  bomb/mark sheets, charge bar and BMFont; `ControlsView` loads it once
  all-or-nothing and falls back to vector drawing when absent or invalid. No
  game art is committed or packed into the APK.
- `scripts/test_touch_state.mjs` — deterministic touch gesture/menu/Cloud-menu
  harness compiling and probing `ControlsView.java` in `MODE: JAVA` when
  `javac` exists (using `android.jar` or generated compile-only stubs), with a
  clearly labelled JS mirror fallback; CI runs it on every push/PR.
- Steam achievements local core (Phase 3, `android/android_achievements.c/.h`):
  native parser for achievement definitions from the user's own payload
  archives and validated `persistentgamedataN.dat` (magic/header/count/CRC),
  mapping unlocked local ids to stable `steam_name` keys (Tainted Lost local
  id `484` → `The Baleful`; The Lamb ids `41`/`348`/`221`/`239` resolved from
  definitions), atomic app-private queue (`isaac-achievements-queue-v1.txt`),
  persist-observer save capture and clean-quit rescan, retry/backoff and
  idempotent backfill. Publish transport is default-off verified-gated until a
  live CM probe; absent local state is re-earned, never fabricated.
- `scripts/test_achievements.py` — 40 offline deterministic parser/mapping/
  queue/transport-mock/static tests (synthetic fixtures only) plus
  `docs/steam-achievements.md` policy, privacy and version-mismatch record.
- Steam Cloud control menu (Phase 3, `android/android_jni.c` +
  `NativeBridge.java`, `ControlsView.java`, `IsaacActivity.java`): persistent
  app-private settings/status (`files/game/steam-cloud-settings.txt`, atomic
  mode 0600) with default Sync OFF and conflict policy Ask; `CLOUD` chip
  outside runs and 600 ms Select long-press; `STEAM CLOUD` panel (Sync, Pull
  now, Push now, On conflict, Token presence, Last result, Close) with
  touch/controller focus and modal conflict prompt; native conflict-ask bridge
  with prompt ids/timestamps, bounded waits and non-interactive automatic
  defer; backups of all six synced slot files to
  `files/game/steam-cloud-backup/<UTC-stamp>/` with metadata-only manifest
  before explicit pull/push replace; token-presence-only logging from the
  app-private internal token path.
- `docs/steam-cloud-menu.md` — Cloud menu design/failure table, no-adb
  mobile-only runbook (§6) and older-PC vs verified Android 1.9.7.20.J514
  version-mismatch caveat (§6.3); `scripts/test_steam_cloud.py` extended for
  settings/persistence, conflict bridge, gating, result semantics and static
  checks.
- Tracked upstream patches documented in order: 0002
  `patches/0002-steam-achievements-android.patch` adds the optional
  `isaac_fs_set_persist_observer` hook for local unlock capture; 0003
  `patches/0003-steamsync-conflict-defer.patch` adds Cloud conflict
  defer/cancel semantics, cancellation predicate and per-slot statuses.
- `docs/touch-hud.md` — touch layout and the verified 1.9.7.20.J514 memory
  offsets (Game `0x00c9a5f8`, Manager `0x00c9b194`, MenuManager `0x00c9b9a4`,
  Player active/pocket/trinket/bomb fields) used by the HUD state reader.
- `docs/touch-hud-spec.md` — browsing-of-isaac parity spec with the Phase 2
  implementation status table and links to the Cloud menu/no-adb runbook.
- `HISTORY.md` — project history from the first lift through the public release.
- `SECURITY.md` — private vulnerability reporting and sensitive-data policy.
- Full credits for all base projects and reference work: the-browsing-of-isaac,
  erofey88/isaac-repentance-plus-native-aarch64, tboi-recomp-cleanroom and
  REPENTOGON.
- README and HISTORY credit note: built with OpenCode + DeepSeek only
  (OpenCode/DeepSeek badges in the README header).

### Changed
- README, HISTORY and this changelog refreshed for Phase 2/3: Steam Cloud is
  described as opt-in with persisted default-OFF `sync_enabled`, app-private
  `files/game/steam-cloud-settings.txt` and conflict backups under
  `files/game/steam-cloud-backup/<UTC-timestamp>/`, pointer to the no-adb
  runbook, achievements described as local-only until a verified CM transport
  (Tainted Lost/The Lamb backfill and re-earn policy), and test/build/verify
  commands listed.
- CI (`.github/workflows/ci.yml`) now also compiles with `py_compile` and runs
  `scripts/test_achievements.py`, `scripts/test_steam_cloud.py` and
  `node scripts/test_touch_state.mjs` (with `ANDROID_HOME`/android.jar when
  available; otherwise the harness auto-stubs or uses its JS mirror). Existing
  sanity checks are unchanged.
- README cleaned up for the public repository: removed the duplicated
  "Star history" heading, linked the project history and refreshed credits.
- PR/issue templates and PLAN wording updated for the public-repository state.

### Pending verification
- APK built and verified locally (`bash scripts/build-android.sh` →
  `android/build/tboi-recomp-debug.apk` ~54.0 MB; `python3 scripts/verify-apk.py`
  pass). On-device touch HUD, real-token Steam Cloud and achievement probe
  validation are deferred to Task 4.2; no phone/adb test was run for this
  update.

## [0.2.0] — 2026-12-20

Public community release of the Android arm64 port.

### Added
- On-screen **R** (reset/restart run) and **CTL** (`Ctrl` — drop trinket/card,
  Tainted swap mechanics) buttons in `ControlsView.java`; they send Android
  key events `KEYCODE_R` / `KEYCODE_CTRL_LEFT` through `NativeBridge.keyEvent`
  to the native key queue, and release their key on touch-up/cancel.
- Public README overhaul: banner, release/stars/forks/last-commit badges,
  animated gameplay preview (`.webp`), refreshed device screenshots, touch
  control table, controller/saves/Steam Cloud/install/build/update sections,
  star history, credits and legal disclaimer.
- `scripts/make_readme_media.py` — regenerates `docs/media/banner.webp` and
  `docs/media/gameplay.webp` from the device screenshots.
- `NOTICE.md` — unofficial-fan-project and copyright/attribution notice.
- Repository is now public at `caos-obliquo/tboi-recomp` (the old clean-room
  repository is preserved as `caos-obliquo/tboi-recomp-cleanroom`).

### Changed
- Sanitized private/local data from tracked docs and scripts: personal paths,
  phone serial, Steam userdata id, private repo links, and hardcoded user-home
  paths now use `$HOME`/`Path.home()`/script-relative paths.
- README now documents the actual on-screen controls, including STR+SEL quit,
  and links the browsing-style touch HUD roadmap in issue #17.
- APK rebuild: 56,448,072 bytes, sha256
  `a4a6e6dcba7f271fe550f0bc67ed8cb922e0278f54c5670dbe9c3868d160f2a9`.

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
- App/repo icon: the exact Tainted Lost sad sprite and brown-room pixels from
  the user's reference screenshot, with the emo-SpongeBob hair silhouette cut
  from its reference and cleaned of face outlines, plus a bottom TBOI RECOMP
  band. Generated by `scripts/make_icon.py` from `scripts/icon_assets/`
  (512px `docs/media/icon.png`, embedded-PNG SVG, Android mipmaps 48–192px),
  wired into `AndroidManifest.xml` (`android:icon`/`roundIcon`) and `aapt2`
  resource compile in `build_android.py`.
- Pretty project README: centered icon, shields.io badges, star-history chart,
  title/run screenshots and the current verification matrix.
- Release asset: `tboi-recomp-debug.apk` (54 MB, sha256
  `e795047ad283336a2e8b7b3af2f4449ded6ed3bf78f536a4bc9ce0d3dd50ceb8`).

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
- Resized the emo hair on the app icon (`scripts/make_icon.py`, 45→36 grid
  cells wide, 13→8 cells above the sprite top) so the Tainted Lost face stays
  dominant while the hair still frames the head.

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
