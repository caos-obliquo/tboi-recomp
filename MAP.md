# MAP — repo map: parked clean-room engine vs reusable public pieces

**Pivot (2026-12-19):** the active direction is a **private/local, BO2-mac-style
static recompilation** of the owner's own Steam `isaac-ng.exe` to Android arm64;
see [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md). The clean-room
engine described here is **parked as fallback/reference**, and its playable
slice is historical. The public repository remains GPL-3.0-only clean-room: no
game code, assets, lifted IR, or recompiled output may enter it.

Plain-English map of the binary this project targets, the runtime stack it uses,
and which parts this tree already has. Every number here was measured; the
authoritative details live in the linked docs. Addresses are deliberately kept
in [`docs/binding-surface-findings.md`](docs/binding-surface-findings.md) and the
format docs, not duplicated here.

## Parked vs reusable

| kind | what it covers | status |
|---|---|---|
| **Parked clean-room engine** | binding registry/codegen, `Vector`/`Color`/`RNG`/`BitSet128`/field classes, `ARCH000`/ANM2/room loaders, framebuffer + SDL renderer, audio, XInput-shaped input, `RoomGame`, smoke harness, Android APK routes | fallback/reference; not the active direction |
| **Reusable public knowledge and tooling** | measured binary/format facts (`docs/arch000-format.md`, `docs/anm2-format.md`, `docs/binding-surface-findings.md`, `docs/rea-toolchain.md`), archive/disassembly/probe tools in `tools/`, reference notes in `docs/reimplementation-references.md` | usable as clean-room reference for the private plan; still contains no Nicalis bits |
| **Active private/local work** | static-recompilation lifter, runtime shims, lifted/recompiled output, differential oracle | not in this public repository — see [`docs/static-recomp-plan.md`](docs/static-recomp-plan.md) |

## The binary

| property | measured value |
|---|---|
| file | `isaac-ng.exe`, v1.9.7.17.J460 |
| size | 9,539,592 bytes |
| sha256 (artifact measured this session) | `c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a` |
| architecture | 32-bit x86 PE (i386), native machine code |
| toolchain | MSVC (`MSVCP140.dll`, `VCRUNTIME140.dll`) |
| functions | 4,236 (kuna; [`docs/rea-toolchain.md`](docs/rea-toolchain.md)) |
| `.text` | 0x739014 bytes (~7.57 MB) |
| `.rdata` / `.data` | 0xe4b20 / 0x6ac00 |

The older sha256 quoted in `docs/arch000-format.md` §9 (`3bdfc8…`) is a previous
artifact; the reader path documented in §9.7–§9.9 was re-read on `c8337b…`.

## Difficulty class

This is the hard case from the "Decompile Games with AI" workflow: C++ compiled
to machine code with no symbols, not C#/Java/Unity. There is no IL to decompile
and no engine scene format to reuse. The advantage is that the game's gameplay
is Lua and the data formats are already cracked, so the native surface is a
bounded set of systems rather than an unknown engine.

## Runtime stack (from imports, `objdump -p`)

| layer | evidence | consequence |
|---|---|---|
| rendering | `OPENGL32.dll` | original is an OpenGL renderer, not Direct3D/SDL |
| audio | `OpenAL32.dll` | audio is OpenAL, not SDL_mixer/DirectSound |
| gameplay scripting | `Lua5.3.3r.dll` | gameplay runs on patched Lua 5.3 (see below) |
| platform services | `steam_api`, `EOSSDK-Win32-Shipping`, `libcurl` | achievements/cloud/EOS and networking sit outside gameplay |
| OS surface | `USER32`, `GDI32`, `SHELL32`, `ole32`, `WINMM`, `ADVAPI32`, `bcrypt` | windows, dialogs, timers, crypto/IPC |
| C runtime | `api-ms-win-crt-*`, `MSVCP140`, `VCRUNTIME140` | standard C/C++ library, no game logic |

The shipped Lua is **patched**, not stock 5.3: its index space is extended below
a sentinel for a hidden per-frame array (`docs/binding-surface-findings.md`
§14.6). Replacing it with stock Lua would change observable semantics.

## The original frame loop (measured)

Disassembly of the shipped PE gives a concrete entry chain, not a guess:

- PE entry `0xd25310` -> `0xd25390` -> `main` at `0x9466d0`.
- `main` first calls `0x9c0c70`, a startup routine that clears three 0x400 globals,
  resolves the user profile via `userenv`, and initialises logging and process state.
- It scans `argv` for `--localhost_match`, then resolves the log path (`0xa7f6b0`),
  sets the window procedure pointer `dat_c834d4 = 0x946460`, calls `CoInitialize`,
  `0xa37430(0x946480)` and the pre-loop initialiser `0x9c1760`.
- The frame loop then runs: time via `0xa40530` (`QueryPerformanceCounter`) and
  `0xb116d0`; an FPS gate compares against `dat_bcf7c8`/`dat_bcf790` and either
  spins in `0xa40530` or calls `Sleep`.
- Every iteration calls `0x9c2e40` (`SteamAPI_RunCallbacks`, then `0xa92040` and
  `0x96aa20(1)`), then the large per-frame routine `0x96b300`; optionally
  `0x86f320`; then pumps the window queue with `0xa8a2b0(0x10001)`.
