# The `ARCH000` archive format

Measured from the user's own copy of the game. Everything below was verified by a
script, not inferred. Reproduction: `tools/inspect-archive.py`.

## 1. File layout

```
0x00  8 bytes   magic: "ARCH000" + one mode byte
0x08  u32       offset of the entry index
0x0C  u16       entry count
0x0E  ...       payload, entry 0 first
index  count * 20 bytes, at the end of the file
```

The index offset is exact, not approximate. For every archive measured,
`index_offset + count * 20 == file_size`:

| file | size | index offset | count | count × 20 |
|---|---|---|---|---|
| `animations.a` | 660 301 | 660 281 | 1 | 20 |
| `fonts.a` | 15 061 | 14 861 | 10 | 200 |
| `rooms.a` | 655 906 | 655 646 | 13 | 260 |
| `config.a` | 130 681 | 130 201 | 24 | 480 |

The header is therefore exactly **14 bytes** and the payload begins at offset 14.
This is independently confirmed: the bytes at offset 14 *are* the first bytes of
entry 0's payload, so a naive read of a `u16` at offset 14 yields entry 0's first
two payload bytes rather than a header field.

Entry 0's offset column is `14` in every archive measured.

## 2. Entry layout (20 bytes, little-endian)

| offset | field | evidence |
|---|---|---|
| +0x00 | `hash_lo` | high-entropy; unknown algorithm |
| +0x04 | `hash_hi` | high-entropy; unknown algorithm |
| +0x08 | `offset` | monotone ascending, first is 14, all below the index offset |
| +0x0C | `stored_size` | size of the *stored* bytes |
| +0x10 | `crc` | high-entropy |

The `offset` column is strictly increasing across entries in every archive
measured, which is what identifies it. The other four columns are not monotone
and their values are uniformly distributed over 32 bits.

This column is the **stored** size, not the decompressed size. An earlier version
of this document had it backwards, which produced a convincing but wrong reading
of the compression ratio. The tell was `graphics.a` entry 0: stored size 12 327
against a 12 328-byte span, a one-byte gap that is padding, not a ratio of 1.00.

Stored size is implicit: `offsets[i+1] - offsets[i]`, less one padding byte, with
the last entry ending exactly at the index offset. For `fonts.a` the implied sizes sum to
14 847, which equals `index_offset - 14` exactly.

## 3. What the offsets imply about ordering

Entries are ordered by something other than payload position. `fonts.a` entry 0
starts at 14 and is 1 963 bytes long by the difference rule, yet entry 1 starts at
1 977 — inside that span. The index is sorted; the payloads are not laid out in
index order. Any implementation must sort by offset before streaming.

## 4. The mode byte

| byte | archives | behaviour |
|---|---|---|
| `0x01` | `config`, `fonts`, `rooms`, `animations` | real compression headroom |
| `0x00` | `graphics`, `music`, `sfx`, `videos`, `afterbirth*` | stored span ≈ raw size |

Compression ratios by mode, measured on entry 0:

| file | mode | stored span | `raw_size` | ratio |
|---|---|---|---|---|
| `config.a` | `0x01` | 8 806 | 25 894 | 0.34 |
| `fonts.a` | `0x01` | 1 963 | 4 147 | 0.47 |
| `graphics.a` | `0x00` | 12 328 | 12 327 | 1.00 |
| `music.a` | `0x00` | 6 502 620 | 6 502 617 | 1.00 |

The `0x00` archives hold PNG and OGG payloads, which are already compressed, so a
ratio near 1.0 is expected from any compressor and is not evidence of *absence* of
compression. What the mode byte does select, in the game, is a read path: the
file-handle object stores a mode word that picks between two different block-read
routines.

## 5. Names

There are no plaintext filenames anywhere. Measured: zero `.png` or `gfx`
substrings in the 17.5 MB `graphics.a`, and `resources/` contains only `packed/`
and `scripts/`, so there is no loose copy to diff against.

`+0x00` is a 32-bit hash of the resource path. The algorithm is djb2-add seeded
with 5381, and it is reversible against the shipped resource-path manifest: see
section 11, which resolves 81.59% of all installed entries.

`+0x04` is not part of a 64-bit name hash. It is the per-entry cipher seed. This
section previously concluded otherwise, from a sweep of nine algorithms that
could not match it; they could not match it because they were being asked for a
64-bit result.

## 6. The codec is not zlib or deflate

**Scope correction.** The negative results below were measured on entries that
turned out to be mode 0x01 (LZW), and they remain true for that arm. They do
**not** apply to mode 0x02: those payloads are a chunked raw-DEFLATE stream, and
`wbits = -15` inflates them directly (section 9.6). Read this section as "not
deflate at the entry offset" rather than "not deflate anywhere".

Ruled out by measurement, not by assumption:

- No `ESC Lua` signature appears in any of the 23 archives (1.5 GB scanned).
- Decompressing at every 16-byte-aligned offset of the first 64 KB finds no
  stream, for `config.a`, `rooms.a` or `animations.a`.
- Brute-forcing a start offset across the first 80 bytes at `wbits` of
  `-15, -9, 9, 15, 31` decompresses nothing.
- LZMA-alone, raw LZMA and XZ all fail.

