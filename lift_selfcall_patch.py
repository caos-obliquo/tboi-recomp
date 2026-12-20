#!/usr/bin/env python3
"""Lift a function slice after rewriting self-call rel32 targets to an out-of-slice
dummy address (0x41414141), then rename the dummy symbol back in the emitted IR.

Rationale: Remill's lifter blows up memory (grows to ~10GB, gets OOM-killed or
std::bad_alloc under a cap) on slices that contain a call to their own entry
address (self-recursion). The call target's numeric address is only used to
pick the external symbol name in IR; rewriting it out-of-slice and renaming the
symbol afterwards preserves the call's return address and semantics.
"""
import os
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from pe_vaddr import PEImage

EXE = Path('/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe')
SPIKE = Path(__file__).resolve().parent / 'remill-spike'
BIN = SPIKE / 'remill-build2/bin/lift/remill-lift-22'
ENV = dict(os.environ)
ENV['LD_LIBRARY_PATH'] = (
    f"{SPIKE / 'llvm22-root/usr/lib'}:{SPIKE / 'clang22-root/usr/lib'}:"
    + ENV.get('LD_LIBRARY_PATH', '')
)

DUMMY = 0x41414141


def main():
    va = int(sys.argv[1], 16)
    size = int(sys.argv[2], 0)
    out_dir = Path(__file__).resolve().parent / 'lifted'
    pe = PEImage(EXE)
    data = bytearray(pe.read_va(pe.va_to_rva(va), size))
    patches = []
    for i in range(len(data) - 4):
        if data[i] == 0xE8:
            rel = struct.unpack_from('<i', data, i + 1)[0]
            tgt = (va + i + 5 + rel) & 0xFFFFFFFF
            if tgt == va:
                patches.append(va + i)
                rel2 = (DUMMY - (va + i + 5)) & 0xFFFFFFFF
                struct.pack_into('<I', data, i + 1, rel2)
    hexs = bytes(data).hex()
    name = f'0x{va:08x}'
    ll = out_dir / f'{name}.ll'
    bc = out_dir / f'{name}.bc'
    log = out_dir / f'{name}.log'
    cmd = [str(BIN), '--os', 'windows', '--arch', 'x86',
           '--address', hex(va), '--entry_address', hex(va),
           '--bytes', hexs, '--ir_out', str(ll), '--bc_out', str(bc)]
    r = subprocess.run(cmd, env=ENV, capture_output=True, text=True)
    log.write_text(f'$ {" ".join(cmd[:12])} ...\n--- stdout ---\n{r.stdout}\n--- stderr ---\n{r.stderr}\n')
    print(name, 'size', size, 'rc', r.returncode,
          'patches', [hex(a) for a in patches],
          'll', ll.stat().st_size if ll.exists() else 0,
          'bc', bc.stat().st_size if bc.exists() else 0)
    if r.returncode != 0:
        print(r.stderr[-2000:])
        return 1
    old = f'sub_{DUMMY:x}'
    new = f'sub_{va:x}'
    txt = ll.read_text()
    n = txt.count(old)
    if n:
        ll.write_text(txt.replace(old, new))
    print('renamed', old, '->', new, 'count', n)
    return 0


if __name__ == '__main__':
    sys.exit(main())
