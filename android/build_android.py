#!/usr/bin/env python3
"""Build the Android aarch64 port of the recompiled Repentance+ (M3).

Compiles the already-lifted C (the browsing-of-isaac lift from erofey88's
source release, prepared under build/isaac-work/out/browsing-native by the
M2 darkos build) with the Android NDK, plus the Android platform layer in
android/ (ANativeWindow+EGL/GLES3 window, OpenAL Soft OpenSL audio, touch
controls, gamepad/keyboard), links libisaac.so against an OpenAL Soft built
for Android, then packages a minimal APK (aapt2 + d8 + apksigner, no Gradle).

Inputs (produced by the M2 build, already on disk):
  build/isaac-work/out/browsing-native/{src,lua-5.3.3,lift-hooked}
  build/isaac-work/upstream/output/recomp/lift/gu
  src/erofey88/sources/isaac-switch-native/host/native
  android/vendor/openal-soft-1.24.3/build-android/libopenal.so

Outputs:
  android/build/libisaac.so
  android/build/tboi-recomp-debug.apk
"""
from __future__ import annotations

import argparse
import concurrent.futures as cf
import hashlib
import os
import shutil
import subprocess
import sys
import time
import zipfile
from pathlib import Path

AND = Path(__file__).resolve().parent
ROOT = AND.parent
NDK = Path(os.environ.get("ANDROID_NDK", str(Path.home() / "Android/ndk/29.0.14206865")))
SDK = Path(os.environ.get("ANDROID_HOME", str(Path.home() / "Android")))
API = 34
CC = NDK / "toolchains/llvm/prebuilt/linux-x86_64/bin" / f"aarch64-linux-android{API}-clang"
ANDROID_JAR = SDK / "platforms/android-37.0/android.jar"
BUILD_TOOLS = SDK / "build-tools/37.0.0"

BN = ROOT / "build/isaac-work/out/browsing-native"
GU = ROOT / "build/isaac-work/upstream/output/recomp/lift/gu"
HOST = ROOT / "src/erofey88/sources/isaac-switch-native/host"
OPENAL_DIR = AND / "vendor/openal-soft-1.24.3"
OPENAL_BUILD = OPENAL_DIR / "build-android"
LUA = BN / "lua-5.3.3"

OUT = AND / "build"
OBJ = OUT / "obj"

LUA_CORE = ("lapi lcode lctype ldebug ldo ldump lfunc lgc llex lmem lobject lopcodes "
            "lparser lstate lstring ltable ltm lundump lvm lzio lauxlib lbaselib "
            "lbitlib lcorolib ldblib liolib lmathlib loslib lstrlib ltablib lutf8lib "
            "loadlib linit").split()

STEAM_SOURCES = {"native_steamcm.c", "native_steamproto.c", "native_steamsync.c",
                 "native_steamauth.c", "native_qr.c", "native_sha1.c", "native_zip.c"}
SKIP_NATIVE = {"native_window.c", "native_window_sdl.c"} | STEAM_SOURCES

COMMON = ["-fno-strict-aliasing", "-fwrapv", "-DRECOMP_MEM_IDENTITY=0",
          "-DRECOMP_MEM_CHECK=0", "-DISAAC_NATIVE=1"]

INC = ["-I", str(AND),
       "-I", str(HOST / "native/compat"),
       "-I", str(HOST / "native"),
       "-I", str(BN / "src/scripts/recomp/host/include"),
       "-I", str(BN / "src/scripts/recomp/host/generated"),
       "-I", str(BN / "src/scripts/recomp/lift"),
       "-I", str(GU),
       "-I", str(LUA),
       "-I", str(OPENAL_DIR / "include")]

HOST_FLAGS = ["-std=gnu11", "-O2", "-fPIC", "-DNDEBUG", "-DISAAC_NATIVE_GL=1",
              "-DISAAC_NO_STEAM=1", "-D_REENTRANT", "-D_GNU_SOURCE",
              "-Wall", "-Wno-unused-parameter", "-Wno-unused-function"] + COMMON + INC
