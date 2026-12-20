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
| M3 | Android project scaffold (NDK) | Gradle+NDK builds `libisaac.so` linked against host/ + lifted C | **done** (no Gradle: aapt2+d8+apksigner → 53.7 MB APK) |
| M4 | First boot on phone | menu renders, 1 run, touch input | **done (boot)** — cutscene → FILE SELECT, 60 fps (16–17 ms/frame), touch A works, OpenAL up |
| M5 | Playable QA | save/continue, audio, 30-min soak, controller | **in progress** — PC save/mod import, mods on, touch fixes, Steam Cloud sync code |
| M6 | Package | `tboi-recomp.apk`, game files loaded from user folder, README | **in progress** — icon + pretty README done; v0.1.0 debug APK release published; on-device QR sign-in still open |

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

## M3 — Android arm64 build — BUILT (2026-12-20)

Staging dir `android/` (kept out of `src/erofey88` so the upstream clone stays pristine), build
driver `android/build_android.py` (`scripts/build-android.sh`).

- **Window/GL**: `android/native_window_android.c` — replaces `native_window_sdl.c`:
  ANativeWindow → EGLSurface + EGL/GLES 3.0 context, 960x540 FBO aspect-blitted to the drawable
  (same layout as darkos), 1x1 pbuffer keeps the context current while paused/no Surface, window
  surface re-created on resume (context + FBO survive), swap blocks the game thread while paused
  (`g_paused`/no window → 0% CPU).
- **Input**: `android/android_input.c` — two sources (0 = touch, 1 = physical gamepad) combined
  into the 16-byte XInput packet (`isaac_native_pad_state`); Android keycodes → Win32
  vk/scancode queue (`isaac_input_key`). Java `ControlsView` draws floating left/right sticks
  (move / shoot) + A, B, X, Y, L1, R1, START, SEL buttons (Start+Sel quits), routes gamepad
  axes/keys and keyboard; `IsaacActivity` hosts SurfaceView + ControlsView, fullscreen immersive,
  dispatchKeyEvent/dispatchGenericMotionEvent.
- **Audio**: OpenAL Soft 1.24.3 built for Android (`android/vendor/openal-soft-1.24.3`,
  CMake + NDK toolchain, `ALSOFT_BACKEND_OPENSL=ON`, `ANDROID_STL=c++_static`, stripped to
  1.5 MB) + the existing `native_audio_al.c`.
- **JNI**: `android/android_jni.c` — `JNI_OnLoad` pipes stdout/stderr → logcat tag `IsaacRecomp`;
  `NativeBridge.start` sets env (HOME/XDG_DATA_HOME/ISAAC_SAVE_DIR/ISAAC_NATIVE_WINDOW=1/
  `ISAAC_NATIVE_MODS=0` initially, flipped to 1 + `ISAAC_NATIVE_MODS_DIR` in M5;
  ISAAC_SKIP_SIZE_CHECK=1/ISAAC_CRASH_LOG), finds game payload in
  `<externalFilesDir>/game` then `<filesDir>/game` (files: `isaac.segs.bin` + `guest/`), calls
  `isaac_native_main(4, {isaac, segs, guest, main})` on the Java game thread.
- **APK** (no Gradle): javac --release 8 + d8 + aapt2 link + zip (STORED libs) +
  zipalign -P 16 -f 4 (16 KB pages) + apksigner (debug keystore `android/debug.keystore`,
  ignore in git). minSdk 30, targetSdk 34, debuggable, single activity `org.tboi.recomp.IsaacActivity`.
- **Build**: 128 units compiled with NDK clang `aarch64-linux-android34` (18m51s first time),
  `libisaac.so` 52.2 MB (NEEDED: libopenal/EGL/GLESv3/android/log/m/log_c; LOAD align 0x4000),
  `libopenal.so` 1.5 MB, APK `android/build/tboi-recomp-debug.apk` 53.7 MB (verify: 16KB
  aligned libs at data offsets 16384 / 54755328; JNI + host symbols present).
## M4 — first boot on phone — BOOT WORKS (2026-12-20)

Device: Motorola Signature (`vantage_g`, Android 17, arm64-v8a), USB adb (serial `<phone-serial>`).
- Install path that works: `scripts/device-install.sh` → `adb install -r` + payload extracted
  with `run-as org.tboi.recomp` into the app's internal `files/game` (external
  `/sdcard/Android/data/.../files/game` is NOT readable by the app: adb-shell-created files are
  uid shell and Android FUSE denies the app uid → "game files not found" then exit; the script
  now tests `run-as test -r` and falls back to `run-as tar xf` from `/data/local/tmp`).
- First fix: `IsaacActivity.onCreate` called `hideSystemBars()` before `setContentView` →
  `NullPointerException` from `PhoneWindow.getInsetsController`; moved after `setContentView`.
- Evidence: logcat `[android] external game: ...`, `game root: ...`; intro cutscene renders
  (`[odsa] playing cutscene 1 (Intro)`), then FILE SELECT menu (screenshots logs/boot1.png,
  logs/boot2.png); `[isaac][frame] ... frames presented (16–17 ms since the previous)` = ~60 fps;
  `[native][al] OpenAL Soft | OpenAL Soft` up; `input tap` on the on-screen A button advances
  past the cutscene (touch overlay → pad 0x1000 path → `isaac_input` works).
- Still open for M5: a run in-game (touch both sticks), save→continue across app restart,
  audio actually audible, 30-min soak/thermals, real BT gamepad, pause/resume, 16 KB device
  entry (this device booted the 16 KB-aligned libs fine).

## M5 — playable fixes + PC save/mod import (in progress, 2026-12-20)

