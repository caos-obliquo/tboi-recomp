# Playable-slice plan: one real room on Linux, then Android

> **PARKED / SUPERSEDED for the active direction — historical clean-room plan.**
> The active direction is a **private/local, BO2-mac-style static recompilation**
> of the owner's own Steam `isaac-ng.exe` to Android arm64 — see
> [`static-recomp-plan.md`](static-recomp-plan.md). This clean-room plan and its
> M1–M4 work are parked as fallback/reference. Public repo boundary: no
> Nicalis-derived code, assets, lifted IR, or recompiled output may enter it.

Status: **parked/superseded** (was active clean-room plan). Historical tracking
epic: [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192).

This file was the clean-room execution plan. `docs/roadmap.md` holds the longer
phase history; this file held the clean-room milestone, its acceptance criteria,
and the order of work. For the active direction, the authoritative plan is
[`static-recomp-plan.md`](static-recomp-plan.md).

## Decision

Full content parity is **not** the success criterion. The next goal is a
playable clean-room slice:

- **M1 (the parked milestone):** one real room, playable on Linux x86_64, direct launch.
- **M2:** floor loop and game shell: room transitions, floor generation, HUD,
  menu, save/load, content spine.
- **M3:** Android parity of the M1/M2 slice: NDK build, touch, APK, device run.
- **M4 (optional):** full content, Lua/mod parity, save migration. Only after
  M1-M3 are stable and worth continuing.

Linux was the primary development and verification host for the parked plan.
Android remained a CI and packaging target until M1 was real; it was not the
debugging loop.

The parked clean-room project already had the expensive reverse-engineering
work: 911/911 native bodies decompiled, 372 Lua members implemented,
ANM2/ARCH000/room parsing, a renderer, audio, and input. The missing piece was
an update loop that owns a room, a player, and entities. M1 was that loop,
reduced to one room.

## What this parked plan is not: static recompilation

This parked clean-room plan was a **clean-room reimplementation**, not a static
recompiler. It did not translate or lift `isaac-ng.exe` machine code into
C/LLVM, did not load the original binary, and did not re-link it. It reads the
user's own assets and reimplements the interface the shipped Lua calls into,
plus the host and engine systems that interface needs. The name `tboi-recomp` is
historical.

The active direction is separate: a **private/local** static recompilation of
the owned executable to Android arm64, documented in
[`static-recomp-plan.md`](static-recomp-plan.md). Its lifted IR/recompiled
output stays private/gitignored and never enters this public clean-room
repository. Mixing the two in the public tree would blur the clean-room boundary
and make verification harder; keep the clean-room tree clean.

For the parked plan this also answered "do we need a full port": no, not as a
gate. M1 is a reimplemented runtime slice; M4 is optional parity.

## M1 definition of done

Direct launch into one real room, with no game menu and no floor generation:

1. **Build and tests:** a clean clone configures, builds, and passes the test
   suite with audio on and off. ASan/UBSan build is clean.
2. **Owned install only:** runtime reads the user's own install; no game bytes
   are committed. Missing install or missing resource produces a clear error,
   not a placeholder that lets the smoke test pass. The provider is
   [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193).
3. **Real room:** geometry, spawn, doors, and dimensions come from a parsed
   `rooms.a` room. Not a hardcoded rectangle.
4. **Real player art:** body and head ANM2 from the shipped archives, with idle
   and walk playback. White-box fallback is allowed only if documented.
5. **Movement:** keyboard and pad, per-axis wall collision, sliding along a
   blocked axis, clamped camera. This is [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183).
6. **Combat:** tears in the facing direction, wall/enemy collision, one enemy
   with chase/contact damage and a death state, one pickup, player health,
   damage, death, and restart.
7. **Audio:** one SFX triggered by a hit or pickup. No claim of original audio
   parity.
8. **Determinism and evidence:** fixed timestep, deterministic `--smoke` run,
   machine-readable log, screenshot (or documented headless limitation), and an
   exit code that fails on a broken slice.
9. **Docs in the same commit:** `README.md`, `docs/HANDOFF.md`, `PROGRESS.md`,
   and this file describe exactly what is playable and what remains white box.

M1 is a **room**, not a floor, menu, save system, or mod host.

