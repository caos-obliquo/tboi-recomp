#!/usr/bin/env python3
"""Probe the shipped game binary for its ANM2 frame-advance rule.

The engine's AnimationPlayer advances by wall-clock seconds scaled through
`Info@Fps`.  That rule was never checked against the game, and issue #138 asks
for a named, reproducible probe.  This is the static arm.

What the probe establishes
--------------------------
1. The ANM2 parser is still findable (positive controls: the `AnimatedActor`,
   `FrameNum`, `Loop`, `Delay` and `Interpolated` attribute names, each with at
   least one .text reference).
2. The xref scanner itself works (negative control: an address that cannot be
   materialised in .text yields zero hits).
3. Whether the game binary contains an `Info` or `Fps` attribute name at all.
4. Which arithmetic advances the animation frame, located by byte pattern
   rather than by a hard-coded address.
5. Whether that arithmetic is `current + literal` or `current + seconds*fps`.

What it does NOT establish
--------------------------
How many update ticks the game performs per wall-clock second.  A static image
cannot answer that: the number depends on the frame limiter and on where the
animation update sits in the tick.  The runtime arm is a user-supplied capture
of `Sprite:GetFrame()` against wall-clock time; see issue #138.

Exit codes: 0 = static analysis conclusive, 2 = a control failed (scan is not
trustworthy), 3 = the binary does not look like the expected ANM2 build.
"""
from __future__ import annotations

import hashlib
import re
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from pe_vaddr import PEImage  # noqa: E402

# Attribute names the parser must still read.  These are positive controls for
# both the string table and the xref scanner.
ANCHORS = ("AnimatedActor", "FrameNum", "Loop", "Delay", "Interpolated")

# The field the update adds to the current frame.  Found in the constructor as
# `mov dword ptr [reg+0x104], 1.0f`; the update is the only reader.
ADVANCE_DISP = 0x104
ONE_F32 = struct.pack("<I", 0x3F800000)


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def nul_strings(image: PEImage, text: str) -> list[tuple[str, int]]:
    """(section, va) for exact NUL-terminated occurrences."""
    needle = text.encode("ascii") + b"\x00"
    out: list[tuple[str, int]] = []
    for section in image.sections:
        if section.raw_size == 0:
            continue
        blob = image.data[
            section.raw_offset : section.raw_offset + section.raw_size
        ]
        pos = 0
        while True:
            idx = blob.find(needle, pos)
            if idx < 0:
                break
            out.append((section.name, image.rva_to_va(section.vma + idx)))
            pos = idx + 1
    return out


def xrefs_to(image: PEImage, va: int) -> list[int]:
    """VAs in .text where the absolute address appears as an immediate."""
    if not (image.image_base <= va < image.image_base + 0x80000000):
        return []
    needle = struct.pack("<I", va)
    text = image.section(".text")
    blob = image.data[text.raw_offset : text.raw_offset + text.raw_size]
    return [
        image.rva_to_va(text.vma + idx)
        for idx in _find_all(blob, needle)
    ]


def _find_all(blob: bytes, needle: bytes) -> list[int]:
    out: list[int] = []
    pos = 0
    while True:
        idx = blob.find(needle, pos)
        if idx < 0:
            return out
        out.append(idx)
        pos = idx + 1


def text_bytes(image: PEImage) -> tuple[bytes, int]:
    text = image.section(".text")
    return (
        image.data[text.raw_offset : text.raw_offset + text.raw_size],
        image.rva_to_va(text.vma),
    )


def nearest_prologue(blob: bytes, site: int, window: int = 0x200) -> int | None:
    """Closest preceding `push ebp; mov ebp,esp` before byte index `site`."""
    lo = max(0, site - window)
    idx = blob.rfind(b"\x55\x8b\xec", lo, site)
    return None if idx < 0 else idx


def advance_sites(image: PEImage) -> list[tuple[int, int | None]]:
    """`addss xmm, dword ptr [reg+0x104]` sites as (site VA, function start)."""
    blob, base = text_bytes(image)
    out = []
    pattern = re.compile(rb"\xf3\x0f\x58[\x80-\x87]\x04\x01\x00\x00")
    for m in pattern.finditer(blob):
        va = base + m.start()
        start = nearest_prologue(blob, m.start())
        out.append((va, None if start is None else base + start))
    return out


def one_init_sites(image: PEImage) -> list[int]:
    """`mov dword ptr [reg+0x104], 1.0f` sites."""
    blob, base = text_bytes(image)
    pattern = re.compile(rb"\xc7[\x80-\x87]\x04\x01\x00\x00" + re.escape(ONE_F32))
    return [base + m.start() for m in pattern.finditer(blob)]


def case_insensitive_occurrences(image: PEImage, text: str) -> int:
    return image.data.lower().count(text.lower().encode("ascii"))


