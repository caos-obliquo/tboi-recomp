#!/usr/bin/env python3
"""Capture the Wine app-process maps/memory for plain-wine loader run.
Only touches processes carrying our unique ISAEC_PROBE_TAG."""
import os, sys, time, signal, subprocess, uuid, struct

WORK = "/home/caos/src/isaac-engine/.swarm/recomp-work"
EXE = "/home/caos/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth/isaac-ng.exe"
PREFIX = "/home/caos/recomp-work/wineprefix"
DISP = ":91"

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
    app_pids = set()
    app_dead = {}
    maps_done = set()
    last_any = time.time()
    try:
        while time.time() - t0 < 25:
            pids = find_tagged(tag)
            now = time.time() - t0
            if pids:
                last_any = time.time()
            for pid in pids:
                if pid not in seen:
                    seen[pid] = now
                    cl = cmdline(pid)
                    print(f"t+{now:.3f} NEW pid={pid} cmd={cl[:110]}", flush=True)
                    if "isaac-ng.exe" in cl and "/usr/lib/wine" not in cl:
                        app_pids.add(pid)
                        try:
                            maps = open(f"/proc/{pid}/maps").read()
                            open(f"{WORK}/wine_app_maps.txt", "w").write(maps)
                            print(f"t+{now:.3f} app pid={pid} maps captured ({len(maps.splitlines())} lines)", flush=True)
                            # print candidate path lines
                            for line in maps.splitlines():
                                if "isaac" in line.lower():
                                    print("  MAPMATCH", line, flush=True)
                        except Exception as ex:
                            print("maps err", ex, flush=True)
            for pid in list(app_pids):
                if pid not in pids and pid not in app_dead:
                    app_dead[pid] = now
                    print(f"t+{now:.3f} app pid={pid} gone", flush=True)
            if time.time() - last_any > 1.5 and (app_pids or p.poll() is not None):
                # all done
                break
            time.sleep(0.005)
        print(f"done: seen={len(seen)} app_pids={sorted(app_pids)} wine.poll={p.poll()}", flush=True)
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
