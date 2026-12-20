#!/usr/bin/env python3
"""Scan EXE slices for direct call rel32 targets that land inside the entry VA
(self-calls); Remill lift memory blows up on slices containing a self-call.

Usage: python3 check_selfcalls.py va_hex:size [va_hex:size ...]
"""
import struct
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "tools"))
from pe_vaddr import PEImage  # noqa: E402

EXE = Path(
    "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
)


def main() -> int:
    pe = PEImage(EXE)
    for spec in sys.argv[1:]:
        va_s, size_s = spec.split(":")
        va = int(va_s, 16)
        size = int(size_s, 0)
        data = pe.read_va(pe.va_to_rva(va), size)
        hits = []
        for i in range(len(data) - 4):
            if data[i] == 0xE8:
                rel = struct.unpack_from("<i", data, i + 1)[0]
                tgt = (va + i + 5 + rel) & 0xFFFFFFFF
                if tgt == va:
                    hits.append(va + i)
        print(f"0x{va:08x} size={size} self_calls={len(hits)} " + " ".join(f"0x{h:08x}" for h in hits))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
