#!/usr/bin/env python3
"""Spawn the EXE under plain Wine in a dedicated prefix, find tagged processes,
dump their /proc/<pid>/maps to a log, then terminate only our own processes.
Read-only probe (no debugger)."""
import os, sys, time, signal, subprocess, uuid

WORK = "/home/caos/src/isaac-engine/.swarm/recomp-work"
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
PREFIX = "/home/caos/recomp-work/wineprefix"
DISP = ":91"

def find_tagged(tag):
    pids = []
    for e in os.listdir("/proc"):
        if not e.isdigit():
            continue
        try:
            with open(f"/proc/{e}/environ", "rb") as f:
                env = f.read()
            if f"ISAEC_PROBE_TAG={tag}".encode() in env:
                pids.append(int(e))
        except Exception:
            pass
    return pids

def main():
    tag = "probe-" + uuid.uuid4().hex[:12]
    xvfb = None
    if not os.path.exists(f"/tmp/.X11-unix/X{DISP[1:]}") and os.path.exists("/tmp/.X11-unix"):
        xvfb = subprocess.Popen(["Xvfb", DISP, "-screen", "0", "640x480x24", "-nolisten", "tcp"],
                                stdout=open(f"{WORK}/xvfb_probe.log", "wb"),
                                stderr=subprocess.STDOUT, start_new_session=True)
        time.sleep(1)
    env = dict(os.environ)
    env.update({
        "WINEPREFIX": PREFIX,
        "WINEDLLOVERRIDES": "mscoree,mshtml=",
        "WINEDEBUG": "-all",
        "SDL_VIDEODRIVER": "dummy",
        "SDL_AUDIODRIVER": "dummy",
        "DISPLAY": DISP,
        "ISAEC_PROBE_TAG": tag,
    })
    logf = open(f"{WORK}/wine_plain_probe.log", "wb")
    p = subprocess.Popen(["wine", EXE], env=env, cwd="/home/caos/recomp-work",
                         stdout=logf, stderr=subprocess.STDOUT, start_new_session=True)
    print("spawned wine pid", p.pid, "tag", tag, flush=True)
    seen = {}
    try:
        for i in range(20):
            time.sleep(0.5)
            pids = find_tagged(tag)
            for pid in pids:
                if pid not in seen:
                    seen[pid] = True
                    try:
                        cmd = open(f"/proc/{pid}/cmdline", "rb").read().replace(b"\0", b" ").decode("utf-8", "replace")
                    except Exception:
                        cmd = "<gone>"
                    print(f"t+{(i+1)*0.5:.1f}s pid={pid} cmd={cmd}", flush=True)
        out = []
        for pid in find_tagged(tag):
            try:
                maps = open(f"/proc/{pid}/maps").read()
            except Exception as ex:
                out.append(f"== pid {pid}: maps error {ex}\n")
                continue
            out.append(f"== pid {pid} maps ({len(maps.splitlines())} lines) ==\n")
            for line in maps.splitlines():
                if "isaac" in line.lower() or "bind" in line.lower():
                    out.append("MATCH " + line + "\n")
            out.append("--- first 60 lines ---\n")
            out.extend(l + "\n" for l in maps.splitlines()[:60])
            out.append("--- last 40 lines ---\n")
            out.extend(l + "\n" for l in maps.splitlines()[-40:])
        with open(f"{WORK}/wine_plain_maps.txt", "w") as f:
            f.write("".join(out))
        print("wrote wine_plain_maps.txt; tagged pids now:", find_tagged(tag), flush=True)
        print("wine proc alive:", p.poll(), flush=True)
    finally:
        # terminate only tagged pids (our own children)
        for pid in find_tagged(tag):
            try:
                os.kill(pid, signal.SIGTERM)
            except Exception:
                pass
        try:
            p.wait(timeout=5)
        except Exception:
            pass
        for pid in find_tagged(tag):
            try:
                os.kill(pid, signal.SIGKILL)
            except Exception:
                pass
        if xvfb is not None:
            try:
                os.kill(xvfb.pid, signal.SIGTERM)
            except Exception:
                pass
        logf.close()

if __name__ == "__main__":
    main()