It is also not a repeating-key XOR. Comparing a known plaintext against the
ciphertext of several `config.a` entries yields a different key per entry, so the
keystream is per-entry. An autocorrelation test over periods 1–256 finds no key
period; a strong single-byte skew (period-1 bias 36.9 against 0.13 at period 256)
combined with an entropy ramp from 7.07 in the first 256 bytes to 7.93 over the
whole payload points at a custom LZ variant rather than a cipher.

The decompressor is not missing: it is statically present in the reference
binary. Mode dispatch at VA `0xa68c50` reaches an LZW arm whose natives were
recovered from `isaac-ng.exe` with REA/Ghidra (SHA256
`3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b`): dictionary
init `0xa850f0` (Evidence `ev_2ba7fae00f476b26809b438919f98d5f79ea9ab52bb30d9d99b40a3ff9939edd`),
MSB-first byte-accumulator bit reader `0xa85090` (`ev_022dd8441b68bb8c05295291c706d5d4c3ce7141b14d471b0290afe8c337b690`),
prefix-chain emit `0xa85020` (`ev_7e10cbc6d1e68acef69eb4da7e34bfa2845aa5793a7b77352d107fc3a0414a99`)
and the per-chunk decode loop `0xa85320` (`ev_8f84fe3f86c05c3868f6e941f6039201a6865ca0993510ef59215363fb12152e`).
The Python reference is `tools/isaac-archive.py`, the C++ port is
`src/data/codec.cpp`, and the work is tracked in [#52](https://github.com/caos-obliquo/tboi-recomp/issues/52).

### 6.1 The LZW arm, as implemented

- An entry is a sequence of 4-byte little-endian chunk lengths, each followed by
  that many compressed bytes. The walk limit is the entry's **compressed span**
  (next entry's offset minus this one's), not `size`: `size` is the decompressed
  length, and walking it runs into the next payload.
- Dictionary state persists across chunks: 4096 slots of `(prefix, chain_head,
  next_in_chain, first_char)`, `next_code=0x100`, `width=8`. Only the bit reader
  is per chunk.
- Width grows **before** each read (`while (1 << width) <= next_code`). When
  `next_code+1 >= 0x1000`, chain heads are cleared and decoding restarts at 8
  bits. A code above `next_code` aborts the chunk, mirroring the binary's
  `ERROR! wrong code %u`.
- `tests/lzw_fixtures.inc` is generated from the Python reference by
  `tools/gen_lzw_fixtures.py`. It contains only synthetic cases — single,
  literal-stream, wide-code, three-chunk and twelve-chunk streams, plus a
  trailing-garbage case — so no game bytes are committed. The three-chunk case
  carries a recorded size shorter than its plaintext, pinning the truncate-back
  step at the container layer. No game-side oracle run has been performed:
  agreement is with the disassembly and the Python port.

## 7. A build-pipeline leftover, now explained

A 17-record table in `.data` stores `{const char* path, u32* entries, u32 count}`
for each archive. Its `entries` arrays are byte-identical to the `crc` column of
the file index. That is why a 32-bit name-hash sweep found nothing: the arrays
are checksums, not hashes. The table is never read at runtime — the master pointer
array at `.data + 0x2E60` has zero references anywhere in the binary — so the
loader enumerates `resources/packed/` itself at startup.

### 7.1 The fold is content-derived but unidentified

`tools/verify-archives.py` decodes every entry of all 22 installed archives and
tests which candidate fold of the decoded bytes reproduces the column. Measured
on 2026-12-12 over 27,361 entries, 9,231 of them folded (`docs/HANDOFF.md`
section 53 has the per-mode table):

| mode | entries | folded | CRC-32 | FNV-1a | djb2-add | djb2-xor | Adler-32 | three seeded CRC-32 variants |
|---|---|---|---|---|---|---|---|---|
| `0x00` | 2,701 | 2,701 | 0 | 0 | 0 | 0 | 0 | 0 |
| `0x01` | 48 | 46 | 0 | 0 | 0 | 0 | 0 | 0 |
| `0x02` | 24,612 | 6,484 | 0 | 0 | 0 | 0 | 0 | 0 |

The seeded variants are CRC-32 XORed with the per-entry seed, initialised with
it, and with the seed XORed into the first four plaintext bytes.

**Mode `0x00` is the positive control and it fails.** That codec is verified
independently — all 2,701 entries decode to well-formed PNG, OGG or WAV — so a
correct fold must score near 100% there. It scores zero, and the tool prints
that verdict itself. The column is therefore *not* any of these folds, and no
checksum in this document may be called verified.

The column is still **content-derived, not random and not name-based**. In
`graphics.a`, 29 values are each shared by two or more entries (64 entries in
total) and all 29 groups decode byte-identically; conversely, 282 groups that
share a size but differ in content all carry different values. Masking is ruled
out too: `column ^ crc32(decoded)` takes 2,265 distinct values over 2,300
entries.

Since the arrays are written by the build pipeline and never read at runtime,
the live hypothesis is that the column folds the **pre-pack source asset**; a
PNG re-encode during packaging would make the shipped bytes unable to reproduce
it. That is a hypothesis, not a finding. What the pipeline hashed is **not
established**. The binary probe that looked for a writer is reported in §7.2.

### 7.2 The binary probe: no index writer exists (#185)

`tools/probe_crc_tables.py` searches for the exact 1024-byte standard zlib
CRC-32 table (reflected polynomial `0xEDB88320`). It finds exactly two copies,
both in `.rdata`: table A at file offset `0x73ef80` / VA `0xb40980`, table B at
`0x76e430` / VA `0xb6fe30`. Scanning executable sections for 4-byte absolute
immediates equal to each VA gives **0** references to A and **24** to B. The
same scanner finds its `Not a PNG file` positive control, and REA's independent
xrefs agree exactly: none to A, the same 24 to B.

All 24 references fall inside twelve libpng procedures: the `crc32()` primitive
and the PNG chunk writers and readers. None walks an entry list or writes the
17 `.data` arrays. A second CRC-32 implementation exists as a runtime class at
`0x0068a270`, building its own table at `0x00ca4920`; its callers are save-game,
netplay and entity code, not an archive writer. The full reference list,
function ranges and evidence IDs are in `docs/binding-surface-findings.md` §28.

Therefore the index checksum is **not computed by the shipped executable** and
cannot be recovered from it. It is produced by the build pipeline, and the
column is documented as build-side only. The pre-pack-source hypothesis is not
confirmed by this: the probe excludes the executable as the hasher, not the
pipeline. `verify-archives.py` must continue to report mode `0x00` as failing,
and no checksum may be called verified.

## 8. Provenance and licensing

Section 4 was cross-checked against
`github.com/diamondo25/tbar-archive-unpacker`, whose own `LICENSE` is MIT
(Copyright 2014 Erwin Oegema). That project ships a vendored `SharpLZW`
directory whose files carry the GNU GPL; **none of it was copied into this
repository.** The container parser and the mode `0x00` obfuscation are
independent implementations. The mode `0x01` LZW decoder is no longer based on
that project's algorithm description: it was re-derived from `isaac-ng.exe`
through the REA/Ghidra evidence cited in section 6.1. No code or data from that
project was vendored. That project's format does not document mode `0x02`, which
predates it.

## 9. Mode 0x02 decoder (recovered from disassembly)

The mode dispatch lives at VA `0xa68c50`. Byte 7 of the header selects the arm:

| mode | path |
|---|---|
| `0x01` | `0xa68c50` dispatch → `0xa85320` chunk loop (init `0xa850f0`, §6.1) |
| `0x02` | `0xa89c90` → `0xaa93e0` PRNG + `0xa89f80` MiniZ wrapper (this section) |
| `0x00` | inline at `0xa68cc5` — XOR (section 4) |

All three arms end with the same virtual call
`output_buffer->vtbl[3](field_c->field_c, 0)`; the per-mode transform runs
before it.

### 9.0 Correction: mode 0x02 is MiniZ, not a whole-entry PRNG stream

**Retraction.** Earlier revisions of this section — and the C++/Python code that
followed it — described mode 0x02 as "PRNG keystream XOR over every payload".
That is wrong. REA/Ghidra analysis of the shipped `isaac-ng.exe`
(SHA256 `3bdfc8bae0dc7e334b76009d0ad45dfbb16ee5f00c06ffbc3a0094e34d44616b`)
shows the actual chain:

1. `0xa68c50` dispatch (`ev_9734722ed3d254f67bf9738cc450c60c4beb597c8633a43d6a067455d3ed8e20`,
   `ev_bad9d9a1137734961bdae624e1dc17cf7a185b13441441e20f76bc1ab5e72209`)
   calls `0xa89c90` with `*(entry+8)`, the per-entry cipher seed.
2. `0xa89c90` wrapper (`ev_4957dbced24eeaf09e969600de5891fbe57209d27da4f2897048a737dda1c670`,
   `ev_9c59863125a5cf25186dcc2f2d0ae03fb1b74a85172d6b116d6c9baadb865b6a`)
   allocates the PRNG buffer and calls `0xaa93e0(seed)`; it does not decode the
   entry itself.
3. `0xa694a0` vtbl[3] (`ev_c46289808951fff4cdb4f2dbbe0e6884131cf7a3b438e7d31465c38b57c655db`)
   routes refill to `0xa69090`.
4. `0xa69090` refill (`ev_9bb8bfe6a9261ddc23a7a22df21e6a7c1aecce7cab5b1c1a911903a8f4ba21ab`)
   reads each chunk's 32-bit length, takes `len = raw & 0x7fffffff` and
   `flag = raw >> 31`, rejects `len > 0x7ff`, then calls
   `0xa89f80(dst=state+0x81c, dst_size=0x400, compressed, len, flag)`.
5. `0xa89f80` MiniZ wrapper (`ev_f2927f0f8983277f6d9771f90bb46f4ecb4989990d3add4a69fc5477e24c2881`)
   has two paths:
   - **stored flag** (or length equal to the 0x400 destination): `memcpy` then
     `0xa89d70` XORs the stored bytes with the PRNG stream prepared in step 2;
   - **compressed flag**: `0xa85710` MiniZ decompression (`ev_cd61b34462953efeb4a0ae3a963ac5321ee9b8f9e31e996f0a648a34d174436a`),
     with **no PRNG XOR at all**.

Therefore the PRNG at `0xaa93e0` is only a stored-block XOR aid; it is not the
mode 0x02 decoder. `0xa89d70` stored-block XOR:
`ev_6ec6deefdee9729772e73b4b5f3e026a7da44d6ae54da659a501a9f4d51b460a`.
The constructor `0xa68a50`
(`ev_1f71bbfaa663e6632037be161fbf91467c97674c8fa92ee89d51b8c6ae6e0f7f`)
and vtable `0xba05bc`
(`ev_9e134804f283f794b99483209d4e7876e8ff89b8a8d3053c978c169537ccda1f`)
establish that the 0x14-byte subobject at `[ESI+0x14]` is the PRNG holder used
by the wrapper.

**The XOR half of that reading is contradicted by the data.** In mode 0x02,
chunks whose header length is exactly `0x400` are copied verbatim: 203 entries
that mix `0x400` chunks with DEFLATE chunks decode to PNGs whose every chunk CRC
and IDAT inflate validate (section 9.6). If those bytes carried a PRNG XOR they
could not be valid PNG payload. Either `0xa89f80` takes the stored arm only under
a condition not yet identified, or the PRNG applies to the 2647 still-unresolved
entries only. Until that is settled, the production decoder does not apply any
XOR and the PRNG path above is an unexercised reading, not a behaviour.

### 9.1 Wrapper at `0xa89c90`

Allocates a buffer, calls `0xaef15c` (a thin forwarder to `0xa0f500`, an
SEH-protected allocator at `0xa648b0`), allocates a second buffer, then calls
the PRNG at `0xaa93e0` with the entry's `specialHash` as the seed.

### 9.2 PRNG at `0xaa93e0`

This is a 64-bit LCG, **not** ISAAC. An earlier revision of this document and
of the C++ implementation both claimed ISAAC; that mistake is what allowed the
mode dispatch to be wired to the wrong algorithm while 34 tests passed green,
because those tests were written from the implementation rather than from the
disassembly.

Seed preparation (32-bit), corrected from the bytes at `0xaa93eb`
(`ev_dd72ecf227305aee7420801d63a464968849b03d5ed1e79714a10fbbeb85f833`):

```
h = (((seed << 15) ^ seed) << 8) ^ (seed >> 9) ^ seed
```

The earlier transcription

```
h  = (seed << 15) ^ seed
h ^= (seed >> 9)
h  = (h << 8) ^ seed
```

is **wrong**: it shifts the `seed >> 9` term left by 8 as well. That error was
preserved in `src/data/codec.cpp` and `tools/isaac-archive.py` until the mode
0x02 retraction removed the PRNG path from production; the Python reference is
the surviving copy.

The 64-bit LCG state is initialised to `state_lo = h`, `state_hi = seed`
(bytes at `0xaa9406`; `XOR EAX,ESI` then `ADD EAX,ECX / ADC ECX,ESI`).
Each of the 256 iterations performs:

```
state = state * 0x5851f42d4c957f2d + 0x7f      (64-bit)
```

The multiplier was previously documented as `0x4c957f2d5851f42d`. The native
code pushes `0x5851f42d` first and `0x4c957f2d` second
(`ev_f45a036bf54ad8e5388809fdfe279f2481726b8b312bc91c570720e1db193d97`,
`ev_ff92aeb65ab4dd4497213617bee2c070fb258db5c9385a3087470008bdbe9446`);
under cdecl argument order these are the high and low words of the standard PCG
multiplier `0x5851f42d4c957f2d`. Both the C++ and the Python mirrored the
word-swapped value at the time of the finding; the C++ PRNG path has since been
deleted with the rest of the retracted whole-entry model.

and emits one 32-bit word:

```
n   = state_hi >> 27
v   = ((state >> 27) & 0xffffffff) ^ (state_hi >> 13)
out = rotate_right(v, n)
```

The rotation amount is the 5-bit field `state_hi >> 27`, **not**
`state & 31` as an earlier note in this file claimed — the disassembly at
`aa9450`–`aa9467` computes `32 - n` with `neg`/`and`, shifts left by that and
right by `n`, and ORs the halves, which is a right rotation.

The function returns 256 dwords (1024 bytes) per call. The caller is expected
to invoke it repeatedly for inputs longer than 1024 bytes.

Because the LCG state persists across calls, a payload longer than 1024 bytes is
XORed against one continuous keystream — not 1024 bytes of one stream followed
by a fresh stream restarting at the initial state.

### 9.3 Applying the keystream to the payload

The generated word is XORed into the entry payload four bytes at a time, in
little-endian order. If the payload length is not a multiple of 4, the final
group still consumes one keystream word and XORs only the bytes that fit:

```
for i in range(0, size, 4):        # NOT range(0, size - size % 4, 4)
    word = prng.next()
    for b in range(4):
        if i + b < size:
            payload[i + b] ^= (word >> (8 * b)) & 0xFF
```

Dropping the trailing partial group instead — the superficially equivalent
`size - size % 4` — diverges from the real decoder on precisely those payloads.
The differential test written for that bug was removed with the retracted model;
this section is retained as the record of the PRNG reading, not as behaviour the
build performs.

A `specialHash` of exactly 0 makes the first emitted word `0x00000000` (the seed
prep leaves `h` at 0 and the first state is `0x7f`), so such an entry would have
its first four payload bytes unobfuscated. Real name hashes are non-zero.

### 9.4 Implementations

| implementation | file |
|---|---|
| production C++ | `src/data/codec.cpp` (`ArchiveCodec::decode_chunked`) |
| reference walker | `tools/probe_mode2_chunks.py` (`walk`) |

`decode_chunked` takes the entry span and the declared size: it reads four-byte
chunk headers, copies `0x400`-length chunks verbatim, inflates every other chunk
with `inflateInit2(-15)`, and stops when the declared size is reached. It does not
require a deflate end marker on the final chunk, because the native decoder is
driven by the output buffer and stops as soon as the buffer is full.

The mode 0x02 PRNG implementation and its fixtures were removed with the
retraction in section 9.5. The old `codec_prng_matches_reference_decoder`
fixture pinned two implementations to each other while both were wrong; that is
exactly the failure mode section 9.2 describes. Chunk tests use
`tests/zip_fixture.hpp`, which builds real raw-DEFLATE streams with zlib, so the
assertions are against a third-party inflater rather than against our own output.

### 9.5 Measured status on the installed archives

Measured with `tools/probe_mode2_chunks.py` and the opt-in test
`archive_real_container_decodes_the_chunked_mode_0x02_arm`, which is silent in CI
and runs when `ISAEC_TBOI_ARCHIVE` names a real container.

`repentance.a` (4180 mode 0x02 entries):

| arm | entries | result |
|---|---|---|
| stored record header (§10) | 378 | copied verbatim; 378/378 are PNGs and 378/378 pass libpng |
| chunked, decoded | 1155 | 203 PNG, 859 XML, 20 text, 17 RIFF, 56 other; 203/203 PNGs pass full CRC + IDAT |
| chunked, unresolved | 2647 | no output: see below |

Both arms are covered by one command: the opt-in test reports
`4180 entries, 1533 decoded, 581 PNG, 581 PNG valid, 378 stored PNG`. The 581 is
203 chunked + 378 stored, and every one validates.

Two earlier claims in this document are retracted:

1. "Every mode 0x02 entry carries a nine-byte record header" — false. Only the
   378 stored entries match the header predicate; a chunked entry starts
   directly with its first four-byte chunk header.
2. "Stored flag (or `len == 0x400`) means memcpy then PRNG XOR" — the `0x400`
   chunks are verbatim, as the 203 PNG CRCs show. See section 9.0.

The header top bit (`raw >> 31`) is **not** a stored flag in the data: across all
1155 decoded entries it is set on the final chunk and nowhere else (`only_last =
1155`, `other = 0`, `noflag = 0`). It is treated as an end-of-entry marker and the
decoder ignores it, because the declared size already says where output stops.

### 9.6 Chunk framing (measured)

Chunked entries have no entry-level header. Their payload is a sequence of:

```
u32 LE  raw
        len  = raw & 0x7fffffff
        last = raw >> 31          (observed: final chunk only)
        len > 0x7ff                -> reject
len     bytes  payload

if len == 0x400: output += payload                      (verbatim, no XOR)
else:            output += inflate(payload, wbits=-15)  (independent stream)
stop when output size >= entry.size; truncate overshoot to entry.size
```

The stop condition is **output bytes**, never the sum of chunk lengths: a naive
sum walks past the entry and reads the next entry's table as a chunk header.
Chunk lengths in `repentance.a` are either `0x400` (stored) or 1..1024
(compressed); none exceeds `0x7ff`.

The 2647 unresolved entries contain `0x400` chunks, assemble to exactly their
declared size, and yet match none of PNG/OggS/RIFF/BMF/XML/zip/GIF/DDS/ID3/MThd/
PDF/Lua/ANM2 magics, with no printable-text variant. Their checksum column is not
a CRC32 of that plaintext. A brute force over 15 seed formulas × 3 seed
preparations × 2 multipliers × 5 state initialisations × 4 rotation/output
variants (1826 candidate entries, all scanning for an 8-byte magic) found zero
hits, as did mode 0x00 bogocrypt1 over the same bytes. They are therefore an
unresolved third arm. The decoder fails them explicitly instead of returning
noise, and no claim in this document depends on them.

### 9.7 Address correction for the PRNG chain (measured 2026-12-07)

The VAs quoted in §9.0-§9.2 for the PRNG do **not** resolve to PRNG code in the
shipped `isaac-ng.exe` (the same SHA256 as §9.0). Re-reading the image this
session found:

| quoted as | what is actually there |
|---|---|
| `0xaa93e0` PRNG | an LZ bit-reader / table routine |
| `0xa89d70` stored-block XOR | `int3` padding; `0xa89d80` is OpenGL texture code |
| `0xa89f80` MiniZ wrapper | stub to `0xb3b850` |

The real 64-bit LCG is at **`0xaca460`**, called from `0xaaad8a` and `0xaaae13`.
Its multiplier bytes `2d f4 51 58` / `2d 7f 95 4c` sit at file offsets
`0x6c98a1` / `0x6c98a6` -> VAs `0xaca4a1` / `0xaca4a6`. The seed preparation
and the 256-word generation loop match §9.2's written formulas, with one
addition: the output word is computed from the **old** state before the state is
advanced, then 256 dwords are stored.

Two further routines were not in the earlier chain:

- **`0xaca520`** refills a 256-dword table with ISAAC-like shifts
  (13, 6, 2, 16), state at `[ecx+0x804]` / `[ecx+0x808]`.
- **`0xaaae30`** walks that table one byte at a time and XORs it into the
  payload, refilling every 256 dwords through `0xaca520`.
- Class methods `0xaaad20` (seed 0) and `0xaaadb0` (seed argument) allocate a
  `0x810`-byte state and call `0xaca460`.

This makes the untested hypothesis for the 2647 unresolved entries: stored
chunks are XORed with the **table-refilled stream** (`0xaaae30` + `0xaca520`),
not with raw LCG words. The earlier 1826-candidate brute force in §9.5 varied
seed formulas but not this refill, so its zero-hit result does not rule it out.

Measured on failing entries this session: `repentance.a` entries 531-535 are
sequences of `0x400` chunks (flag set on the final chunk only), assemble to
exactly the declared size, and their payload is random-looking (printable ratio
~0.38, zero ratio ~0.005). Entry 536 starts with a compressed chunk (`len 232`)
but its declared size (17,863) exceeds its span (4,639) and inflate fails.
Entries 531-535 have no name in the shipped manifest. This is compatible with
"stored chunks are ciphertext whose arm is selected by a field not yet
identified" and is recorded here rather than acted on: **no XOR is applied by
the production decoder**, and no claim in this document depends on the third arm.

### 9.8 The mode 0x02 reader, read end to end

Decompiling the callers of the wrapper settles what feeds it, and sharpens the
contradiction above instead of resolving it.

`0xa88c20` initialises the reader. It resets the source offset
(`[esi+0x18]`), produced count (`[esi+0xc20]`), output position (`[esi+0xc1c]`)
and EOF flag (`[esi+0xc28]`), then switches on the mode byte at
`[[esi+4]+4]`:

| mode | action |
|---|---|
| 1 | LZ path (`0xaa64a0` then `0xaa6270`) |
| 2 | `0xaaadb0` with the entry's special hash `[entry+8]`, on the object at `[esi+0x14]`, then the source callback `entry+0xc` |
| other | seed `([entry+8] ^ 0xf9524287) \| 1`, same callback |

`0xa88cc0` is the mode-2 reader. Its object holds the source stream at
`[edi+0xc]`, the source offset at `[edi+0x18]`, a chunk buffer at `[edi+0x1c]`,
the output buffer at `[edi+0x81c]`, the produced count at `[edi+0xc20]`, the
output position at `[edi+0xc1c]`, the EOF flag at `[edi+0xc28]` and the PRNG
object at `[edi+0x14]`. Each step reads a `u32 raw`, sets
`len = raw & 0x7fffffff` and `flag = raw >> 31`, rejects `len >= 0x800`, reads
`len` bytes into `[edi+0x1c]`, and calls:

```
0xaab040(dst=[edi+0x81c], dst_size=0x400,
         src=[edi+0x1c], src_size=len, flag)
```

with `ecx = [edi+0x14]`, the special-hash-seeded PRNG object. `0xa89060` is the
same pattern for the streamed variant.

The wrapper itself is:

```
if (state->stored_flag == 0) {
    stored = (flag == 0 && src_size == dst_size);
    state->stored_flag = stored;
    if (!stored) {
        inflate(dst, dst_size, src, src_size, (flag ^ 1) * 2);
        return produced;
    }
}
memcpy(dst, src, src_size);
xor_stream(state, dst, src_size);   // 0xaaae30
return src_size;
```

So the stored arm is selected when the chunk is not the final chunk and its
length equals the 1024-byte destination. It copies the bytes and then XORs them
with the table-refilled stream. `0xaa6890`, the compressed arm, is a full
standard zlib inflater, which is what `decode_chunked` already does.

**The apparent contradiction is resolved by measurement.** Entries that decode
today contain no `0x400` chunks at all: across the 1155 decoded entries the
stored chunk count is zero (`decoded_with_stored = 0`). Every one of the 2647
entries that fail to decode contains at least one stored chunk
(`failing_with_stored = 2647`). The native stored arm therefore applies exactly
to the unresolved third arm and never touches a payload the production decoder
already decodes. §9.0's sentence about 203 PNGs mixing `0x400` chunks with
DEFLATE chunks is retracted: those PNGs are compressed-only. The "stored chunk
= copy" rule is a description of the *decoded* arm only; the native code XORs
the third arm after copying it.

Consequences for #110: compressed mode-2 chunks need standard zlib, not a
bespoke MiniZ port, and the corrected PRNG transcription applies to an arm the
1155 decoded entries do not exercise. The 2647 unresolved entries stay
unresolved, with this call path recorded so the next attempt starts from the
reader rather than from the seed brute force.

### 9.9 The stored-arm stream, transcribed and tested (measured 2026-12-07)

With the reader confirmed, the stored arm's obfuscation was transcribed
instruction by instruction from `0xaca460`, `0xaca600`, `0xaca520` and
`0xaaae30`, then applied to the third arm. The transcription is exact as far as
the disassembly shows:

- `0xaca460(seed)`: `h = ((seed<<15)^seed)<<8 ^ (seed>>9) ^ seed`; state
  `(h, seed)`; 256 times, emit `rotr32(((lo>>27)|(hi<<5)) ^ (hi>>13), hi>>27)`
  from the old state, then `state = state*0x5851f42d4c957f2d + 0x7f`; then call
  `0xaca600` and set the stream index byte to zero.
- `0xaca600`: eight accumulators seeded with
  `0x1367df5a, 0x95d90059, 0xc3163e4b, 0x0f421ad8,
   0xd92a4a78, 0xa51a3c49, 0xc4efea1b, 0x30609119`;
  two 32-pass mixing rounds over eight-word groups, first over the 256 LCG
  words writing `table[0..255]`, then over `table` rewriting it in place. The
  shift/add/xor order is bespoke (for example `c += d` before `b ^= c>>2`),
  not canonical Jenkins ISAAC-64; assuming the named algorithm silently
  changes the output.
- `0xaca520`: `count++`, `carry += count`, then per table slot
  `x=table[i]`, rotate `rng` by `i&3` shifts `{13,6,2,16}`, `rng ^= r`,
  `rng += table[(i-128)&255]`, `table[i] = table[(x>>2)&255] + rng + carry`,
  `carry = table[(table[i]>>10)&255] + x`, `mem[i] = carry`.
- `0xaaae30`: one output byte per keystream byte, words consumed
  little-endian from `mem[]`; refill through `0xaca520` after word 255 and
  reset the index.
- Seed path: `0xa88c20` mode 2 calls `0xaaadb0` with the entry's `[entry+8]`
  field (the `specialHash` column) on the object at `[reader+0x14]`.

Tested on `repentance.a` entry 531 (7730 bytes = 7 x 1024 stored + 562 final,
`flag` set) and entry 532 (5430 bytes), with seeds `specialHash`, `nameHash`,
`checksum`, `offset`, zero, one, and `(specialHash ^ 0xf9524287) | 1`. Every
result stayed random: printable ratio 0.371-0.398, zero ratio 0.003-0.005, no
PNG/XML/RIFF/Ogg magic and no zlib-inflatable output. A head-magic scan over
the 1818 entries whose first chunk is 1024 bytes, five seeds each, found only
single-byte `{` and `[` hits at noise frequency and no multi-byte magic.

So the framing, the destination size and the special-hash seeding are all
confirmed, but the keystream is still not reproduced. The remaining candidates
are: the in-memory `[entry+8]` is not the on-disk field read here; the stream
word source, index or refill ordering still differs from the transcription;
or the third arm's plaintext is itself binary or compressed and has no
recognisable magic. None is established. The next probe with signal is to stop
at `0xaab040` in a running game and dump the PRNG object and the entry header
for one failing entry, instead of searching more seed formulas. Until then the
production decoder must keep failing these entries explicitly.

Consequences for #110: compressed mode-2 chunks need standard zlib (`0xaa6890`),
not a bespoke MiniZ port, and the corrected PRNG transcription applies only to
the 2647 unresolved stored-chunk entries.

## 10. The mode 0x02 stored-record header

Some mode 0x02 entries do not begin with their payload. Those carry a nine-byte
header that declares the payload to be *stored* — present in the archive in the
clear, with no cipher applied at all. The other entries start directly with a
four-byte chunk header (section 9.6); a previous revision of this section said
every entry carries this header, which was wrong.

### 10.1 Layout

```
[0:2]  u16 LE   size + 5
[2]    0x00
[3]    0x80 when stored, 0x00 when obfuscated
[4]    variant selector
[5:7]  u16 LE   size
[7]    ~size & 0xFF
[8]    0xfd or 0xfc
```

`size` is the recorded entry size. For a stored entry the payload is exactly
`size` bytes starting at `offset + 9`. Verified on 13 entries: the PNG chunk walk
ends at `offset + 9 + size` every time. Measured across the whole archive, 378 of
4180 `repentance.a` entries match the predicate in 10.2 and all 378 payloads are
PNG in the clear; the same test finds 378/378 pass libpng, so the header and the
plaintext arm are both confirmed rather than inferred.

### 10.2 The stored predicate

`header[0:2] == size + 5` selects stored entries exactly. Counting it over the
installed archives:

| archive | mode | entries | stored | PNG magics present in the blob |
|---|---|---|---|---|
| `repentance.a` | 0x02 | 4180 | 378 | 378 |
| `afterbirthp.a` | 0x02 | 10353 | 598 | 598 |
| `afterbirth.a` | 0x02 | 2647 | 0 | 0 |

The counts agree, so this is the flag rather than a heuristic. Two independent
signals agree with it: `header[3]` is bimodal over the same entries (3691 zeroes
against 489 set bytes in `repentance.a`), and `header[7] == ~size & 0xFF` held
for every stored entry inspected.

### 10.3 What it buys

965 PNGs across `repentance.a` and `afterbirthp.a` are recoverable with no codec
involved at all. Decoding the first 400 stored entries of each archive, 378/378
and 399/400 came out with every chunk CRC valid, an IDAT that inflates cleanly,
and a PNG length equal to the recorded `size`.

`tools/isaac-archive.py` exposes this as `RECORD_HEADER_SIZE`,
`record_header()` and `is_stored()`; `extract` on a stored entry reports
`stored (no cipher)` and `list` summarises the stored count per archive.

## 11. Entry names

Names are recoverable. `+0x00` of the entry is a 32-bit hash of the resource
path, and the algorithm is djb2-add seeded with 5381 over the path string
including its extension:

```python
def resource_name_hash(path: str) -> int:
    h = 5381
    for byte in path.lower().encode("latin-1", "replace"):
        h = (h * 33 + byte) & 0xFFFFFFFF
    return h
```

Note that `+0x04` is *not* the upper half of a 64-bit name hash — it is the
per-entry cipher seed used by modes 0x00 and 0x02. Section 5 originally guessed
otherwise, from a sweep of nine algorithms that could not match it. They could
not match it because they were being asked for a 64-bit result.

### 11.1 The corpus

The modding `ResourceExtractor` ships a complete list of extractable resource
paths at `tools/ResourceExtractor/filelist.txt` relative to the game install
(1,035,552 bytes, 18,926 paths on the current install; three byte-identical
copies, `filelist.txt`, `macOS/filelist.txt` and `Linux/filelist.txt`, all
SHA-256 `4cad0970…f57a30a`). Hashing all of them yields 18,926 distinct values
with zero collisions, so the
hash is injective over the known corpus and a single match is unambiguous.

`tools/isaac-archive.py` uses it as `resource_name_hash()` plus
`load_name_table()`, and exposes `--names` on both `list` and `extract`. The
table is located by, in order: an explicit argument, the `ISAEC_FILELIST`
environment variable, then auto-discovery at
`<install>/tools/ResourceExtractor/filelist.txt`. No flag is needed in practice.

### 11.2 Coverage

22,323 of 27,361 entries across the 22 installed archives resolve: **81.59%**.
(An earlier revision recorded 22,186 of 27,236 = 81.46% against the 18,789-path
manifest of a previous game version; the manifest and 125 entries have since
been added by an update, so that figure is superseded, not wrong.)

| archive | mode | resolved | entries | % |
|---|---|---|---|---|
| `repentance_de.a` | 0x02 | 888 | 888 | 100.00% |
| `repentance_es.a` | 0x02 | 834 | 834 | 100.00% |
| `repentance_fr.a` | 0x02 | 914 | 914 | 100.00% |
| `repentance_jp.a` | 0x02 | 845 | 845 | 100.00% |
| `repentance_kr.a` | 0x02 | 896 | 896 | 100.00% |
| `repentance_ru.a` | 0x02 | 875 | 875 | 100.00% |
| `repentance_zh.a` | 0x02 | 941 | 941 | 100.00% |
| `videos.a` | 0x00 | 17 | 17 | 100.00% |
| `animations.a` | 0x01 | 1 | 1 | 100.00% |
| `afterbirthp.a` | 0x02 | 10322 | 10353 | 99.70% |
| `music.a` | 0x00 | 82 | 83 | 98.80% |
| `afterbirth_jp.a` | 0x02 | 393 | 404 | 97.28% |
| `afterbirthp_jp.a` | 0x02 | 166 | 176 | 94.32% |
| `graphics.a` | 0x00 | 2060 | 2300 | 89.57% |
| `afterbirth.a` | 0x02 | 2396 | 2647 | 90.52% |
| `config.a` | 0x01 | 21 | 24 | 87.50% |
| `afterbirth_kr.a` | 0x02 | 458 | 657 | 69.71% |
| `sfx.a` | 0x00 | 205 | 301 | 68.11% |
| `fonts.a` | 0x01 | 6 | 10 | 60.00% |
| `rooms.a` | 0x01 | 3 | 13 | 23.08% |
| `afterbirthp_kr.a` | 0x02 | 0 | 2 | 0.00% |
| `repentance.a` | 0x02 | 0 | 4180 | 0.00% |

The four entries that resolve at 100% in the localized archives pin the
namespace convention: `repentance_de.a` entry 0 is
`resources.de/gfx/backdrop/controls.png`. Paths are stored and hashed
lower-cased.

`graphics.a` entry 0, `0x503f9b44`, is
`resources/font/pftempestasevencondensed_0.png`. That is confirmed
independently by content: the entry decodes to a 512x256 RGBA PNG, which is a
font atlas page, and the matching `pftempestasevencondensed.fnt` sits in
`fonts.a` as its entry 0.

### 11.3 The `repentance.a` gap

The main DLC archive resolves nothing at all. This is *not* a hash failure.
Its 4,180 entry hashes are disjoint from `filelist.txt`, and also disjoint from
`afterbirthp.a` and `afterbirth.a`. Zero overlap is exactly what a correct hash
over absent paths predicts — 4,180 x 18,926 / 2^32 is about 1.8% of accidental
collisions — so the paths are simply not enumerated by the base-game extractor,
while `afterbirthp.a` is 99.70% named because Afterbirth+ shipped folded into
the same install.

Attempts that found nothing new: regex-harvesting resource paths from all 4,357
text files under `mods/`, `resources/`, `data/` and `tools/` (0 of 4,180);
harvesting from partially decoded LZW XML (0); searching the install for any
other path manifest (only the three identical `filelist.txt` copies exist).

4,180 entries, 15% of the total, stay unnamed. Recovering them needs a path
manifest for the DLC itself, which the game does not ship in a readable form.
