import sys, struct
sys.path.insert(0, "/home/caos/src/isaac-engine/tools")
from pe_vaddr import PEImage

EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
pe = PEImage(EXE)

def rd(va, n):
    return pe.read_va(pe.va_to_rva(va), n)

for va in (0xbcf1dc, 0xbcf8f8, 0xca16f8, 0xca16fc):
    try:
        b = rd(va, 4)
        print("f32 @0x%x bytes=%s val=%r" % (va, b.hex(), struct.unpack("<f", b)[0]))
    except Exception as e:
        print("f32 @0x%x unavailable: %s" % (va, e))
try:
    t = rd(0xb3e660, 256)
    print("ws_table_len", len(t))
    print("ws_table:", t.hex())
    print("ws_set:", sorted(i for i, c in enumerate(t[:128]) if c))
except Exception as e:
    print("ws table unavailable: %s" % e)