# Steam Cloud transport (CM websocket + sync engine): same flags, but without
# ISAAC_NO_STEAM so the files are compiled as the real transport.
STEAM_FLAGS = [f for f in HOST_FLAGS if not f.startswith("-DISAAC_NO_STEAM")]
LUA_FLAGS = ["-std=gnu99", "-DLUA_USE_POSIX", "-DLUA_USE_LONGJMP", "-w", "-O2", "-fPIC"] + COMMON
LIFT_FLAGS = ["-std=gnu11", "-w", "-O2", "-DNDEBUG", "-fPIC"] + COMMON + INC


def run(cmd, **kw):
    r = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, **kw)
    return r


def sha_key(cmd) -> str:
    return hashlib.sha256(" ".join(str(c) for c in cmd).encode()).hexdigest()[:16]


def compile_jobs(jobs, nproc):
    failed = []
    t0 = time.time()

    def one(job):
        src, obj, key, cmd = job
        r = run(cmd)
        if r.returncode == 0:
            obj.with_suffix(".key").write_text(key)
        return src, obj, r

    with cf.ThreadPoolExecutor(max_workers=nproc) as ex:
        for src, obj, r in ex.map(one, jobs):
            if r.returncode:
                failed.append((src, r.stderr))
    return failed, time.time() - t0


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--jobs", type=int, default=6)
    ap.add_argument("--skip-java", action="store_true")
    ap.add_argument("--skip-apk", action="store_true")
    ap.add_argument("--only", help="compile only sources whose name contains this")
    args = ap.parse_args()

    OBJ.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)

    # The lifted tree's gu/missing.txt leaves weak aborting stubs, but indirect
    # call sites resolve through dispatch_tbl, which has no entry for them. Add
    # a small hook to the host copy so android_isaac_gaps.c can resolve them.
    # Idempotent: a fresh M2 build regenerates host_trap.c without the hook.
    trap_c = BN / "src/scripts/recomp/host/src/host_trap.c"
    if trap_c.exists():
        t = trap_c.read_text()
        if "isaac_android_gap_call" not in t:
            old = ("    if (isaac_lifted_dispatch(target, s))\n"
                   "        return;\n"
                   "    recomp_call_indirect_slow(s, target);")
            new = ("    if (isaac_lifted_dispatch(target, s))\n"
                   "        return;\n"
                   "    if (isaac_android_gap_call(target, s))\n"
                   "        return;\n"
                   "    recomp_call_indirect_slow(s, target);")
            if old not in t:
                raise SystemExit("host_trap.c hook point not found; cannot patch gap dispatch")
            t = t.replace(old, new, 1)
            decl = "int isaac_android_gap_call(uint32_t target, CpuState *restrict cpu);\n"
            pos = t.find("int isaac_indirect_call(uint32_t target, CpuState *restrict cpu) {")
            if pos < 0:
                raise SystemExit("host_trap.c isaac_indirect_call not found; cannot patch gap dispatch")
            t = t[:pos] + decl + t[pos:]
            trap_c.write_text(t)

    units = []  # (src, flags, prefix)

    # upstream host runtime (patched by the M2 prepare step)
    for s in sorted((BN / "src/scripts/recomp/host/src").glob("*.c")):
        if s.name == "host_audio_web.c":
            continue
        units.append((s, HOST_FLAGS, "host_"))
    for s in sorted((BN / "src/scripts/recomp/host/generated").glob("*.c")):
        units.append((s, HOST_FLAGS, "host_"))
    for name in ("boot_integration.c", "recomp_rt.c"):
        units.append((BN / "src/scripts/recomp/lift" / name, HOST_FLAGS, "host_"))

    # Lua 5.3.3 with the game DLL's ABI (LUA_EXTRASPACE 4)
    for name in LUA_CORE:
        units.append((LUA / (name + ".c"), LUA_FLAGS, "lua_"))

    # lifted TUs + dispatch table + stubs (hooked copies from the M2 build)
    hooked = {}
    for s in sorted((BN / "lift-hooked").glob("*.c")):
        hooked[s.name] = s
    lift_srcs = [GU / "stubs.c", GU / "dispatch_tbl.c"] + sorted(GU.glob("lifted_*.c"))
    for s in lift_srcs:
        units.append((hooked.get(s.name, s), LIFT_FLAGS, "lift_"))

    # upstream native platform files (the darkos set), minus SDL window/steam
    for s in sorted((HOST / "native").glob("*.c")):
        if s.name in SKIP_NATIVE:
            continue
        units.append((s, HOST_FLAGS, "native_"))

    # Steam Cloud transport (CM over TLS, sync engine, QR auth, SHA-1, ZIP)
    for s in sorted((HOST / "native").glob("*.c")):
        if s.name in STEAM_SOURCES:
            units.append((s, STEAM_FLAGS, "native_"))

    # our Android platform layer
    for s in (AND / "native_window_android.c", AND / "android_input.c", AND / "android_jni.c",
              AND / "android_steam_jni.c", AND / "android_isaac_gaps.c",
              AND / "android_achievements.c"):
        units.append((s, HOST_FLAGS, "android_"))

    if args.only:
        units = [u for u in units if args.only in u[0].name]

    jobs = []
    for src, flags, prefix in units:
        obj = OBJ / (prefix + src.stem + ".o")
        cmd = [CC, "-c"] + flags + [src, "-o", obj]
        key = sha_key(cmd)
        keyf = obj.with_suffix(".key")
        if (obj.exists() and keyf.exists() and keyf.read_text() == key
                and obj.stat().st_mtime >= src.stat().st_mtime):
            continue
        jobs.append((src, obj, key, cmd))

    if jobs:
        print(f"compile: {len(jobs)} of {len(units)} objects stale, {args.jobs} jobs")
        failed, secs = compile_jobs(jobs, args.jobs)
        if failed:
            for src, err in failed:
                print("FAILED", src)
                lines = [l for l in err.splitlines() if "error" in l.lower()]
                for l in lines[:12]:
                    print("   ", l)
            print(f"compile: {len(failed)} failed in {secs:.1f}s")
            return 1
        print(f"compile: ok in {secs:.1f}s")
    else:
        print(f"compile: all {len(units)} objects up to date")
    if args.only:
        return 0

    objs = sorted(OBJ.glob("*.o"))
    so = OUT / "libisaac.so"
    print(f"link: {len(objs)} objects -> {so}")
    r = run([CC, "-shared", "-o", so] + objs + [
        "-L", OPENAL_BUILD, "-lopenal",
        "-lEGL", "-lGLESv3", "-landroid", "-llog", "-lm", "-ldl", "-lz",
        "-Wl,-soname,libisaac.so", "-Wl,-z,max-page-size=16384",
        "-Wl,--no-undefined",
    ])
    if r.returncode:
        print(r.stdout[-3000:])
        print(r.stderr[-6000:])
        return 1
    print(f"link: ok, {so.stat().st_size / 1048576:.1f} MB")

    if args.skip_java:
        return 0
    return build_apk()


