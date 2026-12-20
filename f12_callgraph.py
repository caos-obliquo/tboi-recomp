#!/usr/bin/env python3
"""Extract concise call-graph/liftability rows for selected F1.2 candidates."""
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEC = HERE / "f12-candidate-decompile.txt"
SELECT = [
    0x00435350, 0x0040C090, 0x0040B890, 0x004223A0, 0x00430A60,
    0x004D5850, 0x004431A0, 0x0040A300, 0x00416840, 0x006B3500,
]
rows = {}
cur = None
with DEC.open() as f:
    for line in f:
        m = re.match(r"^FUNC (\S+) @ ([0-9a-fA-F]+) size=(\d+)", line)
        if m:
            cur = int(m.group(2), 16)
            rows[cur] = {"name": m.group(1), "size": int(m.group(3)), "callers": [], "callees": []}
            continue
        if cur is None:
            continue
        if line.startswith("CALLERS("):
            body = line.split("=", 1)[1].strip()
            rows[cur]["callers"] = [x for x in body.split(",") if x]
        elif line.startswith("CALLEES("):
            body = line.split("=", 1)[1].strip()
            rows[cur]["callees"] = [x for x in body.split(",") if x]

for a in SELECT:
    r = rows[a]
    callers = r["callers"]
    callees = r["callees"]
    short_callers = ", ".join(callers[:6]) + ("..." if len(callers) > 6 else "")
    print(f"{a:#010x} {r['name']} size={r['size']} callers={len(callers)} [{short_callers}]")
    print(f"    callees={len(callees)}: {', '.join(callees)}")
