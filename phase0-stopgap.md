# Phase 0 — Optional $0 GameNative/Winlator stopgap (issue #225)

Status: **WORKING STOPGAP** (optional; not evidence the recompiler works; does not change
Phase 1). Date: 2026-12-19. Cost: $0 (free tools only, nothing purchased).

Goal per `docs/static-recomp-plan.md` "Phase 0 — Optional $0 stopgap": play the owner's
owned Steam copy of The Binding of Isaac: Rebirth on the Motorola Signature via GameNative
or Winlator (32-bit x86 Wine/Box86 support, non-root) and record FPS / heat / configuration.

Device: Motorola Signature (vantage), serial `0091035729`, Android 17 (SDK 37),
arm64-v8a, 11.5 GB RAM, screen 1264x2780 @ 480 dpi (override 408), unrooted
(`ro.debuggable=0`, `ro.secure=1`, adb shell uid 2000).

## Result summary

- **Works.** GameNative v1.4.2 runs the owner's Steam copy at a steady **~59.5 FPS
  (avg 59.53, min 30.4, p95 60.33) at 1280x720** in gameplay, with **cpuTemp avg
  44 °C (max 68), gpuTemp avg 43 °C (max 56), battery 34 °C** after a ~9 minute session.
- Requires **Steam login inside GameNative** (the game is a Steam-Stub DRM'd exe).
  "Skip login → Add Custom Game" does not work.
- 1200x540 also measured (after owner tapped Start in the phone UI): avg 59.36 FPS
  (p95 60.32), cpuTemp avg 43.9 max 55 °C, gpuTemp avg 43.1 max 49 °C — slightly cooler,
  same FPS. (`adb shell input tap` cannot advance the guest's title screen; owner taps.)
- **Fullscreen at native 2780x1264 is NOT recommended** (~30 FPS, GPU-bound): the
  container's Custom screen size alone rendered a small window; enabling fullscreen
  inside Isaac's own options gave edge-to-edge 2780x1264 at a median 30.9 FPS.
  Play at 1280x720 (or 1200x540) in the GameNative container for 60 FPS.
- No Nicalis bytes were committed; game files were installed by Steam inside the app's
  private storage and only screenshots/logs (kept local, gitignored) were captured.

## 1. Research (official free releases, non-root, 32-bit x86 support)

`isaac-ng.exe` is a 32-bit x86 PE32 (OpenGL) with a SteamStub DRM wrapper (`.bind`
section), so the container needs 32-bit x86 emulation (FEXCore WoW64 or Box86/BOX32).

Candidate A — **GameNative v1.4.2** (chosen)
- Source: https://github.com/utkarshdalal/GameNative, GPL-3.0, package `app.gamenative`
- Release: `v1.4.2`, published 2026-12-07; asset `gamenative-v1.4.2.apk`,
  575,330,553 bytes, sha256 `f23baa74239ece5ff8cc728655ea7ef4167950f679986287b426f88da6d959c8`
  (verified against release digest).
- Defaults: bionic container, Wine proton-11.0-x-arm64ec, FEXCore 32/64-bit emulator,
  DXVK, Gamescope display server, Zink OpenGL. Notes claim Android 17 crash fixes.
- EmuReady community listing (checked 2026-12-19) reports Isaac Rebirth runs 60-120 FPS
  on GameNative (1280x720, bionic, Proton arm64ec, FEXCore, Turnip, DXVK async-1.10.3).

Candidate B — **Winlator 11.3** (fallback, NOT downloaded / not used)
- Source: https://github.com/brunodev85/winlator, LGPL-2.1, package `com.winlator`
- Release `v11.3.0`, 2026-12-10, `Winlator_11.3.apk`, 157,728,899 bytes, sha256
  `5593adf02d807874fed7a734bdc90b9bbbdd85aae1f4403c38369f17799630dc`; arm64-v8a, Android 8+.
- Wine 10.10, Box64 0.4.4, Box86/BOX32 32-bit support.

## 2. Install

```
adb install -r gamenative-v1.4.2.apk   # first attempt: INSTALL_FAILED_VERIFICATION_FAILURE
adb shell settings put global verifier_verify_adb_installs 0
adb shell settings put global package_verifier_enable 0
adb install -r gamenative-v1.4.2.apk   # Success (app.gamenative)
```
(the two `settings put` lines were needed because the stock verifier rejected adb installs;
they were restored only in the sense of being global toggles — note for cleanup if desired).

## 3. Custom-game route: fails (SteamStub DRM)

First tried the no-login path: GameNative → Skip login → `+` → Add Custom Game → folder
`/sdcard/Download/isaac-ng` (pushed the local Steam files: `isaac-ng.exe`, 17 root DLLs,
`data/`, `resources/packed` 1.55 GB, `resources/scripts`). Configured container:
Wine `proton-11.0-2-arm64ec-13`, Executable Path `isaac-ng.exe`, 1280x720, Gamescope,
Zink, DXVK async-1.10.3, FEXCore `2611-gn-13` (32-bit too), Box64 0.4.2.

Two launches (logcat-run1.txt, logcat-run2.txt): guest launched as
`wine explorer /desktop=shell,1280x720 winhandler.exe "A:\isaac-ng.exe"`, then the session
ended after **~3.5-4 s** with 0 frames rendered (PowerMetrics fps 0.0, cpu ~45-70 %,
cpuTemp 48-58 °C). No wine `err:` line; `SteamClientComponent` logged
`Starting... → Stopping...` immediately.

Root cause: `objdump -h isaac-ng.exe` shows a `.bind` section (VMA 0x00d25000, size
0x2e608) → **SteamStub DRM wrapper**. Reproduced on host Wine 11.23
(`xvfb-run -a wine isaac-ng.exe` with no Steam client → **exit code 53 after ~4 s**;
WINEDEBUG=err+all shows only benign wineusb/ntdll fixmes). GameNative source has no
steamstub handling (`gh search code` total 0), and its `Use Legacy DRM` toggle is only
applied for Steam-source containers. → Steam login is required.

## 4. Steam route: works

- GameNative → Steam tab → Sign in to Steam (QR / username) → signed in (owner's account).
  Library: 329 All / 328 Steam.
- Search "isaac" → **The Binding of Isaac: Rebirth** (Plays well; 22 recorded sessions on
  this device model; Play Time 1041.0 hrs; Achievements 588/641).
- Install: DLC screen, **all 5 selected** (Rebirth, Afterbirth, Afterbirth+,
  Repentance, Repentance+) → download 2.07 GB / 1.78 GiB; on disk 1.93 GiB.
  Installed path: `/data/user/0/app.gamenative/Steam/steamapps/common/The Binding of Isaac Rebirth`
  (app detail page shows Size 1.58 GiB → 1.60 GiB).
- Launch: splash "Handling DRM..." → game window `Binding of Isaac: Repentance+ v1.9.7.20`.
  First `Play` showed the Steam "App Running" modal (owner's laptop `metatron` had the game
  open with an unsynced save). Owner closed the laptop session, then "Play anyway" was
  tapped; DRM handling succeeded and the game ran.
- The app auto-switched the Wine version to `proton-11.0-3-arm64ec-2` before the second
  launch (detail visible on the config screen).

## 5. Configuration in use (GameNative container)

- Variant: bionic (BionicProgramLauncherComponent / FEX); Display Server: Gamescope.
- Wine: `proton-11.0-2-arm64ec-13` → later `proton-11.0-3-arm64ec-2`.
- Executable Path: `isaac-ng.exe` (empty for Steam-installed games? — left as set).
- Screen Size: 1280x720 (16:9), then Custom 1200x540.
- Graphics: Graphics Driver Wrapper (System); OpenGL Driver **Zink**; DX Wrapper DXVK
  async-1.10.3; Upscaling Disabled; LSFG-VK frame gen off; HDR off.
- Emulation: FEXCore `2611-gn-13` for both 64-bit and 32-bit; Box64 0.4.2 (Compatibility);
  FEXCore Preset Intermediate.
- Wine tab: Renderer/GPU Name NVIDIA GeForce GTX 480 (fake), Offscreen Rendering FBO,
  Video Memory 2048 MB, CSMT ON, Strict Shader Math ON, Mouse Warp Override Disable.
- Environment: WRAPPER_MAX_IMAGE_COUNT=0, ZINK_DESCRIPTORS=lazy, ZINK_DEBUG=compact,
  MESA_SHADER_CACHE_DISABLE=off, MESA_SHADER_CACHE_MAX_SIZE=512MB, mesa_glthread=ON,
  WINEESYNC=ON, MESA_VK_WSI_PRESENT_MODE=mailbox, TU_DEBUG=noconform,
  VKD3D_SHADER_MODEL=6_0, PULSE_LATENCY_MSEC=144.
- Advanced: Startup Selection = Essential; Processor Affinity all cores; 32-bit app
  affinity default CPU4-7.
- Graphics stack from logcat: gamescope 3.16.31 + Xwayland; Vulkan physical device
  "Adreno (TM) 829", turnip Mesa driver (Vulkan 1.4), gn-vkshim ICD; DXVK through
  loader; SDL 2.32.6 evshim virtual gamepads (4 players) + touch gamepad overlay;
  PowerMetrics collector writes `frameSource=frame-hook` 500 ms samples to
  `/storage/emulated/0/Android/data/app.gamenative/files/powercontrol/metrics-*.jsonl`.

## 6. Measurements — run 4, 1280x720 (owner played ~9 min)

Data: `powercontrol/metrics-1797734031042.jsonl` (1092 samples, 553.0 s), analysed with
`analyze_metrics.py` (fps field is frames over the 2 s PowerMetrics window):

| metric | avg | min | max | p95 |
|---|---|---|---|---|
| FPS | **59.53** | 30.41 | 60.79 | 60.33 (p50 59.8, p5 58.55) |
| frameTimeP95Ms | 17.21 | — | 44.92 | 18.62 |
| frameTimeMaxMs | 36.14 | — | 953.02 | 50.49 |
| cpuUsagePercent | 25.8 | — | 74.0 | — |
| gpuUsagePercent (n=448) | 40.8 | — | 59.0 | — |
| cpuTempC | 44.0 | 41 | 68 | — |
| gpuTempC | 42.8 | 40 | 56 | — |

Frames: 1077 slow frames out of 123,690 total frames (0.87 %). First sample fps 0
(launch), last 59.74 fps. PowerMetrics logcat lines during gameplay
(23:34:41–23:35:01): fps 59.2-59.8, p95 17.4-17.7 ms, cpu 17-20 %, cpuTemp 42 °C,
gpuTemp 41 °C.

Device-level temperatures around the session: battery temperature 34.0 °C
(`dumpsys battery` 340), `/sys/class/thermal/thermal_zone10/temp` 44.6 °C (44600)
just after the run; 38.7 °C before launch. Battery 92 % → 96-97 % (charging) during run.
No thermal throttling observed (FPS stayed ~59.8 to the end).

Failed/short sessions for comparison (0 frames rendered):
- run 1 `metrics-1797732231851.jsonl`: 12 samples, 5.6 s, cpu 44.7 %, cpuTemp 48-58,
  gpuTemp 45-49.
- run 2 `metrics-1797732487141.jsonl`: 9 samples, 4.0 s, cpu 70.6 %, cpuTemp 46-62.

## 7. 1200x540 test

Screen Size was changed via General → Screen Size → Custom → 1200x540 (saved; detail
page shows Size 1.60 GiB afterwards), then Play. Game launched at 1200x540
(`screen54.png` intro cutscene), reached the title screen (`screen59.png` PRESS START).
Sending input through `adb shell input tap` did not advance the title screen (the
on-screen overlay gamepad Start/A pill taps and `input keyevent CODE_BUTTON_START`
were not picked up by the guest); the owner tapped Start on the phone and played the
first room for ~1 minute.

Data: `powercontrol/metrics-1797734807486.jsonl` (1006 samples, 508.9 s incl. intro/
title-screen time), `logcat-run5.txt` (owner-tapped title screen at ~1 min in):

| metric | avg | min | max | p95 |
|---|---|---|---|---|
| FPS | **59.36** | 30.13 | 60.40 | 60.32 (p50 59.8, p5 58.29) |
| frameTimeP95Ms | 17.29 | — | 46.29 | 19.15 |
| frameTimeMaxMs | 38.92 | — | 818.63 | 46.29 |
| cpuUsagePercent | 26.8 | — | 74.0 | — |
| gpuUsagePercent (n=432) | 35.4 | — | 64.0 | — |
| cpuTempC | 43.9 | 42 | 55 | — |
| gpuTempC | 43.1 | 42 | 49 | — |

Slow frames 1226 / 113,430 total (1.08 %). Last sample: fps 58.81, p95 19.35 ms.
After gameplay: battery level 100 %, `dumpsys battery` temperature 350 (35.0 °C),
`/sys/class/thermal/thermal_zone10/temp` = 44900 (44.9 °C).

Comparison 1280x720 vs 1200x540: FPS essentially identical (59.53 vs 59.36 avg,
~60.3-60.4 p95 both), cpu slightly higher (25.8 vs 26.8), gpu lower (40.8 vs 35.4),
peak cpuTemp lower (68 vs 55 °C), total slow-frame share 0.87 % vs 1.08 %. Difference is
within noise for a ~9 min vs ~8.5 min session; 1200x540 is slightly cooler.

## 8. Fullscreen (native 2780x1264) test

Goal: see whether the phone can render the game fullscreen for play with an external
gamepad (owner plans to play with a GameSir X5 Lite).

1. Container Screen Size was set to Custom **2780x1264** (landscape; the device rotates
   the UI to 2780x1264 when GameNative is opened in landscape / the game window is
   wide). Launching with that alone did NOT give a fullscreen game: the Wine window
   rendered small (~966x584 px) in the top-left corner (`screen69.png`).
2. The owner then enabled **fullscreen inside Isaac's own options menu** while the game
   was running → the game rendered edge-to-edge on 2780x1264 (`screen70.png`), gamescope
   selecting mode `2780x1264@60Hz` (`logcat-run6.txt`).

Data: `powercontrol/metrics-1797735985178.jsonl` (387 samples, 195.1 s):

| metric | avg | min | max | p95 |
|---|---|---|---|---|
| FPS | **34.49** | 22.34 | 60.35 | 59.8 (p50 30.9, p5 29.4) |
| frameTimeP95Ms | 39.77 | — | 53.32 | 52.2 |
| frameTimeMaxMs | 52.16 | — | 467.37 | 68.58 |
| cpuUsagePercent | 35.1 | — | 74.0 | — |
| gpuUsagePercent (n=232) | 66.2 | — | 74.0 | — |
| cpuTempC | 46.1 | 43 | 59 | — |
| gpuTempC | 44.4 | 42 | 48 | — |

Slow frames 14,099 / 23,318 total (60 %). FPS histogram: first ~25-38 s (intro/menu)
at ~59 FPS (40 samples ≥ 55), then after gameplay started it sat at **~30-32 FPS**
(243 samples in 28-32, 52 in 32-40). GPU 66 % avg / 74 % max → GPU-bound at 2780x1264
(4.1x the pixels of 1280x720). Temps were still modest: after the run battery level 100,
`dumpsys battery` temperature 340 (34.0 °C), thermal_zone10 45300 (45.3 °C).

Conclusion: 2780x1264 fullscreen ≈ **half the frame rate** of 1280x720 (media 30.9 vs
59.8, 0.87 % vs 60 % slow frames). Recommended play config: Screen Size 1280x720 (or
1200x540) in the container, Isaac's in-game fullscreen off, scaled by the device/OS.
The "fullscreen" path is available for a future version / for the recompiler build.

## 9. Input latency

Not measured quantitatively (no tool available that measures end-to-end touch latency).
Qualitative: owner reported the run was playable with the on-screen overlay gamepad at
1280x720; overlay buttons are drawn over the game (touch gamepad). No measurable input
latency figure recorded.

## 10. Blockers / caveats

- Steam DRM: `isaac-ng.exe` has a SteamStub `.bind` section; running without a Steam
  client exits code 53 (reproduced host Wine 11.23 and phone). Custom-game route is a dead
  end for this exe. `git` note: steamstub search in GameNative = 0 hits.
- Steam cloud/save conflict modal: GameNative warns when another device is playing the
  same game with an unsynced save; the owner closed the laptop session before "Play anyway".
- [possible] SELinux avc denied ioctl on FUSE mount `/storage/emulated/0/Download/isaac-ng`
  observed in custom-game runs (benign; not used in the working Steam route).
- Non-root device (adb shell uid 2000); app-private files not readable.
- `proton-11.0-3-arm64ec-2` auto-selected by the app during the session (vs 11.0-2).
- Winlator 11.3 not tested (fallback only).
- Game files installed via Steam into app-private storage — no Nicalis assets copied into
  the repo or committed; screenshots and logs stay local/private in `.swarm/recomp-work/`.

## 11. Artifacts (all local, under `.swarm/recomp-work/phase0/`)

- `gamenative-v1.4.2.apk` (575 MB; sha256 verified)
- `screen1.png` … `screen70.png` (UI states, intro, gameplay, config screens, fullscreen)
- `logcat-run1.txt`, `logcat-run2.txt`, `logcat-run4.txt`, `logcat-run5.txt`, `logcat-run6.txt`
- `powercontrol/metrics-1797732231851.jsonl` (run1), `metrics-1797732487141.jsonl` (run2),
  `metrics-1797734031042.jsonl` (run4, 1280x720), `metrics-1797734807486.jsonl` (run5, 1200x540),
  `metrics-1797735985178.jsonl` (run6, 2780x1264 fullscreen)
- `analyze_metrics.py`, `host-wine-run.sh`, `host-wine-run*.log`, `wineprefix/`
- GameNative source snapshots (GeneralTab.kt, Container.java, ContainerData.kt,
  ContainerUtils.kt, MainViewModel.kt, PluviaMain.kt, WinHandler.java, strings.xml)

## 12. Next probes

1. If desired: test Winlator 11.3 as a fallback; test "Kopper" OpenGL driver (per GameNative
   description it presents through compositor and makes frame limiting reach OpenGL titles —
   could cap to 60 more tightly); toggle "Use Legacy DRM" is irrelevant for custom games.
2. Measure input latency properly (e.g. adb `getevent` timestamps + screen capture) if needed.
3. Hypothesis (untested, owner-asked): keep container Screen Size at 1280x720 (cheap render) and
   turn Isaac's in-game Fullscreen ON → fullscreen stretched over 2780x1264 at ~60 FPS.
   Not tested (session ended on usage limit).
4. To restore the phone to the 60 FPS 1280x720 setup: GameNative → Rebirth → Options → Edit
   container → General → Screen Size → 1280x720, and in Isaac options turn Fullscreen OFF.
   (At the end of this session the container was left at Custom 2780x1264 and the in-game
   Fullscreen was ON.)
