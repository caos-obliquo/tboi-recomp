# tboi-recomp — Repentance+ on Android (recompiled)

Workspace for turning the Repentance+ 1.9.7.20 static-recompilation (base:
`erofey88/isaac-repentance-plus-native-aarch64`) into an Android build.

See [PLAN.md](PLAN.md) for milestones, inputs and the build-environment plan.

## Layout

```
inputs/isaac-ng.exe.unpacked.exe   DRM-free PE (9,349,632 B, sha256 b29ce1c1…fd79ace)
inputs/SHA256SUMS.txt              its checksum
src/erofey88/                      source release v1.2 (a3e86e9) — pinned clone
build/                             generated (work dir, dist_aarch64, apk output)
logs/                              build logs
docs/                              notes, findings
```

Everything machine-generated is gitignored (see `.gitignore`).

## State (2026-12-20)

- M0 done: inputs verified, source cloned, Steamless toolchain tested
  (`~/recomp-work/steamless/`, prefix `~/recomp-work/steamless-prefix`).
- M1 next: build environment. Docker is missing; podman is installed but needs a working
  storage driver, and `/` has 19 GB free.
- Play-now fallback: `https://tboi.online` in Chrome (WASM recomp), or GameNative.

## Quick checks

```sh
sha256sum inputs/isaac-ng.exe.unpacked.exe
# expect b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace
```
