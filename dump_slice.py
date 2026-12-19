#!/usr/bin/env python3
"""Dump a raw byte slice from the PE at a VA to a file for objdump."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from pe_vaddr import PEImage  # noqa: E402

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"


def main():
    va = int(sys.argv[1], 16)
    size = int(sys.argv[2], 0)
    out = Path(sys.argv[3])
    pe = PEImage(EXE)
    data = pe.read_va(pe.va_to_rva(va), size)
    out.write_bytes(data)
    print(f"wrote {len(data)} bytes from 0x{va:08x} to {out}")


if __name__ == "__main__":
    main()
