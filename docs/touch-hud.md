# Touch HUD: browsing-of-isaac model on Android

The Android overlay (`android/java/org/tboi/recomp/ControlsView.java`) follows
the touch model of
[`chiikabu/the-browsing-of-isaac`](https://github.com/chiikabu/the-browsing-of-isaac)
with a touch-only HUD by default; R/CTL/STR/SEL are optional-pad controls.
The Phase 2 implementation (floating sticks, item bar, local icon pack, direct
menus, optional pad toggle) and the Phase 3 Cloud menu entry are shipped in
code; on-device validation is still deferred to Task 4.2.

Related docs:

- [docs/touch-hud-spec.md](touch-hud-spec.md) — reference parity spec,
  verified-offset policy and implementation mapping.
- [docs/steam-cloud-menu.md](steam-cloud-menu.md) — Steam Cloud panel, failure
  table, [no-adb mobile runbook](steam-cloud-menu.md#6-no-adb-mobile-only-runbook)
  (§6) and version-mismatch caveat (§6.3).
- [docs/steam-achievements.md](steam-achievements.md) — achievement local
  tracking/backfill and verified-gated transport policy.

## Controls

- **Floating sticks:** touch the lower-left area to move (8 ways) or the
  lower-right area to aim/fire. A stick appears under your thumb and vanishes
  when you lift; there are no permanent stick circles.
- **Item bar:** bottom-centre slots show active item + charge, pocket
  card/pill/active item, and bombs in reference order; twins share one bomb
  slot between Jacob and Esau, and second active/pocket items appear as corner
  swap badges (Tainted swaps). Tap active/pocket/bomb slots to use them. Hold
  pocket or trinket to send/hold `Ctrl` (drop/swap) and release on lift; tap
  swap-active or swap-pocket badges to send `Ctrl`. Twin actors use
  `twinAction`; bombs pulse `E` on press and active items hold their key on
  press until lift.
- **HUD hotspots:** top-right MAP holds `Tab` while pressed, taps latch `Tab`
  on/off, and a hold while latched clears the latch. Pause paper `II` beside it
  taps `Esc`. Top-left active item holds Space (or `twinAction` for twins);
  bottom-left trinket (either trinket slot) taps or holds Ctrl; bottom-right
  pocket item taps `Q` (or `twinAction` pocket for twins) and holds Ctrl.
  Active/pocket corner hotspots are disabled for twins, where the twin mark
  appears next to pause: The Forgotten/Soul uses role `switch` (tap sends
  Ctrl); Jacob/Esau uses role `freeze` (press-and-hold holds Ctrl until lift
  or cancel). The optional-pad **buttons** R, CTL, STR and SEL are absent from
  the default HUD, but `Ctrl` is still intentionally emitted by default-HUD
  trinket, swap and twin hotspots as described above. R exists only on the
  optional pad and only in a run; the CTL, STR and SEL buttons exist only in
  the optional pad.
- **Menus:** per-screen direct tapping (`TouchState.menuTap`): tap a row/button
  to select and tap again to confirm (one-tap confirm when row pitch is
  ≥ 40 CSS px, two-tap when closer); swipe steps the cursor once per 34 CSS px;
  the `< BACK` sticker (10 CSS-px hit padding) or its corner sends Esc on lift;
  two-finger tap also sends Esc. Pause paper and pause-options screens have
  their own tap zones and row walks with the 14-press limit, 10-frame retry,
  32-frame paper and 12-frame cursor settle guards; gated cursor fields fail
  closed to generic confirm. Screen ids 2 (saves), 3 (main), 5 (character),
  10 (options) and 16 (mods) have dedicated geometry; title confirms on any
  tap, and other screens fall back to confirm. `stCinematic` stays false: no
  verified 1.9.7.20 cinematic signal exists yet, so cutscene-to-Enter skipping
  and HUD suppression during cutscenes are not implemented.
- **Pad toggle icon:** a compact gamepad glyph is always visible (in menus and
  runs) to the right of the active corner/BACK sticker. Tapping it toggles the
  optional on-screen pad and it highlights while the pad is visible. The icon
  is checked before pad buttons, HUD hotspots, BACK, menu taps and sticks, so a
  tap on it never falls through to those controls.
- **Cloud menu entry:** a compact `CLOUD` chip (`152..222 x 8..36`, 4 game-px
  hit padding) is drawn/tappable only outside a run; it is checked after the
  pad toggle and before pad buttons, bar/HUD hotspots, BACK sticker, menu taps
  and sticks. Outside a run, holding physical Select for ≥ 600 ms opens the
  Steam Cloud panel without forwarding the initial `ACTION_DOWN` (repeated
  `ACTION_DOWN` ignored); a short Select tap is replayed as a 45 ms SELECT
  press/release. While open, the panel consumes all touch/pad input (the clean
  quit combo still works), a run transition closes it immediately, and the
  chip/long-press are disabled in a run. See
  [docs/steam-cloud-menu.md](steam-cloud-menu.md) and its
  [no-adb runbook](steam-cloud-menu.md#6-no-adb-mobile-only-runbook).
- **Optional on-screen pad (hidden by default):** `setPadVisible(boolean)` /
  `isPadVisible()` (default off) toggles a compact overlay exposing
  A/B/X/Y/L1/R1/STR/SEL/R/CTL with pressed feedback. Visibility persists in
  app-private SharedPreferences (`isaac_touch` / `pad_visible`, default
  `false`), restored by `IsaacActivity` on create and saved on pause. When
  hidden it draws no pad buttons and routes no pad touches, so the default
  touch-only HUD is unchanged. R is visible and fires only while the pad is
  visible **and** a run is active; the CTL, STR and SEL buttons exist only in
  this optional pad and never in the default HUD. Physical keyboards and
  gamepads still work unchanged while the touch pad is off: D-pad, sticks,
  triggers, face buttons, Start and Select work in menus and runs regardless of
  pad visibility, and touch (source 0) and physical pad (source 1) stay
  independent.
- **Clean quit:** STR+SEL (optional pad or physical pad) still quits cleanly
  once per combo until the combo releases, and pushes Steam Cloud saves.

## Verified memory offsets (1.9.7.20.J514)

The target payload is `inputs/isaac-ng.exe.unpacked.exe` (sha256
`b29ce1c1929fa263e492ed4131416f43253b71428693c59bb52926785fd79ace`), present
in the repository and verified with `objdump -d`. The table below records the
Task 1.2 disassembly evidence decoded from that PE; parity fields whose
semantics still lack evidence are **gated** (listed below) and never read from
guest memory. Enum values and screen ids that are not memory offsets remain
reference-derived and are marked as such. The 1.9.7.17 web-reference offsets
are a different build and are never used in Android code.

| Meaning | Address / offset | Evidence (1.9.7.20.J514 PE) |
|---|---|---|
| `Game*` global | `0x00c9a5f8` | `0x004304a8` loads Game before walking `+0x1baa8` |
| `Manager*` global | `0x00c9b194` | `0x006f1a70` loads Manager, forms `+0x2a6d4` ItemConfig |
| `MenuManager*` global | `0x00c9b9a4` | `0x008d3618` loads it into esi; `0x008d362a` reads `[esi+0x40]` (also the existing credit poll, verified on device) |
| Menu screen id | MenuManager `+0x40` (int32) | `0x008d362a` `mov eax,[esi+0x40]` with esi from `0x00c9b9a4`; numeric ids 1/2/3/5/7/9/10/16/19 are reference-derived, not PE-verified (see gated notes) |
| Player vector | Game `+0x1baa8` begin / `+0x1baaac` end | `0x004304b6` computes begin `+0x1baa8`; `0x004304b0` loads end `+0x1baaac`; `0x0041a28a` repeats the pattern; elements are 4-byte Player pointers |
| `ActiveItemDesc[4]` | Player `+0x1580`, stride `0x20` | `0x006f1a53`, `0x0050c47b` (slot `<< 5`); slots 0..3 at `+0x1580 + i*0x20` |
| active id / charge | desc `+0x00` (int32) / `+0x08` (int32) | `0x005c4759` / `0x0050c47e` |
| active max charge | desc `+0x1c` (16-bit word) | `0x005c5cee` copies ItemConfig item `+0x74` word there |
| `PocketItem[4]` | Player `+0x17a0`, stride `0x08` `{id, kind}` | `0x005bf3fd`..`0x005bf444` accesses the four 8-byte slots at `+0x17a0`..`+0x17bc` (highest `+0x17bc`); slots 0..3 at `+0x17a0 + i*0x08` |
| `Trinket[2]` | Player `+0x16c0`, stride `0x04` | `0x005c432a` `lea eax,[edi+0x16c0]`, count `2` (`0x005c4330` `mov ecx,2`), loop reads `(%eax)`; `0x005c4487` `add eax,0x4` stride |
| bombs / golden bomb | Player `+0x1364` (int32) / `+0x1361` (byte) | `0x00430c32` / `0x00430bd6` |
| `ItemConfig` | Manager `+0x2a6d4` | `0x006f1a70`, getter `0x00737810` (item MaxCharges field `+0x74`); verification only, HUD reads max from desc `+0x1c` |

The highest byte read by the state reader is `Player + 0x17a0 + 3*0x08 + 4`
(`pockets[3].kind`, int32 ends at `+0x17c0`), giving the `0x17c0` player span
used by the bounds checks. The players vector is capped at 4 entries (16
bytes) for the same reason. The active max-charge word is read as 16 bits per
the `0x005c5cee` word copy evidence.

## State schema (`NativeBridge.readGameState`, v1)

`readGameState(int[] out)` is a fixed-layout schema of **142 ints**
(`NativeBridge.STATE_LEN`) shared by `android/android_jni.c` and
`android/java/org/tboi/recomp/NativeBridge.java`. `ControlsView` allocates
`new int[NativeBridge.STATE_LEN]` and addresses every field through the
`NativeBridge` index constants/helpers, so no index can shift or overflow.
The return value is 1 only while a run is active, 0 otherwise.

`ControlsView.pollState` today consumes: the in-run flag (derived), the menu
screen id, player 0 active slots 0 and 1 (id, charge, max charge), player 0
pocket slots 0 and 1 (id, kind), trinket 0/1, bombs and the golden-bomb flag.
Every consumed field comes from the verified rows above; gated slots are not
consumed.

Header / global slots:

| Index | Field | Source |
|---|---|---|
| `0` | in-run flag (0/1, derived) | verified screen id + players vector, see bounds below |
| `1` | menu screen id (0 when unavailable) | MenuManager `+0x40` |
| `2` | player count (0..4) | players vector `(end-begin)/4` |
| `3..6` | player pointer 0..3 (0 if absent/invalid) | players vector elements, each guest-validated |
| `7` | capability mask (`CAP_*`) | verified groups only; gated bits never set |
| `8` | menu viewY (gated) | not read, always 0 |
| `9` | menu save cursor (gated) | not read, always 0 |
| `10` | menu game cursor (gated) | not read, always 0 |
| `11` | menu options cursor (gated) | not read, always 0 |
| `12` | character seed entry state (gated) | not read, always 0 |
| `13` | character difficulty (gated) | not read, always 0 |
| `14` | character cursor (gated) | not read, always 0 |
| `15` | pause state (gated) | not read, always 0 |
| `16` | pause cursor (gated) | not read, always 0 |
| `17` | pause options cursor (gated) | not read, always 0 |
| `18` | pause options scroll (gated) | not read, always 0 |
| `19` | Manager HUD offset float bits (gated) | not read, always 0 |
| `20` | Manager Rumble (gated) | not read, always 0 |
| `21` | Manager better-twins (gated) | not read, always 0 |

Per-player block for player `p` (0..3), base `22 + p*30`:

| Block offset | Field | Source |
|---|---|---|
| `+0` | player type (gated) | not read, always 0 |
| `+1` | dead flag (gated) | not read, always 0 |
| `+2 + slot*4` | active[4] slot stride 4 | slots 0..3 at Player `+0x1580 + slot*0x20` |
| `+2 + slot*4 + 0` | active id (int32) | desc `+0x00`; populated only when id > 0 |
| `+2 + slot*4 + 1` | active charge (int32) | desc `+0x08` |
| `+2 + slot*4 + 2` | active max charge (16-bit) | desc `+0x1c` |
| `+2 + slot*4 + 3` | active charge flags (gated) | not read, always 0 |
| `+18 + slot*2` | pocket[4] slot stride 2 | slots 0..3 at Player `+0x17a0 + slot*0x08` |
| `+18 + slot*2 + 0` | pocket id (int32) | PocketItem `+0x00`; populated when id > 0 or kind == 2 |
| `+18 + slot*2 + 1` | pocket kind (int32) | PocketItem `+0x04` |
| `+26` | trinket 0 id (int32) | Player `+0x16c0` |
| `+27` | trinket 1 id (int32) | Player `+0x16c4` |
| `+28` | bombs (int32) | Player `+0x1364` |
| `+29` | golden bomb flag (0/1) | Player `+0x1361` byte |

Concrete block bases: player 0 = 22, player 1 = 52, player 2 = 82,
player 3 = 112 (last index 141). Example: player 0 active slot 0 id is index
24, slot 1 max is index 30, pocket slot 1 kind is index 43, bombs is index 50.

Capability bits in index 7 (`NativeBridge.CAP_*`):

- `CAP_MENU_SCREEN` (`1<<0`): screen id was readable from MenuManager `+0x40`.
- `CAP_PLAYERS` (`1<<1`): the players vector was valid and the player list and
  per-player blocks were populated.
- `CAP_INVENTORY` (`1<<2`): a run is active and the inventory blocks were
  populated.
- `CAP_PAUSE` (`1<<3`), `CAP_MENU` (`1<<4`), `CAP_MGR_OPTIONS` (`1<<5`),
  `CAP_PLAYER_TYPE` (`1<<6`), `CAP_ACTIVE_FLAGS` (`1<<7`): **gated**, never
  set (`CAP_GATED_MASK`) until each offset has 1.9.7.20.J514 PE evidence here.

### Gated parity fields (not read until re-verified)

These are the parity gaps whose field semantics are not verified against the
1.9.7.20.J514 PE (`inputs/isaac-ng.exe.unpacked.exe` is present and matches
the sha256 above). Their schema slots exist at fixed indices so adding them
later cannot shift any other field, but native code never accesses guest
memory for them, writes 0, and leaves the matching capability bit clear. Any
future implementation must first add 1.9.7.20.J514 instruction-address
evidence to the table above:

- MenuManager: viewY, save cursor, game cursor, options cursor, character
  state (seed entry, difficulty, character wheel cursor).
- Game: pause state, pause cursor, pause options cursor, pause options scroll,
  and any reliable in-run flag (in-run remains inferred from screen id).
- Manager: HUD offset float, Rumble byte, better-twins option.
- Player: player type at `+0x13c0` and dead flag (also needed to confirm The
  Forgotten/Soul vs Jacob/Esau representation and the reference player-type
  enum values), active charge type / timed / special flags. `0x0043a333` and
  `0x005d9893` access `+0x13c0`, but those accesses do not prove player-type
  semantics, so the offset is gated.
- Reference enum values that are not PE offsets: pocket kinds 0/1/2, player
  type ids, and menu screen ids. The PE verifies the screen-id read at
  MenuManager `+0x40` (`0x008d362a`), not the numeric meanings of ids
  1/2/3/5/7/9/10/16/19: those are reference-derived and not PE-verified. They
  are consumed by `android_screen_is_menu` (in-run inference) and
  `ControlsView` (menu routing: 2/3/5/10 have dedicated tap zones, 1 and 3
  show the port credit, others fall back to tap-confirm).

Never copy the 1.9.7.17 reference addresses (`docs/touch-hud-spec.md` §7.2)
into Android code for any of these fields.

### Bounds checks and fail-closed behaviour

- Every guest read goes through `android_guest_ok(addr, len)`: `recomp_mem_base`
  must be non-null, `addr >= 0x10000`, and the 64-bit `addr + len` must be
  `<= 0x4c100000` (`ANDROID_GUEST_LIMIT`). Failed checks read as 0.
- The `Game*` pointer is validated for a `0x1bab0` span (through players vector
  end + 4) before reading the vector at `+0x1baa8`/`+0x1baaac`.
- The players vector requires `begin >= 0x10000`, `end > begin`, a byte length
  `<= 16` (4 players at 4 bytes) and a multiple of 4, with `[begin, end)` inside
  guest memory. Count is `(end - begin) / 4`.
- Each player pointer is validated for the full `0x17c0` player span; an
  invalid pointer leaves its pointer slot and inventory block 0.
- Active slots are populated only when the id is `> 0`; pocket slots only when
  `id > 0 || kind == 2`. All reads inside a validated block still pass the
  guest guard individually.
- The JNI function checks `GetArrayLength(out) >= 142`. A shorter array is
  zero-filled for its own length and returns 0; nothing is written past the
  caller's array (no `SetIntArrayRegion` overflow). A null/empty array returns 0.
- With guest memory absent (`recomp_mem_base == NULL`) or an unreadable
  MenuManager, every slot is 0 and the function returns 0. `readGameState`
  returns 1 only when the manager is readable, the players vector is valid,
  the count is non-zero, the first player pointer is in guest memory, and the
  screen id is not one of the top-level menu screens.
- `NativeBridge.menuScreen()` is unchanged: it returns the MenuManager screen
  id or -1 before the manager exists / when unavailable.

### Unverified WIP draft (`stash@{0} unverified-wip-touch-hud-before-1.0`)

The stash was inspected with `git stash show -p stash@{0}`. It adds
`ANDROID_P_TYPE 0x13c0`, reads `v[18] = android_rd32s(player + 0x13c0)`, and
labels player types 16/17/19/20 as the twin mark (`stateBuf[18]` twin UI).
The PE is present and matches the sha256 above: `0x0043a333` and `0x005d9893`
do access `+0x13c0` (both read and clamp/write that dword), but those accesses
do not prove player-type semantics. The offset was therefore
**removed/gated**: `ANDROID_P_TYPE` and the `+0x13c0` read are not retained,
`+0x13c0` is not read by Android code, and player type is the gated
per-player `+0` slot (always 0, `CAP_PLAYER_TYPE` clear).

The `stateBuf[18]` twin UI was **replaced** by the v1 schema: the stash's
20-int reader (and the older `[18]/[19]` pocket-active comment) is gone. The
v1 schema exposes the player list (count + up to 4 pointers) and per-player
inventory blocks so twin roles can be wired once the type offset and enum
values are verified.

Nothing from `stash@{0}` is retained as verified in the Android code.

## In-run diagnostics (`[touch-diag]`)

`android_in_run_now` and `NativeBridge.readGameState` emit one bounded,
read-only diagnostic line to stderr (which `JNI_OnLoad` pipes to logcat tag
`IsaacRecomp`). The line reports the values those functions already read
through the verified 1.9.7.20.J514 offsets above; diagnostics add no guest
reads, no offsets, and change neither the return values nor the 142-int state
schema:

```text
[touch-diag] #1 site=read_game_state mem=1 screen=5 screen_ok=1 game=0x00c9a5f8 game_ok=1 begin=0x... end=0x... bytes=16 bytes_ok=1 count=4 first=0x... first_ok=1 in_run=1
```

Fields: `site` (`in_run_now` or `read_game_state`), `mem` (guest memory
present), `screen` (raw MenuManager screen id, `-1` when unavailable) and
`screen_ok`, `game` (`Game*` pointer) and `game_ok` (guest-span check),
`begin`/`end`/`bytes`/`count` (players vector) and `bytes_ok` (size,
alignment and guest validity), `first` (first player pointer) and `first_ok`
(guest-span check), and the computed `in_run`.

Output is bounded: a line is written only when the observed state changes, or
otherwise at most once per 500 ms, with a hard cap of 64 lines per process
lifetime. Repeated same-state polling is silent, so it never logs per frame or
unbounded. On-device capture of these lines is **gated to Task 5.2** and
requires owner approval plus a save backup; Task 5.1 itself is offline-only
(no adb, device, save or Steam actions).

## HUD panel bounds and hit boxes

The HUD panel bounds are painted inside the 480x270 game picture (mapped
through the 16:9 letterboxed viewport, not the raw display). `hudLayout(o)`
clamps `o` to `0..1`; the values below are the `o = 1` layout used while the
paired Manager HUD-offset field is gated at its reference default
(`docs/touch-hud-spec.md` §2.1). `hudHit` tests these hit rectangles while
`stInRun != 0`:

| Control | Painted layout bounds (game px, `o = 1`) | `hudHit` rectangle |
|---|---|---|
| MAP | `394..480 x 12..68` | layout padded by 4 game px: `390..484 x 8..72` |
| pause `II` | `365..391 x 13..38` | layout expanded by `markGrow(26, 25, scaleCss)` on every side |
| twin mark | `337..363 x 13..38` | same `markGrow` expansion; hit only when `twinRole != TWIN_NONE` |
| active item | `8..60 x 12..52` | exact layout bounds (not padded; skipped for twins) |
| trinket | `24..80 x 210..270` | exact layout bounds (not padded) |
| pocket | `408..480 x 214..270` | exact layout bounds (not padded; skipped for twins) |

`markGrow(w, h, scaleCss)` is
`max(4, (44 / scaleCss - min(w, h)) / 2)` game px per side, so the pause and
twin marks grow to a 44 CSS-px minimum touch target but never by less than
4 game px. Pause/twin marks are checked before MAP (when both mark rectangles
match, the nearest mark centre wins), then MAP, active item, trinket and
pocket. Active/pocket hotspots are disabled when twins are present; the
player-type field that would enable the twin mark is gated, so `twinRole`
returns `TWIN_NONE` and no twin hit is active in the current build.

## HUD icon pack (local payload only)

`scripts/make_hud_assets.py` adapts the browsing-of-isaac `build_hud` layout
(`docs/touch-hud-spec.md` §2.4) to the user's own local game payload. It reads
only the local payload and generates a complete `isaac-touch-hud-2` pack:

```sh
python3 scripts/make_hud_assets.py
# optional overrides:
python3 scripts/make_hud_assets.py --payload /path/to/isaac-repentance --out /path/to/hud-assets
```

The pack is generated locally and pushed by `scripts/device-install.sh`, and
`ControlsView.java` loads it at runtime from the app-internal
`files/game/hud-assets` directory (`HudAssets`, `HudManifest`, `HudFont`). When
the pack is absent or cannot be decoded, the HUD falls back to vector drawing.

- **Input:** defaults to `build/isaac-work/out/sd-card/ports/isaac-repentance`
  and reads the archives in `guest/resources/packed` in engine mount order
  (`afterbirthp.a`, `afterbirth.a`, `graphics.a`, `config.a`, `fonts.a`,
  `animations.a`). Requires Python 3 with Pillow. A missing or unreadable
  payload, archive, or required HUD resource fails cleanly with a non-zero exit
  and a clear `make_hud_assets:` message; no partial pack is written.
- **Output:** defaults to the ignored `android/build/hud-assets/` directory:
  `hud.json`, `hud-actives.png` (all active-item icons from `items.xml`),
  `hud-pocket.png` (with all card/rune and pill HUD frames),
  `hud-bombs.png` (bomb + golden bomb cells), `hud-cardfronts.png` (all card
  fronts; a face animation that cannot be mapped to a card is a build error,
  while runes/souls without a front animation are listed in the summary),
  `hud-chargebar.png`, `hud-marks.png` (pause, twin and trimmed BACK marks),
  `hud-font.fnt` and `hud-font_0.png`.
- **Never committed or packed:** the output lives under `android/build/`
  (gitignored) and is never included in the APK. CI rejects tracked
  `hud-assets/` paths and tracked `hud-*.png`/`hud-*.fnt`/`hud.json` files.
  Generate the pack locally after building the payload; do not copy game art
  into the repository.
- **Device install:** `scripts/device-install.sh` detects
  `android/build/hud-assets/hud.json`, tars the pack to
  `android/build/hud-assets.tar`, pushes it to `/data/local/tmp/hud-assets.tar`
  and extracts it with `run-as org.tboi.recomp` into the app-internal
  `files/game/hud-assets` directory, where `ControlsView` loads it at runtime.
  When the pack is absent it prints a notice and skips that step; the existing
  APK install and game-payload push logic is unchanged.
- **Runtime loader:** on construction `ControlsView.ensureHudAssets()` calls
  `HudAssets.load()` once, reading `files/game/hud-assets/hud.json` and the
  sheets it names (`hud-actives.png`, `hud-pocket.png`, `hud-cardfronts.png`,
  `hud-bombs.png`, `hud-marks.png`, `hud-chargebar.png`, `hud-font_0.png` and
  `hud-font.fnt`). The manifest must declare format `isaac-touch-hud-2` and all
  sheets plus the BMFont must exist, decode and parse; loading is all-or-nothing
  and any failure returns `null`. When loaded, the HUD uses the pack for active
  item icons (including swap badges), pocket card fronts/frames and pill frames,
  bomb and golden-bomb art, pause/twin/BACK marks, the charge bar
  empty/fill/overlay cells, and the HUD font for the bomb count.
- **Vector fallback:** when `HudAssets.load()` returns `null` (no `hud.json`,
  invalid manifest, missing/corrupt sheet, or font decode/parse failure),
  `ControlsView` logs `[touch] HUD asset pack unavailable at files/game/hud-assets;
  using vector fallback` once and stays playable; per-art guards also fall back
  when a manifest cell or icon id is missing. The vector HUD draws shape-based
  active/pocket/bomb icons, a vector charge bar with notch marks, vector
  pause/twin marks, the `< BACK` sticker (vector arrow + `BACK` label), and a
  stroke-and-fill text bomb count. The `< BACK` sticker uses
  `TouchState.backLayout`/`backHit`: placed at `6..6`, at least `52` css px wide
  with the pack cell's aspect (default `96x48` source) and a `10` css-px padded
  hit rectangle; Escape fires on lift over the sticker. Two-finger tap sends
  Escape (`twoFingerTap`: second pointer under `400 ms`, no move or swipe).
  Android back handling is not implemented.

## Notes

- The HUD loads the local pack from app-internal `files/game/hud-assets` at
  runtime and falls back to vector drawing when the pack is absent or invalid
  (see "HUD icon pack (local payload only)" above). No game assets are
  committed to the repository or packed into the APK.
- On-device verification and updated screenshots need the phone reconnected.
  Build and Java/native compilation are verified locally where the toolchain
  is available.
