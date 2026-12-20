#!/usr/bin/env python3
"""Report logged lift byte lengths: for each lifted/*.log, parse the command
line's --bytes hex string length / 2."""
import re, pathlib, sys

root = pathlib.Path(__file__).parent / "lifted"
for log in sorted(root.glob("*.log")):
    if log.name.endswith(".lift.log") or log.name.endswith(".aarch64.log"):
        continue
    txt = log.read_text(errors="replace")
    m = re.search(r"--bytes ([0-9a-fA-F]+)", txt)
    if m:
        n = len(m.group(1)) // 2
        print(f"{log.stem} bytes={n}")
    else:
        print(f"{log.stem} no-command-line")
