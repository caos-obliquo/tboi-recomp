#!/usr/bin/env python3
"""Decode the outer .bind loader header/config/payload from on-disk isaac-ng.exe.

Mirrors the decompiled logic of FUN_00d25390 (0xd25390). Pure read-only analysis;
writes decoded notes into the private work dir and the decrypted inner PE to
/home/caos/recomp-work/inner-pe.bin (outside the repo)."""
import struct, sys, hashlib

EXE = sys.argv[1] if len(sys.argv) > 1 else "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
OUT = "/home/caos/src/isaac-engine/.swarm/recomp-work/loader-decoded.txt"
INNER_OUT = "/home/caos/recomp-work/inner-pe.bin"

def u32(b, o):
    return struct.unpack_from("<I", b, o)[0]

def parse_pe(data):
    e = u32(data, 0x3c)
    nsec = struct.unpack_from("<H", data, e + 6)[0]
    optsz = struct.unpack_from("<H", data, e + 20)[0]
    opt = e + 24
    imagebase = u32(data, opt + 28)
    secoff = opt + optsz
    secs = []
    for i in range(nsec):
        o = secoff + i * 40
        name = data[o:o+8].split(b"\0")[0].decode("latin1")
        vsize = u32(data, o + 8)
        va = u32(data, o + 12)
        rsize = u32(data, o + 16)
        rptr = u32(data, o + 20)
        secs.append((name, va, vsize, rptr, rsize))
    return imagebase, secs

def rva_to_off(secs, rva):
    for name, va, vsize, rptr, rsize in secs:
        if va <= rva < va + max(vsize, rsize):
            return rptr + (rva - va), name
    raise ValueError(f"rva {rva:#x} not in sections")

def va_to_off(secs, imagebase, va):
    return rva_to_off(secs, va - imagebase)[0]


def rel(secs, imagebase, va):
    return va_to_off(secs, imagebase, va)

def hash_update(h, data):
    for b in data:
        h = ((b << 24) ^ h) & 0xffffffff
        for _ in range(8):
            if h & 0x80000000:
                h = ((h << 1) & 0xffffffff) ^ 0x488781ed
            else:
                h = (h << 1) & 0xffffffff
    return h

