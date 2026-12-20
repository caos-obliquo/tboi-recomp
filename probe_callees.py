#!/usr/bin/env python3
import subprocess
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
TARGETS = [
    (0x40e180, 72), (0xb114cf, 6), (0x416e90, 11), (0x40e160, 27),
    (0xb1181d, 6), (0x41e640, 90), (0x4253e0, 59), (0x415cf0, 83),
    (0x416ff0, 598), (0xb1000c, 14), (0x6f5910, 539), (0xb11877, 6),
    (0x40b470, 101), (0x409fd0, 236), (0x417310, 1093), (0x4185b0, 35),
    (0xb114db, 6), (0x6afe00, 407), (0x418940, 37), (0x6af7f0, 253),
]
for va, sz in TARGETS:
    out = subprocess.check_output([
        "objdump", "-d", "-Mintel", "--start-address=%d" % va,
        "--stop-address=%d" % (va + sz), EXE,
    ], text=True)
    lines = [l.strip() for l in out.splitlines() if "\t" in l]
    print("=== 0x%08x size=%d" % (va, sz))
    for l in lines[:10]:
        print("  ", l)
    if len(lines) > 10:
        rets = [l for l in lines if l.split("\t")[-1].startswith("ret")]
        print("   ... last:", lines[-1])
        print("   rets:", rets[:6])
