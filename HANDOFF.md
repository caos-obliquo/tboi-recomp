# HANDOFF — platform bring-up, ANM2 multi-sheet, mode 0x02

Durable records: `docs/arch000-format.md` §9.7-§9.9, issues #110, #145, #66;
`docs/HANDOFF.md` §41.

## Branch state

`main` is `8366f7b`. Three PRs are open and **the user merges every PR**; the
agent never merges:

| PR | branch | content |
|---|---|---|
| #144 | `feature/5-gpu-renderer-blend-modes` | `BlendMode::{alpha,additive,multiply}`, SDL/software mapping, 201 tests |
| #146 | `fix/145-anm2-sheet-case` | ANM2 runner resolves every spritesheet by resource-path hash |
| #147 | `docs/110-mode2-findings` | mode 0x02 reader call path and stored-arm evidence |

All three are green. `#144` and `#146` edit overlapping README rows; merge #144
first, then rebase #146 if GitHub reports a conflict.

## What was verified this session

- Linux: clean clone at `8366f7b`, `-DISAEC_WITH_WINDOW=ON`, build, 185 tests
  pass. `isaec_window slice 1280 720 300` under Xvfb: 62 colours, room bbox
  896x468+192+108. Frame pacing on that software display: 300 frames,
  11.584 s, 32.745 ms average (25.90 Hz) — not a desktop-GPU figure.
- Android: `android-arm64` and `android-apk` CI green. Debug APK artifact
  `isaec-android-debug`: 3,929,475 bytes, sha256
  `019573ac68da2843a105ac135ccc24b015e24cbfe61aa4b460670739c86a724d`,
  contains `classes.dex`, `lib/arm64-v8a/libSDL2.so`, `lib/arm64-v8a/libmain.so`.
  **No physical device**: `adb devices` is empty, so the #66 device item is
  blocked on the user's phone.
- ANM2 real data: player document `afterbirthp.a` entry 99 with
  `graphics.a` entry 302, WalkDown, 300 frames -> both sheets resolve
  (384x320 and 192x64); body bbox 72x66. Still headless because the player
  document has no head frames in that animation; cross-document costume
  assembly is not modelled.
- `big_isaac` entry 4717 resolves its costume sheet but sheet 0
  (`big_isaac.png`, entry 4718) fails mode 0x02 decode (`truncated or not
  DEFLATE`), which is the stored-chunk third arm below.

## Mode 0x02 (#110): where it stopped

`docs/arch000-format.md` §9.7-§9.9 is authoritative. Summary:

- The VAs in §9.0-§9.2 were wrong. The real chain is `0xa88c20` init ->
  `0xa88cc0` reader -> `0xaab040` wrapper; PRNG at `0xaca460`, table init
  `0xaca600`, refill `0xaca520`, byte XOR `0xaaae30`; `0xaa6890` is standard
  zlib.
- Stored arm = `flag == 0 && src_size == dst_size` (dest 1024), then
  `memcpy` + stream XOR. Mode 2 seeds with the entry's `specialHash`.
- Measured partition: 1155 decoded entries have **zero** 1024-byte chunks;
  all 2647 failing entries have at least one. §9.0's mixed-chunk sentence is
  retracted.
- The exact stream was transcribed and tested on entries 531/532 with seven
  seeds: output stayed random (printable 0.371-0.398), no magic. A head scan
  over 1818 entries x 5 seeds found no multi-byte magic.

**Not established:** why the keystream does not reproduce. Candidates: the
in-memory entry seed differs from the on-disk field, the stream/index/refill
still differs, or the third-arm plaintext is itself binary. The next probe
with signal is a runtime dump at `0xaab040` for one failing entry (PRNG object
+ entry header) — not more seed formulas.

No production decoder change. Compressed chunks need standard zlib, not a
bespoke MiniZ port.

## #66 checklist status

Linux: visible output, measurable pacing, clean-clone build and tests are
evidenced. README Linux/Android sections are still pending because #144 and
#146 edit the same rows.

Android: CI, cross-built libpng, APK packaging are done; physical-device run is
blocked on the user's phone; README steps pending.

## Exact next steps

1. User merges #144, then #146 (rebase if needed), then #147.
2. On `main`, add the Linux and Android README sections from the measured
   commands above; update the #66 checklist honestly (device item still open).
3. For #110, either supply a runtime dump at `0xaab040` or defer the 2647
   stored-chunk entries; do not claim they decode.
4. Playable path after that: #64 audio (no code yet), #2/#1 ARCH000 runtime
   lookup, #65 Android touch, #138 tick-rate capture (needs a user Lua trace).
