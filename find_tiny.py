#!/usr/bin/env python3
"""List small functions from the Ghidra inventory for lifter-proof selection."""
import csv
import sys

CSV = "/home/caos/recomp-work/ghidra-functions.csv"
max_size = int(sys.argv[1]) if len(sys.argv) > 1 else 64
min_callers = int(sys.argv[2]) if len(sys.argv) > 2 else 10

rows = []
with open(CSV, newline="", encoding="utf-8", errors="replace") as fh:
    for r in csv.DictReader(fh):
        if not r.get("size") or not r.get("callers") or not r.get("addr"):
            continue
        try:
            size = int(r["size"])
            callers = int(r["callers"])
        except (KeyError, ValueError):
            continue
        if size < 8 or size > max_size:
            continue
        if callers < min_callers:
            continue
        if (r.get("thunk") or "").lower() != "false":
            continue
        if (r.get("external") or "").lower() != "false":
            continue
        rows.append((size, -callers, r["addr"], callers, r["name"]))
rows.sort()
for size, _, addr, callers, name in rows[:40]:
    print(f"{addr} size={size} callers={callers} {name}")
print(f"total_matches={len(rows)}")
