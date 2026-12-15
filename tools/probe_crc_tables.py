#!/usr/bin/env python3
"""Locate the standard zlib CRC-32 table(s) and every code import of them.

Why this exists
---------------
`docs/arch000-format.md` §7.1 records that the ARCH000 index `crc` column is
content-derived but matches none of eight candidate folds, including on mode
`0x00`, whose codec is independently verified. Issue #185 asks a narrower
question than "what is the fold": **is there a writer in the shipped
executable at all?**

This probe answers only the reference question. It finds the exact 1024-byte
standard zlib CRC-32 table by content, maps each hit to a VA through
`pe_vaddr.py`, and scans executable sections for 4-byte immediates equal to
that VA. It carries a positive control (a string known to be referenced) so a
zero result is meaningful.

What it does NOT establish
--------------------------
- A byte match is a *candidate* reference, not a decoded instruction. It can
  match inside an instruction or in data embedded in `.text`.
- It does not name the containing function or say whether a hit is a PNG chunk
  CRC, a MiniZ stream check, or an index writer. Pair it with a disassembler.
- A zero hit does not exclude an address computed at run time. It excludes a
  literal immediate, which is the idiom every other caller in this binary uses.

Usage:
    tools/probe_crc_tables.py /path/to/isaac-ng.exe
    tools/probe_crc_tables.py --expect-sha256 c8337b9... /path/to/isaac-ng.exe
"""
from __future__ import annotations

import argparse
import hashlib
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from pe_vaddr import PEImage  # noqa: E402

EXECUTE = 0x20000000
CONTROL_STRING = b"Not a PNG file\x00"


def crc32_table() -> bytes:
    """The standard reflected CRC-32 table (polynomial 0xEDB88320)."""
    out = bytearray()
    for n in range(256):
        c = n
        for _ in range(8):
            c = (c >> 1) ^ (0xEDB88320 if c & 1 else 0)
        out += struct.pack("<I", c)
    return bytes(out)


def find_all(haystack: bytes, needle: bytes) -> list[int]:
    hits: list[int] = []
    start = 0
    while True:
        i = haystack.find(needle, start)
        if i < 0:
            return hits
        hits.append(i)
        start = i + 1


def executable_hits(pe: PEImage, va: int) -> list[tuple[str, int, int]]:
    """Candidate 4-byte immediates equal to `va`, only in executable sections."""
    needle = struct.pack("<I", va)
    hits: list[tuple[str, int, int]] = []
    for s in pe.sections:
        if not (s.characteristics & EXECUTE):
            continue
        raw = pe.data[s.raw_offset : s.file_end]
        for i in find_all(raw, needle):
            offset = s.raw_offset + i
            hits.append((s.name, offset, pe.rva_to_va(s.vma + i)))
    return hits


def all_hits(pe: PEImage, needle: bytes) -> list[tuple[str, int, int]]:
    hits: list[tuple[str, int, int]] = []
    for s in pe.sections:
        raw = pe.data[s.raw_offset : s.file_end]
        for i in find_all(raw, needle):
            offset = s.raw_offset + i
            hits.append((s.name, offset, pe.rva_to_va(s.vma + i)))
    return hits


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("binary", type=Path)
    ap.add_argument("--expect-sha256", default=None)
    args = ap.parse_args()

    pe = PEImage(args.binary)
    digest = hashlib.sha256(pe.data).hexdigest()
    print(f"binary   {pe.path}")
    print(f"sha256   {digest}")
    if args.expect_sha256 and digest != args.expect_sha256:
        print(f"FAIL     expected sha256 {args.expect_sha256}", file=sys.stderr)
        return 1

    overlaps = pe.overlaps()
    print(f"sections {len(pe.sections)}  overlaps={len(overlaps)}")
    for a, b, lo, hi in overlaps:
        print(f"  OVERLAP {a}/{b} 0x{lo:08x}..0x{hi:08x}")

    table = crc32_table()
    offsets = find_all(pe.data, table)
    print(f"crc32 table hits (exact 1024 bytes): {len(offsets)}")
    if not offsets:
        print("FAIL     no standard CRC-32 table found", file=sys.stderr)
        return 1

    for i, offset in enumerate(offsets, 1):
        # Resolve from the file offset, not from a VA: `PEImage.candidates`
        # takes an RVA while `offset_to_va` returns an absolute VA, and mixing
        # the two is the exact trap `pe_vaddr.py` documents.
        claims = [
            s
            for s in pe.sections
            if s.raw_offset <= offset < s.file_end
        ]
        if len(claims) != 1:
            print(
                f"FAIL     table {i} at file 0x{offset:08x} is claimed by "
                f"{[s.name for s in claims]}",
                file=sys.stderr,
            )
            return 1
        section = claims[0].name
        va = pe.rva_to_va(claims[0].vma + (offset - claims[0].raw_offset))
        refs = executable_hits(pe, va)
        literals = all_hits(pe, struct.pack("<I", va))
        print(
            f"table {i}  file=0x{offset:08x} va=0x{va:08x} "
            f"section={section}  exec-refs={len(refs)}  all-literal-hits={len(literals)}"
        )
        for sec, ref_off, ref_va in refs:
            print(f"  ref  {sec}  file=0x{ref_off:08x}  va=0x{ref_va:08x}")

    ctl_offsets = find_all(pe.data, CONTROL_STRING)
    if not ctl_offsets:
        print(f"FAIL     control string not found: {CONTROL_STRING!r}", file=sys.stderr)
        return 1
    ctl_offset = ctl_offsets[0]
    ctl_va = pe.offset_to_va(ctl_offset)
    ctl_refs = executable_hits(pe, ctl_va)
    print(
        f"control  {CONTROL_STRING!r} file=0x{ctl_offset:08x} "
        f"va=0x{ctl_va:08x} exec-refs={len(ctl_refs)}"
    )
    if not ctl_refs:
        print(
            "FAIL     positive control has zero references; the scan cannot be trusted",
            file=sys.stderr,
        )
        return 1

    print("OK       table finder and immediate scan both produced their controls")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
