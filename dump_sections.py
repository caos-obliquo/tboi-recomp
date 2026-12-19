#!/usr/bin/env python3
"""Print PE image base + section table for the private OEP check."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from pe_vaddr import PEImage  # noqa: E402

exe = sys.argv[1] if len(sys.argv) > 1 else (
    "/home/caos/.local/share/Steam/steamapps/common/"
    "The Binding of Isaac Rebirth/isaac-ng.exe"
)
pe = PEImage(exe)
print(f"image_base 0x{pe.image_base:08x}")
for s in pe.sections:
    print(f"{s.name:10s} vma=0x{s.vma:08x} vsize=0x{s.vsize:08x} "
          f"raw=0x{s.raw_offset:08x} rawsize=0x{s.raw_size:08x} "
          f"va_lo=0x{s.vma + pe.image_base:08x} "
          f"va_hi=0x{s.vma + pe.image_base + max(s.vsize, s.raw_size):08x}")
