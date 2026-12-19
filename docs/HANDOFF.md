# tboi-recomp — handoff

> **STATUS (2026-12-19): PARKED CLEAN-ROOM REFERENCE.** The active direction is a
> **private/local, BO2-mac-style static recompilation** of the owner's own Steam
> `isaac-ng.exe` to Android arm64 — see
> [`static-recomp-plan.md`](static-recomp-plan.md). This document and the M0–M4
> clean-room work it describes (playable slice, smoke harness, Android APK) are
> **parked historical reference** for the active direction. Technical findings,
> measurements, and operational notes below remain valid reference. Public repo
> boundary: no Nicalis-derived code, assets, lifted IR, or recompiled output may
> enter this repository.

Everything below was verified by running it. Where something is unknown or known
broken, it says so explicitly rather than glossing it.

---

## 1. The project

`tboi-recomp` is the parked clean-room reimplementation of *The Binding of
Isaac: Repentance*, built to run on Linux x86_64 and arm64 Android from one
source tree. The active private/local direction is static recompilation; see
[`static-recomp-plan.md`](static-recomp-plan.md). Under the parked clean-room
path it is **not a static recompiler**: no `isaac-ng.exe` machine code is lifted
into C/LLVM, no original binary is loaded, and nothing is re-linked. The name is
historical.

| | |
|---|---|
| Reference | the **Windows PC / Steam build** — `isaac-ng.exe`, a 32-bit x86 PE. Not iOS, not Android. |
| Output | **linux-x86_64** first, then **arm64-android**. |
| Remote | `https://github.com/caos-obliquo/tboi-recomp.git` |
| Test install | `$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth` |

Under the parked clean-room path the reference cannot run on Android and is not
being ported, lifted, or re-linked. What the clean-room path reimplements is the
portable half: data reading, the Lua VM, and the native functions the shipped
Lua calls into. (The active private/local plan does statically recompile the
owned executable; see [`static-recomp-plan.md`](static-recomp-plan.md).) Why the
PC build and not iOS: the only iOS copy available was a pirated repack with an
injected cheat framework, and a clean-room project cannot be built on a tampered
artifact.

---

## 2. What has shipped, and what has not

