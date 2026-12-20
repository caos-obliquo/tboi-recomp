#!/usr/bin/env python3
"""Generate remill-harness/ws_table.h from EXE bytes at 0xb3e660..0xb3e75f."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "tools"))
from pe_vaddr import PEImage

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
pe = PEImage(EXE)
va = 0xB3E660
rva = pe.va_to_rva(va)
data = pe.read_va(rva, 256)
nz = [i for i, b in enumerate(data) if b != 0]
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "remill-harness", "ws_table.h")
with open(out, "w") as f:
    f.write("/* auto-generated from EXE VA 0xb3e660 (256 bytes) */\n")
    f.write("static const unsigned char WS_TABLE[256] = {\n")
    for i in range(0, 256, 16):
        f.write("  " + ", ".join("0x%02x" % b for b in data[i:i+16]) + ",\n")
    f.write("};\n")
print("nonzero indices:", nz)
print("wrote", out)