## Work map

| Work | Issue | Depends on |
|---|---|---|
| Per-axis collision and clamped camera | [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183) | none |
| Runtime asset provider from the user's install | [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193) | none |
| Playable-room composition | [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) | #183, #193 |
| Deterministic smoke harness and evidence | [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) — merged on `main` a087d43 via PR #215 | #194 |
| Content-blocklist CI | [#196](https://github.com/caos-obliquo/tboi-recomp/issues/196) | none |

The critical path is #183 and #193, then #194 and #195; #194 has landed and
#195 merged on `main` a087d43 via PR #215. #196 is
a guardrail and can land in parallel.

Work map status (2026-12-15): #183 landed on `main` via #199 — per-axis
collision, sliding, door passability and a clamped/centring camera over real
`rooms.a` geometry. #193 merged on main fa5bfd0:
`isaec::engine::AssetProvider` reads the room list, player document and both
declared sheets, the basement floor and one SFX from a caller-supplied install
root, with typed hard errors and 28 new tests (12 WAV, 16 provider); the walk
route now takes the install root instead of one archive path. #194 phase A (room
composition) merged on main 3276278:
`isaec::engine::compose_floor` tiles the backdrop's 204x100 floor band at (12,56)
at scale 1.0 (5x6 tiles in a 15x9-cell room) and `compose_player` draws the body
and head from the shipped ANM2 at scale 1.0, and a negative scale now mirrors in
both renderers so the left-facing layers draw.

#194 phase B — the gameplay half of this issue — merged on main 1234909.
`engine::RoomGame`
(`include/isaec/engine/room_game.hpp`, SDL-free, 14 tests) is a deterministic
integer-tick state machine with no clock and no RNG: tears on a 15-tick cooldown
at 300 px/s with radius 6 px and 90-tick life, removed on a wall cell or an enemy
hit; one 32 px enemy at 3 HP chasing at 120 px/s through `room_move` with a death
state; one pickup at a 20 px radius; 6 half-hearts with 1 damage per contact and a
30-tick invulnerability window; `GamePhase{playing,dead}` with `reset()` in
process; and a 120-held-tick run equal to two 60-tick runs. The runner draws it
(floor, walls, doors, spawn markers, enemy, pickup, tears, player, then a
screen-space six-slot health bar) and plays the parsed `tear block.wav` at its own
44100 Hz on an enemy hit and on a pickup — one clip for both events. Enemy and
pickup placement is engine-chosen (D6: player at the interior centre, enemy 2
cells right, pickup 2 cells below), not `rooms.a` data, and the enemy is not real
AI.

The wall ring, the door openings, the spawn markers, the enemy box, the pickup,
the tears and the health bar are still white box. #195 — the deterministic
smoke run with a machine-readable log and a failing exit code, so the M1
criteria in items 8 and 9 are evidenced rather than described — merged
on `main` a087d43 via PR #215. All
measured asset figures come from the current Repentance+ Steam build (appid
250900, buildid 26934614).

## M2: floor loop and game shell

M2 turns the room into a game loop:

- room transitions and door traversal;
- floor generation and a floor descriptor;
- HUD and a menu/title path;
- save/load round-trip;
- a data-driven content spine for rooms, enemies, pickups, and items;
- a measured compatibility matrix instead of a function-percentage claim.

M2 is where the project decides whether the game shell is our native code or
the original Lua path. Do not pre-commit to Lua parity in M1.

## M3: Android parity

M3 takes the M1/M2 slice to Android:

