# tboi-recomp

> ⚠️ !! WARNING !! ⚠️
> **THE MOST AI-SLOP SHIT YOU HAVE EVER SEEN**
>
> This repository contains industrial quantities of AI-assisted reverse engineering, vibe coding, ugly experiments, suspiciously effective slop, and a clean-room engine that does not yet play the game.
>
> **If you are anti-AI, please close this repository now.** Continued exposure may be harmful to your blood pressure, sleep schedule, and faith in software engineering. Yes, it is AI-assisted. You have been warned.

---

## PROJECT PIVOT / CURRENT DIRECTION

Decided 2026-12-19. The active direction is now a **private/local, BO2-mac-style static
recompilation** of the owner's own Steam `isaac-ng.exe` to Android arm64. The
plan is [docs/static-recomp-plan.md](docs/static-recomp-plan.md).

- **Parked:** the clean-room playable-slice engine in this repository is
  **parked** as a fallback/reference. Its M0–M4 plan is historical.
- **Hard boundary:** this public repository remains **GPL-3.0-only clean-room**.
  No Nicalis-derived code, assets, game data, decompiled/lifted IR, or
  recompiled output may be added or pushed here. Static-recompilation work and
  generated artifacts stay private/local.

---

A clean-room reimplementation of *The Binding of Isaac: Repentance*, built to run
on Linux x86_64 and arm64 Android from one source tree. **This clean-room path is
now parked as fallback/reference; see the pivot note above.**

**This is an independent project. It is not affiliated with, endorsed by, or
connected to Nicalis or Edmund McMillen.** "The Binding of Isaac" is a trademark
of its respective owners and is used here only to identify the game this project
aims to be compatible with.

