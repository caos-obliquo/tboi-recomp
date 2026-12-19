# Repentance+ recomp roadmap — parked clean-room history, references, what skips path

> **STATUS (2026-12-19): PARKED / SUPERSEDED for the active direction.** The
> active direction is a **private/local, BO2-mac-style static recompilation** of
> the owner's own Steam `isaac-ng.exe` to Android arm64 — see
> [`static-recomp-plan.md`](static-recomp-plan.md). This document is the parked
> clean-room roadmap/history and reference material; its M0–M4 milestones are not
> the active queue. Public repo boundary: no Nicalis-derived code, assets, lifted
> IR, or recompiled output may enter this repository.

Goal (the maintainer's, verbatim):

> "the main for this project of mine is to make recomp of the latest version (or repentance+)"

This exe — a Steam-owned `isaac-ng.exe`, v1.9.7.17.J460, sha256
`c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a` — is the
reference. An older copy with sha256 `3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b`
appears in historical notes; it is not the current install and is not the
planning target.

This is a plan, not a new set of facts. Address and count claims live in
[`binding-surface-findings.md`](binding-surface-findings.md) (authoritative);
external-derivation grades live in `lua-api-reference.md` (consultation record, PR #72).
Nothing in this document authorizes implementing an `unverified` row.

---

## Parked clean-room execution plan (2026-12 — historical)

This is the parked clean-room plan and is superseded for active work by
[`static-recomp-plan.md`](static-recomp-plan.md). It was not a full 1:1 content
port; it targeted a playable clean-room slice, Linux first:

| Milestone | Scope | Exit criterion |
|---|---|---|
| **M0** | Plan, docs, content-blocklist CI | Plan merged; CI rejects game assets |
| **M1** | One real room on Linux: real `rooms.a` geometry, player body+head ANM2, collision/camera (#183), tears, one enemy, one pickup, health, death/restart, one SFX, deterministic smoke | `--smoke` exits 0; ASan/UBSan clean; screenshot; no game bytes |
| **M2** | Floor loop and game shell: transitions, floor generation, HUD/menu, save/load, content spine | A floor is playable end to end |
| **M3** | Android parity of the M1/M2 slice: NDK, touch, APK, device run | Same slice runs on a device |
| **M4** | Optional full content/Lua/mod parity | Only if M1-M3 are stable and worth continuing |

The authoritative milestone document is
[`playable-slice-plan.md`](playable-slice-plan.md); the tracking epic is
[#192](https://github.com/caos-obliquo/tboi-recomp/issues/192). The phases below
are the historical decomposition that led here. If they disagree about what
comes next, the milestone document wins.

For the parked clean-room plan, M1 is a room, not a floor, menu, save system, or
mod host. Android remained a CI and packaging target until M1 was real. The
decision gate after M1 was whether the room was stable and actually playable,
not how many functions were implemented. None of this is the active direction.

---

## How every reference was used

Repos and guides may be **consulted**; nothing foreign enters the tree unless it
is (a) our own measurement of our own binary, or (b) Half-1 glue adapted under
the GPL-3.0-only flip (issue #62, attribution required), or (c) named here as a
record with no code.

| Reference | What it saves | What we never take | Grade notes |
|---|---|---|---|
| Our own exe (`c8337b95…`) + REA/Ghidra | everything; names stay anonymous (no PDB), verified per probe | — | authoritative for addresses (see `rea-toolchain.md`) |
| `docs/binding-surface-findings.md` | the whole map (911 bodies, §13–§24) | — | authoritative |
| TeamREPENTOGON `.zhl` (1.1.3, 244 files) | 105 confirmed field offsets; method-name tally corroboration; Vector/PosVel layout agreement | raw bytes ever committed; any VA inferred from a byte scan | `oracle-agreed` layouts; `oracle-disagreed` (Vector::Lerp preamble absent); rest `unverified` (PR #72) |
| `docs/lua-api-reference.md` + IsaacDocs (wofsauge), Filloax autocomplete | Lua API member order & semantics for doc-driven work | any text copied in | IsaacDocs/autocomplete `unverified` (PR #72); LuaDecomps rejected |
| `chiikabu/the-browsing-of-isaac` Half-1 (GPL-3.0, own work) | **host-layer design, month(s) of it**: `gamepad.mjs` Gamepad→XInput mapping (#65), `host_shims_xinput.c` (XInputGetState/Caps flow), touch controls, mount/frame-loop patterns | **Half-2, ever**: lift, `boot.wasm`, slice JSONs, `*_pure_helpers.cpp` (~266k LOC) | adapt with attribution only, one PR per file |
| browsing-of-isaac `DEVELOPING.md` + `docs/decomp-*.md` | the pipeline's failure log — avoided trap classes (tree poison, missed starts, pypcode version pinning, "green means nothing was asserted") | any of its tooling or outputs | read-only trap documentation |
| `antoniotorres02/isaac-switch-native` | **host responsibility map** for a native build (window/input/audio/GL/save-dir); measured traps: `pypcode@4.0.1` vs upstream's `3.3.3`, Ghidra 12.1.2+JDK21 vs 12.2+Java25, `b4743967…` unpack-sha gate | its code, its patches, its pin; also its approach (needs an unpack we do not use) | read-only; proves x86-64 Linux PC + Switch mobile-form-factor feasibility on our exact game |
| `ihatectf` macOS arm64 port (upstream issue #21) | arm64 + libffi Steam-API bridge sketch; "1,984 missed starts" failure class | code | read-only |
| `0xl0cal/repentogxm` (Vita 1.7.9b, alpha) | confirms a lift+host loop ships and is maintainable; Vita focus | code | methodology only; version mismatch |
| `whylurking/IsaacRecomp` (Flash-era, Android APK) | Android UX/precedent (SDL2/GLES, touch bindings, release-as-APK) | code; wrong engine era | methodology only |
| `hunchcldev/isaac-highfps` | frame-pacing/trampoline ideas; the 1.9.7.17 busy-loop confirmation | its `winmm.dll` | not a fix for the heat bug |
| Android-port modding guide ("Isaac Port Modding", `com.tboi.rebirth`) | **mod-system semantics** for later: JSON `mod.json`, `patch/` per-record overlays with highest-wins, `options/<k>/<v>/` overlays, fixed-table overflow→whole-mod refusal, `check.txt` diagnostics | the port's code/binaries (Nicalis-derived, closed source) | consulted-only design reference |
| `noahhhi/isaac-repentance-plus-cpu-fix` | confirms busy-loop is an upstream defect of this exact build | editing user's exe (never) | our rewrite avoids the class by construction |
| `Guantol-Lemat/Isaac.LuaDecomps`, tweet pseudocode | nothing | any of it as engine fact | rejected |
| REPENTOGON DLLs/installer zip (`~/Downloads`) | nothing | n/a | untouched |

What these can compress is **discovery and design time** — names, layouts,
traps, host shape, mod-format semantics. What they cannot compress is
**implementation**: translating the remaining Lua members is work, not a
download. 372 members are implemented; the rest stay loud stubs.

---

## The path, in priority order

Each phase names its tracker. Epics stay open until merged evidence; nothing
closes on a promise.

### Phase 0 — binding surface mapped (done)
911/911 located, decompiled, named; 64 classes + 3 namespaces; 1003 methods +
461 properties; property ABI recovered (§14); shape census done (§17).

### Phase 1 — renderer & data spine (riskiest, first)
`NullRenderer` exists; the SDL2 windowed slice validates submit/present (#68,
merged). What a real game additionally needs:

- ~~**ANM2 animation loader**~~ — parser landed ([anm2-format.md](anm2-format.md),
  #124): 4104 of 4104 documents in three archives. Playback and a windowed
  runner landed in #128: `AnimationPlayer` advances root/layer/null timelines,
  composes poses, and `isaec_window anm2` draws real document layers.
  Interpolation of `Interpolated` keys landed in #135 (current key toward the
  next across its own `Delay`, oracle-agreed, easing strings unsupported).
  Remaining: runtime capture of the update tick rate (#138); static analysis
  proves `Info@Fps` is ignored and frames advance per update tick.
- **GPU/SDL renderer proper (#5)** — `SdlRenderer` draws real textured quads
  with per-call tint, alpha, scale, pivot and clockwise rotation, and maps the
  three engine blend modes to SDL (`BLEND`/`ADD`/`MOD`); the same three modes
  live in `engine::Framebuffer`, and both are pixel-tested headless (dummy video
  driver) including under ASan/UBSan. Layer compositing is engine-side: `Framebuffer`
  defines source-over, tint, alpha, nearest scale, pivot, clockwise rotation and
  clipping, and the ANM2 runner uploads one composed frame (#139). The backend
  still does not model bilinear filtering, palettes, shaders or GPU rounding, and
  which blend mode the game selects per draw is not yet established (named probe
  on #5).
- **ARCH000 container & decode paths** — modes 0x00/0x01 work; mode 0x02 is
  partial (stored and chunked arms work, 18,128 of 24,612 entries still fail,
  #2/#110). M1 may use assets that decode and must fail loudly on the rest.
- Watermark of damage admission: sprites are the gate for "it looks like Isaac".

### Phase 2 — audio (#64)
**Landed.** Injected `Audio` mirroring `Renderer`, with `NullAudio` (headless,
call-counting) and `SdlAudio` (SDL2) sharing one platform-free `AudioMixer`;
16-voice refusal policy and linear volume documented in `audio.hpp`; the
generated 440 Hz sine is verified both through a deterministic pull and through
the real SDL callback (`isaec_window tone`), and `ISAEC_WITH_AUDIO=OFF` builds
clean. Still out of scope: Lua SFX hooks, music streaming, a resampler, and the
game's own channel/volume policy — never game audio in the repo.

### Phase 3 — input (#65)
XInput-shaped state (packet number, wButtons bits, signed-16 thumbs up-positive,
triggers 0–255, 4 slots, hot-plug); adapt `gamepad.mjs`/`host_shims_xinput.c`
with attribution per #62/GPL-3.0-only; tests in the spirit of upstream's
gampepad tests; Android touch = later phase (needs Phase 1).

### Phase 4 — binding increments (the long tail)
Order of implementation, motivated by the shape census (§17):

1. **Returns-1 bodies** (534 of 911) — trivially testable, huge coverage.
2. **The 45 class-attributed `__gc` bodies** and property ABI (§14) wiring for
   the 64 classes — lets scripts call what exists.
3. **Complete the Vector/Color/PosVel class bodies** against public API docs;
   `Clamp`/`Clamped` deliberately stay loud stubs (#37/#38).
4. **Metamethods** — wire the 76 from the spec (#35).
5. **Per-domain body batches** — entity → player → game → render → lua bridge,
   250-LOC ceiling per PR, `tools/` regenerators stay in sync.
6. **Class hierarchy** — `__parent` stack-table recovery (#33).

Burn-down is visible in the Progress table of README (located/implemented
moved in the same commit); 372 Lua members are implemented, and the remaining
bodies stay loud stubs rather than silent placeholders.

### Phase 5 — bootstrap & menus (M2)
M1 deliberately bypasses this: it launches directly into one room, without the
game's Lua or menu bootstrap. M2 owns the bootstrap and the game shell.
`Game::Update` bootstrap VA `0x006fadc0` (entry boundary `FUN_006fadc0`;
extent **unmeasured** — this is not a byte range claim) must be measured before
M2. Menus are the game's own Lua — we supply the native surface they call,
nothing else.

### Phase 6 — targets (M3, #66)
Linux x86_64 is the primary M1 host: clean-clone verify, pacing/vsync, reads on
the user's own install. Android arm64 is M3: after the Linux room is playable,
cross-build the same slice, add touch, package the APK, and verify on a device.
The libpng cross-build (#16) is solved by fetching a pinned static libpng.
On-device verification and README sideload docs remain. **No Android-native
Repentance+ port exists publicly**: the closest neighbours are
`chenxukk-web/tboi-arm64` (Android arm64, but Repentance 1.7.9b, unmaintained
since 2026-12-03) and `erofey88/isaac-repentance-plus-native-aarch64`
(1.9.7.20, but aarch64 *Linux* handhelds, no Android).

### Phase 7 — mod system (historical clean-room concept, parked)

When bindings settled: resource-mod overlays using the Android-port guide's
semantics (JSON description, `patch/` per-record precedence, `options/`
overlays, overflow-refusal, `check.txt` reporting). We additionally run Lua
(5.3.6 vendored), which that port never had — PC mod scripts become the
ultimate upstream. Reference: modding guide recorded as consulted-only in
`reimplementation-references.md`.

### Phase 8 — tracking discipline
Every phase closes with merged evidence (tests, README Progress rewrite,
same-turn issue comment). Epic #71 tracked the long-term clean-room roadmap;
epic #192 tracked the parked Milestone 1 slice. The active direction is
[`static-recomp-plan.md`](static-recomp-plan.md).

---

## What other people's work can and cannot skip

| Can skip | Cannot skip |
|---|---|
| Offset discovery (§21 .zhl cross-check — done) | Translating the 911 closure bodies |
| Host/glue design (ximput maps, touch idioms, #65) | ANM2/ARCH000 decoders — your own install+binary or nothing |
| Trap classes (version pins, missed starts, hash gates) | The unpacked-exe route is **not** for us; user's exe is the only input |
| Mod-format semantics (Android-port guide) | Legal wall: nothing Nicalis-derived enters the tree |
| Menus content — the game's own Lua runs unmodified | Distribution: engine + tooling only, always |
| Heat busy-loop — avoided by construction (#67/#68) | Sound bug — SDL backend (#64) is the fix; Proton workarounds are not |

---

## Current blockers (2026-12-13; parked clean-room backlog)

These were the parked clean-room blockers and are retained as historical
reference; active work is tracked by the private/local static-recomp plan, not
this list.

- #183 (per-axis collision and clamped camera), #193 (runtime asset provider),
  #194 (room composition) and #195 (smoke harness) are the M1 path; #196 is the
  M0 content-blocklist guardrail.
- #138 (ANM2 runtime tick) is open. M1 uses a fixed 60 Hz simulation and
  documents that choice; capture the real tick later.
- #110 (mode 0x02 MiniZ/PRNG) is open. M1 uses assets that decode with the
  existing modes and fails loudly on the rest.
- #190 and #191 are docs PRs awaiting the maintainer's merge. They do not block
  M1.
- #66 (Android) is M3. It is not the development loop.
- The old sound and heat notes were local to the maintainer's Proton session;
  they are not roadmap items.

---

## What we say no to in this public clean-room repository

- **Static recompilation or lifted/recompiled Nicalis material inside this
  public repo** — no lifted machine code, no Nicalis-derived recompiled output,
  no `isaac-ng.exe` re-link, no hybrid may be committed or pushed here. This
  public tree remains a clean-room implementation; see
  [playable-slice-plan.md](playable-slice-plan.md) (parked). The active
  **private/local** static-recompilation direction is separate and documented in
  [`static-recomp-plan.md`](static-recomp-plan.md); its lifted/recompiled
  artifacts stay private and gitignored. `repentogxm` is a different effort and
  not a shortcut for this public tree.
- **Full 1:1 content parity as the gate** — full content/Lua/mod parity is M4,
  optional. M1 is one real room.
- "Compile the lift wasm/C natively" (switch-native-style) — not distributable,
  needs an unpack step this project refuses, learns nothing reusable for our
  tree. Read-only lesson only.
- "Wrap tboi.online as an app" (TWA/Bubblewrap) — a launcher, not a product;
  not this repo's purpose.
- "Rust port" — new project, same gates, slower; not on this path.
- Shipping any game asset, code, or text — never, in any phase.
