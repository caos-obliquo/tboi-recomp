# Reference-parity audit: Steam Cloud sync and achievements

Status: Task 5.15 (2026-12-22). This is an **offline-only** audit of the Steam
Cloud sync and achievement behavior in this repository against the strategies
enumerated for two reference Android ports:

- `jakobkhansen/SilksongAndroid`
- `OmegaUwUr/SilksongAndroid-Achievements`

The reference repositories are **not checked out locally**, and this audit made
no network, Steam, device or `adb` call and no attempt to fetch them. Every
statement below about a reference repository's approach is
**reference-only, not re-verified offline**; it reflects only the strategies
already enumerated in the Task 5.15 plan. No external code was copied and no
JavaSteam dependency was added.

Status legend:

- **verified locally** — our behavior exists in the declared files and is
  exercised by the offline host-compiled tests in
  `scripts/test_steam_cloud.py` / `scripts/test_achievements.py`.
- **gap** — the strategy is absent or only partially present; a follow-up is
  listed in §3. Gaps in files outside the Task 5.15 scope were not edited.
- **N/A** — not applicable to this repository's Java-free native build, with
  the reason stated.

## 1. Parity matrix

| # | Strategy | Reference approach (reference-only, not re-verified offline) | Our implementation (file:line) | Status | Rationale / difference |
|---|---|---|---|---|---|
| 1 | JavaSteam QR / password auth | JavaSteam-based Android sign-in with QR code and password options. | No JavaSteam and no in-app sign-in. A refresh-token file is provisioned from a PC via `scripts/push-steam-token.sh` and read from the app-private internal game directory: `android/android_jni.c:1623-1670, 2692-2744`; runbook in `docs/steam-cloud-menu.md` §6.1. | gap | Our Android build is javac-based and intentionally has no JavaSteam dependency; the existing native CM websocket/TLS path already logs on with the refresh token. In-app QR/password auth would require Java bridge/UI changes in unlisted files (see follow-up). |
| 2 | Encrypted token store | Encrypted token storage (reference-only). | App-private plaintext `files/game/steam-token.txt`, mode `0600`, owner/mode/non-regular checks in `token_file_status`: `android/android_jni.c:181-188, 668-673, 1623-1670, 2732-2744`; script streams via stdin with `umask 077`/`chmod 600`; tests `scripts/test_steam_cloud.py:941-953`. | gap | Only app-private file permissions and ownership are enforced; no Android Keystore/encryption layer. An encrypted store needs a Java/keystore bridge (unlisted files). Privacy boundary still forbids logging the token or `steamid`. |
| 3 | Steam Cloud timestamp compare / conflict prompts | Compare local vs cloud timestamps and prompt the user on conflicts instead of silently overwriting (reference-only). | Upstream sync baseline `saves/steam-sync-state.txt` gates explicit policies (`android/android_jni.c:874-911`); ask hook `steam_sync_ask` (`:1551-1621`) resolves Java choices `cancel/keep_local/keep_remote` to patched ask returns `defer/keep_local/use_cloud` (`:859-869`), prompts with parsed local/remote mtimes (`:802-853`, `:706-790`), and the automatic path always defers (`:866-868`, `:1721-1789`). Host tests: `scripts/test_steam_cloud.py:986-1135`; patch contract `patches/0003-steamsync-conflict-defer.patch`. | verified locally | Host harness proves unresolved/cancelled/timed-out prompts resolve to cancel/defer and never use the cloud copy, explicit policies defer when the baseline is missing/empty/symlink, and an unresolved conflict blocks automatic clean-quit push (`cloud_auto_sync_blocked`, `android/android_jni.c:1093-1097, 1731-1738`; test `scripts/test_steam_cloud.py:1115-1133`). Live Steam/device exchange is still unprobed. |
| 4 | Save history | In-app history of saved states (reference-only). | Timestamped local backup snapshots with metadata-only manifests under `files/game/steam-cloud-backup/<UTC-stamp>/` (`android/android_jni.c:1137-1385`); automatic startup pull uses the upstream engine's per-slot backup under `saves/save_backups/steam-<timestamp>/` (`docs/steam-cloud-menu.md` §3.4). | gap | Snapshots exist but there is no in-app history viewer/restore UI; that UI belongs in unlisted Java files (`ControlsView.java`/`NativeBridge.java`). |
| 5 | Local verified pre-download backups with newest-5 retention | Local-side backup taken and verified before download, keeping the newest five (reference-only). | Manual worker calls `cloud_backup_saves` before any network/save work (`android/android_jni.c:1881-1899`); copies all six local slot files into a fresh `0700` dir as `0600`, rejects symlinked/insecure base (`:1297-1384`), verifies each copy byte-for-byte (`cloud_verify_copy`, `:1145-1188`, called at `:1338-1346`), aborts with `save_invalid` if backup fails (`:1882-1888`), and prunes own older timestamped backups to the newest five (`cloud_prune_backups`, `:1263-1294`, `CLOUD_BACKUP_KEEP`, `:280`, called at `:1381`). Tests: `scripts/test_steam_cloud.py:1292-1505, 1873-1894`. | verified locally (local side) | Local pre-operation backup, post-copy byte verification and newest-5 retention are now implemented and tested offline. **Difference:** the Steam copy is not pre-downloaded before a replace; the backup holds only the phone side, so for `keep_local` there is no remote-side copy. Remote pre-download would change the upstream sync flow (unlisted upstream/patch files). |
| 6 | In-game shim + `SteamUserStats` `storeUserStats` confirmation only on an accepted server response | In-game shim calls SteamUserStats and confirms only after an accepted server response (reference-only). | No in-game shim and no SteamUserStats/storeUserStats call. Local core parses definitions/saves, queues stable `steam_name` keys and uses an injectable transport that is **NULL by default** (`android/android_jni.c:2768`; `android/android_achievements.c:72-87`); only `AA_PUBLISH_OK` confirms, and confirmation is persisted before it counts (`:2001-2138`; rollback on save failure at `:2120-2170`); unverified CM framing stays gated (`android/android_achievements.h:53-76`, `docs/steam-achievements.md` §2.3). Tests: `scripts/test_achievements.py:1485-1563, 2097-2360`. | gap (by design; confirmation semantics verified locally) | Our javac build has no JavaSteam and no live-probed CM achievement framing, so achievement transport is **local-only/unverified until a live probe**. Unlocks are never fabricated: backfill reads only validated local save bytes and queue entries stay `pending` without an accepted transport response. |
| 7 | Viewer metadata / filters / secret concealment | Achievement viewer showing metadata, filters and concealed secret descriptions (reference-only). | No achievement viewer exists in the repository; local core exposes definition metadata (`text`, `gfx`, `steam_description`, `steam_name`) through bounded parsing (`android/android_achievements.c:978-1170`) and privacy rules forbid logging/rendering secret material (`docs/steam-achievements.md` §3). Logs carry counts/categories only, never entry names (`scripts/test_achievements.py:2354-2400`). | N/A / gap | There is no viewer UI to compare; concealment of secret descriptions in a viewer would be a UI feature in unlisted Java files. |
| 8 | Account-scoped display cache | Per-account cache of displayed achievement state (reference-only). | No account-scoped cache. The queue/state is app-private and keyed by stable `steam_name` with no account identifier fields (`android/android_achievements.c:1441-1589`; `android/android_achievements.h:11-13`); status reports presence-only token state and counts (`docs/steam-cloud-menu.md` §3.3). | N/A | Storing account identifiers is explicitly outside our privacy boundary; state intentionally contains no `steamid`/account fields. A future account-scoped view would need a privacy review. |