def build_apk() -> int:
    jdir = OUT / "java"
    classes = OUT / "classes"
    if classes.exists():
        shutil.rmtree(classes)
    classes.mkdir(parents=True)
    java_srcs = sorted((AND / "java").rglob("*.java"))
    r = run(["javac", "--release", "8", "-Xlint:-options", "-classpath", ANDROID_JAR,
             "-d", classes] + java_srcs)
    if r.returncode:
        print(r.stdout[-2000:])
        print(r.stderr[-4000:])
        return 1
    print("javac: ok")

    dexdir = OUT / "dex"
    if dexdir.exists():
        shutil.rmtree(dexdir)
    dexdir.mkdir()
    cfiles = sorted(classes.rglob("*.class"))
    r = run([BUILD_TOOLS / "d8", "--release", "--min-api", "30",
             "--lib", ANDROID_JAR, "--output", dexdir] + cfiles)
    if r.returncode:
        print(r.stdout[-2000:])
        print(r.stderr[-4000:])
        return 1
    if not (dexdir / "classes.dex").exists():
        print("d8: classes.dex missing")
        return 1
    print("d8: ok")

    base = OUT / "base.apk"
    link_args = [BUILD_TOOLS / "aapt2", "link", "-o", base,
                 "--manifest", AND / "AndroidManifest.xml",
                 "-I", ANDROID_JAR,
                 "-A", AND / "assets",
                 "--min-sdk-version", "30", "--target-sdk-version", "34"]
    res_dir = AND / "res"
    if res_dir.is_dir():
        res_zip = OUT / "res.zip"
        rc = run([BUILD_TOOLS / "aapt2", "compile", "--dir", res_dir, "-o", res_zip])
        if rc.returncode:
            print(rc.stdout[-2000:])
            print(rc.stderr[-4000:])
            return 1
        link_args += ["-R", res_zip]
    r = run(link_args)
    if r.returncode:
        print(r.stdout[-2000:])
        print(r.stderr[-4000:])
        return 1
    print("aapt2 link: ok")

    unaligned = OUT / "tboi-recomp-unaligned.apk"
    shutil.copyfile(base, unaligned)
    openal_out = OUT / "libopenal.so"
    src_openal = OPENAL_BUILD / "libopenal.so"
    if not openal_out.exists() or openal_out.stat().st_mtime < src_openal.stat().st_mtime:
        shutil.copyfile(src_openal, openal_out)
        strip = NDK / "toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-strip"
        if strip.exists():
            run([strip, "--strip-unneeded", openal_out])
    libs = {
        "classes.dex": dexdir / "classes.dex",
        "lib/arm64-v8a/libisaac.so": OUT / "libisaac.so",
        "lib/arm64-v8a/libopenal.so": openal_out,
    }
    with zipfile.ZipFile(unaligned, "a") as z:
        for arc, path in libs.items():
            zi = zipfile.ZipInfo(arc)
            zi.compress_type = zipfile.ZIP_STORED
            zi.external_attr = 0o644 << 16
            z.writestr(zi, path.read_bytes())
    print("apk entries: classes.dex + 2 native libs")

    aligned = OUT / "tboi-recomp-aligned.apk"
    r = run([BUILD_TOOLS / "zipalign", "-P", "16", "-f", "4", unaligned, aligned])
    if r.returncode:
        print(r.stdout[-2000:])
        print(r.stderr[-2000:])
        return 1

    ks = AND / "debug.keystore"
    if not ks.exists():
        r = run(["keytool", "-genkeypair", "-keystore", ks, "-alias", "tboi",
                 "-storepass", "android", "-keypass", "android",
                 "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000",
                 "-dname", "CN=TBOI Recomp Debug, O=local"])
        if r.returncode:
            print(r.stdout[-2000:], r.stderr[-2000:])
            return 1
    final = OUT / "tboi-recomp-debug.apk"
    r = run([BUILD_TOOLS / "apksigner", "sign", "--ks", ks, "--ks-key-alias", "tboi",
             "--ks-pass", "pass:android", "--key-pass", "pass:android",
             "--out", final, aligned])
    if r.returncode:
        print(r.stdout[-2000:], r.stderr[-2000:])
        return 1
    r = run([BUILD_TOOLS / "apksigner", "verify", "--verbose", final])
    print(r.stdout.strip().splitlines()[0] if r.stdout else "")
    print(f"apk: {final} ({final.stat().st_size / 1048576:.1f} MB)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