def main():
    data = open(EXE, "rb").read()
    imagebase, secs = parse_pe(data)
    lines = []
    def p(*a):
        s = " ".join(str(x) for x in a)
        lines.append(s)
        print(s)

    p("imagebase", hex(imagebase))
    for s in secs:
        p("sec", s[0], "va", hex(s[1]), "vsize", hex(s[2]), "rptr", hex(s[3]), "rsize", hex(s[4]))

    ENTRY_VA = 0xd25310
    hdr_va = ENTRY_VA - 0xf0
    hdr_off = va_to_off(secs, imagebase, hdr_va)
    secname = rva_to_off(secs, hdr_va - imagebase)[1]
    p("header at VA", hex(hdr_va), "RVA", hex(hdr_va - imagebase), "file off", hex(hdr_off), "sec", secname)
    raw = data[hdr_off:hdr_off + 0xf0]
    rdw = list(struct.unpack("<60I", raw))
    pdw = [rdw[0]]
    for i in range(1, 60):
        pdw.append((rdw[i] ^ rdw[i-1]) & 0xffffffff)
    p("magic hdr[1] =", hex(pdw[1]), "expect 0xc0dec0df")
    if pdw[1] != 0xc0dec0df:
        p("TRIAL dword chain failed; trying byte chain")
        pb = bytearray(raw)
        for i in range(1, len(pb)):
            pb[i] ^= raw[i-1]
        pdw = list(struct.unpack("<60I", bytes(pb)))
        p("byte-chain magic hdr[1] =", hex(pdw[1]))
    hdr_dec = struct.pack("<60I", *pdw)
    for i in range(60):
        p(f"hdr[{i:#04x}] (+{i*4:#04x}) = {pdw[i]:#010x}")

    # Config blob
    def rel(va):
        return va_to_off(secs, imagebase, va)

    local_b0 = 0
    param_1 = ENTRY_VA
    local_2a0 = param_1 - pdw[6]
    cfg_len = ((pdw[0xb] + 0xf) & ~0xf) & 0xffffffff
    cfg_va = local_2a0 + pdw[0xa]
    p("cfg_len(rounded)", hex(cfg_len), "cfg_va", hex(cfg_va))
    cfg_raw = data[rel(cfg_va):rel(cfg_va) + cfg_len]
    k = rdw[59]
    cfg_dw = []
    for i in range(cfg_len // 4):
        w = u32(cfg_raw, i * 4)
        cfg_dw.append((w ^ k) & 0xffffffff)
        k = w
    cfg = struct.pack("<%dI" % len(cfg_dw), *cfg_dw)
    strings = []
    pos = 0
    while len(strings) < 0x22:
        end = cfg.find(b"\0", pos)
        if end < 0:
            break
        strings.append(cfg[pos:end].decode("latin1"))
        pos = end + 1
    p("config strings count", len(strings), "endpos", pos, "of", len(cfg))
    for i, s in enumerate(strings):
        p(f"  str[{i:#04x}] = {s!r}")

    # Payload ciphertext + TEA decrypt
    plen = pdw[0xd]
    pva = local_2a0 + pdw[0xc]
    p("payload len", hex(plen), "va", hex(pva))
    buf = bytearray(data[rel(pva):rel(pva) + plen])
    key_off = 0x26 * 4
    key = pdw[0x26:0x26+4]
    p("tea key", [hex(x) for x in key], "key_off", hex(key_off))
    blocks = plen >> 3
    chain_lo = 0x55555555
    chain_hi = 0x55555555
    for i in range(blocks):
        o = i * 8
        c_lo = u32(buf, o)
        c_hi = u32(buf, o + 4)
        s = 0xc6ef3720
        v1 = c_hi
        v0 = c_lo
        for _ in range(32):
            x1 = ((((v0 << 4) & 0xffffffff) ^ (v0 >> 5)) + v0) & 0xffffffff
            k1 = key[(s >> 0xb) & 3]
            v1 = (v1 - ((x1 ^ ((s + k1) & 0xffffffff)) & 0xffffffff)) & 0xffffffff
            s = (s + 0x61c88647) & 0xffffffff
            x2 = ((((v1 << 4) & 0xffffffff) ^ (v1 >> 5)) + v1) & 0xffffffff
            k2 = key[s & 3]
            v0 = (v0 - ((x2 ^ ((s + k2) & 0xffffffff)) & 0xffffffff)) & 0xffffffff
        struct.pack_into("<I", buf, o, (v0 ^ chain_lo) & 0xffffffff)
        struct.pack_into("<I", buf, o + 4, (v1 ^ chain_hi) & 0xffffffff)
        chain_lo = c_lo
        chain_hi = c_hi
    p("decrypted first 16 bytes", buf[:16].hex())
    p("starts with MZ?", buf[:2] == b"MZ")
    open(INNER_OUT, "wb").write(buf)
    p("wrote", INNER_OUT)

    # Hash check
    hashed_code_len = ((pdw[7] + 0xf) & ~0xf) & 0xffffffff
    entry_off = rel(param_1)
    p("hashed code len", hex(hashed_code_len), "from entry file off", hex(entry_off))
    # Runtime zeroes hdr[0x11] (offset 0x44) before hashing, then restores it.
    hdr_for_hash = bytearray(hdr_dec)
    hdr_for_hash[0x44:0x48] = b"\0\0\0\0"
    h = 0
    h = hash_update(h, cfg)
    h = hash_update(h, bytes(hdr_for_hash))
    h = hash_update(h, data[entry_off:entry_off + hashed_code_len])
    h = hash_update(h, buf)
    p("computed hash", hex(h), "hdr[0x11]", hex(pdw[0x11]), "MATCH" if h == pdw[0x11] else "MISMATCH")

    open(OUT, "w").write("\n".join(lines) + "\n")

if __name__ == "__main__":
    main()
