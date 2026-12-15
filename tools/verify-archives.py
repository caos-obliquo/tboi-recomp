#!/usr/bin/env python3
"""Score the ARCH000 index checksum column against our own decoder.

The index of every ARCH000 archive carries a 32-bit value per entry that this
project has so far treated as a checksum without ever demonstrating it. This
tool is the demonstration attempt: it decodes every entry with the reader in
``tools/isaac-archive.py`` and asks which candidate fold of the decoded bytes
reproduces that column.

Four outcomes are counted separately and are never merged, because they mean
different things:

* ``verified``      -- the entry decoded and a candidate fold matched the column
* ``crc-mismatch``  -- the entry decoded, but no candidate fold matched
* ``size-mismatch`` -- the entry decoded to a different length than recorded
                       (so its bytes are not the asset and are never folded)
* ``decode-failed`` -- the entry did not decode at all

Mode 0x00 is the positive control. Its codec is verified, so a correct fold has
to score near 100% there; if it does not, the fold is wrong and every other
number in this output is meaningless. The tool says so itself rather than
leaving the reader to infer it.

Nothing here is transcribed from another implementation. The candidate folds
are the standard published functions (zlib CRC-32, FNV-1a, djb2, Adler-32) plus
the two ways a per-entry seed could enter a CRC. Measured results, including
the failure to identify the fold, are recorded in docs/arch000-format.md
section 7.

Usage:
    verify-archives.py [--install-dir DIR] [archive.a ...]
    verify-archives.py --manifest /tmp/opencode/manifest.jsonl

Exits 0 when every archive parsed and was scored, 0 when no archives were found
at all (CI has no game), and 2 when a container invariant failed.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import struct
import sys
import zlib
from pathlib import Path

HEADER_SIZE = 14
ENTRY_SIZE = 20
OFFSET_MODE = 7
OFFSET_INDEX = 8
OFFSET_COUNT = 12
MAGIC = b"ARCH000"

DEFAULT_INSTALL = Path(
    "/home/caos/.local/share/Steam/steamapps/common/"
    "The Binding of Isaac Rebirth/resources/packed"
)

BUCKETS = ("verified", "crc-mismatch", "size-mismatch", "decode-failed")


def load_reader():
    """Import tools/isaac-archive.py, whose name is not a module identifier."""
    path = Path(__file__).resolve().parent / "isaac-archive.py"
    spec = importlib.util.spec_from_file_location("isaac_archive", path)
    if spec is None or spec.loader is None:
        raise SystemExit(f"cannot load reader at {path}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def fnv1a32(data: bytes) -> int:
    value = 0x811C9DC5
    for byte in data:
        value ^= byte
        value = (value * 0x01000193) & 0xFFFFFFFF
    return value


def djb2_add(data: bytes, seed: int = 5381) -> int:
    value = seed
    for byte in data:
        value = (value * 33 + byte) & 0xFFFFFFFF
    return value


def djb2_xor(data: bytes, seed: int = 5381) -> int:
    value = seed
    for byte in data:
        value = ((value * 33) ^ byte) & 0xFFFFFFFF
    return value


def crc32_xor_seed(data: bytes, seed: int) -> int:
    return zlib.crc32(data) ^ seed


def crc32_init_seed(data: bytes, seed: int) -> int:
    return zlib.crc32(data, seed)


def crc32_xor_bytes(data: bytes, seed: int) -> int:
    """XOR the first four bytes with the seed before folding, little endian."""
    if len(data) < 4:
        return zlib.crc32(data)
    word = struct.unpack_from("<I", data, 0)[0] ^ seed
    return zlib.crc32(struct.pack("<I", word) + data[4:])


# Plain folds take only the data; seeded folds also take the entry's seed.
ALL_FOLDS = [
    ("crc32", lambda data, seed: zlib.crc32(data)),
    ("fnv1a32", lambda data, seed: fnv1a32(data)),
    ("djb2-add", lambda data, seed: djb2_add(data)),
    ("djb2-xor", lambda data, seed: djb2_xor(data)),
    ("adler32", lambda data, seed: zlib.adler32(data)),
    ("crc32^seed", lambda data, seed: crc32_xor_seed(data, seed)),
    ("crc32(init=seed)", lambda data, seed: crc32_init_seed(data, seed)),
    ("crc32(data^seed)", lambda data, seed: crc32_xor_bytes(data, seed)),
]


class InvariantError(Exception):
    pass


def parse_container(path: Path):
    """Parse and check the invariants that are independent of any codec."""
    blob = path.read_bytes()
    if len(blob) < HEADER_SIZE:
        raise InvariantError(f"{path.name}: shorter than the 14-byte header")
    if blob[: len(MAGIC)] != MAGIC:
        raise InvariantError(f"{path.name}: bad magic {blob[:8]!r}")
    mode = blob[OFFSET_MODE]
    index_offset = struct.unpack_from("<I", blob, OFFSET_INDEX)[0]
    count = struct.unpack_from("<H", blob, OFFSET_COUNT)[0]
    if count == 0:
        raise InvariantError(f"{path.name}: zero entries")
    if index_offset < HEADER_SIZE:
        raise InvariantError(f"{path.name}: index starts inside the header")
    if index_offset + count * ENTRY_SIZE != len(blob):
        raise InvariantError(
            f"{path.name}: index {index_offset}+{count}*20 != file size {len(blob)}"
        )
    entries = [
        struct.unpack_from("<5I", blob, index_offset + i * ENTRY_SIZE)
        for i in range(count)
    ]
    if entries[0][2] != HEADER_SIZE:
        raise InvariantError(f"{path.name}: first payload at {entries[0][2]}, not 14")
    # Only the offset column bounds payloads. The size column is NOT a payload
    # length in the compressed modes: mode 0x01 records the decompressed length
    # and mode 0x02 records the decoded length, both of which routinely exceed
    # the bytes actually stored, so `offset + size <= index_offset` is false by
    # design (measured: the last entries of every mode 0x01/0x02 archive fail
    # it). The real invariant is that every payload *starts* before the index
    # and that the offsets never go backwards; spans come from the neighbour.
    previous = HEADER_SIZE
    for index, entry in enumerate(entries):
        _, _, offset, _, _ = entry
        if offset < previous:
            raise InvariantError(f"{path.name}: offset column not ascending at {index}")
        if offset >= index_offset:
            raise InvariantError(
                f"{path.name}: entry {index} starts at or past the index "
                f"({offset} >= {index_offset})"
            )
        previous = offset
    return blob, mode, entries


def score_archive(reader, path: Path, manifest, folds):
    blob, mode, entries = parse_container(path)
    counts = {
        "entries": len(entries),
        "decoded": 0,
        "scored": 0,
        "size-mismatch": 0,
        "decode-failed": 0,
    }
    verified = {name: 0 for name, _ in folds}
    for index, entry in enumerate(entries):
        hash_lo, seed, offset, size, checksum = entry
        span = reader.asset_span(entries, index, len(blob))
        record = {
            "archive": path.name,
            "index": index,
            "hash": f"0x{hash_lo:08x}",
            "seed": f"0x{seed:08x}",
            "offset": offset,
            "size": size,
            "span": span,
            "checksum": f"0x{checksum:08x}",
            "state": None,
            "decoded_size": None,
            "matched": [],
            "folds": {},
        }
        try:
            data = reader.decode_entry(blob, mode, entry, span)
        except Exception as error:  # Malformed, zlib.error, struct.error, ...
            record["state"] = "decode-failed"
            record["error"] = f"{type(error).__name__}: {error}"
            counts["decode-failed"] += 1
            if manifest:
                manifest.write(json.dumps(record) + "\n")
            continue
        counts["decoded"] += 1
        record["decoded_size"] = len(data)
        if len(data) != size:
            record["state"] = "size-mismatch"
            counts["size-mismatch"] += 1
        else:
            counts["scored"] += 1
            matches = []
            for name, fold in folds:
                value = fold(data, seed) & 0xFFFFFFFF
                record["folds"][name] = f"0x{value:08x}"
                if value == checksum:
                    verified[name] += 1
                    matches.append(name)
            record["matched"] = matches
            record["state"] = "verified" if matches else "crc-mismatch"
        if manifest:
            manifest.write(json.dumps(record) + "\n")
    return mode, counts, verified


def format_table(scores, fold_names):
    """Per-mode table: rows are modes, columns are candidate folds."""
    header = ["mode", "entries", "decoded", "scored", "size-mism", "decode-failed"]
    header += fold_names
    widths = [max(len(h), 7) for h in header]
    lines = ["  ".join(h.ljust(w) for h, w in zip(header, widths))]
    for mode in sorted(scores):
        counts, verified = scores[mode]
        row = [
            f"0x{mode:02x}",
            str(counts["entries"]),
            str(counts["decoded"]),
            str(counts["scored"]),
            str(counts["size-mismatch"]),
            str(counts["decode-failed"]),
        ]
        row += [str(verified[name]) for name in fold_names]
        lines.append("  ".join(v.ljust(w) for v, w in zip(row, widths)))
    return "\n".join(lines)


def best_fold(scores, fold_names):
    """The candidate with the most matches over all decoded entries."""
    totals = {name: sum(scores[m][1][name] for m in scores) for name in fold_names}
    scored = sum(scores[m][0]["scored"] for m in scores)
    name = max(totals, key=lambda n: totals[n])
    return name, totals[name], scored


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("archives", nargs="*", type=Path)
    parser.add_argument("--install-dir", type=Path, default=DEFAULT_INSTALL)
    parser.add_argument("--manifest", type=Path, help="write one JSON object per entry")
    parser.add_argument(
        "--fold", action="append", choices=[n for n, _ in ALL_FOLDS],
        help="restrict scoring to these folds (default: all)",
    )
    args = parser.parse_args(argv)

    folds = [(n, f) for n, f in ALL_FOLDS if not args.fold or n in args.fold]
    fold_names = [n for n, _ in folds]

    archives = args.archives or sorted(args.install_dir.glob("*.a"))
    if not archives:
        print(f"no archives under {args.install_dir}; nothing to verify")
        print("(expected on CI, which has no game install)")
        return 0

    reader = load_reader()
    manifest = args.manifest.open("w") if args.manifest else None
    scores = {}
    failures = []
    try:
        for path in archives:
            try:
                mode, counts, verified = score_archive(reader, path, manifest, folds)
            except InvariantError as error:
                failures.append(str(error))
                print(f"{path.name}: INVARIANT FAILURE: {error}")
                continue
            scores.setdefault(mode, (
                {
                    "entries": 0,
                    "decoded": 0,
                    "scored": 0,
                    "size-mismatch": 0,
                    "decode-failed": 0,
                },
                {name: 0 for name in fold_names},
            ))
            aggregate, aggregate_verified = scores[mode]
            for key in aggregate:
                aggregate[key] += counts[key]
            for name in fold_names:
                aggregate_verified[name] += verified[name]
            best = max(fold_names, key=lambda n: verified[n])
            print(
                f"{path.name}: mode=0x{mode:02x} entries={counts['entries']} "
                f"decoded={counts['decoded']} size-mismatch={counts['size-mismatch']} "
                f"decode-failed={counts['decode-failed']} "
                f"best={best} verified={verified[best]}/{counts['scored']}"
            )
    finally:
        if manifest:
            manifest.close()

    if not scores:
        return 2 if failures else 0

    print()
    print("per-mode verified counts, one column per candidate fold")
    print(format_table(scores, fold_names))
    name, hits, scored = best_fold(scores, fold_names)
    print()
    print(f"best candidate over all modes: {name} {hits}/{scored} scored entries"
          + (f" ({100.0 * hits / scored:.2f}%)" if scored else ""))

    # The positive control. Mode 0x00's codec is verified independently (every
    # decoded entry is a well-formed PNG/OGG/WAV), so a fold that is real has
    # to reproduce its column. Anything less and the fold is unidentified.
    if 0x00 in scores:
        control_counts, control_verified = scores[0x00]
        control_decoded = control_counts["decoded"]
        hits = control_verified[name]
        fraction = hits / control_decoded if control_decoded else 0.0
        print()
        if fraction >= 0.995:
            print(f"POSITIVE CONTROL PASSED: {name} reproduces mode 0x00 "
                  f"{hits}/{control_decoded} ({100.0 * fraction:.2f}%)")
        else:
            print("POSITIVE CONTROL FAILED")
            print(f"  mode 0x00 decoded {control_decoded} entries but the best")
            print(f"  candidate ({name}) matched {hits} of them "
                  f"({100.0 * fraction:.2f}%).")
            print("  The fold is UNIDENTIFIED. The verified column is not a")
            print("  correctness score, and every other number in this output")
            print("  follows from it: docs/arch000-format.md section 7 says so.")
    else:
        print()
        print("POSITIVE CONTROL NOT RUN: no mode 0x00 archive was present")
        print("  (without it the fold cannot be validated either way)")

    if failures:
        print()
        print(f"{len(failures)} archive(s) failed a container invariant")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
