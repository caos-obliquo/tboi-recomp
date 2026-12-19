#!/usr/bin/env python3
"""Plain-Wine runtime memory snapshot for isaac-ng.exe (issue #225 Phase 1).
Finds the PE load base by scanning readable low mappings for the entry-stub
signature, compares runtime .text bytes vs on-disk file bytes at RVA 0x1000.
Only touches processes carrying our unique ISAEC_PROBE_TAG."""
import os, sys, time, signal, subprocess, uuid, struct

WORK = "/home/caos/src/isaac-engine/.swarm/recomp-work"
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
PREFIX = "/home/caos/recomp-work/wineprefix"
DISP = ":91"
SIG = bytes.fromhex("e800000000505351525657558b44241c")
ENTRY_RVA = 0x925310
TEXT_RVA = 0x1000
OEP_RVA = 0x710b27

def find_tagged(tag):
    out = []
    for e in os.listdir("/proc"):
        if not e.isdigit():
            continue
        try:
            with open(f"/proc/{e}/environ", "rb") as f:
                if f"ISAEC_PROBE_TAG={tag}".encode() in f.read():
                    out.append(int(e))
        except Exception:
            pass
    return out

def cmdline(pid):
    try:
        return open(f"/proc/{pid}/cmdline", "rb").read().replace(b"\0", b" ").decode("utf-8", "replace")
    except Exception:
        return ""

def parse_maps(pid):
    regs = []
    txt = open(f"/proc/{pid}/maps").read()
    for line in txt.splitlines():
        parts = line.split()
        if len(parts) < 5:
            continue
        rng = parts[0].split("-")
        start = int(rng[0], 16); end = int(rng[1], 16)
        perms = parts[1]
        path = parts[-1] if len(parts) >= 6 else ""
        regs.append((start, end, perms, path, line))
    return regs, txt

def read_mem(fd, addr, n):
    try:
        return os.pread(fd, n, addr)
    except Exception:
        return b""

def find_base(pid, regs):
    try:
        fd = os.open(f"/proc/{pid}/mem", os.O_RDONLY)
    except Exception as ex:
        return None, f"open mem failed: {ex}"
    try:
        # scan low (<4GB) readable mappings in chunks
        for start, end, perms, path, line in regs:
            if start >= 0x100000000 or "r" not in perms:
                continue
            size = end - start
            if size <= 0 or size > 0x4000000:
                continue
            off = start
            chunk = 0x400000
            carry = b""
            carry_addr = start
            while off < end:
                n = min(chunk, end - off)
                data = read_mem(fd, off, n)
                if not data:
                    break
                blob = carry + data
                idx = blob.find(SIG)
                if idx >= 0:
                    addr = carry_addr + idx
                    return addr - ENTRY_RVA, f"sig at {addr:#x} in {line}"
                carry = blob[-(len(SIG)-1):] if len(blob) >= len(SIG) else blob
                carry_addr = off + len(data) - len(carry)
                off += len(data)
    finally:
        os.close(fd)
    return None, "signature not found"