- A window-state check (`dat_c9fa0c`, `+0x1c == 1`) leaves the loop; the exit path
  calls `0x9c2e70` (prints `Isaac is shutting down...`), `timeEndPeriod`,
  `SteamAPI_Shutdown` and `CoUninitialize`.

OpenGL entry points are resolved dynamically through `wglGetProcAddress`
(`OPENGL32.dll` imports only that symbol, and a `.rdata` name table contains the
`gl*` names), so a per-function rendering count cannot be read from import xrefs.
`0x96b300` is measured as the one large per-frame routine, but the map does not
yet split its update and draw halves.

The entity update entry is `0x419b90`: it walks the entity arrays, dispatches
each entity's vtable slot `+0x8`, and its guard string `EntityList: e_update is
empty!` sits at `0xb3e8d8`. `0x41cfe0` logs entity teleports. 163 distinct
functions reference `Entity`/`Player`/`Room` string literals, which is the first
measured gameplay-adjacent set; it is a lower bound, not a subsystem total.
Caller attribution is not yet reliable because kuna's function ranges overshoot
(call sites `0x83a351`/`0x83ad5c` resolve inside a claimed 137 KB `0x81e1c8`),
so the next step is to recover the real boundaries with `tools/disasm.py`.

## Subsystems

| subsystem | what it is | state in this tree |
|---|---|---|
| **Resource containers** | `ARCH000` archives: 20-byte index, mode 0x00 assets, 0x01 LZW, 0x02 chunked | reader and decoder implemented; mode 0x02 has one unresolved arm (see `docs/arch000-format.md` §9–§10) |
| **ANM2 animations** | XML sprite documents: sheets, layers, nulls, frame timelines, triggers | parser + playback done: 4,104/4,104 documents, 345,497 root+layer frames (`docs/anm2-format.md`) |
| **Rendering** | OpenGL layered 2D sprites, per-layer transform/tint/alpha/blend | engine framebuffer + SDL2 and null backends; blend modes alpha/additive/multiply; OpenGL path not built |
| **Gameplay scripting** | Lua 5.3.3 state, custom metatable binding surface, 655 native methods | binding model + generated surface + 372 implemented members; no game loop drives them yet |
| **Frame/tick** | one animation frame per update tick; `Info@Fps` ignored; main loop measured at `0x9466d0` with per-frame `0x96b300` | rule proven statically; runtime tick rate not captured (#138) |
| **Entity update** | `0x419b90` walks entity arrays and calls each entity's vtable `+0x8`; `0x41cfe0` logs teleports; 163 functions xref `Entity`/`Player`/`Room` strings | none: no entity/room model in the tree |
| **Input** | original path unmapped; XInput-shaped controller state exists in the engine | SDL2 gamepad backend and engine input model done; not wired to a game |
| **Audio** | OpenAL in the original | injected `Audio` interface with null and SDL2 backends landed; original OpenAL calls not hooked (#64) |
| **Menus / save / rooms** | original structure partly mapped | rooms parsed/drawn from `rooms.a`; menus and save not started |
| **Platform targets** | Linux x86_64 and Android arm64 | parked baseline: Linux builds/tests/visible slice; Android CI + APK, install-root walk route verified on device 2026-12-19 |

## What the parked clean-room slice still lacked (historical)

When the clean-room path was parked, the tree could load real assets, play a
real ANM2 document (body and head), and present it through an engine-owned
framebuffer. It could not run the game: there was no update loop that owned
rooms, entities, collision, and save state (the M1 `RoomGame` is a white-box
approximation), and Lua bindings were not called by a running game. The parked
clean-room first-playable milestone was one real room — player, collision,
camera, tears, one enemy, one pickup, health and death — not a floor and not a
1:1 reimplementation of all 4,236 functions. See
[`docs/playable-slice-plan.md`](docs/playable-slice-plan.md) (parked/superseded)
and [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192).

## Size and difficulty estimate

Measured now: **4,236 native functions**, ~7.57 MB of `.text`, and a Lua surface
of 1,464 registered members. Not measured yet: how many of those functions are
game logic versus MSVC/CRT/OpenGL/OpenAL/Lua/Steam infrastructure. The next
measurement is a per-subsystem call-graph split (REA `analyze_function` callers
from the update loop, renderer, input and audio entry points), recorded in
[`PROGRESS.md`](PROGRESS.md).

Order of magnitude, not a measured schedule: a 1:1 clean-room reimplementation
would be a multi-year solo effort; a playable vertical slice is months, not
weeks, at the project's one-issue-per-branch pace. This was the parked
clean-room estimate, not a promise for the active static-recompilation plan.

## How correctness is checked

The original game is the answer key. Every subsystem follows the same loop:

1. capture original behaviour (screenshot, log, decoded data, runtime trace);
2. reproduce it in this tree against the same real assets;
3. compare side by side (pixels for renderer/ANM2, decoded bytes for archives,
   timing for the frame loop);
4. record the difference in [`PROGRESS.md`](PROGRESS.md) and the issue.

No game bytes are committed. Archives and screenshots live outside the repo and
are addressed through `ISAEC_TBOI_ARCHIVE` or the Steam install path.