## 2. Explicit rationale for differences

- **javac-based Android build has no JavaSteam.** This repository compiles Java
  with `javac` and the native game/CM code directly; it does not depend on
  JavaSteam. Adding a JVM Steam library would require build/dependency changes
  in `android/build_android.py` and a new Java auth/token surface. Instead the
  existing native CM websocket/TLS stack plus a PC-provisioned refresh token
  remains the auth and Cloud transport.
- **Achievement transport is local-only/unverified until a live probe.** The CM
  achievement service framing (`Player.*`, `ClientGetUserStats`,
  `ClientStoreUserStats2`) has not been verified against a live account
  (`docs/steam-achievements.md` §2.3). The Android wiring installs no transport
  by default (`android/android_jni.c:2768`), so flushes stay deferred/unverified
  and never claim a Steam-side unlock. The confirmation-only-on-accepted-response
  rule is still implemented and tested behind the injectable transport.
- **Privacy boundary.** No token value, raw `steamid`/account id, phone serial
  or personal absolute path is stored in the settings/queue files, logged, or
  returned in status snapshots; account-scoped caches are therefore not
  implemented.

## 3. Gaps and follow-ups (outside Task 5.15 file scope)

These are recorded, not edited in Task 5.15:

1. **In-app QR/password auth (JavaSteam or native replacement)** — would touch
   `android/android_steam_jni.c`, `android/java/org/tboi/recomp/SteamTls.java`,
   `android/java/org/tboi/recomp/IsaacActivity.java`,
   `android/java/org/tboi/recomp/ControlsView.java`,
   `android/java/org/tboi/recomp/NativeBridge.java` and/or
   `android/build_android.py`. Do not add JavaSteam without an explicit build
   decision.