> **Status: nothing here plays the game.** The binding surface is fully mapped
> (64 classes + 3 namespaces, 1003 methods + 461 properties) and all 911 recovered
> bodies are decompiled. **372 members** are implemented, led by the binary-derived
> `Vector`, `Color`, `RNG` and `BitSet128` classes; the rest still refuse loudly. Read
> [Progress](#progress) before getting excited.
>
> **Parked clean-room plan (historical/reference):** one real room, playable on
> Linux, then Android parity — [playable-slice-plan.md](docs/playable-slice-plan.md),
> tracked in [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192). The
> active direction is the private/local static-recompilation plan in
> [docs/static-recomp-plan.md](docs/static-recomp-plan.md). Full 1:1 content
> parity is not a gate.

---

## Contents

- [PROJECT PIVOT / CURRENT DIRECTION](#project-pivot--current-direction)
- [Why it exists](#why-it-exists)
- [Legal boundary](#legal-boundary)
- [What is being rebuilt, and from what](#what-is-being-rebuilt-and-from-what)
- [How this compares to other recompilations](#how-this-compares-to-other-recompilations)
- [The binding surface](#the-binding-surface)
- [Parked clean-room plan (historical/reference)](#parked-clean-room-plan-historicalreference)
- [Project map (MAP.md)](MAP.md)
- [Progress ledger (PROGRESS.md)](PROGRESS.md)
- [Progress](#progress)
- [What "located" means, and what it does not](#what-located-means-and-what-it-does-not)
- [Build](#build)
- [Layout](#layout)
- [Open work (parked clean-room backlog)](#open-work-parked-clean-room-backlog)
- [Documentation](#documentation)
- [Credits](#credits)

---

## Why it exists

I cannot play this game anymore. Launching it on my laptop sends the temperature
straight to 100 degrees before the menu finishes loading, and that is not a
driver I can fix, update, or tune. The game I have played for the better part of
two decades is the game I am locked out of.

Mobile is the obvious answer, and it should have been an easy one. Isaac's
original build is a 32-bit Windows executable bound to OpenGL, OpenAL and Win32
audio — it cannot run on a phone as-is. The parked clean-room path rebuilt the
portable half: reading the data, hosting the Lua VM, and implementing the native
functions the game calls into from Lua. The active direction is a private/local
static recompilation of the owned executable, documented in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md).

Edmund has always been forward about where his games go and who they reach.
Fitting that is the point of this.

If this works, the game comes back to people the hardware already left behind.
That is worth the months.

---

## Legal boundary

This repository contains **no code, data, sprites, audio, video, or text** from
Nicalis or Edmund McMillen. Not in the source, not in the tests, not in a
fixture, not "just temporarily".

What it does contain is *interface facts*: method names, counts, and structural
observations, recovered by reading a binary the maintainer already owns. Method
names are facts about an interface. Every implementation in this repository is
written from scratch here.

The engine ships **no game data**. It is pointed at a copy you already own, the
way OpenMW points at Morrowind and OpenTTD points at Transport Tycoon. If you
do not own *The Binding of Isaac*, this project has nothing to show you.

GPL-3.0-only licensed, as of issue [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62), so that this project may adapt [`the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)'s own original code with attribution. The game code underneath anything here is Nicalis' and its licence is unchanged by this choice. See [`LICENSE`](LICENSE).

---

## What is being rebuilt, and from what

This is the distinction that matters most and that is most often gotten wrong:

| | What it is | Detail |
|---|---|---|
| **Reference binary** | The thing being read | The **Windows PC / Steam build** — `isaac-ng.exe`, a **32-bit x86 PE**. *Not* an iOS or Android build. |
| **Output target** | What this engine produces | **linux-x86_64** first, then **arm64-android**. |

The reference is a 32-bit Windows PE linked against OpenGL, OpenAL and Win32
audio. The parked clean-room path did not port, statically recompile, or re-link
it; it reimplemented the portable half: a data reader, a Lua VM, and the native
functions the shipped Lua calls into. The active direction is a **private/local
static recompilation** of the owned executable to Android arm64 — see
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md); no Nicalis-derived
output enters this public repository.

Why the PC build and not iOS? The iOS build is ARM64 Mach-O and would have been
*easier* to analyse. It was rejected: the only iOS copy available was a pirated
repack with an injected cheat framework, and a clean-room project cannot be
built on a tampered artifact. The legally-owned Steam install is both the
correct and the ethical reference.

---

## How this compares to other recompilations

**Note (pivot):** the comparison below was written for the parked clean-room
path and remains reference material. `repentogxm` (static recompilation of this
game to Vita) and `the-browsing-of-isaac` (static recompilation of the Windows
executable to WASM) are static-compilation precedents now directly relevant to
the active private/local plan in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md).

Five projects are worth reading side by side. Between them they cover every
approach available to someone in this position. **No Nicalis-derived code is
in this repository**, and nothing from these projects has entered `src/`; this
repository is GPL-3.0-only so that *their own original host/platform glue* may
be adapted with attribution, which remains a separate decision made file by
file.

### The closest one: [repentogxm](https://github.com/0xl0cal/repentogxm)

A PlayStation Vita port of **this exact game**, by static recompilation of the PC
executable to ARM. Not a similar game — the same binary class, targeted at a
handheld, GPL-2.0, 31 stars.

It works: title screen, menus, rooms, bosses, saves, music, and the External
Item Descriptions mod, at the Vita's native 960x544, with game logic at 30
updates per second presenting up to 60 FPS. There is no emulator — the PC
functions are translated ahead of time into C and loaded at a fixed address.

Two things in it matter more here than the port itself:

1. **It publishes its measurements**, including the failures:

   | scene | result |
   |---|---|
   | menus | 60 FPS |
   | rooms with enemies | 55–59 FPS |
   | dense rooms (~78 draw calls/frame) | 33–34 FPS |
   | door transition with resource loads | 0.9–1.1 s stall |
   | floor change | 1.5–4.3 s |

   Its conclusion — *below 60 FPS the cost is CPU render time: translated game
   code, draws, and Lua* — is the same conclusion [#19](https://github.com/caos-obliquo/tboi-recomp/issues/19)
   needs to reach, and it is a reminder that the binding surface being
   reconstructed here *is* the per-frame cost centre.

2. **Its credits are a map.** It names
   [`TeamREPENTOGON`](https://github.com/TeamREPENTOGON/REPENTOGON) as the
   source of "most of the useful Isaac function names, signatures, layouts" —
   a LibZHL project targeting **Repentance+**, the same version as the binary
   this project reads. That turns
   [#17](https://github.com/caos-obliquo/tboi-recomp/issues/17) from a derivation
   problem into a cross-check, and it is tracked as
| [#20](https://github.com/caos-obliquo/tboi-recomp/issues/20) | Cross-check the 372 anonymous bodies against the REPENTOGON libzhl | **partially advanced** — the 911 bodies are named; 105 field offsets confirmed against the `.zhl` layouts, the differences tracked ([§21](docs/binding-surface-findings.md)) |
   name [`Gibbed.Rebirth`](https://github.com/gibbed/Gibbed.Rebirth) for archive
   encryption and framing, which is the open half of
   [#2](https://github.com/caos-obliquo/tboi-recomp/issues/2).

Its README describes itself, in the author's words, as AI-assisted and
experimental. That is worth stating plainly rather than hiding: it is a
different project with a different licence, consulted as a reference. No code
from it is used here.

### The browser one: [the-browsing-of-isaac](https://github.com/chiikabu/the-browsing-of-isaac)

Hosted at [tboi.online](https://tboi.online/). The **real Repentance+ game
code, statically recompiled from the Windows executable to WebAssembly via
Emscripten**, running in Chromium (desktop and Android) by touch or pad.
GPL-3.0 for its own work; the game code inside it is Nicalis', as the project
itself states. Credits TeamREPENTOGON (`libzhl` signatures/layouts) and
Gibbed.Rebirth.

Two things in it matter here:

1. **Its own original code is the mobile/input design you cannot re-derive for
   free.** `platform/input.js` (keyboard -> Win32 VK codes), `web/game/input.js`,
   `scripts/recomp/web/gamepad.mjs` (browser Gamepad API -> **XInput** state:
   standard-mapping button order, thumbs as signed 16-bit with up positive,
   triggers 0-255, four slots, packet number), `scripts/recomp/web/touch_controls.mjs`,
   and `scripts/recomp/host/src/host_shims_xinput.c` (the game polls
   `XInputGetState` per pad each frame; hot-plug via `XInputGetCapabilities`).
   This repository is GPL-3.0-only so those files may be adapted, with
   attribution, instead of re-derived. No adaptation has landed yet; each one
   lands as its own reviewed change.
2. **Its `decomp/` is cross-check evidence, not a source.** `game-update-slice.json`,
   `game-render-slice.json`, `frontier.json` and `port-roots.json` are one team's
   interpretation of the binary. Their offsets, VAs and layouts are treated as
   *unverified external derivations*: any of them recorded here must be
   re-verified against this project's own binary first, exactly as
   [#20](https://github.com/caos-obliquo/tboi-recomp/issues/20) does with the
   REPENTOGON `.zhl` files. The mechanically recompiled game bodies
   (`native/decomp/*`, ~266k lines) and `boot.wasm` are Nicalis-derived and
   **never enter this tree**, in any language.

### The other three

| | **this project** | [skate3recomp](https://github.com/mchughalex/skate3recomp) | [ReSkate](https://github.com/Dingo-Shenanigans/ReSkate) |
|---|---|---|---|
| Target | *Isaac: Repentance* (2021, PC 32-bit) | *Skate 3* (2010, Xbox 360) | *skate.* (2025, EA free-to-play) |
| Technique | **clean-room reimplementation** (parked) | **static recompilation** via ReXGlue | **runtime injection** into the shipping game |
| Reads the original by | recovering the interface, writing fresh behaviour | translating the code ahead of time | leaving the code alone |
| You must own | your own Steam copy | your own Xbox 360 disc dump | your own Steam copy |
| Scale | 911 bodies mapped, **372 members implemented** | 1.6k stars, playable end to end | 1.2k stars, GPL-3.0 |
| Renderer | `NullRenderer` + `SdlRenderer` (SDL2: textured quads, alpha/additive/multiply); no native GPU pipeline yet | native D3D12/Vulkan, **>2x fps at ~¼ GPU power** | inherits the original's |

### What skate3recomp proves is possible

Its [v2.0.0 release notes](https://github.com/mchughalex/skate3recomp/releases)
replaced an emulated console GPU with a native renderer covering the whole game,
reporting **more than double the frame rate at roughly a quarter of the GPU
power draw**, with Apple Silicon going from ~25 FPS to ~250 FPS at 4K.

Two of its decisions are worth copying regardless of technique:

1. **Visual parity before enhancement.** It ports the original's *own* material
   shading first, so "looks different" is never confused with "looks better".
   Enhancements — MSAA, soft shadows, bloom, render scale up to 3x, ultrawide —
   are opt-in and off the critical path.
2. **The old path stays reachable.** A live renderer toggle plus automatic
   fallback on an unrecoverable error, with an on-screen indicator. A
   reimplementation with no escape hatch is worse than the thing it replaced.

Both are now scoped in [#19](https://github.com/caos-obliquo/tboi-recomp/issues/19),
together with the frame-rate cap and low-end-device targets Isaac's 2021 build
cannot offer: selectable 30/60 caps, render scale independent of window size, and
upscaling so a weak GPU can lower internal resolution and stay smooth.

### What ReSkate shows about the other approach

ReSkate loads a runtime *into* a live game process and extends it: offline play,
multiplayer, mods. That route needs no reimplementation at all, which is exactly
why it is unavailable here — a clean-room project has no business injecting into
code it is supposed to be independently rebuilding. Its
[settings surface](https://reskate.app/) is still a useful model for how the
graphics session should eventually be presented to a player.

The same split is documented for Bloodborne in
[`docs/reimplementation-references.md`](docs/reimplementation-references.md):
bbport runs the original code, its Android port adds a guest-CPU translation
layer, and this project takes the third path.
---

## The binding surface

Isaac's gameplay is Lua. That Lua calls into 655 native methods across at least
9 classes, registered through a custom metatable model — **not** `lua_register`,
which appears zero times in the binary. The recovered metatable keys are:

```
__class __parent __index __propget __propset __newindex __const __metatable __type
```

Inheritance is single-parent through `__parent`. A property registered without a
setter is additionally mirrored into `__const`, so it reads as read-only from
Lua. [`include/isaec/api/binding.hpp`](include/isaec/api/binding.hpp) implements
exactly this model — do not "simplify" it into a `lua_register` table, that is a
different API.

The header is deliberately free of any Lua include, so callers can register
classes without Lua on their include path. Only `binding.cpp` includes Lua.

The game also ships a **patched Lua**, not stock 5.3: its index space is extended
below a sentinel so the game can address a hidden per-frame array. That is
established from the shipped DLL rather than assumed — see
[`docs/binding-surface-findings.md` §14.6](docs/binding-surface-findings.md).

---

## Parked clean-room plan (historical/reference)

**Parked clean-room path (historical/reference).** The active direction is the
private/local static-recompilation plan in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md). Everything in this
section describes the clean-room path that is now parked as a fallback/reference.

The clean-room path was a **clean-room reimplementation**, not a static
recompiler: no `isaac-ng.exe` machine code was lifted into C/LLVM, no original
binary was loaded, and nothing was re-linked. The name `tboi-recomp` is
historical. The clean-room path reimplements the Lua-facing interface and the
host systems, and reads the user's own assets at runtime.

The parked execution plan is [playable-slice-plan.md](docs/playable-slice-plan.md);
[#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) tracked it:

| Milestone | Scope (parked clean-room plan) |
|---|---|
| **M0** | Plan, docs, content-blocklist CI |
| **M1** | One real room on Linux: real geometry, player body+head, collision/camera, tears, one enemy, one pickup, health, death/restart, one SFX, deterministic smoke |
| **M2** | Floor loop and game shell: transitions, floor generation, HUD/menu, save/load, content spine |
| **M3** | Android parity of the M1/M2 slice: NDK, touch, APK, device run |
| **M4** | Optional full content/Lua/mod parity — only after M1-M3 are stable |

For that parked clean-room plan, M1 is a room, not a floor, menu, save system, or
mod host. Android stayed a CI and packaging target until M1 was real. Full 1:1
content parity was not a gate. None of these milestones is the active direction
now.

## Progress

The progress table below is the **parked clean-room baseline/reference**; it is
kept for its measured facts and is not the active queue. Active work is the
private/local static-recompilation plan in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md).

The shipped engine, its runtime stack and the subsystem inventory are mapped in
[`MAP.md`](MAP.md); the running ledger of what works, what is blocked and the
next probe is [`PROGRESS.md`](PROGRESS.md). This table is the human summary.

| Area | State |
|---|---|
| Class registry, metatable model, inheritance | **done** — 16 tests green |
| Declarative `ApiSpec` → `Binding` codegen | **done** |
| Recovered surface registers and resolves | **done** (as stubs) — 64 classes + 3 namespaces, 1003 methods + 461 properties + 76 metamethods, all behind `not_implemented_trampoline` except the 372 implemented members |
| Directory-backed data source | **done** |
| **ANM2 animation documents** | **loader and playback done** — `isaec::data::parse_anm2` reads spritesheets, layers, nulls, events, root/layer/null timelines and triggers (4104 of 4104 documents in three shipped archives, 345497 root+layer frames); `isaec::engine::AnimationPlayer` advances one frame per update tick (the shipped rule; `Info@Fps` is ignored), honours `Loop`, composes poses and delivers ordered triggers, and `isaec_window anm2` draws cropped layers from a real document; those layers composite into an engine-defined RGBA8 framebuffer (source-over, tint, alpha, nearest scale, pivot, clockwise rotation, clipping) before one upload per frame ([#139](https://github.com/caos-obliquo/tboi-recomp/issues/139)); the runner resolves every document spritesheet relative to that document and by resource hash, so a multi-sheet document binds each layer to its own sheet ([#145](https://github.com/caos-obliquo/tboi-recomp/issues/145)); a requested walk also plays the document's matching `Head<direction>` sibling so the player document draws body and head together ([#148](https://github.com/caos-obliquo/tboi-recomp/issues/148)); `isaec_window play` switches walk direction from arrows/WASD, pans the character inside a plain room and clamps it at the walls ([#152](https://github.com/caos-obliquo/tboi-recomp/issues/152), [#154](https://github.com/caos-obliquo/tboi-recomp/issues/154)); `Interpolated` keys blend toward the next key across their own `Delay` (rule from ANM2 oracles; easing strings unsupported). Runtime tick rate not captured ([#138](https://github.com/caos-obliquo/tboi-recomp/issues/138)) — [anm2-format.md](docs/anm2-format.md), [#124](https://github.com/caos-obliquo/tboi-recomp/issues/124), [#128](https://github.com/caos-obliquo/tboi-recomp/issues/128), [#135](https://github.com/caos-obliquo/tboi-recomp/issues/135) |
| Headless renderer (counts, draws nothing) | **done** |
| **Audio (interface, null and SDL2 backends)** | **done** — `isaec::engine::Audio` mirrors `Renderer` and is injected into `Engine`, which never creates it: stereo signed-16 output, 16 concurrent voices that refuse a 17th rather than stealing one, linear clamped volume, looping or one-shot playback, sound handles never reused. `NullAudio` counts every call and keeps the headless build valid; `SdlAudio` mixes through one platform-free `engine::AudioMixer` and plays through SDL2. The real callback is exercised by `./build/isaec_window tone 0.3 440` (`callback 13312 frames`) and, headless, by SDL's dummy driver in `tests/test_sdl_audio.cpp`; the generator writes a 440 Hz sine in memory, never game audio. No resampler yet, so a clip must match whatever rate the route opens: the `tone` route still opens 48 kHz, while the `walk` route opens the decoded clip's own rate (44100 Hz on the reference install) and plays `tear block.wav` on an enemy hit and on a pickup — one clip, both events, no mixing policy of its own. `ISAEC_WITH_AUDIO=OFF` builds without SDL audio and runs 305 cases against 313 with it. Not established: game SFX/music hooks, more than one clip, and the game's own channel policy — see [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64) |
| **Packed room lists (STB)** | **parsed and drawn** — `isaec::data::parse_rooms` reads the Rebirth/Repentance STB layout from `rooms.a` (`u32 count`; per room `u32 type`, `u32 variant`, `u8 difficulty`, `u16 nameLen`, name, `f32 weight`, stored `width-2`/`height-2`, door count, spawn count, doors `s16 x-1, s16 y-1, bool`, spawn stacks and entities); all 13 packed stage lists parse exactly except the truncated depths entry (503 claimed, 443 read), e.g. basement 572 rooms and cellar 570 consume 310,344 and 322,055 bytes exactly; `isaec_window room <rooms.a> <entry> <index>` draws floor, walls, door openings and spawn markers and prints the room metadata; 5 parser tests — see [#156](https://github.com/caos-obliquo/tboi-recomp/issues/156) |
| **Windowed renderer (SDL2 backend)** | **textured quads and both sprite blend modes** — `isaec::platform::SdlRenderer` draws a real texture with per-call tint, alpha, scale, pivot and clockwise rotation, and maps alpha/additive/multiply to `SDL_BLENDMODE_BLEND`/`ADD`/`MOD`; `engine::Framebuffer` implements the same three modes in software. A negative scale is a mirror rather than a dropped draw: `SdlRenderer` preserves the sign, clamps only the magnitude, maps it to `SDL_FLIP_HORIZONTAL`/`SDL_FLIP_VERTICAL` with the pivot measured from the flipped edge, and `Framebuffer` divides by the signed scale — zero and non-finite scales still draw nothing (#194). Destroying a texture twice is a no-op and handles are never renumbered; `update_texture` replaces pixels in place. **Pixel-verified headless** through SDL's dummy video driver in `tests/test_sdl_renderer.cpp`, including under ASan/UBSan; the null backend stays valid. Which blend mode the shipping game selects per draw is **not yet established** — see [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) |
| **Playtesting box (white-box sandbox)** | **done** — controllable room, no game data: a square entity moved by arrows/WASD or the stick of XInput-shaped pad 0 (deadzone applied in the engine layer), 60 Hz fixed-step movement in `src/engine/sandbox.cpp` clamped to the room, unit-covered in `tests/test_sandbox.cpp`; `./build/isaec_window slice`, `frames=0` plays until Esc — supersedes #67's fixed marker; see [#67](https://github.com/caos-obliquo/tboi-recomp/issues/67), [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) |
| **Room walk (M1 collision/camera)** | **done** — `isaec::engine::room_move` is SDL-free geometry plus movement: the one-cell border of a real `rooms.a` room is a wall except where a door cell sits, movement is applied x then y, a blocked axis stops at the wall face and slides on the other, the clamp is exact so one large step cannot tunnel through a wall, and `room_camera` follows the walker, clamps to the room rectangle and centres an axis smaller than the viewport; 11 tests cover wall stop, slide, corner, door passability, large-step tunnelling, zero move, and camera edges/centring; `./build/isaec_window walk <install-root> <room-index>` draws the real floor plan and a controllable walker, and loads the room list, player document and sheets, floor texture and one SFX through the asset provider ([#193](https://github.com/caos-obliquo/tboi-recomp/issues/193)); the floor and the player art are composed on top of that geometry since [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194), and phase B drives the walker from `engine::RoomGame`, so tears, one enemy, one pickup and a six-slot health bar are drawn from gameplay state and `tear block.wav` plays on an enemy hit and on a pickup. Still white box: the wall ring, the door openings, the spawn markers, props, entity art beyond the player, room transitions, and the shipping collision shape; the deterministic smoke run drives this same scene headless from a script and writes its evidence ([#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)) — see [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183) |
| **Install asset provider (M1)** | **done** — `isaec::engine::AssetProvider` is SDL-free and configured with an install root: it validates `<root>/resources/packed`, resolves archive names inside it while rejecting `/`, `\` and `..`, caches each archive after its first successful open, and finds resources by full path through `data::resource_name_hash` over the archive index, so no manifest is required (`tools/ResourceExtractor/filelist.txt` stays a diagnostics aid). Failures are typed — `install_missing`, `archive_missing`, `invalid_archive_name`, `resource_missing`, `decode_failed`, `unsupported_mode`, `malformed_asset` — and carry a message instead of a placeholder, and `read_anm2` resolves **every** declared spritesheet, with a missing sheet a hard error. `data::decode_wav` is a minimal RIFF/WAVE decoder: 16-bit PCM mono or stereo, unknown chunks skipped, while 8/24/32-bit, float, compressed, truncated and empty files are rejected. 28 tests (12 WAV, 16 provider) build synthetic temporary archives, so the unit suite never needs the game; the real-install case runs only when `ISAEC_TBOI_INSTALL` is set and is silent otherwise. Measured on the reference install — the current Steam build of **Repentance+** (appid 250900, buildid 26934614, updated 2026-11-27): `rooms.a` entry 1 = 572 rooms, player ANM2 258,304 bytes with 2 sheets, floor 468x468, and one SFX at 44.1 kHz mono, 7,196 frames; caching `afterbirthp.a` (633 MB) costs a measured peak RSS of 661,844 KB in the walk route, against the 700,000 KB working budget for that route — see [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193) |
| **Room composition (M1)** | **floor and player composed from the real art** — `isaec::engine::compose_floor` and `compose_player` (`include/isaec/engine/room_scene.hpp`, SDL-free) turn room geometry plus the parsed player document into an ordered list of `DrawCall`s. The floor is the top-left piece's floor band of `01_basement.png` — the 204x100 texel rect at (12,56) — tiled at scale 1.0 and never stretched: 5x6 = 30 tiles in a 15x9-cell 960x576 room, the last column clipped to the 144 px and the last row to the 76 px that remain, tiles outside the viewport culled. The player is body then head over the shipped document at scale 1.0 (32x32 texel crop on a 32 px entity box), every layer pivoted at the entity's feet point. A negative scale is now a **mirror** in both renderers, so the shipped `WalkLeft`/`HeadLeft` (`XScale="-100"`) draw instead of vanishing, and the suite reports **313 cases, 0 failed**. Still white box: the wall ring, the door openings and the spawn markers, plus every entity other than the player — the gameplay layer that draws tears, the enemy, the pickup and the health bar as white-box quads is the row below — [docs/playable-slice-plan.md](docs/playable-slice-plan.md), [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) |
| **Room gameplay (M1)** | **deterministic integer-tick room** — `isaec::engine::RoomGame` (`include/isaec/engine/room_game.hpp`, SDL-free) owns the player position, facing, health, the tears, one enemy, one pickup, the counters and `GamePhase{playing,dead}`; `tick(const GameInput&, const RoomGeometry&)` advances exactly one fixed 1/60 s step and returns what happened, so the state machine reads no clock, sleeps never and draws no random number, and a replayed input sequence from `reset()` produces identical state. The constants *are* the rule set: player 32 px at 240 px/s through `room_move`; a tear fires on a 15-tick cooldown at 300 px/s, radius 6 px, life 90 ticks, removed when its centre enters a wall cell (`room_is_wall`) or when it hits the enemy; the enemy is a 32 px box with 3 HP chasing at 120 px/s through `room_move`, takes 1 damage per tear, and stops moving and damaging in its death state at 0 HP; contact deals 1 half-heart and starts a 30-tick invulnerability window; the pickup disappears within 20 px and increments the counter; health is 6 half-hearts and 0 sets `GamePhase::dead`, which `reset()` clears in process with no relaunch. Placement is engine-chosen (D6): player at the interior centre derived from the parsed dimensions, enemy 2 cells right of it, pickup 2 cells below it — `rooms.a` carries no player spawn and no per-cell collision layer. 14 tests assert each rule, the reset, replay determinism and fixed-step equivalence (120 held-input ticks equal two 60-tick runs); `./build/isaec_window walk` feeds it the keyboard/pad and draws what it reports. Not real enemy AI: the enemy walks straight at the player and nothing else — [docs/playable-slice-plan.md](docs/playable-slice-plan.md), [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) |
| **Controller input (XInput-shaped)** | **done** — engine layer: four pad slots, XInput `wButtons` bit layout, signed up-positive 16-bit thumbsticks, triggers 0–255, `dwPacketNumber` bumping on change, 7849 deadzone; **SDL2 backend** (`isaec::platform::SdlGamepadSource`) — device enumeration + hot-plug rescan + both-motor rumble; **159/159 tests green**; never run against a live game — see [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) |
| **Deterministic smoke (M1)** | **merged on `main` a087d43 via PR #215** — `isaec_window smoke <install-root> <evidence-dir> [width] [height] [inject-failure]` drives the walk scene from `isaec::engine::SmokeRun` (`include/isaec/engine/smoke_run.hpp`, SDL-free) instead of from the keyboard: forced dummy video driver, **no audio device** opened, and fixed 60 Hz ticks with no clock, no sleep and no frame budget, so host speed changes how long the run takes and never what it decides (`kSmokeSeed = 0` exists only because there is no RNG to seed). Seven named checks in phase order — `player_moved`, `player_damaged`, `enemy_died`, `tear_fired_and_removed`, `pickup_collected`, `player_died`, `restart_clean` — and a rule that never fires fails **by name** at the 1200-tick cap; a run constructed over a game that is not fresh (`ticks != 0`) is refused with a `game_is_fresh` failure rather than passing on damage it did not cause. Writes `<evidence-dir>/smoke.jsonl` (one header, one line per check, one result) and `<evidence-dir>/smoke.bmp` (the frame read back from the renderer between the last draw and `present()`), and exits 0 only when every check passed **and** both files were written. Measured on the reference install: exit 0, seven `smoke     PASS` lines, `result    smoke passed ticks 410`; an injected `enemy_died` exits 1 and names it. Ten install-free tests (`tests/test_smoke_run.cpp`). Not a pixel or behavioural parity claim: one frame of evidence, no gamepad hardware, no player-facing replay, no GPU-timing assertion — see [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) |
| **Playable slice (M1)** | **parked clean-room baseline** — collision/camera ([#183](https://github.com/caos-obliquo/tboi-recomp/issues/183)) and the install asset provider ([#193](https://github.com/caos-obliquo/tboi-recomp/issues/193), merged on main fa5bfd0) are implemented, room composition phase A ([#194](https://github.com/caos-obliquo/tboi-recomp/issues/194)) composes the real floor and player art, merged on main 3276278, and phase B adds the deterministic `engine::RoomGame` layer: tears, one enemy, one pickup, six half-hearts of health, death/restart in process and one SFX trigger; plan: [one real room](docs/playable-slice-plan.md), tracked in [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192). Still open: the white-box wall ring/door openings/spawn markers. Not a floor, menu, save system, or mod host |
| **Closure bodies located** | **911 distinct bodies** of 1064 call sites — accounting complete |
| **Closure bodies decompiled** | **911 / 911**, 0 failures, classified into 11 shapes |
| **Property-accessor ABI** | **recovered** — [§14](docs/binding-surface-findings.md) |
| **Lua binding index space** | **patched Lua identified** — [§14.6](docs/binding-surface-findings.md) |
| **Closure bodies named** | **911 / 911** — every closure body carries a name ([§15](docs/binding-surface-findings.md)) |
| **Closures attributed to a class** | **2012 records over 64 classes** (+ 3 global namespaces) — 1538 (class, property) pairs ([§16](docs/binding-surface-findings.md)) |
| → method / property / metamethod split | **method 1026 · property 861 · metamethod 125** — read off the helper that performs each registration ([§16.5](docs/binding-surface-findings.md)) |
| **Body shape census** | **911 bodies measured** — `argc` bound 0…8 (52 unmeasured), `returns` 0 → 359 · 1 → 534 · unknown → 18 ([§17](docs/binding-surface-findings.md)) |
| **Generated binding surface** | **64 classes + 3 namespaces, 1003 methods + 461 properties** — generated from the code-derived table, all trampolines |
| **Implemented classes** | **`Vector`** — 15 methods plus the class-table `FromAngle`, the `X`/`Y` properties and 6 metamethods (`__add`, `__sub`, `__mul`, `__div`, `__unm`, `__tostring`); the 22 native function bodies are translated from the reference binary, `Clamp`/`Clamped` and the arithmetic operand rules included ([§18](docs/binding-surface-findings.md)). **`Color`** — the 7 colour properties, 5 methods (`Reset`, `SetTint`, `SetColorize`, `SetOffset`, the undocumented `Lerp`) and `__mul`, from their native functions; the colorize block at offsets 16..28 is named ([§19](docs/binding-surface-findings.md)). **`RNG`** — the five methods (`GetSeed`, `SetSeed`, `RandomInt`, `RandomFloat`, `Next`) translated from their native functions, with the callable class table and 16-byte xorshift state; implementation and tests are green, the numeric oracle is still open ([§25](docs/binding-surface-findings.md)). **`BitSet128`** — the two methods (`Get`, `Set`), six bitwise/equality metamethods and the callable `BitSet128(low, high)` constructor, all translated from their native functions over the four-word payload; implementation and tests are fully static and green ([§26](docs/binding-surface-findings.md)). **`PosVel`** — the `Position` and `Velocity` properties, with the game's own field offsets ([§20](docs/binding-surface-findings.md)). **45 field classes** — every class whose properties are plain fields, generated from the measured layout: 327 field entries with the game's own offsets, types and widths (including the 17 string fields), `ActiveItemDesc`, `KColor`, `Entity`, `ProjectileParams`, `TearParams`, `Sprite` and 37 more ([§24](docs/binding-surface-findings.md)) |
| **Field layout cross-check** | **105 recovered field offsets confirmed** against the Repentogon `.zhl` layouts — 11 under another name, 3 moved; **187 method names confirmed** ([§21](docs/binding-surface-findings.md)) |
| Field layout | **21 classes with a complete layout**, 434 fields with an offset and a type (174 int, 104 float, 48 bool, 75 object) — **44 of the classes are implemented** as plain field objects, with 310 plain fields ([§24](docs/binding-surface-findings.md)) |
| **Closure bodies implemented** | **0 / 911 closure bodies translated** — the closures are glue; 372 Lua members are implemented overall, including 42 native methods behind them (22 `Vector`, 6 `Color`, 5 `RNG`, 9 `BitSet128`) |
| **Packed archive (`ARCH000`) container** | **container solved**; modes `0x00`, `0x01` (LZW from the natives) and `0x02` chunked implemented |
| → `ARCH000` payload codec | **mode 0x02 mostly decoded** — stored records copy at `offset + 9` (378/378 PNGs valid), chunked entries inflate chunk-by-chunk with a `0x400` verbatim arm (1155 `repentance.a` entries, 203/203 PNGs valid); 18,128 of the 24,612 mode 0x02 entries across all 22 archives fail explicitly instead of returning noise (2,647 of them in `repentance.a`, and every one of those 2,647 was measured to contain a `0x400` chunk); `tests/test_archive.cpp` runs a real-archive check when `ISAEC_TBOI_ARCHIVE` is set — see [#2](https://github.com/caos-obliquo/tboi-recomp/issues/2), [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) |
| → `ARCH000` 64-bit name hash | **not started** — see [#1](https://github.com/caos-obliquo/tboi-recomp/issues/1) |
| **GPU rendering (`Renderer` backends)** | **textured quads, tint, alpha and blend modes implemented and pixel-tested** — `SdlRenderer` draws real textures with per-call tint, alpha, scale, pivot and clockwise rotation and maps `BlendMode::{alpha,additive,multiply}` to SDL `BLEND`/`ADD`/`MOD`; a negative scale mirrors the quad in both backends instead of being dropped, which is what the shipped player's left-facing layers need ([#194](https://github.com/caos-obliquo/tboi-recomp/issues/194)); `NullRenderer` stays valid for headless CI; texture lifetime is covered (double destroy, bad handles, no reuse, `update_texture` keeps the handle). The suite reports 313 cases, 0 failed in both normal and local ASan/UBSan builds. Not established: which blend mode the shipping game selects per draw (named probe on [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5)); bilinear filtering, palettes, shaders and GPU rounding are unmodelled |
| Graphics/performance epic | **scoped, not started** — see [#19](https://github.com/caos-obliquo/tboi-recomp/issues/19) |
| **Class coverage** | 64 classes + 3 global namespaces, every name code-derived |
| **Repentance+ (2024 co-op update) API** | **not examined at all** — see [#6](https://github.com/caos-obliquo/tboi-recomp/issues/6) |

Every recovered member resolves to a `not_implemented_trampoline` unless it is
one of the 372 implemented members: 327 generated field entries, 15 `Vector`
methods, `Vector.FromAngle`, 6 `Vector` metamethods, 5 `Color` methods,
`Color.__mul`, 5 `RNG` methods, the `RNG` constructor, 2 `BitSet128` methods,
6 `BitSet128` metamethods, the `BitSet128` constructor, and the 2 `PosVel`
properties. That is the honest state: the
*names* are recovered, the *dispatch* works, the *bodies* are read, and the
`Vector`/`Color`/`RNG` arithmetic is translated — and almost nothing else does
anything yet.

The last three rows of the "located / decompiled / named / implemented" block are
four different states and are deliberately not collapsed. **An address is not an
implementation**, and a decompiled body is not a named one.

---

## What "located" means, and what it does not

The **911** addresses come from walking forward from each of the 1064
`lua_pushcclosure` call sites and reading the argument shape, which is fixed:
`push <nupvalues>`, `push <fn>`, optional upvalue setup, `push L`, `call`. The
accounting closes exactly — 911 distinct bodies over 1064 call sites, every one
of them named.

That last sentence is new, and the previous version of this file was wrong
about it. The earlier count of **441** was not a count of bodies: it was the
number of bodies an earlier probe could *reach*, because that probe walked
**backwards** from the call site and so landed on the previous registration's
literal — usually a class-name lookup key rather than the closure's own name.
451 of its 524 names were wrong, and the difference is now written up, with the
disproof, in [`docs/binding-surface-findings.md` §15](docs/binding-surface-findings.md).

all 911 have been decompiled, with kuna standalone at 1.3 s per body
against Ghidra's 607 s on the same address. Every one falls into one of 11
recognised shapes, and the property-accessor mechanism is now written out in
full — including the instruction-level disassembly and the PE import directory
that back it. See [`docs/binding-surface-findings.md` §14](docs/binding-surface-findings.md).

Three numbers are easy to read as more than they are:

- The **45** class-named bodies are that class's `__gc` closure — a
  destructor — not a type constructor. Counting them as recovered methods
  would overstate the surface.
- The **417** metatable-key bodies are property accessors, so they map onto the
  *field* layer rather than the method layer.
- A **name** is not a **signature**. Every closure now has a name *and* a
  class ([§16](docs/binding-surface-findings.md)) — 64 classes, 1538
  (class, property) pairs, split method / property / metamethod — but what a
  property returns is still open
  ([#3](https://github.com/caos-obliquo/tboi-recomp/issues/3)).

The 655 figure this project has tracked since the beginning is a count of
recovered *names*, and it was never shown to equal a count of *bodies*. It is
now known not to.

---

## Build

Requires CMake ≥ 3.16 and a C++17 compiler. Lua 5.3.6 is vendored, so no
system Lua is needed. libpng is required unless you pass `-DISAEC_WITH_PNG=OFF`.

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo
cmake --build build -j$(nproc)
ctest --test-dir build --output-on-failure
```

Deterministic smoke run against a real install (requires a reference install,
so it is not run in normal CI):

```sh
./build/isaec_window smoke <install-root> <evidence-dir> [width] [height] [inject-failure]
```

It drives the walk scene headless from a fixed script and writes
`<evidence-dir>/smoke.jsonl` (one header, one line per check, one result) and
`<evidence-dir>/smoke.bmp` (the frame read back from the renderer before
`present()`). It exits 0 only when all seven named checks pass and both files
were written, and nonzero naming the failed check otherwise; `inject-failure`
forces a named check to fail. It proves only those seven checks and the one
recorded frame — not pixel or behavioural parity, gamepad hardware, or
GPU timing.

Null-renderer engine bootstrap probe (not the smoke test; defaults
`frames=600`, `1280x720`):

```sh
./build/isaec_headless <install-root> [frames] [width] [height]
```

It mounts the data source, runs the fixed frame budget on the null renderer
and audio stub, and prints backend, data, viewport, frame/elapsed/draw counts
and live resources; it does not drive the smoke checks or write evidence.

Playtesting box (no game data needed):

```sh
./build/isaec_window slice [width] [height] [frames]   # defaults 1280 720 300
./build/isaec_window slice 1280 720 0                   # 0 = play until Esc
```

Real player document, walked with the keyboard (needs the game's archives, not
the game running):

```sh
GAME="$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth"
./build/isaec_window play "$GAME/resources/packed/afterbirthp.a" 99 302 WalkDown 0 1280 720 "$GAME/resources/packed/graphics.a"
```

Arrows/WASD switch `Walk<direction>` and the matching `Head<direction>` track,
the character pans at 220 px/s inside a plain room (floor and four walls) and
is clamped so it stops at each wall; the summary reports `position` in room
pixels, Esc quits, fixed 60 Hz. Animation is the ANM2 data; the room is
white-box geometry, not a game stage, and there is no camera, collision shape
or gamepad in this route yet
([#152](https://github.com/caos-obliquo/tboi-recomp/issues/152),
[#154](https://github.com/caos-obliquo/tboi-recomp/issues/154)).

Real room data from the packed STB lists (needs the game's archives, not the
game running):

```sh
./build/isaec_window room "$GAME/resources/packed/rooms.a" 1 0 300 1280 720
```

Entry 1 is the basement list (572 rooms); the third argument is the room index.
The route prints the room's name, type, variant, difficulty and grid size, then
draws the 15x9 floor plan with walls, door openings and entity-spawn markers
([#156](https://github.com/caos-obliquo/tboi-recomp/issues/156)). Tiles, props
and entity types are not decoded yet; this is the real room geometry, not a
playable stage.

Walk the same real room with collision, a following camera, and the M1 assets
loaded from the install:

```sh
GAME="$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth"
./build/isaec_window walk "$GAME" 0 300 1280 720
```

The first argument is the install root — the directory that contains
`resources/packed` — and there is no hardcoded Steam path anywhere in the engine.
The optional arguments are room index (default `0`), frames (default `300`, `0`
plays until Esc) and width/height (default `1280x720`). The route loads the
basement list (`rooms.a` entry 1), the player document
`resources/gfx/001.000_player.anm2` with both declared sheets, the basement floor
`resources/gfx/backdrop/01_basement.png` and `resources/sfx/tear block.wav`
through `isaec::engine::AssetProvider`, and prints `install`, `rooms`, `player`,
`floor` and `sfx` evidence lines, then `audio`, the room summary, `gameplay`,
`tears` and `scene`. A missing install,
missing archive, missing resource or unsupported codec mode exits `1` with a
typed error as its first line. The room's real width, height and door cells come
from `rooms.a`; the floor is tiled from the real backdrop and the player body+head
come from the shipped ANM2, both at 1:1. The gameplay layer is
`isaec::engine::RoomGame` — a deterministic integer-tick state machine with no
clock and no RNG — and the loop only feeds it input and draws what it reports:
arrows/WASD or the stick of pad 0 move the player at 240 px/s in a fixed 60 Hz
step, Space/Z or pad A fire tears (15-tick cooldown, 300 px/s, 6 px radius, 90-tick
life), one 32 px enemy with 3 HP chases at 120 px/s and dies to three tears, one
pickup disappears within 20 px, contact costs 1 of 6 half-hearts with a 30-tick
invulnerability window, health 0 ends the run, and R or pad Start restarts it in
process. `tear block.wav` is decoded and **played** on an enemy hit and on a
pickup (one clip, both events) at its own 44100 Hz, and a refused audio device is
a logged no-op rather than a crash.
Movement is applied one axis at a time: a blocked axis stops at the wall face and
slides along the other, and the exact clamp means a large step cannot tunnel
through a wall. In the parked clean-room baseline, door cells were passable but
lead nowhere — room transitions were parked M2. The camera follows the player,
clamps to the room rectangle and centres
an axis that is smaller than the viewport; the summary prints the final
`position`, `camera` and a `result` line with ticks, phase, health, enemy state,
pickups, tears fired, hits and damage taken (see
[#183](https://github.com/caos-obliquo/tboi-recomp/issues/183)). Still white box
in the parked baseline:
the wall ring, the door openings, the spawn markers, and the enemy box, pickup,
tears and health bar the gameplay layer draws. The deterministic smoke run that
makes those numbers an evidence artifact is implemented as
`isaec_window smoke <install-root> <evidence-dir>` on
`main` (merged via PR #215, commit a087d43) for
[#195](https://github.com/caos-obliquo/tboi-recomp/issues/195), and the enemy is
engine-chosen and not real AI, which is what
[#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) delivered and what
it did not.

The unit suite builds its own synthetic archives and never touches the game. The
real-install case is opt-in:

```sh
ISAEC_TBOI_INSTALL="$GAME" ./build/tests/isaec_tests
```

It is skipped silently when `ISAEC_TBOI_INSTALL` is unset, and fails loudly when
the variable is set but does not name a usable install
([#193](https://github.com/caos-obliquo/tboi-recomp/issues/193)).

Draws a white-box room (floor, walls) with a controllable marker square —
arrows/WASD or the stick of XInput-shaped pad 0 moves it (pad Y flipped to
screen convention, the engine's 7849 deadzone applies). Movement math lives in
`src/engine/sandbox.cpp` and is unit-tested in `tests/test_sandbox.cpp`. Paces
via `steady_clock` with vsync, Esc or window close quits cleanly. Measured
pacing ≈ 60 Hz (est 59.75 Hz windowed; ~57 Hz under `SDL_VIDEODRIVER=dummy`,
2026-11-17). It proves the Renderer abstraction end to end — it is
not the game and draws no Isaac assets. The backend itself now renders textured
quads with the three engine blend modes and is pixel-tested
([#5](https://github.com/caos-obliquo/tboi-recomp/issues/5)); in the parked
clean-room path, general asset-backed gameplay outside the M1 routes still needs
the ARCH000 runtime path (#1/#2).

Cross-compiling for Android (requires the NDK). The NDK sysroot ships zlib but
no libpng, so the configure step fetches a pinned libpng and builds it static
for arm64-v8a; nothing host-side is linked into the target. CI asserts the
resulting library and our own objects are AArch64.

The windowed room runner is also packaged as an arm64 debug APK. `android/` is a
minimal Gradle project whose Activity is SDL2's `SDLActivity`; `libmain.so`
calls the same `isaec_window_main` entry point as the desktop binary and
resolves a user-supplied install root at startup, checking
`SDL_AndroidGetExternalStoragePath() + "/isaec-install"` and then
`SDL_AndroidGetInternalStoragePath() + "/isaec-install"`. The conventional
install root is therefore
`/sdcard/Android/data/org.caos.isaec/files/isaec-install`, holding
`resources/packed/{rooms.a,afterbirthp.a,graphics.a,sfx.a}`; no storage
permission is required. With a valid `resources/packed` directory, a `SMOKE`
marker runs `smoke <root> <storage_base>/isaec-evidence 1280 720` (evidence
beside the install, e.g.
`/sdcard/Android/data/org.caos.isaec/files/isaec-evidence`), otherwise it runs
`walk <root> 0 0 1280 720` (play until closed). A present-but-invalid
`resources/packed` still dispatches `walk` so the run exits 1 with the typed
asset error instead of falling back; only a missing install logs the missing
root and falls back to the white-box `slice 1280 720`. No game bytes are
embedded in the APK — supply the install yourself:

```sh
adb push <local-install> /sdcard/Android/data/org.caos.isaec/files/isaec-install
# if adb push to app-specific storage is blocked:
adb shell run-as org.caos.isaec cp -r <staged-path> files/isaec-install
```

The `android-apk` CI job fetches pinned SDL2 and Gradle, builds with the NDK,
verifies `lib/arm64-v8a/libmain.so` and `libSDL2.so` are inside the APK, and
uploads it as the `isaec-android-debug` artifact.

**16 KB page compatibility (#219).** Android 15+ devices with 16 KB pages reject
ELF shared libraries whose LOAD segments are not aligned to `0x4000`. On a
Motorola Android 17 device (SDK 37, arm64-v8a, 16 KB pages) the pre-fix APK
showed a `PageSizeMismatchDialog` naming `libSDL2.so` and `libmain.so`; the
owner's `readelf` on [#219](https://github.com/caos-obliquo/tboi-recomp/issues/219)
measured LOAD segment `Align 0x1000` for both `lib/arm64-v8a/libmain.so` and
`libSDL2.so`. The fix (`fix/219-android-16kb-alignment`, PR #221):

- `CMakeLists.txt` adds
  `add_link_options(-Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384)`
  inside `if(ANDROID)` before `FetchContent_MakeAvailable(SDL2)`, so both
  `libSDL2.so` and `libmain.so` inherit 16 KB LOAD alignment;
- CI makes `readelf -lW` LOAD `Align >= 0x4000` mandatory for both libraries in
  `android-arm64` (after Build) and in `android-apk` (extracting
  `lib/arm64-v8a/libmain.so` and `libSDL2.so` from the built APK and running
  the same check);
- AGP stays 8.5.2; no downgrade.

Also observed during the #217 device test: the install root was found at the
internal path `/data/data/org.caos.isaec/files/isaec-install/resources/packed`
(the external app-specific directory was not readable in that test).

Verified on device 2026-12-19 (Motorola Signature, Android 17 / SDK 37,
arm64-v8a, device serial redacted): the APK from green `main` CI run 50452349069
(`main` `6bf9f79`, artifact `isaec-android-debug`, 4,368,475 bytes, sha256
`91d42eaf4f2c9cb0ad27e861d6a2d3bffd57af959fc5f98caebfd59903900604`) was
freshly installed after uninstalling the old differently-signed debug build (old
internal install root backed up first and restored). With the install root at
the internal path holding `afterbirthp.a`, `graphics.a`, `rooms.a`, `sfx.a`,
launching `org.caos.isaec/.MainActivity` logged
`12-19 04:10:30.377 23015 23078 I SDL/APP : isaec: install root /data/data/org.caos.isaec/files/isaec-install found; running walk`.
No `PageSizeMismatchDialog` or 16 KB alignment error appeared: `dumpsys window`
shows only the `MainActivity` app window focused, and logcat grep for
`PageSizeMismatch|16 KB|16KB|not aligned|IsntCompatible` was empty. The
screenshot `.swarm/device-backup/retest-219.png` (69,986 bytes) shows the M1
room rendered (floor, walls/door openings, player, yellow pickup, health pips).
For this parked clean-room baseline, touch controls (#65) were not implemented,
the GameSir X5 Lite pad was not specifically tested, rotation was unverified, and
the M2 shell remained future work.

```sh
cmake -S . -B build-android \
  -DCMAKE_TOOLCHAIN_FILE=cmake/toolchain-android-arm64.cmake \
  -DANDROID_NDK=$ANDROID_NDK_HOME
```

CI builds on Linux (gcc and clang) and macOS, configures against the Android NDK,
packages the debug APK, and additionally gates on `-Werror`, ASan+UBSan, spec
freshness, and the binding extractor's self-check.

---

## Layout

```
include/isaec/
  api/binding.hpp          class registry, inheritance, property model
  api/registry.hpp         declarative ApiSpec -> Binding, missing-symbol table
  api/generated/           codegen output, do not edit
  data/source.hpp          DataSource: one interface over directories
  data/image.hpp           decoded RGBA raster; the one place PNG is spoken
  data/collection.hpp      ordered string-keyed collection
  engine/engine.hpp        mount / start / tick / stop
  engine/renderer.hpp      Renderer: pure virtual, platform fills it in
  engine/clock.hpp         SteadyClock
  platform/                null_renderer (headless), sdl_renderer, slice scene in sdl_main.cpp
src/                       implementations
tools/                     research + codegen scripts; see tools/README.md
  inspect-archive.py       ARCH000 reader; asserts the index arithmetic
  disasm.py                objdump-backed aligned instruction stream
  probe_closures.py        name -> closure body, anchored on the call site
  decompile_corpus.py      resumable batch decompiler for the 911 bodies
docs/                      measured findings; see docs/binding-surface-findings.md
bindings/                  recovered surface + generated spec
tests/                     313 cases with PNG, ctest
third_party/lua-5.3.6/    vendored, checksum in third_party/CMakeLists.txt
```

Lua is pinned to **5.3** and must stay that way — Isaac's interpreter is Lua 5.3.
5.4, 5.5, and LuaJIT are all wrong. Do not replace this with
`find_package(Lua)`.

Namespace is `isaec`, not `isaac`, deliberately, so nothing here reads as an
official Nicalis artifact.

---

## Open work (parked clean-room backlog)

Work is issue-driven; [`AGENTS.md` §1](AGENTS.md) defines the loop. The
[first playable slice](docs/playable-slice-plan.md) (#192) covered the parked
clean-room blockers. The active direction is the private/local
static-recompilation plan in
[`docs/static-recomp-plan.md`](docs/static-recomp-plan.md). The table below is
retained as historical/reference; no row is the active queue.

| # | What | State |
|---|---|---|
| [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) | First playable slice (epic) | **parked clean-room backlog** — plan/docs merged; M1 baseline landed with #183 |
| [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183) | Per-axis wall collision and clamped camera | **resolved** — landed on `main` via #199; implemented and tested |
| [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193) | Runtime asset provider | **merged on `main` fa5bfd0** — M1 |
| [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) | Compose the first playable room | **phase A merged on `main` 3276278; phase B merged on `main` 1234909** — M1 |
| [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) | Deterministic smoke harness | **merged on `main` a087d43 via PR #215** — M1 |
| [#196](https://github.com/caos-obliquo/tboi-recomp/issues/196) | Content-blocklist CI | **open — parked clean-room backlog** (M0) |
| [#1](https://github.com/caos-obliquo/tboi-recomp/issues/1) | Locate the runtime archive loader | **blocked** — enumeration ruled out; approach exhausted |
| [#2](https://github.com/caos-obliquo/tboi-recomp/issues/2) | `ARCH000` payload codec | **partially advanced** — mode 0x02 chunk framing recovered; 1533/4180 entries decode (581 PNGs, all valid); 2647-entry third arm open |
| [#3](https://github.com/caos-obliquo/tboi-recomp/issues/3) | Recover bodies and signatures | **partially advanced** — 911/911 decompiled, shape census done; 372 Lua members implemented, **0 of 911 closure bodies translated** |
| [#4](https://github.com/caos-obliquo/tboi-recomp/issues/4) | Per-class attribution | **largely resolved** — 64 classes + 3 namespaces, code-derived; hierarchy not recoverable |
| [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) | Real GPU renderer | **implemented backend** — textured quads and blend modes pixel-tested; shipping blend selection unprobed |
| [#6](https://github.com/caos-obliquo/tboi-recomp/issues/6) | Repentance+ API surface | **partially advanced** |
| [#7](https://github.com/caos-obliquo/tboi-recomp/issues/7) | Purge HUD/Isaac contamination | **resolved** — the code-derived surface replaces the contaminated one |
| [#12](https://github.com/caos-obliquo/tboi-recomp/issues/12) | Name the patched-Lua anchored value | **open** — the last gap in the ABI |
| [#16](https://github.com/caos-obliquo/tboi-recomp/issues/16) | Cross-built libpng for Android | **resolved** — static arm64 libpng fetched at configure; CI reads `e_machine` from the archive and requires `b700` |
| [#17](https://github.com/caos-obliquo/tboi-recomp/issues/17) | Name the 372 anonymous bodies | **resolved** — all 911 bodies are named and class-attributed |
| [#18](https://github.com/caos-obliquo/tboi-recomp/issues/18) | `macos-arm64` never dispatches | **resolved** — the required context was removed, the job is gone |
| [#19](https://github.com/caos-obliquo/tboi-recomp/issues/19) | Graphics + performance epic | **scoped, not started** |
| [#20](https://github.com/caos-obliquo/tboi-recomp/issues/20) | Cross-check the 372 anonymous bodies against REPENTOGON | **open** — highest-leverage item on the board |
| [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) | Mode `0x01` LZW decoder | **resolved** — C++ ported from the natives; `config.a` 24/24 and `fonts.a` 10/10 at exact size, `rooms.a` 12/13 with one explicit short decode |
| [#107](https://github.com/caos-obliquo/tboi-recomp/issues/107) | Game-side oracle for LZW parity | **done** — `tools/check_lzw_oracle.py` compares every entry of a user-supplied archive against the Python reference; 24/24 on `config.a`, exit 0, and the reverted #52 defect makes it fail; no game bytes committed |

---

## Documentation

| Document | What it is authoritative for |
|---|---|
| [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md) | **active direction** — public-safe private/local static-recompilation plan and boundary |
| [`docs/binding-surface-findings.md`](docs/binding-surface-findings.md) | **addresses, counts, and the accessor ABI** — the source of truth |
| [`docs/arch000-format.md`](docs/arch000-format.md) | container format claims only |
| [`docs/HANDOFF.md`](docs/HANDOFF.md) | parked clean-room technical ledger: what was in flight, blocked, or a dead end |
| [`docs/rea-toolchain.md`](docs/rea-toolchain.md) | the reverse-engineering toolchain and its traps |
| [`docs/playable-slice-plan.md`](docs/playable-slice-plan.md) | **parked/superseded** clean-room historical plan (M1 criteria and order) |
| [`docs/roadmap.md`](docs/roadmap.md) | **parked** clean-room phase history, references and what each skips |
| [`docs/handoff.md`](docs/handoff.md) | archived 2026-11-17 snapshot — superseded by [`docs/HANDOFF.md`](docs/HANDOFF.md) |
| [`docs/reimplementation-references.md`](docs/reimplementation-references.md) | what was borrowed from other recompilations, and what was rejected |
| [`tools/README.md`](tools/README.md) | what each tool does, and what it does *not* establish |
| [`AGENTS.md`](AGENTS.md) | working rules |

`tools/inspect-archive.py` parses and validates any Isaac archive today. It
refuses to print a table for input whose index arithmetic does not close, so a
wrong reading of the format fails loudly instead of producing confident garbage.

---

## Credits

* The Binding of Isaac was created by Edmund McMillen and published by Nicalis.
  This project is an independent reimplementation and is not endorsed by either.
* Method names and structural observations were recovered by the maintainer
  from a copy of the game they own, using their own tooling. No game code or
  assets are redistributed here.
* Inspired by the OpenMW and OpenTTD model of shipping an engine that reads a
  user's own game install.
* [`repentogxm`](https://github.com/0xl0cal/repentogxm),
  [`skate3recomp`](https://github.com/mchughalex/skate3recomp),
  [`ReSkate`](https://github.com/Dingo-Shenanigans/ReSkate) and
  [`the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)
  are unrelated projects by other authors. No Nicalis-derived code from any of
  them is used here; `the-browsing-of-isaac`'s own original host/platform
  code may be adapted with attribution under GPL-3.0-only.
* Interface facts learned from other projects are **verified against this
  project's own binary** before being recorded, and disagreements are reported
  rather than averaged away.
