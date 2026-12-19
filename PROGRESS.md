# PROGRESS — parked clean-room baseline: what works, what does not, and next probes

> **Pivot (2026-12-19):** the active direction is a **private/local, BO2-mac-style
> static recompilation** of the owner's own Steam `isaac-ng.exe` to Android
> arm64 — see [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md). This
> ledger is the **parked clean-room baseline/reference**; subsystem facts and
> measurements below are preserved for reuse, but it is not the active queue.
> The public repository remains clean-room only: no Nicalis-derived code, assets,
> lifted IR, or recompiled output enters it.

Running ledger for the map in [`MAP.md`](MAP.md). "Done" means a command in this
tree produces the stated result; "claimed" means only static analysis supports
it. Update this file in the same commit as the work it describes.

## Totals

| measure | value | source |
|---|---|---|
| native functions | 4,236 | kuna, `docs/rea-toolchain.md` |
| functions classified by subsystem | 0 / 4,236 | not measured yet |
| ANM2 documents parsed | 4,104 / 4,104 | `docs/anm2-format.md` |
| ANM2 root+layer frames | 345,497 | `docs/anm2-format.md` |
| Lua surface recovered | 1,464 members (1,003 methods + 461 properties, 64 classes + 3 namespaces) | `README.md` |
| Lua members implemented | 372 | `README.md` |
| closure bodies decompiled | 911 / 911 | `README.md` |
| test suite (phase B of #194 + #195 smoke) | 313 cases, 0 failed; 305 with `ISAEC_WITH_AUDIO=OFF` | `./build/tests/isaec_tests` |
| mode 0x02 in `repentance.a` | 1,533 decoded / 4,180 (378 stored-record, 1,155 chunked) | `docs/arch000-format.md` §9.5 |

## Parked clean-room plan (baseline/historical)

The active direction is the private/local static-recompilation plan in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md). The paragraph below
describes the parked clean-room milestone and is retained as historical/reference.

