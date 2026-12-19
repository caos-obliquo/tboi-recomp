#!/usr/bin/env python3
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from pe_vaddr import PEImage

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
pe = PEImage(EXE)
print("base", hex(pe.image_base), "bits", pe.bits)
for s in pe.sections:
    print(s.name, hex(s.vma), hex(s.vsize), hex(s.raw_offset), hex(s.raw_size))
va = 0x435350
print("cands VA", pe.candidates(va))
print("cands RVA", pe.candidates(va - pe.image_base))
