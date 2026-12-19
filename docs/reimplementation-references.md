# Reference reimplementations, and what actually transfers

> **Status note (2026-12-19):** the active direction is the private/local
> BO2-mac-style static-recompilation plan in
> [`static-recomp-plan.md`](static-recomp-plan.md); the clean-room engine is
> parked. The references collected here remain valuable (alongside the
> BO2-mac / M-HT/SR static-recompilation precedents recorded in the plan),
> especially for host shims, input, and format findings. **Do not import Half-2
> / Nicalis-derived code, lifted or decompiled output, `boot.wasm`, or game
> assets into this public repository.**

Two existing game reimplementations were studied as structural references. Both
are named here so the comparison is reusable, and so the parts that do **not**
apply are recorded as deliberately rejected rather than overlooked.

| project | stars | licence | language |
|---|---|---|---|
| [`deadinside28/bloodborne_pc`](https://github.com/deadinside28/bloodborne_pc) | 3251 | GPL-2.0 | C++ |
| [`ducvd89/Bloodborne-Android`](https://github.com/ducvd89/Bloodborne-Android) | 222 | GPL-2.0 | C++ |

The two are near-identical in layout, so they are one design, not two.

## What those projects do

bbport runs the **original game code**. The PS4 x86-64 executable runs natively
on the CPU, a purpose-built runtime replaces the PS4 system libraries, and
graphics are translated to Vulkan by a renderer derived from shadPS4 and extended
with FSR. Their own README draws the analogy precisely: as Wine replaces system
libraries, and as DXVK translates graphics.

The Android port keeps that strategy and adds FEX to run the guest x86-64 CPU
code on ARM.

**This is the opposite of the parked clean-room path.** `tboi-recomp`'s parked
clean-room tree is a reimplementation in C++: no original code, no original
assets. The active private/local static-recompilation plan is closer in spirit
to running translated guest code, but its outputs remain private/gitignored and
never enter this public repo. The legal posture matches these projects' ("no
game files are included"), but the parked clean-room engineering approach did
not. Nothing below depends on adopting their strategy.

## Structure

```
cpu/          guest CPU layer (Android port only: FEX, host_call_arm64.S)
gpu/          Vulkan translation layer
src/          runtime_<subsystem>.c   ~20 files
tools/        Python + Perl, incl. got_import.py, dump_view.py
docs/         CHANGES_*.md, ANDROID_*.md, ROADMAP.md, DEVELOPMENT_LOG
launcher/  packaging/  patches/  scripts/  third_party/
build.sh  run.sh  shell.nix  .gitmodules
```

## What transfers

**1. Subsystem-split sources — adopt this.**
Their `src/` is one file per OS subsystem: `runtime_memory.c`, `runtime_file.c`,
`runtime_audio.c`, `runtime_thread.c`, `runtime_savedata.c`, `runtime_pad.c`,
`runtime_mutex.c`, `runtime_sema.c`, `runtime_rwlock.c`, `runtime_rtc.c`,
`runtime_net.c`, and so on. Each file is a bounded domain with its own state,
and none is unwieldy.

The direct analogue here is the Lua native-function surface. 441 recovered
bodies should live in one file per domain — entity, player, render, input,
audio, data, lua bridge — not in a flat list of 441. This also serves the
repo's 250-LOC ceiling, which a generated flat table would breach immediately.

**2. Dated change entries — adopt this.**
They write `CHANGES_2026-10-06.md` rather than appending to one growing file.
`binding-surface-findings.md` is currently a 13-section append log. The findings
content should stay; the *changelog* half of it should become dated entries, so
the address authority does not become unreadable over time.

**3. Generated import tables.**
`import_names.inc` is generated and consumed by the build. This project already
does the equivalent with `tools/gen-api-spec.py` and the
`generated-spec-is-current` CI check. No change needed — recorded so it is not
mistaken for a gap.

**4. A `probe` in the source tree.**
They keep `src/probe.c` alongside the runtime. Consistent with keeping
`tools/` first-class here.

## What does not transfer

- **Running the original code.** Out of scope by design, not by oversight.
- **`cpu/` and `gpu/` as emulation layers.** Isaac's recovered native functions
  are ordinary small helpers, not a CPU emulator plus a graphics translator.
  A domain split is useful; an emulation split is not.
- **`shell.nix`.** CMake is already the build system and CI is green. Adding a
  second build description is cost without benefit.
- **`.gitmodules` for `third_party`.** Lua 5.3.6 is vendored deliberately, so
  there is no system Lua to resolve.

## The lesson that matters more than the layout

bbport is *playable*. It ships save loading, sound, input, an unlocked frame
rate and FSR upscaling. This project is at **0 of 441 bodies implemented**,
after substantially more reverse-engineering effort.

The gap is not diligence and it is not analysis quality — the binding surface is
now known exactly, with a complete accounting and no unaccounted remainder. The
gap is that knowing *where* a function is says nothing about what it should
*do*, and 441 of those is a large, unordered queue.

Their README is also a model for honesty: an explicit "Status: experimental,
playable", a named list of what was actually tested, and a specific statement
of the one step remaining. That is the register this project's progress table
should keep.
---

# The Browsing of Isaac, and the honest split

[`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac),
hosted at tboi.online, is the **real Repentance+ game code, statically
recompiled from the Windows executable to WebAssembly via Emscripten**, running
in Chromium (desktop and Android), playable by touch or gamepad. GPL-3.0 for
its own work; the game code inside it remains Nicalis'. Credits TeamREPENTOGON
(`libzhl` signatures/layouts, GPL-2.0) and Gibbed.Rebirth. Licence of this
repository changed MIT -> GPL-3.0-only (issue
[#62](https://github.com/caos-obliquo/tboi-recomp/issues/62)) so that the
following split is available.

## Half 1 — their own original code: adaptable, with attribution

GPL-3.0-only permits this repository to adapt, with credit, any file that is
chiikabu's original work rather than a translation of the game:

| artifact | what it is |
|---|---|
| `platform/input.js` | keyboard -> Win32 VK codes, `DEFAULT_KEYMAP`, stateful tracker |
| `platform/frame-loop.js`, `platform/mount.js`, `platform/window.js`, `platform/browser-mount.js` | host glue: loop, mount, window, loading stages |
| `web/js/*`, `web/game/*` | menu scene, render host, update bridge, prototypes |
| `scripts/recomp/web/gamepad.mjs` | browser Gamepad API -> **XInput** state (`wButtons` bit layout, thumbs as signed 16-bit up-positive, triggers 0-255, four slots, `dwPacketNumber`, memoised polling) |
| `scripts/recomp/web/touch_controls.mjs`, `touch_game.mjs`, `touch_input.mjs` | native touch control surface; README: "you play by touching the game" |
| `scripts/recomp/host/src/host_shims_xinput.c` | what the game does: `LoadLibraryA("XInput1_4.dll")`, resolves `XInputGetState`/`SetState`/`GetCapabilities`, hot-plug via capabilities poll, state poll per pad per frame |
| `scripts/recomp/*.mjs`, `scripts/decomp/*.mjs` | build/orchestration tooling as a design reference |

Adaptation means: a reviewed change with attribution, not a silent copy. Test
the adapted code here; do not ship their tree.

## Half 2 — Nicalis-derived recompilation: read-only cross-check evidence

Never enters this tree, in any language, under any licence:

- `native/decomp/*_pure_helpers.cpp` (~266k lines): mechanically recorded
  instruction-level translations of game bodies (allocator, ANM2, SFX,
  `Game::Update`, `Game::Render`, `LuaEngine`).
- `boot.wasm` and everything it does.
- `decomp/game-update-slice.json`, `decomp/game-render-slice.json`,
  `decomp/frontier.json`, `decomp/port-roots.json`: one team's *interpretation*
  (VAs, offsets, layouts, `abiVersion`). Usable only as unverified external
  derivations: anything adopted must be re-verified against this project's own
  binary first, as in #17/#20. Agreement is kept; disagreement is reported, not
  averaged.
- `docs/decomp-port.md`, `decomp-history.md`: their failure log (tree-poison
  incidents, ANM2 ABI pitfalls, slice regressions) is worth reading as trap
  documentation. Read, not copied.

## What the parked clean-room path keeps doing

Clean-room recovery of the binding surface against the project's own binary,
Win32/XInput facts as interface evidence, implementation written from scratch.
The licence change makes Half 1 available; it does not make Half 2 available,
and no licence this project picks ever will. The active private/local static
plan is summarized in [`static-recomp-plan.md`](static-recomp-plan.md).

## The Android-port modding guide — consulted only, never copied

The official modding guide for the Android port (`com.tboi.rebirth`, the iOS
build of Repentance) describes resource mods with no Lua. Its design is worth
recording for a future mod system here: a strict `mod.json` description, a
`patch/` overlay that changes only named records of fixed tables with
highest-wins precedence across mods, `options/<key>/<value>/` file-set
overlays, per-record fallback (options → mod → lower mod → game's file),
whole-mod refusal when a fixed-size table would overflow, and per-mod
`check.txt` diagnostics.

Nothing in the port — code, binaries, guide text — is vendored here. It is a
closed-source, Nicalis-derived app; the guide documents behaviour only. The
design patterns are generic (JSON description + overlay folders + defensive
guards); adopting them here means writing our own, informed by the above.
This project keeps Lua 5.3.6, which the port lacks entirely, so the design
serves a narrower need (no script mods) than ours would.

See [`roadmap.md`](roadmap.md) for where this fits in the build order.

## The Browsing of Isaac — Half 1 adaptation (issue #65)

Reference project: `chiikabu/the-browsing-of-isaac` (GPL-3.0-only since PR #63),
files read only, never copied verbatim:

- `scripts/recomp/web/gamepad.mjs` — XInput-shaped gamepad state in JS, the
  reference for the shape (four slots, `wButtons` bitmask, 16-bit thumbs with
  up-positive Y, triggers 0..255).
- `scripts/recomp/host/src/host_shims_xinput.c` — host-side controller shims,
  the reference for reading the OS/Steam-visible pad rather than the web events.

What this project took from them: the *shape* and the *glue idioms*
(XInput-shaped state + SDL game-controller enumeration), applied as ordinary
idiomatic C++17. What was not taken: any expression of their code; Half-2
(Nicalis-derived lifted C++, `native/decomp/*`, `boot.wasm`, model JSONs,
`decomp/*.json`) never enters this tree in any form. The XInput ABI itself is
public documentation. Adapt-never-copy applies; attribution lives in the file
headers (`include/isaec/engine/input.hpp`, `include/isaec/platform/sdl_input.hpp`),
in the commit message, and in the PR description.

## Basement Renovator — STB room format (consulted, never copied)

[`Basement-Renovator/basement-renovator`](https://github.com/Basement-Renovator/basement-renovator)
documents the Stage Binary (`.stb`) room layout in
`resources/Notes/Room Format.txt` and reads/writes it in `src/roomconvert.py`.
Only the field order and coordinate units were used to parse the shipped
`rooms.a`; no code, data or assets are included here. The shipped build
matches that project's Rebirth/Repentance variant: `u32 count`; per room
`u32 type`, `u32 variant`, `u8 difficulty`, `u16 name_len`, name, `f32 weight`,
stored `width-2`/`height-2`, `u8 doors`, `u16 spawns`, then door and spawn
records with coordinates stored as value-1. The older notes' u32 subtype and
shape field do not fit `rooms.a` and were rejected.

## chenxukk-web/tboi-arm64 — ARCH000 checksum oracle (consulted, never copied)

Licence gate: [`chenxukk-web/tboi-arm64`](https://github.com/chenxukk-web/tboi-arm64)
is GPL-2.0 and has not been maintained since 2026-12-03, the date its own
`ARCHIVE.md` gives. (GitHub still reports `archived: false`; an earlier version
of this entry said "archived", which was wrong. The distinction matters because
an archived repository is frozen, while this one can still receive commits from
its owner.) It is a *consult-only* reference: no
file from it is cloned into this tree, no code is transcribed, and nothing it
asserts is treated as evidence about the shipped game. Its ARCH000 notes derive
in part from this project's own `docs/arch000-format.md`, so agreement with them
is corroboration at best, and circular at worst.

Its successor, [`erofey88/isaac-repentance-plus-native-aarch64`](https://github.com/erofey88/isaac-repentance-plus-native-aarch64),
is GPL-3.0 and targets Rebirth+ 1.9.7.20. It is **audit-only**: it is not a
source of code, data or format claims for this project either.

The successor was read on the same terms, and it offers **no ARCH000
implementation**: its repository contains a launcher, PortMaster metadata,
build scripts and documentation, while asset indexing is delegated to the
`the-browsing-of-isaac` lifter it vendors under `sources/`, and the
`afterbirthp.a` repack step it mentions is not present in the tree. So there is
no independent writer whose checksum we could borrow, and no second decoder to
diff against.

| Candidate | Transfers? | Why |
|---|---|---|
| "Index `crc` is a data checksum" hypothesis | Yes, as a hypothesis to test | We score it against the shipped archives ourselves; their claim alone proves nothing. |
| `0x400` stored-chunk rule | No — corroboration only | It restates a rule already measured from our binary (§9.8); citing it would be circular. |
| Any decoder/loader implementation | No | GPL-2.0 code, and the plan forbids copying. |
| Any game-derived data or manifest | No | Never committed here. |
| Successor project as a format oracle | No | Nothing in it reads or writes ARCH000; its only value is scale evidence (27,842 lifted functions on 1.9.7.20). |

What this project keeps: the *idea* of a checksum oracle that scores our own
decoder against the index column, implemented in `tools/verify-archives.py`.
What it does not keep: their code, their claims as evidence, or their name
resolution figure (91.8%) unless our own corpus reproduces it.

No code was copied. Consulted 2026-12-12.
