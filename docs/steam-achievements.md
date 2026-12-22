# Steam achievements spike: real-time unlock capture and backfill (Android)

Status: **Tasks 3.1–3.4 implementation record** for Phase 3. This document
records what was verified on 2026-12-22, chooses the transport and fallback
policy for Tasks 3.2–3.4, and describes the implemented local core, JNI
lifecycle wiring, injectable publish transport and deterministic tests
(§6.4). No live CM achievement call has been observed and no achievement has
been written to Steam: network publishing is default-off behind an unverified
transport gate, and the live probe is deferred to Task 4.2 / issue #8.

Implementation status (2026-12-22): the native parser/queue, JNI lifecycle
hooks and default-off verified-gated transport interface in
`android/android_achievements.c/.h`, `android/android_jni.c` and
`scripts/test_achievements.py` are shipped (offline deterministic tests wired
into `.github/workflows/ci.yml` with `py_compile` and execution; Task 5.15
added local-flag-only backfill and state-persist rollback coverage). No
transport is installed by default, so every flush stays local-only /
`deferred-unverified` until a live probe is recorded here. The offline parity
audit against the two reference repositories is in
`docs/reference-parity.md`; the achievement transport remains local-only /
unverified until a live probe, and no in-game SteamUserStats shim or viewer is
implemented. The Steam Cloud
control menu and its [no-adb mobile runbook](steam-cloud-menu.md#6-no-adb-mobile-only-runbook)
/ [version-mismatch caveat](steam-cloud-menu.md#63-version-mismatch-caveat-older-pc-builds-vs-verified-android-build)
are documented separately in `docs/steam-cloud-menu.md`; achievement tracking
continues offline even when Cloud sync is off or no token is installed.

No token value, raw account identifier, phone serial, or personal absolute path
is recorded here. Game-derived definitions and local save bytes are inspected
locally only and remain untracked (`.gitignore:2-12`).

---

## 1. Verified spike findings

### 1.1 Token, transport and existing Steam Cloud session

| Finding | Evidence |
|---|---|
| The token file is app-private `files/game/steam-token.txt`, two lines (`steamid=` and `token=`). It is installed by `scripts/push-steam-token.sh`, streamed over adb stdin without a temp file, verified as mode `600`, and never echoed. | `scripts/push-steam-token.sh:9-11, 24-27, 32-44`; install path and mode assertions in `scripts/test_steam_cloud.py:208-270` |
| The token is a Steam refresh token used to log on to the Steam CM websocket. It is parsed/consumed by the upstream `native_steamsync.c` and passed to the CM client as `steamid` + `token`. | `android/android_jni.c:1439-1506` (specifically `:1467-1478, 1505-1506`); spike probe of `src/erofey88/sources/isaac-switch-native/host/native/native_steamsync.c` (gitignored upstream tree; see `android/build_android.py:45`) |
| Android already compiles the real CM/sync transport: `native_steamcm.c`, `native_steamproto.c`, `native_steamsync.c`, `native_steamauth.c`, `native_qr.c`, `native_sha1.c`, `native_zip.c`, without `ISAAC_NO_STEAM`. | `android/build_android.py:58-60, 78-80, 179-182`; `CHANGELOG.md:142-146`; `PLAN.md:147-155` |
| The CM transport resolves CM hosts (`CMListForConnect`) and speaks a TLS websocket. On Android the TLS layer is Java `SSLSocket` through `SteamTls.java` and `android_steam_jni.c`; the upstream patch switches the `__SWITCH__` TLS path to `__ANDROID__` calls. | `patches/0001-native-steamcm-android-tls.patch:1-3, 10, 19, 30-34, 51-79`; `android/android_steam_tls.h:1-5, 19-29`; `android/android_steam_jni.c:1-8, 99-140`; `android/java/org/tboi/recomp/SteamTls.java:13-21, 34-56` |
| CM logon (`cm_logon`), session open (`isaac_steamcm_open`) and token revoke (`isaac_steamcm_revoke`) are the existing refresh-token paths. | `patches/0001-native-steamcm-android-tls.patch:162-170` (old `native_steamcm.c:733`, new `:812`), `:180-190` (old `:1150`, new `:1229`), `:192-203` (old `:1226`, new `:1302`) |
| Implemented CM operations verified by the spike probe: `Cloud.EnumerateUserFiles`, `Cloud.ClientFileDownload`, `Cloud.BeginHTTPUpload`, `Cloud.CommitHTTPUpload`, ownership ticket `857`/`858`, and `Authentication.RevokeToken`. | Task 3.1 spike probe of the upstream `native_steamcm.c` (path above; patch hunks in `patches/0001-native-steamcm-android-tls.patch:162-214`) |
| The plain HTTPS helper (`isaac_steamcm_webapi`) is unauthenticated and is only used alongside the QR auth flow. There is no Web API OAuth flow and no publisher/Web API key path in this repo or the upstream host. | `patches/0001-native-steamcm-android-tls.patch:212-220`; `android/java/org/tboi/recomp/SteamTls.java:15-18`; spike probe (no OAuth/publisher key configuration is present) |
| Candidate achievement CM service calls (`Player.*`, `ClientGetUserStats`, `ClientStoreUserStats2`) are plausible from the protocol, but **UNVERIFIED**: no live CM exchange, protobuf acceptance or EMSG acknowledgement has been observed. | Task 3.1 spike finding; **no claim of a working unlock path is made** |

Current wiring fact: `android_jni.c` calls `steam_sync_run(0, internal_game,
saves)` before `isaac_native_main` and `steam_sync_run(1, internal_game, saves)`
after it (`android/android_jni.c:2425, 2489`). `ISAAC_STEAM_SYNC=0` disables
the sync run (`:147-150, 1538-1543`). With no token file, the run is skipped
cleanly and the game stays offline (`:1452-1460`). The `INTERNET` permission
is already declared (`android/AndroidManifest.xml:9`).

### 1.2 Definitions and local save state

| Finding | Evidence / provenance |
|---|---|
| Achievement definitions ship inside the user's own payload in `guest/resources/packed/afterbirthp.a` (641 entries, ids `1..641`, fields `text`, `gfx`, `steam_name`, `steam_description`). `afterbirth.a` has 276 entries and `config.a` has 179. The payload archive mount order prefers the earlier archive (`afterbirthp.a` first). | Task 3.1 spike probe of the local payload (`guest/resources/packed`); archive order recorded in `docs/touch-hud.md:317-320` and `scripts/make_hud_assets.py:42-43`. These game-derived files are never fetched at runtime and never committed. |
| `persistentgamedataN.dat` stores local unlocked state: magic `ISAACNGSAVE10R  ` (16 bytes), first section header at `0x14` with `id=1` and `count=642`, payload starting at `0x20` with one byte per achievement id (`0` unused, `1` unlocked), and a trailing CRC. | Task 3.1 spike probe of the local PC-imported save files staged under `logs/pc-sync/` (`scripts/sync-pc.sh:8-10, 20`); `logs/` is gitignored (`.gitignore:4`) |
| The PC-imported local saves in that staging directory are **not phone state**. Slot 1 has `588/642` unlocked, including Tainted Lost (local XML id `484`, text `You unlocked "The Lost"`, `steam_name` `The Baleful`) and The Lamb achievements (local XML ids `41`, `348`, `221`, `239`). Slot 2 is locked. No Android on-device save/profile exists in the repository. | Task 3.1 spike probe; PC import workflow documented in `scripts/sync-pc.sh:8-10, 33-41` and `PLAN.md:136-144`; `logs/` ignored by `.gitignore:4` |

The PC-imported slot-1 numbers above are **provenance for the spike and a test
fixture reference only**. They are not a hardcoded unlock list and must never be
seeded into a device that does not have the corresponding local save bytes.

### 1.3 Build and JNI surface

- `android/build_android.py:185-187` lists the explicit Android C source tuple:
  `native_window_android.c`, `android_input.c`, `android_jni.c`,
  `android_steam_jni.c`, `android_isaac_gaps.c`, `android_achievements.c`.
- `android/android_jni.c:61-72` (`JNI_OnLoad`) initializes the Steam TLS JNI
  bridge, the Cloud bridge and pipes stderr to logcat.
- `android/android_jni.c:95-175, 1439-1607` contains the Cloud save sync
  helpers/callbacks and sync run; achievement hooks are in §6.4.
- `android/java/org/tboi/recomp/NativeBridge.java:1-300` has no achievement
  methods (lifecycle/input/menu, Cloud `:236-249`, `readGameState` `:299`).
- `README.md:198, 372` and `PLAN.md:180-183` record achievements (issue #8)
  as open work.

---

## 2. Chosen protocol and provenance

### 2.1 Extend the existing Steam CM refresh-token session

The chosen protocol for Steam-side achievement schema/read and unlock calls is
an **extension of the existing CM websocket session** already used by Cloud
sync, in the same refresh-token logon (`native_steamcm.c` / `native_steamcm.h`,
TLS through `android_steam_jni.c` → `SteamTls.java`). Rationale:

1. The app already has a working, patched CM transport and token provisioning
   path (`android/android_jni.c:95-175, 1439-1478`; `patches/0001-native-steamcm-android-tls.patch`).
2. The refresh token already authorizes the CM session; no additional secret,
   OAuth flow or publisher key is needed.
3. Adding achievement operations to that same session keeps one token store and
   one privacy boundary.

Implementation shape for Tasks 3.2–3.4:

- Add native achievement schema/read and unlock request helpers behind the
  existing `native_steamcm` session access. The build compiles the transport
  with `STEAM_FLAGS` (no `ISAAC_NO_STEAM`) (`android/build_android.py:78-80`),
  so the additions belong in the upstream CM module and an accompanying
  tracked upstream patch.
- Keep the Android-specific state machine, local save/definition parsing, queue
  and privacy rules in `android/android_achievements.c/.h`, with thin JNI hooks
  in `android/android_jni.c`.

### 2.2 Authentication and no-go: Steam Web API unlock

**No-go:** Steam Web API unlock calls are rejected for this project. There is
no publisher/Web API key, no OAuth client and no Web API authorization path in
the repository or upstream host; `isaac_steamcm_webapi` is the plain
unauthenticated helper tied to QR auth only
(`patches/0001-native-steamcm-android-tls.patch:212-220`). Any task attempt to
introduce a publisher key, OAuth flow or Web API unlock shortcut is out of
scope and must be rejected.

### 2.3 Unverified acceptance gate

The spike found candidate CM achievement service names (`Player.*`,
`ClientGetUserStats`, `ClientStoreUserStats2`) only. Their protobuf schemas,
message IDs, field layouts and EMSG acceptance have **not** been verified.
Therefore:

- Treat all achievement service calls as **unverified until a live probe**
  captures a successful schema read and an accepted unlock acknowledgement
  against the user's account.
- Keep network unlock behind an explicit default-off capability gate until the
  probe evidence is recorded in this document. This is the same fail-closed
  pattern used for unverified guest offsets in `docs/touch-hud.md` (gated at
  zero until disassembly/probe evidence exists).
- Never log raw protobuf payloads or account identifiers during the probe; log
  only message names, sizes, result codes and redacted fields.
- Do not claim Steam-side unlocks from client optimism. Only a confirmed
  transport response may move a queue entry to `confirmed`.

---

## 3. Token-privacy rules

These rules apply to every Task 3.2–3.4 file, log line, queue field, status
message and UI surface:

1. **Never log, print, commit or document** the token value or the raw
   `steamid`. This document contains neither. Existing token tests already
   assert that script output and adb arguments do not leak either value
   (`scripts/test_steam_cloud.py:1-6, 208-217, 261-270`).
2. Logs show **token presence only**, for example `token present` or `no token
   file`, never the parsed identities. Current Cloud-sync code logs only token
   presence (`android/android_jni.c:1478`) and fixed skip/error categories
   (`:1446-1474`). Any line that logs the numeric account id is a regression
   and must be rejected, not accepted as a pattern.
3. The token stays in the **app-private** file
   `files/game/steam-token.txt`, mode `600`, installed only by
   `scripts/push-steam-token.sh:9-11, 32-44`. No temporary copy, no adb-pushed
   temp file, no external-storage copy, no APK resource and no repository file.
   `steam_sync_run_options` resolves the token from the app-private internal
   game directory (`android/android_jni.c:1439-1452`); `Java_start` may still
   take an external game root for payload files (`android/android_jni.c:2322-2336`)
   but derives `internal_game` for the token/state path (`:2361-2369, 2400-2405`),
   and `token_file_status` checks ownership/mode (`:166-173`). It must never
   read the token from shared external storage.
4. No raw account identifiers in the achievement queue, status file, logcat,
   status overlay or UI. Queue keys are stable Steam achievement API names;
   state files contain no `steamid`, token, email or personal path.
5. `ISAAC_STEAM_SYNC=0` continues to disable network sync
   (`android/android_jni.c:147-150, 1538-1543`); when disabled or when no token is
   present, achievement tracking remains local-only and never opens a network
   session.
6. The upstream test fixture uses synthetic fragments and never a real token
   (`scripts/test_steam_cloud.py:101-127`). Any new `scripts/test_achievements.py`
   must follow the same synthetic-only rule.
7. Do not add account identifiers or token material to CI logs, issue text or
   commit messages; privacy regressions are release blockers.

---

## 4. No-go fallback and truthfulness

When the CM achievement transport is absent, disabled, unverified or failing:

- **Local-only tracking/queue is always available.** The app records unlocks
  and backfill candidates against stable Steam API names in an app-private
  queue, persists the queue and retries later. No network call is required for
  a run to start or finish (`android/android_jni.c:2425, 2467-2489` game-launch path
  must remain protected from sync failures).
- **Never claim a Steam-side unlock without confirmed transport.** UI, logs
  and status files must distinguish `local` / `pending` from
  `steam-confirmed`. A queued entry is not an unlocked Steam achievement.
- **Absent local state cannot be fabricated and must be re-earned.** If
  `persistentgamedataN.dat` is missing, unreadable, fails validation, or marks
  an achievement byte as `0`/absent, the app must not synthesize an unlock
  from external lists, wiki data, PC logs, hardcoded ids or the spike's
  `588/642` example. The player must re-earn it locally.
- **No silent failure:** log the failure category (token missing, parse
  rejected, transport unverified, CM error) without secrets, keep pending
  entries pending, and continue offline.

---

## 5. Stable-ID backfill policy

### 5.1 Stable keys: official `steam_name`, never local indices

- Read the achievement definitions from the user's own local payload archive
  (`guest/resources/packed/afterbirthp.a` first, then the existing mount order
  in `docs/touch-hud.md:317-320` / `scripts/make_hud_assets.py:42-43`).
- For each definition use the game's own `steam_name` field as the **stable
  Steam achievement ID**. Store and dedupe queue entries by `steam_name`.
- Never use the local numeric XML id or the save byte offset as the primary
  key. Local id `484` is a definition-local number, not a stable API key; for
  example the spike found XML id `484` maps to `steam_name` `The Baleful`. If a
  future payload renumbers or reorders definitions, the `steam_name` key must
  still identify the same Steam achievement.
- Do not hardcode a global name table. Resolve names from the definitions
  actually present in the local payload; skip entries without a non-empty
  `steam_name`.

### 5.2 Reading local save state

`persistentgamedataN.dat` is the only source of local unlocked state:

1. Verify the 16-byte magic `ISAACNGSAVE10R  `.
2. Read the section header at `0x14`: require `id=1` and `count=642` (or the
   count implied by the validated file length; reject inconsistent counts).
3. Read the payload at `0x20`: one byte per achievement id, id `0` unused,
   `1` = unlocked, `0` = not unlocked. Enforce bounds against the file size
   before indexing.
4. Verify the trailing CRC using the exact algorithm confirmed in Task 3.2.
   On any magic/header/size/CRC mismatch, treat the file as unreadable: do not
   backfill anything from it, fall back to local-only/re-earn behavior, and log
   only the rejection category.
5. Map each unlocked local id to its definition's `steam_name`. Unknown ids
   (no definition in this payload) are skipped, counted in logs without
   emitting a name, and never replaced by a guessed name.

### 5.3 Tainted Lost and The Lamb when local state records them

The spike observed the PC-imported local staging slot 1
(`logs/pc-sync/`, not phone state) with `588/642` unlocked, including:

- Tainted Lost: local XML id `484`, definition text
  `You unlocked "The Lost"`, `steam_name` `The Baleful`.
- The Lamb achievements: local XML ids `41`, `348`, `221`, `239` (several
  separate Lamb rows, not one name). The implementation resolves each id's
  `steam_name` from the local definitions at backfill time — Task 3.2 has no
  hand-written Lamb list. The synthetic test definitions name these rows
  `Synthetic Lamb One`..`Synthetic Lamb Four` for ids `41`, `221`, `239`, `348`;
  no real definition text is stored in code or tests.

Backfill includes these achievements **only when the device's own validated
local state records their unlock bytes as `1`**. Because the spike's slot-1
state is a PC-imported staging copy, a phone with no imported slot-1 save (or
with slot 2 locked) must not enqueue them; the player re-earns them locally.
No `588/642` count or snapshot is copied into code, docs tests or the queue.
Unstaged/absent Lamb rows and any id whose definition is missing from the local
payload are skipped; nothing is guessed or fabricated.

### 5.4 Idempotency, deduplication and retry

- Queue is keyed by `steam_name`; duplicate backfill and real-time discoveries
  collapse into one entry. Each entry records `pending` or `confirmed` (and a
  failure reason category), never a raw account id.
- Startup backfill and real-time capture both call the same `enqueue()` path;
  re-running backfill is idempotent and does not resurrect `confirmed` entries.
- Persist the queue and state atomically in the app-private game directory
  (write temp file inside the same directory, fsync/close, rename; never a
  shared external path). A truncated/corrupt state file is rejected safe and
  rebuilt from local save bytes without fabricating unlocks.
- Retry pending entries with bounded backoff across launches/flushes. Only a
  transport acknowledgement may mark `confirmed`; a failed or unverified call
  leaves the entry pending. No entry is silently dropped because of a transient
  error.
- Local save state wins for "earned on this device"; the queue only tracks
  what still needs to be sent/confirmed to Steam.

### 5.5 Startup backfill vs real-time unlock capture

- **Startup backfill:** run after the pre-launch Cloud pull
  (`android/android_jni.c:2425, 2431-2465`) so the newest local save is present, and
  before/alongside any network flush. Parse definitions + local save, enqueue
  stable names. If the pull or parse fails, skip backfill without blocking game
  launch.
- **Real-time capture:** during play, capture newly set local unlock bytes and
  enqueue them as `local`/`pending`. No verified 1.9.7.20 guest-memory offset
  for the in-memory achievement array exists at spike time; do not read an
  unverified offset (keep any such field gated at zero). Until a verified
  1.9.7.20 offset or hook is documented in `docs/touch-hud.md`/here, real-time
  capture falls back to detecting save-file changes on save/clean quit and
  restarting from validated file bytes. Never copy offsets from the 1.9.7.17
  reference build.
- **Flush:** after clean quit (`isaac_native_main` returns,
  `android/android_jni.c:2467-2489`) and optionally at next startup, flush
  pending entries over the CM session if the transport is verified and a token
  is present. `ISAAC_STEAM_SYNC=0` or missing token skips network flush and
  keeps entries pending.

### 5.6 Version-mismatch caveat

The verified Android target is **1.9.7.20.J514** (unpacked PE sha256
`b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`). An older
laptop PC build (for example the 1.9.7.17 reference build) or a phone build
whose payload is not fully updated can have different definitions or local
save state:

- Definition counts already differ by archive in the spike (`afterbirthp.a`
  641, `afterbirth.a` 276, `config.a` 179); a build may not contain the same
  entries or `steam_name` set.
- A save created by another build may contain local ids whose definitions are
  absent or remapped here. Only validated local bytes plus local definitions
  may produce a queue entry; an id absent from the local state means the
  achievement must be **re-earned**, not assumed from another machine's save or
  PC import log.
- A newer PC save or an old laptop save is not proof of a phone-side unlock.
  Backfill is scoped to the local `persistentgamedataN.dat` actually present on
  the device; if the player imports a save that does not include an entry, or
  the payload lacks the definition, skip it and let the player re-earn it.
- Steam-side state may contain unlocks not present locally; because the CM
  schema read is unverified, the spike makes no reconciliation promise. The
  conservative rule is: never fabricate, never remove a local unlock, and never
  claim a Steam unlock until transport confirmation exists.
- Document any payload-version change in this file when re-verifying.

---

## 6. Implementation record for Tasks 3.2–3.4

Status: the plan below is retained as design provenance; the shipped
implementation and its exact behavior are recorded in §6.4. `scripts/test_achievements.py`
is wired into `.github/workflows/ci.yml` (Python syntax check plus execution)
alongside `scripts/test_steam_cloud.py` and `node scripts/test_touch_state.mjs`.

### 6.1 Task 3.2 — native achievement core and definitions/save parsing

Files: new `android/android_achievements.c` and `android/android_achievements.h`,
plus minimal build registration in `android/build_android.py`.

- Define a bounded, allocation-safe API for:
  - parsing the local achievement definitions (zip/archive entry read using the
    same local payload path convention as `scripts/make_hud_assets.py:38-43`),
    extracting `steam_name`, `text`, `gfx`, `steam_description`, with archive
    precedence and duplicate/missing-name rejection;
  - parsing `persistentgamedataN.dat` (magic/header/count/payload/CRC),
    rejecting malformed input without partial unlocks;
  - mapping unlocked ids to `steam_name` and producing a deduplicated list.
- Define queue/state serialization with atomic app-private persistence and
  `pending`/`confirmed` states; no account identifier fields.
- Implement local-only mode: always usable with no token/network; log only
  counts/categories, never names of unverified/unknown entries or secrets.
- Add the JNI-facing entry points needed by Task 3.3 (state init, backfill,
  enqueue from save diff, flush request, status query); keep
  `NativeBridge.java` additions minimal and typed in Task 3.3 if Java access is
  needed.
- Register `AND / "android_achievements.c"` in the explicit Android source tuple
  at `android/build_android.py:185-187` (and any header include paths already
  covered by `INC` at `android/build_android.py:65-73`).
- Add deterministic fixture tests in Task 3.2/3.4 for parse/map/persistence
  only; no live Steam calls.

### 6.2 Task 3.3 — JNI hooks, real-time capture/queue and CM transport flush

Files: `android/android_jni.c` (hooks around `steam_sync_run`/game lifecycle),
`android/java/org/tboi/recomp/NativeBridge.java` (only if an achievement status
surface is needed), upstream CM op additions plus tracked upstream patch.

- Hook startup backfill after the Cloud pull and before/alongside game launch;
  hook clean-quit save capture/flush after `isaac_native_main` returns
  (`android/android_jni.c:2467-2489`), without ever blocking game start/exit on
  achievement failures.
- Real-time capture: implement validated save-diff detection on save/quit; any
  in-memory achievement read must wait for verified 1.9.7.20.J514 evidence and
  remain gated at zero until then (never use unverified 1.9.7.17 offsets).
- CM transport: extend the existing refresh-token session
  (`native_steamcm.c` / `native_steamcm.h`, TLS through `android_steam_jni.c` /
  `SteamTls.java`) with schema/read and unlock requests, using the verified
  connect/logon path. Keep the Web API unlock no-go. Add the operation framing
  and protobuf helpers to the upstream host tree and record them in a tracked
  patch (new patch file or extension of the tracked Android TLS patch; keep the
  `git apply` runbook in `README.md:247-255` accurate).
- Gate network achievement sends behind a default-off verified-transport flag
  until the live probe confirms `Player.*`/`ClientGetUserStats`/
  `ClientStoreUserStats2` framing, EMSG acceptance and error/ack semantics.
  When unverified/offline/no token/`ISAAC_STEAM_SYNC=0`, retain local queue only
  and never claim Steam confirmation.
- Privacy fixes in this task (implemented):
  - account-id logging removed; token-presence-only log at `:1478`
    (`android/android_jni.c:1446-1474` skip/error categories);
  - token resolved from the app-private internal game directory even when
    an external game root is selected (`android/android_jni.c:1439-1452,
    2322-2336, 2400-2405`); status/UI/log text contains stable achievement
    names and state only (no `steamid`, token, account identifiers or personal paths).
- Retry/backoff flush: pending entries retried on later launches; only an
  explicit transport acknowledgement marks `confirmed`.

### 6.3 Task 3.4 — deterministic tests and build/patch verification

Files: new `scripts/test_achievements.py`; build/source registration in
`android/build_android.py`; tracked upstream patch; documentation updates.

`scripts/test_achievements.py` must be deterministic and offline (no adb, no
network, no real token, no real saves or game definitions committed) and cover:

1. **Definition parsing:** synthetic definitions with valid/duplicate/empty
   `steam_name`, missing fields, archive precedence (`afterbirthp` over older
   archives), and local-payload-only behavior.
2. **Save parsing:** synthetic `persistentgamedataN.dat` with correct magic,
   section `id=1`/`count=642`, payload bytes, and CRC; rejection cases for bad
   magic, wrong id/count, truncated payload, bad CRC; no partial unlocks on
   failure.
3. **Stable mapping and spike cases:** local id `484` → `The Baleful`;
   Lamb ids `41`, `348`, `221`, `239` resolved via synthetic definitions;
   unknown/absent ids skipped, no hardcoded unlock list or fabricated unlocks.
4. **Queue semantics:** idempotent backfill, dedup by `steam_name`, persistence
   round-trip/atomic-rename/corrupt-state recovery, pending survives failures,
   only mock transport ack confirms, retry/backoff bounded.
5. **Fallback and privacy:** local-only mode without token/transport; no token
   value or `steamid` in logs/queue/status/UI; token-presence-only log line;
   no Web API unlock path; `ISAAC_STEAM_SYNC=0` disables network flush.
6. **Version-mismatch:** definitions/save with missing names or ids produce no
   claim; absent local state => re-earn, not synthesized.
7. **Build/registration sanity:** `android_achievements.c` is present in the
   Android source tuple (`android/build_android.py:185-187`); upstream patch
   applies cleanly to the pinned upstream tree (checked by the reviewer/build
   procedure, not by a network test).
8. **CI wiring:** `scripts/test_achievements.py` is included in the Python
   syntax check list and run as its own step in `.github/workflows/ci.yml`
   (mirroring `scripts/test_steam_cloud.py`'s unittest style), alongside
   `node scripts/test_touch_state.mjs`; CI stays free of secrets/game data.

---

### 6.4 Task 3.4 — implemented transport interface, flush behavior and tests

Implementation status: Tasks 3.2–3.4 are implemented in
`android/android_achievements.c/.h`, `android/android_jni.c` and
`scripts/test_achievements.py`. `android/java/org/tboi/recomp/SteamTls.java`
is unchanged: the existing CM/TLS session path is reused as-is and no
achievement operation is wired over it yet.

**Android JNI lifecycle wiring.** `android_jni.c` installs no transport
(`android_achievements_set_transport(NULL)` is called before state init),
initializes local state with network allowed = `ISAAC_STEAM_SYNC != 0` and
token presence only, runs startup backfill after the pre-launch Cloud pull,
requests the flush at startup and after the clean-quit save capture, installs
the `isaac_fs_set_persist_observer` hook only after state init succeeds, and
shuts achievement state down before the clean-quit Cloud push. All failures are
logged by category and never block game start or exit.

**Transport interface (`android_achievements.h`).**

- `android_achievement_transport` holds a short non-secret `id`, a `verified`
  flag, a `publish(user, steam_name, err, errcap)` callback and a `user`
  pointer. `publish` returns `AA_PUBLISH_OK`, `AA_PUBLISH_FAIL` or
  `AA_PUBLISH_UNVERIFIED`.
- `android_achievements_set_transport(const android_achievement_transport *)`
  installs a copy; passing `NULL` (or a transport with no `publish` callback)
  clears it. `android_achievements_shutdown()` also clears it.
- A transport is only usable when installed, `verified != 0` and `publish`
  is non-NULL. `android_achievement_status.transport_verified` reflects this
  flag.
- **Default-off verified gating (§2.3):** the Android JNI wiring calls
  `android_achievements_set_transport(NULL)` at startup. Because the CM
  achievement framing (`Player.*`, `ClientGetUserStats`,
  `ClientStoreUserStats2`) is unverified, no transport is installed by
  default and no network achievement call is made. Installing a verified
  transport remains an explicit host action after the live probe is recorded
  here.

**Queue flush behavior (`android_achievements_flush_request`).**

- Local-only path (`ISAAC_STEAM_SYNC=0`, network sync disabled, or no token
  file): logs `due`/`waiting` counts only, returns
  `AA_FLUSH_DEFERRED_UNVERIFIED`, leaves entries untouched.
- No usable transport (none installed or `verified == 0`): same deferred path
  with the `deferred/unverified` status; nothing is sent and nothing is
  confirmed.
- With a verified transport: only due pending entries
  (`state == pending && now_epoch >= next_retry_epoch`) are published, once
  per entry per flush, via `android_achievements_queue_due_names()`.
  - `AA_PUBLISH_OK` → `android_achievements_apply_ack(name)`: the entry
    becomes `confirmed` and is persisted. `apply_ack` remains the only
    confirmation path; flush never confirms on its own.
  - `AA_PUBLISH_FAIL` → `android_achievements_apply_failure(name,
    "publish_failed", now_epoch)`: entry stays `pending`, `attempts`
    increments, `next_retry_epoch` gets bounded exponential backoff
    (60s..3600s), and the loop continues with the next due entry.
  - `AA_PUBLISH_UNVERIFIED` → `android_achievements_apply_failure(name,
    "transport_unverified", now_epoch)` and the flush stops.
  - Return codes: `AA_FLUSH_OK` (all due published, status `published`),
    `AA_FLUSH_PARTIAL` (some confirmed, some failed; status `partial`),
    `AA_FLUSH_FAILED` (all due failed or state write failed; status
    `failed`), `AA_FLUSH_DEFERRED_UNVERIFIED` (deferred or transport turned
    out unverified), and `AA_FLUSH_OK` with status `nothing-due` when a
    verified transport is present but no pending entry is due.
- Logs contain counts, error categories and the sanitized transport id only.
  Achievement names are never logged, and publish `err` text is not logged or
  stored (fixed categories only), so a misbehaving transport cannot leak
  token/account material into logs or the state file.
- Confirmed entries are never due, are never re-sent, and are never demoted
  by later failures. Attempts/next_retry/state/last_error persist in the
  atomic queue file across restarts (`ISAACACHQ1` format in
  `isaac-achievements-queue-v1.txt`). If the atomic state save fails during
  `apply_ack` or `apply_failure`, the in-memory entry is rolled back, so an
  unpersisted confirmation never looks confirmed and retry fields do not drift
  (Task 5.15, `android/android_achievements.c`; test
  `test_transport_ack_rolls_back_when_state_persist_fails`).
- Backfill only consumes validated local save bytes: unlock byte semantics are
  `0` = locked, `1..0x7f` = unlocked (signed-positive), `0x80..0xff` = locked;
  absent, rejected, or all-zero local saves enqueue nothing and never fabricate
  unlocks (Task 5.15, `scripts/test_achievements.py`).

**Backfill payload.** The queue stores only the definitions' stable
`steam_name` keys (`The Baleful` for synthetic Tainted Lost id `484`,
synthetic Lamb names for ids `41`, `221`, `239`, `348`), plus
`state`/`attempts`/`next_retry_epoch`/`last_error` category. There is no
`steamid`, token, email, local numeric id or personal path field in the
queue, status or logs. Real-time capture and startup backfill share the same
`enqueue()` path and are idempotent.

**Mocked vs live.** `scripts/test_achievements.py` covers the transport
interface, queue drain on publish success, failure/retry/backoff, confirmed
entries not re-sent across flush/restart, unverified/missing transport doing
no send, the synthetic Tainted Lost / The Lamb backfill payload, no-secret
logs/queue/status, and static/JNI default-off wiring checks. All transport
behavior in tests is an in-process C mock in the host harness: no network, no
adb, no real token or save fixtures. Live CM exchange, protobuf acceptance
and EMSG acknowledgement are **not** tested and remain deferred to Task 4.2 /
issue #8 (`PLAN.md:180-183`, `README.md:198, 372`).

**Fallback when unverified.** With no verified transport (the default), the
app records unlocks/backfill candidates locally, persists the queue, logs
counts/categories only, and leaves every entry `pending`; it never claims a
Steam-side unlock. `ISAAC_STEAM_SYNC=0` or a missing token keeps the same
local-only behavior. When the transport is absent, unverified or failing, no
entry is dropped and nothing is confirmed.

---

## 7. Acceptance checklist for Phase 3 tasks

- [x] Protocol uses the existing CM refresh-token/TLS session; Web API unlock
      remains no-go; unverified service calls stay gated until a live probe.
- [x] Token/account privacy rules enforced in code, logs, queue, status and UI;
      account-id log removed; token-presence-only log at `android/android_jni.c:1478`;
      internal-only token path verified (`:1439-1452, 2400-2405`).
- [x] Local-only fallback/queue works without token or transport; no false
      Steam-unlock claims; absent local state is re-earned, never fabricated.
- [x] Stable `steam_name` keys from the game's own definitions; local save
      backfill validated; Tainted Lost (`The Baleful`, local id `484`) and Lamb
      achievements recorded only when local state says unlocked; PC-imported
      slot-1 provenance noted, not hardcoded.
- [x] Idempotent/dedup/retry/atomic queue; startup backfill vs real-time
      capture documented and implemented; no unverified 1.9.7.17 offsets.
- [x] Version-mismatch caveat reflected in behavior and tests.
- [x] `scripts/test_achievements.py`, `android/build_android.py` source tuple
      and tracked upstream patch included; evidence stays in repo-relative paths
      with no secrets/personal paths. Live CM probe/on-device validation remains
      deferred to Task 4.2 / issue #8.

---

## 8. Provenance and citations

All evidence below is repository-relative or a gitignored local artifact path;
no personal absolute path or account data is included.

- Existing Cloud transport and token path:
  - `android/android_jni.c:61-72, 95-175, 1439-1607, 2322-2336, 2361-2369, 2400-2405, 2425, 2467-2493`
  - `android/android_steam_jni.c:1-8, 99-140`
  - `android/android_steam_tls.h:1-5, 19-29`
  - `android/java/org/tboi/recomp/SteamTls.java:13-21, 34-56, 88-98`
  - `patches/0001-native-steamcm-android-tls.patch:1-3, 10, 19, 30-34, 51-79, 162-214`
  - `scripts/push-steam-token.sh:6-11, 24-27, 30-44`
  - `scripts/test_steam_cloud.py:1-6, 101-127, 208-270`
  - `README.md:105-169`; `PLAN.md:147-155`; `CHANGELOG.md:142-146`;
    `android/AndroidManifest.xml:9`
- Payload definitions/save format and PC-import provenance (Task 3.1 spike
  probe, 2026-12-22; upstream/local artifacts ignored by `.gitignore:2-12`):
  - `guest/resources/packed/afterbirthp.a` (`achievements.xml`, 641 entries,
    ids `1..641`; Tainted Lost local id `484` / `steam_name` `The Baleful`;
    Lamb local ids `41`, `348`, `221`, `239`), `afterbirth.a` (276),
    `config.a` (179)
  - `persistentgamedataN.dat` (`ISAACNGSAVE10R  ` magic, section `0x14`
    id=1/count=642, payload `0x20`, trailing CRC)
  - PC-imported staging under `logs/pc-sync/` (slot 1 `588/642`, slot 2
    locked; not phone state, not in repo): workflow in `scripts/sync-pc.sh:8-10,
    20, 33-41`; `.gitignore:4`
  - Local payload archive order and no-commit boundary:
    `docs/touch-hud.md:300-335`; `scripts/make_hud_assets.py:4-17, 38-43`
- Build/JNI surface:
  - `android/build_android.py:43-60, 65-80, 179-187`
  - `android/java/org/tboi/recomp/NativeBridge.java:1-300, 236-249, 299`
    (no achievement hooks)
  - `PLAN.md:136-144, 147-158, 180-183`; `README.md:236-244`;
    `NEXT-CHAT.md:77-80, 132-152`
- Open work: achievements issue #8 (`PLAN.md:180-183`,
  `README.md:198, 372`), Steam Cloud real-token verification issue #9/#10
  (`PLAN.md:153-155`, `README.md:368, 378`).
