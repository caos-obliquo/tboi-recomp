#!/usr/bin/env python3
"""Inspect the TEA-decrypted inner PE (private analysis artifact)."""
import struct, sys

P = sys.argv[1] if len(sys.argv) > 1 else "/home/caos/recomp-work/inner-pe.bin"
OUT = "/home/caos/src/isaac-engine/.swarm/recomp-work/inner-pe-info.txt"
data = open(P, "rb").read()
lines = []
def p(*a):
    s = " ".join(str(x) for x in a)
    lines.append(s); print(s)

def u16(o): return struct.unpack_from("<H", data, o)[0]
def u32(o): return struct.unpack_from("<I", data, o)[0]

p("size", hex(len(data)), "MZ", data[:2])
e = u32(0x3c)
p("lfanew", hex(e), "PE", data[e:e+4])
nsec = u16(e + 6); optsz = u16(e + 20)
opt = e + 24
magic = u16(opt)
p("opt magic", hex(magic), "entry RVA", hex(u32(opt + 16)), "imagebase", hex(u32(opt + 28)), "SizeOfImage", hex(u32(opt + 56)), "SizeOfHeaders", hex(u32(opt + 60)))
p("subsystem", u16(opt + 68), "dllchar", hex(u16(opt + 70)))
secoff = opt + optsz
secs = []
for i in range(nsec):
    o = secoff + i * 40
    name = data[o:o+8].split(b"\0")[0].decode("latin1")
    vs = u32(o + 8); va = u32(o + 12); rs = u32(o + 16); rp = u32(o + 20)
    chars = u32(o + 36)
    secs.append((name, va, vs, rp, rs, chars))
    p(f"sec {name!r} va={va:#x} vsize={vs:#x} rptr={rp:#x} rsize={rs:#x} chars={chars:#x}")

# imports
def rva2off(rva):
    for name, va, vs, rp, rs, chars in secs:
        if va <= rva < va + max(vs, rs):
            return rp + (rva - va)
    return None

imp_rva = u32(opt + 104)
p("import dir RVA", hex(imp_rva))
if imp_rva:
    o = rva2off(imp_rva)
    while o is not None and o + 20 <= len(data):
        ilt, ts, fc, name_rva, iat = struct.unpack_from("<IIIII", data, o)
        if not (ilt or name_rva or iat):
            break
        no = rva2off(name_rva)
        dll = data[no:data.find(b"\0", no)].decode("latin1") if no else "?"
        funcs = []
        t = ilt or iat
        to = rva2off(t) if t else None
        while to is not None and to + 4 <= len(data):
            th = u32(to)
            if th == 0:
                break
            if th & 0x80000000:
                funcs.append(f"ord{th & 0xffff}")
            else:
                fo = rva2off(th)
                if fo is not None:
                    funcs.append(data[fo+2:data.find(b"\0", fo+2)].decode("latin1"))
            to += 4
        p("import", dll, funcs[:40], ("...+%d" % (len(funcs)-40) if len(funcs) > 40 else ""))
        o += 20

# TLS dir
tls_rva = u32(opt + 0xc0) if optsz > 0xc4 else 0
p("TLS dir RVA", hex(tls_rva))
# export
exp_rva = u32(opt + 0x60)
p("export dir RVA", hex(exp_rva))
# subset of printable strings
strs = []
cur = bytearray()
for b in data:
    if 32 <= b < 127:
        cur.append(b)
    else:
        if len(cur) >= 6:
            strs.append(cur.decode())
        cur = bytearray()
p("sample strings (first 60 unique-ish):")
seen = set()
cnt = 0
for s in strs:
    if s in seen: continue
    seen.add(s)
    p("  ", s)
    cnt += 1
    if cnt >= 60: break
open(OUT, "w").write("\n".join(lines) + "\n")