- **Touch stick bug**: `android_input.c` `pick(a,b)` returned the pad value (0) for
  any negative touch axis (`b > a || b < -a` is true for a<0, b=0) → stick down/left
  dead on both sticks. Fixed to compare |a| vs |b|. All axes now pass both signs.
- **Face-button layout**: on-screen diamond was A right / B bottom (Xbox glyph hints
  and in-run shoot-by-position disagree). Now Xbox standard: A bottom, B right,
  X left, Y top — bits unchanged (A=0x1000, B=0x2000, X=0x4000, Y=0x8000).
- **Mods on**: `android_jni.c` now sets `ISAAC_NATIVE_MODS=1` +
  `ISAAC_NATIVE_MODS_DIR=<root>/mods` (was 0). Log at boot: `[native] mods: 31
  enabled (4 off), 5328 file entries, 77.5 MB`; Lua mods load; MODS menu visible.
- **PC saves via `scripts/sync-pc.sh`** (upstream `host/import_pc_saves.py`):
  Steam `userdata/<steam-userdata-id>/250900/remote/rep+persistentgamedata{1,2}.dat` +
  `rep+gamestate1.dat` → native names; options.ini (native defaults + PC prefs);
  mod data (13 mods); `<game>/mods` (91 MB) → phone `files/game/mods` and
  `.../saves`. Test:
  boot log `22 saved file(s) restored`; FILE 1 shows the house/progress drawing from
  the PC profile. Note: `CONTINUE` was greyed out (imported gamestate1 not resumable).
  Caveat: the PC's newest saves are inside REPENTOGON (09R format, `rgon_steam_*`);
  we import the vanilla 10R `rep+*` files that match our 1.9.7.20 build.
- **Version**: recomp is on 1.9.7.20.J514 — the current PC release (Nov 25 2026,
  latest per wiki; no newer patch). REPENTOGON on PC is the older 1.9.7.12 baseline.
- **Steam Cloud sync on Android (Goal 1)**: upstream Switch engine compiled for
  Android (`native_steamcm/steamproto/steamsync/steamauth/qr/sha1/zip`, `-lz`),
  TLS through Java `SSLSocket` (`android_steam_jni.c` + `SteamTls.java`),
  `INTERNET` permission, pull before `isaac_native_main` and push after return in
  `android_jni.c` (`ISAAC_STEAM_SYNC=0` disables; log prefix `[steam-sync]`).
  Token pushed via `scripts/push-steam-token.sh` from `steam_cloud_cm.py login`
  / `token-file`. Offline boot verified (missing token skips cleanly); real-token
  sync run pending after the login QR is approved. On-screen conflict prompt and
  QR-on-phone not wired yet.
- **"Last update" policy (Goal 2)**: current 1.9.7.20.J514 (build 26934614) is the
  latest PC release; runbook in README; `scripts/check-latest.sh` still to write.
- Upstream Android additions tracked as `patches/0001-native-steamcm-android-tls.patch`.
- **Run-start gap + credit overlay**: 1.9.7.20 getter `0x0042e3e0` was missing
  from the lift; indirect call from `0x008a60ba` trapped on run start (exit 1).
  Fixed by `android/android_isaac_gaps.c` + `isaac_android_gap_call` host_trap
  hook (inserted by `build_android.py`). A run now starts and runs at ~60 fps.
  Main-menu and title-screen credit `RECOMP BY CAOS-OBLIQUO` drawn with the
  game's Team Meat font (MenuManager screens 1 and 3).
- **Still to check**: real run with sticks, save→continue across restart, audio
  audible, BT gamepad, START button in menus, 30-min soak.

## Repository cleanup + release — v0.1.0 (2026-12-20)

- Removed the stale Phase 1 feasibility workspace from `main`: `F1.*`, `GOALS.md`,
  `NEXT-SESSION.md`, `phase0-stopgap.md`, `remill-build-recipe.md`, probe/Wine/Ghidra
  scripts and logs, `ghidra_scripts/`, `lifted/`, `remill-harness/`, `skeleton/`.
  Everything removed stays reachable in git history and PRs #1–#3.
- Kept active set: `android/`, `scripts/`, `patches/`, `docker/Dockerfile.darkos`,
  `.github/`, README/PLAN/CHANGELOG/NEXT-CHAT, LICENSE, `.gitignore`, `.dockerignore`.
- CI updated for the current project (sanity + Python/shell syntax + required files +
  INTERNET permission + no tracked `.swarm/`); issue/PR templates refreshed.
- Repository is now public at `caos-obliquo/tboi-recomp` (the earlier clean-room
  repository is preserved as `caos-obliquo/tboi-recomp-cleanroom`). Tracking
  issues cover the real-token Steam sync test (#10), `check-latest.sh` (#9),
  achievements (#8) and the browsing-style touch HUD (#17). Release v0.1.0
  published with the debug APK asset (`tboi-recomp-debug.apk`, sha256
  `e795047ad283336a2e8b7b3af2f4449ded6ed3bf78f536a4bc9ce0d3dd50ceb8`).
- App/repo icon added: exact Tainted Lost sad sprite and brown-room background
  from the user's screenshot plus the cleaned emo-SpongeBob hair silhouette
  (`scripts/make_icon.py` from `scripts/icon_assets/` → 512px
  `docs/media/icon.png`, embedded-PNG SVG, Android mipmaps 48–192px) wired via
  manifest and aapt2 resource compile. Hair resized 45→36 grid cells wide
  (13→8 cells above the sprite top) so the face stays dominant. README
  rewritten with icon, badges, star-history chart and title/run screenshots.

## M4–M6 — Android platform layer (what replaces KMSDRM/ALSA/glibc)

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