2. **Encrypted token store** — requires an Android Keystore/Java bridge in the
   unlisted Java/JNI files; the current file remains app-private mode `0600`.
3. **Achievement viewer metadata/filters/secret concealment and save-history
   restore UI** — requires Java UI work in `ControlsView.java` /
   `NativeBridge.java` / `IsaacActivity.java`; the local core already exposes
   bounded metadata and timestamped backup snapshots.
4. **Remote-side pre-download backup** — the reference pre-downloads remote
   saves before replacing; our manual worker backs up only the local phone side
   before the upstream engine downloads/uploads. Changing this would touch the
   upstream sync engine and tracked patch files, not the Task 5.15 files.
5. **Live CM achievement probe / `storeUserStats` acknowledgement** — still
   deferred to Task 4.2 / issue #8 (`docs/steam-achievements.md` §6.4);
   until then no transport is installed by default.

## 4. Defects found and fixed inside Task 5.15 scope

- **Unpersisted confirmation/failure state drift** (`android/android_achievements.c:2120-2170`):
  `android_achievements_apply_ack` and `android_achievements_apply_failure`
  mutated the in-memory queue entry before the atomic state save. If the save
  failed, the entry stayed confirmed or kept incremented retry fields in memory
  even though the call returned `AA_ERR_IO`. Both now snapshot and roll back the
  entry on save failure. Covered by
  `scripts/test_achievements.py:1530-1563` (`flushfail` harness command).
- **Auto-push conflict gate made host-testable** (`android/android_jni.c:1093-1097,
  1731-1738`): the unresolved-conflict condition moved into the host-testable
  cloud block (`cloud_auto_sync_blocked`) and is now exercised behaviorally by
  `scripts/test_steam_cloud.py:1115-1133` (only an initialized, push, conflict
  last-result blocks; pull and every non-conflict status do not).
- **Backup verification and newest-5 retention** (`android/android_jni.c:1145-1188,
  1263-1294, 1338-1346, 1381`): backups now verify each copied file byte-for-byte
  and prune only our own manifest-bearing timestamped backup directories beyond
  the newest five, leaving unknown/stray content untouched. Covered by
  `scripts/test_steam_cloud.py:1437-1505`.

## 5. Offline test evidence

Run serially with no device, network, Steam, or `adb`:

```sh
python3 scripts/test_steam_cloud.py
python3 scripts/test_achievements.py
```

The host harnesses compile the `STEAM_CLOUD_HOST_BEGIN/END` block of
`android/android_jni.c` and `android/android_achievements.c` with a host C
compiler and use synthetic fixtures only. No token value, raw account
identifier, phone serial, personal absolute path, real save, or game-derived
definition is included in this document or the tests.
