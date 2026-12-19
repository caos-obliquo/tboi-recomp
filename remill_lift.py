#!/usr/bin/env python3
"""Spike driver: extract candidate function bytes from isaac-ng.exe and run remill-lift-22.

Usage: python3 remill_lift.py <out_dir> <va_hex:size> [<va_hex:size> ...]
Writes <out_dir>/<va>.ll and <out_dir>/<va>.bc (bitcode) and <out_dir>/<va>.log.
Private/local only; never commit lifted output.
"""
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from pe_vaddr import PEImage  # noqa: E402

EXE = Path("/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe")
SPIKE = Path(__file__).resolve().parent / "remill-spike"
BIN = SPIKE / "remill-build2" / "bin" / "lift" / "remill-lift-22"
ENV = dict(os.environ)
ENV["LD_LIBRARY_PATH"] = f"{SPIKE/'llvm22-root/usr/lib'}:{SPIKE/'clang22-root/usr/lib'}:" + ENV.get("LD_LIBRARY_PATH", "")


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    out_dir = Path(sys.argv[1])
    out_dir.mkdir(parents=True, exist_ok=True)
    pe = PEImage(EXE)
    for spec in sys.argv[2:]:
        va_s, size_s = spec.split(":")
        va = int(va_s, 16)
        size = int(size_s, 0)
        # pe_vaddr Section.vma is a PE RVA; absolute VAs must be converted first.
        data = pe.read_va(pe.va_to_rva(va), size)
        hexs = data.hex()
        name = f"0x{va:08x}"
        ll = out_dir / f"{name}.ll"
        bc = out_dir / f"{name}.bc"
        log = out_dir / f"{name}.log"
        cmd = [
            str(BIN),
            "--os", "windows",
            "--arch", "x86",
            "--address", hex(va),
            "--entry_address", hex(va),
            "--bytes", hexs,
            "--ir_out", str(ll),
            "--bc_out", str(bc),
        ]
        r = subprocess.run(cmd, env=ENV, capture_output=True, text=True)
        log.write_text(f"$ {' '.join(cmd[:12])} ...\n--- stdout ---\n{r.stdout}\n--- stderr ---\n{r.stderr}\n")
        print(f"{name} size={size} rc={r.returncode} ll={ll.stat().st_size if ll.exists() else 0} bc={bc.stat().st_size if bc.exists() else 0}")
        if r.returncode != 0:
            print(r.stderr[-2000:])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
