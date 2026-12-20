## Summary

<!-- What this changes, and why. -->

Closes #

## Type of change

- [ ] Android platform layer (JNI / input / window / audio)
- [ ] Steam Cloud sync (transport, auth, sync engine, token flow)
- [ ] Build or device script
- [ ] Latest-version definition / re-lift runbook
- [ ] CI or repo workflow
- [ ] Documentation

## Private-repo boundary

- [ ] No game binaries (`*.exe`, `*.dll`, `*.iso`), toolchains (`tools/`),
      Wine prefix, or Ghidra project files were committed.
- [ ] No Nicalis-derived content was copied into the public clean-room repo.
- [ ] Anything game-derived stays private in this repository or local disk.

## Verification performed

<!-- Commands actually run, and observed results. -->

```sh
# e.g. bash scripts/build-android.sh
# e.g. bash scripts/verify-apk.py
# e.g. adb logcat -s IsaacRecomp | grep '\[steam-sync\]'
```

- [ ] Checks pass (CI: sanity, python/shell syntax, required files)
- [ ] Relevant logs/reports updated (README / PLAN / CHANGELOG as needed)

## Notes

Anything a reviewer should know that the diff does not show.