def main():
    tag = "probe-" + uuid.uuid4().hex[:12]
    xvfb = None
    if not os.path.exists(f"/tmp/.X11-unix/X{DISP[1:]}") and os.path.exists("/tmp/.X11-unix"):
        xvfb = subprocess.Popen(["Xvfb", DISP, "-screen", "0", "640x480x24", "-nolisten", "tcp"],
                                stdout=open(f"{WORK}/xvfb_probe.log", "wb"),
                                stderr=subprocess.STDOUT, start_new_session=True)
        time.sleep(1)
    env = dict(os.environ)
    env.update({"WINEPREFIX": PREFIX, "WINEDLLOVERRIDES": "mscoree,mshtml=",
                "WINEDEBUG": "-all", "SDL_VIDEODRIVER": "dummy", "SDL_AUDIODRIVER": "dummy",
                "DISPLAY": DISP, "ISAEC_PROBE_TAG": tag})
    logf = open(f"{WORK}/wine_plain_probe.log", "wb")
    t0 = time.time()
    p = subprocess.Popen(["wine", EXE], env=env, cwd="/home/caos/recomp-work",
                         stdout=logf, stderr=subprocess.STDOUT, start_new_session=True)
    print(f"spawned wine pid={p.pid} tag={tag}", flush=True)
    seen = {}
    app_pids = []
    app_dead = {}
    dumped = {}
    try:
        while time.time() - t0 < 20:
            pids = find_tagged(tag)
            now = time.time() - t0
            for pid in pids:
                if pid not in seen:
                    seen[pid] = now
                    cl = cmdline(pid)
                    print(f"t+{now:.3f} NEW pid={pid} cmd={cl[:110]}", flush=True)
                    if "isaac-ng.exe" in cl and "Z:" in cl:
                        app_pids.append(pid)
                        print(f"t+{now:.3f} APP pid={pid}", flush=True)
                        regs, txt = parse_maps(pid)
                        open(f"{WORK}/wine_app_maps.txt", "w").write(txt)
                        print(f"t+{now:.3f} maps {len(regs)} lines", flush=True)
                        for start, end, perms, path, line in regs:
                            if "isaac" in (path + line).lower():
                                print("  MAPMATCH", line, flush=True)
                        base, why = find_base(pid, regs)
                        print(f"t+{time.time()-t0:.3f} find_base -> {base if base is None else hex(base)} ({why})", flush=True)
                        if base is not None:
                            fd = os.open(f"/proc/{pid}/mem", os.O_RDONLY)
                            try:
                                def rd(addr, n): return os.pread(fd, n, addr)
                                entry = rd(base + ENTRY_RVA, 32)
                                text = rd(base + TEXT_RVA, 4096)
                                oep = rd(base + OEP_RVA, 64)
                                print("entry_stub", entry.hex() if entry else "EMPTY", flush=True)
                                print("oep_bytes", oep.hex() if oep else "EMPTY", flush=True)
                                open("/home/caos/recomp-work/runtime_text_1000.bin", "wb").write(text)
                                open("/home/caos/recomp-work/runtime_oep.bin", "wb").write(oep)
                                if text:
                                    disk = open(EXE, "rb").read()[0x400:0x400+len(text)]
                                    diff = [i for i in range(min(len(text), len(disk))) if text[i] != disk[i]]
                                    print(f"text_len={len(text)} disk_len={len(disk)} diff_count={len(diff)} first_diffs={diff[:16]}", flush=True)
                                    # record full dump for audit
                                    open(f"{WORK}/runtime_text_1000.txt", "w").write(
                                        f"base={base:#x}\nentry={entry.hex()}\noep={oep.hex()}\n"
                                        f"text_len={len(text)}\ndiff_count={len(diff)}\nfirst_diffs={diff[:32]}\n")
                            finally:
                                os.close(fd)
                        dumped[pid] = True
            for pid in app_pids:
                if pid not in pids and pid not in app_dead:
                    app_dead[pid] = now
                    print(f"t+{now:.3f} APP pid={pid} gone", flush=True)
            if app_pids and all(pid in app_dead for pid in app_pids):
                break
            time.sleep(0.005)
        print(f"done: app_pids={app_pids} dead={app_dead} wine.poll={p.poll()}", flush=True)
    finally:
        for pid in find_tagged(tag):
            try: os.kill(pid, signal.SIGTERM)
            except Exception: pass
        try: p.wait(timeout=3)
        except Exception: pass
        for pid in find_tagged(tag):
            try: os.kill(pid, signal.SIGKILL)
            except Exception: pass
        if xvfb is not None:
            try: os.kill(xvfb.pid, signal.SIGTERM)
            except Exception: pass
        logf.close()

if __name__ == "__main__":
    main()
