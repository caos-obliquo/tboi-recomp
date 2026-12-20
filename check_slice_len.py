#!/usr/bin/env python3
"""Cross-check each lifted function's --bytes length against the decompile
body-span rule: slice_len = max(body_end) - func_start + 1.

Reads f12-candidate-decompile.txt headers and lifted/0xXXXXXXXX.log --bytes lines.
Prints OK/DIFF per function present in both.
"""
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEC = HERE / "f12-candidate-decompile.txt"
LIFTED = HERE / "lifted"

hdr = re.compile(
    r"^FUNC FUN_([0-9a-fA-F]+) @ ([0-9a-fA-F]+) size=(\d+) body=\[\[(.*?)\]\]",
    re.M,
)

expected = {}
text = DEC.read_text(errors="replace")
for m in hdr.finditer(text):
    start = int(m.group(2), 16)
    inner = m.group(4)
    pairs = re.findall(r"([0-9a-fA-F]{6,8})\s*,\s*([0-9a-fA-F]{6,8})", inner)
    ends = [int(b, 16) for _, b in pairs]
    if not ends:
        continue
    span = max(ends) - start + 1
    expected[start] = (int(m.group(3)), span, inner)

actual = {}
for log in sorted(LIFTED.glob("0x*.log")):
    name = log.name
    if name.endswith(".lift.log") or name.endswith(".aarch64.log"):
        continue
    t = log.read_text(errors="replace")
    m = re.search(r"--bytes\s+([0-9a-fA-F]+)", t)
    if not m:
        continue
    actual[int(name[:-4], 16)] = len(m.group(1)) // 2

print(f"decompile funcs={len(expected)} lifted logs={len(actual)}")
seen = set()
for va in sorted(set(expected) | set(actual)):
    if va in expected and va in actual:
        seen.add(va)
        size, span, inner = expected[va]
        act = actual[va]
        tag = "OK  " if act == span else "DIFF"
        print(f"{tag} 0x{va:08x} decompile_size={size} span={span} lifted_bytes={act}")
    elif va in expected:
        print(f"NO-LIFT 0x{va:08x} span={expected[va][1]}")
    else:
        print(f"NO-DECOMPILE 0x{va:08x} lifted_bytes={actual[va]}")
