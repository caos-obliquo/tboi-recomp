#!/usr/bin/env python3
"""Static sanity check of the built APK / native libs (no writes)."""
import os
import subprocess
import sys
import zipfile
from pathlib import Path

AND = Path(__file__).resolve().parent.parent / "android"
OUT = AND / "build"
APK = OUT / "tboi-recomp-debug.apk"
NDK = Path(os.environ.get("ANDROID_NDK", str(Path.home() / "Android/ndk/29.0.14206865")))
BT = Path(os.environ.get("ANDROID_BUILD_TOOLS", str(Path.home() / "Android/build-tools/37.0.0")))
READELF = NDK / "toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-readelf"
AAPT2 = BT / "aapt2"


def sh(cmd):
    r = subprocess.run([str(c) for c in cmd], capture_output=True, text=True)
    return r.stdout + r.stderr


def dump_zip(p: Path) -> None:
    print("apk:", p.name, f"{p.stat().st_size/1048576:.1f} MB")
    with zipfile.ZipFile(p) as z:
        for zi in z.infolist():
            with open(p, "rb") as f:
                f.seek(zi.header_offset + 26)
                hdr = f.read(4)
                fnlen = int.from_bytes(hdr[0:2], "little")
                extralen = int.from_bytes(hdr[2:4], "little")
            data_off = zi.header_offset + 30 + fnlen + extralen
            print(f"  {zi.filename:38s} {zi.file_size:10d} comp={zi.compress_type} "
                  f"lextra={extralen:5d} data_off={data_off:10d} mod16k={data_off % 16384}")


def main() -> int:
    for name in ("tboi-recomp-aligned.apk", "tboi-recomp-debug.apk"):
        p = OUT / name
        if p.exists():
            dump_zip(p)
    apk = APK if APK.exists() else next(OUT.glob("tboi-*.apk"))
    print("\n".join(sh([AAPT2, "dump", "badging", apk]).splitlines()[:10]))
    for lib in ("libisaac.so", "libopenal.so"):
        p = OUT / lib
        print(f"--- {lib} ({p.stat().st_size/1048576:.1f} MB)")
        for line in sh([READELF, "-d", p]).splitlines():
            if "NEEDED" in line or "SONAME" in line:
                print("  ", line.strip())
        for line in sh([READELF, "-l", p]).splitlines():
            if "LOAD" in line:
                print("  ", line.strip())
    nm = sh(["nm", "-D", str(OUT / "libisaac.so")])
    hits = [l for l in nm.splitlines() if any(k in l for k in (
        "Java_org_tboi", "JNI_OnLoad", "isaac_native_pad_state",
        "isaac_native_window_open", "isaac_native_main", "isaac_native_screen_fbo"))]
    print("--- symbols")
    print("\n".join("  " + h for h in hits[:20]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