| area | state |
|---|---|
| Lua binding layer | registry, single-parent inheritance, property model, `ApiSpec` codegen — 16 tests green |
| `ARCH000` container | solved; the reader asserts index arithmetic instead of trusting it |
| Payload codec | `0x00` XOR keystream, `0x01` LZW (§32), `0x02` chunked DEFLATE (§30.1); 2647 entries in an unresolved third arm |
| PNG decoding | from an in-memory buffer, via libpng |
| Headless binary | reads an archive, decodes, counts draws, exits |
| Windowed binary | SDL2 window; draws real ANM2 layers, packed rooms, the white-box sandbox and a real-room walk with collision/camera |
| Native binding surface | **911 bodies located, named and class-attributed (64 classes); 911 decompiled; 372 Lua members implemented; 0/911 closure bodies translated** |
| Playable slice (M1) | **in progress** — collision/camera (#183, landed on `main` via #199) and the asset provider (#193, merged on main fa5bfd0); one real room on Linux with the real floor and player art, deterministic tears/enemy/pickup/health/restart and one SFX (§§56-59); plan in [`playable-slice-plan.md`](playable-slice-plan.md), epic [#192](https://github.com/caos-obliquo/tboi-recomp/issues/192) |

Closing that gap is the whole ballgame. The binding surface is the per-frame
cost centre — `repentogxm` measures its own port and concludes that below 60 FPS
the cost is *translated code, draws, and Lua*. M1 does not need all 911 bodies:
it needs enough native and engine work to own a room, a player, and entities.
372 Lua members are implemented; 0/911 closure bodies are translated. See §13,
§14, §15, §16 and §55.

---

## 3. Running it

```sh
cmake -S . -B build -j$(nproc) && cmake --build build -j$(nproc)
./build/tests/isaec_tests                                       # 313 cases, 0 failed
./build/isaec_headless <install>/resources/packed/graphics.a 0 120 640 480
```

Nothing is pre-extracted. Container → span → codec → PNG → texture → present, in
one process, against a real Steam install.

Two source forms:

```
isaec_headless <archive.a> <entry-index>  [frames] [width] [height]
isaec_headless <image.png>                [frames] [width] [height]
```

`libpng` is required unless `-DISAEC_WITH_PNG=OFF`, in which case nothing decodes
images and the five PNG tests are not built. Lua is pinned to 5.3 and vendored.


---

## 4. Format findings

Full write-up lives in **`docs/arch000-format.md`** (that file is the authoritative
record; this section is the summary).

### Container

14-byte header `ARCH000`, then payloads, then a 20-byte-per-entry table at the end.
Each entry is five little-endian `u32`: `name_hash, special, offset, size, checksum`.

`open()` validates five things, all of which are pinned by tests: the magic,
`count != 0`, `index_offset + count*20 == file_size`, `entries[0].offset == 14`,
and offsets strictly ascending.

### Three modes

| mode | name | status |
|---|---|---|
| `0x00` | bogocrypt1 | **VERIFIED** against real archives |
| `0x01` | LZW | **IMPLEMENTED** — ported from the natives, see §32 |
| `0x02` | chunked DEFLATE | **MOSTLY DECODED** — 1533/4180 entries, third arm open, see §30.1 |

Mode is a file-level byte, not per entry.

### mode 0x00 — the cipher span

The keystream walks 1024-byte (256-word) blocks, **zero-padded**. The last block is
padded even when the entry doesn't fill it, so an entry's decode length is *not* its
asset size:

```
cipher_span(i) = entries[i+1].offset - entries[i].offset
```

For the last entry that means `file_size - offset`, which sweeps in the trailing
entry table. Everything past the recorded `size` is discarded after decoding, so it
does not matter — but both the Python and the C++ do it this way and the tests pin it.

Concretely: `graphics.a` entry 0 has `size=12327`, `span=12328`. Decode 12327 and the
PNG's IEND CRC is corrupt; decode 12328 and truncate, and it's valid.

Mode 0x00 is the **only** mode that ever had external ground truth — PNG chunk CRCs
and zlib inflate. It checks out on all 2503 entries of `graphics.a`, `music.a`,
`sfx.a`, `videos.a`.

### mode 0x02 — the 9-byte record header

Mode-0x02 archives put a 9-byte header before each payload:

```
[0:2]  u16 LE = size + 5
[2]    0x00      reserved
[3]    0x80      flags  <- 0x80 marks "stored in the clear"
[4]    0x01      kind
[5:7]  u16 LE = size
[7]    ~size & 0xFF      length check
[8]    0xfd or 0xfc      flavour
```

`declared_total == size+5 && declared_size == size && length_check == (~size)&0xFF`
is the "stored" predicate. It is exact — the count of entries satisfying it equals
the count of raw PNG magics in the file, precisely, in every archive checked:

```
repentance.a    378 stored  == 378 PNG magics
afterbirthp.a   587 stored  == 587 PNG magics
afterbirth.a      0 stored  ==   0 PNG magics
```

**965 PNGs are recoverable with no cipher at all.** `Archive::decode` returns them
verbatim.

### Name resolution — djb2-add-5381

```c
u32 h = 5381;
for (byte in lowercased_path) h = h * 33 + byte;
```

Over the full path with extension, forward slashes, lowercased. Confirmed by 22,323
matches across 21 archives (the 22nd, `repentance.a`, resolves none).

The corpus is **`tools/ResourceExtractor/filelist.txt`** in the game install
(1,035,552 bytes, 18,926 paths on the current install; byte-identical copies under
`macOS/` and `Linux/`). All 18,926 hash to distinct values — zero collisions.
The manifest grew when the game updated: the previous revision of this section
recorded 1,028,325 bytes and 18,789 paths, which was true of the older install.

Auto-discovery walks up three parents
from `resources/packed/X.a` to find it; `ISAEC_FILELIST` overrides; `--names` forces it.

Per-archive coverage — **22,323 / 27,361 = 81.59%**:

```
afterbirth.a        2396/2647  90.52%     repentance_de.a     888/888   100.00%
afterbirth_jp.a      393/404   97.28%     repentance_es.a     834/834   100.00%
afterbirth_kr.a      458/657   69.71%     repentance_fr.a     914/914   100.00%
afterbirthp.a      10322/10353 99.70%     repentance_jp.a     845/845   100.00%
afterbirthp_jp.a     166/176   94.32%     repentance_kr.a     896/896   100.00%
afterbirthp_kr.a       0/2      0.00%     repentance_ru.a     875/875   100.00%
animations.a           1/1     100.00%     repentance_zh.a     941/941   100.00%
config.a               21/24    87.50%     rooms.a               3/13     23.08%
fonts.a                 6/10    60.00%     sfx.a               205/301    68.11%
graphics.a           2060/2300  89.57%     videos.a             17/17    100.00%
music.a                82/83    98.80%
repentance.a             0/4180   0.00%   <- the gap, see 5.3
```

Cross-check that the hash is right: `graphics.a` entry 0 is
`resources/font/pftempestasevencondensed_0.png`, and that entry decodes to a 512x256
RGBA image — exactly a font-atlas page — sitting next to the matching
`pftempestasevencondensed.fnt` in `fonts.a`.

---

## 5. Known-broken and unknown — read this before trusting output

### 5.1 mode 0x02 PRNG does not reproduce real payloads

The `PrngStream` was recovered from disassembly (wrapper at `0xa89c90`, PRNG at
`0xaa93e0`). It is **wrong**, or at least incomplete. Over 1406 decrypted entries:

- the first decoded byte is uniformly distributed (commonest value 13, ~5 expected)
- `decoded[0:4] == raw[0:4]` in **0 of 1406** — it changes every entry, which rules
  out a seed/offset mix-up and leaves "wrong algorithm"
- no PNG / OGG / BMF magic at any of four tried offsets
- output is indistinguishable from noise

**The existing C++/Python agreement tests prove nothing here.** Both are transcriptions
of the same disassembly reading. That was flagged as the available check in §9.4 of
the format doc, and §9.5 now records that the stronger check — a real packed archive —
was run and failed.

`Archive::decode` no longer refuses either arm: mode 0x01 decodes through the
ported LZW state machine (§32) and mode 0x02 through the chunk walker (§30.1).
The unresolved 0x02 entries still fail explicitly rather than returning noise.
`isaec_window` on `videos.a 0` now gets past the LZW arm and fails later at the
entry's own format (`resources/gfx/cutscenes/001_epilogue.ogv` is not a PNG). A
renderer that draws noise is worse than one that reports what it cannot decode.

### 5.2 mode 0x01 LZW: the defect is fixed

**Resolved by [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52).**
The old Python and C++ ports all rebuilt the dictionary per chunk, grew the code
width after insertion, and walked `size` as if it were the compressed span. The
natives show one dictionary per entry, width grown before each read, and a walk
bounded by the compressed span; the container layer then truncates to `size`.
See §32 for the evidence and the negative control.

### 5.3 `repentance.a` is 0/4180 named

Not a hash problem. Its 4180-hash set is **disjoint** from `afterbirthp.a`,
`afterbirth.a` and the manifest alike. 4180 × 18926 / 2^32 ≈ 1.8%, so zero overlap is
exactly what correct-hash-over-unlisted-paths predicts.

Harvested 4,357 text files across `mods/ resources/ data/ tools/` for path-like
strings, in several casing and separator variants: zero hits. Only three copies of
`filelist.txt` exist and all three are the same 18,926-path list.

Working theory: `filelist.txt` is the **base-game** extraction list. `afterbirthp.a`
resolves 99.70% because Afterbirth+ was folded into the base install;
`repentance.a` is the separate Repentance DLC archive the base extractor never
enumerated. The list *does* contain 528 paths with "repentance" in them, but they're
`resources/music/repentance/` and similar — not the DLC's gfx assets.

This was bounded and stopped deliberately. 18.4% of entries stay unnamed.

### 5.4 The pirated copy is not needed

The user downloaded a 1.5 GB Repentagon-based warez repack (`~/Downloads/The.Binding
.of.Isaac.Repentance.v4.0.2.rar`). It was declined as a source and is redundant — the
Steam install's `isaac-ng.exe` is **larger** and the install has 22 archives to the
repack's 14. It is safe to delete.

---

## 6. Open leads

Ranked by expected value.

1. **Mode 0x02 third arm.** 2647 of 4180 entries assemble to their declared size
   but match no magic and resist the PRNG and bogocrypt1 families. The native
   stored-block XOR at `0xa89d70` is not yet identified in the data; see §30.1 and
   `docs/arch000-format.md` §9.6.

2. **`repentance.a` names.** Needs a Repentance-era manifest. Candidates not yet
   exhausted: strings inside `isaac-ng.exe`, the `mods/` directory contents in full,
   or brute-forcing paths against Isaac's DLC naming conventions.

3. **Merge the stack.** #106/#108 need a rebase onto the post-#110 codec; the rest
   of the stack is green.

4. **Archive entry names in the window tool** are already done. What's missing is a
   resource-index that groups entries by directory, or a `--names` dump mode in the
   C++ tool to match the Python one.

---

## 7. Operational gotchas — these will cost you hours if you don't know

**The repo path is `<repo>` and it flaps.** Intermittently the
`read` and `edit` tools *and* python's `open()` raise `NotFound` on the same path in
the same session, while `ls` works. Working pattern:

```python
import glob, time
def find_repo():
    for _ in range(60):
        try:
            for h in glob.glob('<parent>/*/tools/isaac-archive.py'):
                d = os.path.dirname(os.path.dirname(h))
                if os.path.isdir(os.path.join(d, '.git')): return d
        except OSError: pass
        time.sleep(0.3)
```
Run everything with `workdir=/tmp/opencode`. Never `workdir` the repo itself.

**`write` and `edit` silently no-op on the repo path.** They report
"Wrote file successfully" and create zero bytes. The only reliable flow:
`write` to `/tmp/opencode/stage/<name>`, then copy in from python with an
`OSError` retry loop and a readback assertion on the exact byte count.

**`task` delegation is broken environment-wide** — `JSON schema exceeds the maximum
nesting depth of 10 levels`. Every agent/tool call fails. All work has to be inline.

**Never signal, kill or pkill any process you did not spawn yourself.** The live
Wayland session (dwl, foot, wmenu) is off-limits. No exceptions, no "cleanup" step.

**`shutil.copy2` preserves mtime**, so restoring a source file over a stale object
makes `make` skip the recompile and report a phantom failure against good code.
After any restore, `os.utime(path, None)` or delete the `.o`.

**Negative-control your tests.** Every serious fix in this session was found by
breaking it on purpose and confirming the test failed. One test was *vacuous* — the
OOB canary used a 37-byte span, 37 % 4 == 1, so the buggy swap loop's last word stayed
in bounds and the canary was unreachable; it passed against the exact bug it claimed
to guard. Write canary tests across all alignments.

**A `git clone`'s `origin` is the clone source, not the upstream.** A push from a
clone will happily report `rc=0` while hitting no network at all. Print
`git remote -v` before believing a push.

**`git ls-remote --heads origin 'feature/'` silently returns empty.** That pattern
doesn't match. Use no pattern and filter locally.

**Any repo patch script must be idempotent.** A non-guarded patch script ran twice
and doubled every insertion in `test_codec.cpp`. Guard with
`if MARKER in src: exit` and assert exact occurrence counts before `replace`.

---

## 8. Conventions established

- C++17. No `std::expected`. `<filesystem>` needs no extra link flag here.
- Public APIs return `[[nodiscard]] bool foo(..., out)` with a `const std::string&
  error() const noexcept` accessor. No exceptions in public APIs.
- `isaec/data/codec.hpp` exposes exactly one thing:
  `static bool decode(std::vector<u8>&, u8 mode, u32 seed, usize cipher_span = 0)`.
  It decodes **the whole buffer in place from offset 0**, so the caller slices first.
  `cipher_span` only affects mode 0x00.
- Fixture `.inc` files spell `u8`/`u32`/`usize` **unqualified at global scope**, so
  they must be included *after* the project headers *and* after the
  `using isaec::u8;` declarations. An `#include` after using-declarations is legal.
- `struct Bogocrypt1Fixture { const char* name; u32 special_hash; const u8* input;
  usize input_size; usize size; const u8* expected; };` — `input_size` is the span,
  `size` is the asset length, `expected` is the first `size` decoded bytes. Byte
  arrays must be emitted in a first pass *before* the table, not inside the
  initializer.
- Zero `-Wall -Wextra` warnings is a hard requirement.
- Commit messages: `feat(scope): imperative summary`, then prose saying **why**,
  explicitly naming which tests fail against the old code.
- Run python with `-u`. Without it output is buffered and a `| tail` pipeline shows
  nothing when the command times out.

---

## 9. File map

```
docs/arch000-format.md        the format spec — authoritative, read this first
docs/HANDOFF.md               this file

include/isaec/data/codec.hpp        ArchiveCodec: the three cipher modes
src/data/codec.cpp                  bogocrypt1 (block stride + OOB fix), LZW, PRNG
include/isaec/data/image.hpp        decode_png from a buffer, no file I/O
src/data/image.cpp
include/isaec/data/archive.hpp      Archive: container, entries, spans, names
src/data/archive.cpp
include/isaec/platform/sdl_renderer.hpp
src/platform/sdl_renderer.cpp
src/platform/sdl_main.cpp           isaec_window — both source forms

tests/test_codec.cpp                26 cases (4 are the negative-control-able cipher tests)
tests/test_image.cpp                5 cases
tests/test_archive.cpp              31 cases (15 container + 16 container-vs-reference)
tests/{bogocrypt1,lzw,prng}_fixtures.inc   generated byte-exact fixtures
tools/gen_bogocrypt1_fixtures.py    regenerates bogocrypt1_fixtures.inc from the Python ref
tools/isaac-archive.py              the Python reference tool — the ground truth
```

`tools/isaac-archive.py` is the **reference implementation**. When the C++ and the
Python disagree, the Python is usually right and the C++ has a defect — that
division of labour is why `test_archive.cpp` has a test that runs every
`bogocrypt1_fixtures.inc` case through the real container reader and byte-compares.

### Where the scratch work lives

`/tmp/opencode/` — all of it disposable, nothing the repo needs:

```
repo.py            find_repo()
run_build.py       build + test driver for the real repo
build_split.py     fresh configure+build+test for the split workspace
split/             --no-hardlinks clone + overlaid tree, where branch surgery happens
presplit-backup/   byte-verified backup of the pre-split working tree (122 files)
stage/             the only place `write` actually works for repo content
probe_*.py         investigation scripts (keep these, they document how findings were made)
negctl*.py         negative-control harnesses
```

Keep `probe_*.py` and `negctl*.py`. They are the evidence trail for every claim in
section 4, and re-deriving a finding is far more expensive than reading the script
that made it.

---

## 10. Test inventory

62 cases. What each group is actually protecting:

- **`codec_xor_matches_reference_fixtures`** — 16 fixtures, byte-exact vs the Python.
  Fails on the pre-fix cipher at `partial_word`.
- **`codec_xor_leaves_bytes_past_span_untouched`** — canary past the span, spans
  32–47 and 63–65 (all four residues mod 4) x seeds 1–64. Fails the pre-fix cipher
  at seed 1, span 34. **This test was vacuous until it was rewritten.**
- **`codec_xor_cipher_span_changes_the_tail`** — proves passing `size` where `span`
  belongs produces different bytes. Note it must compare the **whole span**, not
  just the first `size` bytes: the divergence lives in the borrowed tail, and
  whether it also surfaces below `size` depends on whether the final word's
  `key & 15` rotation is a swap that moves the differing byte inward.
- **`codec_xor_rejects_span_beyond_buffer`** — `span > data.size()` returns false and
  leaves the buffer untouched.
- **`resource_name_hash_matches_the_shipped_entry_hashes`** — 4 vectors whose values
  were independently observed in shipped archives. Negative control: seed
  `5381u`→`0u` ⇒ 6 of the 7 new name tests fail.
- **`archive_decode_of_a_xor_entry_matches_the_reference_decoder`** — every
  `bogocrypt1_fixtures.inc` case laid out as entry 0 of a two-entry container so
  `cipher_span(0) == input_size` exactly.
- **`archive_decode_refuses_the_modes_this_build_cannot_verify`** — the honesty lock
  on §5.1 and §5.2.
- **`archive_cipher_span_reaches_the_next_entry_not_the_asset_length`** — pins the
  span rule, including the last-entry behaviour that sweeps in the entry table.

Container tests write synthetic archives to
`std::filesystem::temp_directory_path()/"isaec_archive_tests"`, so the suite runs with
no game install.

---

## 11. Reverse-engineering tooling state

Added 2026-10-18. Full detail in `docs/rea-toolchain.md`; summary:

| tool | version | state |
|---|---|---|
| rea-agents | 6.7.0 | 207 MCP tools; registered for OpenCode |
| ghidra | 12.1.4 | available, `doctor --provider ghidra` → `healthy: true` |
| kuna | 1.906 | available at `~/.local/bin/kuna`, `REA_KUNA_COMMAND` |
| hopper | — | declined (needs sudo); installable later, not the blocker |
| ida | — | blocked, commercial IDA Pro |

Every Ghidra call on `isaac-ng.exe` used to time out. Root cause: REA imports
the 9,362,440-byte PE into an **ephemeral** Ghidra project, runs whole-program
auto-analysis, answers one query, and deletes it. Each request repeats the whole
import, so nothing is ever cached. Proof: `pgrep -c java` returned **0** while
calls were timing out, and REA documents a 330,000 ms startup deadline that an
MCP client can beat.

Applied in `mcp.rea.environment`:

```
REA_GHIDRA_STARTUP_TIMEOUT_MS=900000     # 330s -> 15min
GHIDRA_HEADLESS_MAXMEM=6G                # 2G default is tight for 9.3MB
REA_GHIDRA_SEED_FILE=~/.local/share/rea/seeds/isaac-ng-body-seeds.tsv   # 911 lines
```

The seed file is the real lever: it tells Ghidra the 911 body addresses we
already know so it defines those functions instead of searching for them.
Its digest is part of the analysis profile and a session **fails to open** if the
seeds differ, so it must be regenerated deliberately. The list is generated:
`tools/gen_body_seeds.py` rebuilds it from the code-derived attribution table
(`tools/probe_class_attribution.py --json-out`), and the previous 441-line
file is kept beside it as `isaac-ng-body-seeds-441.tsv`.

**Not yet demonstrated.** Configuration is verified healthy; no decompilation of
`isaac-ng.exe` has succeeded. Status is "configured, not proven".

## 12. Repository workflow

`main` is protected (set 2026-10-18):

```
approvals required   0     solo repo: the owner cannot approve their own PR,
                            so requiring 1 blocked every merge forever
required checks      10    every real CI job context, verified 2026-11-19
                            against the branch-protection API (strict=true):
                            linux-gcc, linux-clang, linux-arm64, android-arm64,
                            android-apk, warnings-as-errors, asan-ubsan,
                            generated-spec-is-current,
                            binding-extractor-selfcheck,
                            release-notes-are-writable
force push / delete  blocked
linear history      required
conversation        must be resolved
enforce admins      false   deliberate escape hatch
```

Branch model: one branch per issue, `feature/` `fix/` `add/` `docs/` prefixed,
opened as a PR. Never commit to `main`.

An earlier version of this section said the required list was **11** and that
`macos-arm64` / `macos-x86_64` were missing, pending [PR #10](https://github.com/caos-obliquo/tboi-recomp/pull/10). That
text was wrong twice over: there are **9** required contexts (listed above),
and [PR #10](https://github.com/caos-obliquo/tboi-recomp/pull/10) already merged on 2026-10-19. Corrected 2026-11-17.

Release-record workflow: since 2026-11-17 the repository setting *Allow
GitHub Actions to create and approve pull requests* is enabled, so
`.github/workflows/version.yml` can open the record PR after each merge
instead of failing at the `gh pr create` step (the failure was silent, it was
not a required context). The eight merges made while it was broken were
recorded by [PR #81](https://github.com/caos-obliquo/tboi-recomp/pull/81), bumping 0.1.4 → 0.1.12 via
`python3 tools/release.py bump-notes --pr N` per merge. No tags were cut —
`v0.1.3` remains the latest tag/release. See #74.

## 13. Method-binding recovery (supersedes the earlier 92)

> **The names in this section are retracted.** They come from a *backwards* scan
> from the `lua_pushcclosure` call, and the Lua compiler pushes the closure
> before the name, so the scan lands on the previous registration's literal:
> 451 of the 524 names here are wrong, and the 441-body figure is not a count
> of closure bodies at all. See §16 and
> `docs/binding-surface-findings.md` §15.

The earlier claim of 92 confirmed bindings was **wrong** and was retracted. The
correct anchor is the `lua_pushcclosure` call site, not the method name.

```
1064 lua_pushcclosure call sites
  524 named registrations
  539 closures whose name lives in another function (terminator hit first)
    1 call site with no body
distinct bodies: 63 + 417 metatable-key + 20 shared-name = 441
```

Nothing is unaccounted for. Detail and the disproof in
`docs/binding-surface-findings.md` §13.

The 63 one-to-one bindings are **type constructors**, not methods. The 417
metatable-key bodies are property accessors (`__propget` alone: 203 bodies from
209 registrations). The 655 this project tracks is a count of *names*, and
nothing yet shows it equals a count of *bodies* — [#3](https://github.com/caos-obliquo/tboi-recomp/issues/3) turns on that.

## 14. The property-accessor ABI is recovered (supersedes "0 of 441 signatures")

All 911 bodies are decompiled and classified. Mechanism, evidence and the
instruction-level disassembly are in
`docs/binding-surface-findings.md` §14; the toolchain correction is in
`docs/rea-toolchain.md`.

```
911 / 911 decompiled, 0 failures, ~1.3 s each (kuna standalone)
434 / 441 begin with a lua_type argument guard   <- not reproduced, see §16
375 / 441 read the bound object through the single constant 0xfff0b9d7
 64       dispatch through vtable slot 0 (60 getters, 4 setters)
 90       construct an 8-byte userdata of { type tag, payload }
 11 shapes, 441 of 441 classified, no residual bucket
```

The uniform accessor:

```c
// verify this object is a userdata (434/441 bodies do exactly this)
if (lua_type(L, 1) != LUA_TUSERDATA) return luaL_argerror(L, 1, "expected object");

IsaacObject *obj = (IsaacObject *)lua_touserdata(L, 0xfff0b9d7); // the receiver
void *result      = (*obj->vtable->slot0)(obj);                  // the getter

if (!result) { lua_pushnil(L); return 1; }                       // null path
IsaacRef *ref = (IsaacRef *)lua_newuserdata(L, 8);
ref->tag = 0x00b753c8; ref->payload = result;                     // wrap
lua_rawgetp(L, 0xfff0b9d8, 0x00c8297f);                          // metatable
lua_setmetatable(L, -2);
return 1;                                                        // getters return 1
```

Setters are the same shape with `luaL_checkinteger(L, 2)` and `return 0`.

**`0xfff0b9d7` is resolved.** It looked like a corrupt stack index; it is not.
The shipped `Lua5.3.3r.dll` contains the sentinel `0xfff0b9d8` inside Lua's own
index translation and routes values below it into a typed array lookup, so
`0xfff0b9d7` is slot 1 of a hidden array anchored on the current stack frame.
Stock Lua 5.3.6, vendored in `third_party/`, is the positive control and has no
such sentinel. 772 of 833 `lua_touserdata` call sites in `.text` pass it. Full
disassembly and reconstruction in `docs/binding-surface-findings.md` §14.6.

## 15. Next steps, in order

0. ~~Resolve what `0xfff0b9d7` means~~ — **done**, see §14 above.
1. ~~Attach a **class** to each of the 911 named bodies~~ — **done**, see §17.
1b. ~~Split the surface into methods / properties / metamethods~~ — **done**,
    §17; `bindings/code-derived-surface.json` is the generated table.
1c. ~~Measure the shape of every body (arguments seen, values returned)~~ —
    **done**, §18; `tools/probe_body_arity.py`, carried into the generated spec.
2. Fix CI: `CMakeLists.txt:50` `pkg_check_modules(libpng16)` is a hard
   requirement and no runner has it, so every build job dies in Configure.
   Root cause is a missing dependency, not the runner labels — those are fixed.
3. Wire the metamethods into the runtime binding (they are in the spec only).
4. Split the recovered surface into one source file per domain
   (`entity`, `player`, `render`, `input`, `audio`, `data`, `lua`), following
   the `runtime_<subsystem>` pattern in `docs/reimplementation-references.md`.
5. Instrument which Lua methods the game actually calls during boot, and
   implement in that measured order rather than address order.
6. Recover the class hierarchy. Not recoverable from the registration code
   (`__parent` is a stack table); it needs a runtime or REPENTOGON cross-check.

## 16. Property names are recovered; the earlier names were off by one

`tools/probe_property_names.py` scans **forward** from every `lua_pushcclosure`
call and recovers the name each closure is registered under, because the Lua
compiler pushes the closure first and the name afterwards
(`pushstring` → `rotate` → `rawset`). Full mechanism, hand-checked
disassembly and the retractions are in
`docs/binding-surface-findings.md` §15.

```
1064 lua_pushcclosure call sites
2010 registration records (one per caller for multi-caller helpers)
2010 records with a name  ->  0 call sites without a name
1289 distinct names (1275 property-style + 14 metamethod names)
 911 distinct closure bodies, all 911 named
```

What this retires:

- The 524 names `probe_closures.py` produced by walking backwards. **73 agree
  with the forward scan, 451 differ** — the backward scan lands on the
  previous registration's literal, usually a class-name lookup key.
- The "441 bodies" figure. 441 is the number of bodies the backward scan could
  *reach* (63 + 417 + 20). There are **911** distinct closure bodies over all
  1064 call sites; the seed file now covers all 911 of them and **470 bodies
  have never been decompiled**.
- The "63 one-to-one bindings are type constructors" claim. 45 of them are the
  class's `__gc` closure; the rest are ordinary methods.

What this does not deliver: no body is implemented, and no body is attached to
a class. Naming is one of the four states tracked in the `README.md` progress
table, and it is the only one that moved.

## 17. Per-class attribution

`tools/probe_class_attribution.py` attributes every closure registration to
the game class that owns it, from the code rather than from string adjacency.
Full mechanism, the class table and the contamination delta are in
`docs/binding-surface-findings.md` §16.

```
66 class-registration routines (0x0085d040), 64 distinct classes
one master function (0x00866960) holds every class scope, in class order
3 global namespaces (Isaac, Input, Options) -- not classes
2012 attributed records, 1538 (class, property) pairs, 911 bodies attributed
kind split: method 1026 / property 861 / metamethod 125
surface: 64 classes + 3 namespaces, 938 class methods, 434 class properties,
         76 class metamethods, 65 namespace methods, 27 namespace properties
```

The scope rule: `0x0085dab0` is a *constructor* that opens a scope and
`0x0085d980` is the destructor that ends it (neither is a class registrar); the
class comes from the last class-registrar call, unless a construct happened
after it, in which case the record belongs to the namespace opened by that
construct. The classification is per call site, so a helper that installs both
sides of a property (`0x00875230`, Vector `X`/`Y`) yields one getter and one
setter.

The documented HUD/Isaac contamination is resolved: `HUD` has 12 properties,
`Isaac` is not a class at all, and the class list grew from 9 to 64. Three
corrections to the earlier pass: the mod-data functions are `global:Isaac` and
not `global:Input`, `IsVulnerableEnemy` belongs to `Entity`, and `__mul`
belongs to `Color`.

What this does not deliver: no body is implemented, metamethods are recorded
in the spec but have no runtime registration path, and the class hierarchy
(the `__parent` link) is not recoverable -- it is a Lua table taken from the
stack, never a name literal.

## 18. Shape census: argc and returns per body (Phase 4)

`tools/probe_body_arity.py` measures, for all 911 bodies, the highest Lua
stack index the body touches (the receiver lives at index 1, so `argc` is that
index minus one) and the number of values the body returns to Lua. Helper
calls are followed recursively, so a body whose arguments are read inside a
helper still gets a number.

**`argc` is an upper bound, not a verified argument count.** The body may
ignore the arguments it reads, and the game may pass arguments the body never
looks at. `argc_evidence` records where the number came from (`index`,
`helper`, `receiver-only`, `none`).

Census over the 911 bodies: argc 0 → 465, 1 → 297, 2 → 60, 3 → 39, 4 → 21,
5 → 14, 6 → 8, 7 → 4, 8 → 3, no evidence → 52; returns 0 → 359, 1 → 534,
unknown → 18. Over the 1003 methods of the surface: argc 0 → 539, 1 → 273,
2 → 85, 3 → 46, 4 → 28, 5 → 14, 6 → 7, 7 → 4, 8 → 3, unmeasured → 4; returns
1 → 587, 0 → 395, unmeasured → 21.

The numbers are now carried in `bindings/code-derived-surface.json`,
`bindings/isaac-api-spec.json` and the generated header, and the C++ test
`spec_carries_the_measured_shape_census` pins the hand-checked `Vector`
members.

Still not established: the *meaning* of the arguments (the bodies call the
game's C++ virtuals, so the semantics are not in the binary), and the number
of arguments the game actually passes. See
docs/binding-surface-findings.md §17.

## 19. The Vector class is implemented (first bodies that run)

The first slice of Phase 5 is in: the `Vector` class has real
implementations instead of `not_implemented_trampoline()` stubs.

- `include/isaec/api/vector.hpp` + `src/api/vector.cpp`: the value type (two
  32 bit floats) and the arithmetic.
- `include/isaec/api/vector_lua.hpp` + `src/api/vector_lua.cpp`: the Lua
  face — the metatable, the `__index` / `__newindex` dispatch, 13 methods,
  the `X` and `Y` properties and the five arithmetic metamethods.
- `tests/test_vector.cpp`: the arithmetic on its own, and the class driven
  from a script through a real `lua_State`.

Implemented: 15 of the 1464 members (13 methods, `X`, `Y`), on 9 of the 911
closure bodies, plus `__add`, `__sub`, `__mul`, `__div` and `__unm`.

**What is recovered and what is not.** The names, the ABI (receiver at index
1, visible arguments from index 2, 0 or 1 return values, a 16 byte userdata
with the payload at offset 0, the property roles, the metamethod set) come
from the binary. **The arithmetic does not**: the original's closures call
the game's C++ `Vector` through a vtable pointer, so the maths in
`vector.cpp` is the documented Isaac API reimplemented from scratch.

Two members of the class stay loud stubs on purpose: `Vector:Clamp` and
`Vector:Clamped` read **four** numbers in the original (the shared helper
`0x8ba890` does `luaL_checknumber` at indices 2, 3, 4 and 5) while the
public API documents two. The semantics of four numbers are unknown, so
those two members still raise `isaec: Vector:Clamp is not implemented`.
`Vector.__tostring` is not implemented either, and `Vector:Lerp`'s fourth
argument (a boolean the original forwards to the game's own routine) is
ignored.

`install_vector_class(binding)` replaces only the members it implements and
is called *after* the generated spec is applied; every other member of every
other class still raises. See docs/binding-surface-findings.md §18.


## 23. The field layout of the game objects is recovered

`tools/probe_field_layout.py` reads, for every property, the offset of the
field the getter reads and the type it pushes. 53 of the 64 classes have a
layout, 21 of them complete, 434 fields in total (174 int, 104 float, 48
bool, 75 object, 1 string, 32 unknown).

Two traps are worth remembering:

* the offset-zero field prints as `[ecx]` without a `+0x0`, so an accessor
  parser that requires the offset would drop every first field;
* an accessor that reads two locations is not a field accessor -- the list
  `Size` accessor computes `(end - begin) / 8` and would be given a
  meaningless offset.

The `object` typed fields point at the game's own objects. The port cannot
produce them, so those properties stay loud stubs.
## 24. The field classes are implemented

The layout of the game objects is recovered (section 22 of the findings), so
the classes whose properties are plain fields can be implemented as they are.
`FieldClass` (`include/isaec/api/field_class.hpp`) is the shared helper: a
table of `{name, offset, type}` per class, one getter and one setter for the
whole class, and the property name passed as a second argument by the shared
dispatch.

Nine classes are implemented: `ActiveItemDesc` (7 fields), `KColor` (4),
`GridEntityDesc` (8), `TemporaryEffect` (2), `QueueItemData` (2),
`GridEntityPit` (1), `GridEntitySpikes` (1), `GridEntityTNT` (1) and `Sprite`
(4) -- 30 members over 27 closure bodies. The object-valued members stay loud
stubs, because an object field points into the game's heap.

The state of the port: 54 of the 1464 members do something, 40 of the 911
bodies are covered, and **0 of 911 bodies are translated**. What the port
reproduces is the *interface* the binary shows; the behaviour behind the
interface is the documented Isaac API, reimplemented.

### Next steps, in order

1. The remaining `Vector` members (`Clamp`, `Clamped`, `__tostring`) once
   the argument discrepancy is settled.
2. The next class group: the pure-math and container classes that need no
   game state (`Color`, `PosVel`, `RNG`, the list classes).
3. The classes that need the game's C++ objects (`Entity`, `Player`) are a
   different problem: their closures call game virtuals, so they need the
   game side, not just the binding.
4. The REPENTOGON `libzhl` cross-check (#20) for the names and the arities.

## 20. The Color class is implemented; the value classes share one dispatch

`Color` is the second class that runs. Its seven properties (`R`, `G`, `B`,
`A`, `RO`, `GO`, `BO`) are fully determined by the binary: one getter body
(`0x0089f590`) and one setter body (`0x0089f500`), with a per-field
accessor in the upvalue that reads the field at a fixed offset. The
offsets are in `include/isaec/api/color.hpp`, and they are the game's own.

Its four methods and the `__mul` metamethod call into the game's C++ colour
object, which is not in the binary, so they keep the loud stub. Their
argument shapes are known (four numbers for `SetColorize`/`SetTint`, three
for `SetOffset`, none for `Reset`), their meaning is not.

The dispatch that reads a property and finds a method now lives in
`include/isaec/api/lua_value.hpp` and is shared by `Vector` and `Color`:
`ValueClass::install` creates the metatable and installs the read and the
write dispatch, `ValueClass::check` refuses a value of another class, and
`ValueClass::push` creates an instance.

Next steps, in order:

1. the classes whose members are pure data or pure arithmetic
   (`PosVel`, `RNG`, the list classes), one group at a time;
2. the classes that need the game side (`Entity` and its subclasses, `Room`,
   `Level`), which cannot be implemented before the engine has the state
   they read;
3. the #20 cross-check against REPENTOGON's libzhl;
4. the open issues: #28 (the definition behind the "434/441 lua_type
   guard"), #33 (the class hierarchy is not recoverable from the binary),
   #35 (the other 71 metamethods are not wired).

## 21. The PosVel class is implemented (the first fully recovered class)

`PosVel` is a position and a velocity, both Vectors, and it is the first
class whose members are *entirely* recoverable from the binary: the property
upvalues are the field offsets (0 for the position, 8 for the velocity) and
the closure bodies move eight bytes -- two floats -- to and from them. The
getter hands out a copy, the setter takes a Vector.

What was added:

* `include/isaec/api/posvel.hpp` -- the value type and the recovered offsets;
* `include/isaec/api/posvel_lua.hpp`, `src/api/posvel_lua.cpp` -- the Lua
  face: the two properties, which replace the stubs of the generated spec;
* `tests/test_posvel.cpp` -- the offsets, the round trip, the write, the copy
  semantics and the refusal of a value that is not a Vector.

`PosVel` is the first class that uses the shared value-class dispatch
(`include/isaec/api/lua_value.hpp`) instead of a private metatable, so a
class that only adds members does not copy the Lua glue any more.

The honest count: 24 of the 1464 registered members do something (Vector 15,
Color 7, PosVel 2), they cover 13 of the 911 bodies, and still **0 of the 911
bodies are translated**.

Next steps, in order:

1. the rest of the pure-data classes (`RNG`, the list classes, the config
   lists) and the classes whose properties are plain fields
   (`QueueItemData`, `TemporaryEffect`);
2. the classes that need the game side (`Entity` and its subclasses, `Room`,
   `Level`), which cannot be implemented before the engine has the state they
   read;
3. the #20 cross-check against REPENTOGON's libzhl;
4. the open issues: #28 (the definition behind the "434/441 lua_type
   guard"), #33 (the class hierarchy is not recoverable from the binary),
   #35 (the other 71 metamethods are not wired), #37/#38 (the `Vector`
   members whose shape does not match the public API), #40 (the `Color`
   methods that call into C++ that is not in the binary).

## 22. The field layout is cross-checked against an independent source

The cross-check now also compares the **method names**: 187 confirmed, 639 only in the binary, 410 only in the layout. The `.zhl` files are hand-written and incomplete, so the two unmatched buckets mostly measure the source, not the recovery. The parameter lists of the declared methods are not compared yet.

`tools/crosscheck_libzhl.py` compares the field offsets recovered from the
closure bodies with the `.zhl` class layouts the Repentogon project
publishes (`TeamREPENTOGON/REPENTOGON`, `libzhl/functions/`). The tool
downloads the files (public, no token) and caches them outside the repo.

Measured: 64 classes in the surface, 43 with a published layout, **105
fields confirmed**, 11 at the same offset under a different name, 3 moved,
141 only in the binary, 493 only in the layout. The first hand checks agree:
`Vector` x = 0 / y = 4, `PosVel` pos = 0 / vel = 8, `ActiveItemDesc` item =
0 / charge = 8 / battery charge = 12, `ProjectileParams` dot product limit =
120.

The differences are tracked, not dropped: the `Room` layout of the later
release does not match this build (`Room.Variant` at 0xc is `_gridWidth` in
the layout), `GridEntityDoor` grew by 0x114 bytes, and `Entity.Friction` at
0x36c has no counterpart in the layout at all.

The `.zhl` files describe *Repentance+*, a later release than the build this
project reads, so a difference is not automatically an error in either
direction, and a matching offset does not prove that two members are the
same member.

### Next steps, in order

1. The "field object" slice: a generic field support in the C++ layer (a
   flat payload and a table of name, offset and type) for the classes whose
   properties are all plain fields -- `ActiveItemDesc`, `ProjectileParams`,
   `Item`, `EntityPlayer`, `EntityLaser`, `EntityFamiliar`, `EntityNPC` --
   with the types read from the getter bodies and the layout checked
   against the `.zhl` offsets.
2. The remaining classes that need the game side: the list classes, `RNG`,
   the entity classes.
3. The rest of the open issues: #28, #33, #35, #37, #38, #40, #5, #6, #12.

## 25. The field classes are generated

The nine field classes of §24 are now generated from the measured layout:
`tools/gen-field-classes.py` reads `bindings/code-derived-field-layout.json`
and writes `include/isaec/api/generated/field_classes.hpp` and
`src/api/field_classes_generated.cpp`. The hand written tables are gone.

* 45 classes, 327 plain fields, 220 distinct closure bodies.
* The CI context `generated-spec-is-current` regenerates both files and
  diffs them, so the tables cannot drift from the JSON.
* The JSON still needs the binary and is refreshed by hand with
  `tools/probe_field_layout.py`; that is the one step CI cannot repeat.
* The honest count: **356 of the 1464 members do something**, and **0 of the
  911 closure bodies are translated**. The bodies are glue; the arithmetic
  they call is translated separately (see §26).
* The 17 string fields are implemented as well: a `std::string` in the game's
  layout (a pointer, a length, a capacity), with the port owning the bytes it
  stores and the collector of the class releasing them. Making them work
  exposed a bug in the shared value-class support: `lua_newuserdata` does not
  clear the memory it hands out, so the payload is now cleared explicitly.
* The width of a field is recovered from the load in the getter body (a dword,
  a word, a byte, or two dwords for a 64 bit field), not from the push helper:
  the helper that pushes a 16 bit value is also used for a one byte field. The
  census has no unknown type left (166 int, 104 float, 11 int16, 5 int64,
  3 uint8, 48 bool, 80 object, 17 string).

The next steps, in order:

1. The remaining plain fields of the classes whose layout is incomplete
   (`Entity` has 24 of 37 fields, `Item` 30, `EntityPlayer` 26): the types
   that could not be recovered need a second look at their getter bodies.
2. The class hierarchy (#33) and the metamethod wiring (#35).
3. The classes whose values live in the game: the methods, the object
   fields and the list classes. These need the game side, not more
   disassembly.

## 26. The Vector and Color methods are translated from the natives

The `Vector` and `Color` classes were reimplemented from public API
documentation through §18 and §19. They are now translated from the reference
binary's native functions (v1.9.7.17.J460, sha256 `3bdfc8ba...`), and the
translation was checked against the owned game running under Wine.

### What moved

* **Vector**: 15 instance methods (`Clamp` and `Clamped` are new), the
  class-table `Vector.FromAngle`, X/Y and the arithmetic metamethods. The 17
  native functions at `0x00a0fea0`..`0x00a10420` were read instruction by
  instruction. The 4th argument of `Lerp` is a clamp flag, and the receiver is
  mutated; the Lua-visible result aliases the receiver (#38).
* **Color**: `Reset`, `SetTint`, `SetColorize`, `SetOffset`, `__mul` and the
  undocumented `Color:Lerp` (`0x006832e0`). The block at offsets 16..28 is the
  colorize RGBA, not reserved padding. The measured registration-time
  pointers are `0x00682ed0`, `0x00682f20`, `0x00682fb0`, `0x00682fe0`,
  `0x006832e0` and `0x006831c0`; the numbers quoted in #40 are vtable slots.
* `docs/binding-surface-findings.md` §18/§19 carry the authoritative tables.
* `tests/test_vector.cpp` and `tests/test_color.cpp` were rewritten; ctest is
  119 cases, 0 failed.

### Oracle, and why it is only partial

The owned game was launched through REPENTOGON's launcher, with a probe mod
that logged deterministic cases through `Isaac.DebugString`. 91 lines were
captured in `/tmp/opencode/isaec-oracle/raw.log`; the mod was removed after.

The host was **v1.9.7.12.J273** (sha256 `ceb598b4...`), not the reference
v1.9.7.17.J460. Most Vector natives are byte-identical after a **-0x2a640**
shift, and the two Color functions after **-0x4880**. The exception is
`Vector:Lerp`: the host's native has no clamp branch. Static disassembly of
the reference is authoritative there. `Color:Lerp` does not exist in the host
at all, so its behaviour is static-only.

### Dead ends recorded

* System Wine 11.22 in a fresh prefix cannot start the game (exit 53, empty
  log). Proton 9.0 run directly in the existing 250900 prefix truncates the
  log and then hangs before the first line; `Xvfb :99` does not help.
* The only working launch path is the Steam/REPENTOGON launcher. Changing
  `repentogon_launcher.ini` LaunchMode to 0 starts the game and runs the mods;
  it was restored to 1 afterwards.
* The probe must live at `<install>/mods/<name>/main.lua` with a
  `metadata.xml` next to it; every folder in `mods/` auto-loads.

### Next probes

1. Re-run the same probe against a v1.9.7.17 host if one is ever available;
   the only open oracle gap is `Vector:Lerp`'s clamp and `Color:Lerp`.
2. `Vector.__mul`, `__div`, `__sub`, `__unm` were checked through the oracle
   but their native bodies were not disassembled; read them the same way.
3. The remaining `Color` colorize float values have no Lua getter; a probe
   would need a native field read or a `SetColorize`/`__mul` differential.

## 27. The RNG class is translated; its oracle is still open

`RNG` is implemented on `feature/97-rng-native-methods`: five native methods
(`GetSeed` `0x0040c3a0`, `SetSeed` `0x007e8fe0`, `RandomInt` `0x007e9020`,
`RandomFloat` `0x007e9080`, `Next` `0x007e90f0`), the callable constructor and
the 16-byte state. The authoritative write-up is
`docs/binding-surface-findings.md` §25. `tests/test_rng.cpp` brings the suite
to 128 cases, 0 failed.

What is **not** established: no RNG numeric fixtures were captured from the
game. The probe mod was installed and the launcher reached
`InstallationData::Validate`, but no `Repentogon/isaac-ng.exe` process started;
`LaunchMode = 0` auto-start did not fire either. The launcher setting and the
probe mod were removed afterwards (the setting is back to 1). RNG remains
static-only until a v1.9.7.17 host is available.

Dead end recorded: do not use the v1.9.7.12 Repentogon `SetSeed` to probe the
clamp path. Its `0x7df450` logs `RNG: Invalid ShiftIdx` for an index above 80
and then reads the table out of bounds; the reference binary clamps to row 80.

Next probes, in order:

1. Start a v1.9.7.17 host and run the RNG probe in
   `/tmp/opencode/isaec-oracle-rng/main.lua`; compare `Next`, `RandomInt` and
   `RandomFloat` streams, and the default seed `0xaa17414f`.
2. Disassemble the remaining Vector metamethods (`__mul`, `__div`, `__sub`,
   `__unm`); only their oracles were checked.
3. Close #97 only when the RNG oracle is captured; the implementation and
   tests are already in the branch.

## 28. The Vector arithmetic metamethods are translated; #100

The five arithmetic metamethods and `__tostring` are now translated from the
reference binary on `feature/100-vector-metamethods` (issue #100):

| Metamethod | Native | Reference behaviour |
| --- | --- | --- |
| `__sub` | `0x00a10480` | component-wise subtraction |
| `__mul` | `0x00a104e0` | scale both components by `other.x` |
| `__div` | `0x00a105a0` | divide both components by `other.x` |
| `__unm` | `0x00a10660` | flip each sign bit |
| `__tostring` | `0x0085e630` | `sprintf(buf, 256, "%g %g", ...)` |

`__mul`/`__div` are **not** component-wise, and the shared closure `0x8a8740`
rejects a number operand: `v * 2`, `2 * v` and `v / 2` are Lua errors in the
reference. The v1.9.7.12 oracle host accepted them and returned component-wise
results; that host divergence is recorded in `docs/binding-surface-findings.md`
§18.3 and the reference binary is authoritative.

`tests/test_vector.cpp` now covers the corrected products, scalar rejection,
sign-bit negation and `__tostring`; the suite is 128 cases, 0 failed. The
authoritative write-up is §18.2/§18.4. The next work is the remaining
`__add`-family metadata or the next class, not a re-probe of these natives.

## 29. The BitSet128 class is translated; #103

`BitSet128` is implemented on `feature/103-bitset128-natives` (issue #103):
two methods (`Get` `0x0085e560`, `Set` `0x0085e5c0`), six metamethods
(`__band` `0x0085e4d0`, `__bor` `0x0085e4f0`, `__bxor` `0x0085e510`,
`__bnot` `0x00592200`, `__eq` `0x0085e530`, `__tostring` `0x0085e490`) and
the callable class table (`BitSet128(low, high)`, native `0x008bc330`).

The payload is four 32-bit words; the existing generated field class already
supplies `l` at offset 0 and `h` at offset 8 as `Int64`. `Get` returns false
for a negative index or an index of 128 or more, `Set` ignores both. The
bitwise operators build a new value; the receiver is never mutated.
`__tostring` is exactly `BitSet128: %016llx%016llx` with the high half
first.

`tests/test_bitset128.cpp` brings the suite to **138 cases, 0 failed**. It
covers every word boundary, the out-of-range paths, set/clear, non-mutation,
equality, the exact text, the constructor halves and the foreign-operand
errors. No game-side oracle is needed: every native here is pure arithmetic
over the payload.

The authoritative write-up is `docs/binding-surface-findings.md` §26. Next
work is the next pure-data class or the list classes, per the roadmap.

---

## 30. REA verification of mode 0x02: MiniZ found, PRNG transcription retracted

Work on `verify/109-prng-rea` (issue #109, documented in
`docs/arch000-format.md` §9) used the DX-Ball/TH04 REA workflow — instructions,
callers, constants, recovered C, independent check — on the shipped
`isaac-ng.exe` (SHA256
`3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b`).

Native chain, all evidence from Ghidra (untrusted target data, cited as
Evidence IDs):

| VA | role | Evidence ID |
|---|---|---|
| `0xa68c50` | mode dispatch | `ev_9734722ed3d254f67bf9738cc450c60c4beb597c8633a43d6a067455d3ed8e20` |
| `0xa89c90` | PRNG buffer wrapper | `ev_4957dbced24eeaf09e969600de5891fbe57209d27da4f2897048a737dda1c670` |
| `0xaa93e0` | PRNG generator | `ev_fe9f7e0135d4ab37b5a0134573e1ce885d317846453c3bc8905acfe4190a3865` |
| `0xaa93eb` | seed-prep bytes | `ev_dd72ecf227305aee7420801d63a464968849b03d5ed1e79714a10fbbeb85f833` |
| `0xaa9420` / `0xaa9425` | multiplier immediates | `ev_f45a036bf54ad8e5388809fdfe279f2481726b8b312bc91c570720e1db193d97` / `ev_ff92aeb65ab4dd4497213617bee2c070fb258db5c9385a3087470008bdbe9446` |
| `0xa694a0` | vtable refill | `ev_c46289808951fff4cdb4f2dbbe0e6884131cf7a3b438e7d31465c38b57c655db` |
| `0xa69090` | chunk refill | `ev_9bb8bfe6a9261ddc23a7a22df21e6a7c1aecce7cab5b1c1a911903a8f4ba21ab` |
| `0xa89f80` | MiniZ wrapper | `ev_f2927f0f8983277f6d9771f90bb46f4ecb4989990d3add4a69fc5477e24c2881` |
| `0xa89d70` | stored-block XOR | `ev_6ec6deefdee9729772e73b4b5f3e026a7da44d6ae54da659a501a9f4d51b460a` |
| `0xa85710` | MiniZ decompressor | `ev_cd61b34462953efeb4a0ae3a963ac5321ee9b8f9e31e996f0a648a34d174436a` |

Findings:

- Mode 0x02 is **MiniZ-compressed chunks**, not a whole-entry PRNG XOR.
  `0xa69090` reads a 32-bit length (`len & 0x7fffffff`, `flag = len >> 31`,
  `len <= 0x7ff`) and calls `0xa89f80` into a 0x400-byte buffer. The stored
  path calls `0xa89d70` for PRNG XOR; the compressed path calls `0xa85710`
  MiniZ with no XOR. This explains why 1406 real entries decoded to noise.
- Retraction: the PRNG multiplier in `src/data/codec.cpp`,
  `tools/isaac-archive.py` and §9.2 was documented as
  `0x4c957f2d5851f42d`; immediate order gives `0x5851f42d4c957f2d`.
- Retraction: seed preparation wrongly shifted the `seed >> 9` term left 8;
  native bytes give `(((seed<<15)^seed)<<8) ^ (seed>>9) ^ seed`.
- Do not patch production code on this verification branch. The MiniZ stage
  and the two constant fixes are tracked in issue #110, opened before any
  implementation work, per the repository rules. No game bytes are committed.

### 30.1 Measured outcome after implementing issue #110

The chunk framing was walked on the installed `repentance.a`, and the results
retract two parts of the reading above:

- The header top bit is **not** a stored flag. Across 1155 decoded chunked
  entries it is set on the final chunk and nowhere else (`only_last = 1155`,
  `other = 0`, `noflag = 0`). Treat it as an end-of-entry marker; the declared
  size already bounds the output.
- `len == 0x400` chunks are **copied verbatim, no XOR**. 203 entries that mix
  `0x400` chunks with DEFLATE chunks decode to PNGs whose chunk CRCs and IDAT
  validate, which a PRNG XOR of those bytes would break.
- Only stored records carry the nine-byte header. Chunked entries begin
  directly with their first four-byte chunk header; the earlier claim that
  every mode 0x02 entry has one was wrong.

Measured split of the 4180 mode 0x02 entries in `repentance.a`: 378 stored
(378 PNG, all valid), 1155 chunked decoded (203 PNG, 859 XML, 20 text, 17
RIFF, 56 other; 203/203 PNGs valid) and 2647 unresolved. The unresolved ones assemble
to the declared size but match no known magic, are not printable text, and
resist 15 seed formulas × 3 seed preparations × 2 multipliers × 5 state
initialisations × 4 output variants, plus bogocrypt1. They are an open third
arm, recorded in `docs/arch000-format.md` §9.5, and the decoder fails them
explicitly rather than returning noise.

Implementation: `ArchiveCodec::decode_chunked` (`src/data/codec.cpp`) with zlib
`inflateInit2(-15)`; stored records still copy at `offset + 9`. The retracted
PRNG class, its fixture generator and `tests/prng_fixtures.inc` are deleted.
Chunk tests use real raw-DEFLATE streams from `tests/zip_fixture.hpp`. The
opt-in test `archive_real_container_decodes_the_chunked_mode_0x02_arm` runs
only when `ISAEC_TBOI_ARCHIVE` is set and reported
`4180 entries, 1533 decoded, 581 PNG, 581 PNG valid, 378 stored PNG`.

Consequence for the PRNG section: `0xaa93e0`/`0xa89d70` remain an unexercised
reading. The stored-block XOR condition in the native wrapper has not been
identified in the data, so production does not XOR anything and no claim in
the docs depends on the PRNG.

## 31. Android packaging: an arm64 debug APK runs the M1 walk room on device

State as of 2026-11-19; install-root routing added 2026-12-17 for #217;
16 KB page alignment recorded 2026-12-19 for #219; post-fix device retest
observed 2026-12-19. This section records what is actually built and was
observed on device; touch controls, pad hardware and the M2 shell are still
absent.

**What exists.** `android/` is a minimal Gradle project (AGP 8.5.2, Gradle 8.7,
compileSdk/targetSdk 34, minSdk 24, `abiFilters arm64-v8a`). Its only activity
is `org.caos.isaec.MainActivity`, which extends SDL2's `SDLActivity` and loads
`SDL2` then `main`. `libmain.so` is built from `src/platform/android_main.cpp`,
which calls the same `isaec_window_main` as the desktop binary.

**Install-root routing (#217).** The entry no longer hardcodes the white-box
slice. At startup it checks candidate roots in order:
`SDL_AndroidGetExternalStoragePath() + "/isaec-install"`, then
`SDL_AndroidGetInternalStoragePath() + "/isaec-install"`. The app-specific
external files dir is typically
`/storage/emulated/0/Android/data/org.caos.isaec/files`, so the conventional
root is `/sdcard/Android/data/org.caos.isaec/files/isaec-install` containing
`resources/packed/{rooms.a,afterbirthp.a,graphics.a,sfx.a}`; no storage
permission is required. Selection picks the first non-absent candidate in
external-to-internal order, so a corrupt-present external install root shadows
a valid internal one and dispatches `walk`. A candidate whose
`resources/packed` exists but is not a directory (including a `stat`/`error_code`
failure) is classified corrupt-present and dispatches `walk`, so the run exits 1
with the typed asset error instead of silently falling back; `slice` is never a
fallback for an existing install. If no candidate has a valid or corrupt-present install, the
missing-install message is logged and the entry falls back to `slice 1280 720`.

Precedence when an install is valid: `<root>/SMOKE` exists dispatches
`smoke <root> <storage_base>/isaec-evidence 1280 720`, where `<storage_base>`
is the base paired with whichever candidate root was selected — the app-specific
external files dir (e.g.
`/sdcard/Android/data/org.caos.isaec/files/isaec-evidence`) or the internal
files dir (`<internal-files>/isaec-evidence`) for an internal install root;
otherwise it
dispatches `walk <root> 0 0 1280 720` (`0 0` = play until closed). Route log
strings are:

- `isaec: SMOKE marker found; running smoke with evidence <dir>`
- `isaec: install root <root> found; running walk`
- `isaec: install root missing; expected <candidate>/resources/packed; running slice fallback`

No game bytes are embedded in the APK; the user supplies the root (e.g.
`adb push <local-install> /sdcard/Android/data/org.caos.isaec/files/isaec-install`,
with a `run-as org.caos.isaec` copy as fallback if adb push to app-specific
storage is blocked).

**16 KB page compatibility (#219).** Android 15+ devices with 16 KB page size
reject ELF shared libraries whose LOAD segments are not aligned to `0x4000`.
Observed on the owner's Motorola Android 17 device (SDK 37, arm64-v8a, 16 KB
pages): the pre-fix APK showed a `PageSizeMismatchDialog` naming `libSDL2.so`
and `libmain.so`, and the owner's `readelf` on #219 measured LOAD segment
`Align 0x1000` for both `lib/arm64-v8a/libmain.so` and `libSDL2.so`. The fix
(branch `fix/219-android-16kb-alignment`, PR #221):

- `CMakeLists.txt`: `add_link_options(-Wl,-z,max-page-size=16384
  -Wl,-z,common-page-size=16384)` inside `if(ANDROID)` **before**
  `FetchContent_MakeAvailable(SDL2)`, so `libSDL2.so` and `libmain.so` inherit
  16 KB LOAD alignment;
- CI `.github/workflows/ci.yml`: mandatory `readelf -lW` LOAD `Align >= 0x4000`
  check for both libraries in `android-arm64` (after Build) and in `android-apk`
  ("Verify APK contents" extracts `lib/arm64-v8a/libmain.so` and `libSDL2.so`
  from the built APK and runs the same check);
- AGP stays 8.5.2 (no downgrade).

During the #217 device test the install root resolved at the internal path
`/data/data/org.caos.isaec/files/isaec-install/resources/packed`; the external
app-specific directory was not readable in that test.

**Post-fix device verification (2026-12-19).** Verified on a Motorola
Signature (Android 17 / SDK 37, arm64-v8a, device serial redacted) with the APK
from green `main` CI run 50452349069 (`main` `6bf9f79`, artifact
`isaec-android-debug`, 4,368,475 bytes, sha256
`91d42eaf4f2c9cb0ad27e861d6a2d3bffd57af959fc5f98caebfd59903900604`), freshly
installed after uninstalling the old differently-signed debug build (the old
internal install root was backed up first and restored). With the install root
at `/data/data/org.caos.isaec/files/isaec-install/resources/packed` holding
`afterbirthp.a`, `graphics.a`, `rooms.a`, `sfx.a`, launching
`org.caos.isaec/.MainActivity` logged
`12-19 04:10:30.377 23015 23078 I SDL/APP : isaec: install root /data/data/org.caos.isaec/files/isaec-install found; running walk`.
No `PageSizeMismatchDialog` or 16 KB alignment error appeared: `dumpsys window`
shows only the `MainActivity` app window focused, and logcat grep for
`PageSizeMismatch|16 KB|16KB|not aligned|IsntCompatible` was empty. The
screenshot `.swarm/device-backup/retest-219.png` (69,986 bytes) shows the M1
room rendered (floor, walls/door openings, player, yellow pickup, health
pips).

**Dependencies.** Both are fetched at configure time, pinned by tag, and built
from source: SDL2 `release-2.32.10` (Android only) and libpng `v1.6.44`
(static, `CMAKE_POSITION_INDEPENDENT_CODE` forced because its objects end up
in `libmain.so`). The NDK sysroot's `libz` is used directly. Nothing host-side
is linked into the target.

**Evidence.** The `android-apk` job builds `:app:assembleDebug`, unzips the
APK, and fails unless `lib/arm64-v8a/libmain.so` and `lib/arm64-v8a/libSDL2.so`
are present, then uploads `isaec-android-debug`. The artifact from run
44482470989 measured 3,653,915 bytes with `libmain.so` 1,321,744,
`libSDL2.so` 2,256,488, and no non-arm64 ABI directory. It is a debug-signed
APK with three dex files; `classes.dex` alone is tiny, the SDL Java classes
land in a later dex, so a size check on `classes.dex` must not be used as a
"Java did not compile" signal (that mistake was made once).

**What is not shown.** The pre-fix APK stopped at the Android 16 KB
`PageSizeMismatchDialog` naming `libSDL2.so` and `libmain.so`; the 2026-12-19
retest above covers the rebuilt APK, the walk route, the missing dialog and
the rendered M1 room. Still unverified: touch controls (#65, not implemented),
the GameSir X5 Lite pad (not specifically tested), rotation, and frame
pacing/heat on device (#66); there is no M2 shell/gameplay expansion, no
archive picker and no storage permission flow. Sideload and push instructions
are in `README.md`.

**CI lesson worth keeping.** The first `android-apk` run failed fetching
`com.google.errorprone:error_prone_annotations:2.3.1` from Maven; a rerun of
the same commit passed unchanged. That is an upstream-registry flake, not a
build defect — check the failing URL before changing the build.

**Maven/Gradle 429 failure mode (#202, fixed 2026-12-15).** Maven Central and
the Gradle plugin portal intermittently answer GitHub-hosted runners with
`HTTP 429 Too Many Requests` while resolving the same artifacts (observed twice
on 2026-12-15: runs 49434543570 and 49217212395, both passing unchanged on
rerun). The `android-apk` job now (a) caches `~/.gradle/caches` keyed on the
Gradle files and (b) runs the build through `tools/gradle-retry.sh`, which
retries up to 4 attempts with exponential backoff **only** when the log
contains `429` / `Too Many Requests`; any other failure exits immediately. The
job's self-test step exercises one forced 429 followed by success each run.
Decision: a red `android-apk` whose log shows a 429 **after** the retries are
exhausted is still infrastructure, not a code defect — do not edit the build
or remove the required context (`AGENTS.md` §6). Rerun `gh run rerun <run-id>
--failed` once; if it fails without a 429, treat it as a real build failure.

## 32. Mode 0x01 LZW ported from the natives; #52

Work on `fix/52-lzw-decoder`
(issue [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52)). The four
natives were re-derived from the Steam `isaac-ng.exe` with REA/Ghidra, not from
the external format description:

| native | role | Evidence |
|---|---|---|
| `0xa850f0` | dictionary init | `ev_2ba7fae00f476b26809b438919f98d5f79ea9ab52bb30d9d99b40a3ff9939edd` |
| `0xa85090` | MSB-first byte-accumulator bit reader | `ev_022dd8441b68bb8c05295291c706d5d4c3ce7141b14d471b0290afe8c337b690` |
| `0xa85020` | prefix-chain emit | `ev_7e10cbc6d1e68acef69eb4da7e34bfa2845aa5793a7b77352d107fc3a0414a99` |
| `0xa85320` | per-chunk decode loop | `ev_8f84fe3f86c05c3868f6e941f6039201a6865ca0993510ef59215363fb12152e` |

`src/data/codec.cpp` now mirrors them: one dictionary per entry, width grown
before each read, reset when `next_code+1 >= 0x1000`, early abort on an
out-of-range code, and a walk bounded by the compressed span. `Archive::decode`
passes `cipher_span(index)` and truncates to the recorded `size`; it no longer
refuses mode 0x01.

`tools/gen_lzw_fixtures.py` regenerates `tests/lzw_fixtures.inc` (6 synthetic
cases, no game bytes committed) from `tools/isaac-archive.py`. The multi-chunk
cases exercise dictionary persistence and the truncate-back step. The suite
went from 145 to 148 cases, 0 failed. A negative control that reset the
dictionary per chunk made three LZW tests fail, so the persistence assertions
are not vacuous.

Real-archive check on the same day: `config.a` 24/24 entries decoded at
exactly their recorded size (first entry begins `<achievements gfxroot="resources/gfx/ui/`),
`fonts.a` 10/10 exact (BMF with `PF Tempesta Seven`), `rooms.a` 12/13 exact.
`rooms.a` entry 7 under-produces (318647 of 382561 bytes), which is now an
explicit error in `Archive::decode` instead of a zero-padded payload. The cause
is not identified.

What this does **not** establish: at the time this section was written the
reimplementation had not been run against the game's own decoder as an oracle.
§33 closes that gap; agreement there is still between the disassembly, the
Python port and the C++ port, since the game's decoder is not callable here.

---

## 33. Game-side oracle for LZW: implemented, run, negative-controlled

[#107](https://github.com/caos-obliquo/tboi-recomp/issues/107) tracked the
missing oracle from §30. It landed on `feature/107-lzw-oracle` and PR #108,
deliberately separate from #52's branch and PR #106 so each piece carried its
own evidence.


The probe is a C++ decode of every entry of a user-supplied real `config.a`
through `Archive::decode`, compared byte-for-byte and by SHA256 with
`tools/isaac-archive.py` on the same archive. Acceptance is all 24 entries
matching, plus a negative control that fails when either per-chunk dictionary
reset or size-as-span is reintroduced. No game bytes may be committed; the
archive path is supplied at run time. The issue body cites the REA/Ghidra
Evidence IDs from §30, so the native side of the claim is auditable without
re-running REA.

Built and run 2026-11-19 against the Steam `config.a`: `tools/check_lzw_oracle.py`
reported `24/24 entries match`, exit 0, sizes and SHA256 prefixes equal entry by
entry. The negative control was run for real: moving `LzwState` inside the chunk
loop (the defect #52 removed) makes the oracle exit 1 with
`entry 0: codec produced 1087 bytes for entry 0, expected 25894`. The control was
then reverted and the positive run repeated. No game bytes are in the tree; the
archive path is an argument.

---

## 34. ANM2 documents parse

[#124](https://github.com/caos-obliquo/tboi-recomp/issues/124) opened the
Phase 1 gate named in the roadmap: no ANM2 loader existed. `isaec::data::
parse_anm2` now reads the dialect into typed data (spritesheets, layers, nulls,
events, per-animation root/layer/null timelines, triggers). Schema, tolerances
and limitations live in [anm2-format.md](anm2-format.md); this entry records the
state and the evidence.

Corpus, measured 2026-11-23 by running `./build/tests/isaec_tests` with
`ISAEC_TBOI_ARCHIVE` set per archive:

| Archive | entries | decoded | PNG (valid) | ANM2 parsed | root+layer frames |
|---|---|---|---|---|---|
| `repentance.a` | 4180 | 1533 | 581 (581) | 833 / 833 | 88147 |
| `afterbirthp.a` | 10367 | 3472 | 971 (971) | 2249 / 2249 | 193801 |
| `afterbirth.a` | 2647 | 1102 | 0 | 1022 / 1022 | 63549 |

The repository suite went from 148 to 159 cases, 0 failed. The real-archive test
now scales its decode floor with the entry count instead of asserting
Repentance's totals, because `afterbirth.a` decodes 1102 of 2647 entries with no
PNGs at all.

Two tolerances are data-driven, not guesses: shipped documents contain
`Name="" FrameNum="0"` placeholders and animations referencing layers the
document does not define. The parser keeps both: blank animations are never
resolved by name, and dangling ids are counted in `Anm2::dangling_references`.
Structural damage is still fatal.

What this did not establish at the time: nothing consumed the data. Playback and
the windowed runner landed in §35.

## 35. ANM2 playback and a real document drawn (#128)

[#128](https://github.com/caos-obliquo/tboi-recomp/issues/128) asked for
playback plus one visible path. `isaec::engine::AnimationPlayer` advances root,
layer and null timelines from each key's `Delay` at `Info@Fps`, holds `Loop`
animations at `FrameNum`, reports `finished()` for non-looping ones, composes
root+track poses (additive position/rotation, multiplicative percent scales and
tint) and delivers `AtFrame` triggers once each, in order, drainable, re-armed on
every wrap. The timing model came from REA/Ghidra on the shipped executable:
the cursor moves monotonically across crossed integer frames and layer/null
cursors accumulate that timeline's `Delay`. That is static decompiler evidence,
not a runtime replay.

`DrawCall` gained rotation, pivot and RGB tint; `SdlRenderer` applies them with
`SDL_RenderCopyExF` and `SDL_SetTextureColorMod`. `isaec_window anm2` opens the
document archive, parses one entry, decodes one PNG (optionally from a second
archive), and draws each layer's cropped pose at the window centre, 4x.

Evidence, run 2026-11-24 under `xvfb-run -a -s "-screen 0 1280x720x24"` with a
fixed 90-frame budget:

```
isaec_window anm2 repentance.a 20 7205 - 90 1280 720 afterbirthp.a
document   entry 20 fps 30 layers 1 nulls 0 animations 1   (Idle, FrameNum 8, loop)
sheet      afterbirthp.a entry 7205, resources/gfx/eraser_tears.png
frames 90   draws 90   presented 90   animation frame 1   triggers 0
```

`repentance.a` resolves 0 of 4180 names, and none of its documents has a
spritesheet that decodes inside the same container, so the sheet must come from
another archive for this install; the lookup is basename-to-`Spritesheet@Path`
only. The run first spent 61.8 s wall and 56.6 s user CPU before its first
frame, which was a container read defect rather than playback: `Archive::open`
copied per character and took 37 s on the 633 MB archive. Fixed under
[#130](https://github.com/caos-obliquo/tboi-recomp/issues/130); see §36.

Not established: the exact seconds-to-frames conversion against the shipped
executable at runtime, and any framebuffer compositing beyond submission order.
Interpolation is implemented (see §37). The suite went from 159 to 173 cases, 0
failed, including a negative control that shows a one-tick key without `Delay`
accumulation reaches the next key when the real timeline does not.

## 36. Archive open: one sized read (#130)

`Archive::open` copied the whole container through `std::istreambuf_iterator`,
one character per iterator increment. On this host that measured 37,316 ms for
`afterbirthp.a` (633,600,463 bytes), which made every large-archive CLI run look
like a hang before the first frame was drawn.

The reader now seeks to the end, sizes the blob once, and issues a single
`read()`. Measured with `ISAEC_TBOI_ARCHIVE=<archive> ./build/tests/isaec_tests`:

| container | bytes | open |
| --- | --- | --- |
| `repentance.a` | 385,003,320 | 155.8 ms |
| `afterbirthp.a` | 633,600,463 | 293.4 ms |

Decode results are unchanged: the same corpus test reports 1533 decoded entries
and 581 valid PNGs for `repentance.a`, 3472 and 971 for `afterbirthp.a`, and
378/598 stored PNGs. The #128 runner now completes its 90-frame budget in
5.2 s wall instead of 61.8 s.

The new opt-in test `archive_real_container_opens_with_one_sized_read` prints
the measured open time and fails above 2000 ms for containers of 64 MiB or
more, so a regression to per-character copying is caught where the corpus is
available. Suite: 170 cases, 0 failed.

## 37. ANM2 interpolation (#135)

Keys marked `Interpolated="true"` were held. They are now blended toward the
next key across the current key's own `Delay`; 50,217 of 77,727 `<Frame>`
elements in the 805 decodable `repentance.a` documents carry the flag, so this
was the common case, not an edge. Interpolated fields are position, pivot,
scale, rotation, tint and colour offsets. Crop, size, `Delay` and visibility
stay on the current key, and a `Delay="1"` key samples only at fraction 0.

The timing rule changed after this section was written: the shipped game
ignores `Info@Fps` and advances one frame per update tick (§38). The 90-frame
runner now reports animation frame 1, not 4. Interpolation itself is unchanged.

The rule is graded **oracle-agreed**: Wofsauge's ANM2 spec, HHHFFei's
`IsaacAnimation2Gif` notes and `anm2ed` agree on current-key-to-next-key
blending with the next key's values as the target. On the artifact used for
§37, REA found the `Interpolated` string at `0xb3cb20` (the newer artifact in
§38 has it at `0xb3db20`), and every reference resolves into `FUN_004100a1`, the
19,723-byte XML parser, which stores the flag without blending; no blending
sampler was located by symbol (the PDB carries no names). An earlier note here
called `FUN_00409fd0` an assert thunk; that was wrong — §38 identifies it as
`Animation::AdvancePosition`. Easing strings are treated as non-interpolated.

Tests: midpoint 25 at frame 4 of an 8-tick key, 87.5 at frame 7, exact `x=100`
on the next key, a `false` key holding, crop not blended, and interpolation
restarting at 0 after a loop. Suite: 173 cases, 0 failed. The runner's frame
index changed with §38 (4 to 1); the interpolation values themselves are
unchanged.

## 38. ANM2 timing: the shipped game ignores `Info@Fps` (#138)

The playback implementation converted wall-clock seconds with the document's
`Info@Fps`. That rule is not the shipped game's rule. `tools/probe_anm2_fps.py`,
run against the current Steam binary (sha256
`c8337b957b7805aee1eac0c49cc7a8ea7ba2e195c7f84a0ab41051406df9426a`; different
from the older artifact used in §37), shows:

- No `Info` element and no `Fps` attribute name is read by the ANM2 parser. The
  file has zero NUL-terminated `Fps` tokens; the only `fps` bytes are the
  controller name `Horipad 4 FPS`. Twelve `Info` tokens exist elsewhere in
  `.rdata`, none referenced by the parser.
- The single frame advance is `addss xmm0,[eax+0x104]` at `0x0040a32e` inside
  `Animation::Update` (`0x0040a300`). The same body compares against `FrameNum`
  (`+0x30`) and branches on `Loop` (`+0x34`).
- The advance field is written only as the literal `1.0f`, at `0x004093ae` and
  two unrelated class constructors. Nothing derives it from an FPS value.

The engine now exposes `AnimationPlayer::update_ticks(n)` and advances one frame
per tick. `update(seconds)` converts at `kGameTicksPerSecond = 60` and carries
the remainder. The 60 Hz rate is an assumption; static analysis proves the rule
but not the tick rate. The runtime arm — a user-supplied `Sprite:GetFrame()`
trace against wall-clock time — is still open on #138. No parity claim is made.

Evidence and addresses are in
[binding-surface-findings.md §27](binding-surface-findings.md). Tests changed
from `update(0.1f)` at fps 10 to `update_ticks(1)`; the suite remains 173 cases,
0 failed. The 90-frame runner now reports `animation frame 1`, not 4; frames,
draws and presented remain 90/90/90 over ~1.5 s.

**Not established:** ticks per second, per-entity update ordering, and any
caller that advances an animation more or less than once per game tick.

## 39. ANM2 layers composite into an engine framebuffer (#139)

Before this, `isaec_window anm2` submitted every layer straight to SDL and the
final pixels were whatever the backend's blend produced. A test could count
submissions but could not assert the frame.

`engine::Framebuffer` (`include/isaec/engine/framebuffer.hpp`,
`src/engine/framebuffer.cpp`) is a top-left-origin RGBA8 software target with:

- `resize`/`clear` and a borrowed `RgbaView` source;
- source-over with per-call multiplicative RGB tint and clamped alpha;
- nearest-neighbour sampling, integer scale clamped to 64, zero or non-finite
  transforms drawing nothing;
- pivot at destination `(x, y)` and pivot coordinates relative to the `src`
  rect, matching `DrawCall`'s contract;
- clockwise rotation in degrees, verified at 90 degrees;
- clipping against the source rect and every target edge, no out-of-bounds
  writes; later calls cover earlier ones.

`Renderer` gained `update_texture(handle, w, h, rgba, byte_count)`: it replaces
pixels in place and keeps the handle valid, so animation frames do not churn
textures. `SdlRenderer` uses `SDL_UpdateTexture`; `NullRenderer` validates the
handle and size and retains nothing. The method is pure virtual, so both
backends (and therefore Android, which uses `SdlRenderer`) were updated
together.

The runner now clears the framebuffer each frame, composites every eligible
layer against the decoded sheet, calls `update_texture` once, submits one
full-viewport quad and presents. It reports `framebuffer <w> x <h>` while
running and `composited <n>` at the end; `draws` now counts the one presentation
quad, not the layers.

Tests: `tests/test_framebuffer.cpp` adds clear/resize/reset, later-call order,
tint, alpha, transparent call, nearest scale, pivot placement, 90-degree
clockwise rotation, all-edge clipping, source-rect selection, and corrupt
transform rejection. Suite: 185 cases, 0 failed (baseline 173 plus 12).

Evidence command (same archives as §35/§38):

```
xvfb-run -a -s '-screen 0 1280x720x24' build/isaec_window anm2 \
  <repentance.a> 20 7205 - 90 1280 720 <afterbirthp.a>
```

Result: `frames 90`, `composited 90`, `draws 90`, `presented 90`,
`triggers 0`, `textures 0 live`, elapsed 1.606 s, animation frame 7. The frame
index comes from wall-clock `dt`, so it moves with elapsed time; §38's
`animation frame 1` was the same rule at 1.507 s and is not a golden value.

**Not established:** pixel parity with the game's renderer. Bilinear filtering,
palette application, shaders and GPU-specific rounding are unmodelled; the
framebuffer defines this engine's output, it does not reproduce Nicalis' output.
The runtime tick-rate question from §38 is unchanged.

## 40. Renderer blend modes and the first pixel-level backend test (#5)

`Renderer` could already draw a textured quad (the SDL2 slice), but nothing
measured a pixel and `DrawCall` had no blend mode, so "the backend supports what
the game draws" was an assertion about code rather than about output.

`engine::BlendMode` is now part of `DrawCall`:

| mode | definition | SDL2 |
|---|---|---|
| `alpha` (default) | source-over; `out_a = sa + da(1-sa)` | `SDL_BLENDMODE_BLEND` |
| `additive` | `out_c = min(1, sc*sa + dc)`; `out_a = min(1, sa+da)` | `SDL_BLENDMODE_ADD` |
| `multiply` | `out_c = sc*dc`, destination alpha retained | `SDL_BLENDMODE_MOD` |

`multiply` deliberately ignores source alpha and the call's alpha, matching
`SDL_BLENDMODE_MOD` and `glBlendFunc(GL_DST_COLOR, GL_ZERO)`. That is a surface
operation, not alpha-weighted darkening; defining it that way is what lets the
software compositor and the SDL backend agree instead of each inventing a
variant. `Framebuffer::composite` implements all three, so a caller that
composites itself and a caller that draws directly through a backend get the
same result. `SdlRenderer::submit` sets the blend mode per draw (one texture can
be additive in one call and normal in the next).

The backend gained `read_pixels(std::vector<u8>&)`, valid between `submit` and
`present`. It exists so a test can assert the frame instead of trusting a
counter, and it is also the natural basis for a future screenshot path.

`tests/test_sdl_renderer.cpp` forces `SDL_VIDEODRIVER=dummy` and covers:

- a textured quad at a destination offset with 2x scale;
- alpha at 0.5 over the opaque black clear (`128,128,128`);
- additive red then green producing yellow;
- multiply by mid grey over white producing `128,128,128`;
- `destroy_texture` twice, plus negative and out-of-range handles, with live
  count intact, dead-slot draws dropped before SDL, and no handle reuse;
- `update_texture` keeping the handle while replacing pixels, refusing a size
  mismatch and a short buffer;
- an uninitialized renderer reading nothing and treating calls as inert.

`tests/test_null_renderer.cpp` covers the headless backend's lifecycle: rejected
uploads, update/handle validation, double destroy, draw/present counters,
shutdown dropping textures. The null backend previously had no test at all.

Verification: `./build/tests/isaec_tests` reports **206 cases, 0 failed** in
this checkout. A fresh Debug build at `/tmp/opencode/isaec-asan-issue5`, configured
with `-fsanitize=address,undefined -fno-omit-frame-pointer`, also reports **206
cases, 0 failed**. The historical CI sanitizer run passed CTest 1/1, but its log
does not print the internal case count; the earlier claim of 201 CI cases is
unsupported and should not be repeated.

CI previously installed only `libpng-dev`, so `ISAEC_SDL_FOUND` was false on
Linux and `isaec_window` was never compiled there; a change could break the
windowed backend and every job would stay green. `ci.yml` now installs
`libsdl2-dev` in the build, warnings and sanitizer jobs, which is what makes the
ASan/UBSan acceptance real.

**Not established:** which blend mode the shipping game selects per draw. The
three modes are the engine's defined vocabulary, not a recovered game rule.
Static string/xref inspection of the installed binary found `glBlendFunc`
references in epoxy lazy-resolution stubs, not proven application draw sites;
Kuna also found no direct call xrefs to that resolver stub. The previous direct
callsite probe is therefore not yet operational. Next probe: establish the
application's computed/dynamic path through epoxy dispatch, then identify actual
per-draw calls and recover their factors. Do not infer factors from resolver
setup or unresolved GL table targets. Also still unmodelled: bilinear filtering,
palettes, shaders, GPU rounding, and the vsync gate (#66).

## 41. The ANM2 runner binds every spritesheet by resource hash (#145)

The runner used to compare the one CLI PNG entry against the document's sheet
paths by base name, case-sensitively. A shipped player document names
`characters/costumes/Character_001_Isaac.png` while the archive entry is
`characters/costumes/character_001_isaac.png`, so the sheet went unresolved; the
runner then drew ghost layers against the Isaac sheet and produced a garbled
sprite.

`run_anm2` now resolves each `Anm2Spritesheet` independently:

- candidate paths are the path as written, the document's own directory plus
  that path, `resources/gfx/` plus it, and `resources/` plus it;
- `resource_name_hash` folds ASCII case, so the lookup does not depend on the
  name manifest (which resolves only part of an archive);
- the sheet archive is searched first, then the document archive;
- every resolved sheet is decoded once into `sheet_images[sheet.id]`, and each
  layer composites against its own sheet; the legacy CLI entry remains the
  fallback for a sheet that cannot be resolved or decoded.

Evidence with the shipped archives:

```
isaec_window anm2 <afterbirthp.a> 99 302 WalkDown 300 1280 720 <graphics.a>
sheet      id 0 384 x 320 characters/costumes/Character_001_Isaac.png
sheet      id 1 192 x 64 Characters/costumes/ghost.png
```

The body composites to a 72x66 non-black box at 4x. `big_isaac.anm2`
(`afterbirthp.a` entry 4717) resolves its costume sheet (384x320) but its
`big_isaac.png` is entry 4718, an undecodable mode 0x02 stream (`chunk stream
truncated or not DEFLATE`), so that document is still limited by the MiniZ gap
(#110).

**Not established:** a complete Isaac. The WalkDown timeline in the player
document has no head frames, and head/body assembly across documents is game
logic the runner does not model. Multi-sheet binding is the behaviour that
changed here; suite 185 cases, 0 failed.

## 42. Player pose spans body and head animations (#148)

The shipped player document (`resources/gfx/001.000_player.anm2`) splits one
pose across sibling animations: `WalkDown` animates layers 0-3 (body, `body0`,
`body1`, `glow`) and declares layers 4-10 visible with no frame, while
`HeadDown` supplies the frames for those head layers. The runner played one
animation, so a real capture showed a headless body (bbox 72x66).

`isaec_window anm2` now treats `Head<direction>` as a second layer track when the
requested animation starts with `Walk`: it looks for an exact sibling animation
name, runs a second `AnimationPlayer` over the same document, advances it with
the same `dt`, and discards its triggers. Per layer, the body pose wins when it
has a visible, non-empty crop; otherwise the head pose is used if it has one.
Documents with no sibling keep the previous single-track behaviour.

Evidence (Xvfb :98, software renderer, `-fbdir` capture):

```
isaec_window anm2 .../afterbirthp.a 99 302 WalkDown 300 1280 720 .../graphics.a
```

prints `animation WalkDown` + `head HeadDown (second layer track)` and two
sheets (384x320 body costume, 192x64 ghost), and the captured frame has a
non-black bbox of 112x138 (was 72x66) at +584+244: the head with face renders
above the body. Suite: 185 cases, 0 failed.

**Not established:** this is a runner convenience, not the game's composition
rule. The game composes body, head and costume layers through runtime checks the
runner does not model (for example, head layers hidden by an active costume, or
animations other than `Walk*`). `big_isaac` still cannot render because its
`big_isaac.png` sheet is entry 4718 and fails the unresolved mode 0x02 arm
(#110).

## 43. The player walks with the keyboard (#152)

`isaec_window play` is the first route where a real game animation responds to
input. It takes the same arguments as `anm2` and adds keyboard control:

```
isaec_window play <archive> <anm2-entry> <png-entry> [animation] [frames] [w] [h] [sheet-archive]
```

The initial animation defaults to `WalkDown`; `frames 0` means play until Esc.
Arrows/WASD choose the direction (vertical wins when both axes are held),
`Walk<direction>` and the sibling `Head<direction>` track are played together,
and the composed character pans at 220 px/s, clamped to 40% of the viewport.
With no key held the route asks for `Idle<direction>`; the shipped player
document has no `Idle*` animations, so it keeps the walk direction and sets an
`idle_fallback` flag so the request is not retried every frame. The loop was
already paced by the fixed 16666 us sleep, so the route is 60 Hz without a new
pacing path.

Evidence (Xvfb :98, software renderer, XTest holding `d` for 900 ms):

```
play afterbirthp.a 99 302 WalkDown 360 1280 720 graphics.a
mode       playable: arrows/WASD move, Esc quits, fixed 60 Hz
direction  WalkDown
direction  WalkRight      (key press)
direction  WalkRight      (release -> Walk fallback, IdleRight absent)
frames     360
playing    WalkRight
elapsed    6.045 s
```

Capture `/tmp/opencode/play-input.png` shows Isaac facing right, head and body
together, right of centre. The ANM2 route is unchanged.

**Not established:** this is a runner convenience, not the game's player
controller. There is no room, collision, camera, entity list, gamepad input,
costume hiding or non-walk state machine; movement is a window-space pan, not
world coordinates. Tile/room ownership is the next vertical-slice step.

## 44. The playable route has a room with walls (#154)

`isaec_window play` panned Isaac in an empty window. It now draws a plain room
behind him and clamps his centre to the interior, so the next stage of the
vertical slice has a boundary to move inside.

The room is white-box, matching the `slice` geometry: 70% x 65% of the viewport,
centred, with a 16 px wall. The compositor clamps scale to 64, so the fills use a
64x64 white tile rather than a 1x1 pixel; floor is RGB 36/36/44, walls
150/150/160. The player's centre is clamped to the interior inset by the wall
plus 72 px (enough for the ~112x138 sprite at 4x zoom), with the window-space pan
converted from those room bounds. The summary now prints `position <x>, <y>
(room px)`; `anm2` is unchanged.

Evidence (Xvfb :98, software renderer, XTest):

```
play afterbirthp.a 99 302 WalkDown 400 1280 720 graphics.a
room       896 x 467 at 192, 126, wall 16
direction  WalkDown
direction  WalkRight
position   856, 233 (room px)   [margin 24 build]
```

With the final 72 px margin, holding `d` stops at `position 808, 233 (room px)`,
i.e. 72 px from the inner wall edge; capture `/tmp/opencode/play-room.png` shows
Isaac fully inside the room at the right wall. Suite 185 cases, 0 failed.

**Not established:** the room is not a game stage. There is no tile data, door,
obstacle, camera, entity collision, or room coordinate system from the game;
the sprite's centre is clamped, not its bounds against geometry. Real stage
layouts need the ARCH000 room path.

## 45. Packed STB room lists parse and draw (#156)

`resources/packed/rooms.a` is mode `0x01` (LZW) and holds 13 entries, one per
stage list, in filelist order (special rooms, basement, cellar, burning
basement, caves, catacombs, flooded caves, depths, womb, utero, scarred womb,
blue womb, final). No room XML exists in any shipped archive; the payload is
the binary STB room format.

Layout for this build (Rebirth/Repentance variant, from Basement Renovator's
`roomconvert.py` as an external reference — credited in
`docs/reimplementation-references.md`, nothing vendored):

- header: `u32 room_count`;
- room: `u32 type`, `u32 variant`, `u8 difficulty`, `u16 name_len`, name bytes,
  `f32 weight`;
- dimensions: `u8 width-2`, `u8 height-2` (so a 15x9 room stores 13x7);
- `u8 door_count`, `u16 spawn_count`;
- door: `s16 x-1`, `s16 y-1`, `u8 exists`;
- spawn: `s16 x-1`, `s16 y-1`, `u8 entity_count`, then per entity
  `u16 type`, `u16 variant`, `u16 subtype`, `f32 weight`.

This variant has no shape field and no u32 subtype; the older notes' layout
does not fit `rooms.a`.

`isaec::data::parse_rooms` (`include/isaec/data/rooms.hpp`,
`src/data/rooms.cpp`) is bounds-checked and rejects short, implausible or
truncated input without leaving partial rooms. Parsing every entry to exact
byte consumption: 492, 572, 570, 528, 528, 506, 504, 503, 503, 239, 186, 95 and
88 rooms; all exact except entry 7 (depths), whose decoded payload is 318,647
bytes against a declared 382,561, so only 443 of its 503 rooms are readable.

`isaec_window room <rooms.a> <entry> <index> [frames] [width] [height]` prints
the room's name/type/variant/difficulty/grid and draws floor, walls, door
openings and spawn markers on the 64x64 white tile. Evidence (entry 1, room 0,
Xvfb :98 software): `rooms entry 1, 572 rooms, showing index 0`, room type 0
variant 0 difficulty 1, 15x9, 4 doors, 0 spawns, cell 64 px; capture shows the
15x9 floor plan with four door gaps.

Tests: `tests/test_rooms.cpp`, 5 cases (one full room, empty list, implausible
counts, truncation at every structural boundary, name past entry). Suite: 190
cases, 0 failed.

**Not established:** tiles, props, entity types, room transitions, and the
truncated depths list. The route draws a floor plan, not a playable stage, and
does not join the `play` route yet.

## 46. An injected Audio interface, with null and SDL2 backends (#64)

Before this section a grep for `audio` across `src/`, `include/` and `tests/`
returned zero hits: the engine could draw a frame but could not make a sound.
Issue #64 asked for the same shape of work the renderer already has — an
interface, a call-counting null backend for CI, and one real backend — because
a reimplementation without sound is not a working game.

`isaec::engine::Audio` is that interface. `Engine` takes it by reference
alongside `Renderer` and `Clock` and never creates one;
`Engine::start()` initializes it at `EngineConfig::audio_sample_rate`
(48 kHz default) and a failure is non-fatal, so a headless CI run and a phone
with a busy audio device both still tick. The header documents the contract
rather than leaving it to each backend:

- output is interleaved stereo signed 16-bit, native-endian;
- 16 concurrent voices, and a 17th `play()` is **refused** (`-1`) instead of
  stealing the oldest — a dropped-one-shot bug is harder to notice than a
  refusal a caller can log;
- volume is linear and clamped to `[0, 1]`, with NaN treated as silence; there
  is deliberately no equal-power curve until one is measured from the game;
- sound handles are never reused; channel slots are reused after `stop()`;
- `create_sound` copies the PCM, a looping voice runs until stopped, and
  destroying a sound stops its voices.

`engine::AudioMixer` is platform-free and deterministic, so the mixing rules are
tested without a device. `NullAudio` counts uploads, plays, refusals, stops and
shutdowns while holding no device. `SdlAudio` owns one mixer, copies clips into
its own storage, and runs the same `pull()` path from SDL's audio callback; it
refuses to open a device whose obtained format, rate or channel count differs
from the requested one, and refuses a clip whose sample rate differs from its
output (no resampler yet). SDL types stay as opaque `void*` in the header, as in
`SdlRenderer`.

`ISAEC_WITH_AUDIO` (default ON) turns the SDL backend on only where SDL2 was
found; `ISAEC_AUDIO_FOUND` gates the source, the `ISAEC_AUDIO` define and the
tests. Off is a supported configuration, not a broken one.

Verified in this session (commands run in the branch's worktree):

- `cmake --build build -j2 --target isaec_tests isaec_headless isaec_window` —
  exit 0; `./build/tests/isaec_tests` — **232 cases, 0 failed** (this branch is
  rebased onto `main` after #144, which is why the count moved from the 216 the
  first push reported).
- `./build/isaec_headless <install> 20` — prints `audio null 48000 Hz 2 ch`,
  20 frames, `sounds 0 created, 0 played, 0 refused`.
- `./build/isaec_window tone 0.3 440` — prints `audio sdl2 48000 Hz 2 ch`,
  `sound 1, channel 0`, `callback 13312 frames`: the real SDL callback consumed
  the generated sine for 0.3 s.
- `SDL_AUDIODRIVER=dummy` in `tests/test_sdl_audio.cpp` asserts both the exact
  pulled samples and that the device callback advances.
- `-fsanitize=address,undefined` build — same **232 cases, 0 failed**, no
  diagnostics.
- `-DISAEC_WITH_AUDIO=OFF` build — all targets build, **224 cases, 0 failed**,
  and `isaec_window` links no audio object.

**Not established:** no game `sfx`/music call is hooked — that needed the Lua
binding layer and was the next milestone then; no archive music streaming; no
resampler; and the game's own channel count, volume curve and overflow policy
have not been measured, so the 16-voice refusal rule is this engine's decision,
not a recovered one. No game audio is used by any test: the sine is generated in
memory.

## 47. Metamethods are a first-class binding member (#35)

The generated spec had carried 76 metamethods since it was first written, and
nothing registered them: `ClassSpec` had methods and properties only, so
`tools/gen-api-spec.py` parsed the list and dropped it before emitting the C++
header. A class's `__len`, `__add` or `__call` therefore existed as a fact in
`bindings/isaac-api-spec.json` and as nothing at all at runtime.

`Binding` now treats a metamethod as its own member kind. Unlike a method, which
lives inside the class's `__index` table, a metamethod is a top-level key on the
class table itself, because that table *is* the instance metatable.
`register_metamethod(cls, key, fn)` installs it there, `resolve_metamethod`
walks the `__parent` chain the same way `resolve` does, and re-registering a key
replaces its function instead of appending a duplicate. Without Lua every call
is a validated no-op, so the core stays testable and linkable on hosts with no
interpreter, exactly like methods and properties.

`MetamethodSpec` carries the name and the shape-census `argc`/`returns`, and
`apply()` registers each one behind `not_implemented_trampoline()`, records it
in the trampoline table, and — with Lua attached — swaps in the raising closure
that names the class and key. A script that indexes or calls an unimplemented
metamethod now fails loudly instead of seeing `nil`.

Measured on this branch:

- `python3 tools/gen-api-spec.py` — `generated 64 classes / 3 namespaces /
  1003 methods / 461 properties / 76 metamethods`; `bindings/isaac-api-spec.json`
  is byte-identical to before (the JSON always carried them), and the generated
  header now emits them.
- `./build/tests/isaec_tests` — **236 cases, 0 failed** (232 before, plus
  `binding_registers_metamethods`,
  `binding_metamethods_resolve_through_the_parent_chain`,
  `binding_installs_metamethods_on_the_class_table` and
  `spec_installs_a_raising_metamethod_on_the_class_table`).
- The two spec cases assert the applied surface is 1540 members
  (1003 + 461 + 76) and that the trampoline table's last entry is the last
  metamethod in spec order, `intValues:__len`.
- The Lua case registers `Foo.__len`, sets that class table as a plain table's
  metatable, and asserts `#foo` returns the value the C function pushed. A
  second case applies a one-class spec and asserts `#foo` raises
  `Foo:__len is not implemented`.

**Not established:** the 76 spec metamethods are registered but still stubs.
Seventeen of them have hand-written native implementations (6 `Vector`,
6 `BitSet128`, 5 `RNG`-adjacent) and those classes still install their own
metatables directly in `*_lua.cpp` instead of going through `Binding`; moving
them onto `register_metamethod` is a separate change. No game metamethod
semantics were recovered here — only the wiring from spec to runtime.

## 48. The changelog is accumulated on one catch-up branch (#172)

`version.yml` used to open a `chore(release): record PR #N` PR for every merge,
using `secrets.GITHUB_TOKEN`. GitHub does not start workflow runs from events
caused by that token, so those PRs were born with **zero check runs** and could
never satisfy the 10 required contexts. Twenty-six were open, twenty-five with no
checks, the oldest from PR #96; the only ones that ever merged did so through the
admin bypass. Issue #90 recorded the same failure and fixed it once by hand.

**The dispatch workaround was measured and does not work.** Dispatching CI by
hand on `release/pr-151` put all ten check runs on the branch head SHA
`4c196827491d2239a3054193b078269386d291a1` (`gh api .../commits/<sha>/check-runs`
→ `total_count: 10`, every required name present, all `SUCCESS`; run
`48710917864`). Yet the PR's GraphQL `statusCheckRollup` stayed **null** and
`mergeStateStatus` stayed **BLOCKED** with `mergeable: MERGEABLE`. A
`workflow_dispatch` run is not associated with the pull request, so it cannot
satisfy branch protection. The earlier claim in this section — that the
dispatched runs would count — was wrong and is retracted here.

The replacement is the pattern the project had already used twice by hand
(#81 recorded eight merges as 0.1.12; #87 recorded three as 0.1.15), automated:

- `tools/release.py record-missing` lists merged PRs, skips the already-recorded
  ones (any `### Merged: [#N]` line), skips `chore(release)` titles, and takes
  everything merged after the **newest recorded merge**. It bumps the patch
  **once** and writes one `## [x.y.z]` section with one full block per PR, using
  the same `compose_pr_block` the per-PR path already used.
- `version.yml` runs it on `main`, force-pushes the result to the single
  long-lived branch `release/changelog`, and opens — or refreshes the body of —
  the one open PR for that branch. Skipping is unchanged: `chore(release)`
  titles and `release/*` heads are not recorded.
- Merging that PR is the only manual step. It is still token-authored, so it
  arrives checkless; admin-merge it, or close and reopen it with a personal
  token (`gh pr close release/changelog && gh pr reopen release/changelog`),
  which is not a token-authored event and therefore starts `ci.yml` normally.

Measured before opening the PR, on a copy of the tree so the branch itself stays
clean:

- `python3 tools/release.py record-missing --summary /tmp/.../summary.json` →
  `0.1.17 -> 0.1.18   (26 PRs: #95, #98, #101, #104, #112, #113, #114, #118,
  #106, #108, #122, #127, #131, #133, #136, #140, #141, #146, #159, #153, #155,
  #157, #164, #167, #165, #151)` and `release.py check` → `changelog ok for
  0.1.18`.
- `bump-notes --pr 91` on a second copy reproduces the existing 0.1.17 block
  except for live issue state (`#52`, `#64`, `#89`, `#90` have since closed), so
  the `compose_pr_block` split did not change the per-PR output.
- Both `run:` scripts pass `bash -n` after YAML extraction; the workflow parses
  as YAML.

That prediction was then tested on the real workflow, and both halves held:

- Merging the change triggered run `48910924306`; the record job succeeded and
  opened **PR #175** on `release/changelog` carrying `VERSION 0.1.18` and **28**
  blocks — the 26 above plus #170 and #173. 42 blocks file-wide, so nothing was
  recorded twice.
- The close/reopen path was measured rather than assumed: `gh pr close 175 &&
  gh pr reopen 175` started run `48911085153`, all ten required contexts passed,
  and #175 merged as `f2226b5`.
- The catch-up merge itself did not record anything: its run `48911082741` shows
  the record job `skipping`, which is the `chore(release)` guard working.
- All 27 orphan release PRs were closed as superseded; none remain open.

**Still not established:** the regeneration step after an *unrelated* merge has
not been watched (the first run covers creation, not refresh), and the
admin-merge route was not exercised because close/reopen worked.

## 49. A raising closure carries its own names again (#176)

`apply()` swaps every stubbed member for a closure that raises
`isaec: Class:Member is not implemented`, so a script touching an unimplemented
binding fails loudly. Those closures did not carry their own identity: the
class and member names were written into two fixed registry slots
(`__isaec_binding_class`, `__isaec_binding_method`) that each installation
overwrote, and the closure read them back at call time. Every raising stub in a
spec therefore reported the **last** member installed, which is why a large spec
could blame a class the script never touched.

The new two-class test captured it before the fix. It registers `First` with a
method and a `__len`, and `Second` with a method, a property and its own
`__len` (so the last-installed member is `Second:OnlyProp`), then asks the
`First` class table through Lua:

- before: `first:OnlyMethod()` raised `isaec: Second:__len is not implemented`;
- after: it raises `isaec: First:OnlyMethod is not implemented`, and `#first`
  raises `isaec: First:__len is not implemented`.

`install_raising` now pushes both names as upvalues and uses
`lua_pushcclosure(..., 2)`, so each closure owns its identity and the registry
slots are gone. The property closure is installed but deliberately not probed:
a plain table instance resolves a missing key through `__index` and never
reaches `__propget`, which only the value-class dispatcher uses — that path is
still uncovered by a test and belongs to the metamethod-consolidation work on
[#35](https://github.com/caos-obliquo/tboi-recomp/issues/35).

Measured on this branch:

- `./build/tests/isaec_tests` — **237 cases, 0 failed** (236 before, the case
  above is the only addition). Reverting `src/api/registry.cpp` alone makes that
  case fail and the other 236 pass, so the test fails for the stated reason.
- `-DISAEC_WITH_AUDIO=OFF` build — **229 cases, 0 failed**.
- README progress numbers that had drifted are corrected in the same commit:
  the audio row said 232/224 and now says 237/229, the renderer row said 206
  and the layout note said 159; the suite is 237 with this change.

**Not established:** the dual-table split found while reviewing #35 is separate
and unchanged — `Binding::register_class` stores its class table at
`LUA_REGISTRYINDEX[name]`, while value-class instances take their metatable from
the `__isaec_value_metatables` registry table, so a spec metamethod registered
through `Binding` still never dispatches for a value-class instance. That is
recorded on [#35](https://github.com/caos-obliquo/tboi-recomp/issues/35) rather
than fixed here.
## 50. Mode 0x02: the stored arm is the unresolved arm (#110)

The mode 0x02 reader was read end to end and the contradiction that stopped
#110 is now resolved — in the direction that removes work, not adds it. The
measured detail lives in `docs/arch000-format.md` §9.7-§9.9; this is the state a
next session needs.

- **The stored arm never touches a payload we already decode.** Across the 1155
  entries that decode today, the number containing a `0x400` chunk is **zero**;
  all **2647** entries that fail contain at least one. So §9.0's claim that 203
  PNGs mix `0x400` chunks with DEFLATE chunks is retracted: those PNGs are
  compressed-only.
- The stored arm is selected when a chunk is not final and its length equals the
  1024-byte destination; the native code copies it and then XORs it with a
  table-refilled stream (`0xaaae30`, refilled by `0xaca520` after 256 dwords).
- Compressed mode-2 chunks use a standard zlib inflater (`0xaa6890`), which is
  what `decode_chunked` already does. **No bespoke MiniZ port is needed**, so the
  implementation half of #110 is already satisfied on `main`.
- The PRNG transcription was corrected: the real 64-bit LCG is at `0xaca460`
  (multiplier `0x5851f42d4c957f2d`, addend `0x7f`), not at `0xaa93e0` as §9.0
  had it. The transcribed stream was tested on `repentance.a` entries 531/532
  with seven seed candidates and a head-magic scan over 1818 entries; every
  result stayed random (printable ratio 0.371-0.398, zero ratio 0.003-0.005, no
  PNG/XML/RIFF/Ogg magic). The framing, destination size and special-hash
  seeding are confirmed; the keystream is not.

**Not established:** whether the in-memory `[entry+8]` equals the on-disk
`specialHash` field, whether the stream index/refill ordering still differs, or
whether the third arm's plaintext is itself binary or compressed. The next probe
with signal is to break at `0xaab040` in a running game and dump the PRNG object
plus the entry header for one failing entry — not another seed search. Until
that runs, the production decoder keeps failing these entries explicitly rather
than returning noise.

PR #147 carried this material but was branched before the handoff grew; it is
superseded by this section.

## 51. One metamethod path, one metatable per value class (#178)

#170 wired the spec's 76 metamethods into `Binding`, but a registered metamethod
could never run for a value class. `Binding::register_class` keeps the class
table at `LUA_REGISTRYINDEX[class]`; `ValueClass` creates a *second* table in
`__isaec_value_metatables` and makes that the instance metatable. Methods and
properties still worked because one `__index` function on the instance metatable
reads the class table's `__propget`/`__index`. Lua dispatches operators from the
instance metatable only, so `__len` on the class table was unreachable — `#v`
returned 0 instead of raising.

`Binding` remains the source of truth. `register_metamethod` now writes the class
table and calls `set_value_metamethod`, which mirrors the key onto the instance
metatable when one exists; `push_class_metatable` copies the class table's
metamethods when it creates that metatable, so a registration that happens before
the class is installed is picked up later. `apply()` also copies the raising
closure it installs, so an unimplemented operator fails through Lua's dispatch
rather than returning a no-op. `__gc` is the exception: it stays the harmless
`not_implemented_trampoline` on the class table, because the collector invokes
whatever the instance metatable holds and a raise there happens inside a
collection.

The 17 native metamethods now register through the same call instead of writing
their own metatable by hand: Vector `__add,__sub,__mul,__div,__unm,__tostring`,
BitSet128 `__band,__bor,__bxor,__bnot,__eq,__tostring`, Color `__mul`. The
`__call` constructor stays where it was — on a table used as the *class table's*
metatable — because it makes the class callable, not its instances.

Measured on this branch:

- `./build/tests/isaec_tests` — **239 cases, 0 failed** (237 before).
- `-DISAEC_WITH_AUDIO=OFF` — **231 cases, 0 failed**.
- `-fsanitize=address,undefined` — **239 cases, 0 failed**, no diagnostics.
- New case `spec_metamethods_reach_value_class_instances`: a one-class spec puts
  a raising `__len` on `Vector`, a real `ValueClass` instance is created, and
  `#v` raises `Vector:__len is not implemented`. Removing the copy makes it
  return a number instead, which is the captured pre-fix behaviour.
- New case `spec_gc_stub_does_not_raise_from_the_collector`: after applying a
  spec with only `__gc`, invoking the class table's `__gc` directly returns
  normally, and collecting an instance does not raise. Skipping the raising swap
  for `__gc` makes the direct call fail, so the control isolates the skip.

**Not established:** only Vector, BitSet128 and Color instances were exercised
through Lua here; the other value classes keep their existing hand-installed
pieces. Whether the shipping game's metatables are one table or two is not
measured — this makes our two agree, which is what the engine needs, not a claim
about the original's layout. The 49 `__gc` entries in the spec are still stubs;
no class has a real finalizer.

## 52. Build trees are untracked and the index is guarded (#180)

`build-input/` and `build-noaudio/` were committed to `main` — 351 paths, ~57 MB
— and every fresh worktree inherited a `CMakeCache.txt` pointing at somebody
else's directory, so configuring the same build directory failed with

    The current CMakeCache.txt directory ... is different than the directory
    /home/.../fix/176-raising-closure-names where CMakeCache.txt was created

`build-input/` arrived in `387d510` (#106), `build-noaudio/` in `81e0773`
(#177, from a `git add -A`). The ignore list named `build/`, `build-asan/` and
`build-android/` individually, which is exactly the wrong shape: a new build
directory name is unignored by default.

Two changes, both measured:

- `git rm -r --cached build-noaudio build-input` staged **351** deletions; both
  trees still exist on disk and stay usable, they are just not tracked.
- `.gitignore` now ignores `build*/` instead of naming directories one at a
  time, and a new `repo-hygiene` CI job (`no-tracked-build-artifacts`) fails the
  build if any path matching `build*/`, `cmake-build*/` or `CMakeCache.txt` is
  tracked. Positive control: the same grep over `origin/main`'s tree finds 351
  paths; over the new index it finds 0.

**Not established / not done:** the blobs remain in history, because rewriting a
protected branch with 100+ merged PRs is not worth it for ignorable weight. A
clone still pays for them, and `git log -- build-noaudio` still shows the old
trees. Use explicit paths when staging from now on — `git add -A` is how
`build-noaudio/` got in.

## 53. The archive index checksum is content-derived but unidentified (#110)

`tools/verify-archives.py` decodes every entry of every installed archive with
`tools/isaac-archive.py` and asks which candidate fold of the decoded bytes
reproduces the index's 32-bit `crc` column. Eight candidates: zlib CRC-32,
FNV-1a 32, djb2-add, djb2-xor, Adler-32, and CRC-32 with the per-entry seed
XORed into the result, used as the initial value, or XORed into the first four
plaintext bytes.

    python3 tools/verify-archives.py --manifest /tmp/opencode/110-checksum/manifest.jsonl

exit 0, 27,361 entries over 22 archives, 9,233 decoded, 9,231 folded, 2 size
mismatches, 18,128 decode failures, **0 verified for every candidate in every
mode**.

| mode | entries | decoded | size-mismatch | decode-failed | best fold hits |
|---|---|---|---|---|---|
| `0x00` | 2,701 | 2,701 | 0 | 0 | 0 |
| `0x01` | 48 | 48 | 2 | 0 | 0 |
| `0x02` | 24,612 | 6,484 | 0 | 18,128 | 0 |

**Mode `0x00` is the positive control and it fails.** That codec is verified
independently (all 2,701 decoded entries are well-formed PNG/OGG/WAV), so a real
fold must score near 100% there. It scores 0. The tool prints the failure verdict
itself, and `verified` is therefore not a correctness score anywhere in its
output.

The column is nevertheless **content-derived, not random or name-based**. In
`graphics.a`, 29 distinct values are each shared by two or more entries (64
entries total); all 29 groups decode to byte-identical content. Conversely, 282
groups that share a size but differ in content all carry differing values.
`checksum ^ crc32(decoded)` takes 2,265 distinct values over 2,300 entries, so
it is not a masked CRC either.

Where the value comes from is constrained but not settled. Section 7 of
`docs/arch000-format.md` records 17 `.data` arrays byte-identical to the column,
written by the build pipeline and never read at runtime. The live hypothesis is
that it folds the **pre-pack source asset**; a PNG re-encode during packaging
would invalidate such a value, which would explain every zero above. What the
pipeline hashed is **not established**, and no candidate should be named until
it reproduces the control.

The binary probe is now done and it is negative. `tools/probe_crc_tables.py`
finds exactly two copies of the standard 1024-byte zlib CRC-32 table, both in
`.rdata`: table A at file `0x73ef80` / VA `0xb40980`, and table B at `0x76e430`
/ VA `0xb6fe30`. Table A has **zero** absolute-immediate references. Table B has
**24**, and every one resolves to libpng chunk-CRC code — the `crc32()`
primitive plus the PNG chunk writers and readers — not to an entry-list walker.
The scanner's `Not a PNG file` positive control is found, and REA's independent
xrefs agree exactly.

So the index checksum **is not computed by the shipped executable**. The writer
is build-side, and the column is documented as build-side only. A second
zlib-compatible CRC-32 does exist as a runtime class (`0x68a270`) that builds
its own table at `0xca4920`; its callers are save-game, netplay and entity code,
none of which touches the archive index, and the `0x04C11DB7` polynomial in
`.text` is inside the Ogg Vorbis decoder. The pre-pack source hypothesis is not
thereby confirmed: the probe excludes the executable, not the pipeline. No
checksum may be called verified, and mode `0x00` remains the failing positive
control. The full reference list and evidence IDs are in
`docs/binding-surface-findings.md` §28; the format-side write-up is
`docs/arch000-format.md` §7.2. Issue
[#185](https://github.com/caos-obliquo/tboi-recomp/issues/185) is resolved by
this negative result.

### Name resolution, re-measured on the current install

`22,323 / 27,361 = 81.59%`, up from the documented `22,186 / 27,236 = 81.46%`.
The cause is install drift, not a new algorithm: `filelist.txt` grew from 18,789
to 18,926 paths (1,035,552 bytes, three byte-identical copies) and
`afterbirthp.a` grew from 10,228 to 10,353 entries. The old figure was correct
for the previous manifest and is superseded, not retracted. Per-archive numbers
are in section 4; `docs/arch000-format.md` section 11 is authoritative.

The external claims are **not** comparable and were not adopted: chenxukk's
91.8% is measured against an 18,328-path manifest on game 1.7.9b, and its
"0x400 chunk is encrypted" wording is the same unresolved arm section 50
describes, on a different version.

### Two dead ends closed here

- **`tools/compare-decode.py` (plan phase 5) is not written.** It needed a second
  manifest or a second decoder to diff against, and neither exists:
  `chenxukk-web/tboi-arm64` has no release artifact with a manifest, and
  `erofey88/isaac-repentance-plus-native-aarch64` contains no ARCH000 reader or
  writer at all (asset indexing is delegated to a vendored lifter, and its
  `afterbirthp.a` repack step is not in the tree). Recorded so nobody looks again.
- **A container invariant that was wrong.** The first version of the verifier
  asserted `offset + size <= index_offset` and failed 14 of 22 archives at their
  last entries. The `size` column is the **decoded** length in modes `0x01` and
  `0x02`, so it often exceeds the stored bytes; only the offset column bounds
  payloads. The check now asserts ascending offsets and `offset < index_offset`,
  and takes spans from the neighbour, as section 4 already says.

**Not established:** what the checksum folds; whether it protects anything (the
loader never reads it); whether the two mode `0x01` size mismatches are the known
short decodes of #52 or a second defect (both are 1-byte-short entries in
`animations.a` and `rooms.a`).

## 54. The release workflow was dead for 35 merges (#187)

Every `Release version` run since PR #125 failed, on every branch, at the same
line: `gh issue view 597` exited 1, `check=True` turned that into a traceback,
and `cmd_record_missing` died before it could push `release/changelog`. The
changelog therefore stopped at 0.1.18 while seven merges piled up unrecorded,
and #184/#186 merged into a repository whose release record was already frozen.

The number came from a **dependabot body**, not from ours. `compose_pr_block`
took issue references with `re.findall(r"#(\d+)", body)`; PR #125 (setup-java
4→6) embeds upstream release notes containing

```html
<a href="https://redirect.github.com/actions/setup-java/issues/597">#597</a>
```

so an issue in someone else's repository was looked up in ours. The same shape
will appear in every future dependabot PR whose notes cite upstream issues.

Why nothing caught it: the workflow only runs on `pull_request: closed`, so no
CI job exercises it, and the caller's `if not info: continue` guard could never
run because `gh_issue` raised before returning. `gh_issue` was also the only
fetch in the file using `check=True`.

Fixed in #187:

- `linked_issue_numbers()` resolves **links before text**. A markdown link or
  HTML anchor contributes a number only when its URL path names this repository;
  the link's visible text is replaced so an external `#597` cannot be re-read as
  bare prose. Bare `#N` still counts, which is how our own bodies are written.
- `gh_issue` now warns (`::warning::issue #N could not be read`) and returns
  nothing, so one dead reference cannot kill the whole catch-up again.
- `release.py selftest` carries the exact dependabot snippet as a regression
  case, and the existing `release-notes-are-writable` job runs it.

Measured before merging: the old expression returns `[597]` for that body and
the new one returns `[]`; in a scratch clone of `main`, `record-missing
--summary` recorded the seven missing merges (#125, #177, #179, #181, #182,
#184, #186), bumped `0.1.18 -> 0.1.19`, and `release.py check` printed
`changelog ok for 0.1.19`.

The catch-up PR this produces is authored by `GITHUB_TOKEN`, so it arrives with
no check runs and must be admin-merged or reopened with a personal credential —
that is documented by the workflow itself and is not a reason to weaken a
required context.

---

## 55. The parked clean-room first playable slice is one room, not a full port (#192)

This section is historical/reference for the parked clean-room path. The active
direction is [`static-recomp-plan.md`](static-recomp-plan.md).

The parked clean-room milestone was not a 1:1 content port and not a static
recompilation. It was one real room, playable on Linux x86_64, followed by
Android parity. The authoritative historical plan is
[`playable-slice-plan.md`](playable-slice-plan.md); the tracking epic was
[#192](https://github.com/caos-obliquo/tboi-recomp/issues/192).

| milestone | scope |
|---|---|
| M0 | plan, docs, content-blocklist CI (#196) |
| M1 | one real room on Linux: real `rooms.a` geometry, player body+head, collision/camera (#183), tears, one enemy, one pickup, health, death/restart, one SFX, deterministic smoke (#195) |
| M2 | floor loop and game shell: transitions, floor generation, HUD/menu, save/load, content spine |
| M3 | Android parity: NDK, touch, APK, device run (#66) |
| M4 | optional full content/Lua/mod parity — only if M1-M3 are stable |

M1 bypasses the game's Lua/menu bootstrap and launches directly into one room.
The remaining work is the update loop that owns a room, player, and entities:
`#183` collision/camera and `#193` runtime asset provider are done, `#194` room
composition and gameplay have since landed (§§58-59), and `#195` deterministic
smoke harness merged on `main` a087d43 via PR #215. Android is not the
debugging loop.

The decision gate after M1 is whether the room is stable and actually playable,
not how many functions are implemented. If it is not, the honest close is a
documented prototype, not a claim of full parity.

## 56. A real room walks: per-axis collision and a clamped camera (#183)

M1's first code task is in `include/isaec/engine/room_move.hpp` and
`src/engine/room_move.cpp`, both SDL-free. `RoomGeometry` carries an origin, a
cell size, the room's grid width/height and the door cells; `room_move` takes
the existing `SandboxMove` axes and applies movement **x first, then y**. Each
axis is clamped against the wall cells that overlap the entity's span on the
other axis: the border ring is wall except where a door cell sits, a blocked
axis stops exactly at the wall face and the other axis still moves (sliding).
Because the clamp is computed from the wall face rather than by sub-stepping,
one huge `speed * dt` step cannot tunnel through a wall. The outer room rectangle
is still a hard bound; walking through a door does not change rooms until M2.

`room_camera(target, view_w, view_h, geometry)` follows the target and clamps to
the room rectangle, and centres any axis whose room dimension is smaller than
the viewport (the result can be negative, which is intentional).

The runner route is `isaec_window walk <rooms.a> <entry> <room-index> [frames]
[width] [height]` (its argument list changed with #193: the install root replaces
the archive path — see §57). It reads one real stage list, builds the geometry from the
room's real width/height/door cells, draws 64 px white-box tiles, and moves a
32 px square at 240 px/s on a fixed 60 Hz step with arrows/WASD or pad 0. Tiles,
props, entity art and the shipping collision shape are **not** decoded; the cell
size is a chosen white-box constant, not a measurement.

Measured before opening the PR:

- baseline `main` at `c69a195`: 239 cases, 0 failed;
- with `room_move` + 11 tests: **250 cases, 0 failed**;
- `-DISAEC_WITH_AUDIO=OFF`: **242 cases, 0 failed**;
- Debug ASan/UBSan (`-fsanitize=address,undefined`, leak detection on):
  **250 cases, 0 failed**, no sanitizer report;
- real install, 5 frames at 480x270: entry 1, 572 rooms, index 0 is 15x9 cells
  (960x576 px) with 4 doors; the walker starts at (480, 288) and the camera at
  (240, 153), 230 draws, 5 presented, 0 live textures.

Ordinary rooms in `rooms.a` literally store the six-byte name `(null)`; `room`
and `walk` both print it. That is source data, not a formatting bug — do not
spend time chasing it.

**Not established:** tile/entity art, room transitions, door destinations, the
shipping collision shape or pixel parity, and any camera behaviour beyond the
rectangle clamp. The next M1 step was the runtime asset provider, which landed
in §57.

---

## 57. Real assets from the user's install (#193)

`include/isaec/engine/asset_provider.hpp` + `src/engine/asset_provider.cpp` hold
`isaec::engine::AssetProvider`, SDL-free and configured with an install root.
`open()` validates `<root>/resources/packed` and fails `install_missing`
otherwise. Archive names are resolved as `<packed>/<name>` and rejected with
`invalid_archive_name` if they are empty or contain `/`, `\` or `..`; a missing
file is `archive_missing`; the first successful `data::Archive::open` is cached
for the provider's lifetime, so `afterbirthp.a` (633 MB) is opened once.

Resources are located by **full path hash**: `data::resource_name_hash(path)` over
`Archive::entries()`. The shipped `tools/ResourceExtractor/filelist.txt` is a
diagnostics aid only; nothing in the provider requires it, and the unit tests run
without any manifest. Every failure is typed — `install_missing`,
`archive_missing`, `invalid_archive_name`, `resource_missing`, `decode_failed`,
`unsupported_mode`, `malformed_asset` — and carries a message; there is no
placeholder path that lets a broken install look healthy.

The surface is `read_entry`, `read`, `read_image`, `read_anm2` and `read_sound`.
`read_anm2` parses the document and resolves **every declared spritesheet**,
trying the document's own archive first and then `graphics.a` (the sheet archive
list is a parameter), with candidates derived from the declared relative path
(`<doc dir>/<path>`, `resources/gfx/<path>`, `resources/<path>`, bare path). A
missing declared sheet is a hard `resource_missing` error, not a partially drawn
document, which is exactly the failure that #145's runner handled by hand.

`include/isaec/data/wav.hpp` + `src/data/wav.cpp` add the other missing piece:
`data::decode_wav` reads RIFF/WAVE 16-bit PCM mono or stereo, skips unknown
chunks with their pad byte, and rejects 8/24/32-bit, float, compressed,
truncated, empty or non-frame-aligned data with a `wav:` error. It returns
`WavClip { samples, channels, sample_rate, frames }` — interleaved `i16`.

The walk route changed shape: `isaec_window walk <install-root> [room-index]
[frames] [width] [height]`, defaults room 0 / 300 frames / 1280x720. It loads the
five M1 assets through the provider — `rooms.a` entry 1 (basement), the player
document `resources/gfx/001.000_player.anm2` with both sheets, the floor
`resources/gfx/backdrop/01_basement.png` and `resources/sfx/tear block.wav` — and
prints one evidence line each before the room summary:

```
install   <root>/resources/packed
rooms     rooms.a entry 1: 572 rooms (basement group), showing index 0
player    afterbirthp.a resources/gfx/001.000_player.anm2: 258304 bytes, 2 sheets (384x320, 192x64), 39 animations
floor     graphics.a resources/gfx/backdrop/01_basement.png: 468 x 468
sfx       sfx.a resources/sfx/tear block.wav: 44100 Hz, mono, 16-bit, 7196 frames (0.163 s)
```

The render loop at that point was unchanged: white-box tiles, a 32 px square,
per-axis collision, a clamped camera. Loaded art was **not composed** and the SFX
was **not played** — that was the gap #194 owned. Both have since landed: room
composition in §58, gameplay state and SFX playback in §59. Note that
`afterbirthp.a` is a mode 0x02 archive
and its entry 99 decodes cleanly, so M1 never depends on the unresolved mode
0x02 third arm (#110).

Measured before opening the #193 PR, and the case counts below are the #193-era
record (#193 landed with the 11 room-composition cases absent). The current tree
is **313 cases, 305 with `ISAEC_WITH_AUDIO=OFF`** — see §59. Every install figure
comes from the
current Steam build of **Repentance+** (appid 250900, buildid 26934614, updated
2026-11-27), not from a Rebirth-era archive:

- clean `RelWithDebInfo` build, no warnings from the new code; **289 cases,
  0 failed** (250 + 12 WAV + 16 provider + 11 `room_scene`);
- `-DISAEC_WITH_AUDIO=OFF`: **281 cases, 0 failed**;
- Debug ASan/UBSan (`-fsanitize=address,undefined`): **289 cases, 0 failed**, no
  sanitizer report, and the same result with `ISAEC_TBOI_INSTALL` set (the
  real-install case ran under the sanitizers);
- `ISAEC_TBOI_INSTALL=<install> ./build/tests/isaec_tests`:
  `real install: rooms.a entry 1 572 rooms; player 258304 bytes, 2 sheets;
  floor 468x468; sfx 44100 Hz 1 ch 7196 frames`, all cases green;
- `SDL_VIDEODRIVER=dummy ./build/isaec_window walk "$GAME" 0 5 480 270`:
  exit 0, 230 draws, 5 presented, 0 live textures, position (480, 288), camera
  (240, 153), **peak RSS 657,892 KB** (the cached 633 MB `afterbirthp.a` plus the
  decoded assets and the process; the #194 phase-B tree measures 661,844 KB in
  §59, and the 5-presented/230-draw figures are that phase-A tree, since phase B
  adds the gameplay quads);
- negatives, both exit 1 with one clear line: a missing install prints
  `install_missing: install missing: <root>/resources/packed is not a directory
  (expected <root>/resources/packed)`; room index 572 prints `rooms.a entry 1 has
  572 rooms; index 572 is out of range`.

The unit tests build synthetic `ARCH000` archives in a temp directory, so they
never need the game. Fixture subtlety worth keeping: mode 0x00 always runs
bogocrypt1 keyed by `special`, so plaintext fixtures must use mode 0x02 with a
stored-record header (`declared_total = size + 5`, flags `0x80`, kind `0x01`),
which `Archive::decode` returns verbatim.

**Not established:** mod overlays, the full resource
graph, locale variants, archive writing, any Android check of the provider, and
shipping-game behavioural or pixel parity. SFX triggering was not established
here; it is now one clip played on a hit and on a pickup (§59), and mixing policy
is still unmodelled. The next M1 step was room composition (#194 phase A), which
landed in §58.

---

## 58. The room is composed from the real art (#194)

`include/isaec/engine/room_scene.hpp` + `src/engine/room_scene.cpp` are the
SDL-free half of drawing a real room. `compose_floor` and `compose_player`
append ordered `DrawCall`s to a caller's vector and the runner submits them
unchanged, which is what keeps the composition rules unit-tested on every CI
host instead of only visible on a screen.

**The floor is tiled, not fitted.** The source is the top-left piece's floor
band of `resources/gfx/backdrop/01_basement.png`: the **204x100 texel rect at
(12,56)**, drawn at **scale 1.0 and never stretched**. The atlas is a 2x3
packing of 234x156 pieces and that rect is the walkable band inside the first
one. For the reference room — 15x9 cells of 64 px, i.e. 960x576 px — the tiling
arithmetic is `ceil(960/204) = 5` columns by `ceil(576/100) = 6` rows, 30 tiles,
with the last column clipped to the 144 px that remain and the last row to the
76 px that remain, so no tile is ever drawn outside the room rectangle. Tiles
that miss the viewport are culled, so the draw count follows the viewport rather
than the room. The rect and the 1.0 scale are recorded here because the
alternative — one quad scaled to fill the room — would stretch the art by
960/(5*204) = 0.94 horizontally and silently ship a wrong ratio.

**The player is body then head at scale 1.0.** Both are sibling animations over
the one shipped document (`resources/gfx/001.000_player.anm2`, 258,304 bytes, 2
sheets), composed in that order over the document's own layer order. The body
crop is 32x32 texels and the white-box entity is 32 px, so `entity_size / 32` is
exactly 1.0 and a larger box stays proportional instead of inventing a second
scale. Every layer is pivoted at the entity's feet point and its own ANM2 offset
moves it from there. The document has no `Idle*` animation, so idle holds frame
0 of the current facing rather than freezing on a frame that does not exist.

**The walk plays at 2.0x the authored rate, deliberately documented.** `Walk`
declares `FrameNum=20`, `Delay=2` and `Fps=30`. `AnimationPlayer` advances one
frame per update tick and ignores both `Fps` and the per-frame `Delay`, so at the
engine's assumed 60 Hz the cycle is 20 ticks = 0.333 s and the walk displays at
~60 frame/s — **2.0x the authored 30 fps**. Honouring `Delay=2` (2 ticks per
frame, 40 ticks per cycle, 0.667 s) would land exactly on the authored rate, so
the discrepancy is the ignored `Delay`, not a different animation. The tick rate
itself is still uncaptured (#138) and this is a stated 60 Hz assumption, not a
parity claim.

**Negative scale was the defect that made walking left draw nothing.**
`WalkLeft` and `HeadLeft` declare `XScale="-100"`, so the composed draw call
carries `scale_x = -1.0`, and both backends used to test the scale with
`!(scale > 0)` and drop the draw. Both now reject only zero and non-finite, keep
the sign, clamp the magnitude to 64, and mirror: `SdlRenderer` sets
`SDL_FLIP_HORIZONTAL`/`SDL_FLIP_VERTICAL` and measures the pivot from the flipped
edge so the image stays on the same side of the pivot, while `Framebuffer`
divides by the signed scale so its inverse map stays exact. The unflipped,
unrotated path still goes through `SDL_RenderCopyF`, so existing rasterisation is
unchanged; `tests/test_sdl_renderer.cpp` and `tests/test_framebuffer.cpp` cover
the mirrored quad, the zero and non-finite rejections, and the pivot placement.

The route prints its own arithmetic, so a run states it instead of implying it:

```
floor src 204x100 tx 5 ty 6 scale 1.00
player scale 1.00 anim WalkDown/HeadDown frames 20/4 fps 30 sim 60
mirror    WalkLeft body xscale -1.00 head xscale -1.00
mirror    WalkRight body xscale 1.00 head xscale 1.00
scene     floor tiled from 01_basement (204x100 src, 1:1) and player body+head
          from 001.000_player (1:1) composed; wall ring, door openings and
          spawn markers stay white box (#194)
```

Measured in this worktree, with the reference install (appid 250900, buildid
26934614). The counts are the historical #194 phase-B record, taken after #194
phase B added the 14 `room_game` cases (superseded by the 313-case current tree
noted above), and the RSS figure is this phase-A run:

- `SDL_VIDEODRIVER=dummy ./build/isaec_window walk "$GAME" 0 300`: exit 0 and
  **peak VmHWM 661,624 KB**, against the **700,000 KB** working budget for this
  route (38,376 KB headroom) — the residency cost itself is #201, unchanged by
  this work because no new archive is opened;
- clean `RelWithDebInfo`: **303 cases, 0 failed**;
- `-DISAEC_WITH_AUDIO=OFF` (configured in `/tmp/opencode/isaec-audiooff` with
  `-DISAEC_WITH_AUDIO=OFF`): **295 cases, 0 failed**, read off
  `./tests/isaec_tests | tail -1`;
- Debug `-Werror`: **303 cases, 0 failed**.

What is still white box: the wall ring, the door openings
and the spawn markers are flat white boxes on the 64 px grid — they are not
atlas art and do not use the shipped tile set, so "composed" here means the
floor and the player only. The entity square is gone, but nothing else on screen
is game art. Phase B is gameplay, not more art, and it landed in §59: the tear,
the enemy, the pickup, the health, death and restart, and the one SFX trigger
that are described there — including the scene line, which supersedes the one
quoted above. The deterministic smoke run of #195 merged on `main` a087d43 via PR #215.

The 10 install-free `tests/test_smoke_run.cpp` cases were run in scoped builds
on `feature/195-deterministic-smoke`: normal RelWithDebInfo
(`c++ -std=c++17 -O2 -g -DNDEBUG -I tests -I include tests/test_main.cpp tests/test_smoke_run.cpp build/libisaec_core.a`,
10 cases, 0 failed, exit 0) and ASan/UBSan
(`-fsanitize=address,undefined -fno-omit-frame-pointer`, linked against
`build-asan/libisaec_core.a`, 10 cases, 0 failed, exit 0, no sanitizer
diagnostics); `cmake --build build` and `cmake --build build-asan` both built
`isaec_window` successfully. The real-install `isaec_window smoke` route was
**not** executed under ASan/UBSan here — no reference install was available.

---

## 59. The room is playable: deterministic gameplay and one SFX (#194 phase B)

`include/isaec/engine/room_game.hpp` + `src/engine/room_game.cpp` are the
simulation half of the playable room, and `tests/test_room_game.cpp` (14 cases,
registered unconditionally in `tests/CMakeLists.txt`) drives it with no window, no
sound card and no install. The runner in `src/platform/sdl_main.cpp` owns nothing
but input and drawing: it feeds `RoomGame` the keyboard/pad axes, plays a sound
for the events the tick returns, and draws what the state reports.

**Why SDL-free.** Every rule below is a plain struct field and an integer tick, so
the whole rule set is asserted on every CI host instead of only being visible on a
screen, and the audio-off, sanitizer and headless builds exercise the same code.
The header reaches only `animation.hpp`, `room_move.hpp` and `sandbox.hpp`; the
runner is the only place that knows about SDL.

**The tick is integer and reads no clock.** `tick(const GameInput&, const
RoomGeometry&)` advances the state by exactly one fixed step, `kGameDt = 1/60 s`
(`kGameTicksPerSecond`, the engine's stated 60 Hz assumption, #138), and returns
`GameEvents {enemy_hit, enemy_died, pickup_collected, player_damaged,
player_died}` so the caller — not the state machine — decides what a sound is.
Nothing sleeps, nothing reads a wall clock, and nothing draws a random number, so
the same input sequence replayed from `reset()` produces the same state after the
same number of ticks; one test asserts exactly that, and another asserts that 120
held-input ticks equal two 60-tick runs. `phase == dead` advances only the tick
counter and `reset()` restores the initial state in process — same object, same
parsed room, no relaunch.

**The constants are the rule set.** Player 32 px at 240 px/s through `room_move`,
so the wall ring and the door openings block exactly as they do on foot. A tear
fires while `fire` is held on a **15-tick cooldown** (0.25 s, so at most 4/s), at
**300 px/s** = 5 px per tick in the facing direction, **radius 6 px** (a 12 px
box), **life 90 ticks** = 1.5 s, and is removed when its centre enters a wall cell
(`room_is_wall`) or when it hits the enemy. The enemy is a **32 px box with 3 HP**
chasing the player at **120 px/s** = 2 px per tick through `room_move`; a tear
deals 1 damage, and at 0 HP the death state stops it moving and damaging and a tear
can no longer hit it. Contact deals **1 of 6 half-hearts** and opens a **30-tick
(0.5 s) invulnerability window**, so repeated contact inside the window is
ignored; six separate contacts cannot land faster than 5 x 30 = 150 ticks after
the first, i.e. **at least 2.5 s of continuous touching** to die. The pickup
disappears
and increments `pickups_collected` at **within 20 px** centre-to-centre (squared
distance). Health 0 sets `GamePhase::dead`.

**Spawn ruling (D6): placement is engine-chosen, not source data.** `rooms.a`
carries no player spawn and no per-cell collision layer, so the player spawns at
the interior centre derived from the parsed dimensions, `origin + cell *
(width, height) / 2` — for the reference 15x9 room at 64 px that is `(480, 288)`
— and the enemy sits **2 cells right** (`480 + 2*64 = 608`, y 288) and the pickup
**2 cells below** (x 480, `288 + 2*64 = 416`). These offsets are constants, not
`rooms.a` records, and they are what makes any 15x9 basement room playable without
a spawn table.

**One SFX, at the clip's own rate.** The route opens `SdlAudio` at the decoded
clip's own rate — **44100 Hz** on the reference install, not the 48 kHz the `tone`
route uses — because `SdlAudio` refuses a clip whose rate differs from the device
rate and there is no resampler. The device is opened with 2 output channels and a
**mono clip is accepted** (the mixer maps one channel onto both). The parsed
`resources/sfx/tear block.wav` is played on an **enemy hit** and on a **pickup**:
**one clip, both events**, no per-event sound selection and no mixing policy. A
device that fails to initialise, or a clip the backend rejects, is a **logged
no-op** — the run continues silently rather than crashing — and `ISAEC_WITH_AUDIO=OFF`
compiles the whole audio block out so the audio-off build is silent by
construction. The source guard is `#if ISAEC_AUDIO`, which is the compile
definition; it is **not** `ISAEC_AUDIO_FOUND`, which is the CMake variable that
decides whether the definition exists.

**Draw order is fixed**, back-to-front in one submission pass per group: floor tiles
from
`compose_floor`, then the wall ring, the door openings and the spawn markers, then
the enemy box (a dark husk in place once it is dead, so a kill is visible), the
pickup, the tears, the player body then head from `compose_player`, and finally the
six-slot health bar in screen space. Floor and player are game art at 1:1; the
walls, doors, markers, enemy, pickup, tears and health bar are white-box quads on
the existing white texture, not atlas art. Keyboard and pad keep the #193 movement
path and add fire and restart: arrows/WASD or stick 0 move, Space/Z or pad A fire,
R or pad Start restart after death, Esc quits.

The route prints its own arithmetic, so a run states it instead of implying it:

```
floor src 204x100 tx 5 ty 6 scale 1.00
player scale 1.00 anim WalkDown/HeadDown frames 20/4 fps 30 sim 60
audio     sdl2 44100 Hz stereo, 1 sound (tear block.wav); plays on enemy hit and pickup
gameplay  player 6.0 half-hearts at (480.0, 288.0); enemy hp 3 32 px at (608.0, 288.0) chasing 120 px/s; pickup at (480.0, 416.0) (#194 D6 offsets)
tears     15-tick cooldown, 300 px/s, radius 6 px, life 90 ticks; removed on a wall cell or on an enemy hit
scene     drawn from game data: floor tiled from 01_basement (204x100 src, 1:1) and player body+head from 001.000_player (1:1); white-box quads: wall ring, door openings, spawn markers, enemy box, pickup, tears, health bar (#194)
textures 3 live
```

The `scene` line above supersedes the one quoted in §58: two lines of text now
describe art and quads separately instead of claiming the whole scene is
composed.

Measured in this worktree, with the reference install (appid 250900, buildid
26934614):

- clean `RelWithDebInfo`: **303 cases, 0 failed** (289 before phase B + 14
  `room_game`);
- `-DISAEC_WITH_AUDIO=OFF`: **295 cases, 0 failed** — the 8 `sdl_audio` cases drop
  out, and the state machine is unaffected because it never touches audio;
- Debug ASan/UBSan: **303 cases, 0 failed**, no sanitizer report;
- `SDL_VIDEODRIVER=dummy ./build/isaec_window walk "$GAME" 0 300`: exit 0, and
  **peak VmHWM 661,844 KB** against the **700,000 KB** working budget for this
  route (**38,156 KB** headroom). The §58 tree measured 661,624 KB on the same
  budget, i.e. this is +220 KB; no new archive is opened, so the residency cost
  itself is still #201; three later reruns measured 661,484, 661,556 and
  661,656 KB, so the small delta is run-to-run variation, not a regression;
- the same 300-frame route under a dedicated `Xvfb :97` display with XTest key
  events exited 0 and printed `direction WalkRight/HeadRight`, `WalkLeft/HeadLeft`,
  `WalkUp/HeadUp`, `WalkDown/HeadDown`, so all four facings were exercised through
  the real input path. That run is not the RSS evidence: the Xvfb/X11 stack is
  outside the dummy-driver budget;
- the full `walk` evidence block prints `gameplay`, `tears`, `audio`, `scene` and
  `textures 3 live`, then a `result` line with ticks, phase, health, enemy HP and
  alive flag, pickups, tears fired, hits and damage taken.

**What this is not.** Not real enemy AI: the enemy walks straight at the player and
does nothing else — no line of sight, no attack pattern, no pathfinding. Not the
shipping game's collision shape or spawn data, not an item system, not a
behavioural or pixel parity claim, and not a floor, menu or save path.

**What remains white box:** the wall ring, the door openings, the spawn markers,
and the enemy box, pickup, tears and health bar the gameplay layer draws. The
deterministic smoke run of
[#195](https://github.com/caos-obliquo/tboi-recomp/issues/195) merged
on `main` a087d43 via PR #215: the same fixed
step, a machine-readable log and an exit code that fails on a broken slice, so the
numbers on this page become a CI artifact instead of a manual run.

---