- NDK build of the same engine;
- install-root resolution on Android (#217): `android_main.cpp` checks
  `<external-files>/isaec-install` then `<internal-files>/isaec-install`,
  dispatches `smoke` on a `SMOKE` marker or `walk` otherwise, and falls back to
  `slice 1280 720` only when no install is present; a corrupt-present
  candidate shadows a valid internal one and dispatches `walk`, exiting 1 with
  the typed asset error (merged on `main` 7e702e0 via PR #218; observed during
  the #217 device test at internal
  `/data/data/org.caos.isaec/files/isaec-install/resources/packed`, external
  app-specific dir not readable in that test; verified on device 2026-12-19 on
  a Motorola Signature, Android 17 / SDK 37, arm64-v8a, device serial redacted:
  logcat showed `isaec: install root /data/data/org.caos.isaec/files/isaec-install found; running walk`
  and the screenshot shows the M1 room rendered — see HANDOFF §31);
- Android 16 KB page compatibility (#219): Android 15+ 16 KB-page devices
  reject ELF libraries whose LOAD segments are not aligned to `0x4000`. On a
  Motorola Android 17 device (SDK 37, arm64-v8a, 16 KB pages) the pre-fix APK
  showed a `PageSizeMismatchDialog` naming `libSDL2.so` and `libmain.so`, and
  the owner's `readelf` on #219 showed LOAD segment `Align 0x1000` for both
  `lib/arm64-v8a/libmain.so` and `libSDL2.so`. The fix (PR #221, branch
  `fix/219-android-16kb-alignment`) adds
  `-Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384` in `if(ANDROID)`
  before `FetchContent_MakeAvailable(SDL2)` so both libraries inherit 16 KB
  LOAD alignment, and CI makes `readelf -lW` LOAD `Align >= 0x4000` mandatory
  for both libs in `android-arm64` (after Build) and against the libraries
  extracted from the built APK in `android-apk`; AGP stays 8.5.2. Verified on
  device 2026-12-19 (#219/#217): the APK from green `main` CI run 50452349069
  (4,368,475 bytes, sha256 `91d42eaf…0604`) installed fresh, no
  `PageSizeMismatchDialog` or 16 KB error appeared (only `MainActivity`
  focused; logcat grep for `PageSizeMismatch|16 KB|16KB|not aligned|IsntCompatible`
  empty), and the screenshot shows the M1 room rendered — see HANDOFF §31;
- touch controls and a pad path (#65);
- APK/AAR packaging and CI artefact;
- physical-device run from a user-supplied install root with `adb` log and
  screenshot — **done on device 2026-12-19** for the M1 walk route (#217/#66),
  see HANDOFF §31; rotation, pad hardware and frame pacing/heat are still
  unverified;
- frame pacing and heat measurements on the device;
- M2 shell parity after the Linux M2 shell exists.

Android does not block M1. It becomes the focus only after the Linux slice is
stable.

## M4: optional parity

M4 is deliberately optional:

- full Lua API and mod compatibility;
- full item/enemy/boss/room content;
- save migration and achievements/challenges;
- pixel/behaviour comparison against the original.

M4 is not a gate for calling the project useful. It is a long tail, and it
starts only if M1-M3 are stable and the maintainer still wants it.

## Non-goals for M1

- full floor generation, menus, save files, achievements, challenges
- full Lua/mod API parity
- all items, enemies, bosses, or rooms
- claims that our collision matches the original exactly; #183 is an explicit
  white-box movement model
- offline asset cooking or shipping converted assets
- Android-first development

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| ARCH000 mode 0x02 third arm still unresolved (#110) | Pick a mode 0x00/0x01 resource for M1; a mode 0x02 failure must be a clear error, not silent data |
| ANM2 tick rate still static (#138) | Use a fixed 60 Hz simulation in M1 and document it; capture the real tick later |
| Renderer blend selection is engine-defined (#5) | Do not claim original compositing; document the chosen blend |
| The game's Lua bootstrap is not wired | M1 bypasses it; M2 decides whether to use Lua or a native shell |
| Scope creep from "full port" | The decision gate below; M1 is one room, not a floor |
| Missing or unsupported assets on a user install | Asset provider error messages; fallback only when documented and visible |

## Decision gate after M1

Judge by whether the room is stable and actually playable, not by how many
functions are implemented.

- **Continue to M2** if the slice runs from a clean clone, the smoke test is
  deterministic, the room feels like a game, and the evidence is reproducible.
- **Stop at a documented prototype** if it is still a tech demo with no game
  feel. Do not start M2 or M3 to avoid admitting that.

## Working rules

- One branch per issue; work lands through a pull request; the owner merges,
  the agent never merges.
- Update the `README.md` Progress table in the same commit as the work.
- Do not weaken required CI contexts to make a pull request merge.
- No game bytes in git. CI must reject game assets and oversized files (#196).
- Every claim in the docs is backed by a command run in that session, or is
  marked as a hypothesis.
