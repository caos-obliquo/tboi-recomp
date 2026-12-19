#!/usr/bin/env python3
"""Fast /proc probe of plain-Wine isaac-ng.exe: capture maps + runtime memory
while the process is alive. Only touches processes carrying our unique tag."""
import os, sys, time, signal, subprocess, uuid

WORK = "/home/caos/src/isaac-engine/.swarm/recomp-work"
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
PREFIX = "/home/caos/recomp-work/wineprefix"
DISP = ":91"
SIG = bytes.fromhex("e800000000505351525657558b44241c")

def find_tagged(tag):
    pids = []
    for e in os.listdir("/proc"):
        if not e.isdigit():
            continue
        try:
            with open(f"/proc/{e}/environ", "rb") as f:
                if f"ISAEC_PROBE_TAG={tag}".encode() in f.read():
                    pids.append(int(e))
        except Exception:
            pass
    return pids

def cmdline(pid):
    try:
        return open(f"/proc/{pid}/cmdline", "rb").read().replace(b"\0", b" ").decode("utf-8", "replace")
    except Exception:
        return ""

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
    main_pid = None
    exited_at = None
    try:
        while time.time() - t0 < 20:
            pids = find_tagged(tag)
            now = time.time() - t0
            for pid in pids:
                if pid not in seen:
                    seen[pid] = now
                    cl = cmdline(pid)
                    print(f"t+{now:.2f} NEW pid={pid} cmd={cl[:120]}", flush=True)
                    if main_pid is None and ("isaac-ng.exe" in cl or pid == p.pid):
                        main_pid = pid
                        try:
                            maps = open(f"/proc/{pid}/maps").read()
                            open(f"{WORK}/wine_plain_maps.txt", "w").write(maps)
                            print(f"t+{now:.2f} captured maps ({len(maps.splitlines())} lines) for main pid {pid}", flush=True)
                        except Exception as ex:
                            print("maps err", ex, flush=True)
            if main_pid is not None and main_pid not in pids and exited_at is None:
                exited_at = now
                print(f"t+{now:.2f} main pid {main_pid} gone; wine.poll={p.poll()}", flush=True)
                break
            time.sleep(0.02)
        print(f"done poll: main_pid={main_pid} seen={len(seen)} wine.poll={p.poll()}", flush=True)
    finally:
        for pid in find_tagged(tag):
            try:
                os.kill(pid, signal.SIGTERM)
            except Exception:
                pass
        try:
            p.wait(timeout=3)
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
