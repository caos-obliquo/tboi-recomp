import sys, struct
sys.path.insert(0, '/home/caos/src/isaac-engine/tools')
import pe_vaddr

EXE = '/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe'
pe = pe_vaddr.PEImage(EXE)
target = int(sys.argv[1], 16)
for s in pe.sections:
    if not s.name.startswith('.text'):
        continue
    data = pe.read_va(s.vma, min(s.vsize, s.raw_size))
    base = pe.rva_to_va(s.vma)
    n = 0
    for i in range(len(data) - 5):
        if data[i] == 0xe8:
            rel = struct.unpack_from('<i', data, i + 1)[0]
            va = base + i
            if va + 5 + rel == target:
                print(hex(va))
                n += 1
                if n >= 8:
                    break
    print('count_shown', n)
