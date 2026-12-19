#!/usr/bin/env python3
"""Generate a winedbg command file that dumps 4 KiB of runtime .text at
(base + 0x1000) at EntryPoint. Reads via `print *(unsigned int*)` expressions.
At the initial breakpoint $eip = base + 0x925310, so base + 0x1000 = $eip - 0x924310."""
import sys

NBYTES = 4096
out = sys.argv[1] if len(sys.argv) > 1 else "winedbg_text_cmds.txt"
with open(out, "w") as f:
    f.write("break EntryPoint\n")
    f.write("1\n")
    f.write("cont\n")
    for i in range(NBYTES // 4):
        f.write(f"print *(unsigned int*)($eip - 0x924310 + {4*i})\n")
    f.write("quit\n")
print(f"wrote {out}: {NBYTES//4} dword reads")
