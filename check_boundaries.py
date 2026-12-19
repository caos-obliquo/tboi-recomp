#!/usr/bin/env python3
"""Check whether each lifted slice ends on a complete instruction boundary."""
import subprocess

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
SPECS = [
    (0x00435350, 283), (0x0040c090, 154), (0x0040b890, 170),
    (0x004223a0, 152), (0x00430a60, 221), (0x004d5850, 307),
    (0x004431a0, 400), (0x0040a300, 193), (0x00416840, 248),
    (0x006b3500, 245),
]

for va, sz in SPECS:
    print("=== 0x%08x size=%d end=0x%08x" % (va, sz, va + sz))
    out = subprocess.check_output([
        "objdump", "-d", "--start-address=%d" % va,
        "--stop-address=%d" % (va + sz), EXE,
    ], text=True)
    lines = [l for l in out.splitlines() if l.strip()]
    for l in lines[-4:]:
        print("   ", l[:110])