In the parked clean-room plan, M1 was one real room on Linux, not a floor or a
menu. The plan is [`docs/playable-slice-plan.md`](docs/playable-slice-plan.md)
(parked/superseded for the active direction); the tracking epic is
[#192](https://github.com/caos-obliquo/tboi-recomp/issues/192). M1 baseline:
#183 (collision/camera) landed on `main` via #199 and #193 (asset provider) was
merged on main fa5bfd0; #194 phase A (room composition) merged on main 3276278
and phase B (gameplay and SFX) merged on main 1234909; #195 (smoke harness)
merged on `main` a087d43 via PR #215, and #196 was the M0 guardrail.

## Per subsystem

The table preserves subsystem facts and measurements for reference. Its
"blocker" and "next probe" columns are parked clean-room backlog, not the active
static-recompilation queue.

| subsystem | original evidence | our state | blocker | next probe |
|---|---|---|---|---|
| ARCH000 container | header/index measured; mode 0x00/0x01/0x02 | reader + codecs implemented, opt-in real-archive test | mode 0x02 third arm: 2,647 entries assemble to exact size but no known plaintext | runtime dump at the stored arm (`0xaab040`) while the game opens an affected entry |
| ARCH000 mode 0x02 | chunk framing and reader path in `docs/arch000-format.md` §9–§10 | compressed chunks decode as standard zlib; stored chunks are documented but not decrypted | stream transcription produces no plaintext for entries 531/532 | confirm seed/stream at runtime, not by more formula guesses |
| ANM2 documents | 4,104 real documents | parser complete; multi-sheet binding by path hash; body+head sibling track | `big_isaac` sheet 0 is a mode 0x02 entry that fails to inflate | ARCH000 third arm (above) |
| ANM2 timing | one frame per update tick, `Info@Fps` ignored | static rule implemented | runtime tick rate never captured | user-supplied `Sprite:GetFrame()` Lua trace (#138) |
| Renderer | OpenGL; blend modes exist | landed on main in `bf2f525`: CPU framebuffer; SDL2 backend (BLEND/ADD/MOD); null backend; 3 blend modes; pixel tests | no OpenGL path; bilinear, palettes, shaders, GPU rounding unmodelled; game's blend selection not probed | probe draw calls for blend state; add shader/palette later |
| Frame loop | `main` 0x9466d0 calls init 0x9c0c70, runs a QPC-timed loop (`0xa40530`, `0xb116d0`, FPS gate), and per iteration calls `0x9c2e40` (Steam callbacks), `0x96b300` (large per-frame routine) and the message pump `0xa8a2b0`; exit via window state -> 0x9c2e70 | animation tick + presentation loop in the runner, plus exactly one fixed 1/60 s `engine::RoomGame` tick per frame (#194 phase B); integer tick counter, no wall clock inside the simulation | the game's per-frame `0x96b300` is not the model: there is one room state machine, not the entity arrays | disassemble 0x96b300 and classify its calls |
| Entity update | `0x419b90` iterates the entity arrays and calls each entity's vtable `+0x8`; guard string `EntityList: e_update is empty!` at `0xb3e8d8`; `0x41cfe0` logs entity teleports; 163 distinct functions xref `Entity`/`Player`/`Room` literals | one hard-coded enemy in `engine::RoomGame` (#194 phase B): 32 px box, 3 HP, chases at 120 px/s through `room_move`, death state at 0 HP — not the game's entity arrays, no spawn stacks read from `rooms.a` | the game's per-entity vtable dispatch is not modelled and caller attribution is blocked because kuna ranges overshoot (call sites resolve inside a claimed 137 KB `0x81e1c8`) | recover real boundaries with `tools/disasm.py` around the 0x419b90 call sites |
| Lua runtime | patched Lua 5.3.3 | binding model, generated surface, 372 members; `ISAEC_WITH_LUA` build | no running game calls the bindings | drive one Lua callback from a harness |
| Input | original path unmapped | engine XInput-shaped state + SDL2 gamepad backend, now wired to the M1 room (#194 phase B): arrows/WASD or stick 0 move, Space/Z or pad A fires, R or pad Start restarts after death, Esc quits | the original engine path is unknown and no pad has been exercised against a live game | trace original input poll in REA |
| Audio | OpenAL | injected `Audio` interface with null and SDL2 backends, 16-voice refuse-new mixer, generated-tone tests (#165); the `walk` route now opens `SdlAudio` at the decoded clip's own rate (44100 Hz on the reference install) and plays the parsed `tear block.wav` on an enemy hit and on a pickup — one clip for both events; a refused device is a logged no-op and `ISAEC_WITH_AUDIO=OFF` runs silent (#194 phase B) | original OpenAL calls not hooked; one SFX only, no music, no resampler, no channel policy | hook the original OpenAL sfx path or the Lua sfx calls |
| Menus / save / rooms | menus/save unmapped; rooms parsed | rooms parsed and drawn from `rooms.a`; menus and save absent | menu/save entry points unmapped | map menu and save entry points in REA (M2) |
| Asset provider (M1) | archives are `<install>/resources/packed/<name>`; resources resolve by full-path hash; reference install is the current Repentance+ Steam build (buildid 26934614) | `isaec::engine::AssetProvider` loads rooms.a, afterbirthp.a, graphics.a and sfx.a from an install root, caches archives after first open and returns typed errors; `data::decode_wav` decodes 16-bit PCM mono/stereo | no mod overlay layer, no install-root discovery (the caller passes it), no archive writing | merged on `main` a087d43 via PR #215: `isaec_window smoke <install-root> <evidence-dir>` over the composed room (#195) |
| Playable slice (M1) | one room, player, collision, camera, tears, one enemy, one pickup, health, death/restart, one SFX | collision/camera landed via #199 and #193 merged on main fa5bfd0; #194 phase A landed on main 3276278 (floor tiled from the backdrop atlas, player body+head composed from the shipped ANM2 at scale 1.0, negative-scale mirroring fixed in both renderers); phase B merged on main 1234909: `engine::RoomGame` is a deterministic integer-tick state machine (tears on a 15-tick cooldown at 300 px/s, radius 6 px, 90-tick life; one 32 px enemy at 3 HP chasing 120 px/s; one pickup at 20 px; 6 half-hearts with 30-tick invulnerability; `GamePhase{playing,dead}` and `reset()` in process), the runner draws it as white-box quads in the documented order, and the parsed `tear block.wav` plays at 44100 Hz on a hit and on a pickup. Enemy and pickup placement is engine-chosen (D6), not `rooms.a` data. The wall ring, the door openings and the spawn markers are still white box | the white-box wall ring, door openings and spawn markers | make the smoke run a CI artifact, then decide M2 |
| Linux target | desktop run + frame pacing | clean-clone build, 313 tests with #194 phase B and #195 smoke (305 with `ISAEC_WITH_AUDIO=OFF`), visible slice, real-room walk with the floor and player art composed, deterministic room gameplay with tears/enemy/pickup/health and the decoded SFX playing, ANM2 capture | README Linux section not written yet | document the desktop build and run on the current `main` |
| Android target | shipped arm64 build | `android-arm64` + `android-apk` green; APK from green `main` CI run 50452349069 (`main` `6bf9f79`, artifact `isaec-android-debug`) 4,368,475 bytes sha256 `91d42eaf4f2c9cb0ad27e861d6a2d3bffd57af959fc5f98caebfd59903900604`; install-root routing for #217 merged on `main` 7e702e0 via PR #218: entry checks `<external-files>/isaec-install` then `<internal-files>/isaec-install`, selects the first non-absent candidate in external-to-internal order (a corrupt-present external root shadows a valid internal one and dispatches `walk`, exiting 1 with the typed asset error), dispatches `smoke` on `SMOKE` marker or `walk <root> 0 0 1280 720`, and falls back to `slice 1280 720` only when no install is present; no game bytes embedded, user pushes the install root. 16 KB page compatibility for #219: a Motorola Android 17 device (SDK 37, arm64-v8a, 16 KB pages) rejected the pre-fix APK with `PageSizeMismatchDialog` naming `libSDL2.so` and `libmain.so`, and the owner's `readelf` on #219 showed both `lib/arm64-v8a/libmain.so` and `libSDL2.so` with LOAD segment `Align 0x1000`. The fix (branch `fix/219-android-16kb-alignment`, PR #221) adds `-Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384` in `if(ANDROID)` before `FetchContent_MakeAvailable(SDL2)` so both libraries inherit 16 KB LOAD alignment, and CI now makes `readelf -lW` LOAD `Align >= 0x4000` mandatory for both libs in `android-arm64` (after Build) and against the libraries extracted from the built APK in `android-apk`; AGP stays 8.5.2 (no downgrade). Install root observed during the #217 device test: internal `/data/data/org.caos.isaec/files/isaec-install/resources/packed` (the external app-specific dir was not readable in that test). Verified on device 2026-12-19 (Motorola Signature, Android 17 / SDK 37, arm64-v8a, device serial redacted): the CI APK above was freshly installed after uninstalling the old differently-signed debug build (old internal install root backed up first and restored), launched with `/data/data/org.caos.isaec/files/isaec-install/resources/packed` holding `afterbirthp.a`, `graphics.a`, `rooms.a`, `sfx.a`; logcat `12-19 04:10:30.377 23015 23078 I SDL/APP : isaec: install root /data/data/org.caos.isaec/files/isaec-install found; running walk`; no `PageSizeMismatchDialog`/16 KB error (`dumpsys window` shows only `MainActivity` focused; logcat grep `PageSizeMismatch|16 KB|16KB|not aligned|IsntCompatible` empty); screenshot `.swarm/device-backup/retest-219.png` (69,986 bytes) shows the M1 room rendered (floor, walls/door openings, player, yellow pickup, health pips) | touch controls (#65) not implemented; GameSir X5 Lite not specifically tested; rotation unverified; frame pacing/heat not measured; M2 shell/gameplay expansion parked with clean-room baseline | parked backlog: implement touch controls (#65) and test pad hardware; then frame pacing and heat on device (#66) |

## Known differences / not established

- Renderer is an engine-defined compositor, not pixel parity with the game.
- ANM2 body+head assembly is a runner convenience; costume hiding rules and
  non-Walk pose composition are not modelled.
- The floor and the player body+head are composed from the real art; the wall
  ring, the door openings and the spawn markers are still white box, and so are
  the enemy box, the pickup, the tears and the health bar the gameplay layer
  draws (#194 phase B).
- One SFX — the parsed `tear block.wav` — is decoded and now **played** at its own
  44100 Hz on both an enemy hit and a pickup. It is one clip reused for two
  events, there is no resampler, and no music, mixing policy or channel model is
  modelled.
- The enemy is not real AI: it walks straight at the player at 120 px/s and does
  nothing else. Placement of the enemy and the pickup is engine-chosen (D6), not
  read from `rooms.a`.
- The asset provider reads exactly the five M1 assets. Mod overlays, the full
  resource graph, locale variants and archive writing are not modelled, and the
  install root is always passed in — nothing searches Steam paths.
- `afterbirthp.a` is 633 MB and stays resident while open; the walk route's
  measured peak RSS is **661,844 KB** (#194 phase B), against the 700,000 KB
  working budget for that route — 38,156 KB of headroom.
- Frame index in runner evidence derives from wall-clock `dt`, not a fixed tick;
  the `RoomGame` simulation itself is integer-tick and reads no clock.
- Mode 0x02 third arm is unresolved; no claim in any doc depends on it.
- Xvfb pacing (25.9 Hz software) is not desktop-GPU frame time.
