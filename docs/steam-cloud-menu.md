# Steam Cloud control menu and Android settings survey

Status: **Task 3.5 survey/design record plus Phase 3 implementation status**.
This document records the Android Steam Cloud/settings control survey
(observation date **2026-12-22**), specifies the Steam Cloud control menu for
TBOI Recomp and its implementation contracts for Tasks 3.6 and 3.7. Tasks
3.6–3.7 are now implemented (see §7–§8 and the implementation status below);
the §2 baseline survey is retained as historical provenance with shipped
changes noted where behavior changed. On-device validation with a real token
has not been performed yet (deferred to Task 4.2).

Implementation status (2026-12-22): native Cloud runtime (settings/status
persistence, worker, conflict bridge, backups, token-presence logging) is in
`android/android_jni.c`; the Java `CLOUD` chip, `STEAM CLOUD` panel, conflict
prompt and long-press Select wiring are in `ControlsView.java`,
`NativeBridge.java` and `IsaacActivity.java`. Deterministic offline tests are
`scripts/test_steam_cloud.py` and `scripts/test_touch_state.mjs`, both wired
into `.github/workflows/ci.yml` (syntax check plus execution). Task 5.15 added
byte-for-byte backup verification and newest-5 retention for the timestamped
local backups; the offline parity audit (including the intentional token-store
and remote-backup differences) is in `docs/reference-parity.md`. The
[no-adb mobile runbook](#6-no-adb-mobile-only-runbook) and
[version-mismatch caveat](#63-version-mismatch-caveat-older-pc-builds-vs-verified-android-build)
below apply unchanged.

Privacy boundary: this document contains no token value, raw account
identifier, phone serial, or personal absolute path. It refers to the token
file by its app-private relative path only and describes token state as
**present** / **not installed** / **invalid** (presence-only wording).

---

## 1. Survey of Android ports/recomps (observed 2026-12-22)

These findings were gathered from the public project pages and source listings
below; they are used only as design references, not as claims about this
repository's implementation.

| Reference | Observed control / save-sync pattern | Takeaway for TBOI Recomp |
|---|---|---|
| [please-be-nice/Shipwright-android](https://github.com/please-be-nice/Shipwright-android) | Enhancements/settings opened by Back/Select/`-` controller button, touch controls, or controller navigation; touch overlay buttons appear as "Touch Overlay" in the controls editor; overlay D-pad and A/B navigate the settings menu; touch input is blocked while the overlay is visible. | Use one discoverable entry reachable by touch **and** physical controller; when the Cloud panel is open it must own input and block tap-through to the game menu. |
| [linkzenic/Shipwright-Ports](https://github.com/linkzenic/Shipwright-Ports) | Android back gesture / mapped controller menu button opens Settings; Settings has a Touch Controls section; layout editor controls are movable, resizable, hideable; touch options live in Settings; external settings/resource changes apply after restart; CloudKit save sync preserves conflicting saves for review (iOS/tvOS). | Put Cloud controls in a dedicated overlay/settings surface; conflict resolution must preserve both sides for review rather than overwriting. Persisted settings should be read only by the app and applied explicitly. |
| [bhuiyah/ff7-recomp-android README](https://github.com/bhuiyah/ff7-recomp-android) | "Sync my saves with Steam Cloud" appears under Achievements -> Steam Cloud saves and is **OFF until the user turns it on**; modes are "With the PC game too" (default) and "Android devices only"; changed on one side only -> goes to the other; changed on both -> newer kept; any save about to be replaced is copied to `Android/data/com.ff7recomp/files/steam/cloud-backup`; token kept in private storage; QR sign-in; achievements sent at once or next time online. | Default manual sync setting **OFF** until explicit opt-in; private token storage; keep a conflict/local copy before replacing a save; show last-result status. Do not copy a QR sign-in claim: this repo has no in-app QR sign-in yet (see §2). |
| [Hollow Knight Steam Cloud cross-platform announcement](https://store.steampowered.com/oldnews/367520) | When Steam prompts to keep/overwrite conflicting saves, the user is warned to choose carefully and back up first. | Never silently overwrite on conflict; default to Ask/Cancel and back up before applying an explicit choice. |
| [utkarshdalal/GameNative](https://github.com/utkarshdalal/GameNative) (DeepWiki / GitHub source) | `SaveLocation` policy enum: Local (force upload/overwrite remote), Remote (force download/overwrite local), None (halt sync and report `SyncResult.Conflict` with local and remote timestamps for user intervention); per-file hashing detects local vs remote change; change-number comparison; manual ZIP save import/export; PR #1044 fixes crash when choosing keep-local with a missing cache; PR #1169 fixes silent cloud overwrite when the sync cache is missing; PR #1228 skips a spurious conflict when the cache is wiped but local matches cloud. | Implement explicit stay-local / stay-remote / stop-and-ask policies, report local and remote timestamps, compare hashes/change numbers, and fail closed when cache/state is missing or corrupt. Never treat missing cache as permission to overwrite. |

Synthesis for TBOI Recomp:

1. **Opt-in, off by default:** a persisted sync-enabled setting gates automatic
   and manual network use, mirroring the FF7 port's default-off control.
2. **Touch + controller parity:** both paths open and operate the same panel;
   the panel captures input while visible.
3. **No silent overwrite:** conflicts stop and ask; Ask is the default policy;
   before every explicit Cloud-menu pull/push replace the native worker copies
   the six local phone-side slot files to an app-private conflict backup,
   verifies each copy byte-for-byte, and keeps the newest five timestamped
   backup directories (the remote copy is not pre-downloaded). Automatic
   startup pull backs up only each slot it replaces into
   `saves/save_backups/steam-<timestamp>/`, and automatic clean-quit push
   replaces no local saves and writes no local backup.
4. **Preserve and report:** persisted last-result status/counts/timestamps are
   counts-only; token state is presence-only.
5. **Fail closed:** missing/corrupt state, offline/timeout, missing token, and
   disabled/environment-off states never report success or mutate saves.

---

## 2. Existing TBOI Recomp behavior and constraints

### 2.1 Existing sync engine and token path (Task 3.5 baseline; shipped changes noted)

- `steam_sync_run(int push, const char *internal_game, const char *saves)` in
  `android/android_jni.c` is the automatic startup/clean-quit entry point
  (around line 1537). Manual pull/push goes through
  `steam_sync_run_options` on a dedicated native worker. Returns `0` on
  success/skip; partial and slot results are reflected in persisted status and
  logs rather than a partial return code.
- `ISAAC_STEAM_SYNC=0` is a hard disable (`steam_sync_disabled`). Since Task
  3.6 the automatic path additionally requires persisted `sync_enabled=1`
  (default **OFF**) and skips when another operation is active, shutdown is in
  progress, or an unresolved conflict blocks the automatic clean-quit push.
- `token_file_status` accepts only a regular file owned by the app effective
  UID with no group/other permission bits: `0` = missing, `1` = private regular
  file, `-1` = present but invalid or not private. The token path is resolved
  only from the **app-private internal game directory** (`<internal>/game`),
  never the external game root (`steam_sync_run_options` /
  `cloud_token_state_for_dir`).
- The token is read by `isaac_steamsync_read_token`; successful reads log only
  token presence, `[steam-sync] <pull|push>: token present`. Skip/error paths
  log fixed categories only (`token path unavailable`, `no token file`,
  `token file not private or invalid`, `token unreadable`) and never the token,
  raw `steamid`, account identifier, or raw error text. Do not add values or
  account identifiers to logs.
- Since Task 3.6 the upstream conflict-ask hook is wired:
  `isaac_steamsync_set_ask(steam_sync_ask, &ask_ctx)` plus
  `isaac_steamsync_set_cancel(...)`, with `cfg.prompt = 1` and the upstream
  signature extended by `patches/0003-steamsync-conflict-defer.patch`. Manual
  conflict prompts marshal to Java (`steamCloudOnConflict`, prompt id + local/
  remote mtimes) and wait bounded; automatic startup/quit installs the same
  hook in non-interactive defer mode (`cloud_auto_conflict_return`) and never
  waits on UI.
- Startup pull is `steam_sync_run(0, internal_game, saves)` before
  `isaac_native_main`; clean-quit push is `steam_sync_run(1, internal_game,
  saves)` after `isaac_native_main` returns and after the achievement
  capture/flush block. Both run on the `isaac-main` thread started by
  `IsaacActivity`.
- Settings are now persisted in app-private
  `<internal>/game/steam-cloud-settings.txt` (`files/game/steam-cloud-settings.txt`,
  mode `0600`, atomic temp + fsync + rename, schema 1) with `sync_enabled`
  default `0`, `conflict_policy` default `ask`, and counts/fixed-category last
  result fields; corrupt/insecure state fails closed to defaults. The only
  existing app SharedPreferences is the optional touch pad
  (`isaac_touch` / `pad_visible`); Cloud settings stay out of SharedPreferences.
- Token installation is `scripts/push-steam-token.sh`: it requires the source
  token file generated on a PC with the upstream login/token-file commands,
  streams it over `adb` stdin into the app-private `files/game/steam-token.txt`
  with `umask 077` / `chmod 600`, verifies mode `600` and exact size, and never
  echoes contents. The script is optional and PC/adb-based.
- Existing tests: `scripts/test_steam_cloud.py` runs against a fake `adb` with
  synthetic token fragments and a host C harness for the Cloud state/conflict
  logic (no device, network, or real token); `scripts/test_touch_state.mjs`
  covers the Java chip/panel/row/prompt model.
- Existing achievement local state lives in the same app-private game
  directory; its privacy rules and version-mismatch rule in
  `docs/steam-achievements.md` apply to this menu as well.

### 2.2 Existing touch/menu HUD constraints

- Touch geometry is authored in the game's 480x270 logical coordinates and
  mapped through the letterboxed 16:9 viewport computed in
  `ControlsView.java:312-331`; game coordinates are converted with
  `toGameX`/`toGameY`, and CSS-pixel scaling uses `stageScaleCss()`
  (`ControlsView.java:562-563, 567-571`). Do not use raw display pixels for hit boxes.
- The compact optional-pad toggle icon is checked before pad buttons, HUD
  hotspots, BACK, menu taps, and sticks (`ControlsView.java:673-680`) and is
  drawn from `TouchState.padToggleRect()` (`ControlsView.java:2007-2011` and
  `TouchState` at `:2909-2911`). The default touch-only HUD hides optional pad
  buttons; physical gamepad/keyboard routing remains independent
  (`docs/touch-hud.md:75-87`; `ControlsView.java:1315-1391, 1393-1460`).
- Existing menus use direct taps/swipes and native key events
  (`docs/touch-hud.md:47-58`); `menuTap` handles title/back/rows
  (`ControlsView.java:1234-1270`), and touch is routed by `TouchState.menuTap`
  (`:3254`). Any overlay entry/panel must intercept input before those paths
  and never leak keys to the game.
- The verified target payload/offset policy is 1.9.7.20.J514 only
  (`docs/touch-hud.md`; static guard in `scripts/test_touch_state.mjs`). The
  Cloud menu adds no guest-memory offsets; any future Cloud work must not use
  unverified 1.9.7.17 reference offsets.

---

## 3. Steam Cloud control menu design (TBOI Recomp)

### 3.1 Entry point and run gating

The menu entry is a compact **`CLOUD`** chip in the top strip of the overlay,
drawn/tappable only when `stInRun == 0` (title or menu screens; the menu screen
id comes from `NativeBridge.readGameState`, called by `ControlsView.pollState`,
schema index `ST_MENU_SCREEN`):

- Logical rectangle: `x=152..222`, `y=8..36` in 480x270 game coordinates
  (`70x28` game px), immediately right of the optional-pad toggle icon
  (`padToggleRect`, `116..146 x 8..36`), clear of the top-left active slot
  (`8..60 x 12..52`), pause `II` (`365..391 x 13..38`), and MAP
  (`394..480 x 12..68`). Hit rectangle adds 4 game-px padding, matching the
  existing touch HUD hit-rectangle convention (`docs/touch-hud.md:273-298`).
- Touch: tap the chip to open the panel. The chip hit-test runs after the
  optional-pad toggle and before pad buttons, bar/HUD hotspots, BACK, menu taps
  and sticks, using the same no-tap-through precedence as the pad toggle.
- Physical controller: in a non-run screen, **long-press Select**
  (`KeyEvent.KEYCODE_BUTTON_SELECT`, hold `>= 600 ms`, repeated `ACTION_DOWN`
  ignored) opens the panel. While the tap-vs-hold decision is pending, the
  initial `ACTION_DOWN` is withheld from the game: a short Select tap is
  replayed as a SELECT press/release pulse (~45 ms) and a long hold opens the
  panel without ever forwarding the initial `ACTION_DOWN`. `Start+Select` is
  reserved for clean quit and is never repurposed. The shortcut works whether
  or not the optional on-screen pad is visible.
- In a run (`stInRun != 0`): the chip is hidden/disabled, long-press Select is
  ignored, and an already-open panel closes immediately. The native API also
  rejects manual pull/push with an in-run/deferred status.
- Discovery text: the chip is labeled `CLOUD`; the panel header reads
  `STEAM CLOUD`. No token/account value is ever drawn.

### 3.2 Panel layout and controls

Panel in 480x270 logical coordinates: `x=90..390`, `y=42..228` (`300x186`),
centered within the 480x270 picture, with an opaque/dimmed backdrop and a
1 game-px border. Inside it, rows occupy `x=98..382` (width 284, 8 game-px side
inset) and `y=46..228`: 7 rows of 26 game px each, row `i` at
`y = 46 + 26*i` (row 0 Sync `46..72`, 1 Pull now `72..98`, 2 Push now
`98..124`, 3 On conflict `124..150`, 4 Token `150..176`, 5 Last result
`176..202`, 6 Close `202..228` ending at the panel bottom). Row hit boxes add
4 game px **horizontally only** (`x=94..386`) and keep the same 26 px vertical
band, so adjacent hit boxes never overlap; `cloudRowAt` first requires the
point inside the panel rectangle. The `42..46` top strip holds the header
(`STEAM CLOUD`) above row 0; `Close` is row 6 at the bottom, not a separate
footer. Content:

| Control | Display | Behavior |
|---|---|---|
| Sync | `Sync: OFF` / `Sync: ON` | Toggles persisted `sync_enabled`. Default is **OFF** on first install/corrupt state. Turned ON by explicit user action only. |
| Pull now | button | Requests a pull from Steam. Enabled only when sync is ON, not in a run, no operation running, token is present/private, and `ISAAC_STEAM_SYNC` is not `0`. Otherwise shows the reason category and does nothing. |
| Push now | button | Symmetric push request under the same gates. |
| On conflict | `Ask` / `Keep phone` / `Keep Steam` | Cycles conflict policy. Default `Ask`. Policy is applied only to conflicts detected on both sides; `Ask` opens a prompt. Before every explicit Cloud-menu pull/push replace (all policies), the native worker copies the six local phone-side slot files to `files/game/steam-cloud-backup/<UTC-timestamp>/`; the Steam copy is not pre-downloaded, so `Keep phone` leaves only the local-side backup. |
| Token | `Token: present` / `not installed` / `invalid` | Presence-only state from the existing private-file check; never value, size (except internal validation), account identifier, or path in user text. |
| Last result | status/category + timestamp + counts, e.g. `Last: synced, 2026-12-22 14:03, pulled 2, pushed 1, backups 0` | Reads persisted last finished result; runtime-only `running`/`conflict` may show temporarily. Fixed categories only, never raw exception/TLS text. |
| Close | button / Back / B / Esc | Closes panel and consumes input; no save mutation. Settings apply synchronously to the atomic settings file when changed. |

Buttons are independently focusable for controller navigation and directly
tappable for touch. While the panel is open, all touch/key events are consumed
by the panel (except the existing clean-quit combo via `checkQuit`).

### 3.3 Persistence location and keys

Persistence is in the **app-private internal game directory**, alongside the
token, not SharedPreferences and not external storage:

- File: `<internal>/game/steam-cloud-settings.txt` (app-relative
  `files/game/steam-cloud-settings.txt`).
- Owner/mode: app UID, mode `0600`; reject symlink/non-regular file.
- Atomic write: write `<file>.tmp` in the same directory, `fsync`/close, then
  `rename` over the target. Reject partial/truncated results.
- Corrupt/unknown schema or unknown policy: fail closed to defaults
  (`sync_enabled=0`, `conflict_policy=ask`), log only the category, and keep
  the corrupt file for diagnosis (or rename aside) rather than trusting it.
- No token, account identifier, email, raw error string, or personal path is
  stored. Explicit Cloud-menu conflict backups live separately under
  `<internal>/game/steam-cloud-backup/<UTC-timestamp>/` (app-private), with
  copies of all six local phone-side slot files and a small manifest containing
  only side, slot, and timestamp metadata. Each copy is read back and compared
  byte-for-byte with the source before it counts; after a new backup is written,
  our own older manifest-bearing timestamped backup directories beyond the
  newest five are pruned (stray/unknown directories are left untouched). The
  Steam side is still not pre-downloaded.

Persisted keys (UTF-8 `key=value`, one per line, `schema=1`):

| Key | Values | Default | Notes |
|---|---|---|---|
| `schema` | `1` | `1` | Unknown version rejects/falls back safely. |
| `sync_enabled` | `0` / `1` | `0` | Opt-in gate for automatic startup/quit and manual pull/push. |
| `conflict_policy` | `ask` / `keep_local` / `keep_remote` | `ask` | Unknown value maps to `ask`, never overwrite. |
| `last_result_status` | `never` / `synced` / `partial` / `conflict` / `deferred` / `disabled` / `failed` | `never` | Last finished result only; runtime `running` is not persisted. |
| `last_result_error` | `none` / `offline` / `timeout` / `no_token` / `token_invalid` / `sync_disabled` / `env_disabled` / `in_run` / `conflict` / `partial_failure` / `state_corrupt` / `save_invalid` / `version_mismatch` | `none` | Fixed category only; no raw exception text. |
| `last_result_epoch` | integer epoch seconds (`0` = never) | `0` | Updated after a finished attempt. |
| `last_success_epoch` | integer epoch seconds (`0` = never) | `0` | Updated only after a fully confirmed successful pull/push. |
| `last_pulled` | integer count | `0` | Counts only (no names/ids/token). |
| `last_pushed` | integer count | `0` | Counts only. |
| `last_conflicts` | integer count | `0` | Conflicts detected by last run. |
| `last_backups` | integer count | `0` | Conflict copies written by last run. |

The existing `isaac_touch` / `pad_visible` preference remains unchanged; do
not move it into this file.

### 3.4 Safety semantics

#### Run gating and serialization

- Manual pull/push is allowed only when a run is **not** active
  (`stInRun == 0`), as observed from `NativeBridge.readGameState` /
  `ST_IN_RUN`; requests in a run return a deferred/in-run status and do not
  start network work. The native `steamCloudPullNow`/`steamCloudPushNow` gate
  (see §7.2) checks: not in run, not busy (no active operation, pending prompt
  or shutdown), sync enabled, `ISAAC_STEAM_SYNC != 0`, and token
  present/private. There is **no foreground-panel gate**: the native API
  accepts a valid manual request even if the Java panel is not currently open;
  the `CLOUD` chip and panel are simply the normal UI entry that calls it.
- Only one sync operation (manual or automatic) runs at a time; use a native
  mutex/queue. If an automatic startup pull or clean-quit push is in progress,
  manual buttons show busy and do nothing. If a manual operation is running
  when quit starts, signal cancellation and let the clean-quit push skip or
  defer rather than blocking exit.
- Manual pull/push runs on a dedicated native worker thread, never on the
  Android UI thread and never inside the game frame loop. The UI polls a
  status snapshot (e.g., from `ControlsView`'s existing 120 ms `statePoll`
  handler) and updates the panel; it never opens save files or the network.

#### Conflict prompt and thread marshalling

- The native sync engine's ask hook is wired:
  `isaac_steamsync_set_ask(steam_sync_ask, &ask_ctx)` plus
  `isaac_steamsync_set_cancel(...)` (upstream signature from
  `patches/0003-steamsync-conflict-defer.patch`). The hook runs on the native
  sync worker and never touches Java UI widgets, files, or saves directly.
- The worker posts a prompt request to the Java UI thread through
  `NativeBridge.steamCloudOnConflict`, which posts via
  `Handler(Looper.getMainLooper())` to the installed conflict listener (no UI
  work runs on the worker). The UI prompt shows local vs remote timestamps and
  offers **Keep phone**, **Keep Steam**, or **Cancel sync**. Answering calls
  `NativeBridge.steamCloudResolveConflict(promptId, choice)`; only the native
  worker performs backup/copy/commit. The UI thread never writes saves.
- If the prompt cannot be shown or answered (panel closed, app backgrounded,
  run started, exit in progress, timeout, or policy is not `Ask`), the worker
  cancels/defers the conflict and makes **no save mutation**. Manual prompts
  use a bounded wait (`CLOUD_PROMPT_TIMEOUT_MS` = 30 s); automatic
  startup/clean-quit sync installs the same hook in non-interactive defer mode
  (`cloud_auto_conflict_return`) and never waits for UI input. This keeps game
  start/exit unblocked even if the UI thread is busy.
- Prompt state carries a monotonically increasing prompt id; stale or unknown
  answers are rejected (`CLOUD_ERR_STALE_PROMPT`) and can never resolve a newer
  conflict or mutate saves.

#### Conflict policy, backup, and no false success

- `ask` is the default. `keep_local` and `keep_remote` are explicit user
  policies. Before every explicit pull/push replace from the Cloud menu,
  regardless of policy, the native worker copies the six local phone-side slot
  files into `steam-cloud-backup`, verifies each copy byte-for-byte, and keeps
  the newest five timestamped backup directories. If the backup cannot be
  written or verified, the run is skipped with `save_invalid`. Automatic
  startup pull and clean-quit push
  bypass that worker: the startup pull backs up only each replaced slot under
  `saves/save_backups/steam-<timestamp>/` via the upstream engine, and the
  clean-quit push replaces no local saves and writes no local backup. The remote
  Steam copy is never pre-downloaded before a replace; for `keep_local` only the
  local-side backup exists, so a policy is explicit rather than silent but is
  not a full two-sided backup.
- Missing sync cache/hash state is never treated as "safe to overwrite":
  compare per-file hashes/change numbers when available; if the actual
  upstream baseline file (`saves/steam-sync-state.txt`) is missing, empty,
  unreadable, or non-regular, explicit `keep_local`/`keep_remote` policies
  defer rather than overwrite (the GameNative PR #1169/#1228 failure class).
- Update `last_result_status=synced` only after the transport call returns a
  verified success for every expected slot. If any slot fails or the transport
  is unverified, report `partial` or `failed` with a fixed error category and
  leave `last_success_epoch` unchanged. Never infer success from local
  optimism or from the mere presence of a token.
- Timeout/offline/transport errors leave saves unchanged, set
  `failed` (with `timeout`/`offline`), log only category/redacted counts, and
  allow later retry. `ISAAC_STEAM_SYNC=0` and sync OFF force `disabled` with
  `env_disabled`/`sync_disabled` and perform no network I/O. Missing token
  reports `disabled`/`no_token`; invalid private-file check reports
  `disabled`/`token_invalid`.
- Last status/log messages may include counts, categories, timestamps, and
  token presence only. Never log or render token contents, the raw account
  identifier, personal paths, or full exception strings.

---

## 4. Failure behavior table

| Condition | UI/status result | Network | Save mutation | User action / notes |
|---|---|---|---|---|
| Offline / transport unreachable | `failed` / `offline` | attempted, failed | none; prior backups untouched | Retry later; status timestamp recorded; no success claim. |
| Timeout (`cfg.timeout_ms=20000` existing) | `failed` / `timeout` | timed out | none | Retry; do not mark success or overwrite. |
| Token file missing | `disabled` / `no_token` | none | none | Install token via PC/adb workflow; local play/achievements continue. |
| Token file not private/regular/wrong owner | `disabled` / `token_invalid` | none | none | Fix mode `600`/ownership via the script; never print file content. |
| Sync setting OFF | `disabled` / `sync_disabled` | none | none | User turns Sync ON in panel. |
| `ISAAC_STEAM_SYNC=0` env override | `disabled` / `env_disabled` | none | none | Hard kill overrides panel setting; remove env only by explicit host action. |
| In run (`stInRun != 0`) | chip hidden; manual API `deferred` / `in_run` | none from menu | none | Return to title/menu; automatic startup/quit sync is separate. |
| Conflict with `ask` | `conflict`; prompt with timestamps | awaits answer | none until answer; on an explicit Cloud-menu apply the manual worker backs up the six local phone-side slot files first (remote copy not pre-downloaded) | Choose Keep phone / Keep Steam / Cancel. Unanswered/closed/timeout => cancel, no overwrite. |
| Conflict with `keep_local`/`keep_remote` | `conflict` while unresolved; `synced` only after a later confirmed apply, else `partial`/`failed` | yes | on an explicit Cloud-menu apply the manual worker copies the six local phone-side slot files to `steam-cloud-backup` first (remote copy not pre-downloaded) | Explicit policy; status shows backup count; never silent. |
| Conflict at automatic startup/quit | `conflict` / `deferred` | attempted | none; any existing pull marker invalidated, later automatic push skipped | Automatic path never waits on UI; resolve manually from menu later. |
| Partial failure (some slots fail) | `partial` / `partial_failure` | partial | failed slots untouched; successful slots only if verified | Do not claim full sync; retry failed slots. |
| Corrupt settings state | `failed` / `state_corrupt`; defaults restored (`sync_enabled=0`, `ask`) | none until user re-enables | none | Corrupt file kept/aside for diagnosis; re-enter settings explicitly. |
| Corrupt/malformed save or CRC failure | `failed` / `save_invalid` | sync rejected | none; backup if one exists | Restore from backup/manual copy; do not overwrite with malformed data. |
| Version mismatch (older PC build or non-1.9.7.20.J514 save) | `failed` / `version_mismatch` or `conflict` | pull/push rejected or stopped | none until an explicit Cloud-menu apply, whose manual worker backs up the six local phone-side slot files first (remote copy not pre-downloaded) | Back up first; never claim cross-version save safety. See §6.3. |
| Busy (another operation active) | control disabled / busy | none new | none | Wait for current operation; serialized worker. |

---

## 5. Touch and physical-controller operability

All geometry uses the same 480x270 logical coordinate system and
`ControlsView` viewport mapping as `docs/touch-hud.md:273-298`; physical
controller handling uses the existing `handleKey`/`handleMotion` paths
(`ControlsView.java:1315-1391, 1393-1460`) and does not depend on the optional pad being
visible.

| Element | Logical geometry | Touch | Controller |
|---|---|---|---|
| `CLOUD` entry chip | `152..222 x 8..36`; hit with 4 px pad | Tap opens panel (non-run only); checked after pad toggle, before pad buttons/bar/HUD/BACK/menu tap/sticks. | Long-press Select `>= 600 ms` (non-run only); while timing, initial `ACTION_DOWN` withheld and short tap replayed (~45 ms). |
| Panel backdrop | `0..480 x 0..270` | Consumes all touches while open; no click-through. | N/A |
| Panel frame | `90..390 x 42..228` | Rows/buttons tappable. | D-pad/left stick moves focus; A/Enter/Space activates; Left/Right changes toggle/policy; B/Esc closes; focus wraps. |
| Sync row | row 0 inside frame | Tap toggles ON/OFF and persists atomically. | Focus + A toggles; Left/Right also toggles. |
| Pull/Push buttons | rows 1-2 | Tap when enabled; disabled state visibly dimmed and inert. | Focus + A when enabled; busy/disabled states inert. |
| Conflict policy | row 3 | Tap cycles Ask -> Keep phone -> Keep Steam -> Ask. | Left/Right cycles; A cycles too. |
| Token/status rows | rows 4-5 (read-only display) | Read-only display; no action. | Focus skips these rows. |
| Close | row 6 (`202..228`) | Tap closes and clears panel input state. | Focus + A, or B/Esc, closes. |
| Conflict prompt | centered sub-panel inside panel | Tap Keep phone / Keep Steam / Cancel. | Left/Right selects choice; A confirms; B/Cancel cancels without mutation. |

Input rules:

- On open, focus starts on the Sync row; no game key is emitted by chip
  activation or panel navigation.
- On close/pause/run transition, call `cancel` release for any panel-held keys
  and reset focus; `ControlsView.releaseAll()` must also close the panel and
  clear pending status/prompt UI (`ControlsView.java:1479-1498`).
- A conflict prompt is modal within the panel; touch/keyboard cannot activate
  underlying rows or game input until answered/cancelled.
- Panel state is transient; only persisted settings/last-result values
  survive restart.
- The clean-quit combo (`Start+Select`, `ControlsView.java:1033-1042`) still
  quits cleanly even while the panel is open and is not the Cloud shortcut.
- During a run the entry is hidden and the panel cannot open; touch inputs go
  only through the existing HUD/menu paths (`docs/touch-hud.md:21-89`).

---

## 6. No-adb mobile-only runbook

### 6.1 Prerequisites and token reality

- Android build: phone build matching the verified payload
  **1.9.7.20.J514** (`docs/touch-hud.md:91-121`). Do not use an older or
  mismatched build with this save-sync menu.
- App installed: package `org.tboi.recomp`. `INTERNET` permission is already
  declared (`android/AndroidManifest.xml:9`).
- Token state: the existing token provisioning workflow is
  `scripts/push-steam-token.sh` (PC/adb-based, optional). It expects a token
  file generated on a PC with the upstream `steam_cloud_cm.py login` /
  `token-file` commands (`scripts/push-steam-token.sh:6-11, 18-23`) and
  installs it into app-private `files/game/steam-token.txt` with mode `600`
  (`:30-44`). **No on-device QR/sign-in or phone-only token-entry flow is
  implemented in this repository yet.** Therefore:
  - If the token is already installed (for example from a prior PC/adb
    provisioning step), the complete menu workflow below needs **no PC and no
    adb**.
  - If no token is installed and there is truly no PC/adb at all, first-time
    Steam sign-in/token installation cannot be completed with current repo
    features; the menu reports `Token: not installed` and sync stays disabled.
    A future in-app token flow would be required before this runbook covers
    first-time setup. Do not confuse `Achievements` local tracking with Cloud
    sync: local tracking continues offline.

### 6.2 Phone-only steps (token already installed)

1. Launch the game and stay on the title/main menu (do not enter a run). The
   Cloud chip is visible only outside a run.
2. Open the panel:
   - Touch: tap the `CLOUD` chip at the top of the picture, right of the
     optional pad toggle.
   - Physical controller: hold Select for about 0.6 s (short press remains
     Select).
3. Confirm the `Token:` row says `present`. If it says `not installed` or
   `invalid`, stop and follow §6.1 token installation; do not retry network
   actions.
4. Tap `Sync` to change it from `OFF` to `ON` (or focus it and press A). The
   setting is saved atomically immediately.
5. Leave `On conflict` at `Ask` for the safest behavior. If you choose
   `Keep phone` or `Keep Steam`, remember the native worker copies the six
   local phone-side slot files to the app-private conflict backup
   (`files/game/steam-cloud-backup/<UTC-timestamp>/`) before every explicit
   `Pull now` / `Push now`, but the Steam copy is not pre-downloaded: keep your
   own copy of the remote side before choosing `Keep phone`.
6. Tap `Pull now` to fetch Steam's saves. Wait for the Last result row to
   leave `running`; only a confirmed `synced` result means success. If the row
   says `conflict`, open the prompt and choose `Keep phone` or `Keep Steam` to
   apply one side, or `Cancel sync` to leave both sides untouched. If it says
   `failed`/`offline`/`timeout`, play locally and retry later.
7. Tap `Push now` to send phone saves to Steam. Confirm the Last result row
   shows `synced` (or investigate `partial`/`failed`; do not assume success).
8. Close the panel with Close, Back, Esc, or physical B. Enter a run or quit
   normally; clean quit remains `Start+Select` and may push automatically when
   Sync is ON. Automatic startup pull backs up only each slot it replaces into
   `saves/save_backups/steam-<timestamp>/`, and automatic clean-quit push
   replaces no local saves and writes no local backup.
9. If the panel cannot open, confirm you are not in a run, the chip is not
   covered by another overlay, and (for controller) hold Select long enough.
   If `Token:` is invalid, fix the private file; mode/size failures are
   reported without printing contents.

### 6.3 Version-mismatch caveat (older PC builds vs verified Android build)

- The Android build's verified target is the **1.9.7.20.J514** payload; the
  older 1.9.7.17 reference values are documentation-only and never used by
  Android code (`docs/touch-hud.md:91-121, 196-225`;
  `scripts/test_touch_state.mjs:4603-4635, 4968-4971`, the static
  no-reference-offset scan plus Java-source lacks check). Save-sync work must
  not copy unverified 1.9.7.17 offsets or claim cross-version save
  compatibility.
- An older PC build, or a save created by a different/newer PC version, may
  produce different `persistentgamedataN.dat` bytes, definition counts, or
  ids. Never claim that a pull/push between an older PC build and this
  Android 1.9.7.20.J514 build is safe.
- Before using Cloud sync when any version mismatch is possible: back up the
  save (both sides if possible), leave conflict policy on `Ask`, pull first,
  and inspect the Last result row. If the app reports `version_mismatch`,
  `save_invalid`, or `conflict`, do not choose an overwrite; keep/restore the
  backup and resolve manually. Achievement/backfill consequences follow
  `docs/steam-achievements.md:279-300` (absent local state is re-earned, never
  fabricated).
- Conflict backups are app-private under `files/game/steam-cloud-backup/`;
  there is no on-device backup restore UI yet, so preserve backups before
  making destructive choices and use PC/adb or file-management tooling only
  if explicitly available. Do not assume an automatic backup makes overwrite
  risk-free.

---

## 7. Task 3.6 implementation contract (native/JNI/tests)

Task 3.6 implements the native state machine and JNI entry points; Task 3.7
implements the Java panel against these contracts.

### 7.1 Native state and persistence

- Add a small native Cloud state module (e.g., in `android/android_jni.c` or
  a dedicated tracked `android_android_cloud_menu.c/.h` registered in
  `android/build_android.py`'s explicit source tuple; follow the
  `android_achievements.c` build-registration pattern). It owns the settings
  file listed in §3.3 and serializes all settings/status writes with a mutex.
- Resolve paths from the app-private `internal_game` directory passed by
  `NativeBridge.start` (`android/android_jni.c:2317-2325`), never from the
  external root. Use `token_file_status` (`:166-173`) for presence-only token
  state. Never log or return token contents or account identifiers.
- Extend `steam_sync_run`/its caller to consult persisted `sync_enabled` for
  automatic startup pull and clean-quit push, while keeping
  `ISAAC_STEAM_SYNC=0` as the hard override. Preserve existing timeout and
  no-token skip behavior (`:1452-1462, 1508`).
- Wire the conflict-ask hook (`isaac_steamsync_set_ask`) using the upstream
  signature extended by tracked patch
  `patches/0003-steamsync-conflict-defer.patch`. Patch 0003 gives the ask hook a
  third outcome: `2 = defer/skip this slot` (no download, no `state_write`
  entry, no `pending=1`, and any pre-existing pull marker is removed so a
  later push refuses; the pull returns `ISAAC_STEAMSYNC_DEFERRED (-3)`). Push
  emits per-slot `UPLOAD`/`FAILED` statuses so mixed pushes report `partial`
  with accurate `last_pushed` counts instead of falling through to
  failed/offline. The Android mapping is: Java
  `keep_remote -> 1` (cloud copy), `keep_local -> 0` (console copy),
  `cancel/timeout/missing-cache -> 2` (defer). It also adds an optional
  cancellation predicate checked before downloads/uploads and before writing a
  save. Manual `Ask` installs the Java-marshalled ask; automatic startup/quit
  installs the same hook in non-interactive defer mode (`prompt=1`, ask returns
  defer) and never waits for UI. Any conflict/defer leaves
  `last_result_status=conflict` (or `deferred` for a run/shutdown
  cancellation) and never advances `last_success_epoch`; the automatic
  clean-quit push is skipped while `last_result_status` is still `conflict`.
- Parse the engine's conflict descriptions (`describe_time`, local
  `"%Y-%m-%d %H:%M"`) into real epoch mtimes via `mktime` local round-trip; the
  status snapshot reports non-zero prompt timestamps (10-digit epoch
  descriptions remain accepted as a fallback).
- Back up all six synced slot files (`persistentgamedata1-3.dat` and
  `gamestate1-3.dat`) to `files/game/steam-cloud-backup/<stamp>/` before any
  explicit pull/push replace from the Cloud menu; the backup base directory
  rejects symlinks and the manifest holds only side/slot/operation/stamp
  metadata. Automatic startup pull and clean-quit push bypass the manual
  worker: the startup pull backs up only each slot it replaces under
  `saves/save_backups/steam-<timestamp>/` via the upstream engine, and the
  clean-quit push replaces no local saves and writes no local backup. For
  `keep_local` the cloud side is not separately downloadable before the later
  upload, so the phone side is copied in full and the local-side backup is the
  documented recovery copy; `keep_remote` copies the phone side before
  download.
- Re-check `android_in_run_now()` before applying any conflict choice or
  mutation, cancel pending prompts when a run starts, and defer with no save
  mutation if a run starts during prompt wait or network work. Shutdown cancels
  the operation and joins any in-flight manual worker before `Java_start`
  returns.
- Update persisted last result only after a finished attempt; `synced` and
  `last_success_epoch` require confirmed transport success for all expected
  slots with no conflict/defer. Counts/categories only.

### 7.2 JNI entry points (names are the Task 3.6 contract)

Add to `NativeBridge.java` and `android_jni.c`:

- `steamCloudStatus(int[] out)` — fixed 16-int snapshot (schema v1; returns 0
  on success, negative on bounds/short-array fail-closed). Suggested indices:
  `0=schema(1)`, `1=flags` (`bit0 sync_enabled`, `bit1 env_disabled`,
  `bit2 token_present`, `bit3 token_valid_private`, `bit4 in_run`,
  `bit5 operation_active`, `bit6 conflict_pending`, `bit7 settings_corrupt`),
  `2=conflict_policy` (`0=ask, 1=keep_local, 2=keep_remote`),
  `3=live_status` (`0=never, 1=idle, 2=running, 3=conflict`),
  `4=last_result_status`, `5=last_result_error`, `6=last_result_epoch`,
  `7=last_success_epoch`, `8=last_pulled`, `9=last_pushed`,
  `10=last_conflicts`, `11=last_backups`, `12=pending_prompt_id`,
  `13=prompt_local_mtime`, `14=prompt_remote_mtime`, `15=reserved(0)`.
  It never returns token/account data.
- `steamCloudSetEnabled(boolean enabled)` / `steamCloudSetPolicy(int policy)` —
  validate values (`policy` unknown -> ask), atomically persist, return 0 or a
  fixed error code; no network call.
- `steamCloudPullNow()` / `steamCloudPushNow()` — check not-in-run
  (`stInRun == 0`), not busy, sync enabled, env not `0`, token present/private,
  policy not currently prompting; return 0 when queued to the worker, or fixed
  negative/status codes for `in_run`/`busy`/`disabled`/`no_token`/
  `token_invalid`/`env_disabled`. Never start network on the UI thread.
- Conflict bridge: native worker invokes a Java notification that only posts
  to `Handler(Looper.getMainLooper())` and carries a prompt id + local/remote
  timestamps; Java answers with `steamCloudResolveConflict(int promptId, int
  choice)` (`0=cancel, 1=keep_local, 2=keep_remote`), which signals the worker.
  Native maps those choices to the patched upstream ask return
  (`keep_remote -> 1`, `keep_local -> 0`, `cancel -> 2` defer/no mutation) and
  rejects/cancels resolution with `-CLOUD_ERR_IN_RUN` if a run started.
  Stale/unknown prompt ids return an error and never mutate saves. Automatic
  auto-sync uses the non-interactive defer hook and never waits for UI.
- All calls must be safe when `NativeBridge.start` has not run, after exit, or
  with guest memory unavailable; return defaults (`sync_enabled=0`, safe
  categories) rather than throwing or blocking.

### 7.3 Task 3.6 tests (`scripts/test_steam_cloud.py`)

Extend the existing fake-adb/unittest harness deterministically (no real
device, network, token, or saves; follow the synthetic fixture style already
in `scripts/test_steam_cloud.py:101-127, 130-182` and the optional C-host-harness
pattern of `scripts/test_achievements.py:1-8, 22-29`):

1. Existing token-install tests keep passing (stdin only, mode 600, reject
   malformed, no secret in stdout/stderr/adb argv).
2. Settings parser/writer: defaults (`sync_enabled=0`, `policy=ask`), strict
   key whitelist, unknown/invalid values fail closed, corrupt/truncated file
   recovery, mode `0600`, atomic temp+rename behavior (simulated directory
   checks), settings file contains no token/account data.
3. Policy mapping: `ask`/`keep_local`/`keep_remote`, unknown -> `ask`; backup
   of the six local phone-side slot files required before every explicit
   Cloud-menu pull/push replace (remote copy not pre-downloaded).
4. Token status matrix: missing -> `no_token`; invalid mode/owner/non-regular
   -> `token_invalid`; valid private file -> `present`; no content logged.
5. Gates: `ISAAC_STEAM_SYNC=0`, sync OFF, in-run (`stInRun != 0`), busy, and
   missing token all reject/defer manual requests without network or save
   mutation; startup/quit respects persisted enable.
6. Conflict bridge simulation: prompt posted off-UI, resolve choices
   local/remote/cancel, stale prompt id, timeout/closed/panel-unavailable ->
   cancel/no mutation; automatic path never waits for UI.
7. Status/result semantics: partial failure does not advance
   `last_success_epoch`; only verified full success sets `synced`; counts and
   fixed categories only; no raw error/token/account strings.
8. Static checks: JNI names/registration present in `android_jni.c`/
   `NativeBridge.java`, `steam_sync_run` still uses internal token path,
   no `ISAAC_STEAM_SYNC` regression, no unverified 1.9.7.17 offsets.

Keep tests in `scripts/test_steam_cloud.py` (and register any new Python test
file in CI only if Task 3.6 splits it; do not create CI assumptions beyond the
existing check list).

---

## 8. Task 3.7 implementation contract (Java UI/tests)

### 8.1 Files and responsibilities

- **`ControlsView.java`**: add the Cloud chip, panel, focus/navigation and
  prompt rendering; hit-test/consume input before game menu paths; draw only
  using 480x270 logical coordinates through existing viewport helpers. Poll
  `NativeBridge.steamCloudStatus` via the existing main-looper `Handler`
  (the 120 ms `statePoll` pattern at `ControlsView.java:110-116, 348-383`)
  and update the panel only on the UI thread. On open/close, call
  `cancelMenuWalk`/key release patterns (`ControlsView.java:416-450,
  1117-1123, 1479-1498`). Never open files, call network, or wait on native
  worker from the UI thread.
- **`IsaacActivity.java`**: install/clear the Java conflict-notification
  target for the native bridge on create/pause; on `onPause` close the panel,
  release keys, and clear prompt UI (`IsaacActivity.java:49-54, 125-144`).
  Keep existing `isaac_touch` pad preference untouched. Do not duplicate
  settings persistence in SharedPreferences.
- **`NativeBridge.java`**: declare the Task 3.6 native methods/constants and
  a minimal static conflict-listener hook; no token/account fields, no
  file/network code. Keep `STATE_LEN = 142` schema untouched
  (`NativeBridge.java:51-151, 299`).
- **No changes to `SteamTls.java`** are required for this menu; reuse the
  existing session/TLS path and ask bridge through `android_jni.c` /
  `android_steam_jni.c` conventions (`SteamTls.java:13-21, 34-56`).

### 8.2 UI state machine requirements

- Entry visibility: `stInRun == 0` only; hide (not merely dim) and reject
  touch/Select-long in a run. A transition to run closes the panel.
- Open panel state: focus index, active prompt id/choice, status snapshot;
  disabled controls are visibly dimmed and ignore activation.
- Touch: chip hit precedence after pad toggle before menu tap; panel consumes
  all multi-touch while open; tap outside rows does nothing except Close or
  Back/Esc area if defined. Hit padding 4 logical px.
- Controller: D-pad/left-stick repeat moves focus over enabled rows; A/Enter/
  Space activates; Left/Right toggles/cycles; B/Esc/Back closes; Start+Select
  still triggers `checkQuit` cleanly; no held keys leak on close/pause/run.
- Conflict prompt: shows local/remote timestamps from status snapshot, offers
  Keep phone / Keep Steam / Cancel; answer calls
  `NativeBridge.steamCloudResolveConflict(promptId, choice)` and clears prompt
  UI; closing/back cancels; stale prompt ids are ignored safely.
- Last result rendering: fixed strings/categories, timestamp and counts only;
  token row presence-only (`present`/`not installed`/`invalid`); no raw token,
  account id, path, or exception text in any `TextView`/canvas/log.
- Accessibility of the panel is via the same touch/controller focus model; no
  new adb/PC dependency.

### 8.3 Task 3.7 tests (`scripts/test_touch_state.mjs`)

Extend the existing deterministic harness (compiles `ControlsView.java` with
generated driver and runs static Java checks; see
`scripts/test_touch_state.mjs:1-26`, JS mirror helpers `:59-63`, pad toggle
assertions `:3432-3503`, offset guard `:4603-4635`, Java-source lacks check
`:4968-4971`, Java source checks `:4654+`, static-cloud checks `:5356+`):

1. Geometry mirror tests: Cloud chip rect `152..222 x 8..36` (plus 4 px hit
   padding), panel rect/frame and row hit boxes; assert no overlap with pad
   toggle, active, pause, MAP, and BACK; hit precedence after pad toggle and
   before menu tap/hud/sticks.
2. Run gating: `stInRun != 0` hides entry, rejects touch and long-Select,
   closes an open panel, and leaves game input paths unchanged; transition
   back to menu restores entry.
3. Touch/controller navigation: tap opens/closes, row activation toggles
   sync/cycles policy, disabled Pull/Push inert, D-pad/stick focus traversal
   skips read-only rows, wrap behavior, A activates, B/Esc closes, clean-quit
   combo still works, no key leak on close/pause/releaseAll.
4. Prompt flow: prompt state appears only with pending prompt id, choices map
   to native resolve calls, cancel/back cancels, stale ids ignored, underlying
   rows/game input blocked while modal.
5. Static Java/source checks: `NativeBridge` Cloud methods/constants exist
   and remain free of token/account names; `ControlsView` contains no direct
   file/network I/O for Cloud menu; UI handler/main-looper posting is present;
   status text formatting uses fixed categories and presence-only token text;
   no `/home` paths or secrets; no unverified 1.9.7.17 offsets.
6. Existing harness assertions continue to pass (touch model, schema mirror,
   optional pad independence, HUD geometry, no HUD art/`adb` literals).

No device, network, token, or save fixture is used by these tests.

---

## 9. Acceptance checklist (Task 3.5 document)

- [x] Survey cites the reference Android ports/recomps and save-sync patterns
      with observation date 2026-12-22, without extra invented claims.
- [x] Existing TBOI Recomp sync/token/touch/menu behavior is cited from
      repository-relative files and line ranges.
- [x] Design specifies a discoverable touch + physical-controller menu entry,
      full control set (sync toggle, pull now, push now, conflict policy,
      last result/status, token-presence display), and run gating.
- [x] Persisted settings/status location is app-private internal
      `files/game/steam-cloud-settings.txt` with atomic write and named keys.
- [x] Safety semantics cover not-in-run pull/push, conflict ask marshalled from
      the native worker to the Java UI thread, backup/no-silent-overwrite,
      timeout/offline/env-disabled/missing-token behavior, and no false success.
- [x] Touch/controller operability and geometry are consistent with
      `docs/touch-hud.md` and existing `ControlsView` patterns.
- [x] Failure behavior table covers offline, no token, sync disabled, conflict,
      partial failure, corrupt state, and version mismatch.
- [x] No-adb mobile-only runbook covers menu navigation, pull/push, conflict
      resolution, token-install limitations per `scripts/push-steam-token.sh`,
      and the older-PC vs 1.9.7.20.J514 version-mismatch caveat.
- [x] Implementation contracts for Tasks 3.6 and 3.7 list native JNI entry
      points, run gating, conflict bridge, Java UI responsibilities, and test
      files (`scripts/test_steam_cloud.py`, `scripts/test_touch_state.mjs`).
- [x] No token value, account identifier, personal absolute path, or secret
      appears in this file; verification uses only existing repo checks
      (`grep` for personal-path/token/account patterns and `git diff --check`).

---

## 10. Provenance and citations

Repository-relative citations used in this document:

- Existing Cloud sync/token/session:
  - `android/android_jni.c:61-72, 95-175, 1439-1607, 2317-2493`
  - `android/android_steam_jni.c:1-8, 99-140`
  - `android/java/org/tboi/recomp/SteamTls.java:13-21, 34-56, 88-98`
  - `android/java/org/tboi/recomp/NativeBridge.java:15-49, 51-151, 153-276, 299`
  - `scripts/push-steam-token.sh:1-44`
  - `scripts/test_steam_cloud.py:22-34, 37-58, 60-100, 101-127, 130-182, 185-380`
  - `docs/steam-achievements.md:19-38, 104-160, 279-300, 405-491, 517-553`
  - `docs/touch-hud.md:21-121, 123-251, 273-298`
- Existing Android UI/input:
  - `android/java/org/tboi/recomp/ControlsView.java:110-116, 312-331, 348-383,
    416-450, 452-460, 567-571, 673-680, 1033-1042, 1117-1123, 1234-1270,
    1315-1391, 1393-1460, 1479-1498, 1518, 2007-2011, 2909-2911, 3254`
  - `android/java/org/tboi/recomp/IsaacActivity.java:29-30, 46-54, 55-80,
    125-144`
  - `scripts/test_touch_state.mjs:1-26, 59-63, 3432-3503, 4654+, 5356+, 4603-4635, 4968-4971`
  - `scripts/test_achievements.py:1-8, 22-29`
- Build/manifest and current open-work references:
  - `android/AndroidManifest.xml:9`
  - `android/build_android.py:43-60, 65-80, 179-187`
  - `README.md:105-169, 236-244, 247-255`; `PLAN.md:147-155, 180-183`
- Public survey references (observed 2026-12-22; not copied claims):
  - [please-be-nice/Shipwright-android](https://github.com/please-be-nice/Shipwright-android)
  - [linkzenic/Shipwright-Ports](https://github.com/linkzenic/Shipwright-Ports)
  - [bhuiyah/ff7-recomp-android](https://github.com/bhuiyah/ff7-recomp-android)
  - [Hollow Knight Steam Cloud announcement](https://store.steampowered.com/oldnews/367520)
  - [utkarshdalal/GameNative](https://github.com/utkarshdalal/GameNative)

Verification for this documentation-only task (existing repository checks
only; no nonexistent docs linter):

```sh
grep -nE "([/]home/|[s]teamid|[t]oken=)" docs/steam-cloud-menu.md
git diff --check
```

The first command must report no matches (no personal path, raw account
identifier key, or token assignment); `git diff --check` must report no
whitespace errors. The bracketed characters above keep the literal patterns
out of this document while still matching real leaks when run.
