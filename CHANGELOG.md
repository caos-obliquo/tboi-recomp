# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Entries describe *why* a change exists, not only what changed. Where a fix
looks arbitrary without its cause, it carries `Why:` and `Effect:` lines.

The version is not written here by hand. `project(... VERSION x.y.z)` in
`CMakeLists.txt` is the single source of truth; `tools/release.py` reads it and
`.github/workflows/release.yml` tags from it.

## [0.1.2] - 2026-10-19

### Merged: [#22](https://github.com/caos-obliquo/tboi-recomp/pull/22) — feat(release): record every merged PR in the changelog and bump the patch

**Author:** @caos-obliquo  **Merged:** 2026-10-19  **Files:** 5 changed, +329/-56.

<details>
<summary>Pull request body</summary>

Closes the gap between version bumps and the changelog. `release.py bump-notes` composes the full `## [x.y.z]` section from the merged PR, and a workflow runs it on every merge to main.

Verified by composing against PR #10 and inspecting the result; that caught a bug where the commit list read a field the GitHub CLI does not return, rendering all 26 commits as "(no subject)".

Also includes the HANDOFF rewrite, the README warning/comparison/hyperlinks, and the resumable decompiler.

</details>

#### Closes

- [` `] [#10](https://github.com/caos-obliquo/tboi-recomp/pull/10) ci: cover ARM64 natively and stop macOS coverage silently narrowing (merged)

#### Commits

- `fa160fd3` feat(release): record every merged PR in the changelog and bump the p…
  …atch
  The release plumbing existed but the changelog did not move with the code. A
  version could be bumped by hand and the notes written later, or never, and
  `release.py body` would then publish a bare commit list and call it an
  explanation. That gap is now closed at the source.
  `release.py bump-notes --pr N` composes the whole `## [x.y.z]` section from the
  pull request: title, body, linked issues with their state, every commit with its
  full message, a per-file +/- table, the documentation touched, and the PR
  discussion and review. It is deliberately large. A changelog that summarises a
  pull request in one line is what forces the next session to redig it in order to
  understand it, and that is the opposite of a handoff.
  `.github/workflows/version.yml` runs it on every merge to main, so version and
  record cannot drift. Bumps are serialised through a concurrency group, because
  two merges landing together would otherwise race on CMakeLists.txt and produce
  the same version twice.
  Measured, not assumed: composed against PR #10 and inspected. The section runs to
  about 41,000 characters. It also caught a bug before it shipped -- the commit
  list read a `message` field the GitHub CLI does not return, so all 26 commits
  rendered as "(no subject)". It now reads messageHeadline and messageBody.
  Also in this commit, because the same review pass found them:
  - docs/HANDOFF.md sections 1-3 described a docs-only stub that has not been
    true for several sessions, and did not mention that the windowed renderer
    counts calls and draws nothing. Rewritten against what is actually in main.
  - README.md: the AI-assistance warning, a reference comparison led by repentogxm,
    hyperlinked issue references, and an open-work table with a current state.
  - Issue references hyperlinked across AGENTS.md, HANDOFF.md,
    arch000-format.md, binding-surface-findings.md, tools/README.md.
  - tools/decompile_corpus.py committed as the resumable batch decompiler.
  Cross-references verified with a checker over every markdown file: zero broken
  anchors, zero broken file links, zero unhyperlinked issue references. The two
  "broken file links" it still reports are inline code and a path resolved relative
  to its own directory, neither of which is a link.
- `9392b87b` docs(changelog): put the Unreleased section back in order
  Two edits to this section had left it with a duplicate '### Changed' header, an
  'Added' bullet parked under 'Fixed', and no '### Added' entry for the tooling
  this release actually adds.
  Also drops the README bullet from this release's 'Changed' list. PR #22 does not
  touch README.md; the warning and the comparison are PR #21. Attributing them here
  would make the changelog disagree with the diff that produced it.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/version.yml` | 58 | 0 |
| `CHANGELOG.md` | 28 | 4 |
| `docs/HANDOFF.md` | 43 | 50 |
| `docs/rea-toolchain.md` | 1 | 2 |
| `tools/release.py` | 199 | 0 |

#### Documentation

- `CHANGELOG.md`
- `docs/HANDOFF.md`
- `docs/rea-toolchain.md`

#### Carried from Unreleased

### Added

- `tools/release.py bump-notes --pr N` — bumps the patch version and writes the
  CHANGELOG section from a merged pull request: its title, body, linked issues
  with state, every commit with its full message, a per-file `+/-` table, the
  documentation touched, and the PR discussion and review. Nothing is typed by
  hand, so the section cannot drift from the change it describes.
- `.github/workflows/version.yml` — runs `bump-notes` on every merge to `main`,
  so the version number and the record of what changed move together. Bumps are
  serialised through a concurrency group; two merges landing together cannot
  produce the same version twice.
- `tools/decompile_corpus.py` — resumable batch decompiler for the 441 recovered
  closure bodies. Flushes per body and resumes from an index, so an abort costs
  one batch rather than the whole run.
- `docs/arch000-format.md` — the archive container format, measured rather than
  inferred. Header is 14 bytes; a 20-byte-per-entry index sits at the end of the
  file; entries are `{hash_lo, hash_hi, offset, raw_size, crc}`.
- `tools/inspect-archive.py` — validates and summarises an archive. It asserts
  the index arithmetic instead of trusting it, so a wrong reading of the format
  makes it exit non-zero rather than print a plausible table. Validates all 22
  archives in the reference install with zero bytes unaccounted.

### Changed

- `docs/HANDOFF.md` — the opening three sections described a docs-only stub that
  has not been true for several sessions. Rewritten against what is actually in
  `main`, including the fact that the windowed renderer counts calls and draws
  nothing. The reference sections below are unchanged.
- Issue references are now hyperlinks in `AGENTS.md`, `HANDOFF.md`,
  `arch000-format.md`, `binding-surface-findings.md`, `tools/README.md` and this
  file, so a reader can follow any of them.
- `ARCH000` is no longer an opaque blocker. Every remaining unknown is now
  scoped to the codec and the 64-bit name hash.
- The README progress table no longer claims the container format is "not
  started". A status table that outlives its facts is worse than no status
  table: it is the part a reader trusts without checking.

### Fixed

- `tools/release.py` — the commit list read a `message` field the GitHub CLI
  does not return, so every commit rendered as `(no subject)`. It reads
  `messageHeadline` and `messageBody`.
- `docs/rea-toolchain.md` — one sentence of throat-clearing removed.


## [0.1.5] - 2026-11-17

### Merged: [#63](https://github.com/caos-obliquo/tboi-recomp/pull/63) — docs(license): relicense MIT -> GPL-3.0-only for the-browsing-of-isaac [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62)

**Author:** @caos-obliquo  **Merged:** 2026-11-15  **Files:** 4 changed, +777/-32.

<details>
<summary>Pull request body</summary>

Closes #62.

Relicenses this repository MIT -> GPL-3.0-only so that it may adapt [the-browsing-of-isaac](https://github.com/chiikabu/the-browsing-of-isaac)\'s own original host/platform glue (keyboard -> VK mapping, Gamepad API -> XInput, touch overlay, `host_shims_xinput.c`) **with attribution**, as separate reviewed changes file by file.

## What changed

- `LICENSE` — verbatim GNU GPL v3 (byte-identical copy of the one shipped by the-browsing-of-isaac; verified with `cmp`).
- `README.md` — license line -> GPL-3.0-only with #62 link; comparison intro now five projects; new "The browser one" subsection; Credits extended.
- `CONTRIBUTING.md` — licensing note MIT -> GPL-3.0-only.
- `docs/reimplementation-references.md` — new section "The Browsing of Isaac, and the honest split": Half 1 (their original code, adaptable with attribution) vs Half 2 (Nicalis-derived recompilation; never enters this tree under any licence; only used as unverified external derivations, re-verified against our own binary as in #17/#20).

## What this does not do

- No code, build or dependency changes. `src/` is untouched.
- Nothing from the-browsing-of-isaac is vendored here.
- CHANGELOG is not edited by hand; it is composed from merged PRs by `tools/release.py`.

## Verification

- `git diff --stat` (vs `main` @ 6c0c4c1): CONTRIBUTING.md 4, LICENSE 695, README.md 52, docs 58 — 777 insertions, 32 deletions.
- `cmp LICENSE <browsing-of-isaac>/LICENSE` -> identical.
- `grep -ri "MIT" README.md CONTRIBUTING.md` -> no matches (one intentional mention left in `docs/arch000-format.md`, referring to a third-party tool, unchanged).
- `git log --format=%an | sort | uniq -c` -> solo authorship (67 beto bettini, 2 dependabot[bot], 1 github-actions).

## Open decision

GPL-3.0-**only** was chosen because the-browsing-of-isaac ships GPL-3.0. Switching to GPL-3.0-or-later is a one-word change before merge if you prefer it.

Merge policy: standard PR review; this does not bypass any required checks.

</details>

#### Closes

- [`x`] [#17](https://github.com/caos-obliquo/tboi-recomp/issues/17) Attach property names to the 372 anonymous closure bodies (closed)
- [` `] [#20](https://github.com/caos-obliquo/tboi-recomp/issues/20) Cross-check the 372 anonymous bodies against REPENTOGON's libzhl function table (open)
- [`x`] [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62) Relicense MIT -> GPL-3.0-only to enable direct reuse of The Browsing of Isaac's original code (closed)

#### Commits

- `f22d6599` docs(license): relicense MIT -> GPL-3.0-only for the-browsing-of-isaa…
  …c [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62)
  Relicensing is authorized so this project may adapt the-browsing-of-isaac's own
  original host/platform glue (input.js, gamepad.mjs XInput mapping, touch
  controls, host_shims_xinput.c) with attribution, file by file, as separate
  reviewed changes. Half 2 (mechanically recompiled game bodies, boot.wasm) can
  never enter this tree under any licence. No source or build changes.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CONTRIBUTING.md` | 2 | 2 |
| `LICENSE` | 674 | 21 |
| `README.md` | 44 | 8 |
| `docs/reimplementation-references.md` | 57 | 1 |

#### Documentation

- `CONTRIBUTING.md`
- `README.md`
- `docs/reimplementation-references.md`


## [0.1.6] - 2026-11-17

### Merged: [#68](https://github.com/caos-obliquo/tboi-recomp/pull/68) — feat(platform): playable white-box slice for Linux x86_64

**Author:** @caos-obliquo  **Merged:** 2026-11-15  **Files:** 3 changed, +114/-5.

<details>
<summary>Pull request body</summary>

Closes #67.

## What

New mode `isaec_window slice [width] [height] [frames]` (defaults 1280 720 300):
a white-box empty room (floor, four walls, one marker square, one procedural
64x64 texture), paced at 60 Hz via steady_clock with vsync, Esc or window close
exits cleanly.

## Verified here

- `./build/isaec_window slice 1280 720 180` -> backend sdl2, frames 180,
  elapsed 3.012 s, pacing avg=0.213 ms est=59.75 Hz, draws=1080, exit 0 (DISPLAY=:0).
- `SDL_VIDEODRIVER=dummy ./build/isaec_window slice 800 600 240` ->
  est=59.78 Hz (timing-paced, no real vsync), presented=240, exit 0.
- `ctest --test-dir build` -> 1/1 passed (62 cases with PNG).
- Asset audit: `git ls-files | grep -Ei '\.(png|ogg|wav|a|jpg)$'` -> only
  `third_party/lua-5.3.6/doc/osi-certified-72x60.png` (vendored Lua docs, NOT a
  game asset). No Isaac data committed.
- Zero warnings on the changed targets.

## Not claimed / unchanged

- GPU rendering proper is still not started — see #5. This is an SDL2 software/GL
  path proving the Renderer abstraction, not a GPU backend.
- No Isaac assets, no Lua, no ARCH000, no Heap recomp, not #5/#66.
- tools/isaac-archive.py untouched (owner's uncommitted change preserved);
  HANDOFF.md (owner's file) untouched, still untracked.

## Acceptance evidence for #67 (to be closed only after merge)

see PR checks; this text will be re-verified on merge.

</details>

#### Closes

- [` `] [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) Implement a real GPU renderer backend (portable, Android-first) (open)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [`x`] [#67](https://github.com/caos-obliquo/tboi-recomp/issues/67) Epic slice: playable 60 fps empty floor (SDL2 white-box, Linux x86_64) (closed)

#### Commits

- `69c97f21` feat(platform): playable white-box slice for Linux x86_64 (#67)
  Issue #67. The engine had no windowed, human-visible output; this adds
  `isaec_window slice [width] [height] [frames]`: a white-box empty room
  (floor, four walls, one marker square) drawn with one procedural 64x64
  texture, paced at 60 Hz via steady_clock with vsync, Esc or window close
  exits cleanly.
  No game data is read or committed; this proves the Renderer abstraction
  end to end (SDL2 backend, submit/present), nothing more. GPU rendering
  proper (#5) is untouched.
  Measured on this machine: ./build/isaec_window slice 1280 720 180
  -> 180 frames, elapsed 3.012 s, pacing avg=0.213 ms est=59.75 Hz,
  draws=1080, presented=180, exit 0. Under SDL_VIDEODRIVER=dummy:
  800 600 240 -> est=59.78 Hz (timing-paced, no real vsync).
- `5e80ff0f` Merge remote-tracking branch 'origin/main' into slice/67-playable-emp…
  …ty-floor

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 15 | 1 |
| `src/platform/sdl_main.cpp` | 97 | 4 |
| `src/platform/sdl_renderer.cpp` | 2 | 0 |

#### Documentation

- `README.md`

#### Discussion

**@caos-obliquo** (2026-11-15):

> ### Build + run evidence (this machine)
>
> Real display (DISPLAY=:0, 1280x720x180):
>
>     backend   sdl2
>     scene     white-box empty room
>     viewport  1280 x 720
>     frames    180
>     elapsed   3.012 s
>     pacing    avg=0.213 ms est=59.75 Hz
>     draws     1080
>     presented 180
>     exit=0
>
> `SDL_VIDEODRIVER=dummy ./build/isaec_window slice 800 600 240` → est=59.78 Hz,
> presented=240, exit 0 (timing-paced, no real vsync).
>
> Clean tree apart from the owner's two files: `M tools/isaac-archive.py`, `?? HANDOFF.md`
> — neither is in this PR.
>
> Game-asset audit: `git ls-files | grep -Ei '\.(png|ogg|wav|a|jpg)$'` → only the
> vendored Lua OSI cert (`third_party/lua-5.3.6/doc/osi-certified-72x60.png`); no Isaac data.
>
> Escape/window-close quit path: wired in `SdlRenderer::present()` (KEYDOWN SDLK_ESCAPE
> → `alive_=false`).
>
> 2026-11-15 review note: pacing measured at ~59.7 Hz on display, not 60.00 — consistent
> with vsync + sched jitter, well within "60 fps corridor" for #67.
>
> GPU rendering (#5) is unchanged. Lua unchanged. Android unchanged.
>


## [0.1.7] - 2026-11-17

### Merged: [#72](https://github.com/caos-obliquo/tboi-recomp/pull/72) — docs(lua-api): external Lua-API oracles, graded

**Author:** @caos-obliquo  **Merged:** 2026-11-15  **Files:** 3 changed, +151/-0.

<details>
<summary>Pull request body</summary>

Closes #70.

Consultation-only record of external Lua-API references, each finding tagged with a provenance grade (`own-repeat-verified` / `oracle-agreed` / `oracle-disagreed` / `unverified` / `rejected`). Nothing in this PR implements anything; `unverified` rows are explicitly barred from implementation use.

**Measured against** the Steam retail v1.9.7.17.J460 binary (`isaac-ng.exe`, sha256 3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b).

- Vector layout `float x : 0x0, float y : 0x4`, size 0x8 — ours agrees (§21) — `oracle-agreed`
- PosVel `pos : 0x0`, `vel : 0x8`, size 0x10 — ours agrees (§21) — `oracle-agreed`
- `Vector::Lerp` masked preamble `558bec8b45??f30f1060` — **NOT FOUND** in this build — `oracle-disagreed`
- `Game.zhl`: 56 parseable preambles, 40 masked file-offset hits (not VAs)
- `EntityPlayer.zhl`: 193 preambles, 130 file-offset hits
- `Global.zhl`: 10 parseable preambles, 4 file-offset hits
- IsaacDocs (moddingofisaac.com) / Filloax autocomplete — `unverified`; consulted, never copied

**Files:** adds `docs/lua-api-reference.md` (grades legend, environment, findings, commands, file-offset-not-VA warning); extends `docs/reimplementation-references.md` with consulted-only REPENTOGON and IsaacDocs sections; extends `AGENTS.md` §3 cross-document rules with the provenance-grade rule binding.

**Never copies:** no `.zhl` bytes are in the diff; no Half-1/Half-2 content is touched; no text from upstream documentation is reproduced.

Repos' Progress table deliberately unchanged — no implementation landed.

</details>

#### Closes

- [`x`] [#70](https://github.com/caos-obliquo/tboi-recomp/issues/70) Epic: Lua API consultation (IsaacDocs + REPENTOGON) and first recomp increment (closed)

#### Commits

- `069640e3` docs(lua-api): external Lua-API oracles, graded [#70](https://github.…
  …com/caos-obliquo/tboi-recomp/issues/70) [#71](https://github.com/caos-obliquo/tboi-recomp/issues/71)
  Records what REPENTOGON (.zhl, GPL-2.0) and IsaacDocs say about the
  Lua-facing surface, every note tagged with a provenance grade, and adds
  docs/lua-api-reference.md to AGENTS.md cross-document rules. No text and no
  bytes are copied from either source; .zhl signature bytes are never pasted.
  Measured against the Steam retail v1.9.7.17.J460 binary: Vector::Lerp
  preamble absent, PosVel/Vector layouts agree, Game 40/56, EntityPlayer
  130/193, Global 4/10 masked file-offset hits (not VAs).
- `e6d8075c` Merge branch 'main' into docs/70-lua-api-reference

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 7 | 0 |
| `docs/lua-api-reference.md` | 95 | 0 |
| `docs/reimplementation-references.md` | 49 | 0 |

#### Documentation

- `AGENTS.md`
- `docs/lua-api-reference.md`
- `docs/reimplementation-references.md`


## [0.1.8] - 2026-11-17

### Merged: [#73](https://github.com/caos-obliquo/tboi-recomp/pull/73) — docs(roadmap): Repentance+ build order, references and grades

**Author:** @caos-obliquo  **Merged:** 2026-11-15  **Files:** 4 changed, +186/-48.

<details>
<summary>Pull request body</summary>

Partially advanced for #71 (epic stays open until its tracked increments land).

## What this adds

`docs/roadmap.md` — the structured priority path:

- Phase plan: 0 binding map (done) → 1 renderer + data spine (ANM2 loader absent — largest gate; #5) → 2 audio (#64) → 3 input (#65) → 4 binding increments (returns-1 bodies first: 534/911) → 5 bootstrap `FUN_006fadc0` → 6 targets #66 (Linux first, Android via NDK + `ISAEC_WITH_PNG=OFF`) → 7 mod system semantics → 8 tracking discipline
- Every external reference graded: own exe (authoritative), REPENTOGON `.zhl` (consulted-only, 105 offsets cross-checked, no bytes), IsaacDocs/autocomplete (`unverified`), Half-1/`Half-2` policy, switch-native host responsibility map, Android-port modding guide (consulted-only)
- Explicit "never" list and the honest statement of what this project does not yet have: no renderer, no ANM2, no scripting loop, no audio — the port is months of work, not a weekend

Other edits: `docs/reimplementation-references.md` gains the Android-port section; README docs table gains `docs/roadmap.md`; `AGENTS.md` §3 lists roadmap.md as cross-document authority.

## Not in this PR

No code. No game data. No redistribution of any third-party repo's content — every reference is link + grading + paraphrase only.

## Verification

- `git merge-base --is-ancestor origin/main docs/71-roadmap` → yes (branch off `origin/main` `92df2e1`)
- Half-2 / raw `.zhl` byte scan of the diff → EMPTY
- README Progress table deliberately untouched — no implementation landed

User merges.

</details>

#### Closes

- [` `] [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) Implement a real GPU renderer backend (portable, Android-first) (open)
- [` `] [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64) Audio: no audio code exists anywhere in the tree — add an injected Audio interface with null and SDL2 backends (open)
- [` `] [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) Input: XInput-shaped controller state (adapt The Browsing of Isaac's gamepad/shims, with attribution) + Android touch later (open)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [` `] [#71](https://github.com/caos-obliquo/tboi-recomp/issues/71) Epic: long-term roadmap - from bindings-only baseline to playable native Repentance+ recomp (open)

#### Commits

- `83824b58` docs(roadmap): Repentance+ build order, references and grades [#71](h…
  …ttps://github.com/caos-obliquo/tboi-recomp/issues/71)
  The priority path for reaching the goal in the issue: binding map to data/render spine to audio to input to binding increments to bootstrap to targets. Every external reference is graded by how it was used; the unrecoverable work is stated plainly, not guessed at.
  Harvests the Android-port modding guide as consulted-only design reference and records the same in reimplementation-references.md.
- `3c002329` Merge branch 'main' into docs/71-roadmap

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 1 | 0 |
| `README.md` | 1 | 0 |
| `docs/reimplementation-references.md` | 19 | 48 |
| `docs/roadmap.md` | 165 | 0 |

#### Documentation

- `AGENTS.md`
- `README.md`
- `docs/reimplementation-references.md`
- `docs/roadmap.md`


## [0.1.9] - 2026-11-17

### Merged: [#75](https://github.com/caos-obliquo/tboi-recomp/pull/75) — docs(lua-api-reference): Clamp/Clamped rejected; CI contexts 9 [#37](https://github.com/caos-obliquo/tboi-recomp/issues/37)

**Author:** @caos-obliquo  **Merged:** 2026-11-16  **Files:** 2 changed, +3/-1.

<details>
<summary>Pull request body</summary>

References #37 (closed 2026-11-15 with the full REA chain).

Changes:
- docs/lua-api-reference.md: adds `Vector:Clamp` / `Vector:Clamped` rows with grade `rejected` — the shipped closures cannot execute by construction (`.rdata` is non-executable; `inst[0]=&0xb73574`; `CALL [inst+0]` is an NX violation by construction). Loud stubs stay in the recomp. Evidence: issue #37 comments 6903733349 / 6904094401 / 6904112121 / 6905780752 / 6905792315 (objdump -h section flags, analyze_function chain, 50 engine creation sites).
- AGENTS.md §6: corrects the stale claim of 11 required CI contexts to the measured 9 (gh api repos/caos-obliquo/tboi-recomp/branches/main/protection — strict:true, approvals:0, the nine contexts listed on the PR).

No game code; no assets; no .zhl; only our notes.

</details>

#### Closes

- [`x`] [#37](https://github.com/caos-obliquo/tboi-recomp/issues/37) Vector:Clamp / Vector:Clamped read four numbers, the public API documents two (closed)

#### Commits

- `90f8fdb8` docs(lua-api-reference): Clamp/Clamped rejected; CI contexts 9 [#37](…
  …https://github.com/caos-obliquo/tboi-recomp/issues/37)
  - Adds Vector:Clamp / Vector:Clamped rows to the findings table with grade
    `rejected`. The shipped closures cannot execute by construction (.rdata is
    READONLY DATA with no CODE flag; inst[0] = &0xb73574 points at a
    luabridge reflection entry; CALL [inst+0] is an NX violation by
    construction). Evidence in issue #37 comments (objdump -h section table;
    analyze_function FUN_008ba890/FUN_008a8610/FUN_008a8680; 50 engine sites
    storing inst[0]=&0xb73574). Loud stubs stay.
  - AGENTS.md §6: corrects stale claim of 11 required CI contexts to the
    measured 9 (gh api repos/caos-obliquo/tboi-recomp/branches/main/protection;
    strict:true, approvals:0).

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 1 | 1 |
| `docs/lua-api-reference.md` | 2 | 0 |

#### Documentation

- `AGENTS.md`
- `docs/lua-api-reference.md`


## [0.1.10] - 2026-11-17

### Merged: [#76](https://github.com/caos-obliquo/tboi-recomp/pull/76) — feat(engine): XInput-shaped controller state + SDL2 backend [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65)

**Author:** @caos-obliquo  **Merged:** 2026-11-16  **Files:** 9 changed, +533/-0.

<details>
<summary>Pull request body</summary>

## What

Adds the engine's first input layer (#65, roadmap Phase 3): **XInput-shaped pad state** as a framework-free engine layer plus an **SDL2 backend** (`isaec::platform::SdlGamepadSource`). Still not wired into the renderer's event queue or gameplay — that remains tracked in #65.

- `include/isaec/engine/input.hpp`, `src/engine/input.cpp` — `GamepadState` (dwPacketNumber bumped only on change), `wButtons` XInput bit layout, signed up-positive 16-bit thumbs, triggers 0..255, 7849 per-axis deadzone (magnitude passthrough, documented), `publish_sample`, `gamepad_state_changed`, `apply_thumb_deadzone`, `axis_to_i16` / `axis_to_u8_trigger` converters. Exactly four pad slots.
- `include/isaec/platform/sdl_input.hpp`, `src/platform/sdl_input.cpp` — `SDL_GameController` enumeration, hot-plug rescan on poll, Y-axis negation (SDL up-negative → XInput up-positive), both-motor rumble via `SDL_GameControllerRumble`, lazy `SDL_INIT_GAMECONTROLLER` init. Built only when SDL2 is found (`ISAEC_SDL_FOUND`); headless/CI builds unchanged.
- `tests/test_input.cpp` — pure-layer fixtures (default zeros, first-publish packet bump, no bump on identical republish, four-slot bound, deadzone boundary 7849/7850, axis clamping, trigger rounding, XInput bit layout). **100/100 tests pass locally.**

## Attribution

Controller mapping design and glue idioms adapted from **chiikabu/the-browsing-of-isaac Half 1** (`scripts/recomp/web/gamepad.mjs`, `scripts/recomp/host/src/host_shims_xinput.c`, GPL-3.0-only since PR #63), applied as idiomatic C++17, never transliterated. Half 2 (Nicalis-derived lift, `native/decomp/*`, `boot.wasm`, model JSONs, `decomp/*.json`) never enters this tree; Half-2 marker grep returns only doc strings describing its exclusion plus this header's own 'never present' note.

## Not done (tracked in #65)

Renderer event-queue integration, arm64 Android backend, touch controls (blocked on #5), Unity-style input package ergonomics.

</details>

#### Closes

- [` `] [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) Implement a real GPU renderer backend (portable, Android-first) (open)
- [` `] [#63](https://github.com/caos-obliquo/tboi-recomp/pull/63) docs(license): relicense MIT -> GPL-3.0-only for the-browsing-of-isaac [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62) (merged)
- [` `] [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) Input: XInput-shaped controller state (adapt The Browsing of Isaac's gamepad/shims, with attribution) + Android touch later (open)

#### Commits

- `3e2391e1` feat(engine): XInput-shaped controller state + SDL2 backend [#65](htt…
  …ps://github.com/caos-obliquo/tboi-recomp/issues/65)
  WHY: the engine had no input layer at all — the white-box slice is keyboard-only, and a game that needs a controller cannot be played. Roadmap Phase 3 names this issue as the path there.
  WHAT: four-pad XInput-shaped GamepadState (dwPacketNumber bumped only on change, 16-bit up-positive thumbs, triggers 0-255, wButtons XInput bit layout, 7849 deadzone per-axis documented passing magnitude through), publish_sample with deadzone-before-compare, axis_to_i16/axis_to_u8_trigger converters, isaec::platform::SdlGamepadSource (SDL_GameController enumeration + hot-plug rescan, Y-axis negation, rumble both motors via SDL_GameControllerRumble). Headless tests: 100/100 green.
  ATTRIBUTION: controller mapping design and glue idioms adapted from chiikabu's the-browsing-of-isaac Half 1 (scripts/recomp/web/gamepad.mjs, scripts/recomp/host/src/host_shims_xinput.c, GPL-3.0-only since PR #63), written as idiomatic C++17 — never transliterated. Half 2 code never enters; rg for Half-2 markers returns only descriptive doc hits plus the header's own 'never present' comment.
  Not done (tracked in #65): game-loop integration (renderer event queue wiring), arm64 Android backend, touch controls (blocked on #5).

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 2 | 0 |
| `README.md` | 1 | 0 |
| `docs/reimplementation-references.md` | 20 | 0 |
| `include/isaec/engine/input.hpp` | 109 | 0 |
| `include/isaec/platform/sdl_input.hpp` | 60 | 0 |
| `src/engine/input.cpp` | 67 | 0 |
| `src/platform/sdl_input.cpp` | 135 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_input.cpp` | 138 | 0 |

#### Documentation

- `README.md`
- `docs/reimplementation-references.md`


## [0.1.11] - 2026-11-17

### Merged: [#78](https://github.com/caos-obliquo/tboi-recomp/pull/78) — docs(handoff): tracked state snapshot for fresh sessions [#77]

**Author:** @caos-obliquo  **Merged:** 2026-11-16  **Files:** 2 changed, +27/-0.

<details>
<summary>Pull request body</summary>

Closes #77.

Adds `docs/handoff.md` (dated 2026-11-16): snapshot of main @ `bdf2abb`, open PR #76 state, #37 Clamp verdict pointer, standing locks verbatim, cold-start recipe (AGENTS.md → README.md → `gh issue list` → `docs/roadmap.md`), and the recorded dead ends (#52 LZW behind runtime vtable; #37 runtime-only settlement; REPENTOGON `.zhl` silent; busy-loop upstream bug; #74 release-note 10 pending branches).

README gains a docs-list row. Half-2 never enters anywhere. User's `tools/isaac-archive.py` (M) and `HANDOFF.md` (??) untouched. Only `docs/handoff.md` and `README.md` in the diff.

</details>

#### Closes

- [`x`] [#37](https://github.com/caos-obliquo/tboi-recomp/issues/37) Vector:Clamp / Vector:Clamped read four numbers, the public API documents two (closed)
- [` `] [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) LZW (mode 0x01): the decoder over-produces past the recorded size; chunks after the first produce garbage (open)
- [` `] [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74) Release-record workflow fails on every merge: Actions may not create PRs; release/pr-* branches pile up (open)
- [` `] [#76](https://github.com/caos-obliquo/tboi-recomp/pull/76) feat(engine): XInput-shaped controller state + SDL2 backend [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) (merged)
- [`x`] [#77](https://github.com/caos-obliquo/tboi-recomp/issues/77) Docs: tracked docs/handoff.md so a fresh session is self-contained (closed)

#### Commits

- `876d9acf` docs(handoff): tracked state snapshot for fresh sessions [#77](https:…
  …//github.com/caos-obliquo/tboi-recomp/issues/77)
  Why: the untracked HANDOFF.md is stale and off-limits, and a fresh session
  needs a self-contained entry point. docs/handoff.md records the state on
  2026-11-16: main @ bdf2abb, PR #76 open (all 9 required contexts must go
  green before merge), #37 Clamp/Clamped verdict, standing locks verbatim,
  dead ends not to redo.
  Half-2 never enters; user's tools/isaac-archive.py (M) and HANDOFF.md (??)
  untouched; README gains a docs-list row.
- `bfd9e546` docs(handoff): 5-section snapshot, 26 lines [#77](https://github.com/…
  …caos-obliquo/tboi-recomp/issues/77)
  Why: the tracked snapshot was 114 lines of prose naming main @ bdf2abb and
  a pending PR #76; main is now 7b59738 (PR #76 MERGED) and the user asked
  for a max-40-line five-section handoff. The rewrite records verified
  state only (gh pr view 76 MERGED 2026-11-16T04:00:13Z; gh pr checks 63
  9/9; issue #37 closed). User's tools/isaac-archive.py and untracked
  HANDOFF.md untouched.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 0 |
| `docs/handoff.md` | 26 | 0 |

#### Documentation

- `README.md`
- `docs/handoff.md`


## [0.1.12] - 2026-11-17

### Merged: [#80](https://github.com/caos-obliquo/tboi-recomp/pull/80) — docs(handoff): playtesting box is the mandatory next deliverable [#79]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 1 changed, +19/-11.

<details>
<summary>Pull request body</summary>

Updates `docs/handoff.md` (dated 2026-11-17) to record the owner directive from the 2026-11-17 working session: none of the previously listed candidate next steps are mandatory — the mandatory next deliverable is a **playtesting box**, tracked as #79 (definition/scope pending owner input; nothing here implies scope).

- §2 lists the edit; §3 carries re-verified PR/issue state; §4 names the playtesting box as mandatory and the candidates (#64, #66, #52, #3/#4, #35) as not mandatory; §5 points at #79.
- 34 lines, 5 sections, no invented results. Only `docs/handoff.md` in the diff.
- User's `tools/isaac-archive.py` (M), `HANDOFF.md` (??), `build-input/` (??) untouched.

Refs #79

</details>

#### Closes

- [` `] [#3](https://github.com/caos-obliquo/tboi-recomp/issues/3) Recover 655 native function signatures and bodies; unblock per-class attribution (open)
- [` `] [#4](https://github.com/caos-obliquo/tboi-recomp/issues/4) Attribute method names to all ~23 classes (blocked on #3) (open)
- [` `] [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) Wire the 76 metamethods from the generated spec into the runtime binding (open)
- [` `] [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) LZW (mode 0x01): the decoder over-produces past the recorded size; chunks after the first produce garbage (open)
- [` `] [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64) Audio: no audio code exists anywhere in the tree — add an injected Audio interface with null and SDL2 backends (open)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)

#### Commits

- `408a56fa` docs(handoff): playtesting box is the mandatory next deliverable [#79]
  Owner directive 2026-11-17: the listed candidates (#64 audio, #66 epic,
  #52 LZW, #3/#4 signatures, #35 metamethods) are not mandatory. The tracked
  handoff doc now names the playtesting box (#79) as the next deliverable and
  records that scope is undefined pending owner input - definition, gating
  subsystems, platform(s), verification meaning. [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79)

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/handoff.md` | 19 | 11 |

#### Documentation

- `docs/handoff.md`


## [0.1.13] - 2026-11-17

### Merged: [#81](https://github.com/caos-obliquo/tboi-recomp/pull/81) — chore(release): record the eight unrecorded merges since v0.1.4 (bump to 0.1.12) [#74]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 2 changed, +542/-1.

<details>
<summary>Pull request body</summary>

Records the eight merges that `Release version` failed to record because Actions was not permitted to create PRs (issue #74), whereas the workflow's `bump-notes` and branch push both succeeded each time.

8 tool-composed commits, one per merge, `python3 tools/release.py bump-notes --pr N`, not hand-edited:

- #63 → 0.1.5 (relicense MIT → GPL-3.0-only)
- #68 → 0.1.6 (playable white-box slice, Linux x86_64)
- #72 → 0.1.7 (Lua API external oracles)
- #73 → 0.1.8 (roadmap: Repentance+ build order)
- #75 → 0.1.9 (lua-api-reference: Clamp/Clamped rejected)
- #76 → 0.1.10 (XInput-shaped controller state + SDL2 backend)
- #78 → 0.1.11 (docs/handoff.md #77)
- #80 → 0.1.12 (mandatory playtesting box, #79)

`CMakeLists.txt` `project(... VERSION)` and `CHANGELOG.md` agree; `python3 tools/release.py check` → "changelog ok for 0.1.12". CHANGELOG layout is exactly the tool's insertion shape (sections inserted above `## [Unreleased]`); nothing hand-reordered. Note, for the record: no `[v0.1.4]` section ever existed (PR #61 merged the bump without notes), and no v0.1.4 or v0.1.5+ tags/releases have been cut — tagging is a separate, still-manual step, outside this PR.

Title carries the `chore(release):` prefix deliberately so this PR is not recorded by the recorder it exists to repair.

Refs #74

</details>

#### Closes

- [` `] [#61](https://github.com/caos-obliquo/tboi-recomp/pull/61) chore(release): bump version to 0.1.4 (merged)
- [` `] [#63](https://github.com/caos-obliquo/tboi-recomp/pull/63) docs(license): relicense MIT -> GPL-3.0-only for the-browsing-of-isaac [#62](https://github.com/caos-obliquo/tboi-recomp/issues/62) (merged)
- [` `] [#68](https://github.com/caos-obliquo/tboi-recomp/pull/68) feat(platform): playable white-box slice for Linux x86_64 (merged)
- [` `] [#72](https://github.com/caos-obliquo/tboi-recomp/pull/72) docs(lua-api): external Lua-API oracles, graded (merged)
- [` `] [#73](https://github.com/caos-obliquo/tboi-recomp/pull/73) docs(roadmap): Repentance+ build order, references and grades (merged)
- [` `] [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74) Release-record workflow fails on every merge: Actions may not create PRs; release/pr-* branches pile up (open)
- [` `] [#75](https://github.com/caos-obliquo/tboi-recomp/pull/75) docs(lua-api-reference): Clamp/Clamped rejected; CI contexts 9 [#37](https://github.com/caos-obliquo/tboi-recomp/issues/37) (merged)
- [` `] [#76](https://github.com/caos-obliquo/tboi-recomp/pull/76) feat(engine): XInput-shaped controller state + SDL2 backend [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) (merged)
- [`x`] [#77](https://github.com/caos-obliquo/tboi-recomp/issues/77) Docs: tracked docs/handoff.md so a fresh session is self-contained (closed)
- [` `] [#78](https://github.com/caos-obliquo/tboi-recomp/pull/78) docs(handoff): tracked state snapshot for fresh sessions [#77] (merged)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)
- [` `] [#80](https://github.com/caos-obliquo/tboi-recomp/pull/80) docs(handoff): playtesting box is the mandatory next deliverable [#79] (merged)

#### Commits

- `1334055c` chore(release): record PR #63 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `91afdb0a` chore(release): record PR #68 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `8ad8dcfc` chore(release): record PR #72 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `c14a2294` chore(release): record PR #73 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `c1289481` chore(release): record PR #75 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `1a9f03d6` chore(release): record PR #76 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `a1bca4a0` chore(release): record PR #78 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.
- `83a7df10` chore(release): record PR #80 and bump the patch version
  Part of the unrecorded-merges catch-up for [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74): the
  Release version workflow has been red since PR #76 because Actions could not
  create PRs, so no release PR was opened for this merge. Composed with
  'tools/release.py bump-notes', not by hand.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CHANGELOG.md` | 541 | 0 |
| `CMakeLists.txt` | 1 | 1 |

#### Documentation

- `CHANGELOG.md`


## [0.1.14] - 2026-11-17

### Merged: [#83](https://github.com/caos-obliquo/tboi-recomp/pull/83) — docs: record release catch-up + fix stale workflow notes [#74]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 3 changed, +33/-17.

<details>
<summary>Pull request body</summary>

Docs-only follow-through for the release catch-up (PR #81) and issue #74. Also the functional test of the flipped Actions setting: this merge fires `version.yml`, which should now open the record PR for this PR instead of failing at "Open release PR".

- `README.md` docs-list row for `docs/handoff.md`: updated to the 2026-11-17 re-scope; playtesting box (#79) named mandatory.
- `docs/HANDOFF.md` §12: required checks corrected to the verified 9 (`gh api repos/.../required_status_checks`, strict=true, 2026-11-17); the old "11 including nonexistent macos-*, PR #10 open" paragraph (wrong on both counts) removed with the correction visible; release-record fix (#74) noted, including what the 2026-11-17 catch-up did and did not establish.
- `docs/handoff.md`: 39 lines, 5 sections, dated 2026-11-17; §3 now carries PR #81's verified facts.

Refs #74

</details>

#### Closes

- [` `] [#10](https://github.com/caos-obliquo/tboi-recomp/pull/10) ci: cover ARM64 natively and stop macOS coverage silently narrowing (merged)
- [` `] [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74) Release-record workflow fails on every merge: Actions may not create PRs; release/pr-* branches pile up (open)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)
- [` `] [#81](https://github.com/caos-obliquo/tboi-recomp/pull/81) chore(release): record the eight unrecorded merges since v0.1.4 (bump to 0.1.12) [#74] (merged)

#### Commits

- `0cf14f3d` docs: record release catch-up + correction of stale workflow notes [#74]
  README docs-list row for docs/handoff.md now matches the 2026-11-17
  re-scope (mandatory deliverable: playtesting box #79). docs/HANDOFF.md
  §12 is corrected to the verified 9-context required list (was a stale
  '11 incl macos-*' claim and a stale PR #10 paragraph) and records the
  release-record workflow fix from #74. docs/handoff.md re-dated
  2026-11-17 in §3 with PR #81 verified facts. Part of [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74).

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 20 | 9 |
| `docs/handoff.md` | 12 | 7 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/handoff.md`


## [0.1.15] - 2026-11-17

### Merged: [#85](https://github.com/caos-obliquo/tboi-recomp/pull/85) — fix(ci): make the release-record skip actually apply [#74]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 1 changed, +4/-3.

<details>
<summary>Pull request body</summary>

The `if:` that was meant to skip the release-record PRs was inside the `on:` event map. GitHub ignores `if` there, so the skip never applied — merging a record PR just spawned the next one (run 44013149509 executed for #81 despite its `chore(release):` title and opened PR #82).

- `if:` moved to a job-level condition (where it is supported): skip when the closing PR either starts with `chore(release):` (title) or has a `release/pr-*` head ref.
- No other behaviour changes; the bump/push/PR-open steps are unchanged.
- Record PRs created by `GITHUB_TOKEN` still receive no CI runs (`pull_request` workflows don't fire for GITHUB_TOKEN-created events) — tracked on #74; this PR does not claim to fix that, it stops the infinite chain.

Refs #74

</details>

#### Closes

- [` `] [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74) Release-record workflow fails on every merge: Actions may not create PRs; release/pr-* branches pile up (open)
- [` `] [#81](https://github.com/caos-obliquo/tboi-recomp/pull/81) chore(release): record the eight unrecorded merges since v0.1.4 (bump to 0.1.12) [#74] (merged)
- [` `] [#82](https://github.com/caos-obliquo/tboi-recomp/pull/82) chore(release): record PR #81 and bump the patch version (open)

#### Commits

- `3b15fb7f` fix(ci): make the release-record skip actually apply [#74]
  The workflow-level if lived inside the on: event map, where GitHub
  ignores it - every merged PR, including the record PRs the workflow
  itself creates, spawned another record PR (run 44013149509 ran for #81,
  whose title starts with chore(release), and created release/pr-82). The
  intended skip never applied.
  Move the skip to a job-level if (supported there) covering both title
  prefix and head ref. [#74](https://github.com/caos-obliquo/tboi-recomp/issues/74)

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/version.yml` | 4 | 3 |


## [0.1.16] - 2026-11-17

### Merged: [#88](https://github.com/caos-obliquo/tboi-recomp/pull/88) — feat(sandbox): white-box playtesting box — controllable room [#79]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 8 changed, +370/-24.

<details>
<summary>Pull request body</summary>

Implements the owner-mandated playtesting box scope (2026-11-17, #79): a **white-box playtesting sandbox** — a controllable entity in an empty room, moved by keyboard and XInput-shaped pad, no Isaac game data, not a port of any existing game's code, no new runtime subsystems.

## What lands

- **`include/isaec/engine/sandbox.hpp` + `src/engine/sandbox.cpp`** — platform-independent math: keyboard digits ±1 with diagonals normalized to unit length; pad thumbsticks pre-deadzoned by the engine layer, rescaled to [-1, 1] with Y flipped to the screen convention; sources add and clamp; `sandbox_step` advances at caller speed/dt (fixed 1/60) and clamps the square entity fully inside the room inner bounds.
- **`src/platform/sdl_main.cpp`** — `isaec_window slice` is now playable: arrows/WASD + pad 0 (XInput-shaped, 7849 deadzone), Esc/close quits. `frames=0` = play until Esc (playtesting mode); default 300 frames keeps headless runs self-terminating. Slice header comment + usage string updated.
- **`tests/test_sandbox.cpp`** — 12 new cases (keyboard cardinals, diagonal normalization, pad Y flip, add-and-clamp, opposing cancel, dt/speed integration, wall containment, zero input, entity-larger-than-room centring). Wired into `tests/CMakeLists.txt`; `sandbox.cpp` added to `isaec_core` sources.
- **README progress row** updated in the same commit (AGENTS §5).

## Verification (measured on this machine, 2026-11-17)

- `cmake --build build -j` — clean (only the known third_party/lua-5.3.6 `tmpnam` linker warning, pre-existing).
- `ctest` 1/1 pass; `./build/tests/isaec_tests` → **108 cases, 0 failed** (incl. the new sandbox suite).
- Headless smoke: `SDL_VIDEODRIVER=dummy ./build/isaec_window slice 320 240 90` — 90 frames, controls line printed, draws 540 (6×90), EXIT 0, est ~57 Hz (dummy driver).
- **Interactive keyboard/pad movement NOT run — this session has no display.** The motion path is unit-tested for the math; the SDL sampling path is the same pattern as #65's pad pipeline (poll → states()) and is unverified with real input.

## Honest limits

- Not the game; no Isaac assets are read. GPU rendering remains #5.
- One-frame input lag (keyboard sampled before `present()`'s event pump) — documented in code; fine for a sandbox.
- Movement speed 240 px/s is a sandbox default, not a game value.
- `docs/HANDOFF.md` and the long-form handoff still describe the box as proposed until this merges.

Refs #79 (does not close — all AC items must hold first, incl. same-turn evidence comment).

</details>

#### Closes

- [` `] [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) Implement a real GPU renderer backend (portable, Android-first) (open)
- [` `] [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) Input: XInput-shaped controller state (adapt The Browsing of Isaac's gamepad/shims, with attribution) + Android touch later (open)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)

#### Commits

- `3d4d3454` feat(sandbox): white-box playtesting box — controllable room (#79)
  Extends the #67 white-box slice into the owner-mandated playtesting box
  (issue #79, scope per owner 2026-11-17: White-box playtesting sandbox):
  a controllable entity in an empty room, moved by keyboard (arrows/WASD)
  or the stick of XInput-shaped pad 0. No game data, no Isaac assets,
  no port of any existing game's movement code.
  Mechanics:
  - include/isaec/engine/sandbox.hpp + src/engine/sandbox.cpp: platform-
    independent math. Keyboard digits contribute ±1 with diagonals
    normalized to unit length; pad thumbsticks arrive pre-deadzoned from
    the engine layer and are rescaled to [-1, 1] with Y flipped to the
    screen convention; sources add and clamp to ±1; sandbox_step advances
    at a caller speed/dt and clamps the square entity fully inside the
    inner room bounds (centers an over-large entity instead of clamping
    into an inverted range).
  - src/platform/sdl_main.cpp: `isaec_window slice` now samples
    SDL_GetKeyboardState (arrows + WASD) and pads.states()[0] (player 1)
    each frame, integrates the entity at 240 px/s fixed-step dt = 1/60
    (pacing unchanged at ~60 Hz), clamps to the room, and moves the
    marker DrawCall. `frames=0` now plays until Esc/close (the real
    playtest mode); the default 300-frame budget stays so headless smoke
    runs self-terminate. Esc/window close quits as before.
  - tests/test_sandbox.cpp (wired into tests/CMakeLists.txt and
    CMakeLists.txt isaec_core sources): 12 new cases — keyboard cardinals,
    diagonal normalization, pad rescale + Y flip, add-and-clamp, opposing
    cancel, dt/speed integration, containment at all walls, zero move /
    zero dt / negative speed, entity-larger-than-room centring.
  Verification (measured this session):
  - cmake --build build -j — clean (only the known
    third_party/lua-5.3.6 loslib.c tmpnam linker warning, pre-existing).
  - ctest — 1/1 pass; isaec_tests reports 108 cases, 0 failed.
  - SDL_VIDEODRIVER=dummy ./build/isaec_window slice 320 240 90 —
    90 frames, scene "white-box playtest room", draws 540, EXIT 0,
    est ~57 Hz; interactive keyboard/pad move NOT run (no display here).
  README progress row updated in the same commit as required.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `README.md` | 10 | 6 |
| `docs/handoff.md` | 28 | 8 |
| `include/isaec/engine/sandbox.hpp` | 75 | 0 |
| `src/engine/sandbox.cpp` | 75 | 0 |
| `src/platform/sdl_main.cpp` | 45 | 10 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_sandbox.cpp` | 135 | 0 |

#### Documentation

- `README.md`
- `docs/handoff.md`


## [0.1.17] - 2026-11-17

### Merged: [#91](https://github.com/caos-obliquo/tboi-recomp/pull/91) — docs(handoff): record the playtesting box landed [#90]

**Author:** @caos-obliquo  **Merged:** 2026-11-17  **Files:** 1 changed, +13/-12.

<details>
<summary>Pull request body</summary>

Updates `docs/handoff.md` to the post-#88 truth:

- §2/§3: PR #88 merged (9/9 green, run 44020322024) → `main` @ `fce5a9e`; verification lines re-mapped to the merged state.
- §3: records the release-record consequence of #88's merge — `version.yml` run 44020505173 succeeded and auto-opened checkless PR **#89** (GITHUB_TOKEN-created record PRs trigger no CI, cannot satisfy the 9 required contexts). Resolution tracked in #90 (established catch-up pattern: #81, #87).
- §4/§5: #79 stays OPEN until the owner witnesses an interactive run or waives; catch-up for #88 + this PR is the exact next step.

Refs #90. Note: this PR deliberately does not start #64/#66/#52/#3/#4/#35 (not mandatory — owner 2026-11-17).

</details>

#### Closes

- [` `] [#3](https://github.com/caos-obliquo/tboi-recomp/issues/3) Recover 655 native function signatures and bodies; unblock per-class attribution (open)
- [` `] [#4](https://github.com/caos-obliquo/tboi-recomp/issues/4) Attribute method names to all ~23 classes (blocked on #3) (open)
- [` `] [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) Wire the 76 metamethods from the generated spec into the runtime binding (open)
- [` `] [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) LZW (mode 0x01): the decoder over-produces past the recorded size; chunks after the first produce garbage (open)
- [` `] [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64) Audio: no audio code exists anywhere in the tree — add an injected Audio interface with null and SDL2 backends (open)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)
- [` `] [#81](https://github.com/caos-obliquo/tboi-recomp/pull/81) chore(release): record the eight unrecorded merges since v0.1.4 (bump to 0.1.12) [#74] (merged)
- [` `] [#87](https://github.com/caos-obliquo/tboi-recomp/pull/87) chore(release): record the three release-workflow merges (bump to 0.1.15) [#74] (merged)
- [` `] [#88](https://github.com/caos-obliquo/tboi-recomp/pull/88) feat(sandbox): white-box playtesting box — controllable room [#79] (merged)
- [` `] [#89](https://github.com/caos-obliquo/tboi-recomp/pull/89) chore(release): record PR #88 and bump the patch version (open)
- [` `] [#90](https://github.com/caos-obliquo/tboi-recomp/issues/90) Release record: catch up the #88 merge and the handoff docs PR — record PRs #89+ are checkless orphans (open)

#### Commits

- `9bc985e9` docs(handoff): record the playtesting box landed; #89 orphan open [#90]

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/handoff.md` | 13 | 12 |

#### Documentation

- `docs/handoff.md`


## [0.1.18] - 2026-12-12

### Merged: [#95](https://github.com/caos-obliquo/tboi-recomp/pull/95) — feat(bindings): translate the Vector and Color natives

**Author:** @caos-obliquo  **Merged:** 2026-11-18  **Files:** 11 changed, +1059/-277.

<details>
<summary>Pull request body</summary>

Closes #94. Corrects #38 and #40.

## What changed

The `Vector` and `Color` classes were implemented from public API documentation. The native functions behind their Lua closures were read from the reference binary (`isaac-ng.exe` v1.9.7.17.J460, sha256 `3bdfc8ba...`) and translated instead.

- **Vector** — 15 instance methods, `Vector.FromAngle` on the class table, `X`/`Y`, five arithmetic metamethods. `Clamp`/`Clamped` were previously absent. `Lerp`'s fourth argument is a clamp flag; it mutates the receiver and returns an alias. `Normalize`/`Resize` guard `len > 0` (zero and NaN untouched). `GetAngleDegrees` does not remap `-180 → 180`. Metamethods gained component-wise `vector * vector` and `vector / vector`.
- **Color** — `Reset`, `SetTint`, `SetColorize`, `SetOffset`, the undocumented `Lerp`, and `__mul`. The block at offsets 16..28 is the colorize RGBA. `__mul` mutates and aliases the left operand, matching the native.
- `Color:Lerp` and the corrected native addresses are recorded in `docs/binding-surface-findings.md` §18/§19; `README.md` Progress and `docs/HANDOFF.md` §25/§26 updated in the same commit.

## Verification

- `cmake --build build -j$(nproc)` succeeds.
- `ctest --test-dir build --output-on-failure`: **119 cases, 0 failed**.
- Oracle: 91 deterministic cases from the owned game under Wine via a probe mod, raw output outside the repository (`/tmp/opencode/isaec-oracle/raw.log`), probe removed after capture. The host was v1.9.7.12.J273, not the reference v1.9.7.17.J460: Vector natives are byte-identical after a `-0x2a640` shift except `Lerp`, which lost the clamp branch, so the reference disassembly remains authoritative for that one. `Color:Lerp` does not exist in the host and is static-only. The version difference is documented.

</details>

#### Closes

- [`x`] [#38](https://github.com/caos-obliquo/tboi-recomp/issues/38) Vector:Lerp takes a fourth boolean argument that the public API does not document (closed)
- [`x`] [#40](https://github.com/caos-obliquo/tboi-recomp/issues/40) Color: the four methods and __mul call into C++ that is not in the binary (closed)
- [`x`] [#94](https://github.com/caos-obliquo/tboi-recomp/issues/94) Vector: translate the 18 native methods and prove them against the live game (closed)

#### Commits

- `11e27228` feat(bindings): translate the Vector and Color natives [#94]
  The two classes were implemented from public API documentation, and the
  documentation is wrong in several places. The native functions behind their
  Lua closures were read from the reference binary and translated instead:
  * Vector: Clamp and Clamped exist and are now implemented; Clamp is not a
    class-table function. FromAngle is a class-table function, not a method.
    Lerp's fourth argument is a clamp flag, and Lerp mutates its receiver and
    returns an alias of it, rather than a new vector. Normalize and Resize
    leave zero and NaN vectors untouched. GetAngleDegrees does not remap
    -180 to 180.
  * Color: Reset, SetTint, SetColorize, SetOffset, __mul and the undocumented
    Lerp. The block at offsets 16..28 is the colorize RGBA, not padding.
    The registration-time function pointers differ from the vtable slots
    quoted in #40.
  Semantics were checked against the owned game under Wine through a probe
  mod (91 logged cases). The host was v1.9.7.12.J273, not the reference
  v1.9.7.17.J460; its Vector natives are byte-identical after a -0x2a640
  shift except Lerp, which lost the clamp branch, so the reference
  disassembly stays authoritative there. Color:Lerp does not exist in the
  host and is static-only. The probe was removed after capture.
  ctest: 119 cases, 0 failed.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 12 | 9 |
| `docs/HANDOFF.md` | 59 | 2 |
| `docs/binding-surface-findings.md` | 192 | 133 |
| `include/isaec/api/color.hpp` | 52 | 4 |
| `include/isaec/api/vector.hpp` | 63 | 22 |
| `src/api/color.cpp` | 80 | 1 |
| `src/api/color_lua.cpp` | 94 | 1 |
| `src/api/vector.cpp` | 114 | 25 |
| `src/api/vector_lua.cpp` | 72 | 12 |
| `tests/test_color.cpp` | 196 | 19 |
| `tests/test_vector.cpp` | 125 | 49 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/binding-surface-findings.md`


### Merged: [#98](https://github.com/caos-obliquo/tboi-recomp/pull/98) — feat(bindings): translate the RNG natives [#97]

**Author:** @caos-obliquo  **Merged:** 2026-11-18  **Files:** 11 changed, +736/-18.

<details>
<summary>Pull request body</summary>

## What

Translates the five `RNG` natives from the reference binary into C++ and binds them to a callable `RNG` class table:

- `GetSeed` `0x0040c3a0`
- `SetSeed` `0x007e8fe0`
- `RandomInt` `0x007e9020`
- `RandomFloat` `0x007e9080`
- `Next` `0x007e90f0`

The 16-byte payload is a seed plus three shift counts. `SetSeed` selects one of the 81 rows at `0x00b1f4c8` and clamps the row to 80, as the v1.9.7.17 binary does. The constructor installs seed `0xaa17414f` and row 35 `{5,9,7}` and ignores its arguments. `Next` returns the new seed; `RandomInt(0)` advances and returns 0; `RandomFloat` uses the exact float at `0x00ba9ff0`.

`tests/test_rng.cpp` covers the state, the clamp edges, fixed streams, the exact float values, zero-seed non-crash, callable-table shape and foreign userdata refusal. Suite: **128 cases, 0 failed**.

## Oracle status (partial)

The RNG probe was installed, but the Repentogon launcher did not start an `isaac-ng.exe` process in this session, so no numeric RNG fixtures were captured. The implementation is static-only for now; #97 remains open for the oracle. The host's `SetSeed` (`0x7df450`) also differs: it logs `RNG: Invalid ShiftIdx` and reads the table out of bounds instead of clamping, so it must not be used to probe that path.

## Docs

- `docs/binding-surface-findings.md` §25 — authoritative addresses, shift table, algorithms, zero-seed difference, tests.
- `docs/HANDOFF.md` §27 — in flight, dead end, next probe.
- `README.md` Progress — 362 implemented members, 28 native methods, 0/911 closure bodies.

Refs #97. Does not close #97: the oracle acceptance criterion is still open.

</details>

#### Closes

- [`x`] [#97](https://github.com/caos-obliquo/tboi-recomp/issues/97) RNG: translate the 5 native methods and validate seed streams against the live game (closed)

#### Commits

- `66e52b66` feat(bindings): translate the RNG natives [#97]
  The RNG class is the first stateful value class translated from the reference binary: GetSeed (0x0040c3a0), SetSeed (0x007e8fe0), RandomInt (0x007e9020), RandomFloat (0x007e9080) and Next (0x007e90f0), plus the callable constructor and the 16-byte xorshift state.
  The 81-row shift table at 0x00b1f4c8 is transcribed and clamped to row 80, matching v1.9.7.17. The zero seed does not abort the recompilation; that deliberate difference is documented, because the original executes INT3 there.
  tests/test_rng.cpp brings the suite to 128 cases, 0 failed. The numeric oracle is not yet captured: the Repentogon launcher did not start a game process in this session, so #97 stays open until a v1.9.7.17 host is probed. Docs §25, HANDOFF §27 and README Progress record the measured addresses and the gap.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 2 | 0 |
| `README.md` | 10 | 9 |
| `docs/HANDOFF.md` | 30 | 0 |
| `docs/binding-surface-findings.md` | 116 | 0 |
| `include/isaec/api/color_lua.hpp` | 5 | 9 |
| `include/isaec/api/rng.hpp` | 88 | 0 |
| `include/isaec/api/rng_lua.hpp` | 23 | 0 |
| `src/api/rng.cpp` | 101 | 0 |
| `src/api/rng_lua.cpp` | 130 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_rng.cpp` | 230 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/binding-surface-findings.md`


### Merged: [#101](https://github.com/caos-obliquo/tboi-recomp/pull/101) — feat(bindings): translate the Vector metamethod natives [#100]

**Author:** @caos-obliquo  **Merged:** 2026-11-18  **Files:** 7 changed, +142/-80.

<details>
<summary>Pull request body</summary>

## Summary

Translates the Vector metamethods that were still documented-API guesses:

- `__sub` 0xa10480, `__mul` 0xa104e0, `__div` 0xa105a0, `__unm` 0xa10660, `__tostring` 0x85e630.
- `__mul`/`__div` scale both components by the **other vector's x component**; they are not component-wise.
- The shared closure 0x8a8740 rejects non-Vector operands, so `v * 2`, `2 * v` and `v / 2` now raise Lua errors.
- `__unm` flips the sign bit; `__tostring` uses the native `%g %g` format.
- Removed the undocumented `vector_scale_divide` helper.

## Divergence recorded

The v1.9.7.12 Repentogon oracle host returned component-wise products and accepted scalars. The reference v1.9.7.17 binary does neither. §18.3 of `docs/binding-surface-findings.md` records both the host measurement and the reference behaviour; the reference wins for the recomp.

## Verification

- `cmake --build build -j$(nproc)` — succeeds (only the pre-existing third-party lua `tmpnam` warning).
- `ctest --test-dir build --output-on-failure` — 1/1, 128 cases, 0 failed.
- Tests cover corrected products, scalar rejection, sign-bit negation including `-0.0`, and `tostring`.

## Issue

References #100. Anchored to #35. Does not close #97 (RNG oracle remains open).

</details>

#### Closes

- [` `] [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) Wire the 76 metamethods from the generated spec into the runtime binding (open)
- [`x`] [#97](https://github.com/caos-obliquo/tboi-recomp/issues/97) RNG: translate the 5 native methods and validate seed streams against the live game (closed)
- [`x`] [#100](https://github.com/caos-obliquo/tboi-recomp/issues/100) Vector metamethods: translate __sub/__mul/__div/__unm/__tostring and match the base binary (closed)

#### Commits

- `4761c2b9` feat(bindings): translate the Vector metamethod natives [#100]
  The reference binary's __sub/__mul/__div/__unm/__tostring are now translated. __mul and __div use the other vector's x component for both components and reject non-Vector operands; the v1.9.7.12 oracle host did neither, so the divergence is documented and the reference binary wins. __unm flips the sign bit, __tostring formats with "%g %g".

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 7 | 7 |
| `docs/HANDOFF.md` | 24 | 0 |
| `docs/binding-surface-findings.md` | 35 | 17 |
| `include/isaec/api/vector.hpp` | 15 | 12 |
| `src/api/vector.cpp` | 16 | 8 |
| `src/api/vector_lua.cpp` | 18 | 19 |
| `tests/test_vector.cpp` | 27 | 17 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/binding-surface-findings.md`


### Merged: [#104](https://github.com/caos-obliquo/tboi-recomp/pull/104) — feat(bindings): translate the BitSet128 natives [#103](https://github.com/caos-obliquo/tboi-recomp/issues/103)

**Author:** @caos-obliquo  **Merged:** 2026-11-18  **Files:** 10 changed, +742/-8.

<details>
<summary>Pull request body</summary>

Closes #103.

Translates the nine `BitSet128` natives from the reference executable
(v1.9.7.17.J460, sha256 `3bdfc8ba...4616b`) into C++:

| member | address | shape |
|---|---|---|
| `Get(index)` | `0x0085e560` | bool |
| `Set(index, value)` | `0x0085e5c0` | — |
| `__band` | `0x0085e4d0` | new value |
| `__bor` | `0x0085e4f0` | new value |
| `__bxor` | `0x0085e510` | new value |
| `__bnot` | `0x00592200` | new value |
| `__eq` | `0x0085e530` | bool |
| `__tostring` | `0x0085e490` | text |
| constructor | `0x008bc330` | `BitSet128(low, high)` |

Behaviour recovered from the binary:

- Payload is four 32-bit words; the generated field class already supplies
  `l` at offset 0 and `h` at offset 8 as `Int64`.
- `Get` returns false and `Set` is a no-op for a negative index or an index
  of 128 or more — the recovered bounds check, not a Lua error.
- The bitwise metamethods are non-mutating: they build and return a new
  `BitSet128`. A non-`BitSet128` operand raises the native's error.
- `__tostring` is exactly `BitSet128: %016llx%016llx`, high half first.

No game-side oracle is needed: every one of these bodies is pure arithmetic
over the payload, so the static translation is the whole result.

Tests: `tests/test_bitset128.cpp` covers every word boundary, the
out-of-range paths, set/clear, non-mutation, equality, the exact text, the
constructor halves and the foreign-operand errors. Suite is **138 cases,
0 failed** (was 128). Build and `ctest` both green locally.

Docs: `docs/binding-surface-findings.md` §26 (authoritative addresses),
`docs/HANDOFF.md` §29, README Progress now 372 implemented members and
42 translated native methods.

</details>

#### Closes

- [`x`] [#103](https://github.com/caos-obliquo/tboi-recomp/issues/103) BitSet128: translate Get/Set and the bitwise metamethods (closed)

#### Commits

- `1c9e0acc` feat(bindings): translate the BitSet128 natives [#103](https://github…
  ….com/caos-obliquo/tboi-recomp/issues/103)
  Translate the nine `BitSet128` natives from the reference executable
  (v1.9.7.17.J460, sha256 3bdfc8ba...4616b) into C++: `Get` (0x0085e560),
  `Set` (0x0085e5c0), `__band` (0x0085e4d0), `__bor` (0x0085e4f0),
  `__bxor` (0x0085e510), `__bnot` (0x00592200), `__eq` (0x0085e530),
  `__tostring` (0x0085e490) and the callable constructor (0x008bc330).
  The payload is four 32-bit words. `Get` returns false for a negative index
  or an index of 128 or more and `Set` ignores both, which is what the
  recovered bounds checks do rather than a Lua error. The bitwise operators
  build a new value and never mutate the receiver; a non-`BitSet128` operand
  raises the same error the native does. `__tostring` prints the high half
  first: `BitSet128: %016llx%016llx`.
  The class table is callable, matching the other value types. `tests/
  test_bitset128.cpp` covers every word boundary, the out-of-range paths,
  set/clear, non-mutation, equality, the exact text, the constructor halves
  and the foreign-operand errors; the suite is 138 cases, 0 failed (was 128).
  Addresses and reasoning are in docs/binding-surface-findings.md §26, the
  handoff note in docs/HANDOFF.md §29, and the Progress table in README.md
  now reads 372 implemented members and 42 translated native methods.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 2 | 0 |
| `README.md` | 9 | 8 |
| `docs/HANDOFF.md` | 24 | 0 |
| `docs/binding-surface-findings.md` | 114 | 0 |
| `include/isaec/api/bitset128.hpp` | 79 | 0 |
| `include/isaec/api/bitset128_lua.hpp` | 26 | 0 |
| `src/api/bitset128.cpp` | 72 | 0 |
| `src/api/bitset128_lua.cpp` | 187 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_bitset128.cpp` | 228 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/binding-surface-findings.md`


### Merged: [#112](https://github.com/caos-obliquo/tboi-recomp/pull/112) — feat(codec): decode mode 0x02 chunked entries [#110]

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 15 changed, +896/-252.

<details>
<summary>Pull request body</summary>

Implements the mode 0x02 chunked decoder measured on the installed `repentance.a`. Closes the implementation criteria in #110.

## What changed

- `ArchiveCodec::decode_chunked` (`src/data/codec.cpp`): four-byte LE chunk headers, `len = raw & 0x7fffffff`, `len == 0x400` copied verbatim, every other chunk inflated with `inflateInit2(-15)`, output stops at the declared entry size and is truncated on overshoot. Rejects `len > 0x7ff`, truncated chunks and chunks that overrun the next entry offset.
- `Archive::decode` routes non-stored mode 0x02 entries through it; stored records still copy at `offset + 9`.
- zlib becomes a core dependency (the NDK sysroot already ships libz).
- Retracted PRNG class, its generator and `tests/prng_fixtures.inc` deleted. Chunk tests use real raw-DEFLATE streams from `tests/zip_fixture.hpp`.
- Python reference (`tools/isaac-archive.py`) now decodes the same framing; `decode_prng` removed.
- Docs: §6 scope correction, §9.0 measured correction, §9.4/§9.5 rewritten, new §9.6 framing, §10 opening/10.1 corrected. HANDOFF §30.1 records the outcome. README codec row and test counts updated.
- New `tools/probe_mode2_chunks.py` reproduces the split.

## Measurements (`repentance.a`, 4180 mode 0x02 entries)

| arm | entries | result |
|---|---|---|
| stored record | 378 | 378 PNG, all valid |
| chunked decoded | 1155 | 203 PNG (203/203 CRC+IDAT valid), 859 XML, 20 text, 17 RIFF, 56 binary |
| unresolved | 2647 | full declared size but no known magic, not text; fails explicitly |

Opt-in test output: `4180 entries, 1533 decoded, 581 PNG, 581 PNG valid, 378 stored PNG`. Probe `--all`: `decoded=1155 failed_short=2647`, `png=203`.

Two doc claims are retracted with this data:
1. every mode 0x02 entry carries a nine-byte header — only stored records do;
2. `0x400` chunks are PRNG-XORed — the PNG CRCs prove they are verbatim.

The 2647-entry third arm is documented as open, not asserted.

## Verification

- `cmake --build build -j8` clean
- `./build/tests/isaec_tests`: 145 cases, 0 failed
- `ISAEC_TBOI_ARCHIVE=.../repentance.a ./build/tests/isaec_tests`: same, with the real-archive case green
- `python3 tools/probe_mode2_chunks.py <archive> --all` agrees with the C++ counts

No game bytes are committed; the real-archive test is silent unless the env var is set.

Note: this branch contains the docs retraction commit from #111, and rewrites parts of it, so #111 can be closed as superseded once this lands.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)
- [`x`] [#111](https://github.com/caos-obliquo/tboi-recomp/pull/111) docs(codec): retract mode 0x02 PRNG claim, record MiniZ chain [#109] (closed)

#### Commits

- `897d64d8` docs(codec): retract mode 0x02 PRNG claim, record MiniZ chain [#109]
  REA/Ghidra analysis of the shipped isaac-ng.exe shows mode 0x02 is a MiniZ chunk stream whose stored blocks are XORed by the PRNG at 0xaa93e0; the compressed path calls 0xa85710 with no PRNG XOR. The previous docs described a whole-entry PRNG keystream and therefore misdiagnosed the 1406-entry noise result. Also correct the LCG multiplier word order and seed preparation transcription. Verification only: no production code changed; implementation follows in #110.
- `e3ba4b72` fix(codec): correct mode-0x02 PRNG seed preparation in C++ [#52]
  The seed prep for the 64-bit LCG at 0xaa93e0 was wrong: it applied the
  (seed>>9) XOR before the (h<<8), the binary applies it after. Proven by
  instruction-level evidence (Ghidra read_function_instructions,
  ev_ea9666e3e700c4a5a0be1a326b339d94056ad29f255019bd2a0a56b1d4925ab5) and
  by Kuna 1.906 standalone decompile of 0xaa93e0.
  Correct: h = (((seed<<15)^seed)<<8) ^ (seed>>9) ^ seed
  (state_lo = h, state_hi = seed)
  tests/prng_fixtures.inc regenerated from new standalone reference
  tools/gen_prng_fixtures.py (self-contained, no import of the user-owned
  tools/isaac-archive.py, which still carries the old prep). isaec_tests
  108/108, ctest green.
  NOTE: fixtures remain self-referential (C++ vs Python reference), not
  validated against game data. Stronger check on real mode-0x02 archives
  produced ZERO known magics on all entries tried; the keystream is a
  stored buffer consumed through vtable slot +0xc, not an inline XOR, and
  the dispatcher seed is *(a0+12)+8, not obviously an entry field. Mode
  0x02 remains UNVALIDATED against the game. See docs/rea-gap-analysis.md.
- `ca53bac2` feat(codec): decode mode 0x02 chunked entries [#110](https://github.c…
  …om/caos-obliquo/tboi-recomp/issues/110)
  Mode 0x02 is not a whole-entry PRNG stream. Measured on the installed
  repentance.a: each non-stored entry is a sequence of four-byte little-endian
  chunk headers. Length is `raw & 0x7fffffff`; the top bit is set on the final
  chunk and nowhere else (1155/1155 decoded entries, `other = 0`). A chunk whose
  length is exactly 0x400 is stored verbatim; every other chunk is an independent
  raw-DEFLATE stream. Output stops at the declared entry size, never at the sum of
  chunk lengths, because that sum walks past the entry into the next one.
  Measured split of 4180 mode 0x02 entries: 378 stored records (378 PNGs, all
  valid), 1155 chunked entries decoded (203 PNG, 859 XML, 20 text, 17 RIFF, 56
  other; 203/203 PNGs pass full CRC and IDAT) and 2647 unresolved entries. The
  2647 assemble to the declared size but match no known magic and resist the PRNG
  and bogocrypt1 candidates tried; they now fail explicitly rather than returning
  noise. `ArchiveCodec::decode_chunked` uses zlib `inflateInit2(-15)` and makes
  zlib a core dependency, which the NDK sysroot already ships.
  This retracts the docs claim that every mode 0x02 entry has a nine-byte record
  header (only stored records do) and the claim that 0x400 chunks are PRNG-XORed
  (the PNG CRCs prove they are verbatim). The retracted PRNG class, its fixture
  generator and `tests/prng_fixtures.inc` are deleted. Chunk tests build real
  raw-DEFLATE streams via `tests/zip_fixture.hpp`; the opt-in real-archive test
  runs when `ISAEC_TBOI_ARCHIVE` is set and reported 4180 entries, 1533 decoded,
  581 PNGs, all valid. No game bytes are committed.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 8 | 0 |
| `README.md` | 5 | 5 |
| `docs/HANDOFF.md` | 80 | 0 |
| `docs/arch000-format.md` | 171 | 50 |
| `include/isaec/data/codec.hpp` | 19 | 1 |
| `src/data/archive.cpp` | 13 | 2 |
| `src/data/codec.cpp` | 76 | 50 |
| `tests/CMakeLists.txt` | 4 | 0 |
| `tests/prng_fixtures.inc` | 0 | 26 |
| `tests/test_archive.cpp` | 97 | 11 |
| `tests/test_codec.cpp` | 109 | 52 |
| `tests/zip_fixture.hpp` | 34 | 0 |
| `tools/README.md` | 1 | 0 |
| `tools/isaac-archive.py` | 48 | 55 |
| `tools/probe_mode2_chunks.py` | 231 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/arch000-format.md`
- `tools/README.md`


### Merged: [#113](https://github.com/caos-obliquo/tboi-recomp/pull/113) — fix(android): cross-build a static libpng for arm64-v8a [#16]

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 4 changed, +75/-31.

<details>
<summary>Pull request body</summary>

Closes the configure/link half of #16. The NDK sysroot has zlib but no libpng; the old toolchain forced ISAEC_WITH_PNG=OFF and the pkg-config fallback silently linked host libpng, which failed at link time.

- CMake fetches pinned libpng 1.6.44 (FetchContent, static, no tests/tools) for ANDROID; host discovery unchanged.
- toolchain-android-arm64.cmake no longer forces PNG off.
- CI drops host libpng-dev, asserts ISAEC_PNG_FOUND=ON, and verifies the first libpng archive member is EM_AARCH64.

Verification in this PR is the CI android-arm64 job; there is no NDK on the authoring host. Host build unaffected: 138 cases, 0 failed on main.

Still open on #16: the APK that consumes this library (SDL2 Activity + Gradle), and an on-device decode.

</details>

#### Closes

- [`x`] [#16](https://github.com/caos-obliquo/tboi-recomp/issues/16) Android builds link the host libpng; a cross-built one is required to ship (closed)

#### Commits

- `374e5b65` fix(android): cross-build a static libpng for arm64-v8a [#16](https:/…
  …/github.com/caos-obliquo/tboi-recomp/issues/16)
  The Android toolchain forced ISAEC_WITH_PNG=OFF because the NDK sysroot
  ships no libpng, and the pkg-config fallback resolved against host
  packages: configure succeeded, then the link failed with 'unable to find
  library -lpng16'. The consequence was that an Android build could not
  decode a single image.
  Fetch a pinned libpng at configure time and build it static for the
  target ABI instead. zlib is the NDK's own, found before libpng configures
  because libpng's CMake requires a ZLIB target.
  The CI job drops the host libpng-dev install it used to need, asserts
  ISAEC_PNG_FOUND=ON in the cache, and reads e_machine from the first
  archive member to prove the fetched library is AArch64 rather than a
  host archive.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 33 | 10 |
| `CMakeLists.txt` | 33 | 3 |
| `README.md` | 5 | 7 |
| `cmake/toolchain-android-arm64.cmake` | 4 | 11 |

#### Documentation

- `README.md`


### Merged: [#114](https://github.com/caos-obliquo/tboi-recomp/pull/114) — feat(android): package the slice as an arm64 debug APK [#66]

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 9 changed, +242/-15.

<details>
<summary>Pull request body</summary>

Stacked on #113 (libpng). Retarget to main once #113 merges.

- CMake: SDL2 2.32.10 via FetchContent on Android, shared; new `main` shared library target containing the slice.
- src/platform/android_main.cpp: SDL_main adapter starting the white-box slice at 1280x720, play-until-close. No game data, no archive picker.
- src/platform/sdl_main.cpp: main() renamed isaec_window_main; desktop main() kept behind ISAEC_ANDROID.
- android/: Gradle project, one Activity extending SDLActivity, arm64-v8a, no vendored SDL Java (CI passes -PsdlJavaDir).
- CI: new android-apk job builds the APK, asserts libmain.so + libSDL2.so, uploads the artifact.

Not yet: on-device run, touch input, sideload doc. Those stay open on #66.

</details>

#### Closes

- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [` `] [#113](https://github.com/caos-obliquo/tboi-recomp/pull/113) fix(android): cross-build a static libpng for arm64-v8a [#16] (merged)

#### Commits

- `2a265b7e` feat(android): package the slice as an arm64 debug APK [#66](https://…
  …github.com/caos-obliquo/tboi-recomp/issues/66)
  The Android build produced an object file and nothing runnable: no SDL2,
  no Activity, no APK. This adds the missing packaging while keeping every
  third-party source out of the tree.
  - CMake fetches SDL2 2.32.10 on Android and builds it shared, because
    SDLActivity loads libSDL2.so by name.
  - src/platform/android_main.cpp supplies SDL_main and starts the white-box
    slice; sdl_main.cpp exposes isaec_window_main and keeps main() for the
    desktop binary only.
  - android/ is a minimal Gradle project: one Activity extending SDLActivity,
    arm64-v8a only, no assets and no game data.
  - A new android-apk CI job downloads SDL2 and Gradle, builds the debug APK,
    asserts libmain.so and libSDL2.so are packaged, and uploads the artifact.
  Still open on #66: running it on a physical device and sideload docs.
  Touch input is not implemented; the slice is pad/keyboard only for now.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 61 | 0 |
| `CMakeLists.txt` | 44 | 13 |
| `android/app/build.gradle` | 51 | 0 |
| `android/app/src/main/AndroidManifest.xml` | 19 | 0 |
| `android/app/src/main/java/org/caos/isaec/MainActivity.java` | 15 | 0 |
| `android/build.gradle` | 3 | 0 |
| `android/settings.gradle` | 15 | 0 |
| `src/platform/android_main.cpp` | 26 | 0 |
| `src/platform/sdl_main.cpp` | 8 | 2 |


### Merged: [#118](https://github.com/caos-obliquo/tboi-recomp/pull/118) — docs(android): record the APK that exists and the on-device gap [#66]

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 3 changed, +56/-8.

<details>
<summary>Pull request body</summary>

Docs-only. Updates README (APK packaging, #16 resolved), HANDOFF §12 (10 required contexts incl. android-apk), new HANDOFF §31 (measured APK contents, missing device run, Maven flake lesson), roadmap Phase 6.

No code. Issue: #66.

</details>

#### Closes

- [`x`] [#16](https://github.com/caos-obliquo/tboi-recomp/issues/16) Android builds link the host libpng; a cross-built one is required to ship (closed)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)

#### Commits

- `c5de400f` docs(android): record the APK that exists and the on-device gap [#66]…
  …(https://github.com/caos-obliquo/tboi-recomp/issues/66)

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 12 | 3 |
| `docs/HANDOFF.md` | 40 | 2 |
| `docs/roadmap.md` | 4 | 3 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/roadmap.md`


### Merged: [#106](https://github.com/caos-obliquo/tboi-recomp/pull/106) — fix(tools): port the game's LZW chunk dictionary

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 100 changed, +29843/-3.

<details>
<summary>Pull request body</summary>

## Summary

Brings the C++ LZW path to parity with the Python reference and the natives recovered from the shipped binary:

- one dictionary persists across the 4-byte-length-prefixed chunks of a mode-0x01 entry (only the bit reader is per-chunk)
- code width grows **before** each read (`while (1 << width) <= next_code`), never after an insert
- a code above `next_code` aborts the chunk, mirroring the binary's `"ERROR! wrong code %u"` early return
- `decode_lzw` walks the **compressed** span (next entry's offset minus this one's; last entry runs to end of archive), not the recorded size (the DECOMPRESSED length, 51228 for items.xml)
- the byte-accumulator bit reader (`acc = acc<<8 | byte; code = acc >> bits-width`) is structurally identical to `0xa85090`

Native VAs (static, in disassembly): `0xa85020` emit / chain walk, `0xa850f0` dictionary init (4096 slots, `next_code=0x100`, width 8), `0xa85090` bit reader, `0xa85320` chunk decode, `0xa69090` refill buffer (passes the same dictionary object per chunk), `0xa68c50` mode dispatch.

New in commit `be382ba` (previous commit `69a25ab` was Python-only):

- `src/data/codec.cpp` is now the same state machine as the reference; `Archive::decode` accepts mode 0x01, passes the compressed span, and truncates to the recorded size. The old "diverges on real archives" refusal is removed.
- `tools/gen_lzw_fixtures.py` generates six synthetic fixtures (no game bytes committed) covering width growth, multi-chunk dictionary persistence, span-vs-size behaviour and the container truncation path. Generated expectations come from `tools/isaac-archive.py`, so the C++ port is checked against the reference rather than itself.
- `docs/arch000-format.md` §6/§6.1/§8/§9, `docs/HANDOFF.md`, `tools/README.md` and `README.md` no longer describe LZW as unrecovered; they cite the REA/Ghidra Evidence IDs for the four natives above.

## Verified

- `./build/tests/isaec_tests`: **141 cases, 0 failed**; `ctest --test-dir build --output-on-failure`: 1/1 passed.
- Negative control: reinstating per-chunk `state.reset()` fails `codec_lzw_matches_reference_decoder`, `codec_lzw_dictionary_persists_across_chunks` and `archive_decode_of_an_lzw_entry_matches_the_reference_decoder`. The line was restored and the suite re-run green.
- Python reference result (unchanged from `69a25ab`): `config.a` entry 14 (`resources/items.xml`) decodes to exactly **51228 bytes** of valid XML, first item `The Sad Onion` id=1. All 24 `config.a` entries extract at recorded sizes.

## Known gaps

- No game-side oracle run against the running game; agreement is between disassembly, Python and C++. A witnessed run is still needed (#79 covers the interactive-witness question). **#52 stays open** (partially advanced).
- Mode 0x02 remains unverified and is still refused by `Archive::decode`.
- This PR also contains `HANDOFF.md` (deepseek's handoff note, already stale) and `build-input/` (~20 MB of CMake output), committed at the owner's explicit instruction. The "commit the tool, not its output" rule is knowingly overridden by the owner for those files; the new LZW fixtures are synthetic only.

Refs #52.

</details>

#### Closes

- [`x`] [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) LZW (mode 0x01): the decoder over-produces past the recorded size; chunks after the first produce garbage (closed)
- [` `] [#79](https://github.com/caos-obliquo/tboi-recomp/issues/79) Playtesting box: the mandatory next deliverable (definition and scope) (open)

#### Commits

- `25b57f1e` fix(tools): port the game's LZW chunk dictionary [#52](https://github…
  ….com/caos-obliquo/tboi-recomp/issues/52)
  The game's mode-0x01 decoder keeps one dictionary across the
  4-byte-length-prefixed chunks of an entry; only the bit reader is
  per-chunk. Code width grows BEFORE each read (while (1 << width) <=
  next_code), never after an insert, and a code above next_code aborts
  the chunk like the binary's "ERROR! wrong code" early return. The old
  port reset the table per chunk and grew width after insert, so output
  was garbage from byte 1024 = end of chunk 0 onward.
  Verified against config.a (reference exe's install): entry 14
  (items.xml) decodes to exactly 51228 bytes of valid XML (Sad Onion id=1
  first); all 22 XML entries parse (ambush.xml and entry 11 are
  multi-root, not corrupt); all 24 entries extract at recorded sizes;
  old decoder produces garbage from byte 1024.
  Refs #52. The C++ codec (src/data/codec.cpp decode_lzw) still carries
  the old logic — Python reference and C++ now diverge by design; parity
  and the arch000-format doc update are follow-ups, #52 stays open.
  Also commits deepseek's top-level HANDOFF.md and build-input/ at the
  owner's explicit instruction. build-input/ is CMake build output
  (~20 MB cache/makefiles/binaries), not source.
- `df77ea6c` fix(codec): port the reference LZW dictionary to C++ [#52]
  The Python reference rebuilt the dictionary per chunk, grew the code width after insertion, and walked the recorded decompressed size as if it were the compressed span. The C++ codec still did all three, and Archive::decode refused mode 0x01 outright.\n\nNative evidence from REA/Ghidra on isaac-ng.exe (sha256 3bdfc8ba...): init 0xa850f0, bit reader 0xa85090, emit 0xa85020, chunk loop 0xa85320, dispatch 0xa68c50. Evidence IDs and VAs are recorded in docs/arch000-format.md 6.1 and docs/HANDOFF.md 30.\n\nC++ now mirrors the native/Python state machine, walks the compressed span, and the archive layer truncates to the recorded size. Generated fixtures and tests cover width growth, multi-chunk persistence, span-vs-size, and the container path. Negative control (per-chunk reset) fails 3 LZW tests; suite is 141 cases, 0 failed.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 40 | 0 |
| `README.md` | 3 | 3 |
| `build-input/CMakeCache.txt` | 454 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeCCompiler.cmake` | 86 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeCXXCompiler.cmake` | 103 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeDetermineCompilerABI_C.bin` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeDetermineCompilerABI_CXX.bin` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeSystem.cmake` | 15 | 0 |
| `build-input/CMakeFiles/4.4.5/CompilerIdC/CMakeCCompilerId.c` | 945 | 0 |
| `build-input/CMakeFiles/4.4.5/CompilerIdC/a.out` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CompilerIdCXX/CMakeCXXCompilerId.cpp` | 954 | 0 |
| `build-input/CMakeFiles/4.4.5/CompilerIdCXX/a.out` | 0 | 0 |
| `build-input/CMakeFiles/CMakeConfigureLog.yaml` | 5104 | 0 |
| `build-input/CMakeFiles/CMakeDirectoryInformation.cmake` | 16 | 0 |
| `build-input/CMakeFiles/InstallScripts.json` | 9 | 0 |
| `build-input/CMakeFiles/Makefile.cmake` | 169 | 0 |
| `build-input/CMakeFiles/Makefile2` | 340 | 0 |
| `build-input/CMakeFiles/TargetDirectories.txt` | 27 | 0 |
| `build-input/CMakeFiles/cmake.check_cache` | 1 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/DependInfo.cmake` | 30 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/build.make` | 226 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/cmake_clean.cmake` | 25 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/cmake_clean_target.cmake` | 3 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.internal` | 1430 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.make` | 2048 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.ts` | 2 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/depend.make` | 2 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/flags.make` | 12 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/link.txt` | 2 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/progress.make` | 10 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/archive.cpp.o.d` | 192 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/codec.cpp.o.d` | 90 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/collection.cpp.o.d` | 115 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/image.cpp.o.d` | 96 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/source.cpp.o.d` | 190 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/clock.cpp.o.d` | 111 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/engine.cpp.o.d` | 154 | 0 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/input.cpp.o.d` | 41 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/DependInfo.cmake` | 25 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/build.make` | 135 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/cmake_clean.cmake` | 14 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.internal` | 410 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.make` | 893 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.ts` | 2 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/depend.make` | 2 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/flags.make` | 10 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/link.d` | 124 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/link.txt` | 1 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/progress.make` | 4 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/src/platform/null_main.cpp.o.d` | 150 | 0 |
| `build-input/CMakeFiles/isaec_headless.dir/src/platform/null_renderer.cpp.o.d` | 110 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/DependInfo.cmake` | 32 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/build.make` | 258 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/cmake_clean.cmake` | 29 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/cmake_clean_target.cmake` | 3 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.internal` | 1314 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.make` | 1774 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.ts` | 2 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/depend.make` | 2 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/flags.make` | 10 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/link.txt` | 2 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/progress.make` | 12 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/binding.cpp.o.d` | 135 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/color.cpp.o.d` | 24 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/color_lua.cpp.o.d` | 123 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/field_class.cpp.o.d` | 126 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/field_classes_generated.cpp.o.d` | 24 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/lua_value.cpp.o.d` | 39 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/posvel_lua.cpp.o.d` | 125 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/registry.cpp.o.d` | 121 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/vector.cpp.o.d` | 80 | 0 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/vector_lua.cpp.o.d` | 123 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/DependInfo.cmake` | 26 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/build.make` | 150 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/cmake_clean.cmake` | 16 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.internal` | 955 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.make` | 1912 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.ts` | 2 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/depend.make` | 2 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/flags.make` | 10 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/link.d` | 124 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/link.txt` | 1 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/progress.make` | 5 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_input.cpp.o.d` | 236 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_main.cpp.o.d` | 185 | 0 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_renderer.cpp.o.d` | 281 | 0 |
| `build-input/CMakeFiles/progress.marks` | 1 | 0 |
| `build-input/CTestTestfile.cmake` | 8 | 0 |
| `build-input/Makefile` | 905 | 0 |
| `build-input/Testing/Temporary/CTestCostData.txt` | 2 | 0 |
| `build-input/Testing/Temporary/LastTest.log` | 120 | 0 |
| `build-input/cmake_install.cmake` | 88 | 0 |
| `build-input/isaec_headless` | 0 | 0 |
| `build-input/isaec_window` | 0 | 0 |
| `build-input/tests/CMakeFiles/CMakeDirectoryInformation.cmake` | 16 | 0 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/DependInfo.cmake` | 34 | 0 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/build.make` | 279 | 0 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/cmake_clean.cmake` | 32 | 0 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/compiler_depend.internal` | 2211 | 0 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/compiler_depend.make` | 2959 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`


### Merged: [#108](https://github.com/caos-obliquo/tboi-recomp/pull/108) — feat(tools): add game-side LZW oracle [#107]

**Author:** @caos-obliquo  **Merged:** 2026-11-19  **Files:** 7 changed, +223/-3.

<details>
<summary>Pull request body</summary>

Game-side oracle for the mode 0x01 LZW work tracked by #107, itself a follow-up to #52. **Do not merge yet** — this is for review only.

### What lands

- `src/tools/lzw_oracle.cpp`: reads an archive path at runtime, requires mode `0x01`, decodes every entry through `Archive::decode`, and writes a framed binary stream to stdout (u32 LE index, u32 LE decoded size, raw bytes). Ships no game data.
- `tools/check_lzw_oracle.py`: loads `tools/isaac-archive.py`, runs the C++ oracle on a user-supplied archive, parses the framed stream, and compares every entry byte-for-byte with the Python reference. It also parses any XML entry and checks `items.xml` is exactly 51228 bytes and contains The Sad Onion (`id="1"`).
- `CMakeLists.txt`: new `isaec_lzw_oracle` target, links only `isaec_core`, same `-Wall -Wextra` as the other executables.
- `include/isaec/data/archive.hpp`: stale comment claiming mode `0x01` diverges/gets refused replaced — mode `0x01` now decodes via the compressed span and truncates to the recorded size; only non-stored mode `0x02` is refused.
- Docs: `docs/HANDOFF.md` §31, `README.md` #107 row, `tools/README.md` checker row.

### Evidence

- `cmake --build build -j4` — green (only the pre-existing vendored-Lua `tmpnam` warning).
- `ctest --test-dir build --output-on-failure` — 1/1 passed; `isaec_tests` 141 cases, 0 failed.
- `python3 tools/check_lzw_oracle.py . "$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/resources/packed/config.a"` — `entries: 24 (C++ records: 24)`, `result: 24/24 entries match`, exit 0. Entry 14 (`items.xml`) = 51228 bytes, sha256 prefix `4fbad99276`; entry 0 = 25894 bytes, prefix `e88c04f127`.
- Negative control 1: per-chunk `state.reset()` in `decode_lzw` (`src/data/codec.cpp`) → checker `3/24 entries match`, exit 1 (21 BYTE mismatches). Restored; checker green again.
- Negative control 2: `span = size` instead of `cipher_span(index)` in `Archive::decode` (`src/data/archive.cpp`) → oracle exits 1 (`entry 9 runs past the end of the file`). Restored; checker green again.
- `git diff --check` clean. No game bytes committed.

### REA / Ghidra references

`isaac-ng.exe` SHA256 `3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b`; mode dispatch `0xa68c50`; init `0xa850f0` (`ev_2ba7fae00f476b26809b438919f98d5f79ea9ab52bb30d9d99b40a3ff9939edd`); bit reader `0xa85090` (`ev_022dd8441b68bb8c05295291c706d5d4c3ce7141b14d471b0290afe8c337b690`); emit `0xa85020` (`ev_7e10cbc6d1e68acef69eb4da7e34bfa2845aa5793a7b77352d107fc3a0414a99`); chunk loop `0xa85320` (`ev_8f84fe3f86c05c3868f6e941f6039201a6865ca0993510ef59215363fb12152e`). These were cited in docs and in the #52/#107 issue comments.

### Scope / stacking

- This branch starts at `be382ba` on `fix/52-lzw-decoder`, so the diff against `main` currently also shows the two commits from #106 / PR #106. If #106 lands first this PR shrinks to just `6484eb4`. No merge performed here.
- Mode `0x02` PRNG remains unverified and refused — explicitly out of scope.
- Issues #52 and #107 were closed with Resolved evidence comments; this PR is the remaining review artifact.

</details>

#### Closes

- [`x`] [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52) LZW (mode 0x01): the decoder over-produces past the recorded size; chunks after the first produce garbage (closed)
- [` `] [#106](https://github.com/caos-obliquo/tboi-recomp/pull/106) fix(tools): port the game's LZW chunk dictionary (merged)
- [`x`] [#107](https://github.com/caos-obliquo/tboi-recomp/issues/107) Game-side oracle for mode 0x01 LZW parity (#52 follow-up) (closed)

#### Commits

- `f3eba4e1` feat(tools): add a game-side oracle for the LZW decoder [#107](https:…
  …//github.com/caos-obliquo/tboi-recomp/issues/107)

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 9 | 0 |
| `README.md` | 2 | 0 |
| `docs/HANDOFF.md` | 27 | 0 |
| `include/isaec/data/archive.hpp` | 4 | 3 |
| `src/tools/lzw_oracle.cpp` | 59 | 0 |
| `tools/README.md` | 1 | 0 |
| `tools/check_lzw_oracle.py` | 121 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `tools/README.md`


### Merged: [#122](https://github.com/caos-obliquo/tboi-recomp/pull/122) — docs(handoff): record the LZW oracle as implemented [#107]

**Author:** @caos-obliquo  **Merged:** 2026-11-23  **Files:** 2 changed, +12/-11.

<details>
<summary>Pull request body</summary>

Follow-up to #108. README row #107 now says done, HANDOFF §31 says implemented/run/negative-controlled, and §32's suite count is corrected from 152 to the measured 148.

</details>

#### Closes

- [`x`] [#107](https://github.com/caos-obliquo/tboi-recomp/issues/107) Game-side oracle for mode 0x01 LZW parity (#52 follow-up) (closed)
- [` `] [#108](https://github.com/caos-obliquo/tboi-recomp/pull/108) feat(tools): add game-side LZW oracle [#107] (merged)

#### Commits

- `8ad4e27e` docs(handoff): record the LZW oracle as implemented and correct the s…
  …uite count [#107](https://github.com/caos-obliquo/tboi-recomp/issues/107)

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 11 | 10 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`


### Merged: [#127](https://github.com/caos-obliquo/tboi-recomp/pull/127) — feat(data): parse ANM2 animation documents [#124]

**Author:** @caos-obliquo  **Merged:** 2026-11-23  **Files:** 10 changed, +988/-17.

<details>
<summary>Pull request body</summary>

Closes the Phase 1 loader gate in docs/roadmap.md.

Adds `isaec::data::parse_anm2`: a hand-rolled reader for the ANM2 XML dialect (no XML dependency), producing spritesheets, layers, nulls, events and per-animation root/layer/null timelines with triggers. Frame fields are position, pivot, crop, size, delay, scale, rotation, RGBA tint and offsets, visible, interpolated.

Evidence, run 2026-11-23 against user-owned installs with `ISAEC_TBOI_ARCHIVE`:
| archive | entries | decoded | PNG valid | ANM2 parsed | root+layer frames |
| repentance.a | 4180 | 1533 | 581 | 833/833 | 88147 |
| afterbirthp.a | 10367 | 3472 | 971 | 2249/2249 | 193801 |
| afterbirth.a | 2647 | 1102 | 0 | 1022/1022 | 63549 |

Suite 148 -> 159 cases, 0 failed. Synthetic fixtures only; no game bytes.

Two tolerances came from the data, not from guessing: `Name="" FrameNum="0"` placeholders exist in shipped documents, and some animations reference layers the document does not define. Both are kept (blank animations are never found by name; dangling ids are counted in `Anm2::dangling_references`), while structural damage is still fatal.

Docs: new docs/anm2-format.md; HANDOFF §34 plus duplicate §31 renumbered to §33; roadmap Phase 1 loader ticked; README progress row. Note this exceeds the 250-line guideline (~700 lines of code+fixtures); splitting the parser from its tests would leave neither half reviewable.

</details>

#### Commits

- `43beddb6` feat(data): parse ANM2 animation documents [#124](https://github.com/…
  …caos-obliquo/tboi-recomp/issues/124)

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `README.md` | 3 | 2 |
| `docs/HANDOFF.md` | 38 | 2 |
| `docs/anm2-format.md` | 102 | 0 |
| `docs/roadmap.md` | 3 | 3 |
| `include/isaec/data/anm2.hpp` | 129 | 0 |
| `src/data/anm2.cpp` | 386 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_anm2.cpp` | 309 | 0 |
| `tests/test_archive.cpp` | 16 | 10 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`
- `docs/roadmap.md`


### Merged: [#131](https://github.com/caos-obliquo/tboi-recomp/pull/131) — feat(engine): play ANM2 animations and draw a real document [#128]

**Author:** @caos-obliquo  **Merged:** 2026-11-24  **Files:** 13 changed, +1086/-64.

<details>
<summary>Pull request body</summary>

Closes #128.

Adds the player the #124 loader was missing, plus one visible path.

## What landed
- `AnimationPlayer` (`include/isaec/engine/animation.hpp`, `src/engine/animation.cpp`): root/layer/null timelines advance from each key's `Delay` at `Info@Fps`; fractional frames accumulate; whole frames are crossed monotonically; `Loop` wraps at `FrameNum`; non-looping animations clamp and report `finished()`.
- Pose composition: additive position/rotation, multiplicative percent scales, per-channel tint, `visible` = root AND track AND null `Show`.
- Triggers: stable-sorted by `AtFrame`, fired once on crossing, drainable, re-armed on every wrap including multi-loop updates.
- `DrawCall` gains rotation, pivot and RGB tint; `SdlRenderer` applies them with `SDL_RenderCopyExF` and `SDL_SetTextureColorMod`.
- `isaec_window anm2 <archive> <anm2-entry> <png-entry> [animation|-] [frames] [width] [height] [sheet-archive]`.

## Evidence
- `./build/tests/isaec_tests` — **169 cases, 0 failed**, including the required negative control: a one-tick key reaches the next key where the real `Delay` timeline does not.
- Xvfb run, 90 fixed frames: `repentance.a` entry 20 (`Idle`, fps 30, FrameNum 8, loop) with `afterbirthp.a` entry 7205 (`resources/gfx/eraser_tears.png`) — 90 draws, 90 presented, animation frame 4, exit 0.
- `git diff --check` clean; no game bytes added.

## Limitations (also in `docs/anm2-format.md`)
- No interpolation: keys marked `Interpolated` are held.
- `seconds * Fps` matches decompiled crossing logic but is not runtime-verified against the executable.
- `repentance.a` resolves 0/4180 names and no document's sheet decodes in the same container, so the sheet lookup is basename-only and the run needs a second archive.
- Archive open copies per character (37 s for 633 MB) — tracked as #130, not a playback defect.

</details>

#### Closes

- [` `] [#124](https://github.com/caos-obliquo/tboi-recomp/issues/124) Load ANM2 animations (spritesheet, layers, nulls, frame timeline) (open)
- [`x`] [#128](https://github.com/caos-obliquo/tboi-recomp/issues/128) Play ANM2 animations in the windowed build (closed)
- [`x`] [#130](https://github.com/caos-obliquo/tboi-recomp/issues/130) Archive open is quadratic-slow on large containers (37 s for a 633 MB archive) (closed)

#### Commits

- `bdfd721b` feat(engine): play ANM2 animations and draw a real document [#128](ht…
  …tps://github.com/caos-obliquo/tboi-recomp/issues/128)
  The #124 loader produced data that nothing consumed. This adds the player
  and one visible path.
  AnimationPlayer advances root, layer and null timelines from each key's
  Delay at Info@Fps, keeps the fractional remainder, crosses whole frames
  monotonically, holds Loop animations at FrameNum and reports finished() for
  non-looping ones. Poses compose additively for position and rotation,
  multiplicatively for the percent scales and per-channel tint. Triggers are
  stable-sorted by AtFrame, delivered once when crossed, drained by the
  caller, and re-armed on every wrap, including when one update spans several
  loops.
  DrawCall gains rotation, pivot and RGB tint; the SDL backend applies them
  through SDL_RenderCopyExF and SDL_SetTextureColorMod. isaec_window gains an
  anm2 route that opens a document archive, parses one entry, decodes one
  spritesheet PNG (optionally from a second archive) and draws each layer's
  cropped pose.
  Evidence: 169 synthetic cases pass, including a negative control showing a
  one-tick key reaches the next key when the real Delay timeline does not. A
  90-frame Xvfb run drew repentance.a entry 20 (Idle, fps 30, FrameNum 8)
  with afterbirthp.a entry 7205 as its sheet: 90 draws, 90 presented,
  animation frame 4. That sheet is cross-archive because repentance.a resolves
  0 of 4180 names and has no decodable sheet for its own documents; the lookup
  is basename-only.
  Not established: interpolation (Interpolated keys are held), runtime parity
  of the seconds-to-frames conversion, and framebuffer compositing beyond
  submission order. The two-archive run spends 61.8 s before its first frame
  because Archive::open copies per character; that is #130, not playback.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `HANDOFF.md` | 44 | 40 |
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 45 | 5 |
| `docs/anm2-format.md` | 61 | 10 |
| `docs/roadmap.md` | 4 | 2 |
| `include/isaec/engine/animation.hpp` | 100 | 0 |
| `include/isaec/engine/renderer.hpp` | 12 | 1 |
| `src/engine/animation.cpp` | 235 | 0 |
| `src/platform/sdl_main.cpp` | 233 | 2 |
| `src/platform/sdl_renderer.cpp` | 21 | 3 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_anm2_player.cpp` | 328 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`
- `docs/roadmap.md`


### Merged: [#133](https://github.com/caos-obliquo/tboi-recomp/pull/133) — fix(data): read archive containers with one sized read [#130]

**Author:** @caos-obliquo  **Merged:** 2026-11-24  **Files:** 5 changed, +109/-28.

<details>
<summary>Pull request body</summary>

Closes #130.

`Archive::open` copied the container through `std::istreambuf_iterator`, one character per iterator increment. On `afterbirthp.a` (633,600,463 bytes) that measured **37,316 ms** before the first byte was parsed; every large-archive CLI run looked like a hang.

The reader now seeks to the end, sizes the blob once, and issues a single `read()`.

Measured with `ISAEC_TBOI_ARCHIVE=<archive> ./build/tests/isaec_tests`:

| container | bytes | open |
| --- | --- | --- |
| `repentance.a` | 385,003,320 | 155.8 ms |
| `afterbirthp.a` | 633,600,463 | 293.4 ms |

Decode results are unchanged: 1533 decoded / 581 valid PNG for `repentance.a`, 3472 / 971 for `afterbirthp.a`, stored PNG 378 / 598. The #128 runner now finishes its 90-frame budget in 5.2 s wall instead of 61.8 s.

New opt-in test `archive_real_container_opens_with_one_sized_read` prints the open time and fails above 2000 ms for containers of 64 MiB or more, so a regression is caught where the corpus exists. Suite: 170 cases, 0 failed.

Not claimed: any behavioural change beyond read speed. Offset validation, stored detection and decode results are unchanged.

Note: the issue body said `repentance.a` was 18 MB; the installed file is 385,003,320 bytes. Corrected on the issue.

</details>

#### Closes

- [`x`] [#128](https://github.com/caos-obliquo/tboi-recomp/issues/128) Play ANM2 animations in the windowed build (closed)
- [`x`] [#130](https://github.com/caos-obliquo/tboi-recomp/issues/130) Archive open is quadratic-slow on large containers (37 s for a 633 MB archive) (closed)

#### Commits

- `f1a2af17` fix(data): read archive containers with one sized read [#130](https:/…
  …/github.com/caos-obliquo/tboi-recomp/issues/130)
  Archive::open copied through std::istreambuf_iterator, one character per iterator increment. On afterbirthp.a (633,600,463 bytes) that measured 37,316 ms before the first byte was parsed, which made every large-archive CLI run look like a hang.
  Seek to the end, resize once, and issue a single read(). Measured on this host: repentance.a (385,003,320 bytes) opens in 155.8 ms, afterbirthp.a in 293.4 ms. Decode results are unchanged: 1533 decoded/581 PNG for repentance.a and 3472/971 for afterbirthp.a. The #128 runner drops from 61.8 s wall to 5.2 s.
  The new opt-in test archive_real_container_opens_with_one_sized_read prints the open time and fails above 2000 ms for containers of 64 MiB or more.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 19 | 17 |
| `docs/HANDOFF.md` | 29 | 4 |
| `docs/anm2-format.md` | 4 | 3 |
| `src/data/archive.cpp` | 19 | 4 |
| `tests/test_archive.cpp` | 38 | 0 |

#### Documentation

- `HANDOFF.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`


### Merged: [#136](https://github.com/caos-obliquo/tboi-recomp/pull/136) — feat(engine): blend ANM2 keys marked Interpolated [#135]

**Author:** @caos-obliquo  **Merged:** 2026-12-04  **Files:** 8 changed, +249/-71.

<details>
<summary>Pull request body</summary>

Closes #135

## What landed
- `AnimationPlayer` now blends a key marked `Interpolated` toward its successor across the key's own `Delay`: position, pivot, scale, rotation, tint and colour offsets.
- Crop, size, `Delay` and visibility stay on the current key; a `Delay="1"` key samples only at fraction 0, so it never shows a blend.
- Non-interpolated keys still hold, and interpolation restarts at 0 after a loop.
- Easing strings (`EaseIn`/`EaseOut`/`EaseInOut`) are treated as non-interpolated; they are an editor-era extension.

## Evidence
- 50,217 of 77,727 `<Frame>` elements in the 805 decodable `repentance.a` documents carry `Interpolated="true"`.
- Rule graded **oracle-agreed** (Wofsauge ANM2 docs, HHHFFei `IsaacAnimation2Gif`, `anm2ed`), not captured: REA resolves every `Interpolated` string reference into parser `FUN_004100a1`, and no named sampler exists.
- Tests: midpoint 25 at frame 4 of an 8-tick key, 87.5 at frame 7, exact successor value at frame 8, a `false` key holding, crop unblended, loop restart. Suite: 173 cases, 0 failed.
- `isaec_window anm2` on `repentance.a` entry 20 + `afterbirthp.a` entry 7205 is unchanged: 90 frames/draws/presented, animation frame 4, triggers 0.
- No game bytes committed.

</details>

#### Closes

- [`x`] [#135](https://github.com/caos-obliquo/tboi-recomp/issues/135) Blend ANM2 keyframes marked Interpolated (closed)

#### Commits

- `c121351f` feat(engine): blend ANM2 keys marked Interpolated [#135](https://gith…
  …ub.com/caos-obliquo/tboi-recomp/issues/135)
  AnimationPlayer held every key until its Delay elapsed, so the 50,217 of
  77,727 shipped <Frame> elements carrying Interpolated="true" (805 decodable
  repentance.a documents) played as stepped poses.
  A key marked Interpolated now blends toward the next key across its own
  Delay: position, pivot, scale, rotation, tint and colour offsets. Crop, size,
  Delay and visibility stay on the current key; a Delay="1" key samples only at
  fraction 0, so it shows no blend. The rule is oracle-agreed (Wofsauge's ANM2
  spec, HHHFFei's IsaacAnimation2Gif notes, anm2ed) rather than captured: REA
  puts every Interpolated string reference inside the XML parser FUN_004100a1
  and found no named sampler, and the PDB carries no names. Easing strings are
  treated as non-interpolated.
  Tests cover a midpoint, a non-interpolated hold, crop remaining unblended and
  interpolation restarting after a loop: 173 cases, 0 failed. The 90-frame
  runner output is unchanged.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 17 | 23 |
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 27 | 5 |
| `docs/anm2-format.md` | 11 | 3 |
| `docs/roadmap.md` | 4 | 2 |
| `include/isaec/engine/animation.hpp` | 5 | 3 |
| `src/engine/animation.cpp` | 74 | 34 |
| `tests/test_anm2_player.cpp` | 110 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`
- `docs/roadmap.md`


### Merged: [#140](https://github.com/caos-obliquo/tboi-recomp/pull/140) — fix(engine): advance ANM2 playback one frame per update tick

**Author:** @caos-obliquo  **Merged:** 2026-12-04  **Files:** 11 changed, +563/-103.

<details>
<summary>Pull request body</summary>

Closes part of #138.

The engine converted wall-clock seconds with the document's `Info@Fps`. The shipped game does not: `tools/probe_anm2_fps.py` proves the parser has no `Info` element and no `Fps` attribute name, and the only frame advance is `current + [controller+0x104]` in `Animation::Update` with the field initialised to literal `1.0f`.

This PR:

- adds the named probe with five ANM2 string/xref positive controls and an unreferencable-address negative control;
- adds `AnimationPlayer::update_ticks(n)` as the game rule;
- keeps `update(seconds)` as a convenience converting at the assumed 60 Hz;
- records the measurement in `docs/binding-surface-findings.md` §27 and `docs/HANDOFF.md` §38.

Not claimed: update ticks per wall-clock second. #138 stays open for the user-supplied `Sprite:GetFrame()` runtime trace.

Verification: 173 cases 0 failed; probe exit 0; `isaec_window anm2` 90 frames/draws/presented, animation frame 1, 1.507 s.

</details>

#### Closes

- [` `] [#138](https://github.com/caos-obliquo/tboi-recomp/issues/138) Prove the ANM2 seconds-to-frames conversion at runtime (named probe: probe_anm2_fps) (open)

#### Commits

- `d32a19c8` fix(engine): advance ANM2 playback one frame per update tick [#138]
  The shipped binary has no ANM2 Info/Fps attribute name. The only frame
  advance is current + a literal 1.0 per Animation::Update call, proven by
  tools/probe_anm2_fps.py with string/xref positive controls and an
  unreferencable-address negative control. AnimationPlayer now exposes
  update_ticks(n); update(seconds) converts at an assumed 60 Hz.
  The tick rate itself is not captured at runtime, so #138 remains open for a
  Sprite:GetFrame() trace. The 90-frame runner reports animation frame 1.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 26 | 20 |
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 48 | 8 |
| `docs/anm2-format.md` | 23 | 15 |
| `docs/binding-surface-findings.md` | 79 | 0 |
| `docs/roadmap.md` | 2 | 1 |
| `include/isaec/engine/animation.hpp` | 15 | 2 |
| `src/engine/animation.cpp` | 35 | 25 |
| `tests/test_anm2_player.cpp` | 31 | 31 |
| `tools/README.md` | 25 | 0 |
| `tools/probe_anm2_fps.py` | 278 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`
- `docs/binding-surface-findings.md`
- `docs/roadmap.md`
- `tools/README.md`


### Merged: [#141](https://github.com/caos-obliquo/tboi-recomp/pull/141) — feat(engine): composite ANM2 layers into an engine framebuffer

**Author:** @caos-obliquo  **Merged:** 2026-12-04  **Files:** 16 changed, +728/-41.

<details>
<summary>Pull request body</summary>

Closes #139.

## What changed

`isaec_window anm2` used to submit every layer directly to SDL, so layer
composition was the backend's source-over and untestable. This adds
`isaec::engine::Framebuffer`, an RGBA8 top-left-origin target with:

- source-over with per-call RGB tint and clamped alpha;
- nearest-neighbour scaling (clamped to 64), zero/non-finite transforms dropped;
- pivot at destination `(x, y)`, pivot coordinates relative to `src`;
- clockwise rotation in degrees;
- source-rect and target-edge clipping, no out-of-bounds writes;
- deterministic submission order.

`Renderer` gains `update_texture`, implemented by `SdlRenderer` (SDL_UpdateTexture)
and `NullRenderer` (validated no-op). The ANM2 runner clears, composites,
uploads once, submits one full-viewport quad, and presents. It reports
`framebuffer <w>x<h>` and `composited <n>`.

## Verification

- `./build/tests/isaec_tests` -> 185 cases, 0 failed (173 baseline + 12).
- `xvfb-run ... build/isaec_window anm2 <repentance.a> 20 7205 - 90 1280 720 <afterbirthp.a>`
  -> frames 90, composited 90, draws 90, presented 90, triggers 0, textures 0 live.
- `git diff --check` clean.

## Not established

Pixel parity with the game. Bilinear filtering, palettes, shaders and GPU
rounding are unmodelled (#139). The animation frame index varies with wall-clock
`dt`; the run above reports frame 7 at 1.606 s, not a fixed golden value.

</details>

#### Closes

- [`x`] [#139](https://github.com/caos-obliquo/tboi-recomp/issues/139) Composite ANM2 playback into an engine framebuffer with a defined blend (closed)

#### Commits

- `e75be65e` feat(engine): composite ANM2 layers into an engine framebuffer [#139]…
  …(https://github.com/caos-obliquo/tboi-recomp/issues/139)
  The ANM2 runner submitted every layer straight to SDL, so the final frame was
  whatever the backend's source-over produced and no test could assert a pixel.
  `engine::Framebuffer` now owns the blend: RGBA8, top-left origin, source-over,
  multiplicative tint, clamped alpha, nearest scale, pivot at the destination
  point, clockwise rotation, and clipping at the source and target edges.
  `Renderer` gains `update_texture` so the composed frame is uploaded once per
  presentation without recreating the handle. Both backends implement it, which
  keeps the Android build on the same source. The runner clears, composites,
  uploads, and presents one full-viewport quad; it reports `framebuffer <w>x<h>`
  and `composited <n>` while `draws` now counts the presentation quad.
  Tests cover clear/order/tint/alpha/transparent calls, nearest scale, pivot,
  90-degree clockwise rotation, all-edge clipping, source rects, and corrupt
  transforms. Suite 185 cases, 0 failed. The 90-frame evidence still reports
  90 frames/draws/presented and 0 triggers; its animation frame moved from 1 to 7
  because the index derives from wall-clock dt and the extra upload lengthened the
  run, not because the tick rule changed.
  Bilinear filtering, palettes, shaders and GPU rounding remain unmodelled, so
  this is a defined compositor, not pixel parity with the game.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `HANDOFF.md` | 32 | 30 |
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 54 | 0 |
| `docs/anm2-format.md` | 6 | 2 |
| `docs/roadmap.md` | 4 | 1 |
| `include/isaec/engine/framebuffer.hpp` | 72 | 0 |
| `include/isaec/engine/renderer.hpp` | 8 | 0 |
| `include/isaec/platform/null_renderer.hpp` | 2 | 0 |
| `include/isaec/platform/sdl_renderer.hpp` | 2 | 0 |
| `src/engine/framebuffer.cpp` | 189 | 0 |
| `src/platform/null_renderer.cpp` | 14 | 0 |
| `src/platform/sdl_main.cpp` | 34 | 7 |
| `src/platform/sdl_renderer.cpp` | 16 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_framebuffer.cpp` | 292 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/anm2-format.md`
- `docs/roadmap.md`


### Merged: [#146](https://github.com/caos-obliquo/tboi-recomp/pull/146) — fix(anm2): resolve every spritesheet by resource path hash

**Author:** @caos-obliquo  **Merged:** 2026-12-10  **Files:** 4 changed, +155/-53.

<details>
<summary>Pull request body</summary>

Closes #145.

## Problem

`run_anm2` matched the single CLI PNG entry to document sheet paths by base
name, case-sensitively. The player document names
`characters/costumes/Character_001_Isaac.png`; the archive entry is lowercase.
The sheet stayed unresolved, ghost layers were drawn against the Isaac sheet,
and the sprite came out garbled.

## Fix

- resolve every `Anm2Spritesheet` independently with `resource_name_hash`
  (ASCII case folded), trying the path as written, document-relative,
  `resources/gfx/` and `resources/`;
- search the sheet archive first, then the document archive;
- decode each resolved sheet once and select it per layer by `spritesheet_id`;
- keep the CLI PNG entry as fallback for unresolved/undecodable sheets.

## Evidence

Player document (afterbirthp.a entry 99) against graphics.a entry 302:

```
sheet      id 0 384 x 320 characters/costumes/Character_001_Isaac.png
sheet      id 1 192 x 64 Characters/costumes/ghost.png
```

Body composites to a 72x66 non-black box at 4x. `big_isaac.anm2` resolves its
costume sheet but `big_isaac.png` is an undecodable mode 0x02 entry (#110).

`./build/tests/isaec_tests` -> 185 cases, 0 failed. `git diff --check` clean.

## Not established

A complete Isaac: WalkDown has no head frames and cross-document head/body
assembly is not modelled. This PR fixes sheet binding, not character assembly.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)
- [`x`] [#145](https://github.com/caos-obliquo/tboi-recomp/issues/145) ANM2 runner matches spritesheet names case-sensitively, garbling multi-sheet documents (closed)

#### Commits

- `c4d1fca6` fix(anm2): resolve every spritesheet by resource path hash [#145](htt…
  …ps://github.com/caos-obliquo/tboi-recomp/issues/145)
  The runner compared the single CLI PNG entry against document sheet paths by
  base name, case-sensitively. The shipped player document names
  "characters/costumes/Character_001_Isaac.png" while the archive entry is
  lowercase, so the sheet stayed unresolved, ghost layers were drawn against the
  Isaac sheet, and the sprite came out garbled.
  Each Anm2Spritesheet is now resolved independently through
  resource_name_hash (which folds ASCII case) over candidates relative to the
  document, the graphics root and the raw path; the sheet archive is searched
  before the document archive. Every resolved sheet is decoded once and selected
  per layer by spritesheet_id, with the CLI entry kept as fallback.
  Evidence on the shipped archives: the player document binds both sheets
  (384x320 costume, 192x64 ghost) and composites a 72x66 body at 4x. big_isaac's
  costume sheet also resolves; its own sheet is an undecodable mode 0x02 entry,
  so that document still waits on #110. The player WalkDown timeline has no head
  frames, so a complete Isaac is not claimed. Suite 185 cases, 0 failed.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 20 | 29 |
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 39 | 0 |
| `src/platform/sdl_main.cpp` | 95 | 23 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`


### Merged: [#159](https://github.com/caos-obliquo/tboi-recomp/pull/159) — feat(anm2): play the sibling head track so the player draws a whole pose

**Author:** @caos-obliquo  **Merged:** 2026-12-10  **Files:** 3 changed, +77/-3.

<details>
<summary>Pull request body</summary>

Closes #148. Replacement for #149, which GitHub closed when its stacked base branch was deleted after #146 merged.

The player document splits one pose across two animations: WalkDown owns the body frames and HeadDown owns the head frames for the same layers. The runner now plays the matching Head<direction> sibling as a second layer track and falls back to it for layers with no frame in the requested walk. Documents without a Head* sibling are unchanged.

Verified: 185 tests on the branch, Xvfb capture shows Isaac's head above the body (bbox 112x138 vs 72x66 before). Merged #146 content is already on main, so this diff is only the head track.

</details>

#### Closes

- [` `] [#146](https://github.com/caos-obliquo/tboi-recomp/pull/146) fix(anm2): resolve every spritesheet by resource path hash (merged)
- [`x`] [#148](https://github.com/caos-obliquo/tboi-recomp/issues/148) ANM2 runner renders the player body and head as one animation, producing a headless sprite (closed)
- [`x`] [#149](https://github.com/caos-obliquo/tboi-recomp/pull/149) feat(anm2): play the sibling head track so the player draws a whole pose (closed)

#### Commits

- `021e3de7` feat(anm2): play the sibling head track so the player draws a whole p…
  …ose [#148](https://github.com/caos-obliquo/tboi-recomp/issues/148)
  The player document keeps body frames in WalkDown and head frames in HeadDown;
  the runner played one animation and rendered a headless body. A requested Walk*
  now builds a second AnimationPlayer for the exact Head* sibling, advances it
  with the same dt, and takes a layer pose from it when the body animation has no
  crop for that layer. Documents without a sibling are unchanged.
  Capture with the real player document reports `head HeadDown (second layer
  track)` and a 112x138 non-black bbox instead of 72x66. Suite stays at 185 cases.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 33 | 0 |
| `src/platform/sdl_main.cpp` | 43 | 2 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`


### Merged: [#153](https://github.com/caos-obliquo/tboi-recomp/pull/153) — feat(anm2): drive the player document with keyboard input

**Author:** @caos-obliquo  **Merged:** 2026-12-10  **Files:** 4 changed, +197/-27.

<details>
<summary>Pull request body</summary>

Closes #152. Stacked on #149 (merge #146, then #149, then this).

## What changed

- New `isaec_window play` route with the same arguments as `anm2`:
  `play <archive> <anm2-entry> <png-entry> [animation] [frames] [w] [h] [sheet-archive]`.
- Arrows/WASD pick `Walk<direction>` plus the sibling `Head<direction>` track;
  no key asks for `Idle<direction>` and falls back to the walk pose when the
  document has none.
- Character pans at 220 px/s, clamped to 40% of the viewport; Esc quits;
  `frames 0` is unbounded and the existing fixed 16666 us sleep keeps it at 60 Hz.
- `anm2` route and counters unchanged; `playing <animation>` added to the summary.

## Verification

- `./build/tests/isaec_tests` -> 185 cases, 0 failed.
- Xvfb :98 + software renderer + XTest holding `d` for 900 ms:
  `WalkDown` -> `WalkRight`, 360 frames, `playing WalkRight`, 6.045 s; capture
  shows Isaac facing right with head and body.
- `git diff --check` clean.

## Not established

Runner convenience, not the game's controller: no room, collision, camera,
entity list, gamepad, costume hiding or non-walk states. The pan is window-space.

</details>

#### Closes

- [` `] [#146](https://github.com/caos-obliquo/tboi-recomp/pull/146) fix(anm2): resolve every spritesheet by resource path hash (merged)
- [`x`] [#149](https://github.com/caos-obliquo/tboi-recomp/pull/149) feat(anm2): play the sibling head track so the player draws a whole pose (closed)
- [`x`] [#152](https://github.com/caos-obliquo/tboi-recomp/issues/152) Drive the player document with keyboard input in a walkable window (vertical slice stage 1) (closed)

#### Commits

- `37238250` feat(anm2): drive the player document with keyboard input [#152]
  The runner could draw a real player document but nothing moved it. The new
  `play` route keeps the same archive arguments and adds arrows/WASD: the held
  direction selects `Walk<direction>` and the sibling `Head<direction>` track,
  the composed character pans at 220 px/s clamped to the viewport, and Esc quits.
  With no key held it asks for `Idle<direction>`; the shipped document has none,
  so it keeps the walk pose behind an `idle_fallback` flag instead of retrying the
  request every frame.
  The loop was already paced by a fixed 16666 us sleep, so the route is 60 Hz
  without a new pacing path. The `anm2` route and its counters are unchanged.
  Verified on Xvfb with XTest holding `d`: WalkDown -> WalkRight, 360 frames,
  `playing WalkRight`, 6.045 s, capture shows Isaac facing right with head and
  body. Suite 185 cases, 0 failed. No room, collision, camera, gamepad, costume
  hiding or non-walk state is modelled; the pan is window-space, not world
  coordinates.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 24 | 23 |
| `README.md` | 14 | 1 |
| `docs/HANDOFF.md` | 40 | 0 |
| `src/platform/sdl_main.cpp` | 119 | 3 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`


### Merged: [#155](https://github.com/caos-obliquo/tboi-recomp/pull/155) — feat(anm2): give the playable route a room with walls

**Author:** @caos-obliquo  **Merged:** 2026-12-10  **Files:** 4 changed, +115/-33.

<details>
<summary>Pull request body</summary>

Closes #154. Stacked on #153 (merge #146 -> #149 -> #153 -> this).

## What changed

- The `play` route composites a plain room behind the player: 70% x 65% of the
  viewport, centred, 16 px walls, floor RGB 36/36/44, walls 150/150/160.
- Fills use a 64x64 white tile because the compositor clamps scale to 64; a 1x1
  source covered only a corner.
- Player centre clamped to the interior inset by wall + 72 px, so the ~112x138
  sprite at 4x zoom stays inside.
- Summary prints `position <x>, <y> (room px)`. `anm2` unchanged.

## Verification

- `./build/tests/isaec_tests` -> 185 cases, 0 failed.
- Xvfb + XTest hold `d`: final `position 808, 233 (room px)`, capture shows
  Isaac inside the room at the right wall.
- `git diff --check` clean.

## Not established

White-box geometry, not a game stage: no stage tiles, doors, obstacles, camera
or entity collision; the centre is clamped, not the sprite bounds.

</details>

#### Closes

- [` `] [#146](https://github.com/caos-obliquo/tboi-recomp/pull/146) fix(anm2): resolve every spritesheet by resource path hash (merged)
- [`x`] [#149](https://github.com/caos-obliquo/tboi-recomp/pull/149) feat(anm2): play the sibling head track so the player draws a whole pose (closed)
- [` `] [#153](https://github.com/caos-obliquo/tboi-recomp/pull/153) feat(anm2): drive the player document with keyboard input (merged)
- [`x`] [#154](https://github.com/caos-obliquo/tboi-recomp/issues/154) Give the playable player route a room with walls and clamped movement (closed)

#### Commits

- `3825baf6` feat(anm2): give the playable route a room with walls [#154]
  The play route panned the player in an empty window. It now composites a plain
  room behind the sprite and clamps the player's centre to the interior, inset by
  the wall plus 72 px so the 4x sprite stays inside. The room uses a 64x64 white
  tile because the compositor clamps scale to 64; a 1x1 source covered only a
  corner.
  The summary reports `position <x>, <y> (room px)`, so movement can be checked
  without reading pixels. The `anm2` route is unchanged.
  Verified with XTest holding `d`: final position 808, 233 (room px), 72 px from
  the inner wall edge, capture shows Isaac fully inside the room. Suite 185 cases,
  0 failed. The room is white-box geometry, not a stage: no tile data, doors,
  obstacles, camera or entity collision.

#### Files changed

| file | + | - |
|---|---:|---:|
| `HANDOFF.md` | 18 | 23 |
| `README.md` | 8 | 4 |
| `docs/HANDOFF.md` | 33 | 0 |
| `src/platform/sdl_main.cpp` | 56 | 6 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`


### Merged: [#157](https://github.com/caos-obliquo/tboi-recomp/pull/157) — feat(rooms): parse packed STB room lists and draw a floor plan

**Author:** @caos-obliquo  **Merged:** 2026-12-10  **Files:** 10 changed, +653/-22.

<details>
<summary>Pull request body</summary>

Closes #156.

## What changed

- `isaec::data::parse_rooms` (`include/isaec/data/rooms.hpp`, `src/data/rooms.cpp`): bounds-checked parser for the Rebirth/Repentance STB layout used by `resources/packed/rooms.a` — count; type, variant, difficulty, name, weight; stored `width-2`/`height-2`; doors and spawns with value-1 coordinates; entity records.
- `isaec_window room <rooms.a> <entry> <index> [frames] [width] [height]`: prints the room's metadata and draws its floor plan (floor, walls, door openings, spawn markers) with the 64x64 white tile.
- `tests/test_rooms.cpp`: full synthetic room, empty list, implausible counts, truncation at every structural boundary, name past the entry.
- README, `docs/HANDOFF.md` §45, `docs/reimplementation-references.md` (Basement Renovator credited, nothing vendored), root HANDOFF.

## Verification

- `./build/tests/isaec_tests` -> **190 cases, 0 failed** (185 baseline + 5).
- Xvfb :98 software: `room rooms.a 1 0 300 1280 720` -> `rooms entry 1, 572 rooms, showing index 0`, 15x9, 4 doors, 0 spawns; capture shows the real 15x9 floor plan with four door gaps.
- All 13 packed lists parse to exact byte consumption except depths (entry 7: 318,647 of 382,561 bytes; 443 of 503 rooms).
- `git diff --check` clean.

## Not established

Tiles, props, entity types, room transitions and the truncated depths list. This draws real room geometry, not a playable stage; it is not yet joined to the `play` route.

</details>

#### Closes

- [`x`] [#156](https://github.com/caos-obliquo/tboi-recomp/issues/156) Parse packed STB room lists and render a real room floor plan (closed)

#### Commits

- `fec2a2fc` feat(rooms): parse packed STB room lists and draw a floor plan [#156]…
  …(https://github.com/caos-obliquo/tboi-recomp/issues/156)
  No room XML exists in any shipped archive; `resources/packed/rooms.a` holds
  the binary STB stage lists. This adds a bounds-checked parser for the
  Rebirth/Repentance variant (u32 count; u32 type, u32 variant, u8 difficulty,
  u16 name length, name, f32 weight, stored width-2/height-2, doors, spawns,
  then door and spawn records with value-1 coordinates) and a `room` route that
  prints a room's metadata and draws its floor plan with walls, door openings
  and spawn markers.
  Every packed list parses to exact byte consumption except the truncated
  depths entry (318,647 of 382,561 bytes; 443 of 503 rooms). The basement list
  is 572 rooms and the cellar 570. Tests cover a full synthetic room, an empty
  list, implausible counts, truncation at each structural boundary, and a name
  past the entry. Suite 190 cases, 0 failed.
  Tiles, props, entity types and room transitions remain undecoded, so this is
  real room geometry, not a playable stage.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `HANDOFF.md` | 37 | 22 |
| `README.md` | 15 | 0 |
| `docs/HANDOFF.md` | 46 | 0 |
| `docs/reimplementation-references.md` | 13 | 0 |
| `include/isaec/data/rooms.hpp` | 67 | 0 |
| `src/data/rooms.cpp` | 184 | 0 |
| `src/platform/sdl_main.cpp` | 140 | 0 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_rooms.cpp` | 149 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/reimplementation-references.md`


### Merged: [#164](https://github.com/caos-obliquo/tboi-recomp/pull/164) — docs(renderer): correct the suite count and the state of the GL blend probe [#5]

**Author:** @caos-obliquo  **Merged:** 2026-12-11  **Files:** 15 changed, +689/-56.

<details>
<summary>Pull request body</summary>

Docs-only follow-up to #144; #5 stays open.

## Why

`README.md` and `docs/HANDOFF.md` §40 said **201 cases**, and §40 further said
the same 201 pass under local ASan/UBSan. Both statements are stale, and the
second one was never evidenced: the `asan-ubsan` CI log for run 48515689735
records `ctest` 1/1 and never prints the test executable's case count.

## Re-measured

On the PR #144 source (`da82b5b`), commands as recorded in `docs/HANDOFF.md`
§40:

| build | result |
|---|---|
| `/tmp/opencode/isaec-normal-issue5` (Debug) | `206 cases, 0 failed` |
| `/tmp/opencode/isaec-asan-issue5` (Debug + `-fsanitize=address,undefined`) | `206 cases, 0 failed`, ctest 1/1 |

## Also corrected

The named next probe told the reader to read arguments at the game's
`glBlendFunc` call sites. Static inspection of the installed `isaac-ng.exe`
(PE x86, sha256 `c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a`)
puts every `glBlendFunc` reference inside an epoxy lazy-resolution stub, and
Kuna finds no call xref to that stub, so no application callsite exists to read
yet. §40 now names the real next probe and warns against inferring factors from
resolver setup or from GL table targets inside unrelated mega-functions.

`HANDOFF.md` is rewritten for this session so the next agent does not start from
the #156 room handoff.

No code, test or CI behaviour changes.

## Not established

Which blend mode the shipping game selects per draw; bilinear filtering,
palettes, shaders, GPU rounding; vsync (#66).

</details>

#### Closes

- [` `] [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5) Implement a real GPU renderer backend (portable, Android-first) (open)
- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [`x`] [#144](https://github.com/caos-obliquo/tboi-recomp/pull/144) feat(renderer): BlendMode + pixel-verified SDL2 + headless tests [#5] (closed)
- [`x`] [#156](https://github.com/caos-obliquo/tboi-recomp/issues/156) Parse packed STB room lists and render a real room floor plan (closed)

#### Commits

- `da82b5b5` feat(renderer): add BlendMode enum with alpha/additive/multiply and b…
  …ackend pixel tests [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5)
  Renderer had a textured quad path but DrawCall carried no blend mode and no
  test asserted a pixel, so "supports the game's blending" was unmeasured.
  DrawCall now carries `blend` plus rotation, pivot and RGB tint, and BlendMode
  defines alpha (source-over), additive (min(1, sc*sa+dc)) and multiply
  (sc*dc). Framebuffer and SdlRenderer implement the same three modes; SDL maps
  them to BLEND/ADD/MOD. NullRenderer validates every call and retains nothing.
  Tests add the null lifecycle (5), SDL dummy-driver pixel reads (7) and four
  framebuffer blend cases. Suite 206 cases, 0 failed. CI installs libsdl2-dev so
  the Linux jobs compile the windowed backend.
  Which blend mode the shipping game selects per draw is not established; the
  next probe is the GL blend constants at the draw path.
- `e2390848` docs(renderer): correct the suite count and the state of the GL blend…
  … probe [#5](https://github.com/caos-obliquo/tboi-recomp/issues/5)
  `README.md` and `docs/HANDOFF.md` §40 claimed 201 cases, and §40 also claimed
  that the same 201 passed in a local ASan/UBSan build. Both numbers are stale:
  the test executable now prints 206, because the PR #144 source carries tests
  that the 201 arithmetic did not count.
  Re-measured on the PR source at `da82b5b`:
  - normal Debug build at `/tmp/opencode/isaec-normal-issue5` — 206 cases, 0
    failed;
  - ASan/UBSan build at `/tmp/opencode/isaec-asan-issue5` with the same flags as
    the `asan-ubsan` job — 206 cases, 0 failed, ctest 1/1.
  The CI run 48515689735 / `asan-ubsan` log only records `ctest` 1/1 and never
  prints the internal case count, so "201 in CI" was unsupported. CI proves the
  run passed, not a total of 201. That retraction stays visible in §40 rather
  than being quietly replaced.
  The named next probe was also wrong in a way that would waste a session: it said
  to read the arguments at the game's `glBlendFunc` call sites. Static inspection
  of the installed `isaac-ng.exe` resolves every `glBlendFunc` reference into an
  epoxy lazy-resolution stub (resolve, cache, tail-jump), and Kuna finds no call
  xref to that stub, so there is no application callsite to read yet. §40 now
  names the actual next probe: establish the computed/dynamic path through epoxy
  dispatch first, and never infer factors from resolver setup or from GL table
  targets that land inside unrelated mega-functions.
  `HANDOFF.md` is rewritten for this session so the next agent starts from the
  current state instead of the #156 room handoff.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 18 | 3 |
| `.gitignore` | 2 | 0 |
| `HANDOFF.md` | 63 | 36 |
| `README.md` | 7 | 4 |
| `docs/HANDOFF.md` | 67 | 0 |
| `docs/roadmap.md` | 8 | 3 |
| `include/isaec/engine/framebuffer.hpp` | 3 | 2 |
| `include/isaec/engine/renderer.hpp` | 30 | 0 |
| `include/isaec/platform/sdl_renderer.hpp` | 7 | 0 |
| `src/engine/framebuffer.cpp` | 34 | 8 |
| `src/platform/sdl_renderer.cpp` | 27 | 0 |
| `tests/CMakeLists.txt` | 17 | 0 |
| `tests/test_framebuffer.cpp` | 61 | 0 |
| `tests/test_null_renderer.cpp` | 104 | 0 |
| `tests/test_sdl_renderer.cpp` | 241 | 0 |

#### Documentation

- `HANDOFF.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/roadmap.md`


### Merged: [#167](https://github.com/caos-obliquo/tboi-recomp/pull/167) — docs(agents): state the scheduling-failure rule and the real context count

**Author:** @caos-obliquo  **Merged:** 2026-12-11  **Files:** 1 changed, +7/-1.

<details>
<summary>Pull request body</summary>

Resolves #18.

## What changed

`AGENTS.md` §6 now says **10** required contexts (it claimed 9; `android-apk` is the tenth, verified against `branches/main/protection`) and separates two failure modes that §6 previously collapsed:

- a required context whose **name is wrong** (fix the name), and
- a required context that cannot be **scheduled** (demote it, record the coverage loss).

## Why

#18 recorded `macos-arm64` waiting for a runner on every run and being cancelled, which blocks every merge for a reason no code change can fix. It was removed from the workflow in `a77ccc1` and no `macos` job remains; the protected list no longer contains it. The rule that would have prevented the wait was missing, so it is now written down.

## Not established

This is a documentation change only. It does not restore Apple Silicon coverage; that would need a runner class this repository can actually schedule.

</details>

#### Closes

- [`x`] [#18](https://github.com/caos-obliquo/tboi-recomp/issues/18) macos-arm64 job never dispatches and blocks every merge (closed)

#### Commits

- `d5f88456` docs(agents): state the scheduling-failure rule and the real context …
  …count [#18](https://github.com/caos-obliquo/tboi-recomp/issues/18)
  §6 claimed 9 required contexts; the protected list holds 10 (android-apk was
  added later). It also had no rule for a required context that never dispatches,
  which is the failure #18 recorded: macos-arm64 was removed in a77ccc1 because it
  waited for a runner and was cancelled on every run, not because its name was
  wrong.
  The new bullet separates the two failures and says the coverage loss is
  recorded, so the next person does not re-add a job that cannot be scheduled.

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 7 | 1 |

#### Documentation

- `AGENTS.md`


### Merged: [#165](https://github.com/caos-obliquo/tboi-recomp/pull/165) — feat(audio): injected Audio interface with null and SDL2 backends

**Author:** @caos-obliquo  **Merged:** 2026-12-11  **Files:** 18 changed, +1416/-14.

<details>
<summary>Pull request body</summary>

Resolves #64.

## What changed

`isaec::engine::Audio` mirrors `Renderer` and is injected into `Engine`; the engine never constructs it. Two backends: `NullAudio` (counts every call, keeps the headless build valid) and `SdlAudio` (mixes through one platform-free `engine::AudioMixer`, plays through SDL2). `ISAEC_WITH_AUDIO=OFF` removes the SDL audio dependency entirely.

Contract (documented in `include/isaec/engine/audio.hpp`): stereo signed-16 output at the configured rate; 16 concurrent voices; a 17th `play()` is refused, never steals a voice; linear volume clamped to 0..1 with NaN→0; looping and one-shot; sound handles never reused; `destroy_sound` stops its voices; `shutdown` idempotent; no resampler, so a clip must match the output rate.

## Evidence (run on the rebased head, main `bf2f525`)

| check | result |
|---|---|
| `./build/tests/isaec_tests` | **232 cases, 0 failed** |
| ASan+UBSan build | **232 cases, 0 failed**, no diagnostics |
| `-DISAEC_WITH_AUDIO=OFF` | all targets build, **224 cases, 0 failed**, no audio object linked |
| `./build/isaec_window tone 0.3 440` | `audio sdl2 48000 Hz 2 ch`, `callback 13312 frames` (real device) |
| `./build/isaec_headless <install> 20` | `audio null 48000 Hz 2 ch`, `sounds 0 created, 0 played, 0 refused` |
| SDL dummy driver | `test_sdl_audio.cpp` asserts exact pulled samples and a live callback |

The tests generate a 440 Hz sine in memory. No game audio is read, shipped or committed.

## Not established

- No game `sfx`/music call is hooked; that needs the Lua binding layer.
- No archive music streaming, no resampler.
- The game's own channel count, volume curve and overflow policy are not recovered; 16 voices and refuse-new are this engine's defined choice.

Rebased onto `main` after #144, which is why the count moved from the 216 in the first push to 232.

</details>

#### Closes

- [`x`] [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64) Audio: no audio code exists anywhere in the tree — add an injected Audio interface with null and SDL2 backends (closed)
- [`x`] [#144](https://github.com/caos-obliquo/tboi-recomp/pull/144) feat(renderer): BlendMode + pixel-verified SDL2 + headless tests [#5] (closed)

#### Commits

- `f85a2e4c` feat(audio): add an injected Audio interface with null and SDL2 backe…
  …nds [#64](https://github.com/caos-obliquo/tboi-recomp/issues/64)
  Before this commit a grep for `audio` across `src/`, `include/` and `tests/`
  returned zero hits: the engine could present a frame but could not play a
  sound, which is not a working game.
  `engine::Audio` mirrors `Renderer`: protected constructor, no copying, and a
  documented contract (stereo S16, 16 voices, a 17th play refused rather than
  stealing the oldest, linear clamped volume, sound handles never reused).
  `Engine` takes it by reference next to `Renderer` and `Clock`; audio
  initialization is non-fatal so a headless CI host still ticks.
  `engine::AudioMixer` is platform-free so the mixing rules are unit-tested
  without a device. `NullAudio` counts calls and keeps the headless build valid;
  `SdlAudio` copies clips, mixes through the same mixer, and runs that path from
  SDL's callback, refusing any device format other than the requested one.
  `ISAEC_WITH_AUDIO` gates the SDL backend; OFF builds clean.
  Evidence: `./build/tests/isaec_tests` 216 cases, 0 failed (208 with audio OFF),
  ASan/UBSan 216/0, `isaec_window tone 0.3 440` consumed 13312 callback frames,
  `SDL_AUDIODRIVER=dummy` asserts exact pulled samples. Tests generate a sine in
  memory; no game audio is used.
  Not established: no game sfx/music hooks (needs the Lua binding layer), no
  music streaming, no resampler, and the game's own channel/volume policy is
  unmeasured, so the 16-voice refusal rule is this engine's decision.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 24 | 0 |
| `README.md` | 1 | 0 |
| `docs/HANDOFF.md` | 63 | 0 |
| `docs/roadmap.md` | 7 | 3 |
| `include/isaec/engine/audio.hpp` | 99 | 0 |
| `include/isaec/engine/audio_mixer.hpp` | 67 | 0 |
| `include/isaec/engine/engine.hpp` | 20 | 7 |
| `include/isaec/platform/null_audio.hpp` | 84 | 0 |
| `include/isaec/platform/sdl_audio.hpp` | 100 | 0 |
| `src/engine/audio_mixer.cpp` | 128 | 0 |
| `src/engine/engine.cpp` | 8 | 2 |
| `src/platform/null_audio.cpp` | 106 | 0 |
| `src/platform/null_main.cpp` | 9 | 1 |
| `src/platform/sdl_audio.cpp` | 188 | 0 |
| `src/platform/sdl_main.cpp` | 70 | 0 |
| `tests/CMakeLists.txt` | 9 | 1 |
| `tests/test_audio.cpp` | 267 | 0 |
| `tests/test_sdl_audio.cpp` | 166 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/roadmap.md`


### Merged: [#151](https://github.com/caos-obliquo/tboi-recomp/pull/151) — docs(map): add the engine map and progress ledger

**Author:** @caos-obliquo  **Merged:** 2026-12-11  **Files:** 3 changed, +184/-0.

<details>
<summary>Pull request body</summary>

Closes #150.

Adds two root documents generated from measured data already in the repo:

- `MAP.md` — binary facts (9,539,592 bytes, sha256 `c8337b…`, native x86-64 MSVC, 4,236 functions, `.text` 0x739014), runtime stack from imports (OPENGL32, OpenAL32, Lua5.3.3r, steam_api, EOSSDK, libcurl), subsystem inventory, difficulty class, and the side-by-side verification method.
- `PROGRESS.md` — measured totals and a per-subsystem table (container, mode 0x02, ANM2, renderer, frame loop, Lua, input, audio, menus/save, Linux, Android) with blocker and next probe.

README links both. Addresses stay in `docs/binding-surface-findings.md` and the format docs; no game bytes.

Verification: `./build/tests/isaec_tests` -> 185 cases, 0 failed; `git diff --check` clean. No production code.

</details>

#### Closes

- [`x`] [#150](https://github.com/caos-obliquo/tboi-recomp/issues/150) Map the shipped engine and track recompilation progress (MAP.md + PROGRESS.md) (closed)

#### Commits

- `efba516d` docs(map): refresh the progress ledger after the renderer and audio w…
  …ork [#150](https://github.com/caos-obliquo/tboi-recomp/issues/150)
  PROGRESS.md still claimed a 185-case main suite and an open 201-case PR #144.
  Main is 232 cases after the renderer and audio work landed (224 with audio
  off), #144 was closed as superseded because its commit reached main through
  PR #164's squash, and the renderer/audio rows now state what landed and what
  is still unmeasured. README gains the MAP.md and PROGRESS.md links.

#### Files changed

| file | + | - |
|---|---:|---:|
| `MAP.md` | 132 | 0 |
| `PROGRESS.md` | 46 | 0 |
| `README.md` | 6 | 0 |

#### Documentation

- `MAP.md`
- `PROGRESS.md`
- `README.md`


### Merged: [#170](https://github.com/caos-obliquo/tboi-recomp/pull/170) — feat(bindings): wire the 76 spec metamethods into the binding core

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 10 changed, +501/-7.

<details>
<summary>Pull request body</summary>

Partially advances #35; the issue stays open until the native metamethod implementations go through the same path.

## What changed

- `engine::api::Binding` gained `register_metamethod` / `resolve_metamethod` and a `MetamethodSlot` per class. A metamethod is installed as a top-level key on the class table (the instance metatable), not inside `__index`; re-registration replaces, unknown classes are rejected, and the no-Lua build stays a validated no-op.
- `ClassSpec` gained `MetamethodSpec{name, argc, returns}`, and `tools/gen-api-spec.py` now emits metamethods into the generated header. The JSON output is byte-identical because it always carried them; before this change the generator parsed the list and dropped it.
- `apply()` registers every spec metamethod behind `not_implemented_trampoline()`, records it in the trampoline table, and swaps in the raising closure when Lua is attached.

## Evidence

- `python3 tools/gen-api-spec.py` → `generated 64 classes / 3 namespaces / 1003 methods / 461 properties / 76 metamethods`; `git diff bindings/isaac-api-spec.json` empty.
- `./build/tests/isaec_tests` → **236 cases, 0 failed** (232 on main).
- New cases: registration/replacement, inheritance, real Lua `#foo` dispatch returning the pushed value, and a spec-applied `__len` stub raising `Foo:__len is not implemented`.
- Spec totals now assert 1540 members (1003 + 461 + 76) and `intValues:__len` as the last trampoline entry in spec order.

## Not established

- The 76 spec metamethods are registered but remain stubs; no game metamethod semantics were recovered here.
- Seventeen native metamethods (6 `Vector`, 6 `BitSet128`, 5 `RNG`-adjacent) still install their own metatables directly in `*_lua.cpp` instead of going through `Binding`; moving them is the next step.

</details>

#### Closes

- [` `] [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) Wire the 76 metamethods from the generated spec into the runtime binding (open)

#### Commits

- `508fd89c` feat(bindings): wire the 76 spec metamethods into the binding core [#…
  …35](https://github.com/caos-obliquo/tboi-recomp/issues/35)
  ClassSpec carried no metamethod list, so tools/gen-api-spec.py parsed the 76
  metamethods out of the recovered surface and dropped them before emitting the
  generated header. Nothing registered a metamethod either: register_method puts
  a member in __index, but a metamethod belongs on the class table itself, which
  is the instance metatable.
  Binding now has register_metamethod/resolve_metamethod and a MetamethodSlot per
  class; apply() registers each spec metamethod behind the not-implemented
  trampoline, records it, and swaps in the raising closure when Lua is attached.
  MetamethodSpec and the generator emit name plus shape-census argc/returns. The
  JSON spec is unchanged because it always carried the list.
  Suite 236 cases, 0 failed (232 before). New cases cover registration and
  replacement, inheritance, an actual Lua __len dispatch through the class table,
  and a spec-applied stub raising "Foo:__len is not implemented".

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 49 | 0 |
| `include/isaec/api/binding.hpp` | 16 | 0 |
| `include/isaec/api/generated/isaac_api_spec.hpp` | 190 | 0 |
| `include/isaec/api/registry.hpp` | 12 | 1 |
| `src/api/binding.cpp` | 53 | 0 |
| `src/api/registry.cpp` | 22 | 0 |
| `tests/test_binding.cpp` | 77 | 0 |
| `tests/test_spec.cpp` | 64 | 3 |
| `tools/gen-api-spec.py` | 17 | 2 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`


### Merged: [#173](https://github.com/caos-obliquo/tboi-recomp/pull/173) — fix(ci): accumulate the changelog on one catch-up branch instead of one checkless PR per merge

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 3 changed, +279/-57.

<details>
<summary>Pull request body</summary>

Replaces the per-merge release PR with one accumulating catch-up branch.

Rebased onto `main` after #170 merged into `8efefef`; the HANDOFF section is now §48 (the metamethod work took §47).

## Why the previous approach was wrong (retracted)

The first commit on this branch dispatched `ci.yml` on each release PR, on the
theory that branch protection only needs check runs by name on the head SHA.
That was measured and disproved: dispatch run `48710917864` put all ten required
check runs on `release/pr-151` head `4c196827` (`check-runs` → `total_count: 10`,
all `SUCCESS`), but the PR's GraphQL `statusCheckRollup` stayed **null** and
`mergeStateStatus` stayed **BLOCKED** with `mergeable: MERGEABLE`. A
`workflow_dispatch` run is not attached to the pull request, so it cannot satisfy
protection. `docs/HANDOFF.md` §48 records the disproof instead of the claim.

## What this does instead

`#81` (eight merges → 0.1.12) and `#87` (three → 0.1.15) already fixed this
situation by hand; this automates that pattern:

- `tools/release.py record-missing` lists merged PRs, skips already-recorded ones
  and `chore(release)` titles, takes everything merged after the newest recorded
  merge, bumps the patch **once**, and writes one `## [x.y.z]` section with one
  full block per PR. `compose_version_section` now delegates to
  `compose_pr_block` / `compose_multi_section`.
- `version.yml` runs it on `main`, force-pushes to the single long-lived branch
  `release/changelog`, and opens or refreshes the **one** open PR for it. Skipping
  still covers `chore(release)` and `release/*`.
- The catch-up PR is still token-authored, so it is checkless. Landing it is one
  admin merge, or `gh pr close`/`gh pr reopen` with a personal token to start CI
  normally. The PR body says this.

## Evidence

- On a copy of the tree: `record-missing` → `0.1.17 -> 0.1.18   (26 PRs: #95,
  #98, #101, #104, #112, #113, #114, #118, #106, #108, #122, #127, #131, #133,
  #136, #140, #141, #146, #159, #153, #155, #157, #164, #167, #165, #151)`;
  `release.py check` → `changelog ok for 0.1.18`; a second run prints
  `nothing to record`.
- `bump-notes --pr 91` on a second copy reproduces the existing 0.1.17 block
  except for issues that have since closed, so the split did not alter per-PR
  output.
- Workflow YAML parses; every `run:` block passes `bash -n` after extraction.

## Not established

- The workflow has not run end to end; its trigger is a merge to `main`, so the
  first merge after this lands is the test. It should open the 0.1.18 catch-up
  carrying the 26 merges above plus every later merge (#170 and this PR).
- The close/reopen CI path for token-authored PRs follows the event model but has
  not been measured here.

Refs #172

</details>

#### Closes

- [` `] [#81](https://github.com/caos-obliquo/tboi-recomp/pull/81) chore(release): record the eight unrecorded merges since v0.1.4 (bump to 0.1.12) [#74] (merged)
- [` `] [#87](https://github.com/caos-obliquo/tboi-recomp/pull/87) chore(release): record the three release-workflow merges (bump to 0.1.15) [#74] (merged)
- [` `] [#95](https://github.com/caos-obliquo/tboi-recomp/pull/95) feat(bindings): translate the Vector and Color natives (merged)
- [` `] [#98](https://github.com/caos-obliquo/tboi-recomp/pull/98) feat(bindings): translate the RNG natives [#97] (merged)
- [` `] [#101](https://github.com/caos-obliquo/tboi-recomp/pull/101) feat(bindings): translate the Vector metamethod natives [#100] (merged)
- [` `] [#104](https://github.com/caos-obliquo/tboi-recomp/pull/104) feat(bindings): translate the BitSet128 natives [#103](https://github.com/caos-obliquo/tboi-recomp/issues/103) (merged)
- [` `] [#106](https://github.com/caos-obliquo/tboi-recomp/pull/106) fix(tools): port the game's LZW chunk dictionary (merged)
- [` `] [#108](https://github.com/caos-obliquo/tboi-recomp/pull/108) feat(tools): add game-side LZW oracle [#107] (merged)
- [` `] [#112](https://github.com/caos-obliquo/tboi-recomp/pull/112) feat(codec): decode mode 0x02 chunked entries [#110] (merged)
- [` `] [#113](https://github.com/caos-obliquo/tboi-recomp/pull/113) fix(android): cross-build a static libpng for arm64-v8a [#16] (merged)
- [` `] [#114](https://github.com/caos-obliquo/tboi-recomp/pull/114) feat(android): package the slice as an arm64 debug APK [#66] (merged)
- [` `] [#118](https://github.com/caos-obliquo/tboi-recomp/pull/118) docs(android): record the APK that exists and the on-device gap [#66] (merged)
- [` `] [#122](https://github.com/caos-obliquo/tboi-recomp/pull/122) docs(handoff): record the LZW oracle as implemented [#107] (merged)
- [` `] [#127](https://github.com/caos-obliquo/tboi-recomp/pull/127) feat(data): parse ANM2 animation documents [#124] (merged)
- [` `] [#131](https://github.com/caos-obliquo/tboi-recomp/pull/131) feat(engine): play ANM2 animations and draw a real document [#128] (merged)
- [` `] [#133](https://github.com/caos-obliquo/tboi-recomp/pull/133) fix(data): read archive containers with one sized read [#130] (merged)
- [` `] [#136](https://github.com/caos-obliquo/tboi-recomp/pull/136) feat(engine): blend ANM2 keys marked Interpolated [#135] (merged)
- [` `] [#140](https://github.com/caos-obliquo/tboi-recomp/pull/140) fix(engine): advance ANM2 playback one frame per update tick (merged)
- [` `] [#141](https://github.com/caos-obliquo/tboi-recomp/pull/141) feat(engine): composite ANM2 layers into an engine framebuffer (merged)
- [` `] [#146](https://github.com/caos-obliquo/tboi-recomp/pull/146) fix(anm2): resolve every spritesheet by resource path hash (merged)
- [` `] [#151](https://github.com/caos-obliquo/tboi-recomp/pull/151) docs(map): add the engine map and progress ledger (merged)
- [` `] [#153](https://github.com/caos-obliquo/tboi-recomp/pull/153) feat(anm2): drive the player document with keyboard input (merged)
- [` `] [#155](https://github.com/caos-obliquo/tboi-recomp/pull/155) feat(anm2): give the playable route a room with walls (merged)
- [` `] [#157](https://github.com/caos-obliquo/tboi-recomp/pull/157) feat(rooms): parse packed STB room lists and draw a floor plan (merged)
- [` `] [#159](https://github.com/caos-obliquo/tboi-recomp/pull/159) feat(anm2): play the sibling head track so the player draws a whole pose (merged)
- [` `] [#164](https://github.com/caos-obliquo/tboi-recomp/pull/164) docs(renderer): correct the suite count and the state of the GL blend probe [#5] (merged)
- [` `] [#165](https://github.com/caos-obliquo/tboi-recomp/pull/165) feat(audio): injected Audio interface with null and SDL2 backends (merged)
- [` `] [#167](https://github.com/caos-obliquo/tboi-recomp/pull/167) docs(agents): state the scheduling-failure rule and the real context count (merged)
- [` `] [#170](https://github.com/caos-obliquo/tboi-recomp/pull/170) feat(bindings): wire the 76 spec metamethods into the binding core (merged)
- [` `] [#172](https://github.com/caos-obliquo/tboi-recomp/issues/172) Release-record PRs are born with zero CI checks and can never merge (open)

#### Commits

- `0a9e4524` fix(ci): accumulate the changelog on one catch-up branch [#172](https…
  …://github.com/caos-obliquo/tboi-recomp/issues/172)
  version.yml opened a chore(release) PR per merge with secrets.GITHUB_TOKEN.
  GitHub starts no workflow run for that token, so each PR was born with zero
  check runs, can never satisfy the ten required contexts, and piles up: 25
  orphans were open, the oldest from PR #96. #81 and #87 already repaired this by
  hand, recording 8 and 3 merges in one section each; this automates that.
  The first attempt on this branch dispatched ci.yml at the release PR and is
  retracted. Probe: dispatch run 48710917864 placed all ten required check runs
  on release/pr-151 head 4c196827 (check-runs total_count 10, all SUCCESS), yet
  the PR's GraphQL statusCheckRollup stayed null and mergeStateStatus stayed
  BLOCKED with mergeable MERGEABLE. A workflow_dispatch run is not associated
  with the pull request, so it cannot satisfy protection. No repo secrets exist,
  so there is no PAT/App-token variant of that workaround either.
  The replacement:
  - release.py record-missing skips recorded PRs and chore(release) titles, takes
    merges after the newest recorded one, bumps the patch once, and composes one
    section with a full block per PR. compose_version_section now delegates to
    compose_pr_block/compose_multi_section.
  - version.yml force-pushes that to the single branch release/changelog and opens
    or refreshes the one open PR on it, so merges produce one catch-up PR.
  Measured on copies of the tree (the branch itself stays at 0.1.17): 0.1.17 ->
  0.1.18 with 26 PRs, check passes, second run prints "nothing to record", and
  bump-notes --pr 91 reproduces the existing 0.1.17 block apart from issues that
  have since closed. Workflow YAML parses and every run block passes bash -n.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/version.yml` | 66 | 31 |
| `docs/HANDOFF.md` | 57 | 0 |
| `tools/release.py` | 156 | 26 |

#### Documentation

- `docs/HANDOFF.md`


## [0.1.19] - 2026-12-13

### Merged: [#125](https://github.com/caos-obliquo/tboi-recomp/pull/125) — chore(deps): bump actions/setup-java from 4 to 6

**Author:** @app/dependabot  **Merged:** 2026-12-12  **Files:** 1 changed, +1/-1.

<details>
<summary>Pull request body</summary>

Bumps [actions/setup-java](https://github.com/actions/setup-java) from 4 to 6.
<details>
<summary>Release notes</summary>
<p><em>Sourced from <a href="https://github.com/actions/setup-java/releases">actions/setup-java's releases</a>.</em></p>
<blockquote>
<h2>v6.0.0</h2>
<h2>What's Changed</h2>
<ul>
<li>dist: Migrate from Zulu Discovery API to Azul Metadata API by <a href="https://github.com/jameswald"><code>@​jameswald</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1010">actions/setup-java#1010</a></li>
<li>feat: add .mvn/extensions.xml to Maven cache key pattern by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1041">actions/setup-java#1041</a></li>
<li>Migrate to ESM and upgrade dependencies by <a href="https://github.com/priyagupta108"><code>@​priyagupta108</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1078">actions/setup-java#1078</a></li>
<li>Map Zulu x86 architecture to i686 for Azul Metadata API by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1079">actions/setup-java#1079</a></li>
<li>Rename jdkFile input to jdk-file with deprecated alias by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1083">actions/setup-java#1083</a></li>
<li>Infer distribution from asdf .tool-versions vendor prefix by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1084">actions/setup-java#1084</a></li>
<li>Add Maven compiler problem matcher for javac diagnostics by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1086">actions/setup-java#1086</a></li>
<li>feat: expose cache-primary-key output (<a href="https://redirect.github.com/actions/setup-java/issues/597">#597</a>) by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1088">actions/setup-java#1088</a></li>
<li>docs: clarify V6 ESM migration is not a user-facing breaking change by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1090">actions/setup-java#1090</a></li>
<li>Support multi-field Java versions like <code>18.0.1.1</code> by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1092">actions/setup-java#1092</a></li>
<li>docs: document seeding the Maven cache for plugin dependencies by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1094">actions/setup-java#1094</a></li>
<li>docs: clarify Maven cache paths and key hash inputs by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1096">actions/setup-java#1096</a></li>
<li>Support pinning java-version as &quot;latest&quot; by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1093">actions/setup-java#1093</a></li>
<li>chore(deps-dev): bump eslint from 10.6.0 to 10.7.0 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1101">actions/setup-java#1101</a></li>
<li>chore(deps-dev): bump eslint-plugin-n from 18.2.1 to 18.2.2 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1103">actions/setup-java#1103</a></li>
<li>chore(deps-dev): bump prettier from 3.9.4 to 3.9.5 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1105">actions/setup-java#1105</a></li>
<li>chore(deps): bump actions/checkout from 6 to 7 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1106">actions/setup-java#1106</a></li>
<li>chore(deps-dev): bump <code>@​types/node</code> from 26.1.0 to 26.1.1 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1104">actions/setup-java#1104</a></li>
<li>dist: Cover Tencent Kona JDK 25 by <a href="https://github.com/johnshajiang"><code>@​johnshajiang</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1108">actions/setup-java#1108</a></li>
<li>chore(deps-dev): bump typescript from 6.0.3 to 7.0.2 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1102">actions/setup-java#1102</a></li>
<li>Preserve Maven toolchains across repeated setup-java runs (<a href="https://redirect.github.com/actions/setup-java/issues/1099">#1099</a>) by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1111">actions/setup-java#1111</a></li>
<li>dist: Support Liberica NIK (<a href="https://redirect.github.com/actions/setup-java/issues/878">#878</a>) by <a href="https://github.com/asm0dey"><code>@​asm0dey</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1112">actions/setup-java#1112</a></li>
<li>Fix template injection (zizmor alert <a href="https://redirect.github.com/actions/setup-java/issues/118">#118</a>) in e2e-versions.yml by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1114">actions/setup-java#1114</a></li>
<li>Fix template injection in e2e-versions.yml (zizmor alert <a href="https://redirect.github.com/actions/setup-java/issues/122">#122</a>) by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1120">actions/setup-java#1120</a></li>
<li>Disable persisted checkout credentials in e2e workflow by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1115">actions/setup-java#1115</a></li>
<li>feat: Update recommended configuration for GPG signing by <a href="https://github.com/wetneb"><code>@​wetneb</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/608">actions/setup-java#608</a></li>
<li>Cache Maven and Gradle wrapper distributions separately from the dependency cache by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1097">actions/setup-java#1097</a></li>
<li>Consolidate cache-dependency-path e2e workflow and add maven/sbt coverage by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1124">actions/setup-java#1124</a></li>
<li>Use gpg.passphraseEnvName instead of the deprecated gpg.passphrase server by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1123">actions/setup-java#1123</a></li>
<li>Extract repeated directory-check assertions into check-dir.sh helper by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1127">actions/setup-java#1127</a></li>
<li>Consolidate duplicate jobs in e2e-versions workflow by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1125">actions/setup-java#1125</a></li>
<li>Use YAML anchors to reduce boilerplate in e2e-versions workflow by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1126">actions/setup-java#1126</a></li>
<li>Updated msft json for now by <a href="https://github.com/jmjaffe37"><code>@​jmjaffe37</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1129">actions/setup-java#1129</a></li>
<li>Document missing action inputs in README by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1130">actions/setup-java#1130</a></li>
<li>chore(deps): bump <code>@​actions/cache</code> to 6.2.0 by <a href="https://github.com/philip-gai"><code>@​philip-gai</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1128">actions/setup-java#1128</a></li>
<li>Add an option to disable Java problem matchers by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1133">actions/setup-java#1133</a></li>
<li>docs: update setup-java examples by <a href="https://github.com/HarithaVattikuti"><code>@​HarithaVattikuti</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1131">actions/setup-java#1131</a></li>
<li>Clarify credential environment variable inputs by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1134">actions/setup-java#1134</a></li>
<li>chore(deps-dev): bump <code>@​typescript-eslint/eslint-plugin</code> from 8.63.0 to 8.64.0 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1135">actions/setup-java#1135</a></li>
<li>chore(deps): bump actions/setup-python from 6 to 7 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1143">actions/setup-java#1143</a></li>
<li>chore(deps): bump fast-xml-parser from 5.9.3 to 5.10.1 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1142">actions/setup-java#1142</a></li>
<li>chore(deps-dev): bump <code>@​typescript-eslint/parser</code> from 8.64.0 to 8.65.0 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1138">actions/setup-java#1138</a></li>
<li>chore(deps-dev): bump lint-staged from 17.0.8 to 17.2.0 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1136">actions/setup-java#1136</a></li>
<li>chore(deps-dev): bump typescript from 6.0.3 to 7.0.2 by <a href="https://github.com/dependabot"><code>@​dependabot</code></a>[bot] in <a href="https://redirect.github.com/actions/setup-java/pull/1137">actions/setup-java#1137</a></li>
<li>chore(deps): fix npm audited vulnerabilities by <a href="https://github.com/mhoffrog"><code>@​mhoffrog</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1140">actions/setup-java#1140</a></li>
<li>Fix formatting issues in README.md by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1144">actions/setup-java#1144</a></li>
<li>Remediate npm audit findings and rebuild distributions by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1145">actions/setup-java#1145</a></li>
<li>Set GRAALVM_HOME for GraalVM distributions by <a href="https://github.com/brunoborges"><code>@​brunoborges</code></a> with <a href="https://github.com/Copilot"><code>@​Copilot</code></a> in <a href="https://redirect.github.com/actions/setup-java/pull/1146">actions/setup-java#1146</a></li>
</ul>
<!-- raw HTML omitted -->
</blockquote>
<p>... (truncated)</p>
</details>
<details>
<summary>Commits</summary>
<ul>
<li><a href="https://github.com/actions/setup-java/commit/d1374f8ac74474200d16ef8ecee22c7ae7a51880"><code>d1374f8</code></a> Make Java problem matcher opt-in (<a href="https://redirect.github.com/actions/setup-java/issues/1326">#1326</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/5fb63c9bc97316aca87b7eae68a3404a62579dd7"><code>5fb63c9</code></a> Fix JetBrains Runtime hotfix version selection (<a href="https://redirect.github.com/actions/setup-java/issues/1321">#1321</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/a1bf0b5568e6a2d842b3426fa2d47b4cf0ad5d1b"><code>a1bf0b5</code></a> Add Microsoft OpenJDK 25.0.5.0.2 support (<a href="https://redirect.github.com/actions/setup-java/issues/1320">#1320</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/a3c80683014bc0e5a1aa6bf9fa3a1d2b32a593a0"><code>a3c8068</code></a> chore(deps): bump fast-xml-parser from 5.11.2 to 5.12.0 (<a href="https://redirect.github.com/actions/setup-java/issues/1323">#1323</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/9ce5b12cb90c06fc1b0e3343c3e65bb977578591"><code>9ce5b12</code></a> Architecture validation for JDK file installs (<a href="https://redirect.github.com/actions/setup-java/issues/1324">#1324</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/77dd5b2ce225ea11469928ac317850245a74ae78"><code>77dd5b2</code></a> Support Maven mirrors in generated settings.xml (<a href="https://redirect.github.com/actions/setup-java/issues/1289">#1289</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/644a850ee5ec48d9b701b1ec84e256c2037e2b0e"><code>644a850</code></a> Support exact Corretto release versions (<a href="https://redirect.github.com/actions/setup-java/issues/1310">#1310</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/dade0c5eef3aef41e81b015c85cc2712dbbadf01"><code>dade0c5</code></a> Save uncommitted changes (<a href="https://redirect.github.com/actions/setup-java/issues/1312">#1312</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/ef0b92225551f5dea37b94738e0faca5c4cb1d50"><code>ef0b922</code></a> Fix Liberica Java 25 release resolution (<a href="https://redirect.github.com/actions/setup-java/issues/1313">#1313</a>)</li>
<li><a href="https://github.com/actions/setup-java/commit/e144521edf97fa9c192b287815d50ed4a4569b23"><code>e144521</code></a> chore(deps): bump the monthly-npm-updates group with 12 updates (<a href="https://redirect.github.com/actions/setup-java/issues/1309">#1309</a>)</li>
<li>Additional commits viewable in <a href="https://github.com/actions/setup-java/compare/v4...v6">compare view</a></li>
</ul>
</details>
<br />

</details>

#### Commits

- `93ab6603` chore(deps): bump actions/setup-java from 4 to 6
  Bumps [actions/setup-java](https://github.com/actions/setup-java) from 4 to 6.
  - [Release notes](https://github.com/actions/setup-java/releases)
  - [Commits](https://github.com/actions/setup-java/compare/v4...v6)
  ---
  updated-dependencies:
  - dependency-name: actions/setup-java
    dependency-version: '6'
    dependency-type: direct:production
    update-type: version-update:semver-major
  ...
  Signed-off-by: dependabot[bot] <support@github.com>

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 1 | 1 |

#### Discussion

**@caos-obliquo** (2026-12-12):

> @dependabot rebase
>


### Merged: [#177](https://github.com/caos-obliquo/tboi-recomp/pull/177) — fix(bindings): give each raising closure its own class and member name

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 100 changed, +14358/-3.

<details>
<summary>Pull request body</summary>

Resolves #176.

## The bug

`install_raising` stored the class and member names in two fixed registry slots
(`__isaec_binding_class`, `__isaec_binding_method`) and the closure read them
back at call time. Every installation overwrote the previous pair, so every
"is not implemented" stub in a spec blamed the **last** member registered — a
class the script may never touch. The defect predates metamethods: methods and
properties used the same helper, and #170's single-class test could not see it.

## The fix

The names now travel as upvalues (`lua_pushstring` × 2 then
`lua_pushcclosure(..., 2)`), so each closure owns its identity. The registry
slots are gone.

## Evidence

- New test registers two classes: `First` with a method and `__len`, `Second`
  with a method, a property and its own `__len`, then calls into `First` through
  Lua. Captured failing against the old helper:
  `first:OnlyMethod()` → `isaec: Second:__len is not implemented`.
  With the fix: `isaec: First:OnlyMethod is not implemented` and
  `#first` → `isaec: First:__len is not implemented`.
- Reverting `src/api/registry.cpp` alone makes exactly that case fail and leaves
  the other 236 passing.
- `./build/tests/isaec_tests` → **237 cases, 0 failed** (236 on `main`).
- `-DISAEC_WITH_AUDIO=OFF` → **229 cases, 0 failed**.
- `-fsanitize=address,undefined` → **237 cases, 0 failed**, no diagnostics.
- README progress numbers that had drifted are corrected in the same commit:
  audio row `232/224` → `237/229`, renderer row `206` → `237`, layout note
  `159` → `237`.

## Not established

The property variant is installed but not probed here: a plain table instance
resolves a missing key through `__index` and never reaches `__propget`, which
only the value-class dispatcher uses. That path, the dual-table split
(`Binding` class table vs `__isaec_value_metatables`), the raising `__gc` stub
and the 17 hand-installed native metamethods are tracked in #178. #35 is closed:
its own acceptance criteria were delivered by #170.

</details>

#### Closes

- [`x`] [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) Wire the 76 metamethods from the generated spec into the runtime binding (closed)
- [` `] [#170](https://github.com/caos-obliquo/tboi-recomp/pull/170) feat(bindings): wire the 76 spec metamethods into the binding core (merged)
- [`x`] [#176](https://github.com/caos-obliquo/tboi-recomp/issues/176) Every "is not implemented" closure reports the last-registered class:member, not its own (closed)
- [`x`] [#178](https://github.com/caos-obliquo/tboi-recomp/issues/178) Metamethod runtime has two metatable tables and a raising __gc stub (closed)

#### Commits

- `1a342fb9` fix(bindings): give each raising closure its own class and member nam…
  …e [#176](https://github.com/caos-obliquo/tboi-recomp/issues/176)
  install_raising wrote the class and member names into two fixed registry slots
  that every installation overwrote, and the closure read them back at call time.
  Every "is not implemented" stub in a spec therefore blamed the last member
  installed. On a large spec that names a class the script never touched.
  The names now travel as upvalues (lua_pushcclosure with 2 upvalues), so each
  closure owns its identity.
  A two-class test pins it: First has a method and __len, Second has a method,
  a property and its own __len, and the class table for First is asked through
  Lua. Before the fix first:OnlyMethod() raised "Second:__len is not implemented";
  now it raises "First:OnlyMethod is not implemented" and #first raises
  "First:__len is not implemented". Reverting only src/api/registry.cpp makes
  that case fail while the other 236 pass.
  Suite 237 cases, 0 failed (236 before); 229 with ISAEC_WITH_AUDIO=OFF; 237 under
  ASan/UBSan. README counts that had drifted (232/224, 206, 159) are corrected in
  the same commit.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 3 | 3 |
| `build-noaudio/CMakeCache.txt` | 516 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CMakeCCompiler.cmake` | 86 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CMakeCXXCompiler.cmake` | 103 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CMakeDetermineCompilerABI_C.bin` | 0 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CMakeDetermineCompilerABI_CXX.bin` | 0 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CMakeSystem.cmake` | 15 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CompilerIdC/CMakeCCompilerId.c` | 959 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CompilerIdC/a.out` | 0 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CompilerIdCXX/CMakeCXXCompilerId.cpp` | 968 | 0 |
| `build-noaudio/CMakeFiles/4.5.1/CompilerIdCXX/a.out` | 0 | 0 |
| `build-noaudio/CMakeFiles/CMakeConfigureLog.yaml` | 5142 | 0 |
| `build-noaudio/CMakeFiles/CMakeDirectoryInformation.cmake` | 16 | 0 |
| `build-noaudio/CMakeFiles/InstallScripts.json` | 9 | 0 |
| `build-noaudio/CMakeFiles/Makefile.cmake` | 173 | 0 |
| `build-noaudio/CMakeFiles/Makefile2` | 394 | 0 |
| `build-noaudio/CMakeFiles/TargetDirectories.txt` | 28 | 0 |
| `build-noaudio/CMakeFiles/cmake.check_cache` | 1 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/DependInfo.cmake` | 36 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/build.make` | 322 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/cmake_clean.cmake` | 37 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/cmake_clean_target.cmake` | 3 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/compiler_depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/compiler_depend.ts` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/flags.make` | 12 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/link.txt` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/progress.make` | 16 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/anm2.cpp.o.d` | 108 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/archive.cpp.o.d` | 189 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/codec.cpp.o.d` | 103 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/collection.cpp.o.d` | 113 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/image.cpp.o.d` | 96 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/rooms.cpp.o.d` | 109 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/data/source.cpp.o.d` | 188 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/animation.cpp.o.d` | 135 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/audio_mixer.cpp.o.d` | 106 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/clock.cpp.o.d` | 111 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/engine.cpp.o.d` | 153 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/framebuffer.cpp.o.d` | 136 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/input.cpp.o.d` | 40 | 0 |
| `build-noaudio/CMakeFiles/isaec_core.dir/src/engine/sandbox.cpp.o.d` | 88 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/DependInfo.cmake` | 26 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/build.make` | 151 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/cmake_clean.cmake` | 16 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/compiler_depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/compiler_depend.ts` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/flags.make` | 10 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/link.txt` | 1 | 0 |
| `build-noaudio/CMakeFiles/isaec_headless.dir/progress.make` | 5 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/DependInfo.cmake` | 36 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/build.make` | 322 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/cmake_clean.cmake` | 37 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/cmake_clean_target.cmake` | 3 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/compiler_depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/compiler_depend.ts` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/flags.make` | 10 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/link.txt` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/progress.make` | 16 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/binding.cpp.o.d` | 133 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/bitset128.cpp.o.d` | 103 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/bitset128_lua.cpp.o.d` | 121 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/color.cpp.o.d` | 25 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/color_lua.cpp.o.d` | 121 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/field_class.cpp.o.d` | 124 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/field_classes_generated.cpp.o.d` | 24 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/lua_value.cpp.o.d` | 39 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/posvel_lua.cpp.o.d` | 123 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/registry.cpp.o.d` | 119 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/rng.cpp.o.d` | 22 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/rng_lua.cpp.o.d` | 121 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/vector.cpp.o.d` | 80 | 0 |
| `build-noaudio/CMakeFiles/isaec_lua.dir/src/api/vector_lua.cpp.o.d` | 121 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/DependInfo.cmake` | 24 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/build.make` | 117 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/cmake_clean.cmake` | 12 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/compiler_depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/compiler_depend.ts` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/flags.make` | 10 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/link.txt` | 1 | 0 |
| `build-noaudio/CMakeFiles/isaec_lzw_oracle.dir/progress.make` | 3 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/DependInfo.cmake` | 26 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/build.make` | 150 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/cmake_clean.cmake` | 16 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/compiler_depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/compiler_depend.ts` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/depend.make` | 2 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/flags.make` | 10 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/link.txt` | 1 | 0 |
| `build-noaudio/CMakeFiles/isaec_window.dir/progress.make` | 5 | 0 |
| `build-noaudio/CMakeFiles/progress.marks` | 1 | 0 |
| `build-noaudio/CTestTestfile.cmake` | 8 | 0 |
| `build-noaudio/Makefile` | 1264 | 0 |
| `build-noaudio/cmake_install.cmake` | 88 | 0 |
| `build-noaudio/tests/CMakeFiles/CMakeDirectoryInformation.cmake` | 16 | 0 |
| `build-noaudio/tests/CMakeFiles/isaec_tests.dir/DependInfo.cmake` | 47 | 0 |
| `build-noaudio/tests/CMakeFiles/isaec_tests.dir/__/src/platform/null_audio.cpp.o.d` | 102 | 0 |

#### Documentation

- `README.md`


### Merged: [#179](https://github.com/caos-obliquo/tboi-recomp/pull/179) — docs(arch000): record the mode 0x02 stored arm as the unresolved arm

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 2 changed, +216/-6.

<details>
<summary>Pull request body</summary>

Refs #110 (docs half) and #172 (§48 correction); supersedes #147.

## Why this replaces #147

#147's documentation is still correct and unmerged, but its branch starts at
`8366f7b`, so `HANDOFF.md` conflicts with every section added since (and its
handoff rewrite is a whole-file restructure). This branch re-applies the
`docs/arch000-format.md` addition onto current `main` and replaces that rewrite
with a single new section — **§50**, because #176's fix took §49.

## What it records

- The stored arm is selected when a chunk is not final and its length equals the
  1024-byte destination; native code copies it then XORs it with the
  table-refilled stream `0xaaae30` / `0xaca520`.
- **Measured:** of the 1155 entries that decode, **0** contain a `0x400` chunk;
  all **2647** failing entries contain at least one. §9.0's "203 PNGs mix
  `0x400` chunks with DEFLATE" is therefore retracted.
- Compressed mode-2 chunks use a standard zlib inflater (`0xaa6890`), which
  `decode_chunked` already implements — no MiniZ port is needed.
- PRNG correction: real LCG at `0xaca460` with multiplier `0x5851f42d4c957f2d`,
  addend `0x7f`, not `0xaa93e0`. Tested on `repentance.a` 531/532 with seven
  seeds plus a head-magic scan over 1818 entries: output stays random
  (printable 0.371-0.398, zeros 0.003-0.005), so framing/size/seeding are
  confirmed but the keystream is not.

## Second commit: §48 correction (#172)

§48 still ended with "the workflow has not executed end to end" and
"close/reopen … not measured on this repository yet". Both are now disproved by
the #172 session, so the paragraph is replaced with what happened: run
`48910924306` opened PR #175 with `VERSION 0.1.18` and 28 blocks (26 measured +
#170 + #173), close/reopen run `48911085153` passed all ten contexts, #175 merged
as `f2226b5`, the catch-up merge itself skipped the record job, and all 27 orphan
release PRs were closed. The remaining unmeasured part is stated as such
(regeneration after an unrelated merge, admin-merge route).

## Not established

Which of the three candidates explains the remaining keystream mismatch, and the
`0xaab040` runtime probe that would settle it (break in a running game, dump the
PRNG object and one failing entry header). Production keeps failing these
entries explicitly meanwhile.

Docs only: `docs/arch000-format.md` +164 lines, `docs/HANDOFF.md` §50 +36 and
the §48 paragraph rewritten.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)
- [`x`] [#147](https://github.com/caos-obliquo/tboi-recomp/pull/147) docs(arch000): correct the mode 0x02 reader path and record the stored-arm evidence (closed)
- [` `] [#170](https://github.com/caos-obliquo/tboi-recomp/pull/170) feat(bindings): wire the 76 spec metamethods into the binding core (merged)
- [`x`] [#172](https://github.com/caos-obliquo/tboi-recomp/issues/172) Release-record PRs are born with zero CI checks and can never merge (closed)
- [` `] [#173](https://github.com/caos-obliquo/tboi-recomp/pull/173) fix(ci): accumulate the changelog on one catch-up branch instead of one checkless PR per merge (merged)
- [` `] [#175](https://github.com/caos-obliquo/tboi-recomp/pull/175) chore(release): catch up the changelog and bump the patch version (merged)
- [`x`] [#176](https://github.com/caos-obliquo/tboi-recomp/issues/176) Every "is not implemented" closure reports the last-registered class:member, not its own (closed)

#### Commits

- `27e0d404` docs(arch000): record the mode 0x02 stored arm as the unresolved arm …
  …[#110](https://github.com/caos-obliquo/tboi-recomp/issues/110)
  PR #147 held this material but was branched at 8366f7b, so it conflicts in
  HANDOFF.md with every section added since. Re-applied the arch000-format.md
  addition onto current main and replaced its 84/48 handoff rewrite with one
  section, numbered 50 because #176's fix took 49.
  The measured result retracts §9.0's "203 PNGs mix 0x400 chunks with DEFLATE":
  across the 1155 entries that decode the stored chunk count is zero, and all 2647
  that fail contain at least one. Compressed chunks use a standard zlib inflater
  already implemented in decode_chunked, so #110's implementation half is
  satisfied; what remains is the stored arm's keystream, whose corrected
  transcription stayed random for seven seeds on entries 531/532.
  The second commit is a separate correction: §48 still claimed the release
  workflow had never run and that close/reopen was unmeasured, which the #172
  merge disproved.

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/HANDOFF.md` | 52 | 6 |
| `docs/arch000-format.md` | 164 | 0 |

#### Documentation

- `docs/HANDOFF.md`
- `docs/arch000-format.md`


### Merged: [#181](https://github.com/caos-obliquo/tboi-recomp/pull/181) — fix(bindings): route every metamethod through the binding core

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 10 changed, +308/-40.

<details>
<summary>Pull request body</summary>

Closes #178.

## The defect

`Binding` keeps its class table at `LUA_REGISTRYINDEX[class]`. `ValueClass`
creates a *second* table in `__isaec_value_metatables` and makes that the instance
metatable. Methods and properties kept working because one `__index` function on
the instance metatable reads the class table's `__propget`/`__index`, but Lua
dispatches operators from the instance metatable only, so a spec `__len` was
unreachable — `#v` returned 0 instead of raising.

## The fix

- `Binding` stays the source of truth. `register_metamethod` writes the class
  table and mirrors the key onto the instance metatable via
  `set_value_metamethod`; `push_class_metatable` copies the class table's
  metamethods when it creates that table, so a registration that happens before
  the class is installed is picked up later.
- `apply()` copies its raising closure the same way, so an unimplemented operator
  raises through Lua's dispatch instead of returning a no-op.
- `__gc` is the exception: the class table keeps `not_implemented_trampoline`,
  because the collector calls whatever the instance metatable holds and a raise
  there happens inside a collection.
- The 17 native metamethods now register through the core instead of writing
  their own metatable: Vector `__add,__sub,__mul,__div,__unm,__tostring`,
  BitSet128 `__band,__bor,__bxor,__bnot,__eq,__tostring`, Color `__mul`. The
  `__call` constructor stays on a table used as the *class table's* metatable,
  because it makes the class callable, not its instances.

## Evidence

- `./build/tests/isaec_tests` → **239 cases, 0 failed** (237 on main).
- `-DISAEC_WITH_AUDIO=OFF` → **231 cases, 0 failed**.
- `-fsanitize=address,undefined` → **239 cases, 0 failed**, no diagnostics.
- `spec_metamethods_reach_value_class_instances`: a one-class spec puts a raising
  `__len` on `Vector`, a real `ValueClass` instance is created, `#v` raises
  `Vector:__len is not implemented`. **Control:** with the copy disabled the same
  test fails because `#v` returns a number.
- `spec_gc_stub_does_not_raise_from_the_collector`: applying a spec with only
  `__gc` leaves the class table's `__gc` callable without raising, and collecting
  an instance does not raise. **Control:** removing the `__gc` skip makes the
  direct call raise.

## Not established

Only Vector, BitSet128 and Color instances were exercised through Lua; other
value classes keep their existing hand-installed pieces. This makes our two
tables agree — it is not a claim about how the shipping game lays its metatables
out. The spec's 49 `__gc` entries remain stubs with no real finalizer.

Note: the working tree here contains a tracked `build-noaudio/` inherited from
`main` (#180). It is not part of this change.

</details>

#### Closes

- [`x`] [#178](https://github.com/caos-obliquo/tboi-recomp/issues/178) Metamethod runtime has two metatable tables and a raising __gc stub (closed)
- [`x`] [#180](https://github.com/caos-obliquo/tboi-recomp/issues/180) build-noaudio/ and build-input/ are tracked in git: 351 build files, ~57 MB (closed)

#### Commits

- `0eb1d0c4` fix(bindings): route every metamethod through the binding core [#178]…
  …(https://github.com/caos-obliquo/tboi-recomp/issues/178)
  A registered metamethod could never run for a value class. Binding keeps its
  class table at LUA_REGISTRYINDEX[class], but ValueClass creates a second table in
  __isaec_value_metatables and makes that the instance metatable. Methods and
  properties survived because one __index function on the instance metatable reads
  the class table's __propget/__index; Lua dispatches operators from the instance
  metatable only, so a spec __len was unreachable and #v returned 0.
  Binding stays the source of truth. register_metamethod now mirrors its key onto
  the instance metatable through set_value_metamethod, and push_class_metatable
  copies the class table's metamethods when it creates that table, so an earlier
  registration is not lost. apply() copies the raising closure too, so an
  unimplemented operator raises through Lua's own dispatch. __gc is the exception:
  the class table keeps the harmless trampoline, because the collector calls
  whatever the instance metatable holds and a raise there happens mid-collection.
  The 17 native metamethods now go through register_metamethod instead of writing
  their own metatable: Vector __add/__sub/__mul/__div/__unm/__tostring,
  BitSet128 __band/__bor/__bxor/__bnot/__eq/__tostring, Color __mul. The __call
  constructor stays on the class table's metatable because it makes the class
  callable, not its instances.
  Suite 239 cases, 0 failed (237 before), 231 with ISAEC_WITH_AUDIO=OFF, 239 under
  ASan/UBSan. Both new cases were checked against a control: removing the copy
  makes #v return a number, removing the __gc skip makes the direct call raise.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 3 | 3 |
| `docs/HANDOFF.md` | 49 | 0 |
| `include/isaec/api/lua_value.hpp` | 21 | 0 |
| `src/api/binding.cpp` | 7 | 2 |
| `src/api/bitset128_lua.cpp` | 5 | 7 |
| `src/api/color_lua.cpp` | 5 | 7 |
| `src/api/lua_value.cpp` | 116 | 2 |
| `src/api/registry.cpp` | 15 | 3 |
| `src/api/vector_lua.cpp` | 14 | 16 |
| `tests/test_spec.cpp` | 73 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`


### Merged: [#182](https://github.com/caos-obliquo/tboi-recomp/pull/182) — chore(repo): untrack the committed build trees and guard the index

**Author:** @caos-obliquo  **Merged:** 2026-12-12  **Files:** 100 changed, +28/-29803.

<details>
<summary>Pull request body</summary>

Closes #180.

## What was wrong

`build-input/` and `build-noaudio/` were tracked on `main` — **351 paths, ~57 MB**. `build-input/` came from `387d510` (#106) and `build-noaudio/` from `81e0773` (#177, via `git add -A`). `.gitignore` listed `build/`, `build-asan/` and `build-android/` individually, so any new build directory name was unignored by default.

The symptom is not cosmetic: a fresh worktree inherits `CMakeCache.txt`, and reconfiguring `build-noaudio` fails with

```
The current CMakeCache.txt directory ... is different than the directory
/home/.../fix/176-raising-closure-names where CMakeCache.txt was created
```

## Change

- `git rm -r --cached build-noaudio build-input` → **351** staged deletions. Both trees stay on disk and remain usable; they are simply no longer tracked.
- `.gitignore`: `build*/` replaces the three named directories (`cmake-build-*/` kept).
- New CI job `repo-hygiene` / context **`no-tracked-build-artifacts`**: fails if `git ls-files` matches `build*/`, `cmake-build*/` or `CMakeCache.txt`.

## Evidence

- Positive control for the guard: the same pattern finds **351** paths in `origin/main`'s tree and **0** in this change's index.
- `./build/tests/isaec_tests` → **239 cases, 0 failed** (no source change).
- No production code touched.

## Not established

The blobs remain in history; no history rewrite was attempted (a protected branch with 100+ merges is a bad trade for ignorable weight). Clones still pay for them.

Because this adds a new required context, branch protection must list `no-tracked-build-artifacts` before or with the merge — that update is made through `gh api` alongside this PR.

</details>

#### Closes

- [` `] [#106](https://github.com/caos-obliquo/tboi-recomp/pull/106) fix(tools): port the game's LZW chunk dictionary (merged)
- [` `] [#177](https://github.com/caos-obliquo/tboi-recomp/pull/177) fix(bindings): give each raising closure its own class and member name (merged)
- [`x`] [#180](https://github.com/caos-obliquo/tboi-recomp/issues/180) build-noaudio/ and build-input/ are tracked in git: 351 build files, ~57 MB (closed)

#### Commits

- `a222f92f` chore(repo): stop tracking build trees and guard against a recurrence…
  … [#180](https://github.com/caos-obliquo/tboi-recomp/issues/180)
  build-input/ and build-noaudio/ were tracked on main (351 paths, ~57 MB).
  gitignore listed build/, build-asan/ and build-android/ by name, so any new
  build directory was unignored by default; build-noaudio came from 81e0773 via
  a git add -A. Every fresh worktree then inherited a CMakeCache.txt pointing at
  another checkout, and cmake refused to reuse the directory.
  Untrack both trees with --cached so the working copies survive, replace the
  per-directory ignore lines with build*/, and add a repo-hygiene CI job that
  fails when anything matching build*/, cmake-build*/ or CMakeCache.txt is
  tracked. Positive control: the same pattern finds 351 paths on origin/main's
  tree and 0 on this index. Suite 239 cases, 0 failed; no source change.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 21 | 0 |
| `.gitignore` | 7 | 3 |
| `build-input/CMakeCache.txt` | 0 | 454 |
| `build-input/CMakeFiles/4.4.5/CMakeCCompiler.cmake` | 0 | 86 |
| `build-input/CMakeFiles/4.4.5/CMakeCXXCompiler.cmake` | 0 | 103 |
| `build-input/CMakeFiles/4.4.5/CMakeDetermineCompilerABI_C.bin` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeDetermineCompilerABI_CXX.bin` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CMakeSystem.cmake` | 0 | 15 |
| `build-input/CMakeFiles/4.4.5/CompilerIdC/CMakeCCompilerId.c` | 0 | 945 |
| `build-input/CMakeFiles/4.4.5/CompilerIdC/a.out` | 0 | 0 |
| `build-input/CMakeFiles/4.4.5/CompilerIdCXX/CMakeCXXCompilerId.cpp` | 0 | 954 |
| `build-input/CMakeFiles/4.4.5/CompilerIdCXX/a.out` | 0 | 0 |
| `build-input/CMakeFiles/CMakeConfigureLog.yaml` | 0 | 5104 |
| `build-input/CMakeFiles/CMakeDirectoryInformation.cmake` | 0 | 16 |
| `build-input/CMakeFiles/InstallScripts.json` | 0 | 9 |
| `build-input/CMakeFiles/Makefile.cmake` | 0 | 169 |
| `build-input/CMakeFiles/Makefile2` | 0 | 340 |
| `build-input/CMakeFiles/TargetDirectories.txt` | 0 | 27 |
| `build-input/CMakeFiles/cmake.check_cache` | 0 | 1 |
| `build-input/CMakeFiles/isaec_core.dir/DependInfo.cmake` | 0 | 30 |
| `build-input/CMakeFiles/isaec_core.dir/build.make` | 0 | 226 |
| `build-input/CMakeFiles/isaec_core.dir/cmake_clean.cmake` | 0 | 25 |
| `build-input/CMakeFiles/isaec_core.dir/cmake_clean_target.cmake` | 0 | 3 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.internal` | 0 | 1430 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.make` | 0 | 2048 |
| `build-input/CMakeFiles/isaec_core.dir/compiler_depend.ts` | 0 | 2 |
| `build-input/CMakeFiles/isaec_core.dir/depend.make` | 0 | 2 |
| `build-input/CMakeFiles/isaec_core.dir/flags.make` | 0 | 12 |
| `build-input/CMakeFiles/isaec_core.dir/link.txt` | 0 | 2 |
| `build-input/CMakeFiles/isaec_core.dir/progress.make` | 0 | 10 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/archive.cpp.o.d` | 0 | 192 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/codec.cpp.o.d` | 0 | 90 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/collection.cpp.o.d` | 0 | 115 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/image.cpp.o.d` | 0 | 96 |
| `build-input/CMakeFiles/isaec_core.dir/src/data/source.cpp.o.d` | 0 | 190 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/clock.cpp.o.d` | 0 | 111 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/engine.cpp.o.d` | 0 | 154 |
| `build-input/CMakeFiles/isaec_core.dir/src/engine/input.cpp.o.d` | 0 | 41 |
| `build-input/CMakeFiles/isaec_headless.dir/DependInfo.cmake` | 0 | 25 |
| `build-input/CMakeFiles/isaec_headless.dir/build.make` | 0 | 135 |
| `build-input/CMakeFiles/isaec_headless.dir/cmake_clean.cmake` | 0 | 14 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.internal` | 0 | 410 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.make` | 0 | 893 |
| `build-input/CMakeFiles/isaec_headless.dir/compiler_depend.ts` | 0 | 2 |
| `build-input/CMakeFiles/isaec_headless.dir/depend.make` | 0 | 2 |
| `build-input/CMakeFiles/isaec_headless.dir/flags.make` | 0 | 10 |
| `build-input/CMakeFiles/isaec_headless.dir/link.d` | 0 | 124 |
| `build-input/CMakeFiles/isaec_headless.dir/link.txt` | 0 | 1 |
| `build-input/CMakeFiles/isaec_headless.dir/progress.make` | 0 | 4 |
| `build-input/CMakeFiles/isaec_headless.dir/src/platform/null_main.cpp.o.d` | 0 | 150 |
| `build-input/CMakeFiles/isaec_headless.dir/src/platform/null_renderer.cpp.o.d` | 0 | 110 |
| `build-input/CMakeFiles/isaec_lua.dir/DependInfo.cmake` | 0 | 32 |
| `build-input/CMakeFiles/isaec_lua.dir/build.make` | 0 | 258 |
| `build-input/CMakeFiles/isaec_lua.dir/cmake_clean.cmake` | 0 | 29 |
| `build-input/CMakeFiles/isaec_lua.dir/cmake_clean_target.cmake` | 0 | 3 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.internal` | 0 | 1314 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.make` | 0 | 1774 |
| `build-input/CMakeFiles/isaec_lua.dir/compiler_depend.ts` | 0 | 2 |
| `build-input/CMakeFiles/isaec_lua.dir/depend.make` | 0 | 2 |
| `build-input/CMakeFiles/isaec_lua.dir/flags.make` | 0 | 10 |
| `build-input/CMakeFiles/isaec_lua.dir/link.txt` | 0 | 2 |
| `build-input/CMakeFiles/isaec_lua.dir/progress.make` | 0 | 12 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/binding.cpp.o.d` | 0 | 135 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/color.cpp.o.d` | 0 | 24 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/color_lua.cpp.o.d` | 0 | 123 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/field_class.cpp.o.d` | 0 | 126 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/field_classes_generated.cpp.o.d` | 0 | 24 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/lua_value.cpp.o.d` | 0 | 39 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/posvel_lua.cpp.o.d` | 0 | 125 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/registry.cpp.o.d` | 0 | 121 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/vector.cpp.o.d` | 0 | 80 |
| `build-input/CMakeFiles/isaec_lua.dir/src/api/vector_lua.cpp.o.d` | 0 | 123 |
| `build-input/CMakeFiles/isaec_window.dir/DependInfo.cmake` | 0 | 26 |
| `build-input/CMakeFiles/isaec_window.dir/build.make` | 0 | 150 |
| `build-input/CMakeFiles/isaec_window.dir/cmake_clean.cmake` | 0 | 16 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.internal` | 0 | 955 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.make` | 0 | 1912 |
| `build-input/CMakeFiles/isaec_window.dir/compiler_depend.ts` | 0 | 2 |
| `build-input/CMakeFiles/isaec_window.dir/depend.make` | 0 | 2 |
| `build-input/CMakeFiles/isaec_window.dir/flags.make` | 0 | 10 |
| `build-input/CMakeFiles/isaec_window.dir/link.d` | 0 | 124 |
| `build-input/CMakeFiles/isaec_window.dir/link.txt` | 0 | 1 |
| `build-input/CMakeFiles/isaec_window.dir/progress.make` | 0 | 5 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_input.cpp.o.d` | 0 | 236 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_main.cpp.o.d` | 0 | 185 |
| `build-input/CMakeFiles/isaec_window.dir/src/platform/sdl_renderer.cpp.o.d` | 0 | 281 |
| `build-input/CMakeFiles/progress.marks` | 0 | 1 |
| `build-input/CTestTestfile.cmake` | 0 | 8 |
| `build-input/Makefile` | 0 | 905 |
| `build-input/Testing/Temporary/CTestCostData.txt` | 0 | 2 |
| `build-input/Testing/Temporary/LastTest.log` | 0 | 120 |
| `build-input/cmake_install.cmake` | 0 | 88 |
| `build-input/isaec_headless` | 0 | 0 |
| `build-input/isaec_window` | 0 | 0 |
| `build-input/tests/CMakeFiles/CMakeDirectoryInformation.cmake` | 0 | 16 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/DependInfo.cmake` | 0 | 34 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/build.make` | 0 | 279 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/cmake_clean.cmake` | 0 | 32 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/compiler_depend.internal` | 0 | 2211 |
| `build-input/tests/CMakeFiles/isaec_tests.dir/compiler_depend.make` | 0 | 2959 |


### Merged: [#184](https://github.com/caos-obliquo/tboi-recomp/pull/184) — Score the ARCH000 index checksum, and correct the name-resolution numbers [#110]

**Author:** @caos-obliquo  **Merged:** 2026-12-13  **Files:** 8 changed, +568/-22.

<details>
<summary>Pull request body</summary>

Closes nothing; advances [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110).

## What this measures

`tools/verify-archives.py` decodes every entry of all 22 installed archives with the existing Python reader and asks which candidate fold of the decoded bytes reproduces the index's 32-bit `crc` column. Eight candidates: CRC-32, FNV-1a 32, djb2-add, djb2-xor, Adler-32, and CRC-32 with the per-entry seed XORed into the result, used as the initial value, or XORed into the first four plaintext bytes.

| mode | entries | folded | best fold hits |
|---|---|---|---|
| `0x00` | 2,701 | 2,701 | 0 |
| `0x01` | 48 | 46 | 0 |
| `0x02` | 24,612 | 6,484 | 0 |

**The positive control fails.** Mode `0x00`'s codec is verified independently (all 2,701 entries are well-formed PNG/OGG/WAV), so a real fold must score near 100% there. It scores zero. The tool prints that verdict itself, and `docs/arch000-format.md` §7.1 now says no checksum may be called verified.

## What is established and what is not

Established: the column is content-derived, not random or name-based (29 duplicate-value groups in `graphics.a`, 64 entries, all decode byte-identically; 282 same-size groups with differing content all differ), and it is not any standard CRC/FNV/djb2/Adler variant with obvious seed handling.

Not established: what it folds. The live hypothesis, marked as a hypothesis, is the pre-pack source asset — the pipeline wrote these arrays and nothing reads them at runtime. Next probe is the code reading the zlib CRC-32 table at file offsets `0x73ef80`/`0x76e430`.

## Incidental corrections

- Name resolution re-measured: 22,323 / 27,361 = **81.59%** (was 81.46%), because the install and its `filelist.txt` updated (18,789 → 18,926 paths). The old figure is recorded as superseded, not retracted.
- README progress row said 2,647 mode 0x02 entries fail; that is the `repentance.a` share. Across all archives it is 18,128 of 24,612. Corrected without claiming the cause was measured outside `repentance.a`.
- Plan phase 5 (`tools/compare-decode.py`) is deliberately not written: no second manifest or decoder exists publicly. Recorded in HANDOFF §53.

## Verification

- `./isaec_tests`, three configs: **239 / 231 (`ISAEC_WITH_AUDIO=OFF`) / 239 (ASan+UBSan) cases, 0 failed**.
- `python3 tools/verify-archives.py --manifest …` exits 0, 27,361 entries; `python3 tools/release.py check` ok; `git diff --check` clean.
- No changes under `src/`, `include/`, `bindings/`.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)

#### Commits

- `3d8c1315` docs(references): record chenxukk/tboi-arm64 as consult-only before r…
  …eading it [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110)
  The licence gate goes in first so no source can be transcribed by accident.
  Their ARCH000 notes partly derive from our own docs, so the entry marks them
  corroboration-not-evidence and lists what does and does not transfer.
- `f130369c` docs(references): correct the chenxukk archive status and record the …
  …successor audit [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110)
  The previous commit called the repository "archived on 2026-12-03". GitHub
  reports `archived: false`; the stop date comes from the project's own
  ARCHIVE.md. An archived repository is frozen, this one is not, so the entry
  now says "no longer maintained since" and keeps the distinction on the record.
  Also records what the successor project was actually read for: it carries no
  ARCH000 reader or writer, so it cannot serve as a second implementation and
  the checksum fold must be identified from our own binary.
- `15226f48` feat(tools): score the ARCH000 index checksum against our decoder [#110]
  The index carries a 32-bit value per entry that this project has called a
  checksum without ever demonstrating it. `verify-archives.py` decodes every
  entry with `tools/isaac-archive.py` and asks which candidate fold of the
  decoded bytes reproduces that column.
  The four outcomes stay separate, because they mean different things: verified
  (a fold matched), crc-mismatch (decoded, no match), size-mismatch (decoded to
  the wrong length, so its bytes are not the asset and are never folded) and
  decode-failed (did not decode at all). Merging them would hide which failure
  the project actually has.
  Mode 0x00 is the positive control. Its codec is verified independently, so a
  real fold must score near 100% there; the tool prints the verdict itself
  instead of leaving the reader to infer it, and exits 2 only on a container
  invariant failure. `--manifest` emits one JSON object per entry for offline
  diffs, and the tool skips cleanly when no archives are installed, because CI
  has no game.
  Measured on the current install: 0 of 9,231 folded entries for every candidate
  in every mode, and 0 of 2,701 on mode 0x00, so the fold is unidentified and the
  `verified` column is not a correctness score. The tool does not establish what
  the build pipeline hashed; `docs/arch000-format.md` section 7.1 records that
  boundary and the next probe.
- `e9894c28` docs(findings): the index fold is unidentified; re-measure name resol…
  …ution [#110]
  `verify-archives.py` scores zero for all eight candidate folds across 9,231
  decoded entries, including mode 0x00, whose codec is independently verified.
  The positive control failing is the result: the column is content-derived (29
  duplicate-value groups in `graphics.a` all decode byte-identically, and 282
  same-size groups with differing content all differ) but it is not CRC-32,
  FNV-1a, djb2, Adler-32, or CRC-32 with the per-entry seed mixed in. The live
  hypothesis, recorded as a hypothesis, is that the build pipeline folded the
  pre-pack source asset, which a PNG re-encode would make unrecoverable from the
  shipped bytes. Section 7 previously implied the column was understood; it now
  carries the measured table and says no checksum may be called verified.
  Name resolution is re-measured against the current install: 22,323 of 27,361
  entries, 81.59%. The old 22,186 of 27,236 = 81.46% was true of a previous
  manifest (18,789 paths, 1,035,552 bytes now 18,926) and 125 more entries, so it
  is superseded rather than wrong, and the note says which. Every per-archive row
  is from the same run.
  The README progress row said 2,647 entries fail. That is the `repentance.a`
  share; across all 22 archives 18,128 of the 24,612 mode 0x02 entries fail, and
  the row now says so without claiming the cause was measured outside
  `repentance.a`. The roadmap's "no Android-native port" line now names both
  neighbours, because chenxukk is Android on 1.7.9b and erofey88 is 1.9.7.20 on
  aarch64 Linux — neither closes the target.
  HANDOFF section 53 records the table, the negative result, the two dead ends
  (plan phase 5 needs a second manifest that does not exist publicly, and the
  first container invariant wrongly assumed `size` was a payload length) and the
  next probe: the code that reads the zlib CRC-32 table at file offsets
  `0x73ef80` and `0x76e430`.

#### Files changed

| file | + | - |
|---|---:|---:|
| `README.md` | 1 | 1 |
| `docs/HANDOFF.md` | 92 | 6 |
| `docs/arch000-format.md` | 50 | 8 |
| `docs/reimplementation-references.md` | 40 | 0 |
| `docs/roadmap.md` | 5 | 1 |
| `tools/README.md` | 13 | 1 |
| `tools/isaac-archive.py` | 5 | 5 |
| `tools/verify-archives.py` | 362 | 0 |

#### Documentation

- `README.md`
- `docs/HANDOFF.md`
- `docs/arch000-format.md`
- `docs/reimplementation-references.md`
- `docs/roadmap.md`
- `tools/README.md`


### Merged: [#186](https://github.com/caos-obliquo/tboi-recomp/pull/186) — Point the crc-table probe at its issue [#185]

**Author:** @caos-obliquo  **Merged:** 2026-12-13  **Files:** 1 changed, +7/-5.

<details>
<summary>Pull request body</summary>

One line in HANDOFF §53 now names [#185](https://github.com/caos-obliquo/tboi-recomp/issues/185), so the dead-end record and the tracker point at each other. Docs only; no code.

</details>

#### Closes

- [` `] [#185](https://github.com/caos-obliquo/tboi-recomp/issues/185) Find the code that reads the zlib CRC-32 table, to name or exclude the index fold (open)

#### Commits

- `f3b4f0fd` docs(handoff): point the crc-table probe at its issue [#185]
  Section 53 named the next probe in prose but not in the tracker, so the two
  directions of the cross-reference were missing: carrying the issue number here
  means the next session lands on the acceptance criteria instead of re-deriving
  the plan from a paragraph.
  Refs #185, #110.

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/HANDOFF.md` | 7 | 5 |

#### Documentation

- `docs/HANDOFF.md`


### Merged: [#188](https://github.com/caos-obliquo/tboi-recomp/pull/188) — Fix the release workflow: issue references from links, not raw #N [#187]

**Author:** @caos-obliquo  **Merged:** 2026-12-13  **Files:** 3 changed, +188/-5.

<details>
<summary>Pull request body</summary>

Fixes [#187](https://github.com/caos-obliquo/tboi-recomp/issues/187).

## The bug

`tools/release.py` collected linked issues with `re.findall(r"#(\d+)", pr_body)`. Dependabot PR #125 embeds the upstream release notes for `actions/setup-java`, which cite `https://redirect.github.com/actions/setup-java/issues/597`. That `#597` was looked up in **this** repository, `gh issue view` exited 1, and `check=True` aborted `cmd_record_missing` before it could push `release/changelog`. Every `Release version` run since #125 failed, so the changelog stayed at 0.1.18 while seven merges went unrecorded.

Nothing in CI exercised it: the workflow only runs on `pull_request: closed`, and the caller's `if not info: continue` guard was unreachable because `gh_issue` raised first.

## The fix

- `linked_issue_numbers()` reads **links** before text: a markdown link or HTML anchor contributes a number only when its URL path names this repository, and its text is replaced so an external `#597` cannot be re-read as bare prose. Bare `#N` in prose still counts.
- `gh_issue` warns and returns nothing instead of raising, so one dead reference cannot take the whole catch-up down.
- `release.py selftest` holds the real dependabot snippet and six other cases, including the raw-URL-with-comment-fragment shape. The existing required job `release-notes-are-writable` runs it (a step in an existing job, not a new context).

## Evidence

- Control that the case can fail: the old expression returns `[597]` on that body, the new function returns `[]`.
- Integration: a scratch clone of `main` with the patched script runs `record-missing --summary` and records the seven missing merges (#125, #177, #179, #181, #182, #184, #186), bumps `0.1.18 -> 0.1.19`, and `release.py check` prints `changelog ok for 0.1.19`.
- No C++ touched; suite unchanged. `git diff --check` clean.

After merge, the workflow itself will push `release/changelog` and open the catch-up PR. That PR is token-authored and arrives without check runs, so it needs an admin merge or `gh pr close/reopen` with a personal credential — the workflow body already says which.

</details>

#### Closes

- [` `] [#125](https://github.com/caos-obliquo/tboi-recomp/pull/125) chore(deps): bump actions/setup-java from 4 to 6 (merged)
- [` `] [#177](https://github.com/caos-obliquo/tboi-recomp/pull/177) fix(bindings): give each raising closure its own class and member name (merged)
- [` `] [#179](https://github.com/caos-obliquo/tboi-recomp/pull/179) docs(arch000): record the mode 0x02 stored arm as the unresolved arm (merged)
- [` `] [#181](https://github.com/caos-obliquo/tboi-recomp/pull/181) fix(bindings): route every metamethod through the binding core (merged)
- [` `] [#182](https://github.com/caos-obliquo/tboi-recomp/pull/182) chore(repo): untrack the committed build trees and guard the index (merged)
- [` `] [#184](https://github.com/caos-obliquo/tboi-recomp/pull/184) Score the ARCH000 index checksum, and correct the name-resolution numbers [#110] (merged)
- [` `] [#186](https://github.com/caos-obliquo/tboi-recomp/pull/186) Point the crc-table probe at its issue [#185] (merged)
- [`x`] [#187](https://github.com/caos-obliquo/tboi-recomp/issues/187) Release version workflow dies on an external issue reference in a dependabot PR body (closed)

#### Commits

- `f164cb12` fix(release): take issue references from links, not raw #N text [#187]
  `compose_pr_block` read issue numbers with `re.findall(r"#(\d+)", body)`. A
  dependabot body embeds upstream release notes, and PR #125 cited
  `https://redirect.github.com/actions/setup-java/issues/597`, so the record step
  ran `gh issue view 597` against this repository. `check=True` turned the exit 1
  into a traceback, `cmd_record_missing` died before pushing `release/changelog`,
  and every `Release version` run since then failed — seven merges unrecorded and
  the changelog frozen at 0.1.18.
  The parser now resolves links first: a markdown link or HTML anchor contributes
  a number only when its URL names this repository, and its text is dropped so an
  external `#597` cannot be re-read as prose. Bare `#N` still counts, because that
  is how our own bodies cite issues. `gh_issue` also warns and returns nothing
  instead of raising, so a single dead reference cannot kill the catch-up again.
  `release.py selftest` encodes the exact dependabot snippet plus both directions
  of the confusion, and `release-notes-are-writable` now runs it. The control is
  in the commit: the old expression yields [597] for that body, the new one [].
  Measured in a scratch clone of main: record-missing now records #125, #177,
  #179, #181, #182, #184 and #186, bumps 0.1.18 -> 0.1.19, and `check` passes.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 5 | 0 |
| `docs/HANDOFF.md` | 46 | 0 |
| `tools/release.py` | 137 | 5 |

#### Documentation

- `docs/HANDOFF.md`


## [0.1.20] - 2026-12-15

### Merged: [#197](https://github.com/caos-obliquo/tboi-recomp/pull/197) — docs(plan): anchor the first playable slice [#192]

**Author:** @caos-obliquo  **Merged:** 2026-12-14  **Files:** 8 changed, +370/-76.

<details>
<summary>Pull request body</summary>

## What this changes

- Adds `docs/playable-slice-plan.md`, the authoritative execution plan: **M1 is one real room on Linux x86_64**, then M2 floor/shell, M3 Android parity, M4 optional parity.
- Rewrites the roadmap around the M0-M4 milestones and removes dead PR/sound/heat blockers.
- Adds a clear **not static recompilation** section. This project does not lift `isaac-ng.exe` machine code, does not load the original binary, and does not re-link it.
- Corrects the output order to **Linux first, then Android**, and removes stale "0 implemented", "draws nothing", old-hash, and "nothing to draw" claims.
- Updates `README.md`, `MAP.md`, `PROGRESS.md`, `docs/HANDOFF.md` §1/§2/§55, `docs/handoff.md` (archived banner), and the `AGENTS.md` cross-document list.

## Why

The project already spent its discovery budget on the binding surface, ANM2/ARCH000/room parsing, renderer, audio, and input. The missing piece is an update loop that owns a room, a player, and entities. Full 1:1 content parity is a multi-year tail, not the gate. M1 is deliberately one room, not a floor, menu, save system, or mod host.

Tracking epic: #192. Child work: #183 (collision/camera), #193 (asset provider), #194 (room composition), #195 (smoke harness), #196 (content-blocklist CI).

## Verification

- `cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo && cmake --build build -j$(nproc)`
- `./build/tests/isaec_tests` → **239 cases, 0 failed**
- `git diff --check` clean
- Docs/comment only; no engine behavior, no game bytes.

Refs #192.

</details>

#### Closes

- [` `] [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183) Walk a real room: per-axis wall collision and a clamped camera (open)
- [` `] [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) Epic: first playable slice - one real room on Linux, then Android parity (open)
- [`x`] [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193) M1: runtime asset provider from the user's install (closed)
- [` `] [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) M1: compose the first playable room (player, tears, enemy, pickup, health) (open)
- [` `] [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) M1: deterministic smoke harness and evidence capture (open)
- [` `] [#196](https://github.com/caos-obliquo/tboi-recomp/issues/196) M0: content-blocklist CI for game assets and oversized files (open)

#### Commits

- `dbb347ae` docs(plan): anchor the first playable slice and rewrite the roadmap […
  …#192]
  Add the execution plan that replaces 'full 1:1 port' as the success criterion with one real room on Linux, then Android. The plan names M0-M4, the M1 acceptance criteria, the work map (#183, #193-#196), non-goals, risks and the decision gate.
  Clarify that this is a clean-room reimplementation, not static recompilation: no isaac-ng.exe machine code is lifted, loaded or re-linked. Correct the stale Linux/Android order, the '0 implemented' and 'draws nothing' claims, the dead PR blockers, and the old hash. Mark docs/handoff.md as an archived snapshot and add the plan to the cross-document list.
  Plan-only change; no engine behavior. Test suite: 239 cases, 0 failed.

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 3 | 0 |
| `MAP.md` | 11 | 9 |
| `PROGRESS.md` | 10 | 1 |
| `README.md` | 50 | 12 |
| `docs/HANDOFF.md` | 44 | 12 |
| `docs/handoff.md` | 6 | 0 |
| `docs/playable-slice-plan.md` | 167 | 0 |
| `docs/roadmap.md` | 79 | 42 |

#### Documentation

- `AGENTS.md`
- `MAP.md`
- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/handoff.md`
- `docs/playable-slice-plan.md`
- `docs/roadmap.md`


### Merged: [#199](https://github.com/caos-obliquo/tboi-recomp/pull/199) — feat(engine): walk a real room with per-axis collision and a camera [#183]

**Author:** @caos-obliquo  **Merged:** 2026-12-14  **Files:** 10 changed, +789/-16.

<details>
<summary>Pull request body</summary>

## Summary

M1's first code task: walk one real `rooms.a` room with white-box geometry, per-axis collision and a following camera. No game bytes, no machine code lifted, no change to the binding surface.

- `include/isaec/engine/room_move.hpp` + `src/engine/room_move.cpp` (SDL-free): `RoomGeometry{origin, cell, width, height, doors}`, `room_is_wall`, `room_move`, `room_camera`.
- Movement is x first, then y. The border ring is wall except door cells. A blocked axis stops exactly at the wall face and the other axis slides; because the clamp uses the wall face, one large `speed * dt` cannot tunnel. The outer rectangle stays a hard bound until room transitions exist (M2).
- `room_camera` follows the entity, clamps inside the room rectangle and centres an axis smaller than the viewport.
- `isaec_window walk <rooms.a> <entry> <room-index> [frames] [width] [height]` draws a real floor plan as 64 px white-box tiles and moves a 32 px square at 240 px/s on a fixed 60 Hz step (keyboard or XInput-shaped pad 0). It prints room size, doors/spawns, frames, elapsed, pacing, draws, presented, live textures, final position and camera.
- 11 new tests: wall stop, slide, corner, door passability vs adjacent border wall, large-dt tunnelling, zero move/zero dt/negative dt/zero speed, degenerate geometry, camera edges, centring, non-zero origin.
- README Progress, README run section, PROGRESS.md, `docs/playable-slice-plan.md` and HANDOFF §56 updated in the same commit.

## Verification (run in this tree)

| Build | Result |
|---|---|
| baseline `main` @ `c69a195` | **239 cases, 0 failed** |
| this branch, RelWithDebInfo | **250 cases, 0 failed** |
| this branch, `-DISAEC_WITH_AUDIO=OFF` | **242 cases, 0 failed** |
| Debug ASan/UBSan (`-fsanitize=address,undefined`, `ASAN_OPTIONS=detect_leaks=1`) | **250 cases, 0 failed**, no sanitizer report |

Real install headless run (5 frames, 480x270):

```
rooms     entry 1, 572 rooms, showing index 0
room      (null) (type 0 variant 0 difficulty 1 15x9 cells, 960.0 x 576.0 px)
doors     4, spawns 0
position  x=480.00 y=288.00 (room px)
camera    x=240.00 y=153.00 (room px)
frames    5
draws     230
presented 5
textures  0 live
```

The `(null)` room name is the six bytes literally stored in `rooms.a` for an ordinary room (confirmed at the parser: `name_length=6`, bytes `( n u l l )`). `isaec_window room` printed the same before this change; it is source data, not a formatting bug.

## Not established

- Tiles, props, entity types/art: still white boxes.
- Room transitions and door destinations: door cells are passable but lead nowhere; the outer rectangle is a hard bound.
- The shipping collision shape and any pixel/gameplay parity; the 64 px cell and 32 px square are chosen white-box constants.
- Camera behaviour beyond the rectangle clamp and axis centring.

## Issue

Refs #183. Part of the M1 critical path in #192.

</details>

#### Closes

- [` `] [#183](https://github.com/caos-obliquo/tboi-recomp/issues/183) Walk a real room: per-axis wall collision and a clamped camera (open)
- [` `] [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) Epic: first playable slice - one real room on Linux, then Android parity (open)

#### Commits

- `d17fafbd` feat(engine): walk a real room with per-axis collision and a camera […
  …#183]
  M1's first code task: make one real `rooms.a` room walkable before any
  asset or entity work. `room_move` is SDL-free and takes the room's real
  width, height and door cells. Movement is x then y; each axis stops at the
  wall face, so a blocked axis slides and a large `speed * dt` cannot tunnel
  through the one-cell border. Door cells are passable but still bounded by
  the room rectangle because transitions are M2. `room_camera` follows the
  walker, clamps to the room and centres an axis smaller than the viewport.
  `isaec_window walk <rooms.a> <entry> <index>` draws the real floor plan as
  64 px white-box tiles and moves a 32 px square with keyboard or pad 0. The
  model is explicit white box: tiles, props, entity art and the shipping
  collision shape are not decoded.
  Verified: 250 cases, 0 failed (239 before); 242 with ISAEC_WITH_AUDIO=OFF;
  250 under Debug ASan/UBSan with no report. Real install, 5 frames at
  480x270: basement entry 1, room 0 is 15x9 cells / 960x576 px with 4 doors,
  camera (240,153), 230 draws, 5 presented.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `PROGRESS.md` | 7 | 6 |
| `README.md` | 25 | 6 |
| `docs/HANDOFF.md` | 48 | 3 |
| `docs/playable-slice-plan.md` | 4 | 0 |
| `include/isaec/engine/room_move.hpp` | 79 | 0 |
| `src/engine/room_move.cpp` | 185 | 0 |
| `src/platform/sdl_main.cpp` | 201 | 1 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_room_move.cpp` | 238 | 0 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#200](https://github.com/caos-obliquo/tboi-recomp/pull/200) — feat(engine): load the M1 assets from the user's install [#193]

**Author:** @caos-obliquo  **Merged:** 2026-12-14  **Files:** 13 changed, +1785/-67.

<details>
<summary>Pull request body</summary>

Closes #193.

## Why

Every existing route took an archive *path*, so it hardcoded which file an asset lived in, and nothing could report a missing install as a missing install. #193 replaces that with one provider configured by an install root, so the M1 room can load all five assets it needs and fail loudly when one is absent.

## What

- `isaec::engine::AssetProvider` (SDL-free, `include/isaec/engine/asset_provider.hpp`, `src/engine/asset_provider.cpp`): validates `<root>/resources/packed`; resolves `<name>` inside it while rejecting `/`, `\` and `..`; caches an archive after its first successful open; finds resources by `data::resource_name_hash` over `Archive::entries()` (no manifest needed); typed errors `install_missing`, `archive_missing`, `invalid_archive_name`, `resource_missing`, `decode_failed`, `unsupported_mode`, `malformed_asset`; surface `read_entry`, `read`, `read_image`, `read_anm2`, `read_sound`. `read_anm2` resolves **every** declared spritesheet and treats a missing one as a hard error.
- `data::decode_wav` (`include/isaec/data/wav.hpp`, `src/data/wav.cpp`): RIFF/WAVE 16-bit PCM mono/stereo, unknown chunks skipped with their pad byte; 8/24/32-bit, float, compressed, truncated and empty data rejected with a `wav:` error.
- `isaec_window walk <install-root> [room-index] [frames] [width] [height]` (defaults 0 / 300 / 1280x720) loads `rooms.a` entry 1, the player document with both sheets, the basement floor and `resources/sfx/tear block.wav` through the provider and prints one evidence line each. Rendering stays white box.
- 28 tests: `tests/test_wav.cpp` (12) and `tests/test_asset_provider.cpp` (16) over synthetic temp archives, so the suite never needs the game. The real-install case is gated by `ISAEC_TBOI_INSTALL`: silent when unset, loud when set but unusable.
- Docs in this commit: README Progress + walk command + `ISAEC_TBOI_INSTALL`, `PROGRESS.md`, HANDOFF §57, `playable-slice-plan.md`.

## Evidence (all run in this session)

Reference install is the current Steam build of **Repentance+** (appid 250900, buildid 26934614, updated 2026-11-27).

```
clean RelWithDebInfo build                         278 cases, 0 failed
-DISAEC_WITH_AUDIO=OFF                             270 cases, 0 failed
Debug ASan/UBSan (-fsanitize=address,undefined)    278 cases, 0 failed, no report
same, with ISAEC_TBOI_INSTALL set                  278 cases, 0 failed, no report
ISAEC_TBOI_INSTALL=<install> ./build/tests/isaec_tests
  real install: rooms.a entry 1 572 rooms; player 258304 bytes, 2 sheets; floor 468x468; sfx 44100 Hz 1 ch 7196 frames
SDL_VIDEODRIVER=dummy ./build/isaec_window walk "$GAME" 0 5 480 270
  install/rooms/player/floor/sfx evidence lines, exit 0, 230 draws, 5 presented,
  0 live textures, position (480, 288), camera (240, 153), peak RSS 657892 KB
negative: walk /tmp/opencode/no-such-install ...
  install_missing: install missing: <root>/resources/packed is not a directory (expected <root>/resources/packed)   exit 1
negative: walk "$GAME" 572 ...
  rooms.a entry 1 has 572 rooms; index 572 is out of range                                                          exit 1
```

The walk peak RSS is the accepted cost of caching the 633 MB `afterbirthp.a` for M1.

## Not established

- The loaded art is **not composed** — the walker is still a white box; the floor texture is measured, not drawn.
- The SFX is **decoded, not triggered** (no mixing, no trigger policy).
- The mode 0x02 third arm (#110) is untouched; M1 does not depend on it, and the player entry it uses decodes cleanly.
- No mod overlays, no full resource graph, no locale variants, no archive writing.
- No Android check of the provider; no shipping-game behavioural or pixel parity.

No game bytes are committed.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)
- [`x`] [#193](https://github.com/caos-obliquo/tboi-recomp/issues/193) M1: runtime asset provider from the user's install (closed)

#### Commits

- `23ce4a97` feat(engine): load the M1 assets from the user's install [#193](https…
  …://github.com/caos-obliquo/tboi-recomp/issues/193)
  The walk route only ever read one archive path at a time, so every route
  hardcoded which file an asset lived in and nothing could fail on a missing
  install. #193 replaces that with one provider configured by an install root.
  `isaec::engine::AssetProvider` validates `<root>/resources/packed`, resolves
  archive names inside it while rejecting `/`, `\` and `..`, caches an archive
  after its first successful open, and finds resources by full-path hash over the
  archive index. Failures are typed (install_missing, archive_missing,
  invalid_archive_name, resource_missing, decode_failed, unsupported_mode,
  malformed_asset) instead of placeholders. `read_anm2` resolves every declared
  spritesheet and treats a missing sheet as a hard error, which the #145 runner
  previously handled by hand.
  `data::decode_wav` adds the missing RIFF/WAVE reader: 16-bit PCM mono or
  stereo, unknown chunks skipped, and 8/24/32-bit, float, compressed, truncated
  and empty data rejected with a `wav:` error.
  `isaec_window walk` now takes the install root and loads rooms.a entry 1, the
  player document with both sheets, the basement floor and one SFX through the
  provider, printing one evidence line each. Rendering is unchanged and still
  white box: composition and SFX playback are #194.
  Tests: 12 WAV + 16 provider cases over synthetic temp archives, so the suite
  never needs the game; the real-install case runs only when ISAEC_TBOI_INSTALL
  is set and is silent otherwise. 278 cases, 0 failed; 270 with
  ISAEC_WITH_AUDIO=OFF; ASan/UBSan clean, including with the real install.
  Measured on the reference install: 572 rooms, player 258304 bytes / 2 sheets,
  floor 468x468, sfx 44100 Hz mono 7196 frames; walk peak RSS 657892 KB with the
  633 MB afterbirthp.a cached.
  Not established: art composition, SFX triggering, mod overlays, the full
  resource graph, Android, and parity.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 2 | 0 |
| `PROGRESS.md` | 14 | 6 |
| `README.md` | 44 | 18 |
| `docs/HANDOFF.md` | 97 | 6 |
| `docs/playable-slice-plan.md` | 12 | 4 |
| `include/isaec/data/wav.hpp` | 44 | 0 |
| `include/isaec/engine/asset_provider.hpp` | 130 | 0 |
| `src/data/wav.cpp` | 167 | 0 |
| `src/engine/asset_provider.cpp` | 326 | 0 |
| `src/platform/sdl_main.cpp` | 90 | 33 |
| `tests/CMakeLists.txt` | 2 | 0 |
| `tests/test_asset_provider.cpp` | 577 | 0 |
| `tests/test_wav.cpp` | 280 | 0 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#190](https://github.com/caos-obliquo/tboi-recomp/pull/190) — docs(handoff): correct stale manifest counts

**Author:** @caos-obliquo  **Merged:** 2026-12-15  **Files:** 2 changed, +5/-5.

<details>
<summary>Pull request body</summary>

Follow-up to the re-measurement in #110.

Commit 5f55c0b moved name resolution to the current install — `filelist.txt` grew from 18,789 to 18,926 paths, so coverage is now **22,323 / 27,361 = 81.59%** and `afterbirthp.a` reaches **99.70%** — and updated `docs/arch000-format.md` §11 plus the coverage table in `docs/HANDOFF.md`. Two places were missed and still quoted the old manifest:

- `docs/HANDOFF.md` §5.3: 18,789 → 18,926 paths, 99.58% → 99.70% for `afterbirthp.a`, and the derived unnamed share 18.5% → 18.4%.
- `include/isaec/data/archive.hpp`: header still claimed 81.46%; now 81.59%.

Historical references that explicitly describe the older 18,789-path install (e.g. the drift note at `docs/HANDOFF.md` line 157 and the correction paragraphs) are intentionally unchanged. The accidental-collision estimate remains ≈1.8% (4180 × 18926 / 2^32).

Refs #110. Docs/comment only; no behaviour change.

</details>

#### Closes

- [` `] [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110) Implement MiniZ stage for mode 0x02 and correct PRNG transcription (open)

#### Commits

- `ae74d085` docs(handoff): correct stale manifest counts [#110](https://github.co…
  …m/caos-obliquo/tboi-recomp/issues/110)
  Commit 5f55c0b re-measured name resolution against the updated install
  (22,323 / 27,361 = 81.59%, up from 22,186 / 27,236 = 81.46%) and updated
  docs/arch000-format.md §11 plus the coverage table in docs/HANDOFF.md, but
  left §5.3's body and the archive.hpp header on the old manifest.
  Update the remaining §5.3 figures to the 18,926-path manifest: 18,926 paths
  in place of 18,789, afterbirthp.a at 99.70% in place of 99.58%, and the
  derived unnamed share from 18.5% to 18.4%. The collision estimate stays at
  about 1.8% (4180 x 18926 / 2^32). Historical references that explicitly say
  they describe the older 18,789-path install are left intact.
- `75fafa4c` Merge branch 'main' into fix/110-stale-manifest-counts

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/HANDOFF.md` | 4 | 4 |
| `include/isaec/data/archive.hpp` | 1 | 1 |

#### Documentation

- `docs/HANDOFF.md`


### Merged: [#126](https://github.com/caos-obliquo/tboi-recomp/pull/126) — chore(deps): bump actions/upload-artifact from 4 to 7

**Author:** @app/dependabot  **Merged:** 2026-12-15  **Files:** 1 changed, +1/-1.

<details>
<summary>Pull request body</summary>

Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from 4 to 7.
<details>
<summary>Release notes</summary>
<p><em>Sourced from <a href="https://github.com/actions/upload-artifact/releases">actions/upload-artifact's releases</a>.</em></p>
<blockquote>
<h2>v7.0.0</h2>
<h2>v7 What's new</h2>
<h3>Direct Uploads</h3>
<p>Adds support for uploading single files directly (unzipped). Callers can set the new <code>archive</code> parameter to <code>false</code> to skip zipping the file during upload. Right now, we only support single files. The action will fail if the glob passed resolves to multiple files. The <code>name</code> parameter is also ignored with this setting. Instead, the name of the artifact will be the name of the uploaded file.</p>
<h3>ESM</h3>
<p>To support new versions of the <code>@actions/*</code> packages, we've upgraded the package to ESM.</p>
<h2>What's Changed</h2>
<ul>
<li>Add proxy integration test by <a href="https://github.com/Link"><code>@​Link</code></a>- in <a href="https://redirect.github.com/actions/upload-artifact/pull/754">actions/upload-artifact#754</a></li>
<li>Upgrade the module to ESM and bump dependencies by <a href="https://github.com/danwkennedy"><code>@​danwkennedy</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/762">actions/upload-artifact#762</a></li>
<li>Support direct file uploads by <a href="https://github.com/danwkennedy"><code>@​danwkennedy</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/764">actions/upload-artifact#764</a></li>
</ul>
<h2>New Contributors</h2>
<ul>
<li><a href="https://github.com/Link"><code>@​Link</code></a>- made their first contribution in <a href="https://redirect.github.com/actions/upload-artifact/pull/754">actions/upload-artifact#754</a></li>
</ul>
<p><strong>Full Changelog</strong>: <a href="https://github.com/actions/upload-artifact/compare/v6...v7.0.0">https://github.com/actions/upload-artifact/compare/v6...v7.0.0</a></p>
<h2>v6.0.0</h2>
<h2>v6 - What's new</h2>
<blockquote>
<p>[!IMPORTANT]
actions/upload-artifact@v6 now runs on Node.js 24 (<code>runs.using: node24</code>) and requires a minimum Actions Runner version of 2.327.1. If you are using self-hosted runners, ensure they are updated before upgrading.</p>
</blockquote>
<h3>Node.js 24</h3>
<p>This release updates the runtime to Node.js 24. v5 had preliminary support for Node.js 24, however this action was by default still running on Node.js 20. Now this action by default will run on Node.js 24.</p>
<h2>What's Changed</h2>
<ul>
<li>Upload Artifact Node 24 support by <a href="https://github.com/salmanmkc"><code>@​salmanmkc</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/719">actions/upload-artifact#719</a></li>
<li>fix: update <code>@​actions/artifact</code> for Node.js 24 punycode deprecation by <a href="https://github.com/salmanmkc"><code>@​salmanmkc</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/744">actions/upload-artifact#744</a></li>
<li>prepare release v6.0.0 for Node.js 24 support by <a href="https://github.com/salmanmkc"><code>@​salmanmkc</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/745">actions/upload-artifact#745</a></li>
</ul>
<p><strong>Full Changelog</strong>: <a href="https://github.com/actions/upload-artifact/compare/v5.0.0...v6.0.0">https://github.com/actions/upload-artifact/compare/v5.0.0...v6.0.0</a></p>
<h2>v5.0.0</h2>
<h2>What's Changed</h2>
<p><strong>BREAKING CHANGE:</strong> this update supports Node <code>v24.x</code>. This is not a breaking change per-se but we're treating it as such.</p>
<ul>
<li>Update README.md by <a href="https://github.com/GhadimiR"><code>@​GhadimiR</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/681">actions/upload-artifact#681</a></li>
<li>Update README.md by <a href="https://github.com/nebuk89"><code>@​nebuk89</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/712">actions/upload-artifact#712</a></li>
<li>Readme: spell out the first use of GHES by <a href="https://github.com/danwkennedy"><code>@​danwkennedy</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/727">actions/upload-artifact#727</a></li>
<li>Update GHES guidance to include reference to Node 20 version by <a href="https://github.com/patrikpolyak"><code>@​patrikpolyak</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/725">actions/upload-artifact#725</a></li>
<li>Bump <code>@actions/artifact</code> to <code>v4.0.0</code></li>
<li>Prepare <code>v5.0.0</code> by <a href="https://github.com/danwkennedy"><code>@​danwkennedy</code></a> in <a href="https://redirect.github.com/actions/upload-artifact/pull/734">actions/upload-artifact#734</a></li>
</ul>
<!-- raw HTML omitted -->
</blockquote>
<p>... (truncated)</p>
</details>
<details>
<summary>Commits</summary>
<ul>
<li><a href="https://github.com/actions/upload-artifact/commit/cf430e030ddbb5b0abf93d22962f4752f3646cd9"><code>cf430e0</code></a> Merge pull request <a href="https://redirect.github.com/actions/upload-artifact/issues/822">#822</a> from actions/tunc-d-prepare-upload-v7-0-2</li>
<li><a href="https://github.com/actions/upload-artifact/commit/c2acdedd35a8824a1552c7137f8c18288c3ea469"><code>c2acded</code></a> chore: prepare v7.0.2 release</li>
<li><a href="https://github.com/actions/upload-artifact/commit/4687c1bbaa0a58abb517d90b4bbade6754c80c1a"><code>4687c1b</code></a> Merge pull request <a href="https://redirect.github.com/actions/upload-artifact/issues/821">#821</a> from actions/tunc-d-upload-artifact-package-bump</li>
<li><a href="https://github.com/actions/upload-artifact/commit/8cbe1bebdb858105d8fdd88f81404d4de4595719"><code>8cbe1be</code></a> Bump <code>@​actions/artifact</code> to 6.3.1</li>
<li><a href="https://github.com/actions/upload-artifact/commit/043fb46d1a93c77aae656e7c1c64a875d1fc6a0a"><code>043fb46</code></a> Merge pull request <a href="https://redirect.github.com/actions/upload-artifact/issues/797">#797</a> from actions/yacaovsnc/update-dependency</li>
<li><a href="https://github.com/actions/upload-artifact/commit/634250c1388765ea7ed0f053e636f1f399000b94"><code>634250c</code></a> Include changes in typespec/ts-http-runtime 0.3.5</li>
<li><a href="https://github.com/actions/upload-artifact/commit/e454baaac2be505c9450e11b8f3215c6fc023ce8"><code>e454baa</code></a> Readme: bump all the example versions to v7 (<a href="https://redirect.github.com/actions/upload-artifact/issues/796">#796</a>)</li>
<li><a href="https://github.com/actions/upload-artifact/commit/74fad66b98a6d799dc004d3353ccd0e6f6b2530e"><code>74fad66</code></a> Update the readme with direct upload details (<a href="https://redirect.github.com/actions/upload-artifact/issues/795">#795</a>)</li>
<li><a href="https://github.com/actions/upload-artifact/commit/bbbca2ddaa5d8feaa63e36b76fdaad77386f024f"><code>bbbca2d</code></a> Support direct file uploads (<a href="https://redirect.github.com/actions/upload-artifact/issues/764">#764</a>)</li>
<li><a href="https://github.com/actions/upload-artifact/commit/589182c5a4cec8920b8c1bce3e2fab1c97a02296"><code>589182c</code></a> Upgrade the module to ESM and bump dependencies (<a href="https://redirect.github.com/actions/upload-artifact/issues/762">#762</a>)</li>
<li>Additional commits viewable in <a href="https://github.com/actions/upload-artifact/compare/v4...v7">compare view</a></li>
</ul>
</details>
<br />

</details>

#### Commits

- `972c2216` chore(deps): bump actions/upload-artifact from 4 to 7
  Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from 4 to 7.
  - [Release notes](https://github.com/actions/upload-artifact/releases)
  - [Commits](https://github.com/actions/upload-artifact/compare/v4...v7)
  ---
  updated-dependencies:
  - dependency-name: actions/upload-artifact
    dependency-version: '7'
    dependency-type: direct:production
    update-type: version-update:semver-major
  ...
  Signed-off-by: dependabot[bot] <support@github.com>
- `af7a34b1` Merge branch 'main' into dependabot/github_actions/actions/upload-art…
  …ifact-7
- `b26485ec` Merge branch 'main' into dependabot/github_actions/actions/upload-art…
  …ifact-7

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 1 | 1 |

#### Discussion

**@caos-obliquo** (2026-12-12):

> @dependabot rebase
>
**@caos-obliquo** (2026-12-12):

> @dependabot rebase
>


### Merged: [#191](https://github.com/caos-obliquo/tboi-recomp/pull/191) — docs(findings): exclude the shipped executable as the index hasher

**Author:** @caos-obliquo  **Merged:** 2026-12-15  **Files:** 5 changed, +318/-9.

<details>
<summary>Pull request body</summary>

Closes #185.

## What this establishes

The ARCH000 index `crc` column is not computed by any code in the shipped
`isaac-ng.exe` (sha256 `c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a`).
The writer is build-side.

`tools/probe_crc_tables.py` finds the exact 1024-byte standard zlib CRC-32
table and counts 4-byte absolute immediates in executable sections:

| table | file offset | VA | refs |
|---|---|---|---|
| A | `0x0073ef80` | `0x00b40980` | **0** |
| B | `0x0076e430` | `0x00b6fe30` | **24** |

All 24 references are inside twelve libpng chunk-CRC procedures (the `crc32()`
primitive plus PNG writers/readers). The `Not a PNG file` control is found at
`0x00bcbb9c`, and REA xrefs return the same 0 / 24 lists.

A second zlib-compatible CRC-32 exists at `0x0068a270`, but it generates its own
table at `0x00ca4920` and is called by save-game, netplay and entity code. The
`0x04C11DB7` polynomial in `.text` is inside the Ogg Vorbis decoder. Neither
touches the archive index.

## Documents

- `docs/binding-surface-findings.md` §28 — full reference list, function
  ranges, per-function REA evidence IDs, dynamic-CRC caveat.
- `docs/arch000-format.md` §7.2 — format-side write-up.
- `docs/HANDOFF.md` §53 — handoff paragraph and issue closure.
- `tools/README.md` — tool contract and limitations.

## Limits

The scanner matches absolute immediates, not decoded instructions, so it cannot
exclude every runtime-computed address. It does not name the pipeline's
algorithm, and it does not test whether the column protects anything. Mode
`0x00` remains the failing positive control; no checksum is called verified.

No game bytes are committed.

</details>

#### Closes

- [`x`] [#185](https://github.com/caos-obliquo/tboi-recomp/issues/185) Find the code that reads the zlib CRC-32 table, to name or exclude the index fold (closed)

#### Commits

- `f4962913` docs(findings): exclude the shipped executable as the index hasher [#…
  …185](https://github.com/caos-obliquo/tboi-recomp/issues/185)
  The ARCH000 index crc column was known to be content-derived but unmatched by eight candidate folds, including on mode 0x00. This adds the binary probe that closes the question negatively.
  tools/probe_crc_tables.py finds the exact 1024-byte standard zlib CRC-32 table, maps each hit to a VA and counts absolute immediates in executable sections. It finds two tables in .rdata: table A (0xb40980) has zero references; table B (0xb6fe30) has 24, all inside twelve libpng chunk-CRC procedures. A 'Not a PNG file' string control is found, and REA xrefs agree exactly.
  A second zlib-compatible CRC-32 exists at 0x68a270, but it builds its own table at 0xca4920 and is called only by save-game, netplay and entity code; the 0x04C11DB7 polynomial belongs to the Ogg Vorbis decoder. Neither touches the archive index, so the writer is build-side. Findings 28, arch000 7.2 and HANDOFF 53 record the evidence and the limitation that this excludes literal table reads, not every possible runtime-computed address.
- `a52ecd98` Merge branch 'main' into fix/185-crc-table-probe
- `9f10b53e` Merge branch 'main' into fix/185-crc-table-probe

#### Files changed

| file | + | - |
|---|---:|---:|
| `docs/HANDOFF.md` | 22 | 7 |
| `docs/arch000-format.md` | 25 | 2 |
| `docs/binding-surface-findings.md` | 80 | 0 |
| `tools/README.md` | 23 | 0 |
| `tools/probe_crc_tables.py` | 168 | 0 |

#### Documentation

- `docs/HANDOFF.md`
- `docs/arch000-format.md`
- `docs/binding-surface-findings.md`
- `tools/README.md`


## [0.1.21] - 2026-12-19

### Merged: [#204](https://github.com/caos-obliquo/tboi-recomp/pull/204) — docs(process): record the standing merge authority and auto-merge settings [#203]

**Author:** @caos-obliquo  **Merged:** 2026-12-15  **Files:** 1 changed, +23/-2.

<details>
<summary>Pull request body</summary>

Records the 2026-12-15 repository-setting change in `AGENTS.md` §6:

- the agent merges a pull request whose required contexts are all green, without waiting for the owner; a **failing** required check is still never bypassed;
- `--auto` is the way to open a PR (`allow_auto_merge` and `delete_branch_on_merge` are on);
- `strict: false` is deliberate, with its cost and what covers it (`CI` runs on `push: branches: [main]`);
- 11 required contexts, named, instead of the stale "10".

This PR merges itself through auto-merge, which is the end-to-end proof that the setting works.

Closes #203.

</details>

#### Closes

- [`x`] [#203](https://github.com/caos-obliquo/tboi-recomp/issues/203) Record the standing merge authority and the auto-merge settings in AGENTS.md (closed)

#### Commits

- `de89ace2` docs(process): record the standing merge authority and auto-merge set…
  …tings [#203](https://github.com/caos-obliquo/tboi-recomp/issues/203)
  Section 6 still said "owner merges" and "all 10 CI check contexts". Both were
  stale: the owner granted standing authority to merge green pull requests on
  2026-12-15, and there have been 11 required contexts since the arm64 and
  android-apk jobs were added.
  The rule now also records the two settings that were changed with it, and why
  `strict: false` is deliberate rather than a weakening. With up-to-date-before-
  merge on, every merge left every other PR BEHIND and unmergeable until its
  branch was updated, which re-ran the whole matrix; the wait was structural.
  CI running on `push: branches: [main]` is what covers the cost.

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 23 | 2 |

#### Documentation

- `AGENTS.md`


### Merged: [#207](https://github.com/caos-obliquo/tboi-recomp/pull/207) — docs(process): delete the branch and worktree when a merge lands [#206]

**Author:** @caos-obliquo  **Merged:** 2026-12-15  **Files:** 1 changed, +9/-0.

<details>
<summary>Pull request body</summary>

Closes #206.

## Why

Two settings were turned on (allow_auto_merge, delete_branch_on_merge) but the process document never said what the agent owes **after** a merge. The result was measurable: 58 remote heads, 53 local branches, 9 registered worktrees, and `git checkout main` failing with "'main' is already used by worktree" because a leftover worktree held it at `77c6f7f`.

## What this adds

One bullet in AGENTS.md §6: the remote head goes with the merge, and the local branch plus its worktree are removed in the same turn. An unmerged branch that is abandoned gets a note on the issue it was opened for before it is deleted, so a branch record never just disappears.

The cleanup that motivated it is done and reported on #206: remote heads 58 → 1, local branches 53 → 1, worktrees 9 → 1. Each deleted branch was matched either to a merged PR's head ref or to `main` content directly where the branch name differed from its PR (the `release/pr-NNN` bookkeeping branches keep their changelog text on main at later lines).

## Verification

- `git ls-remote --heads origin` → `main` only.
- `git branch -vv` → `main` only, level with `origin/main` at `dae173c`.
- `git worktree list` → the primary worktree only.
- Docs-only change; no CI context added or removed.

</details>

#### Closes

- [`x`] [#206](https://github.com/caos-obliquo/tboi-recomp/issues/206) Merged branches and their worktrees are removed immediately, not left to accumulate (closed)

#### Commits

- `e6773337` docs(process): delete the branch and worktree when a merge lands [#20…
  …6](https://github.com/caos-obliquo/tboi-recomp/issues/206)
  Measured before writing the rule: 58 remote heads, 53 local branches, 9 registered worktrees, with main checked out in a leftover worktree so 'git checkout main' refused to run. Two settings had already changed (delete_branch_on_merge, allow_auto_merge) but nothing in AGENTS.md said what the agent owes after a merge, so the pile would have regrown.
  The new bullet states the duty (remote head goes with the merge, local branch and worktree removed the same turn) and the exception (an unmerged abandoned branch gets a note on its issue before deletion).

#### Files changed

| file | + | - |
|---|---:|---:|
| `AGENTS.md` | 9 | 0 |

#### Documentation

- `AGENTS.md`


### Merged: [#209](https://github.com/caos-obliquo/tboi-recomp/pull/209) — fix(ci): retry android-apk on Gradle 429 and cache dependencies

**Author:** @caos-obliquo  **Merged:** 2026-12-15  **Files:** 4 changed, +116/-1.

<details>
<summary>Pull request body</summary>

Fixes #202.

- Wrap the `android-apk` Gradle invocation in `tools/gradle-retry.sh`: up to 4 attempts, exponential backoff, retries only when the log contains HTTP 429 / Too Many Requests; non-rate-limit failures exit immediately.
- Cache `~/.gradle/caches` and `~/.gradle/wrapper` via `actions/cache@v6`, keyed on the Gradle files.
- Self-test step in the job forces one 429 then success, plus a negative control that a non-429 failure is not retried.
- Record the failure mode and retry/no-op decision in `docs/HANDOFF.md` §31.
- No required context removed or added.

</details>

#### Closes

- [`x`] [#202](https://github.com/caos-obliquo/tboi-recomp/issues/202) android-apk fails on an external Maven/Gradle 429 rate limit, blocking every merge (closed)

#### Commits

- `8258b3f5` fix(ci): retry android-apk on Gradle 429 and cache dependencies [#202…
  …](https://github.com/caos-obliquo/tboi-recomp/issues/202)
  Maven Central and the Gradle plugin portal intermittently answer hosted runners with HTTP 429 while resolving error_prone_annotations:2.3.1, which reds a required context and blocks every merge. Wrap the Gradle invocation in tools/gradle-retry.sh with bounded exponential backoff that only retries on 429/Too Many Requests, cache ~/.gradle/caches, and self-test the retry path in the job. Required contexts are unchanged.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 37 | 1 |
| `docs/HANDOFF.md` | 14 | 0 |
| `tools/README.md` | 1 | 0 |
| `tools/gradle-retry.sh` | 64 | 0 |

#### Documentation

- `docs/HANDOFF.md`
- `tools/README.md`


### Merged: [#210](https://github.com/caos-obliquo/tboi-recomp/pull/210) — feat(engine): compose floor and player art in the walk scene [#194]

**Author:** @caos-obliquo  **Merged:** 2026-12-16  **Files:** 14 changed, +1057/-58.

<details>
<summary>Pull request body</summary>

Phase A of #194: the walk route now composes real art.

- Floor: 204x100 texel band at (12,56) of 01_basement, tiled at scale 1.0, 5x6 tiles in a 15x9 room, viewport-culled, last column/row clipped to the room.
- Player: body then head from the shipped ANM2 at scale 1.0, pivot at the feet.
- Renderer: negative scale is now a mirror in both backends (zero/non-finite still rejected), so WalkLeft/HeadLeft (XScale=-100) draw instead of vanishing.
- New SDL-free engine::room_scene module + 11 tests (4 mirror, 7 composition), registered in tests/CMakeLists.txt.
- Evidence lines from the dummy run: `floor src 204x100 tx 5 ty 6 scale 1.00`, `player scale 1.00 anim WalkDown/HeadDown frames 20/4 fps 30 sim 60`, `textures 3 live`; 76 draws/frame = 30 floor + 40 wall + 4 doors + 2 player.
- Verification: 289 cases 0 failed (RelWithDebInfo, Debug -Werror, ASan/UBSan), 281 with ISAEC_WITH_AUDIO=OFF, real-install case green, peak VmHWM 661,624 KB < 700,000 KB gate.
- Docs updated in the same commit: README, PROGRESS, HANDOFF §58, playable-slice-plan. No game bytes, no .github change.

Phase B (tears, enemy, pickup, health, restart, SFX) remains open on #194.

</details>

#### Closes

- [`x`] [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) M1: compose the first playable room (player, tears, enemy, pickup, health) (closed)

#### Commits

- `41105444` feat(engine): compose floor and player art in the walk scene [#194](h…
  …ttps://github.com/caos-obliquo/tboi-recomp/issues/194)
  Floor is the 204x100 texel band at (12,56) of 01_basement, tiled at scale 1.0 (5x6 tiles in a 15x9 room) and culled to the view. Player body+head are composed from the shipped ANM2 at scale 1.0, pivoted at the feet. Negative scale now mirrors in both renderers instead of dropping the draw, which is what WalkLeft/HeadLeft (XScale=-100) need.
  Docs updated in this commit: README progress + counts, PROGRESS rows, HANDOFF §58, playable-slice-plan status. Suite 289 cases, audio-off 281, ASan/UBSan 289, real-install case green, walk peak VmHWM 661,624 KB under the 700,000 KB gate.

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `PROGRESS.md` | 10 | 8 |
| `README.md` | 7 | 6 |
| `docs/HANDOFF.md` | 99 | 10 |
| `docs/playable-slice-plan.md` | 10 | 4 |
| `include/isaec/engine/room_scene.hpp` | 115 | 0 |
| `src/engine/framebuffer.cpp` | 12 | 5 |
| `src/engine/room_scene.cpp` | 146 | 0 |
| `src/platform/sdl_main.cpp` | 163 | 12 |
| `src/platform/sdl_renderer.cpp` | 29 | 13 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_framebuffer.cpp` | 65 | 0 |
| `tests/test_room_scene.cpp` | 321 | 0 |
| `tests/test_sdl_renderer.cpp` | 78 | 0 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#211](https://github.com/caos-obliquo/tboi-recomp/pull/211) — docs(progress): phase A of #194 merged on main 3276278

**Author:** @caos-obliquo  **Merged:** 2026-12-16  **Files:** 3 changed, +6/-7.

<details>
<summary>Pull request body</summary>

Follow-up to PR #210. Phase A is merged, so the docs must stop describing it as branch-only. Replaces the three remaining `feature/194-playable-room` references with `merged on main 3276278` in README, PROGRESS and docs/playable-slice-plan.md. No code, no CI, no game bytes.

</details>

#### Closes

- [` `] [#210](https://github.com/caos-obliquo/tboi-recomp/pull/210) feat(engine): compose floor and player art in the walk scene [#194] (merged)

#### Commits

- `425d0021` docs(progress): phase A of #194 merged on main 3276278 [#194](https:/…
  …/github.com/caos-obliquo/tboi-recomp/issues/194)

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 4 | 5 |
| `README.md` | 1 | 1 |
| `docs/playable-slice-plan.md` | 1 | 1 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/playable-slice-plan.md`


### Merged: [#212](https://github.com/caos-obliquo/tboi-recomp/pull/212) — feat(engine): tears, enemy, pickup, health and restart in the walk scene [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194)

**Author:** @caos-obliquo  **Merged:** 2026-12-16  **Files:** 10 changed, +1343/-77.

<details>
<summary>Pull request body</summary>

## Summary
Phase B of #194: a deterministic, SDL-free `engine::RoomGame` layer on top of the phase-A real room composition, plus the walk-scene runner drawing and audio integration.

- `include/isaec/engine/room_game.hpp`, `src/engine/room_game.cpp` added to `isaec_core`: integer 1/60 s ticks, no clock, sleep, or RNG. Player 32 px at 240 px/s, 6 half-hearts, 30-tick invulnerability; tears 15-tick cooldown at 300 px/s, radius 6, 90-tick life; one 32 px enemy at 3 HP chasing at 120 px/s; one pickup within 20 px; `GamePhase{playing,dead}` and in-process `reset()`.
- D6 placement is engine-chosen: player at the interior centre derived from parsed dimensions, enemy 2 cells right, pickup 2 cells below.
- `isaec_window walk` draws the game state as documented white-box quads and plays the parsed `tear block.wav` at its own 44100 Hz on enemy hit and pickup; audio init failure is a logged silent no-op.
- `tests/test_room_game.cpp`: 14 cases covering spawn, constants, chase, cooldown, tear wall removal, hit damage, enemy death, contact invulnerability, pickup, death/restart, deterministic replay, and 120 ticks == two 60-tick runs.
- Docs updated in the same commit: README Progress, PROGRESS, HANDOFF §59, playable-slice plan.

## Verification
- RelWithDebInfo: `ctest` passed, **303 cases, 0 failed**.
- `ISAEC_WITH_AUDIO=OFF`: `ctest` passed, **295 cases, 0 failed**.
- ASan+UBSan Debug: `ctest` passed, **303 cases, 0 failed**, no sanitizer report.
- Real install (`ISAEC_TBOI_INSTALL`): all assertions passed; room 0 15x9/4 doors, backdrop 468x468, player 39 animations, WAV 44100 Hz mono 7196 frames.
- `SDL_VIDEODRIVER=dummy SDL_AUDIODRIVER=dummy ./build-rel/isaec_window walk "$INST" 0 300 1280 720`: exit 0, 25200 draws, `textures 3 live`, peak RSS 661,844 KB < 700,000 KB; result `ticks 300 phase dead health 0/6`.
- Dedicated Xvfb + XTest run exercised WalkRight/Left/Up/Down through the real input path (input evidence only, not RSS).

## Acceptance mapping
1. M1 command runs a real room, keyboard and pad: `walk` reads arrows/WASD, Space/Z, R and pad buttons through the existing SDL input path.
2. Enemy killable, pickup collected, contact damages, death restarts: covered by the 14 unit cases and the runner loop.
3. Unit tests cover tear spawn/removal/damage/pickup/death/restart/fixed step: `tests/test_room_game.cpp`.
4. README/HANDOFF state exact drawn vs white box: README Room gameplay and Playable slice rows; HANDOFF §59.
5. No game bytes committed: only source, tests, and docs in this PR.

Closes #194.

</details>

#### Closes

- [`x`] [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) M1: compose the first playable room (player, tears, enemy, pickup, health) (closed)

#### Commits

- `e24379db` feat(engine): tears, enemy, pickup, health and restart in the walk sc…
  …ene [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194)

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `PROGRESS.md` | 25 | 14 |
| `README.md` | 36 | 19 |
| `docs/HANDOFF.md` | 161 | 21 |
| `docs/playable-slice-plan.md` | 24 | 5 |
| `include/isaec/engine/room_game.hpp` | 178 | 0 |
| `src/engine/room_game.cpp` | 215 | 0 |
| `src/platform/sdl_main.cpp` | 161 | 18 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_room_game.cpp` | 541 | 0 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#213](https://github.com/caos-obliquo/tboi-recomp/pull/213) — docs(handoff): record the #194 phase B merge on main

**Author:** @caos-obliquo  **Merged:** 2026-12-16  **Files:** 3 changed, +5/-5.

<details>
<summary>Pull request body</summary>

Docs-only follow-up to #212: records `1234909` as the phase-B merge and removes the in-flight wording from README, PROGRESS and docs/playable-slice-plan.md. No code or behavior change.

</details>

#### Closes

- [` `] [#212](https://github.com/caos-obliquo/tboi-recomp/pull/212) feat(engine): tears, enemy, pickup, health and restart in the walk scene [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194) (merged)

#### Commits

- `eee5ec1a` docs(handoff): record the #194 phase B merge on main
  Phase B merged as 1234909; README, PROGRESS and the playable-slice plan no longer describe it as an in-flight change. [#194](https://github.com/caos-obliquo/tboi-recomp/issues/194)

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 2 | 2 |
| `README.md` | 1 | 1 |
| `docs/playable-slice-plan.md` | 2 | 2 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/playable-slice-plan.md`


### Merged: [#215](https://github.com/caos-obliquo/tboi-recomp/pull/215) — feat(smoke): deterministic M1 smoke harness [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)

**Author:** @caos-obliquo  **Merged:** 2026-12-17  **Files:** 10 changed, +1534/-196.

<details>
<summary>Pull request body</summary>

Closes #195. Adds the deterministic 60 Hz scripted smoke run for the M1 room: seven named checks, smoke.jsonl + smoke.bmp evidence, nonzero exit naming the failed check on injected failure, plus docs corrections. Verified with 10 install-free smoke_run tests (normal + ASan/UBSan, 100% SmokeRun API coverage), 313/305 suite cases, and smoke route normal/inject exit 0/1. Progress reply to epic #192 after merge.

</details>

#### Closes

- [` `] [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) Epic: first playable slice - one real room on Linux, then Android parity (open)
- [`x`] [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) M1: deterministic smoke harness and evidence capture (closed)

#### Commits

- `3335ae5e` feat(engine): add a deterministic smoke script over the room state ma…
  …chine [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)
  The script lives in the SDL-free core, next to the rules it checks, so the
  #195 acceptance facts are checkable with no window, no sound card, no install
  and no game bytes. `isaec_window smoke` will draw what it reports and write the
  evidence; the unit tests drive it directly.
  It has no clock and no RNG. A phase ends on the tick whose observed state
  satisfies it and the input for a phase is scripted, so replaying the script
  from `RoomGame::reset()` produces the same check names, the same detail strings
  and the same tick count every time. `kSmokeSeed` is fixed by construction at 0
  and unused because there is nothing to seed; `kSmokeTickCap` (1200) turns "a
  rule never fired" into a named failure instead of a loop that never ends.
  Phases and the check each one emits, in order: move -> player_moved, damage ->
  player_damaged, kill_enemy -> enemy_died, wall_tear -> tear_fired_and_removed,
  pickup -> pickup_collected, die -> player_died, restart -> restart_clean. The
  tear phase holds the trigger until a tear actually leaves, because kill_enemy
  ends with a fire cooldown pending and a single fire tick would be a no-op
  (measured: the first version fired nothing and the check failed).
- `6ef9b937` fix(engine): refuse a smoke run over a warmed game [#195](https://git…
  …hub.com/caos-obliquo/tboi-recomp/issues/195)
  The script assumed it owned the whole attempt but never checked it. The
  wave-1 verifier measured the consequence: advancing a fresh RoomGame 50 idle
  ticks before constructing SmokeRun leaves one contact of damage behind, so the
  `damage` phase was satisfied by damage the script never caused, no phase had to
  wait for the enemy, and `ok == true` came back in 320 ticks on a slice the run
  had not driven from the start. A shorter warmup went further and returned a
  passing `player_damaged` derived entirely from inherited state.
  The script now enforces its precondition instead of documenting it. The
  mechanism chosen is refusal: a constructor over a game whose `ticks != 0`
  records one failed check named `game_is_fresh`, finishes before the first tick,
  and leaves `result().failed` naming the precondition rather than blaming a phase
  that never ran. "The first phase check fails" was rejected because it would add
  an eighth check to the fast path and because a phase-shaped failure would still
  let a warm run report `player_damaged`.
  The fast path is unchanged: 7/7 in 365 ticks, and the seven detail strings are
  byte-identical to the pre-fix run.
  Two assertions in `tear_fired_and_removed` now match the detail text they print.
  The detail said `want +1` while the code asserted `> before`; it now requires
  exactly `before + 1`, which the 15-tick cooldown makes safe. `tears_before_fire_`
  was written and only printed; it is now asserted to be 0, so the `(want 0)` in
  the detail is true of both ends of the arrow instead of one.
- `0f770ef2` test(engine): cover the deterministic smoke script and its failure pa…
  …th [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)
  The smoke script is the control that says the playable slice works, and it had
  no test of its own. This adds five install-free cases in a new
  `tests/test_smoke_run.cpp`, registered unconditionally next to
  `test_room_game.cpp`: no SDL, no sound card, no file I/O, no game bytes.
  - `smoke_run_passes_every_rule`: the full pass, seven checks in phase order,
    every one passed, and the final RoomGame asserted to be the clean restart
    state (playing, full health, live enemy, untaken pickup, no tears, ticks 0,
    all four counters 0).
  - `smoke_run_is_replay_deterministic`: two runs from two fresh rooms agree on
    tick count, check names, pass flags, detail strings and every state field,
    floats compared with `==` exactly as `test_room_game.cpp` does.
  - `smoke_run_names_player_moved_for_a_pre_broken_slice`: the deliberately
    broken slice names `player_moved` and stops on the first phase.
  - `smoke_run_terminates_on_a_degenerate_room`: a zero-cell room cannot move the
    player, and the run still ends within `kSmokeTickCap` -- the no-infinite-loop
    proof.
  - `smoke_run_refuses_a_warmed_game`: fifty idle ticks (positive control: the
    warmup inherited damage) and the run reports `game_is_fresh`, with no passing
    `player_damaged` anywhere in the result. This is the regression the commit
    before this one exists to prevent.
  The cases assert observable state and check behaviour, never the script's
  internal constants, except the published `kSmokeSeed == 0` and
  `kSmokeTickCap == 1200`, which are `static_assert`s.
  Measured: 308 cases audio-on (303 + 5), 300 audio-off (295 + 5), 308 under
  ASan+UBSan, 0 failed in all three; no sanitizer report. Function-level control:
  making the `move` phase accept any position fails the pre-broken and degenerate
  cases, and removing the fresh-game refusal fails the warm-game case.
- `1c21e54b` feat(platform): add the headless smoke route and evidence capture [#1…
  …95](https://github.com/caos-obliquo/tboi-recomp/issues/195)
  `isaec_window smoke <install-root> <evidence-dir> [width] [height]
  [inject-failure]` runs the existing walk scene under the deterministic
  script from engine/smoke_run.hpp and leaves a machine-readable record.
  Video driver is forced to `dummy` with SDL_setenv before SdlRenderer is
  constructed. SDL reads the driver at video init, so a default would only
  help a caller who already remembered the variable, and the run has to
  behave identically on a headless CI box and on a desktop with a display.
  `walk` keeps whatever driver the caller chose.
  The smoke loop has no clock at all: no steady_clock, no sleep_for, no
  kFrameTime, no frame budget. It advances one scripted tick, draws it and
  repeats until the script finishes or its own kSmokeTickCap stops it, so
  wall-clock and GPU speed change how long the run takes and never what it
  decides. The interactive loop keeps its pacing unchanged; only the input
  source, the pacing and the summary differ between the two routes. The
  per-frame draw and the facing/animation step are now one lambda each used
  by both, so the draw order and constants cannot drift apart.
  One JSONL line per event: a header naming seed 0 (unused, the state
  machine has no RNG), 60 Hz and the parsed room dimensions; one line per
  check in phase order; one result line with the first failed name and the
  script's tick count. Detail strings are escaped by a local json_escape so
  `->`, parentheses and digits stay valid JSON without a JSON library. The
  screenshot is the frame after the final tick, read back with
  SdlRenderer::read_pixels between the last draw and present() and written
  by SDL_CreateRGBSurfaceFrom + SDL_SaveBMP as a BMP (no image library).
  What the evidence proves: the scripted rules held in one run of this
  build, the scene still draws, and the log parses. What it does not prove:
  pixel or behavioural parity with the shipping game, that a person can
  play it, or that gamepad hardware was exercised. The smoke route opens no
  audio device and prints none of the interactive report, so nothing in its
  output claims audio either; the tear clip is still read so a missing
  sfx.a fails the smoke run the way it fails `walk`.
  Exit code 0 only when every check passed AND both evidence files were
  written; any failure of the script, the pixel readback or either write is
  1, with `smoke: FAIL <name>` on stderr for an injected one. The optional
  sixth argument forces a named check to fail so the non-zero path is
  provable on demand rather than asserted.
  Measured on the reference install: 7/7 PASS, 410 ticks, exit 0,
  smoke.jsonl 1172 bytes (9 lines parsed), smoke.bmp 3686538 bytes
  (1280x720, `file`: PC bitmap ... 32 bpp); with `enemy_died` injected,
  exit 1 and a JSONL result line `"passed":false,"failed":"enemy_died"`.
- `67fb0645` Merge branch 'wip/195-w2' into feature/195-deterministic-smoke
- `2fc3071a` docs(progress): record deterministic smoke harness [#195]
- `0648aeec` docs(progress): mark deterministic smoke harness landed [#195](https:…
  …//github.com/caos-obliquo/tboi-recomp/issues/195)
- `53a55cd2` test(engine): add smoke_run adversarial tests and correct #195 status…
  … docs [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)
- `c93b7dcc` docs(progress): correct test counts for the #195 smoke tests [#195](h…
  …ttps://github.com/caos-obliquo/tboi-recomp/issues/195)
- `81262829` docs(handoff): correct stale #193-era case counts to 313/305 [#195](h…
  …ttps://github.com/caos-obliquo/tboi-recomp/issues/195)

#### Files changed

| file | + | - |
|---|---:|---:|
| `CMakeLists.txt` | 1 | 0 |
| `PROGRESS.md` | 6 | 5 |
| `README.md` | 34 | 10 |
| `docs/HANDOFF.md` | 23 | 9 |
| `docs/playable-slice-plan.md` | 8 | 6 |
| `include/isaec/engine/smoke_run.hpp` | 169 | 0 |
| `src/engine/smoke_run.cpp` | 308 | 0 |
| `src/platform/sdl_main.cpp` | 492 | 166 |
| `tests/CMakeLists.txt` | 1 | 0 |
| `tests/test_smoke_run.cpp` | 492 | 0 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#216](https://github.com/caos-obliquo/tboi-recomp/pull/216) — docs(status): mark #195 smoke harness merged [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)

**Author:** @caos-obliquo  **Merged:** 2026-12-17  **Files:** 4 changed, +14/-17.

<details>
<summary>Pull request body</summary>

Follow-up to PR #215. Updates README, PROGRESS, docs/HANDOFF and docs/playable-slice-plan from 'PR pending' to merged on main a087d43. Closes no issue (already closed by #215). Refs #195.

</details>

#### Closes

- [`x`] [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) M1: deterministic smoke harness and evidence capture (closed)
- [` `] [#215](https://github.com/caos-obliquo/tboi-recomp/pull/215) feat(smoke): deterministic M1 smoke harness [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) (merged)

#### Commits

- `ec184576` docs(status): mark #195 smoke harness merged on main a087d43
  PR #215 squash-merged to main as a087d43. Updates README, PROGRESS, HANDOFF and playable-slice plan from PR-pending wording to merged status. [#195](https://github.com/caos-obliquo/tboi-recomp/issues/195)

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 3 | 4 |
| `README.md` | 3 | 3 |
| `docs/HANDOFF.md` | 4 | 6 |
| `docs/playable-slice-plan.md` | 4 | 4 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#218](https://github.com/caos-obliquo/tboi-recomp/pull/218) — feat(android): run M1 walk room from user-supplied install root [#217](https://github.com/caos-obliquo/tboi-recomp/issues/217)

**Author:** @caos-obliquo  **Merged:** 2026-12-17  **Files:** 5 changed, +223/-26.

<details>
<summary>Pull request body</summary>

Advances #217 (kept open until owner device evidence). Replaces the hardcoded Android slice dispatch with install-root resolution: checks SDL_AndroidGetExternalStoragePath()/isaec-install then SDL_AndroidGetInternalStoragePath()/isaec-install, requires resources/packed to be a directory, dispatches smoke when <root>/SMOKE exists, otherwise walk <root> 0 0 1280 720, and falls back to slice 1280 720 only when no install is present. Present-but-invalid installs dispatch walk so run_walk exits 1 with the typed asset error instead of silently falling back. Logs exact SDL_Log route strings. No game bytes are embedded in the APK. Docs updated in README/HANDOFF/playable-slice-plan/PROGRESS with adb push/run-as steps and owner device-evidence instructions. Verified: g++/clang++ syntax checks, pre_check_batch pass, independent reviewer APPROVED + test_engineer PASS on the routing logic. Follow-up: first on-device adb logcat + screenshot remains the owner step (#217/#66).

</details>

#### Closes

- [` `] [#66](https://github.com/caos-obliquo/tboi-recomp/issues/66) Epic: Linux x86_64 and Android arm64 as first-class targets (packaging, on-device verification, frame pacing, docs) (open)
- [`x`] [#217](https://github.com/caos-obliquo/tboi-recomp/issues/217) M3 Android: run the M1 walk room on device from a user-supplied install root (closed)

#### Commits

- `5eae55d9` wip(android): resolve install root in Android entry [#217](https://gi…
  …thub.com/caos-obliquo/tboi-recomp/issues/217)
- `389be6dd` fix(android): compile-clean walk argv and document install roots [#21…
  …7](https://github.com/caos-obliquo/tboi-recomp/issues/217)
  Make Android route argv strings mutable for SDL/exec boundaries, and document #217 install-root resolution (external then internal isaec-install), SMOKE-first routing, walk dispatch, absent-only slice fallback, corrupt-present behavior, adb push/run-as steps, and pending owner device evidence.

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 1 | 1 |
| `README.md` | 31 | 7 |
| `docs/HANDOFF.md` | 40 | 8 |
| `docs/playable-slice-plan.md` | 10 | 3 |
| `src/platform/android_main.cpp` | 141 | 7 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#220](https://github.com/caos-obliquo/tboi-recomp/pull/220) — docs(android): correct install-root routing docs [#217]

**Author:** @caos-obliquo  **Merged:** 2026-12-18  **Files:** 3 changed, +16/-12.

<details>
<summary>Pull request body</summary>

Follow-up docs accuracy fixes for #217 (review findings on the merged PR #218 docs).

- `docs/HANDOFF.md`: selection takes the first **non-absent** candidate (external then internal), so a corrupt-present external install root shadows a valid internal one and dispatches `walk`. Matches `select_install()` in `src/platform/android_main.cpp`.
- `docs/HANDOFF.md`: smoke evidence dir is `<storage_base>/isaec-evidence` paired with whichever candidate base was selected, including `<internal-files>/isaec-evidence` for an internal install root.
- `PROGRESS.md`, `docs/playable-slice-plan.md`: stale "PR pending" replaced with merged on `main` 7e702e0 via PR #218.

Refs #217. Device run evidence for #217 remains pending (issue stays open).

</details>

#### Closes

- [`x`] [#217](https://github.com/caos-obliquo/tboi-recomp/issues/217) M3 Android: run the M1 walk room on device from a user-supplied install root (closed)
- [` `] [#218](https://github.com/caos-obliquo/tboi-recomp/pull/218) feat(android): run M1 walk room from user-supplied install root [#217](https://github.com/caos-obliquo/tboi-recomp/issues/217) (merged)

#### Commits

- `cc167527` docs(android): correct install-root routing docs [#217](https://githu…
  …b.com/caos-obliquo/tboi-recomp/issues/217)
  - HANDOFF: selection takes the first non-absent candidate (external then
    internal), so a corrupt-present external root shadows a valid internal one
    and dispatches walk (matches select_install() in android_main.cpp).
  - HANDOFF: smoke evidence dir is <storage_base>/isaec-evidence paired with
    the selected candidate base, including the internal files dir.
  - PROGRESS/playable-slice-plan: replace stale 'PR pending' with merged on
    main 7e702e0 via PR #218.

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 1 | 1 |
| `docs/HANDOFF.md` | 13 | 9 |
| `docs/playable-slice-plan.md` | 2 | 2 |

#### Documentation

- `PROGRESS.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#221](https://github.com/caos-obliquo/tboi-recomp/pull/221) — fix(android): 16 KB page alignment for libmain/libSDL2 [#219]

**Author:** @caos-obliquo  **Merged:** 2026-12-19  **Files:** 6 changed, +154/-14.

<details>
<summary>Pull request body</summary>

Refs #219 (keep open until owner device retest).

## Changes
- .github/workflows/ci.yml: mandatory readelf LOAD Align >= 0x4000 checks for libmain.so and libSDL2.so in both android-arm64 and android-apk jobs.
- CMakeLists.txt: add -Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384 under if(ANDROID) before FetchContent_MakeAvailable(SDL2), so fetched SDL2 and later main targets inherit 16 KB alignment.

## Evidence
- Pre-fix APK measurement on #219: all LOAD segments of lib/arm64-v8a/libmain.so and libSDL2.so show Align 0x1000 (negative control; Motorola Android 17 PageSizeMismatchDialog).
- CI on this PR must turn android-arm64 and android-apk green, with readelf reporting LOAD Align 0x4000 for both libs.
- AGP stays 8.5.2.

## Not done here
- Owner device retest (task 3.4) and docs update (task 3.3) follow.

</details>

#### Closes

- [`x`] [#219](https://github.com/caos-obliquo/tboi-recomp/issues/219) Android 17: 16 KB page alignment for libmain.so and libSDL2.so (closed)

#### Commits

- `99d8adde` fix(ci): assert 16 KB ELF LOAD alignment for android libs [#219](http…
  …s://github.com/caos-obliquo/tboi-recomp/issues/219)
  Add mandatory readelf LOAD-segment alignment check (>= 0x4000) for
  libmain.so and libSDL2.so in both android-arm64 (after Build) and
  android-apk (extracted from APK) CI jobs, preserving the existing APK
  presence checks. Pre-fix artifacts show LOAD Align 0x1000 on Motorola
  Android 17 (16 KB pages), matching the PageSizeMismatchDialog reported
  in #219.
  Owner-applied change: coder agents are hard-blocked from writing under
  the central protected prefix .github/workflows; committed with explicit
  user authorization outside the coder-settlement gate.
- `96d2cbe8` fix(android): align 16 KB ELF pages for libSDL2/libmain [#219](https:…
  …//github.com/caos-obliquo/tboi-recomp/issues/219)
  Set -Wl,-z,max-page-size=16384 and -Wl,-z,common-page-size=16384 under if(ANDROID) before FetchContent_MakeAvailable(SDL2) so fetched SDL2 and later main targets inherit 0x4000 LOAD alignment. Pairs with the mandatory CI readelf assertion added in 99d8add.
- `b1dff9f4` docs(android): record 16 KB page alignment requirement and CI check […
  …#219](https://github.com/caos-obliquo/tboi-recomp/issues/219)
  Documents the Android 15+/17 16 KB page-size requirement for libSDL2.so/libmain.so: Mandatory CI readelf LOAD Align >= 0x4000 check in android-arm64 and android-apk, CMake linker flags (-Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384) under if(ANDROID) before SDL2 FetchContent, AGP 8.5.2 retained, and the observed pre-fix PageSizeMismatchDialog / Align 0x1000 device evidence. Post-fix device retest remains pending (#219/#217 open).
- `2e03797d` merge: reconcile origin/main routing docs with 16 KB alignment docs […
  …#219](https://github.com/caos-obliquo/tboi-recomp/issues/219)

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/workflows/ci.yml` | 59 | 0 |
| `CMakeLists.txt` | 4 | 0 |
| `PROGRESS.md` | 1 | 1 |
| `README.md` | 31 | 3 |
| `docs/HANDOFF.md` | 38 | 8 |
| `docs/playable-slice-plan.md` | 21 | 2 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#222](https://github.com/caos-obliquo/tboi-recomp/pull/222) — docs(android): record Motorola Android 17 device retest evidence [#219]

**Author:** @caos-obliquo  **Merged:** 2026-12-19  **Files:** 4 changed, +63/-33.

<details>
<summary>Pull request body</summary>

Records the observed on-device result for #219/#217 on Motorola Signature, Android 17 (SDK 37, arm64-v8a, serial 0091035729):

- Installed green main APK from run 50452349069 (main 6bf9f79, 4,368,475 bytes, sha256 91d42eaf...0604).
- Launch logcat: `isaec: install root /data/data/org.caos.isaec/files/isaec-install found; running walk`
- No PageSizeMismatchDialog / 16 KB alignment error in logcat or window state; screenshot shows M1 room rendered.
- CI readelf proof on PR head: both build/android libs and APK-extracted libs report LOAD segments aligned >= 0x4000.
- Keeps remaining gaps factual: touch controls (#65) absent, GameSir X5 Lite untested, rotation unverified, M2 shell future.

Refs #219, #217. Docs-only change.

</details>

#### Closes

- [` `] [#65](https://github.com/caos-obliquo/tboi-recomp/issues/65) Input: XInput-shaped controller state (adapt The Browsing of Isaac's gamepad/shims, with attribution) + Android touch later (open)
- [`x`] [#217](https://github.com/caos-obliquo/tboi-recomp/issues/217) M3 Android: run the M1 walk room on device from a user-supplied install root (closed)
- [`x`] [#219](https://github.com/caos-obliquo/tboi-recomp/issues/219) Android 17: 16 KB page alignment for libmain.so and libSDL2.so (closed)

#### Commits

- `4ce1945b` docs(android): record Motorola Android 17 device retest evidence [#21…
  …9](https://github.com/caos-obliquo/tboi-recomp/issues/219)
  Records observed on-device result on Motorola Signature Android 17 (SDK 37, arm64-v8a): green main APK from run 50452349069 launches M1 walk room from internal install root with no PageSizeMismatchDialog; keeps touch/GameSir/rotation/M2 gaps factual. Refs [#219] and [#217].

#### Files changed

| file | + | - |
|---|---:|---:|
| `PROGRESS.md` | 1 | 1 |
| `README.md` | 17 | 9 |
| `docs/HANDOFF.md` | 32 | 17 |
| `docs/playable-slice-plan.md` | 13 | 6 |

#### Documentation

- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`


### Merged: [#224](https://github.com/caos-obliquo/tboi-recomp/pull/224) — docs: park clean-room slice and document static-recompilation pivot plan [#223]

**Author:** @caos-obliquo  **Merged:** 2026-12-19  **Files:** 12 changed, +567/-231.

<details>
<summary>Pull request body</summary>

Refs #223

Pivots public docs to match the owner's decision: the clean-room playable-slice engine is parked as fallback/reference, and the active private/local direction is BO2-mac-style static recompilation of the owner's owned game binary to native Android arm64.

Changes:
- adds public-safe docs/static-recomp-plan.md (boundary, owned-binary facts, architecture, Phase 0–3, /usr/bin/zsh kill gate, fresh-chat kickoff)
- banners README.md, AGENTS.md, CONTRIBUTING.md, MAP.md, PROGRESS.md, HANDOFF.md, docs/HANDOFF.md, docs/roadmap.md, docs/playable-slice-plan.md, docs/reimplementation-references.md, and .github/PULL_REQUEST_TEMPLATE.md
- preserves existing technical findings and the public clean-room GPL-3.0-only boundary; no Nicalis-derived code/assets/data are added

No static-recompiler output or generated binaries are included; that work remains private/local and gitignored.

</details>

#### Closes

- [`x`] [#223](https://github.com/caos-obliquo/tboi-recomp/issues/223) docs: park clean-room slice and document private static-recompilation pivot plan (closed)

#### Commits

- `a0c95833` docs: park clean-room slice and document static-recompilation pivot p…
  …lan [#223](https://github.com/caos-obliquo/tboi-recomp/issues/223)
  Mark the clean-room playable-slice roadmap as parked/reference and document the owner's private/local BO2-mac-style static-recompilation direction (owned isaac-ng.exe x86-32 -> Android arm64), with /usr/bin/zsh Phase 1 go/no-go gate and clean-room boundary.

#### Files changed

| file | + | - |
|---|---:|---:|
| `.github/PULL_REQUEST_TEMPLATE.md` | 6 | 0 |
| `AGENTS.md` | 22 | 4 |
| `CONTRIBUTING.md` | 18 | 7 |
| `HANDOFF.md` | 36 | 77 |
| `MAP.md` | 32 | 15 |
| `PROGRESS.md` | 27 | 10 |
| `README.md` | 97 | 49 |
| `docs/HANDOFF.md` | 37 | 18 |
| `docs/playable-slice-plan.md` | 38 | 27 |
| `docs/reimplementation-references.md` | 18 | 5 |
| `docs/roadmap.md` | 39 | 19 |
| `docs/static-recomp-plan.md` | 197 | 0 |

#### Documentation

- `.github/PULL_REQUEST_TEMPLATE.md`
- `AGENTS.md`
- `CONTRIBUTING.md`
- `HANDOFF.md`
- `MAP.md`
- `PROGRESS.md`
- `README.md`
- `docs/HANDOFF.md`
- `docs/playable-slice-plan.md`
- `docs/reimplementation-references.md`
- `docs/roadmap.md`
- `docs/static-recomp-plan.md`


### Merged: [#226](https://github.com/caos-obliquo/tboi-recomp/pull/226) — fix(tools): re-baseline PE probes against current isaac-ng build [#225]

**Author:** @caos-obliquo  **Merged:** 2026-12-19  **Files:** 2 changed, +51/-25.

<details>
<summary>Pull request body</summary>

Refs #225.

Re-baseline the PE probe tools for the current owned isaac-ng.exe build (Phase 1 / F1.1 inventory tooling):

- `tools/probe_iat.py`: the positive control was hardcoded to a lua_pushstring IAT slot (0xb18414) from an earlier build, so the script exited before printing its import census. It now derives the control from the parsed import table at runtime (prefers lua_pushcclosure in Lua5.3.3r.dll, else lowest-VA imported function with >=1 call site) and fails with a clear message if no import has a call site. Stale address comments removed.
- `tools/pe_vaddr.py`: the docstring quoted the older overlapping .rdata/.data layout as current. It is reworded as an earlier-build measurement, while keeping the fail-closed ambiguous-VA rule and expression-only address arithmetic.

Verified against the local owner install: `python3 tools/pe_vaddr.py --self-test <exe>` -> SELF_TEST PASSED (0 overlaps); `python3 tools/probe_iat.py <exe>` -> 653 imported functions from 28 DLLs, control OK: lua_pushcclosure slot=0x00b3b460 has 1064 call site(s).

No game bytes, lifted code, or private artifacts are included.

</details>

#### Closes

- [` `] [#225](https://github.com/caos-obliquo/tboi-recomp/issues/225) Epic: private static-recompilation pivot — Phase 1 feasibility gate (open)

#### Commits

- `2015c35b` fix(tools): re-baseline PE probes against current isaac-ng build [#225]
  probe_iat's positive control was pinned to a hand-disassembled lua_pushstring slot (0xb18414) from an earlier build, so it exited before emitting its import census. Derive the control from the parsed import table at runtime: prefer lua_pushcclosure in Lua5.3.3r.dll, fall back to the lowest-VA imported function that actually has call sites, and fail with a clear message if nothing has a site. pe_vaddr's docstring quoted the stale overlapping .rdata/.data layout as current; reword it as an earlier-build measurement while keeping the fail-closed ambiguous-VA rule.

#### Files changed

| file | + | - |
|---|---:|---:|
| `tools/pe_vaddr.py` | 8 | 9 |
| `tools/probe_iat.py` | 43 | 16 |


## [Unreleased]

## [v0.1.3] - 2026-10-23

### Fixed

- The release workflow could not build on a clean runner: it never installed
  `libpng-dev`, while `CMakeLists.txt` requires `libpng16` through
  `pkg_check_modules(... REQUIRED ...)`. The v0.1.2 tag run (39248651627)
  died in `FindPkgConfig.cmake` with `Package 'libpng16' ... not found`.
  `ci.yml` already installed it; `release.yml` now does the same.
  Why: the two workflows drifted, and only the CI one ever proved itself on a
  bare runner. Effect: a tag run can reach the compile step.
- The release workflow's version-bump step pushed straight to `main` and hit
  the branch protection rule (GH006), the same defect already fixed for
  `version.yml` in [#54](https://github.com/caos-obliquo/tboi-recomp/issues/54).
  It now commits locally, pushes `release/bump-<version>`, and opens a PR; the
  `chore(release):` title prefix makes `version.yml` skip itself, so no double
  bump. Effect: a completed release leaves a reviewable bump instead of a
  failed push.

## [v0.1.0] - 2026-10-12

First tagged release. A scaffold, not a playable game: the binding surface is
recovered and registered, and nothing renders yet. See the "Where this actually
stands" section of the README for what exists and what does not.

### Added
- `tools/kuna_batch.py` — resumable batch decompiler: writes each body immediately and maintains an append-only index for resume safety (issue #15)

- Class registry implementing Isaac's recovered metatable model — `__class`,
  `__parent`, `__index`, `__propget`, `__propset`, `__newindex`, `__const`,
  `__metatable`, `__type` — with single-parent inheritance and read-only
  property mirroring
- 655 native method names recovered from the shipped binary's binding tables and
  registered through a declarative `ApiSpec` -> `Binding` codegen path, covering
  `Entity` 261, `Input` 118, `Isaac` 76, `EntityPlayer` 77, `HUD` 42, `Sprite`
  33, `Vector` 22, `KColor` 18, `Font` 8
- `tools/gen-api-spec.py` regenerates both the JSON spec and a compiled C++ header
  from committed recovered data, so a malformed method name fails at compile
  time rather than at load time
- `tools/extract-binding-tables.py`, which re-derives the binding surface from a
  copy of the game the user already owns, so the recovery is reproducible rather
  than a claim
- Engine core: `mount` / `start` / `tick` / `stop`, a frame clock, and a pure
  virtual `Renderer` interface with a headless `NullRenderer`
- CI: a 9-job pipeline covering gcc, clang, AppleClang, `-Werror`, ASan + UBSan,
  an arm64 Android NDK cross-compile, generated-spec freshness, and an extractor
  self-check
- Governance: `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, three issue templates, a
  PR template with a clean-room attestation, and `dependabot` for Actions

### Changed

- Lua pinned to **5.3** and vendored, rather than discovered.
  Isaac's interpreter is Lua 5.3; 5.4, 5.5, and LuaJIT are all wrong.
  `find_package(Lua 5.3)` had no upper bound and silently accepted the host's
  5.5, so it is now an existence check on the vendored tree.
- The spec generator reads its recovered data from inside the repository.
  It previously read `/tmp/opencode/`, which meant a fresh checkout could not
  regenerate the spec and CI would have failed on its first run.

### Fixed

- **`lineage()` reported a cycle as one class too many.**
  Why: the walk pushed each class before testing whether it had already been
  seen, so an `EntityPlayer` <-> `Entity` cycle produced `[A, B, A]`.
  Effect: it now stops on revisit. The hop bound that papered over the problem
  was removed, because a repeat check over a finite class set already
  terminates.
- **A duplicate constructor registration was silently accepted.**
  Why: `register_constructor` wrote to Lua and returned `true` unconditionally,
  with no registry-side tracking, so a spec listing the same constructor twice
  would quietly replace the Lua global instead of reporting the mistake.
  Effect: `ClassEntry` tracks its constructor and a second registration is
  rejected, matching `register_class`.
- **The headless binary read the wrong command-line argument.**
  Why: `next_arg` incremented the cursor before reading, so
  `isaec_headless <install> 120` looked for a data source under `120`.
  Effect: frames are read from the argument the user actually passed.
- **The Android CI job was validating itself against the host toolchain.**
  Why: five separate attempts each asserted something the host could satisfy —
  an env var the previous step had not exported, a step id that silently
  shadowed the NDK installer's own, `CMakeCache.txt` keys that are not written
  there, and finally `objdump -f`'s format string, which reads `architecture:
  UNKNOWN!` because host binutils has no aarch64 decoder.
  Effect: the job now locates an NDK by probing for a real
  `aarch64-linux-android24-clang`, refuses to configure if it finds none, and
  confirms success by reading `e_machine` out of the compiled object's ELF
  header. Nothing about that check can be satisfied by a host build.

### Removed

- The GNU `ar` archive reader.
  Why: Isaac's `.a` files begin `ARCH000\0` or `ARCH000\x01`, not `!<arch>\n`,
  and carry no plaintext filenames. The reader was written before the real data
  was inspected and modelled a format this game has never used.
  Effect: `DataSource` supports directories only. The container format is
  tracked as [#1](https://github.com/caos-obliquo/tboi-recomp/issues/1) and [#2](https://github.com/caos-obliquo/tboi-recomp/issues/2) with the disassembly already done.

[Unreleased]: https://github.com/caos-obliquo/tboi-recomp/compare/v0.1.0...HEAD
[v0.1.0]: https://github.com/caos-obliquo/tboi-recomp/releases/tag/v0.1.0