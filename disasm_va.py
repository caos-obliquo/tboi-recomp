#!/usr/bin/env python3
import sys, subprocess
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
va = int(sys.argv[1], 16)
sz = int(sys.argv[2], 0)
out = subprocess.check_output([
    "objdump", "-d", "-Mintel", "--start-address=%d" % va,
    "--stop-address=%d" % (va + sz), EXE,
], text=True)
lines = [l for l in out.splitlines() if l.strip()]
print("\n".join(lines[6:]))
