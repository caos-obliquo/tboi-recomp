# PROGRESS — what works, what does not, and the next probe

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
| test suite (#194 branch; #193 merged on main fa5bfd0) | 289 cases, 0 failed; 281 with `ISAEC_WITH_AUDIO=OFF` | `./build/tests/isaec_tests` |
| mode 0x02 in `repentance.a` | 1,533 decoded / 4,180 (378 stored-record, 1,155 chunked) | `docs/arch000-format.md` §9.5 |

## Current plan

M1 is one real room on Linux, not a floor or a menu. The authoritative plan is
[`docs/playable-slice-plan.md`](docs/playable-slice-plan.md); the tracking epic is
[#192](https://github.com/caos-obliquo/tboi-recomp/issues/192). M1 has started:
#183 (collision/camera) landed on `main` via #199 and #193 (asset provider) is
merged on main fa5bfd0; #194 phase A (room composition) is implemented on
`feature/194-playable-room`, #195 (smoke harness) is next, and #196 is the M0
guardrail.

## Per subsystem

| subsystem | original evidence | our state | blocker | next probe |
|---|---|---|---|---|
| ARCH000 container | header/index measured; mode 0x00/0x01/0x02 | reader + codecs implemented, opt-in real-archive test | mode 0x02 third arm: 2,647 entries assemble to exact size but no known plaintext | runtime dump at the stored arm (`0xaab040`) while the game opens an affected entry |
| ARCH000 mode 0x02 | chunk framing and reader path in `docs/arch000-format.md` §9–§10 | compressed chunks decode as standard zlib; stored chunks are documented but not decrypted | stream transcription produces no plaintext for entries 531/532 | confirm seed/stream at runtime, not by more formula guesses |
| ANM2 documents | 4,104 real documents | parser complete; multi-sheet binding by path hash; body+head sibling track | `big_isaac` sheet 0 is a mode 0x02 entry that fails to inflate | ARCH000 third arm (above) |
| ANM2 timing | one frame per update tick, `Info@Fps` ignored | static rule implemented | runtime tick rate never captured | user-supplied `Sprite:GetFrame()` Lua trace (#138) |
| Renderer | OpenGL; blend modes exist | landed on main in `bf2f525`: CPU framebuffer; SDL2 backend (BLEND/ADD/MOD); null backend; 3 blend modes; pixel tests | no OpenGL path; bilinear, palettes, shaders, GPU rounding unmodelled; game's blend selection not probed | probe draw calls for blend state; add shader/palette later |
| Frame loop | `main` 0x9466d0 calls init 0x9c0c70, runs a QPC-timed loop (`0xa40530`, `0xb116d0`, FPS gate), and per iteration calls `0x9c2e40` (Steam callbacks), `0x96b300` (large per-frame routine) and the message pump `0xa8a2b0`; exit via window state -> 0x9c2e70 | animation tick + presentation loop in the runner only | no room/entity/update loop; the update/draw split inside 0x96b300 is not mapped | disassemble 0x96b300 and classify its calls |
| Entity update | `0x419b90` iterates the entity arrays and calls each entity's vtable `+0x8`; guard string `EntityList: e_update is empty!` at `0xb3e8d8`; `0x41cfe0` logs entity teleports; 163 distinct functions xref `Entity`/`Player`/`Room` literals | none | no entity/room model; caller attribution blocked because kuna ranges overshoot (call sites resolve inside a claimed 137 KB `0x81e1c8`) | recover real boundaries with `tools/disasm.py` around the 0x419b90 call sites |
| Lua runtime | patched Lua 5.3.3 | binding model, generated surface, 372 members; `ISAEC_WITH_LUA` build | no running game calls the bindings | drive one Lua callback from a harness |
| Input | original path unmapped | engine XInput-shaped state + SDL2 gamepad backend | not wired to gameplay; original path unknown | trace original input poll in REA |
| Audio | OpenAL | injected `Audio` interface with null and SDL2 backends, 16-voice refuse-new mixer, generated-tone tests (#165) | original OpenAL calls not hooked; no game audio decrypted or shipped | hook the original OpenAL sfx path or the Lua sfx calls |
| Menus / save / rooms | menus/save unmapped; rooms parsed | rooms parsed and drawn from `rooms.a`; menus and save absent | menu/save entry points unmapped | map menu and save entry points in REA (M2) |
| Asset provider (M1) | archives are `<install>/resources/packed/<name>`; resources resolve by full-path hash; reference install is the current Repentance+ Steam build (buildid 26934614) | `isaec::engine::AssetProvider` loads rooms.a, afterbirthp.a, graphics.a and sfx.a from an install root, caches archives after first open and returns typed errors; `data::decode_wav` decodes 16-bit PCM mono/stereo | no mod overlay layer, no install-root discovery (the caller passes it), no archive writing | compose the remaining white-box scene pieces and trigger the SFX (#194 phase B) |
| Playable slice (M1) | one room, player, collision, camera, tears, one enemy, one pickup, health | collision/camera landed via #199 and #193 merged on main fa5bfd0; #194 phase A landed on `feature/194-playable-room`: the floor is tiled from the backdrop atlas and the player body+head are composed from the shipped ANM2 at scale 1.0, with negative-scale mirroring fixed in both renderers; the wall ring, the door openings and the spawn markers are still white box, and tears/enemies/pickups/health/SFX are absent (phase B) | depends on #194 phase B and #195 | compose what remains white box, then a deterministic smoke run |
| Linux target | desktop run + frame pacing | clean-clone build, 289 tests with #194 (#193 merged on main fa5bfd0; 281 with `ISAEC_WITH_AUDIO=OFF`), visible slice, real-room walk with the floor and player art composed, ANM2 capture | README Linux section not written yet | document the desktop build and run on the current `main` |
| Android target | shipped arm64 build | `android-arm64` + `android-apk` green; APK 3,929,475 bytes sha256 `019573ac…a724d` | never run on a physical device (adb empty) | install the APK on the maintainer's phone, capture logcat + screenshot (#66) |

## Known differences / not established

- Renderer is an engine-defined compositor, not pixel parity with the game.
- ANM2 body+head assembly is a runner convenience; costume hiding rules and
  non-Walk pose composition are not modelled.
- The floor and the player body+head are composed from the real art; the wall
  ring, the door openings and the spawn markers are still white box, and the SFX
  is decoded but never played (both #194 phase B).
- The asset provider reads exactly the five M1 assets. Mod overlays, the full
  resource graph, locale variants and archive writing are not modelled, and the
  install root is always passed in — nothing searches Steam paths.
- `afterbirthp.a` is 633 MB and stays resident while open; the walk route's
  measured peak RSS is 657,892 KB.
- Mode 0x02 third arm is unresolved; no claim in any doc depends on it.
- Frame index in runner evidence derives from wall-clock `dt`, not a fixed tick.
- Xvfb pacing (25.9 Hz software) is not desktop-GPU frame time.
