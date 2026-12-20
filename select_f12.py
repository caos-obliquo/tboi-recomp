"""Pick F1.2 lifting candidates from the Ghidra function inventory.

Heuristics (first pass, documented in output):
- medium size (150..1500 bytes)
- at least 3 direct callers (so behaviour is exercised from multiple sites)
- not a thunk, not external, not a Ghidra-named library function
- byte pre-screen: no common indirect-jump (jmp r/m32 FF /4) encodings in the
  function range. This is a cheap heuristic, not a proof; final confirmation
  happens during F1.2 when the function body is inspected.
Output: .swarm/recomp-work/f1.2-candidates.txt
"""
import csv
import sys

sys.path.insert(0, '/home/caos/src/isaac-engine/tools')
from pe_vaddr import PEImage

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
CSV = "/home/caos/recomp-work/ghidra-functions.csv"
OUT = "/home/caos/src/isaac-engine/.swarm/recomp-work/f1.2-candidates.txt"

pe = PEImage(EXE)

with open(EXE, 'rb') as f:
    raw = f.read()

def num(x):
    try:
        return int(x)
    except Exception:
        return 0

def func_bytes(addr, size):
    try:
        # Section.vma is an RVA; convert the absolute VA before translation.
        off = pe.va_to_offset(pe.va_to_rva(addr))
    except Exception:
        return None
    if off is None or off < 0 or off + size > len(raw):
        return None
    return raw[off:off + size]

def suspicious_indirect_jump(data):
    """Heuristic: look for FF /4 (jmp r/m32) byte patterns.

    Only count FF whose modrm byte has reg field 4 (bits 3..5 == 100).
    This yields false positives in instruction operands, but avoids obvious
    jump tables better than nothing."""
    if not data:
        return True  # unmappable -> be conservative, skip
    for i in range(len(data) - 1):
        if data[i] == 0xFF:
            modrm = data[i + 1]
            if ((modrm >> 3) & 7) == 4:
                return True
    return False

rows = []
with open(CSV) as f:
    for r in csv.DictReader(f):
        if r['addr'].startswith('#'):
            continue
        rows.append(r)

cands = []
for r in rows:
    if r['thunk'] == 'true' or r['external'] == 'true':
        continue
    if r['name'].startswith('FUN_') is False:
        # keep unnamed functions only; named ones are usually CRT/library
        continue
    size = num(r['size'])
    callers = num(r['callers'])
    callees = num(r['callees'])
    if not (150 <= size <= 1500):
        continue
    if callers < 3:
        continue
    if callees > 60:
        continue
    addr = int(r['addr'], 16)
    data = func_bytes(addr, size)
    if suspicious_indirect_jump(data):
        continue
    score = (callers, -size)
    cands.append((score, r['addr'], size, callers, callees, r['name']))

cands.sort(key=lambda t: (-t[0][0], t[2]))

TOP = 40
lines = []
lines.append("# F1.2 lifting candidates (derived from Ghidra inventory; heuristic pre-screen)")
lines.append("# Source: /home/caos/recomp-work/ghidra-functions.csv (%d functions)" % len(rows))
lines.append("# Filters: size 150..1500, callers>=3, callees<=60, unnamed FUN_, not thunk/external,")
lines.append("#          raw-range pre-screen found no FF /4 (jmp r/m32) byte pattern.")
lines.append("# Columns: addr size callers callees name")
lines.append("# NOTE: the FF /4 screen is a cheap heuristic only; confirm per function in F1.2.")
lines.append("")
for _, addr, size, callers, callees, name in cands[:TOP]:
    lines.append("%s %6d callers=%-4d callees=%-3d %s" % (addr, size, callers, callees, name))

with open(OUT, 'w') as f:
    f.write("\n".join(lines) + "\n")

print("total eligible after filters:", len(cands))
print("wrote", TOP, "to", OUT)
for l in lines[:15]:
    print(l)
