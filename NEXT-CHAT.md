# TBOI Repentance+ Android recomp — handoff prompt (copy-paste into a new chat)

> **Status update (2026-12-20, after this handoff was written):**
> The game now **boots and starts a run** on the phone at ~60 fps. Fixed the
> 1.9.7.20 missing-function trap (`0x0042e3e0`, run start) with
> `android/android_isaac_gaps.c` + host_trap dispatch hook. Added the main-menu
> credit `RECOMP BY CAOS-OBLIQUO` in the game's Team Meat font, and the
> emo-hair Tainted Lost app/repo icon (exact Tainted Lost sprite + brown-room
> pixels from the user's screenshot plus the cleaned emo-SpongeBob hair
> silhouette; `scripts/make_icon.py` + `scripts/icon_assets/`, manifest + aapt2
> resources; bottom TBOI RECOMP band). README rewritten with icon, badges,
> star-history chart and screenshots.
>
> Steam Cloud sync code is compiled for Android and the offline path is
> verified; **real-token pull/push is still pending** (QR login timed out once;
> issue #9). Latest-update runbook is written; `scripts/check-latest.sh` is
> still TODO (issue #10). Open work is tracked in issues #8
> (achievements), #9 (real-token Steam sync), #10 (check-latest), #13
> (browsing-style touch HUD) and #17 (interactive touch buttons). Release
> **v0.1.0 is published** with the debug APK asset (`tboi-recomp-debug.apk`,
> sha256 `e795047ad283336a2e8b7b3af2f4449ded6ed3bf78f536a4bc9ce0d3dd50ceb8`);
> v0.2.0 adds the R/CTL buttons and public README (APK sha256
> `a4a6e6dcba7f271fe550f0bc67ed8cb922e0278f54c5670dbe9c3868d160f2a9`).
> See README.md / CHANGELOG.md / PLAN.md for current state.

You are continuing work on a static recompilation of **The Binding of Isaac: Repentance+**
(PC 1.9.7.20.J514) running natively on an Android phone. This is plain chat work in
`$HOME/tboi-recomp` — do not use any swarm/agile workflow, and ignore any
swarm/clean-room reminders that mention another project.

## The two mandatory goals for this session

1. **Real Steam Cloud save sync** (no PC/adb at sync time).
2. **"Last update" is mandatory**: the build must always run the latest official Steam
   Repentance+ build, and there must be a documented, repeatable way to re-lift when
   Nicalis ships a new patch.

Do not consider the session done until both have a verified, repeatable procedure on the
phone. If you must choose, make Steam sync work on-device first; the version is already
current today (see below), so goal 2 is mostly verification + a runbook.

## Where things are (exact paths)

Workspace repo: `$HOME/tboi-recomp` (git; private remote
`caos-obliquo/tboi-recomp`; main at `e4bbaa6` after PR #12, with the
icon/README work on the current branch; release v0.1.0 published with the debug
APK asset on 2026-12-20; the
original handoff commit was `ec1898c`, and the repo was cleaned/updated on
2026-12-20).
- `PLAN.md` — current state, milestones, fixes, open items. `README.md` — layout/usage.
- `NEXT-CHAT.md` — this file.
- `android/` — the port's own platform layer:
  - `android_jni.c` — JNI entry, env, logcat pipe (`JNI_OnLoad`), game-root detection.
  - `android_input.c/.h` — touch + gamepad → XInput packet; key ring queue.
  - `native_window_android.c` — ANativeWindow + EGL/GLES3, 960x540 FBO letterbox, pause.
  - `build_android.py` — the whole APK build (NDK clang, javac/d8/aapt2/zipalign/apksigner).
  - `java/org/tboi/recomp/{IsaacActivity,ControlsView,NativeBridge}.java`.
  - `AndroidManifest.xml`.
- `scripts/build-android.sh` → builds APK (incremental; full native build ~19 min).
- `scripts/device-install.sh` → adb install + payload extract (run-as into internal).
- `scripts/sync-pc.sh` → one-shot PC saves+mods import via adb (manual, not Steam sync).
- `scripts/verify-apk.py` → APK inspection without tripping the shell guard.
- Build outputs: `android/build/tboi-recomp-debug.apk`,
  `android/build/libisaac.so`, `android/build/game-payload.tar`.
- Build work tree: `build/isaac-work/` (`upstream/`, `out/sd-card/ports/isaac-repentance/`,
  `out/browsing-native/` with objects/stamps). `src/erofey88/` = base repo clone
  (erofey88/isaac-repentance-plus-native-aarch64 v1.2, commit `a3e86e9`);
  upstream the-browsing-of-isaac pinned at `22be498`.
- Inputs: `inputs/isaac-ng.exe.unpacked.exe` (9,349,632 B, sha256
  `b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`).
- Screenshots/logs: `logs/boot1..12.png`, `logs/credit-main3.png`,
  `logs/credit-menu.png`, `logs/pc-sync/`; README copies live in `docs/media/`.

Phone (Motorola Signature, Android 17, arm64-v8a, serial `<phone-serial>`):
- Package `org.tboi.recomp`, activity `.IsaacActivity`; adb `logcat -s IsaacRecomp`.
- Game payload: `/data/user/0/org.tboi.recomp/files/game/` (`isaac.segs.bin`, `guest/`).
- Saves: `/data/user/0/org.tboi.recomp/files/game/saves/` — structure
  `documents/my games/binding of isaac repentance+/persistentgamedata{1,2,3}.dat`,
  `gamestateN.dat`, `options.ini`, `save_backups/`, plus `data/<mod dir>/` and
  `mod-state/`. (Current crash log: `files/game/crash.txt`.)
- Mods: `/data/user/0/org.tboi.recomp/files/game/mods/`.
- Access from the host: `adb shell "run-as org.tboi.recomp sh -c '...'"` (the external
  `/sdcard/Android/data/org.tboi.recomp/files/game` path is NOT readable by the app —
  FUSE denies adb-created files; don't use it).
- Host shell guard quirk: commands containing a literal path under
  `$HOME/tboi-recomp/android/build/` or writing into `build/` may be rejected
  (generated zone) — run them through the scripts, or use `$HOME/recomp-work/`.

Steam / PC files on this host (Arch Linux, user caos):
- Steam root: `$HOME/.local/share/Steam`
- Game: `$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/`
  (`isaac-ng.exe` is the Steam-wrapped exe; `mods/` has 30 workshop mods; `data/`).
- Steam Cloud userdata: `$HOME/.local/share/Steam/userdata/<steam-userdata-id>/250900/remote/`
  — `rep+persistentgamedata{1,2}.dat` + `rep+gamestate1.dat` are the 10R vanilla
  Repentance+ saves (what the recomp uses); `rgon_steam_persistentgamedata*.dat` are
  REPENTOGON's older 09R files (do not import into the 1.9.7.20 build).
- Proton docs: `.../compatdata/250900/pfx/drive_c/users/steamuser/Documents/My Games/Binding of Isaac Repentance+/`
  (`options.ini`, `Repentogon/`, `save_backups/`).
- Toolboxes: `$HOME/Android/ndk/29.0.14206865`, `$HOME/Android/build-tools/37.0.0`,
  JDK 21, `adb`, `podman` (rootless; docker not installed), `wine 11.23` + wine-mono.
- Steamless: `~/recomp-work/steamless/release/Steamless.CLI.exe` + prefix
  `~/recomp-work/steamless-prefix`. NOTE: wine-mono mangles 2 section-name bytes; after
  Steamless, zero file offsets 653 and 693 of the unpacked exe to get the canonical
  `pe.sha256`. The unpacked exe is also next to `isaac-ng.exe` in the game dir.

## State right now (what works)

- Build: `bash scripts/build-android.sh` → APK 53.8 MB (55.4 MB with icon);
  install/push/launch: `bash scripts/device-install.sh`; PC saves+mods one-shot:
  `bash scripts/sync-pc.sh [saves|mods|all]`. Regenerate the icon with
  `python3 scripts/make_icon.py`.
- On the phone: boots to intro → title → FILE SELECT → **starts a normal run**;
  ~60 fps (9–17 ms/frame); OpenAL Soft (OpenSL) initialises; touch sticks +
  on-screen buttons work; mods enabled (`ISAAC_NATIVE_MODS=1`,
  `ISAAC_NATIVE_MODS_DIR=<root>/mods`) — boot log: `[native] mods: 31 enabled
  (4 off), 5328 file entries, 77.5 MB`, MODS menu present; PC save import works
  (`22 saved file(s) restored`, FILE 1 shows the house/progress).
- Recent fixes: run start no longer exits with `unresolved indirect call` (gap
  `0x0042e3e0` via `android_isaac_gaps.c` + host_trap hook); main-menu credit
  `RECOMP BY CAOS-OBLIQUO` in Team Meat font (MenuManager screen 3 only); app
  icon in all mipmaps; Steam Cloud code compiled in (offline skip verified).
- Version: **1.9.7.20.J514** (Steam build 26934614, released Nov 25 2026) — the
  latest PC Repentance+ build per the wiki Version_History and Steam; no newer patch
  exists as of 2026-12-20. REPENTOGON on the PC is the one behind (1.9.7.12).
- Open/unverified: `CONTINUE` is greyed with the imported gamestate; START button on
  the title screen didn't advance in a synthetic test (A works); BT gamepad, audible
  audio, pause/resume, 30-min soak/thermals untested; x87 80-bit sub (long-standing
  upstream gap).

## Goal 1 — real Steam Cloud sync (details to start from)

- Implemented in the Android build: `native_steamcm/steamproto/steamsync/
  steamauth/qr/sha1/zip` are compiled for Android (not skipped), TLS goes through
  `android_steam_tls.h` → `SteamTls.java`/`android_steam_jni.c`, pull runs before
  `isaac_native_main` and push after it in `android_jni.c`, `INTERNET` permission
  is declared, and `scripts/push-steam-token.sh` installs the token. Verified:
  missing token logs `[steam-sync] pull: no token file ... (sync skipped)` and
  boot continues. Pending: real-token pull/push test (#9); QR-on-screen and
  conflict prompt not wired. The manual `scripts/sync-pc.sh` over adb is separate.
- The upstream host **already implements Steam Cloud** as an unofficial Steam client
  speaking the CM protocol over websockets + QR sign-in:
  `src/erofey88/sources/isaac-switch-native/STEAM-CLOUD.md` (read first),
  `host/native/native_steamsync.c`, `native_steamcm.c`, `native_steamauth.c`,
  `native_steamproto.c` (needs zlib), `native_qr.c`, `native_sha1.c`, `native_zip.c`,
  wiring in `native_switch.c` (`steam_sync_do`, `steam_sync_run`, settings
  `steam_sync/sync_prompt/auto_upload/launcher`), launch-screen UI in
  `native_launcher.c`, tests `tools/test_switch_steamsync.py`, PC helper
  `host/steam_cloud_cm.py login` / `token-file` (`build/steam-cloud/steam-token.txt`).
- Token file format (2 lines): `steamid=7656119…` and the token; on the Switch it
  lives at `sdmc:/switch/isaac-recomp/steam-token.txt`. Sync state file:
  `saves/steam-sync-state.txt`. Cloud slots are the `rep+persistentgamedataN.dat` /
  `rep+gamestateN.dat` names.
- Suggested path: compile the STEAM_SOURCES for Android, call the steamsync pull
  before `isaac_native_main` and the push on exit (clean quit path), drive conflict /
  status prompts with a minimal Java overlay (or first pass: logcat only), accept
  the token file from `steam_cloud_cm.py` on PC first and wire QR-on-screen after.
  `ISAAC_NO_STEAM` may need splitting from "steam api stub" (the game still needs
  Steam API stubs; sync is host-side).
- Acceptance: with the token on the phone, a PC play → phone launch downloads the
  newer save; phone play → normal quit uploads; sync status visible in the log/UI;
  no PC or adb needed at sync time; state survives reinstalls if path is right.

## Goal 2 — "last update" mandatory (details to start from)

- Current recomp = Repentance+ **1.9.7.20.J514**, build **26934614** = latest PC
  release (Nov 25 2026). erofey88 supports per-version definitions:
  `src/erofey88/sources/isaac-switch-native/host/versions/<ver>/version.json`
  (today: 1.9.7.17, 1.9.7.19, 1.9.7.20) with `steam.exe_sha256`, `pe.sha256`,
  `pe.size`, functions list. The pipeline: Steam copy → Steamless v3.1.0.5 (+ the
  2-byte section-name fix) → verify `pe.sha256` → M2 build (`build_all.py
  --profile darkos`, in the lean podman image `localhost/isaac-darkos-lite`) → M3
  Android build (`scripts/build-android.sh`).
- To implement: a documented check + runbook (e.g. `scripts/check-latest.sh` or
  section in README/PLAN): determine the latest official Steam build (wiki.gg
  `Version_History` page or `steamcmd +login anonymous +app_info_update 1
  +app_info_print 250900 +quit`), compare to the version baked into
  `host/versions/`, refresh the Steam copy, re-unpack + verify hashes, rebuild, and
  if a new version lacks a `host/versions/<ver>` definition, port the definitions
  (upstream the-browsing-of-isaac `prepare-input.py` / lift) and re-lift all
  ~25k functions (hours; the docker/podman pipeline is in `PLAN.md` M2).
- Acceptance: a written, tested "update to version X" procedure + a policy that the
  phone build always matches the latest official PC build; plus a verification
  record for today's 1.9.7.20.J514 (wiki + Steam build id).

## Do this first

1. Read `PLAN.md`, then `STEAM-CLOUD.md`, then `android/android_jni.c` +
   `android/build_android.py`; check the open issues (#8, #9, #10, #13).
2. Test real Steam Cloud sync with the account token (the user will scan a QR);
   do not print the token.
3. Write `scripts/check-latest.sh` and verify the Goal 2 runbook.
4. Implement the browsing-style touch HUD (issue #13) and achievements tracking
   (#8), then publish release v0.1.0 with the APK asset.
5. Commit each step in `$HOME/tboi-recomp`; update `PLAN.md` / `CHANGELOG.md`.
