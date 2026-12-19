#!/usr/bin/env python3
"""Compare runtime .text bytes (dumped via winedbg `print *(unsigned int*)`)
against on-disk isaac-ng.exe .text at RVA 0x1000, accounting for base
relocations (IMAGE_REL_BASED_HIGHLOW) in the compared range.

Inputs:
  winedbg-text.log   winedbg transcript from gen_text_cmds.py
  EXE                on-disk PE (passed as argv[1] or default Steam path)
"""
import re, struct, sys, os

WORK = os.path.dirname(os.path.abspath(__file__))
EXE = sys.argv[1] if len(sys.argv) > 1 else (
    "/home/caos/.local/share/Steam/steamapps/common/"
    "The Binding of Isaac Rebirth/isaac-ng.exe")
LOG = os.path.join(WORK, "winedbg-text.log")
COMPARE_RVA = 0x1000
ENTRY_RVA = 0x925310

def parse_pe(data):
    e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
    assert data[e_lfanew:e_lfanew+4] == b"PE\0\0"
    coff = e_lfanew + 4
    machine, nsec, _ts, _sym, _nsym, opt_size, chars = struct.unpack_from("<HHIIIHH", data, coff)
    opt = coff + 20
    magic = struct.unpack_from("<H", data, opt)[0]
    assert magic == 0x10b, f"not PE32: {magic:#x}"
    image_base = struct.unpack_from("<I", data, opt + 28)[0]
    size_of_image = struct.unpack_from("<I", data, opt + 56)[0]
    # data directories start at opt + 96 for PE32; 16 entries
    dd = opt + 96
    reloc_rva, reloc_size = struct.unpack_from("<II", data, dd + 5 * 8)
    secs = []
    so = opt + opt_size
    for i in range(nsec):
        name = data[so:so+8].rstrip(b"\0").decode("latin1")
        vsize, vaddr, rawsize, rawptr = struct.unpack_from("<IIII", data, so + 8)
        secs.append((name, vsize, vaddr, rawsize, rawptr))
        so += 40
    return image_base, size_of_image, (reloc_rva, reloc_size), secs

def slice_from_rva(data, secs, rva, size):
    for name, vsize, vaddr, rawsize, rawptr in secs:
        span = max(vsize, rawsize)
        if vaddr <= rva < vaddr + span:
            off = rawptr + (rva - vaddr)
            return data[off:off+size], off
    raise ValueError(f"RVA {rva:#x} not mapped")

def parse_relocs(data, secs, reloc_dir, nbytes, target_rva, delta):
    reloc_rva, reloc_size = reloc_dir
    blob, _ = slice_from_rva(data, secs, reloc_rva, reloc_size)
    targets = {}
    off = 0
    while off + 8 <= len(blob):
        page_rva, block_size = struct.unpack_from("<II", blob, off)
        if block_size < 8 or off + block_size > len(blob):
            break
        n = (block_size - 8) // 2
        for i in range(n):
            ent = struct.unpack_from("<H", blob, off + 8 + 2*i)[0]
            typ = ent >> 12
            toff = ent & 0xFFF
            rva = page_rva + toff
            if target_rva <= rva < target_rva + nbytes:
                if typ == 3:  # HIGHLOW
                    targets[rva - target_rva] = "HIGHLOW"
                else:
                    targets[rva - target_rva] = f"type{typ}"
        off += block_size
    return targets

def main():
    data = open(EXE, "rb").read()
    image_base, size_of_image, reloc_dir, secs = parse_pe(data)
    disk, foff = slice_from_rva(data, secs, COMPARE_RVA, 4096)

    text = open(LOG, "r", errors="replace").read()
    bp_addrs = re.findall(r"Stopped on breakpoint 1 at 0x([0-9a-fA-F]+)", text)
    if not bp_addrs:
        print("ERROR: no breakpoint-1 address in log")
        return 1
    bp = int(bp_addrs[0], 16)
    load_base = bp - ENTRY_RVA
    delta = (load_base - image_base) & 0xffffffff

    vals = [int(m.group(1), 16) if m.group(1).startswith("0x") else int(m.group(1), 10)
            for m in re.finditer(r"^Wine-dbg>(0x[0-9a-fA-F]+|0)\s*$", text, re.M)]
    print(f"image_base={image_base:#x} load_base={load_base:#x} delta={delta:#x} "
          f"entry_bp={bp:#x}")
    print(f"disk .text file_offset={foff:#x} rva={COMPARE_RVA:#x} dumped_dwords={len(vals)}")
    if len(vals) != 1024:
        print("ERROR: expected 1024 dwords")
        return 1

    relocs = parse_relocs(data, secs, reloc_dir, 4096, COMPARE_RVA, delta)
    hi_relocs = {off: kind for off, kind in relocs.items() if kind == "HIGHLOW"}
    skipped = {off: kind for off, kind in relocs.items() if kind != "HIGHLOW"}
    print(f"relocations in compared 4096B: {len(relocs)} entries "
          f"HIGHLOW={len(hi_relocs)} skipped={skipped}")

    runtime = b"".join(struct.pack("<I", v) for v in vals)
    expected = bytearray(disk)
    for off in sorted(hi_relocs):
        d = struct.unpack_from("<I", expected, off)[0]
        struct.pack_into("<I", expected, off, (d + delta) & 0xffffffff)
    expected = bytes(expected)

    raw_eq = sum(1 for a, b in zip(runtime, disk) if a == b)
    exp_eq = sum(1 for a, b in zip(runtime, expected) if a == b)
    mismatches = [i for i in range(4096) if runtime[i] != expected[i]]
    print(f"byte_raw_equal={raw_eq}/4096 byte_reloc_adjusted_equal={exp_eq}/4096 "
          f"mismatches={len(mismatches)}")
    for off in mismatches[:32]:
        print(f"  MISMATCH off=+{off:#x} rva={COMPARE_RVA+off:#x} "
              f"disk={disk[off]:#04x} expected={expected[off]:#04x} runtime={runtime[off]:#04x}")
    for off in sorted(hi_relocs)[:8]:
        d = struct.unpack_from("<I", disk, off)[0]
        e = struct.unpack_from("<I", expected, off)[0]
        v = struct.unpack_from("<I", runtime, off)[0]
        print(f"  RELOC off=+{off:#x} rva={COMPARE_RVA+off:#x} "
              f"disk={d:#010x} expected={e:#010x} runtime={v:#010x} ok={e == v}")

    with open(os.path.join(WORK, "runtime_text_compare.txt"), "w") as f:
        f.write(f"image_base={image_base:#x}\nload_base={load_base:#x}\ndelta={delta:#x}\n")
        f.write(f"entry_bp={bp:#x}\ncompare_rva={COMPARE_RVA:#x}\nbytes=4096\n")
        f.write(f"raw_byte_equal={raw_eq}/4096\n")
        f.write(f"reloc_count={len(relocs)}\nreloc_higelow={len(hi_relocs)}\n")
        f.write(f"reloc_adjusted_byte_equal={exp_eq}/4096\n")
        f.write(f"mismatches={len(mismatches)}\n")
    return 0 if not mismatches else 2

if __name__ == "__main__":
    sys.exit(main())