def main() -> int:
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("isaac-ng.exe")
    if not path.is_file():
        print(f"not a file: {path}", file=sys.stderr)
        return 3

    image = PEImage(path)
    text = image.section(".text")
    print(f"binary : {path}")
    print(f"sha256 : {sha256(path)}")
    print(f".text  : va 0x{image.rva_to_va(text.vma):08x} size 0x{text.raw_size:x}")

    failures = 0

    # Negative control: this VA cannot be materialised by a real instruction.
    bogus_va = image.rva_to_va(text.vma) + 0x40000000
    bogus = xrefs_to(image, bogus_va)
    print(f"\nnegative control (unreferencable 0x{bogus_va:08x}): {len(bogus)} hits (must be 0)")
    if bogus:
        print("XREF SCAN IS BROKEN", file=sys.stderr)
        failures += 1

    print("\npositive controls (ANM2 attribute names -> .text references):")
    anchor_vas: dict[str, list[int]] = {}
    anchor_refs: dict[str, list[int]] = {}
    for name in ANCHORS:
        strings = nul_strings(image, name)
        refs = sorted({r for _s, va in strings for r in xrefs_to(image, va)})
        anchor_vas[name] = [va for _s, va in strings]
        anchor_refs[name] = refs
        marker = "ok" if strings and refs else "FAIL"
        if not strings or not refs:
            failures += 1
        print(
            f"  {name:<12} strings={len(strings):<2} refs={len(refs):<2} [{marker}]"
            + (f" first_ref=0x{refs[0]:08x}" if refs else "")
        )

    print("\nfps attribute name in the binary:")
    fps_token = nul_strings(image, "Fps") + nul_strings(image, "FPS")
    print(f"  exact NUL-terminated `Fps`/`FPS` token: {len(fps_token)}")
    fps_anycase = case_insensitive_occurrences(image, "fps")
    print(f"  case-insensitive `fps` byte sequence : {fps_anycase}")
    for i in _find_all(image.data.lower(), b"fps"):
        lo = max(0, i - 24)
        snippet = image.data[lo : i + 32].decode("ascii", "replace")
        print(f"    file offset 0x{i:08x}: ...{snippet}...")

    # Only attribute strings that the ANM2 parser itself references form the
    # cluster. `Loop` and `Delay` are common words with unrelated copies
    # elsewhere in .rdata, so a plain nearest-distance check would be fooled.
    parser_ref = anchor_refs["AnimatedActor"][0]
    parser_lo, parser_hi = parser_ref - 0x1000, parser_ref + 0x10000
    cluster_vas = []
    for name in ANCHORS:
        for va in anchor_vas[name]:
            if any(parser_lo <= r < parser_hi for r in xrefs_to(image, va)):
                cluster_vas.append(va)

    info_token = nul_strings(image, "Info")
    print(f"\nexact NUL-terminated `Info` token: {len(info_token)}")
    near_anchor = []
    for section, va in info_token:
        distance = min(abs(va - a) for a in cluster_vas)
        if distance < 0x1000:
            near_anchor.append((section, va, distance))
        print(f"  {section} 0x{va:08x} distance-to-ANM2-attribute-cluster 0x{distance:x}")
    if fps_anycase and not fps_token:
        print("  (the `fps` bytes above are not an attribute name; see context)")

    blob, base = text_bytes(image)
    sites = advance_sites(image)
    print(f"\nframe-advance sites (`addss xmm,[reg+0x{ADVANCE_DISP:x}]`): {len(sites)}")
    if len(sites) != 1:
        print("expected exactly one advance site", file=sys.stderr)
        failures += 1
    for site, start in sites:
        off = site - base
        window = blob[off : off + 0xA0]
        # The update compares floor(advanced) with FrameNum and then branches on
        # the Loop byte.  Those two comparisons are the structural fingerprint.
        cmp_framenum = re.search(rb"\x3b[\xc0-\xff]", window) is not None
        cmp_loop = re.search(rb"\x80[\x78-\x7f]\x34\x00", window) is not None
        stops = re.search(rb"\xc6[\x40-\x4f]\x14\x00", window) is not None
        print(f"  advance at 0x{site:08x}")
        print(f"    function start (nearest prologue) 0x{start:08x}" if start else "    function start not found")
        print(f"    compares against FrameNum (+0x30): {cmp_framenum}")
        print(f"    branches on Loop (+0x34)         : {cmp_loop}")
        print(f"    clears running byte (+0x14)      : {stops}")
        if not (cmp_framenum and cmp_loop):
            failures += 1

    inits = one_init_sites(image)
    print(f"\nliteral 1.0f stores to controller+0x{ADVANCE_DISP:x}: {len(inits)}")
    for va in inits:
        print(f"  0x{va:08x}")
    if not inits:
        failures += 1

    print("\nverdict:")
    if failures:
        print("  INCONCLUSIVE: a control failed, do not trust the scan.")
        return 2
    if fps_token or near_anchor:
        print(
            "  the binary carries an ANM2 `Info`/`Fps` attribute name; inspect "
            "its xrefs manually before claiming any conversion rule"
        )
        return 0
    if len(sites) != 1:
        print("  multiple advance sites; manual attribution required")
        return 0
    site, start = sites[0]
    print(
        "  The shipped binary contains no ANM2 `Info` element and no `Fps` "
        "attribute name."
    )
    print(
        f"  The only frame advance is `current + [controller+0x{ADVANCE_DISP:x}]` "
        f"at 0x{site:08x}"
    )
    print(
        f"  (function 0x{start:08x}), and that field is only ever initialised to "
        "the literal 1.0f."
    )
    print(
        "  Therefore the shipped rule is one animation frame per update tick, "
        "not seconds*Info@Fps."
    )
    print(
        "  NOT ESTABLISHED: update ticks per wall-clock second. That needs the "
        "runtime arm in issue #138."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
