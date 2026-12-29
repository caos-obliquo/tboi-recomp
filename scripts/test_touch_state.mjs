#!/usr/bin/env node
/*
 * Deterministic touch gesture/state harness for ControlsView.java.
 *
 * No phone, adb, network, or game art is used.
 *
 * Preferred mode (JAVA): when javac and an android.jar can be resolved
 * (ANDROID_HOME / ANDROID_SDK_ROOT / platforms/android-37.0/android.jar),
 * ControlsView.java + a generated temp driver are compiled and every probe
 * recorded by this script is executed against the real Java TouchState logic.
 * When javac exists but android.jar is absent, the same JAVA branch compiles
 * against minimal compile-only Android API stubs generated into a temp dir
 * (TouchState/TouchStateDriver never invoke Android at runtime).
 *
 * Fallback mode (FALLBACK_JS_MIRROR): when javac is missing or the stub
 * compile fails, the assertions below run against a clearly-labelled JS mirror
 * of TouchState, and the Java source literals/tables/draw paths are
 * static-checked.
 */
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const CONTROLS_PATH = path.join(ROOT, 'android/java/org/tboi/recomp/ControlsView.java');
const ACTIVITY_PATH = path.join(ROOT, 'android/java/org/tboi/recomp/IsaacActivity.java');
const NATIVE_PATH = path.join(ROOT, 'android/java/org/tboi/recomp/NativeBridge.java');
const FONT_PATH = path.join(ROOT, 'android/java/org/tboi/recomp/IsaacFont.java');

let passed = 0;
const failures = [];

function ok(cond, msg) {
  if (cond) passed++;
  else failures.push(msg);
}

function eq(actual, expected, msg) {
  ok(Object.is(actual, expected), `${msg}: expected ${JSON.stringify(expected)}, got ${JSON.stringify(actual)}`);
}

function close(actual, expected, tol, msg) {
  ok(Number.isFinite(actual) && Math.abs(actual - expected) <= tol,
    `${msg}: expected ${expected}±${tol}, got ${actual}`);
}

function popcount(v) {
  let n = 0;
  let x = v >>> 0;
  while (x) {
    n += x & 1;
    x >>>= 1;
  }
  return n;
}

// ============================================================================
// FALLBACK JS MIRROR of TouchState in ControlsView.java. Used only when
// javac/android.jar cannot be resolved; Math.fround mirrors Java float math.
// ============================================================================
const M = {
  STICK_RADIUS: 52,
  BASE_MARGIN: 60,
  RELAND_RADIUS: 65,
  TAP_SLOP: 14,
  HOLD_MS: 450,
  SWIPE_STEP: 34,
  FINGER: 40,
  RELAND_MS: 1200,
  FADE_MS: 200,
  MOVE_SECTORS: 8,
  FIRE_SECTORS: 4,
  MOVE_ENTER: 0.25,
  MOVE_RELEASE: 0.20,
  MOVE_HOLD_DEG: 6,
  FIRE_ENTER: 0.12,
  FIRE_RELEASE: 0.09,
  FIRE_HOLD_DEG: 8,
  MOVE_KEYS: ['d', 'd+s', 's', 'a+s', 'a', 'a+w', 'w', 'd+w'],
  FIRE_KEYS: ['right', 'down', 'left', 'up'],
  DIR_UP: 0x0001,
  DIR_DOWN: 0x0002,
  DIR_LEFT: 0x0004,
  DIR_RIGHT: 0x0008,
  SWIPE_NONE: 0,
  SWIPE_RIGHT: 1,
  SWIPE_DOWN: 2,
  SWIPE_LEFT: 3,
  SWIPE_UP: 4,
  MIN_LONG: Number.MIN_SAFE_INTEGER, // sentinel mirroring Long.MIN_VALUE
};
const f = Math.fround;

function norm(fv) {
  return Math.abs(fv) < 5e-7 ? 0 : fv;
}

function fmt(fv) {
  return norm(fv).toFixed(6);
}

const FLOAT_BITS = new Int32Array(1);
const FLOAT_BITS_F = new Float32Array(FLOAT_BITS.buffer);
function mFloatFromBits(bits) {
  FLOAT_BITS[0] = bits | 0;
  return f(FLOAT_BITS_F[0]);
}

function mClamp(v) {
  v = f(v);
  return v > 1 ? 1 : (v < -1 ? -1 : v);
}

function mClampRange(v, lo, hi) {
  v = f(v); lo = f(lo); hi = f(hi);
  if (hi < lo) return f((lo + hi) * 0.5);
  return v < lo ? lo : (v > hi ? hi : v);
}

function mClampBaseX(x, w) {
  return mClampRange(x, M.BASE_MARGIN, f(f(w) - M.BASE_MARGIN));
}

function mClampBaseY(y, h) {
  return mClampRange(y, M.BASE_MARGIN, f(f(h) - M.BASE_MARGIN));
}

function mUpdateSector(latched, sectors, enter, release, holdDeg, x, y) {
  x = f(x); y = f(y); enter = f(enter); release = f(release); holdDeg = f(holdDeg);
  if (sectors <= 0) return -1;
  const held = latched >= 0 && latched < sectors;
  const len = f(Math.hypot(x, y));
  if (held) {
    if (len <= release) return -1;
  } else if (len <= enter) {
    return -1;
  }
  const width = f(360 / sectors);
  let angle = f(Math.atan2(y, x) * 180 / Math.PI);
  if (angle < 0) angle = f(angle + 360);
  if (held) {
    let delta = f(angle - f(latched * width));
    while (delta > 180) delta = f(delta - 360);
    while (delta < -180) delta = f(delta + 360);
    const limit = f(f(f(width * 0.5) + holdDeg) + 1e-4);
    if (Math.abs(delta) <= limit) return latched;
  }
  let nearest = Math.round(f(angle / width));
  if (nearest >= sectors) nearest -= sectors;
  if (nearest < 0) nearest += sectors;
  return nearest;
}

function mMoveMask(sector) {
  switch (sector) {
    case 0: return M.DIR_RIGHT;
    case 1: return M.DIR_RIGHT | M.DIR_DOWN;
    case 2: return M.DIR_DOWN;
    case 3: return M.DIR_LEFT | M.DIR_DOWN;
    case 4: return M.DIR_LEFT;
    case 5: return M.DIR_LEFT | M.DIR_UP;
    case 6: return M.DIR_UP;
    case 7: return M.DIR_RIGHT | M.DIR_UP;
    default: return 0;
  }
}

function mFireMask(sector) {
  switch (sector) {
    case 0: return M.DIR_RIGHT;
    case 1: return M.DIR_DOWN;
    case 2: return M.DIR_LEFT;
    case 3: return M.DIR_UP;
    default: return 0;
  }
}

function mStickKeyBits(fire, sector) {
  const m = fire ? mFireMask(sector) : mMoveMask(sector);
  if (m === 0) return 0;
  if (fire) {
    return ((m & M.DIR_UP) !== 0 ? 1 << 4 : 0)
      | ((m & M.DIR_DOWN) !== 0 ? 1 << 5 : 0)
      | ((m & M.DIR_LEFT) !== 0 ? 1 << 6 : 0)
      | ((m & M.DIR_RIGHT) !== 0 ? 1 << 7 : 0);
  }
  return ((m & M.DIR_UP) !== 0 ? 1 << 2 : 0)
    | ((m & M.DIR_DOWN) !== 0 ? 1 << 3 : 0)
    | ((m & M.DIR_LEFT) !== 0 ? 1 << 0 : 0)
    | ((m & M.DIR_RIGHT) !== 0 ? 1 << 1 : 0);
}
function mMovedBeyondSlop(dx, dy) {
  dx = f(dx); dy = f(dy);
  return f(Math.hypot(dx, dy)) > M.TAP_SLOP;
}

function mSwipeDirection(dx, dy) {
  dx = f(dx); dy = f(dy);
  const ax = Math.abs(dx), ay = Math.abs(dy);
  if (Math.max(ax, ay) < M.SWIPE_STEP) return M.SWIPE_NONE;
  if (ax > ay) {
    if (dx < 0) return M.SWIPE_RIGHT;
    if (dx > 0) return M.SWIPE_LEFT;
    return M.SWIPE_NONE;
  }
  if (dy < 0) return M.SWIPE_DOWN;
  if (dy > 0) return M.SWIPE_UP;
  return M.SWIPE_NONE;
}

function mIsTap(durationMs, moved, swiped, held) {
  return durationMs >= 0 && durationMs < M.HOLD_MS && !moved && !swiped && !held;
}

function mCanReland(lastLiftTime, now, lastX, lastY, x, y) {
  if (lastLiftTime === M.MIN_LONG) return false;
  const dt = now - lastLiftTime;
  if (dt < 0 || dt > M.RELAND_MS) return false;
  const dx = f(f(x) - f(lastX));
  const dy = f(f(y) - f(lastY));
  return f(Math.hypot(dx, dy)) <= f(M.RELAND_RADIUS + 1e-4);
}

function mFadeAlpha(fadeStart, now) {
  if (fadeStart === M.MIN_LONG) return 0;
  const dt = now - fadeStart;
  if (dt < 0) return 1;
  if (dt >= M.FADE_MS) return 0;
  return f(1 - f(f(dt) / f(M.FADE_MS)));
}

// ============================================================================
// FALLBACK JS MIRROR of the reference HUD/item-bar model in TouchState.
// ============================================================================
const H = {
  HOT_NONE: 0, HOT_ACTIVE: 1, HOT_POCKET: 2, HOT_TRINKET: 3, HOT_BOMB: 4,
  HOT_MAP: 5, HOT_PAUSE: 6, HOT_SWAP_A: 7, HOT_SWAP_P: 8, HOT_BACK: 9,
  HOT_TRINKET2: 10, HOT_TWIN: 11,
  PLAYER_FORGOTTEN: 16, PLAYER_SOUL: 17, PLAYER_JACOB: 19, PLAYER_ESAU: 20,
  POCKET_PILL: 0, POCKET_CARD: 1, POCKET_ACTIVE: 2,
  TWIN_NONE: 0, TWIN_FREEZE: 1, TWIN_SWITCH: 2,
  BAR_ACTIVE: 1, BAR_POCKET: 2, BAR_BOMB: 3, BAR_SWAP_A: 4, BAR_SWAP_P: 5,
  BAR_SLOT: 44, BAR_SLOT_H: 36, BAR_BADGE: 16,
  ACTION_ITEM: 0, ACTION_POCKET: 1,
  ST_STATE_LEN: 142, ST_IN_RUN: 0, ST_MENU_SCREEN: 1, ST_PLAYER_COUNT: 2,
  ST_PLAYER_PTR: 3, ST_CAPS: 7,
  ST_MENU_VIEW_Y: 8, ST_MENU_SAVE_CURSOR: 9, ST_MENU_GAME_CURSOR: 10,
  ST_MENU_OPTIONS_CURSOR: 11, ST_CHAR_SEED_ENTRY: 12, ST_CHAR_DIFFICULTY: 13,
  ST_CHAR_CURSOR: 14, ST_PAUSE_STATE: 15, ST_PAUSE_CURSOR: 16,
  ST_PAUSE_OPTIONS_CURSOR: 17, ST_PAUSE_OPTIONS_SCROLL: 18,
  ST_HUD_OFFSET: 19, ST_BETTER_TWINS: 21,
  ST_PLAYER_BASE: 22, ST_PLAYER_STRIDE: 30, ST_PLAYER_TYPE: 0, ST_DEAD: 1,
  ST_ACTIVE: 2, ST_ACTIVE_STRIDE: 4, ST_ACTIVE_ID: 0, ST_ACTIVE_CHARGE: 1,
  ST_ACTIVE_MAX: 2, ST_ACTIVE_FLAGS: 3, ST_POCKET: 18, ST_POCKET_STRIDE: 2,
  ST_POCKET_ID: 0, ST_POCKET_KIND: 1, ST_TRINKET: 26, ST_BOMBS: 28, ST_GOLDEN: 29,
  MAX_PLAYERS: 4, CAP_PLAYERS: 1 << 1, CAP_INVENTORY: 1 << 2,
  CAP_PAUSE: 1 << 3, CAP_MENU: 1 << 4,
  CAP_MGR_OPTIONS: 1 << 5, CAP_PLAYER_TYPE: 1 << 6, CAP_ACTIVE_FLAGS: 1 << 7,
  ACTIVE_FLAG_TIMED: 1, ACTIVE_FLAG_SPECIAL: 2,
  KEY_SPACE: 1, KEY_Q: 2, KEY_CTRL: 3, KEY_E: 4, KEY_TAB: 5, KEY_ESC: 6,
  KEY_UP: 7, KEY_DOWN: 8, KEY_LEFT: 9, KEY_RIGHT: 10, KEY_ENTER: 11, KEY_R: 12,
  PAD_NONE: 0, PAD_A: 1, PAD_B: 2, PAD_X: 3, PAD_Y: 4, PAD_L1: 5, PAD_R1: 6,
  PAD_STR: 7, PAD_SEL: 8, PAD_R: 9, PAD_CTL: 10,
  PRESS_NONE: 0, PRESS_HOLD: 1, PRESS_PULSE: 2,
  MENU_NONE: 0, MENU_KEY: 1, MENU_CONFIRM: 2, MENU_WALK: 3, MENU_KEYBOARD: 4,
  WALK_VERTICAL: 0, WALK_HORIZONTAL: 1, WALK_SAVES: 2,
  WALK_LIMIT: 14, WALK_RETRY_FRAMES: 10, CONFIRM_SETTLE_FRAMES: 32,
  CURSOR_SETTLE_FRAMES: 12, TWO_FINGER_MS: 400, FRAME_MS: 33,
  PAUSE_PITCH: 19, PAUSE_OPTIONS_TOP: 72, PAUSE_OPTIONS_PITCH: 23,
  PAUSE_ROWS: [188, 208, 226, 245], PAUSE_REACH: 13,
  SCREEN_TITLE: 1, SCREEN_SAVES: 2, SCREEN_GAME: 3, SCREEN_CHARACTER: 5,
  SCREEN_CHALLENGES: 7, SCREEN_STATS: 9, SCREEN_OPTIONS: 10, SCREEN_MODS: 16,
  SCREEN_ONLINE: 19,
  MAIN_ROWS: [68, 90, 113, 136, 158, 180], MAIN_PITCH: 22, MAIN_REACH: 15,
  OPTIONS_TOP: 72, OPTIONS_PITCH: 20, OPTIONS_THRESHOLD: 262, OPTIONS_MAX_ROW: 22,
  CHAR_DIFF_TOP: 136, CHAR_DIFF_PITCH: 21, CHAR_DIFF_MAX: 3,
  SWIPE_NONE: 0, SWIPE_RIGHT: 1, SWIPE_DOWN: 2, SWIPE_LEFT: 3, SWIPE_UP: 4,
  CLOUD_STATUS_LEN: 16,
  CL_SCHEMA: 0, CL_FLAGS: 1, CL_POLICY: 2, CL_LIVE: 3, CL_LAST_STATUS: 4,
  CL_LAST_ERROR: 5, CL_LAST_EPOCH: 6, CL_LAST_SUCCESS_EPOCH: 7,
  CL_LAST_PULLED: 8, CL_LAST_PUSHED: 9, CL_LAST_CONFLICTS: 10,
  CL_LAST_BACKUPS: 11, CL_PROMPT_ID: 12, CL_PROMPT_LOCAL_MTIME: 13,
  CL_PROMPT_REMOTE_MTIME: 14,
  CL_FLAG_SYNC: 1 << 0, CL_FLAG_ENV_OFF: 1 << 1, CL_FLAG_AUTH_PRESENT: 1 << 2,
  CL_FLAG_AUTH_VALID: 1 << 3, CL_FLAG_IN_RUN: 1 << 4, CL_FLAG_BUSY: 1 << 5,
  CL_FLAG_CONFLICT: 1 << 6, CL_FLAG_CORRUPT: 1 << 7,
  CLOUD_POLICY_ASK: 0, CLOUD_POLICY_KEEP_LOCAL: 1, CLOUD_POLICY_KEEP_REMOTE: 2,
  CLOUD_LIVE_NEVER: 0, CLOUD_LIVE_IDLE: 1, CLOUD_LIVE_RUNNING: 2,
  CLOUD_LIVE_CONFLICT: 3,
  CLOUD_ST_NEVER: 0, CLOUD_ST_SYNCED: 1, CLOUD_ST_PARTIAL: 2,
  CLOUD_ST_CONFLICT: 3, CLOUD_ST_DEFERRED: 4, CLOUD_ST_DISABLED: 5,
  CLOUD_ST_FAILED: 6,
  CLOUD_ERRCAT_NONE: 0, CLOUD_ERRCAT_OFFLINE: 1, CLOUD_ERRCAT_TIMEOUT: 2,
  CLOUD_ERRCAT_NO_TOKEN: 3, CLOUD_ERRCAT_TOKEN_INVALID: 4,
  CLOUD_ERRCAT_SYNC_DISABLED: 5, CLOUD_ERRCAT_ENV_DISABLED: 6,
  CLOUD_ERRCAT_IN_RUN: 7, CLOUD_ERRCAT_CONFLICT: 8,
  CLOUD_ERRCAT_PARTIAL_FAILURE: 9, CLOUD_ERRCAT_STATE_CORRUPT: 10,
  CLOUD_ERRCAT_SAVE_INVALID: 11, CLOUD_ERRCAT_VERSION_MISMATCH: 12,
  CLOUD_CHOICE_CANCEL: 0, CLOUD_CHOICE_KEEP_LOCAL: 1, CLOUD_CHOICE_KEEP_REMOTE: 2,
  CLOUD_PROMPT_KEEP_PHONE: 0, CLOUD_PROMPT_KEEP_STEAM: 1,
  CLOUD_PROMPT_CANCEL: 2, CLOUD_PROMPT_CHOICES: 3,
  CLOUD_ROW_SYNC: 0, CLOUD_ROW_PULL: 1, CLOUD_ROW_PUSH: 2, CLOUD_ROW_POLICY: 3,
  CLOUD_ROW_TOKEN: 4, CLOUD_ROW_LAST: 5, CLOUD_ROW_CLOSE: 6, CLOUD_ROWS: 7,
  CLOUD_ACT_NONE: 0, CLOUD_ACT_SET_ENABLED: 1, CLOUD_ACT_PULL: 2,
  CLOUD_ACT_PUSH: 3, CLOUD_ACT_SET_POLICY: 4, CLOUD_ACT_CLOSE: 5,
  CLOUD_ACT_RESOLVE: 6,
  CLOUD_CHIP_X: 152, CLOUD_CHIP_Y: 8, CLOUD_CHIP_W: 70, CLOUD_CHIP_H: 28,
  CLOUD_HIT_PAD: 4, CLOUD_PANEL_X: 90, CLOUD_PANEL_Y: 42,
  CLOUD_PANEL_W: 300, CLOUD_PANEL_H: 186,
  CLOUD_ROW_X: 98, CLOUD_ROW_W: 284, CLOUD_ROW_H: 26, CLOUD_ROW_TOP: 46,
  CLOUD_PROMPT_X: 130, CLOUD_PROMPT_Y: 87, CLOUD_PROMPT_W: 220,
  CLOUD_PROMPT_H: 96, CLOUD_PROMPT_OPT_X: 138, CLOUD_PROMPT_OPT_W: 204,
  CLOUD_PROMPT_OPT_TOP: 111, CLOUD_PROMPT_OPT_H: 22,
  CLOUD_SELECT_HOLD_MS: 600, CLOUD_STICK_REPEAT_MS: 150,
  CLOUD_STICK_THRESHOLD: 0.6,
};

function schemaConstsMirror() {
  return [
    'STATE_LEN=' + H.ST_STATE_LEN,
    'IN_RUN=' + H.ST_IN_RUN,
    'MENU_SCREEN=' + H.ST_MENU_SCREEN,
    'PLAYER_COUNT=' + H.ST_PLAYER_COUNT,
    'CAPS=' + H.ST_CAPS,
    'HUD_OFFSET=' + H.ST_HUD_OFFSET,
    'BETTER_TWINS=' + H.ST_BETTER_TWINS,
    'PLAYER_BASE=' + H.ST_PLAYER_BASE,
    'PLAYER_STRIDE=' + H.ST_PLAYER_STRIDE,
    'ACTIVE=' + H.ST_ACTIVE,
    'ACTIVE_STRIDE=' + H.ST_ACTIVE_STRIDE,
    'POCKET=' + H.ST_POCKET,
    'POCKET_STRIDE=' + H.ST_POCKET_STRIDE,
    'TRINKET=' + H.ST_TRINKET,
    'BOMBS=' + H.ST_BOMBS,
    'GOLDEN=' + H.ST_GOLDEN,
    'MAX_PLAYERS=' + H.MAX_PLAYERS,
    'CAP_PLAYERS=' + H.CAP_PLAYERS,
    'CAP_INVENTORY=' + H.CAP_INVENTORY,
    'CAP_MGR_OPTIONS=' + H.CAP_MGR_OPTIONS,
    'CAP_PLAYER_TYPE=' + H.CAP_PLAYER_TYPE,
    'CAP_ACTIVE_FLAGS=' + H.CAP_ACTIVE_FLAGS,
  ].join('|');
}

function mStGet(state, idx) {
  if (!state || idx < 0 || idx >= H.ST_STATE_LEN || idx >= state.length) return 0;
  return state[idx] | 0;
}
function mPBase(p) { return H.ST_PLAYER_BASE + p * H.ST_PLAYER_STRIDE; }
function mActiveIdx(p, slot, field) {
  return mPBase(p) + H.ST_ACTIVE + slot * H.ST_ACTIVE_STRIDE + field;
}
function mPocketIdx(p, slot, field) {
  return mPBase(p) + H.ST_POCKET + slot * H.ST_POCKET_STRIDE + field;
}
function mPlayerCount(state) {
  const n = mStGet(state, H.ST_PLAYER_COUNT);
  return n < 0 ? 0 : (n > H.MAX_PLAYERS ? H.MAX_PLAYERS : n);
}
function mCaps(state) { return mStGet(state, H.ST_CAPS); }
function mPlayerType(state, p) {
  if ((mCaps(state) & H.CAP_PLAYER_TYPE) === 0) return 0;
  return mStGet(state, mPBase(p) + H.ST_PLAYER_TYPE);
}
function mTwinRole(state) {
  if ((mCaps(state) & H.CAP_PLAYER_TYPE) === 0) return H.TWIN_NONE;
  const t = mPlayerType(state, 0);
  if (t === H.PLAYER_JACOB) return H.TWIN_FREEZE;
  if (t === H.PLAYER_FORGOTTEN || t === H.PLAYER_SOUL) return H.TWIN_SWITCH;
  return H.TWIN_NONE;
}
function mEsauIndex(state) {
  if ((mCaps(state) & H.CAP_PLAYER_TYPE) === 0) return -1;
  const n = mPlayerCount(state);
  if (n < 1 || mPlayerType(state, 0) !== H.PLAYER_JACOB) return -1;
  for (let p = 1; p < n; p++) {
    if (mPlayerType(state, p) === H.PLAYER_ESAU) return p;
  }
  return -1;
}
function mHudOffset(state) {
  if ((mCaps(state) & H.CAP_MGR_OPTIONS) === 0) return 1;
  return mClampRange(mFloatFromBits(mStGet(state, H.ST_HUD_OFFSET)), 0, 1);
}
function mBetterTwins(state) {
  return (mCaps(state) & H.CAP_MGR_OPTIONS) !== 0 && mStGet(state, H.ST_BETTER_TWINS) !== 0;
}
function mActiveFlag(state, p, slot, cap, bit) {
  if ((mCaps(state) & cap) === 0) return false;
  return (mStGet(state, mActiveIdx(p, slot, H.ST_ACTIVE_FLAGS)) & bit) !== 0;
}
function mActiveSpecial(state, p, slot) {
  return mActiveFlag(state, p, slot, H.CAP_ACTIVE_FLAGS, H.ACTIVE_FLAG_SPECIAL);
}
function mActiveTimed(state, p, slot) {
  return mActiveFlag(state, p, slot, H.CAP_ACTIVE_FLAGS, H.ACTIVE_FLAG_TIMED);
}
function mHasActiveSlot(state, p, slot) {
  return mStGet(state, mActiveIdx(p, slot, H.ST_ACTIVE_ID)) > 0;
}
function mPocketShown(state, p, slot) {
  const kind = mStGet(state, mPocketIdx(p, slot, H.ST_POCKET_KIND));
  if (kind === H.POCKET_ACTIVE) return mHasActiveSlot(state, p, 2 + slot);
  return mStGet(state, mPocketIdx(p, slot, H.ST_POCKET_ID)) > 0;
}
function mBombsShown(state, p) {
  return mStGet(state, mPBase(p) + H.ST_BOMBS) > 0
    || mStGet(state, mPBase(p) + H.ST_GOLDEN) !== 0;
}
function mHudLayout(offset) {
  const o = f(mClampRange(offset, 0, 1));
  const right = f(480 - f(20 * o));
  const top = f(12 * o);
  const left = f(20 * o);
  const mapX = f(right - 66);
  return [
    mapX, top, f(66 + f(20 * o)), 56,
    f(mapX - 29), f(top + 1), 26, 25,
    f(mapX - 57), f(top + 1), 26, 25,
    Math.max(0, f(left - 12)), top, 52, 40,
    f(left + 4), f(f(270 - f(16 * o)) - 44), 56, f(44 + f(16 * o)),
    f(f(480 - f(16 * o)) - 56), f(f(270 - f(6 * o)) - 50), f(56 + f(16 * o)), f(50 + f(6 * o)),
  ];
}
function mMarkGrow(w, h, scaleCss) {
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  const minSide = Math.min(f(w), f(h));
  const grow = f(f(f(44 / scale) - minSide) * 0.5);
  return grow > 4 ? grow : 4;
}
function mInside(gx, gy, x, y, w, h) {
  return gx >= x && gx < x + w && gy >= y && gy < y + h;
}
function mBarHot(barKind) {
  switch (barKind) {
    case H.BAR_ACTIVE: return H.HOT_ACTIVE;
    case H.BAR_POCKET: return H.HOT_POCKET;
    case H.BAR_BOMB: return H.HOT_BOMB;
    case H.BAR_SWAP_A: return H.HOT_SWAP_A;
    case H.BAR_SWAP_P: return H.HOT_SWAP_P;
    default: return H.HOT_NONE;
  }
}
function mBarPlan(state) {
  const out = [];
  let slot = 0;
  const esau = mEsauIndex(state);
  const twins = esau >= 0;
  const hasA0 = mHasActiveSlot(state, 0, 0);
  const jacobActiveSlot = hasA0 ? slot : 0;
  if (hasA0) { out.push(H.BAR_ACTIVE, 0, slot, 0); slot++; }
  if (!twins && mHasActiveSlot(state, 0, 1)) out.push(H.BAR_SWAP_A, 0, jacobActiveSlot, 0);
  const pocket0 = mPocketShown(state, 0, 0);
  const jacobPocketSlot = pocket0 ? slot : 0;
  if (pocket0) { out.push(H.BAR_POCKET, 0, slot, 0); slot++; }
  if (!twins && mPocketShown(state, 0, 1)) out.push(H.BAR_SWAP_P, 0, jacobPocketSlot, 0);
  if (twins) {
    if (mBombsShown(state, 0)) { out.push(H.BAR_BOMB, 0, slot, 0); slot++; }
    if (mHasActiveSlot(state, esau, 0)) { out.push(H.BAR_ACTIVE, esau, slot, 1); slot++; }
    if (mPocketShown(state, esau, 0)) { out.push(H.BAR_POCKET, esau, slot, 1); slot++; }
  } else if (mBombsShown(state, 0)) {
    out.push(H.BAR_BOMB, 0, slot, 0); slot++;
  }
  return out;
}
function mBarSlotCount(plan) {
  let max = -1;
  for (let i = 0; i + 3 < plan.length; i += 4) {
    const s = plan[i + 2];
    if (s > max) max = s;
  }
  return max + 1;
}
function mBarLayout(normalSlots) {
  const n = normalSlots < 0 ? 0 : normalSlots;
  const w = f(n * H.BAR_SLOT);
  return [f((480 - w) * 0.5), f(270 - (H.BAR_SLOT_H + 2)), w, H.BAR_SLOT_H];
}
function mBarEntryRect(kind, slot) {
  const x = f(slot * H.BAR_SLOT);
  if (kind === H.BAR_SWAP_A) return [f(x + 1), 0, H.BAR_BADGE, H.BAR_BADGE];
  if (kind === H.BAR_SWAP_P) return [f(x + 27), 0, H.BAR_BADGE, H.BAR_BADGE];
  return [x, 0, H.BAR_SLOT, H.BAR_SLOT_H];
}
function mBarBadgePadGame(scaleCss) {
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  let padCss = f(16 - f(4 * scale));
  if (padCss < 4) padCss = 4;
  return f(f(padCss * 0.5) / scale);
}
function mBarSlotPadGame(scaleCss) {
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  let padCss = f(16 - f(4 * scale));
  if (padCss < 4) padCss = 4;
  return f(padCss / scale);
}
function mBarHit(state, gx, gy, scaleCss) {
  const plan = mBarPlan(state);
  if (plan.length === 0) return null;
  const slots = mBarSlotCount(plan);
  const bar = mBarLayout(slots);
  const lx = f(gx - bar[0]), ly = f(gy - bar[1]);
  const badgePad = mBarBadgePadGame(scaleCss);
  const slotPad = mBarSlotPadGame(scaleCss);
  for (let phase = 0; phase < 2; phase++) {
    for (let i = 0; i + 3 < plan.length; i += 4) {
      const kind = plan[i];
      const badge = kind === H.BAR_SWAP_A || kind === H.BAR_SWAP_P;
      if ((phase === 0) !== badge) continue;
      const r = mBarEntryRect(kind, plan[i + 2]);
      const pad = badge ? badgePad : slotPad;
      if (mInside(lx, ly, f(r[0] - pad), f(r[1] - pad), f(r[2] + 2 * pad), f(r[3] + 2 * pad))) {
        return [plan[i], plan[i + 1], plan[i + 2], plan[i + 3]];
      }
    }
  }
  return null;
}
function mHudHit(state, gx, gy, scaleCss) {
  const L = mHudLayout(mHudOffset(state));
  const grow = mMarkGrow(26, 25, scaleCss);
  const px = L[4], py = L[5], pw = L[6], ph = L[7];
  const tx = L[8], ty = L[9], tw = L[10], th = L[11];
  const twinMark = mTwinRole(state) !== H.TWIN_NONE;
  const pauseHit = mInside(gx, gy, f(px - grow), f(py - grow), f(pw + 2 * grow), f(ph + 2 * grow));
  const twinHit = twinMark
    && mInside(gx, gy, f(tx - grow), f(ty - grow), f(tw + 2 * grow), f(th + 2 * grow));
  if (pauseHit && twinHit) {
    const pdx = f(gx - f(px + f(pw * 0.5))), pdy = f(gy - f(py + f(ph * 0.5)));
    const tdx = f(gx - f(tx + f(tw * 0.5))), tdy = f(gy - f(ty + f(th * 0.5)));
    if (f(f(tdx * tdx) + f(tdy * tdy)) < f(f(pdx * pdx) + f(pdy * pdy))) return H.HOT_TWIN;
    return H.HOT_PAUSE;
  }
  if (pauseHit) return H.HOT_PAUSE;
  if (twinHit) return H.HOT_TWIN;
  if (mInside(gx, gy, f(L[0] - 4), f(L[1] - 4), f(L[2] + 8), f(L[3] + 8))) return H.HOT_MAP;
  const twins = mEsauIndex(state) >= 0;
  if (!twins && mHasActiveSlot(state, 0, 0)
      && mInside(gx, gy, L[12], L[13], L[14], L[15])) return H.HOT_ACTIVE;
  const trinket = mStGet(state, mPBase(0) + H.ST_TRINKET) > 0
    || mStGet(state, mPBase(0) + H.ST_TRINKET + 1) > 0;
  if (trinket && mInside(gx, gy, L[16], L[17], L[18], L[19])) return H.HOT_TRINKET;
  if (!twins && mPocketShown(state, 0, 0)
      && mInside(gx, gy, L[20], L[21], L[22], L[23])) return H.HOT_POCKET;
  return H.HOT_NONE;
}
function mChargeFraction(charge, max) {
  if (max <= 0) return -1;
  let v = f(f(charge) / f(max));
  if (v < 0) v = 0;
  if (v > 1) v = 1;
  return v;
}
function mChargeShown(charge, max, special) {
  return mChargeFraction(charge, max) >= 0 && !special;
}
function mChargeFill(fraction) {
  let v = f(fraction);
  if (v < 0) v = 0;
  if (v > 1) v = 1;
  return Math.round(f(26 * v));
}
function mChargeOverlayCell(max, timed) {
  if (timed) return null;
  switch (max) {
    case 1: return [48, 32];
    case 2: return [32, 32];
    case 3: return [16, 32];
    case 4: return [0, 32];
    case 5: return [64, 0];
    case 6: return [48, 0];
    case 8: return [64, 32];
    case 12: return [32, 0];
    default: return null;
  }
}
function mTwinAction(better, esau, action) {
  if (action === H.ACTION_ITEM) {
    if (!esau) return [H.KEY_SPACE, 0];
    if (better) return [H.KEY_SPACE, 1];
    return [H.KEY_Q, 0];
  }
  if (!esau) {
    if (better) return [H.KEY_Q, 0];
    return [H.KEY_SPACE, 1];
  }
  return [H.KEY_Q, 1];
}
function mHotDownAction(kind, who, twinPair, betterTwins, twinRole) {
  switch (kind) {
    case H.HOT_ACTIVE: {
      if (twinPair) {
        const act = mTwinAction(betterTwins, who === 1, H.ACTION_ITEM);
        return [H.PRESS_HOLD, act[0], act[1]];
      }
      return [H.PRESS_HOLD, H.KEY_SPACE, 0];
    }
    case H.HOT_BOMB:
      return [H.PRESS_PULSE, H.KEY_E, 0];
    case H.HOT_MAP:
      return [H.PRESS_HOLD, H.KEY_TAB, 0];
    case H.HOT_TWIN:
      if (twinRole === H.TWIN_FREEZE) return [H.PRESS_HOLD, H.KEY_CTRL, 0];
      return [H.PRESS_NONE, 0, 0];
    default:
      return [H.PRESS_NONE, 0, 0];
  }
}
function mHotTapAction(kind, who, twinPair, betterTwins, twinRole) {
  switch (kind) {
    case H.HOT_POCKET:
      if (twinPair) return mTwinAction(betterTwins, who === 1, H.ACTION_POCKET);
      return [H.KEY_Q, 0];
    case H.HOT_TRINKET:
    case H.HOT_TRINKET2:
    case H.HOT_SWAP_A:
    case H.HOT_SWAP_P:
      return [H.KEY_CTRL, 0];
    case H.HOT_TWIN:
      if (twinRole === H.TWIN_SWITCH) return [H.KEY_CTRL, 0];
      return null;
    case H.HOT_PAUSE:
      return [H.KEY_ESC, 0];
    default:
      return null;
  }
}
function mHotHoldKey(kind) {
  switch (kind) {
    case H.HOT_POCKET:
    case H.HOT_TRINKET:
    case H.HOT_TRINKET2:
      return H.KEY_CTRL;
    case H.HOT_MAP:
      return H.KEY_TAB;
    default:
      return 0;
  }
}
function mPadVisible(button, padOn, inRun) {
  if (!padOn || button < H.PAD_A || button > H.PAD_CTL) return false;
  if (button === H.PAD_R) return !!inRun;
  return true;
}
function mPadButtons(padOn, inRun) {
  let mask = 0;
  for (let b = H.PAD_A; b <= H.PAD_CTL; b++) {
    if (mPadVisible(b, padOn, inRun)) mask |= 1 << b;
  }
  return mask;
}
function mPadBit(button) {
  switch (button) {
    case H.PAD_A: return 0x1000;
    case H.PAD_B: return 0x2000;
    case H.PAD_X: return 0x4000;
    case H.PAD_Y: return 0x8000;
    case H.PAD_L1: return 0x0100;
    case H.PAD_R1: return 0x0200;
    case H.PAD_STR: return 0x0010;
    case H.PAD_SEL: return 0x0020;
    default: return 0;
  }
}
function mPadKey(button) {
  if (button === H.PAD_R) return H.KEY_R;
  if (button === H.PAD_CTL) return H.KEY_CTRL;
  return 0;
}
function mPadRect(button) {
  switch (button) {
    case H.PAD_A: return [406, 220, 28, 28];
    case H.PAD_B: return [438, 188, 28, 28];
    case H.PAD_X: return [374, 188, 28, 28];
    case H.PAD_Y: return [406, 156, 28, 28];
    case H.PAD_L1: return [340, 140, 34, 22];
    case H.PAD_R1: return [444, 140, 34, 22];
    case H.PAD_STR: return [170, 10, 34, 20];
    case H.PAD_SEL: return [208, 10, 34, 20];
    case H.PAD_R: return [246, 10, 28, 20];
    case H.PAD_CTL: return [278, 10, 34, 20];
    default: return [0, 0, 0, 0];
  }
}
function mPadHit(gx, gy, padOn, inRun) {
  if (!padOn) return H.PAD_NONE;
  for (let b = H.PAD_A; b <= H.PAD_CTL; b++) {
    if (!mPadVisible(b, padOn, inRun)) continue;
    const r = mPadRect(b);
    if (mInside(gx, gy, r[0], r[1], r[2], r[3])) return b;
  }
  return H.PAD_NONE;
}
function mPadToggleRect() {
  return [116, 8, 30, 28];
}
function mPadToggleHit(gx, gy) {
  const r = mPadToggleRect();
  return mInside(gx, gy, r[0], r[1], r[2], r[3]);
}
function mToggledPadVisible(current) {
  return !current;
}
function mTriggerAxis(v) {
  return Math.trunc(f(mClampRange(v, 0, 1) * 255));
}
function mTriggerCombine(heldKey, axisValue) {
  const held = (heldKey === -1 || heldKey === -2) ? 255 : 0;
  return Math.max(held, mTriggerAxis(axisValue));
}
function mHatBits(hx, hy) {
  hx = f(hx); hy = f(hy);
  let hat = 0;
  if (hy < -0.5) hat |= M.DIR_UP;
  if (hy > 0.5) hat |= M.DIR_DOWN;
  if (hx < -0.5) hat |= M.DIR_LEFT;
  if (hx > 0.5) hat |= M.DIR_RIGHT;
  return hat;
}
function mBombCountText(bombs) {
  const b = bombs < 0 ? 0 : (bombs > 99 ? 99 : bombs);
  return b < 10 ? '0' + b : String(b);
}
function mHotConverts(hot, role) {
  switch (hot) {
    case H.HOT_NONE:
    case H.HOT_ACTIVE:
    case H.HOT_BOMB:
    case H.HOT_MAP:
    case H.HOT_BACK:
      return false;
    case H.HOT_TWIN:
      return role === H.TWIN_SWITCH;
    default:
      return true;
  }
}
function mSourceRect(atX, atY, cell) {
  if (cell <= 0) return null;
  return [atX, atY, cell, cell];
}
function mBackShown(state) {
  if (mStGet(state, H.ST_IN_RUN) !== 0) return false;
  const s = mStGet(state, H.ST_MENU_SCREEN);
  return s === 3 || s === 5 || s === 7 || s === 9 || s === 10 || s === 16 || s === 19;
}
function mBackLayout(scaleCss, srcW, srcH) {
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  let wCss = f(f(srcW > 0 ? f(srcW * 0.5) : 0) * scale);
  if (wCss < 52) wCss = 52;
  const w = f(wCss / scale);
  const aspect = (srcW > 0 && srcH > 0) ? f(f(srcH) / f(srcW)) : 0.5;
  return [6, 6, w, f(w * aspect)];
}
function mBackHit(gx, gy, scaleCss, srcW, srcH) {
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  const r = mBackLayout(scale, srcW, srcH);
  const pad = f(10 / scale);
  return mInside(gx, gy, f(r[0] - pad), f(r[1] - pad), f(r[2] + 2 * pad), f(r[3] + 2 * pad));
}

// ---- FALLBACK JS MIRROR of the cursor/scroll read layer + shared menu core ----
function mMenuCaps(state) { return (mCaps(state) & H.CAP_MENU) !== 0; }
function mPauseCaps(state) { return (mCaps(state) & H.CAP_PAUSE) !== 0; }
function mMenuViewY(state) { return mMenuCaps(state) ? mStGet(state, H.ST_MENU_VIEW_Y) : 0; }
function mMenuSaveCursor(state) { return mMenuCaps(state) ? mStGet(state, H.ST_MENU_SAVE_CURSOR) : -1; }
function mMenuGameCursor(state) { return mMenuCaps(state) ? mStGet(state, H.ST_MENU_GAME_CURSOR) : -1; }
function mMenuOptionsCursor(state) { return mMenuCaps(state) ? mStGet(state, H.ST_MENU_OPTIONS_CURSOR) : -1; }
function mCharSeedEntry(state) { return mMenuCaps(state) ? mStGet(state, H.ST_CHAR_SEED_ENTRY) : 0; }
function mCharDifficulty(state) { return mMenuCaps(state) ? mStGet(state, H.ST_CHAR_DIFFICULTY) : -1; }
function mCharCursor(state) { return mMenuCaps(state) ? mStGet(state, H.ST_CHAR_CURSOR) : -1; }
function mPauseState(state) { return mPauseCaps(state) ? mStGet(state, H.ST_PAUSE_STATE) : 0; }
function mPauseCursor(state) { return mPauseCaps(state) ? mStGet(state, H.ST_PAUSE_CURSOR) : -1; }
function mPauseOptionsCursor(state) {
  return mPauseCaps(state) ? mStGet(state, H.ST_PAUSE_OPTIONS_CURSOR) : -1;
}
function mPauseOptionsScroll(state) {
  return mPauseCaps(state) ? mStGet(state, H.ST_PAUSE_OPTIONS_SCROLL) : 0;
}
function mPauseMenuActive(state) { return mPauseCaps(state) && mPauseState(state) !== 0; }
function mReadField(name, state) {
  switch (name) {
    case 'viewY': return mMenuViewY(state);
    case 'saveCursor': return mMenuSaveCursor(state);
    case 'gameCursor': return mMenuGameCursor(state);
    case 'optionsCursor': return mMenuOptionsCursor(state);
    case 'seedEntry': return mCharSeedEntry(state);
    case 'difficulty': return mCharDifficulty(state);
    case 'charCursor': return mCharCursor(state);
    case 'pauseState': return mPauseState(state);
    case 'pauseCursor': return mPauseCursor(state);
    case 'pauseOptionsCursor': return mPauseOptionsCursor(state);
    case 'pauseOptionsScroll': return mPauseOptionsScroll(state);
    case 'menuCaps': return mMenuCaps(state) ? 1 : 0;
    case 'pauseCaps': return mPauseCaps(state) ? 1 : 0;
    case 'pauseMenuActive': return mPauseMenuActive(state) ? 1 : 0;
    default: return -999;
  }
}
function mViewSettled(state, lastViewY) {
  if (!mMenuCaps(state)) return true;
  return mMenuViewY(state) === (lastViewY | 0);
}
function mPageKey(inRun, screen, pauseState) {
  return ((inRun !== 0 ? 1 : 0) << 24)
    | ((((screen | 0) & 0xfff) << 12) >>> 0)
    | ((pauseState | 0) & 0xfff);
}
function mRowTapConfirms(target, cursor, pitchCss) {
  pitchCss = f(pitchCss);
  return target >= 0 && (target === (cursor | 0) || pitchCss >= f(M.FINGER));
}
function mWalkKeyFor(cursor, target, vertical) {
  if (cursor < 0 || target < 0 || cursor === target) return 0;
  if (vertical) return target > cursor ? H.KEY_DOWN : H.KEY_UP;
  return target > cursor ? H.KEY_RIGHT : H.KEY_LEFT;
}
function mWalkOpposite(a, b) {
  if (a === H.KEY_UP && b === H.KEY_DOWN) return true;
  if (a === H.KEY_DOWN && b === H.KEY_UP) return true;
  if (a === H.KEY_LEFT && b === H.KEY_RIGHT) return true;
  return a === H.KEY_RIGHT && b === H.KEY_LEFT;
}
function mSwipeKeyLogical(dir) {
  switch (dir) {
    case H.SWIPE_RIGHT: return H.KEY_RIGHT;
    case H.SWIPE_DOWN: return H.KEY_DOWN;
    case H.SWIPE_LEFT: return H.KEY_LEFT;
    case H.SWIPE_UP: return H.KEY_UP;
    default: return 0;
  }
}
function mTwoFingerTap(durationMs, moved, swiped) {
  return durationMs >= 0 && durationMs < H.TWO_FINGER_MS && !moved && !swiped;
}
function mBackReleaseFires(state, gx, gy, scaleCss, srcW, srcH) {
  return mBackShown(state) && mBackHit(gx, gy, scaleCss, srcW, srcH);
}
function mConfirmReady(paperFrames, cursorFrames) {
  return paperFrames >= H.CONFIRM_SETTLE_FRAMES && cursorFrames >= H.CURSOR_SETTLE_FRAMES;
}
function mNearestRow(rows, gy, reach) {
  if (!rows) return -1;
  gy = f(gy); reach = f(reach);
  let best = -1;
  let bestDist = 0;
  for (let i = 0; i < rows.length; i++) {
    const d = Math.abs(f(gy - f(rows[i])));
    if (d <= reach && (best < 0 || d < bestDist)) { best = i; bestDist = d; }
  }
  return best;
}
function mRowFromScroll(gy, scroll, top, pitch) {
  gy = f(gy); top = f(top); pitch = f(pitch);
  if (pitch <= 0) return -1;
  const num = f(f(gy - top) - f(scroll));
  return Math.floor(f(f(num / pitch) + 0.5));
}
function mPauseTap(state, gx, gy, scaleCss) {
  gx = f(gx); gy = f(gy);
  if (!mPauseCaps(state)) return [H.MENU_CONFIRM];
  const ps = mPauseState(state);
  if (ps === 1) {
    if (gx < 140 || gx >= 365 || gy < 150) return [H.MENU_KEY, H.KEY_ESC];
    if (gx < 165 || gx >= 340) return [H.MENU_NONE];
    const row = mNearestRow(H.PAUSE_ROWS, gy, H.PAUSE_REACH);
    if (row < 0) return [H.MENU_NONE];
    const cursor = mPauseCursor(state);
    if (cursor < 0) return [H.MENU_NONE];
    const scale = scaleCss > 0 ? f(scaleCss) : 1;
    if (!mRowTapConfirms(row, cursor, f(f(H.PAUSE_PITCH) * scale))) {
      return [H.MENU_WALK, row, 0];
    }
    if (row === cursor) return [H.MENU_CONFIRM];
    return [H.MENU_WALK, row, 1];
  }
  if (ps === 2) {
    if (gx < 105 || gx >= 380) return [H.MENU_KEY, H.KEY_ESC];
    if (gx < 135 || gx >= 350) return [H.MENU_NONE];
    const scroll = mPauseOptionsScroll(state);
    const row = mRowFromScroll(gy, scroll, H.PAUSE_OPTIONS_TOP, H.PAUSE_OPTIONS_PITCH);
    if (row < 0) return [H.MENU_NONE];
    const cursor = mPauseOptionsCursor(state);
    if (cursor < 0) return [H.MENU_NONE];
    if (row !== cursor) return [H.MENU_WALK, row, 0];
    if (row === 0) return [H.MENU_CONFIRM];
    return [H.MENU_KEY, gx < 262 ? H.KEY_LEFT : H.KEY_RIGHT];
  }
  return [H.MENU_KEY, H.KEY_ESC];
}
function mOptionsScroll(state) {
  if (!mMenuCaps(state)) return 0;
  return (mMenuViewY(state) + 1080) | 0;
}
function mSaveTarget(gx, gy) {
  gx = f(gx); gy = f(gy);
  if (mInside(gx, gy, 110, 222, 250, 46)) return 3;
  if (gy < 25 || gy >= 215) return -1;
  if (gx >= 35 && gx < 160) return 0;
  if (gx >= 175 && gx < 305) return 1;
  if (gx >= 318 && gx < 445) return 2;
  return -1;
}
function mCharDifficultyTarget(gy) {
  const row = mRowFromScroll(gy, 0, H.CHAR_DIFF_TOP, H.CHAR_DIFF_PITCH);
  if (row < 0) return 0;
  return row > H.CHAR_DIFF_MAX ? H.CHAR_DIFF_MAX : row;
}
function mWalkKeyForMode(mode, cursor, target) {
  if (mode === H.WALK_SAVES) {
    if (cursor < 0 || target < 0 || cursor === target) return 0;
    if (target === 3) return H.KEY_DOWN;
    if (cursor === 3) return H.KEY_UP;
    return cursor < target ? H.KEY_RIGHT : H.KEY_LEFT;
  }
  return mWalkKeyFor(cursor, target, mode !== H.WALK_HORIZONTAL);
}
function mMenuTap(state, screen, gx, gy, scaleCss) {
  gx = f(gx); gy = f(gy);
  const scale = scaleCss > 0 ? f(scaleCss) : 1;
  const caps = mMenuCaps(state);
  switch (screen | 0) {
    case H.SCREEN_TITLE:
      return [H.MENU_CONFIRM];
    case H.SCREEN_SAVES: {
      if (mInside(gx, gy, 0, 200, 76, 70)) return [H.MENU_KEY, H.KEY_ESC];
      if (mInside(gx, gy, 392, 192, 88, 78)) return [H.MENU_CONFIRM];
      const target = mSaveTarget(gx, gy);
      if (target < 0) return [H.MENU_NONE];
      if (!caps) return [target === 3 ? H.MENU_NONE : H.MENU_CONFIRM];
      const cursor = mMenuSaveCursor(state);
      if (cursor < 0) return [H.MENU_NONE];
      if (cursor === target) return [H.MENU_CONFIRM];
      return [H.MENU_WALK, target, 1, H.WALK_SAVES];
    }
    case H.SCREEN_GAME: {
      if (mInside(gx, gy, 330, 150, 135, 60)) return [H.MENU_KEY, H.KEY_TAB];
      if (!mInside(gx, gy, 120, 40, 225, 175)) return [H.MENU_NONE];
      const row = mNearestRow(H.MAIN_ROWS, gy, H.MAIN_REACH);
      if (row < 0) return [H.MENU_NONE];
      if (!caps) return [H.MENU_CONFIRM];
      const cursor = mMenuGameCursor(state);
      if (cursor < 0) return [H.MENU_NONE];
      if (row === cursor) return [H.MENU_CONFIRM];
      const confirm = mRowTapConfirms(row, cursor, f(H.MAIN_PITCH * scale));
      return [H.MENU_WALK, row, confirm ? 1 : 0];
    }
    case H.SCREEN_OPTIONS: {
      if (gx < 120 || gx >= 365) return [H.MENU_NONE];
      const row = mRowFromScroll(gy, mOptionsScroll(state), H.OPTIONS_TOP, H.OPTIONS_PITCH);
      if (row < 0 || row > H.OPTIONS_MAX_ROW) return [H.MENU_NONE];
      if (!caps) return [H.MENU_CONFIRM];
      const cursor = mMenuOptionsCursor(state);
      if (cursor < 0) return [H.MENU_NONE];
      if (row !== cursor) return [H.MENU_WALK, row, 0];
      if (row === 0) return [H.MENU_CONFIRM];
      return [H.MENU_KEY, gx < H.OPTIONS_THRESHOLD ? H.KEY_LEFT : H.KEY_RIGHT];
    }
    case H.SCREEN_MODS: {
      if (gx >= 270 && gx < 415 && gy < 80) return [H.MENU_KEY, H.KEY_TAB];
      if (mInside(gx, gy, 70, 20, 250, 220)) return [H.MENU_CONFIRM];
      return [H.MENU_NONE];
    }
    case H.SCREEN_CHARACTER: {
      if (caps && mCharSeedEntry(state) !== 0) {
        if (gx >= 140 && gx < 320 && gy < 140) return [H.MENU_KEYBOARD];
        return [H.MENU_KEY, H.KEY_ESC];
      }
      if (mInside(gx, gy, 340, 30, 135, 75)) return [H.MENU_KEY, H.KEY_TAB];
      if (mInside(gx, gy, 350, 112, 130, 88)) {
        if (!caps) return [H.MENU_NONE];
        const target = mCharDifficultyTarget(gy);
        const cursor = mCharDifficulty(state);
        if (cursor < 0 || cursor === target) return [H.MENU_NONE];
        return [H.MENU_WALK, target, 0];
      }
      if (gx < 120 && gy >= 205) return [H.MENU_KEY, H.KEY_ESC];
      if (mInside(gx, gy, 205, 60, 70, 115)) return [H.MENU_CONFIRM];
      if (mInside(gx, gy, 120, 40, 85, 160)) return [H.MENU_KEY, H.KEY_LEFT];
      if (mInside(gx, gy, 275, 40, 75, 160)) return [H.MENU_KEY, H.KEY_RIGHT];
      return [H.MENU_NONE];
    }
    default:
      return [H.MENU_CONFIRM];
  }
}
class MirrorWalk {
  constructor(target, vertical, mode) {
    this.target = target;
    this.mode = mode !== undefined ? (mode | 0)
      : (vertical ? H.WALK_VERTICAL : H.WALK_HORIZONTAL);
    this.lastKey = 0;
    this.presses = 0;
    this.lastCursor = -1;
    this.waitFrame = 0;
    this.done = false;
    this.aborted = false;
  }
  step(cursor, frame) {
    if (this.done || this.aborted) return 0;
    if (cursor < 0 || this.target < 0) { this.aborted = true; return 0; }
    if (cursor === this.target) { this.done = true; return 0; }
    if (this.presses >= H.WALK_LIMIT) { this.aborted = true; return 0; }
    if (this.lastKey !== 0 && cursor === this.lastCursor && frame < this.waitFrame) return 0;
    const next = mWalkKeyForMode(this.mode, cursor, this.target);
    if (next === 0 || (this.lastKey !== 0 && mWalkOpposite(this.lastKey, next))) {
      this.aborted = true;
      return 0;
    }
    this.lastKey = next;
    this.lastCursor = cursor;
    this.presses++;
    this.waitFrame = frame + H.WALK_RETRY_FRAMES;
    return next;
  }
}
function mWalkDump(w) {
  return [w.done ? '1' : '0', w.aborted ? '1' : '0', w.presses, w.lastKey, w.lastCursor,
    w.waitFrame].join('|');
}

const MANIFEST_FIXTURE = {
  format: 'isaac-touch-hud-2',
  actives: {
    sheet: 'a.png', cell: 32,
    items: { 7: { at: [32, 0], max: 4 }, 9: { at: [0, 32], max: 12 } },
  },
  pocket: {
    sheet: 'p.png',
    cards: { 5: [8, 1, 16, 24, 8, 12, 6] },
    pills: { 1: [0, 0, 16, 24, 8, 12, 6] },
    fronts: { sheet: 'f.png', cards: { 5: [2, 2, 16, 24] } },
  },
  bombs: { sheet: 'b.png', bomb: [0, 0, 32, 32], goldenBomb: [32, 0, 32, 32] },
  marks: { sheet: 'm.png', pause: [0, 0, 52, 49], twin: [56, 0, 52, 49], back: [112, 0, 30, 36] },
  chargebar: {
    sheet: 'c.png', size: [16, 32], pivot: [8, 16], empty: [0, 0], full: [16, 0],
    overlay: { 4: [0, 32] },
  },
  font: { fnt: 'hud-font.fnt', png: 'hud-font_0.png' },
};
const MANIFEST_JSON = JSON.stringify(MANIFEST_FIXTURE);

function mIsMap(o) {
  return !!o && typeof o === 'object' && !Array.isArray(o);
}
function mIsStr(o) {
  return typeof o === 'string' && o.length > 0;
}
function mInts(o, minLen) {
  if (!Array.isArray(o) || o.length < minLen) return null;
  const out = [];
  for (const v of o) {
    if (typeof v !== 'number' || !Number.isFinite(v)) return null;
    out.push(Math.trunc(v));
  }
  return out;
}
function mFillFrames(src) {
  if (!mIsMap(src)) return null;
  const out = {};
  for (const k of Object.keys(src)) {
    const fv = mInts(src[k], 4);
    if (!fv) return null;
    out[k] = fv;
  }
  return out;
}
function mManifestParse(json) {
  let root;
  try { root = JSON.parse(json); } catch { return null; }
  if (!mIsMap(root)) return null;
  if (root.format !== 'isaac-touch-hud-2') return null;
  const actives = mIsMap(root.actives) ? root.actives : null;
  if (!actives || !mIsStr(actives.sheet)) return null;
  const cell = typeof actives.cell === 'number' ? Math.trunc(actives.cell) : -1;
  if (cell <= 0) return null;
  const items = mIsMap(actives.items) ? actives.items : null;
  if (!items || Object.keys(items).length === 0) return null;
  const activeAt = {}, activeMax = {};
  for (const k of Object.keys(items)) {
    const item = mIsMap(items[k]) ? items[k] : null;
    if (!item) return null;
    const at = mInts(item.at, 2);
    if (!at) return null;
    activeAt[k] = at;
    activeMax[k] = typeof item.max === 'number' ? Math.trunc(item.max) : 0;
  }
  const pocket = mIsMap(root.pocket) ? root.pocket : null;
  if (!pocket || !mIsStr(pocket.sheet)) return null;
  const pocketCards = mFillFrames(pocket.cards);
  const pocketPills = mFillFrames(pocket.pills);
  const fronts = mIsMap(pocket.fronts) ? pocket.fronts : null;
  if (!pocketCards || Object.keys(pocketCards).length === 0
      || !pocketPills || Object.keys(pocketPills).length === 0
      || !fronts || !mIsStr(fronts.sheet)) return null;
  const frontsCards = mFillFrames(fronts.cards);
  if (!frontsCards || Object.keys(frontsCards).length === 0) return null;
  const bombs = mIsMap(root.bombs) ? root.bombs : null;
  if (!bombs || !mIsStr(bombs.sheet)) return null;
  const bombCell = mInts(bombs.bomb, 4), goldenCell = mInts(bombs.goldenBomb, 4);
  if (!bombCell || !goldenCell) return null;
  const marks = mIsMap(root.marks) ? root.marks : null;
  if (!marks || !mIsStr(marks.sheet)) return null;
  const pauseCell = mInts(marks.pause, 4), twinCell = mInts(marks.twin, 4), backCell = mInts(marks.back, 4);
  if (!pauseCell || !twinCell || !backCell) return null;
  const bar = mIsMap(root.chargebar) ? root.chargebar : null;
  if (!bar || !mIsStr(bar.sheet)) return null;
  const size = mInts(bar.size, 2), pivot = mInts(bar.pivot, 2);
  const empty = mInts(bar.empty, 2), full = mInts(bar.full, 2);
  const overlay = mIsMap(bar.overlay) ? bar.overlay : null;
  if (!size || !pivot || !empty || !full || !overlay) return null;
  const overlays = {};
  for (const k of Object.keys(overlay)) {
    const cellv = mInts(overlay[k], 2);
    if (!cellv) return null;
    overlays[k] = cellv;
  }
  const font = mIsMap(root.font) ? root.font : null;
  if (!font || !mIsStr(font.fnt) || !mIsStr(font.png)) return null;
  return {
    activesSheet: actives.sheet, activeCell: cell, activeAt, activeMax,
    pocketSheet: pocket.sheet, pocketCards, pocketPills,
    frontsSheet: fronts.sheet, frontsCards,
    bombsSheet: bombs.sheet, bombCell, goldenBombCell: goldenCell,
    marksSheet: marks.sheet, pauseCell, twinCell, backCell,
    chargeSheet: bar.sheet, chargeSize: size, chargePivot: pivot,
    chargeEmpty: empty, chargeFull: full, chargeOverlays: overlays,
    fontFnt: font.fnt, fontPng: font.png,
  };
}
function mManifestSummary(json) {
  const m = mManifestParse(json);
  if (!m) return 'fallback';
  const at7 = m.activeAt['7'];
  const first4 = (a) => a.slice(0, 4).join(',');
  const ov4 = m.chargeOverlays['4'];
  return [
    'ok',
    'cell=' + m.activeCell,
    'act7=' + at7[0] + ',' + at7[1],
    'max7=' + m.activeMax['7'],
    'card5=' + first4(m.pocketCards['5']),
    'pill1=' + first4(m.pocketPills['1']),
    'front5=' + first4(m.frontsCards['5']),
    'bomb=' + first4(m.bombCell),
    'golden=' + first4(m.goldenBombCell),
    'pause=' + first4(m.pauseCell),
    'twin=' + first4(m.twinCell),
    'back=' + first4(m.backCell),
    'size=' + m.chargeSize.join(','),
    'empty=' + m.chargeEmpty.join(','),
    'full=' + m.chargeFull.join(','),
    'ov4=' + ov4[0] + ',' + ov4[1],
    'font=' + m.fontFnt + ',' + m.fontPng,
    'sheets=' + [m.activesSheet, m.pocketSheet, m.frontsSheet, m.bombsSheet,
      m.marksSheet, m.chargeSheet].join(','),
  ].join('|');
}

function mirrorConsts() {
  return [
    'STICK_RADIUS=' + fmt(M.STICK_RADIUS),
    'BASE_MARGIN=' + fmt(M.BASE_MARGIN),
    'RELAND_RADIUS=' + fmt(M.RELAND_RADIUS),
    'TAP_SLOP=' + fmt(M.TAP_SLOP),
    'HOLD_MS=' + M.HOLD_MS,
    'SWIPE_STEP=' + fmt(M.SWIPE_STEP),
    'FINGER=' + fmt(M.FINGER),
    'RELAND_MS=' + M.RELAND_MS,
    'FADE_MS=' + M.FADE_MS,
    'MOVE_SECTORS=' + M.MOVE_SECTORS,
    'FIRE_SECTORS=' + M.FIRE_SECTORS,
    'MOVE_ENTER=' + fmt(M.MOVE_ENTER),
    'MOVE_RELEASE=' + fmt(M.MOVE_RELEASE),
    'MOVE_HOLD_DEG=' + fmt(M.MOVE_HOLD_DEG),
    'FIRE_ENTER=' + fmt(M.FIRE_ENTER),
    'FIRE_RELEASE=' + fmt(M.FIRE_RELEASE),
    'FIRE_HOLD_DEG=' + fmt(M.FIRE_HOLD_DEG),
    'MOVE_KEYS=' + M.MOVE_KEYS.join(','),
    'FIRE_KEYS=' + M.FIRE_KEYS.join(','),
  ].join('|');
}

function menuSchemaMirror() {
  return [
    'WALK_LIMIT=' + H.WALK_LIMIT,
    'WALK_RETRY_FRAMES=' + H.WALK_RETRY_FRAMES,
    'CONFIRM_SETTLE_FRAMES=' + H.CONFIRM_SETTLE_FRAMES,
    'CURSOR_SETTLE_FRAMES=' + H.CURSOR_SETTLE_FRAMES,
    'TWO_FINGER_MS=' + H.TWO_FINGER_MS,
    'FRAME_MS=' + H.FRAME_MS,
    'PAUSE_PITCH=' + fmt(H.PAUSE_PITCH),
    'PAUSE_OPTIONS_TOP=' + fmt(H.PAUSE_OPTIONS_TOP),
    'PAUSE_OPTIONS_PITCH=' + fmt(H.PAUSE_OPTIONS_PITCH),
    'PAUSE_REACH=' + fmt(H.PAUSE_REACH),
    'KEY_SPACE=' + H.KEY_SPACE,
    'KEY_Q=' + H.KEY_Q,
    'KEY_CTRL=' + H.KEY_CTRL,
    'KEY_E=' + H.KEY_E,
    'KEY_TAB=' + H.KEY_TAB,
    'KEY_ESC=' + H.KEY_ESC,
    'KEY_UP=' + H.KEY_UP,
    'KEY_DOWN=' + H.KEY_DOWN,
    'KEY_LEFT=' + H.KEY_LEFT,
    'KEY_RIGHT=' + H.KEY_RIGHT,
    'KEY_ENTER=' + H.KEY_ENTER,
    'MENU_NONE=' + H.MENU_NONE,
    'MENU_KEY=' + H.MENU_KEY,
    'MENU_CONFIRM=' + H.MENU_CONFIRM,
    'MENU_WALK=' + H.MENU_WALK,
    'ST_MENU_VIEW_Y=' + H.ST_MENU_VIEW_Y,
    'ST_MENU_SAVE_CURSOR=' + H.ST_MENU_SAVE_CURSOR,
    'ST_MENU_GAME_CURSOR=' + H.ST_MENU_GAME_CURSOR,
    'ST_MENU_OPTIONS_CURSOR=' + H.ST_MENU_OPTIONS_CURSOR,
    'ST_CHAR_SEED_ENTRY=' + H.ST_CHAR_SEED_ENTRY,
    'ST_CHAR_DIFFICULTY=' + H.ST_CHAR_DIFFICULTY,
    'ST_CHAR_CURSOR=' + H.ST_CHAR_CURSOR,
    'ST_PAUSE_STATE=' + H.ST_PAUSE_STATE,
    'ST_PAUSE_CURSOR=' + H.ST_PAUSE_CURSOR,
    'ST_PAUSE_OPTIONS_CURSOR=' + H.ST_PAUSE_OPTIONS_CURSOR,
    'ST_PAUSE_OPTIONS_SCROLL=' + H.ST_PAUSE_OPTIONS_SCROLL,
    'CAP_PAUSE=' + H.CAP_PAUSE,
    'CAP_MENU=' + H.CAP_MENU,
    'MENU_KEYBOARD=' + H.MENU_KEYBOARD,
    'WALK_VERTICAL=' + H.WALK_VERTICAL,
    'WALK_HORIZONTAL=' + H.WALK_HORIZONTAL,
    'WALK_SAVES=' + H.WALK_SAVES,
    'SCREEN_TITLE=' + H.SCREEN_TITLE,
    'SCREEN_SAVES=' + H.SCREEN_SAVES,
    'SCREEN_GAME=' + H.SCREEN_GAME,
    'SCREEN_CHARACTER=' + H.SCREEN_CHARACTER,
    'SCREEN_CHALLENGES=' + H.SCREEN_CHALLENGES,
    'SCREEN_STATS=' + H.SCREEN_STATS,
    'SCREEN_OPTIONS=' + H.SCREEN_OPTIONS,
    'SCREEN_MODS=' + H.SCREEN_MODS,
    'SCREEN_ONLINE=' + H.SCREEN_ONLINE,
    'MAIN_PITCH=' + fmt(H.MAIN_PITCH),
    'MAIN_REACH=' + fmt(H.MAIN_REACH),
    'OPTIONS_TOP=' + fmt(H.OPTIONS_TOP),
    'OPTIONS_PITCH=' + fmt(H.OPTIONS_PITCH),
    'OPTIONS_THRESHOLD=' + fmt(H.OPTIONS_THRESHOLD),
    'OPTIONS_MAX_ROW=' + H.OPTIONS_MAX_ROW,
    'CHAR_DIFF_TOP=' + fmt(H.CHAR_DIFF_TOP),
    'CHAR_DIFF_PITCH=' + fmt(H.CHAR_DIFF_PITCH),
    'CHAR_DIFF_MAX=' + H.CHAR_DIFF_MAX,
  ].join('|');
}

class MirrorStick {
  constructor(fire) {
    this.fire = !!fire;
    this.active = false;
    this.baseX = 0;
    this.baseY = 0;
    this.vecX = 0;
    this.vecY = 0;
    this.sector = -1;
    this.lastBaseX = 0;
    this.lastBaseY = 0;
    this.lastLiftTime = M.MIN_LONG;
    this.fadeStart = M.MIN_LONG;
  }

  down(x, y, w, h, now) {
    x = f(x); y = f(y); w = f(w); h = f(h);
    if (this.fire && mCanReland(this.lastLiftTime, now, this.lastBaseX, this.lastBaseY, x, y)) {
      this.baseX = this.lastBaseX;
      this.baseY = this.lastBaseY;
    } else {
      this.baseX = mClampBaseX(x, w);
      this.baseY = mClampBaseY(y, h);
    }
    this.vecX = 0;
    this.vecY = 0;
    this.sector = -1;
    this.active = true;
    this.fadeStart = M.MIN_LONG;
  }

  move(x, y, w, h) {
    if (!this.active) return;
    x = f(x); y = f(y); w = f(w); h = f(h);
    let dx = f(x - this.baseX);
    let dy = f(y - this.baseY);
    const len = f(Math.hypot(dx, dy));
    if (len > M.STICK_RADIUS) {
      const over = f(len - M.STICK_RADIUS);
      this.baseX = mClampBaseX(f(this.baseX + f(f(dx / len) * over)), w);
      this.baseY = mClampBaseY(f(this.baseY + f(f(dy / len) * over)), h);
      dx = f(x - this.baseX);
      dy = f(y - this.baseY);
    }
    this.vecX = mClamp(f(dx / M.STICK_RADIUS));
    this.vecY = mClamp(f(dy / M.STICK_RADIUS));
    if (this.fire) {
      this.sector = mUpdateSector(this.sector, M.FIRE_SECTORS, M.FIRE_ENTER, M.FIRE_RELEASE,
        M.FIRE_HOLD_DEG, this.vecX, this.vecY);
    } else {
      this.sector = mUpdateSector(this.sector, M.MOVE_SECTORS, M.MOVE_ENTER, M.MOVE_RELEASE,
        M.MOVE_HOLD_DEG, this.vecX, this.vecY);
    }
  }

  up(now) {
    if (!this.active) return;
    this.active = false;
    this.vecX = 0;
    this.vecY = 0;
    this.sector = -1;
    this.lastBaseX = this.baseX;
    this.lastBaseY = this.baseY;
    this.lastLiftTime = now;
    this.fadeStart = now;
  }

  reset() {
    this.active = false;
    this.vecX = 0;
    this.vecY = 0;
    this.baseX = 0;
    this.baseY = 0;
    this.sector = -1;
    this.lastBaseX = 0;
    this.lastBaseY = 0;
    this.lastLiftTime = M.MIN_LONG;
    this.fadeStart = M.MIN_LONG;
  }

  fading(now) {
    return !this.active && mFadeAlpha(this.fadeStart, now) > 0;
  }

  alpha(now) {
    return this.active ? 1 : mFadeAlpha(this.fadeStart, now);
  }
}

function mirrorDump(stick, now) {
  return [
    stick.active ? '1' : '0',
    fmt(stick.baseX) + ',' + fmt(stick.baseY),
    fmt(stick.vecX) + ',' + fmt(stick.vecY),
    String(stick.sector),
    fmt(stick.lastBaseX) + ',' + fmt(stick.lastBaseY),
    stick.lastLiftTime === M.MIN_LONG ? 'MIN' : String(stick.lastLiftTime),
    fmt(stick.alpha(now)),
  ].join('|');
}

// ============================================================================
// FALLBACK JS MIRROR of the Steam Cloud menu model in TouchState.
// ============================================================================
function mCloudStatusGet(status, idx) {
  if (!status || idx < 0 || idx >= H.CLOUD_STATUS_LEN || idx >= status.length) return 0;
  return status[idx] | 0;
}
function mCloudChipRect() { return [152, 8, 70, 28]; }
function mCloudChipVisible(inRun) { return inRun === 0; }
function mCloudChipHit(gx, gy, inRun) {
  if (!mCloudChipVisible(inRun)) return false;
  return mInside(f(gx), f(gy), 148, 4, 78, 36);
}
function mCloudPanelRect() { return [90, 42, 300, 186]; }
function mCloudRowRect(row) {
  if (row < 0 || row >= H.CLOUD_ROWS) return [0, 0, 0, 0];
  return [98, 46 + row * 26, 284, 26];
}
function mCloudRowHit(row) {
  if (row < 0 || row >= H.CLOUD_ROWS) return [0, 0, 0, 0];
  return [94, 46 + row * 26, 292, 26];
}
function mCloudRowAt(gx, gy) {
  gx = f(gx); gy = f(gy);
  if (!mInside(gx, gy, 90, 42, 300, 186)) return -1;
  for (let row = 0; row < H.CLOUD_ROWS; row++) {
    const r = mCloudRowHit(row);
    if (mInside(gx, gy, r[0], r[1], r[2], r[3])) return row;
  }
  return -1;
}
function mCloudPromptRect() { return [130, 87, 220, 96]; }
function mCloudPromptOptionRect(choice) {
  if (choice < 0 || choice >= H.CLOUD_PROMPT_CHOICES) return [0, 0, 0, 0];
  return [138, 111 + choice * 22, 204, 22];
}
function mCloudPromptOptionAt(gx, gy) {
  gx = f(gx); gy = f(gy);
  if (!mInside(gx, gy, 130, 87, 220, 96)) return -1;
  for (let i = 0; i < H.CLOUD_PROMPT_CHOICES; i++) {
    const r = mCloudPromptOptionRect(i);
    if (mInside(gx, gy, r[0] - 4, r[1], r[2] + 8, r[3])) return i;
  }
  return -1;
}
function mCloudPromptResolveChoice(uiChoice) {
  if (uiChoice === H.CLOUD_PROMPT_KEEP_PHONE) return H.CLOUD_CHOICE_KEEP_LOCAL;
  if (uiChoice === H.CLOUD_PROMPT_KEEP_STEAM) return H.CLOUD_CHOICE_KEEP_REMOTE;
  return H.CLOUD_CHOICE_CANCEL;
}
function mCloudSelectOpens(holdMs, inRun) {
  return inRun === 0 && holdMs >= H.CLOUD_SELECT_HOLD_MS;
}
function mCloudStickFocusDir(y) {
  y = f(y);
  if (y <= -f(H.CLOUD_STICK_THRESHOLD)) return -1;
  if (y >= f(H.CLOUD_STICK_THRESHOLD)) return 1;
  return 0;
}
function mCloudStickAdjustDir(x) {
  x = f(x);
  if (x <= -f(H.CLOUD_STICK_THRESHOLD)) return -1;
  if (x >= f(H.CLOUD_STICK_THRESHOLD)) return 1;
  return 0;
}
function mCloudSyncEnabled(status) {
  return (mCloudStatusGet(status, H.CL_FLAGS) & H.CL_FLAG_SYNC) !== 0;
}
function mCloudPullPushEnabled(status) {
  const fl = mCloudStatusGet(status, H.CL_FLAGS);
  if ((fl & H.CL_FLAG_SYNC) === 0) return false;
  if ((fl & H.CL_FLAG_ENV_OFF) !== 0) return false;
  if ((fl & H.CL_FLAG_AUTH_PRESENT) === 0) return false;
  if ((fl & H.CL_FLAG_AUTH_VALID) === 0) return false;
  if ((fl & H.CL_FLAG_IN_RUN) !== 0) return false;
  if ((fl & H.CL_FLAG_BUSY) !== 0) return false;
  return true;
}
function mCloudRowEnabled(row, status) {
  switch (row) {
    case H.CLOUD_ROW_SYNC:
    case H.CLOUD_ROW_POLICY:
    case H.CLOUD_ROW_CLOSE:
      return true;
    case H.CLOUD_ROW_PULL:
    case H.CLOUD_ROW_PUSH:
      return mCloudPullPushEnabled(status);
    default:
      return false;
  }
}
function mCloudNextPolicy(policy, dir) {
  const p = (policy === H.CLOUD_POLICY_KEEP_LOCAL || policy === H.CLOUD_POLICY_KEEP_REMOTE)
    ? policy : H.CLOUD_POLICY_ASK;
  const step = dir < 0 ? -1 : 1;
  let next = p + step;
  if (next < 0) next += 3;
  if (next > 2) next -= 3;
  return next;
}
function mCloudGateReason(status) {
  const fl = mCloudStatusGet(status, H.CL_FLAGS);
  if ((fl & H.CL_FLAG_ENV_OFF) !== 0) return 'env disabled';
  if ((fl & H.CL_FLAG_IN_RUN) !== 0) return 'in run';
  if ((fl & H.CL_FLAG_BUSY) !== 0) return 'busy';
  if ((fl & H.CL_FLAG_SYNC) === 0) return 'sync off';
  if ((fl & H.CL_FLAG_AUTH_PRESENT) === 0) return 'no token';
  if ((fl & H.CL_FLAG_AUTH_VALID) === 0) return 'token invalid';
  return '';
}
function mCloudSyncText(status) {
  return mCloudSyncEnabled(status) ? 'Sync: ON' : 'Sync: OFF';
}
function mCloudPolicyText(policy) {
  switch (policy) {
    case H.CLOUD_POLICY_KEEP_LOCAL: return 'On conflict: Keep phone';
    case H.CLOUD_POLICY_KEEP_REMOTE: return 'On conflict: Keep Steam';
    default: return 'On conflict: Ask';
  }
}
function mCloudTokenText(flags) {
  if ((flags & (H.CL_FLAG_AUTH_PRESENT | H.CL_FLAG_AUTH_VALID))
      === (H.CL_FLAG_AUTH_PRESENT | H.CL_FLAG_AUTH_VALID)) return 'Token: present';
  if ((flags & H.CL_FLAG_AUTH_PRESENT) !== 0) return 'Token: invalid';
  return 'Token: not installed';
}
function mCloudErrorCategory(error) {
  switch (error) {
    case H.CLOUD_ERRCAT_NONE: return 'none';
    case H.CLOUD_ERRCAT_OFFLINE: return 'offline';
    case H.CLOUD_ERRCAT_TIMEOUT: return 'timeout';
    case H.CLOUD_ERRCAT_NO_TOKEN: return 'no_token';
    case H.CLOUD_ERRCAT_TOKEN_INVALID: return 'token_invalid';
    case H.CLOUD_ERRCAT_SYNC_DISABLED: return 'sync_disabled';
    case H.CLOUD_ERRCAT_ENV_DISABLED: return 'env_disabled';
    case H.CLOUD_ERRCAT_IN_RUN: return 'in_run';
    case H.CLOUD_ERRCAT_CONFLICT: return 'conflict';
    case H.CLOUD_ERRCAT_PARTIAL_FAILURE: return 'partial_failure';
    case H.CLOUD_ERRCAT_STATE_CORRUPT: return 'state_corrupt';
    case H.CLOUD_ERRCAT_SAVE_INVALID: return 'save_invalid';
    case H.CLOUD_ERRCAT_VERSION_MISMATCH: return 'version_mismatch';
    default: return 'unknown';
  }
}
function mCloudResultCategory(live, lastStatus, lastError) {
  if (live === H.CLOUD_LIVE_RUNNING) return 'running';
  if (live === H.CLOUD_LIVE_CONFLICT) return 'conflict';
  let s;
  switch (lastStatus) {
    case H.CLOUD_ST_NEVER: return 'never';
    case H.CLOUD_ST_SYNCED: s = 'synced'; break;
    case H.CLOUD_ST_PARTIAL: s = 'partial'; break;
    case H.CLOUD_ST_CONFLICT: s = 'conflict'; break;
    case H.CLOUD_ST_DEFERRED: s = 'deferred'; break;
    case H.CLOUD_ST_DISABLED: s = 'disabled'; break;
    case H.CLOUD_ST_FAILED: s = 'failed'; break;
    default: return 'failed';
  }
  if (lastError === H.CLOUD_ERRCAT_NONE || lastStatus === H.CLOUD_ST_SYNCED) return s;
  return s + '/' + mCloudErrorCategory(lastError);
}
function mCloudClampCount(v) {
  if (v < 0) return 0;
  return v > 9999 ? 9999 : v;
}
function mCloudStatusSummary(status, timeText) {
  const live = mCloudStatusGet(status, H.CL_LIVE);
  const last = mCloudStatusGet(status, H.CL_LAST_STATUS);
  const err = mCloudStatusGet(status, H.CL_LAST_ERROR);
  const epoch = mCloudStatusGet(status, H.CL_LAST_EPOCH);
  const pulled = mCloudClampCount(mCloudStatusGet(status, H.CL_LAST_PULLED));
  const pushed = mCloudClampCount(mCloudStatusGet(status, H.CL_LAST_PUSHED));
  const backups = mCloudClampCount(mCloudStatusGet(status, H.CL_LAST_BACKUPS));
  let out = 'Last: ' + mCloudResultCategory(live, last, err);
  if (epoch > 0 && timeText && timeText.length > 0) out += ', ' + timeText;
  out += ', pulled ' + pulled + ', pushed ' + pushed + ', backups ' + backups;
  return out;
}
function mCloudRowText(row, status, timeText) {
  switch (row) {
    case H.CLOUD_ROW_SYNC: return mCloudSyncText(status);
    case H.CLOUD_ROW_PULL: return 'Pull now';
    case H.CLOUD_ROW_PUSH: return 'Push now';
    case H.CLOUD_ROW_POLICY: return mCloudPolicyText(mCloudStatusGet(status, H.CL_POLICY));
    case H.CLOUD_ROW_TOKEN: return mCloudTokenText(mCloudStatusGet(status, H.CL_FLAGS));
    case H.CLOUD_ROW_LAST: return mCloudStatusSummary(status, timeText);
    case H.CLOUD_ROW_CLOSE: return 'Close';
    default: return '';
  }
}
function mCloudFormatEpoch(epoch) {
  if (epoch <= 0) return '';
  const d = new Date(epoch * 1000);
  const pad = (n) => String(n).padStart(2, '0');
  return d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate())
    + ' ' + pad(d.getHours()) + ':' + pad(d.getMinutes());
}
function mCloudRowAction(row, status) {
  switch (row) {
    case H.CLOUD_ROW_SYNC:
      return [H.CLOUD_ACT_SET_ENABLED, mCloudSyncEnabled(status) ? 0 : 1];
    case H.CLOUD_ROW_PULL:
      return mCloudPullPushEnabled(status) ? [H.CLOUD_ACT_PULL] : [H.CLOUD_ACT_NONE];
    case H.CLOUD_ROW_PUSH:
      return mCloudPullPushEnabled(status) ? [H.CLOUD_ACT_PUSH] : [H.CLOUD_ACT_NONE];
    case H.CLOUD_ROW_POLICY:
      return [H.CLOUD_ACT_SET_POLICY,
        mCloudNextPolicy(mCloudStatusGet(status, H.CL_POLICY), 1)];
    case H.CLOUD_ROW_CLOSE:
      return [H.CLOUD_ACT_CLOSE];
    default:
      return [H.CLOUD_ACT_NONE];
  }
}

class MirrorCloudMenu {
  constructor() {
    this.open = false;
    this.focus = H.CLOUD_ROW_SYNC;
    this.promptId = 0;
    this.promptChoice = H.CLOUD_PROMPT_CANCEL;
    this.promptLocal = 0;
    this.promptRemote = 0;
    this.lastResolvedPromptId = 0;
  }
  modal() { return this.open && this.promptId > 0; }
  openMenu() {
    this.open = true;
    this.focus = H.CLOUD_ROW_SYNC;
  }
  syncPrompt(status) {
    if (!this.open) { this.promptId = 0; return; }
    const id = mCloudStatusGet(status, H.CL_PROMPT_ID);
    if (id <= 0) {
      this.promptId = 0;
      this.lastResolvedPromptId = 0;
      return;
    }
    if (id === this.lastResolvedPromptId) return;
    if (id !== this.promptId) {
      this.promptId = id;
      this.promptChoice = H.CLOUD_PROMPT_CANCEL;
      this.promptLocal = mCloudStatusGet(status, H.CL_PROMPT_LOCAL_MTIME);
      this.promptRemote = mCloudStatusGet(status, H.CL_PROMPT_REMOTE_MTIME);
    }
  }
  ensureFocus(status) {
    if (mCloudRowEnabled(this.focus, status)) return;
    for (let step = 0; step < H.CLOUD_ROWS; step++) {
      const row = (this.focus + step) % H.CLOUD_ROWS;
      if (mCloudRowEnabled(row, status)) { this.focus = row; return; }
    }
    this.focus = H.CLOUD_ROW_SYNC;
  }
  moveFocus(dir, status) {
    if (!this.open || this.modal()) return this.focus;
    const step = dir < 0 ? -1 : 1;
    for (let n = 1; n <= H.CLOUD_ROWS; n++) {
      let row = this.focus + step * n;
      while (row < 0) row += H.CLOUD_ROWS;
      while (row >= H.CLOUD_ROWS) row -= H.CLOUD_ROWS;
      if (mCloudRowEnabled(row, status)) { this.focus = row; return this.focus; }
    }
    return this.focus;
  }
  activateRow(row, status) {
    if (!this.open || this.modal()) return [H.CLOUD_ACT_NONE];
    if (row < 0 || row >= H.CLOUD_ROWS) return [H.CLOUD_ACT_NONE];
    if (!mCloudRowEnabled(row, status)) return [H.CLOUD_ACT_NONE];
    this.focus = row;
    if (row === H.CLOUD_ROW_CLOSE) {
      this.open = false;
      this.focus = H.CLOUD_ROW_SYNC;
      return [H.CLOUD_ACT_CLOSE];
    }
    return mCloudRowAction(row, status);
  }
  adjustFocused(dir, status) {
    if (!this.open || this.modal()) return [H.CLOUD_ACT_NONE];
    this.ensureFocus(status);
    if (!mCloudRowEnabled(this.focus, status)) return [H.CLOUD_ACT_NONE];
    if (this.focus === H.CLOUD_ROW_SYNC) return mCloudRowAction(this.focus, status);
    if (this.focus === H.CLOUD_ROW_POLICY) {
      return [H.CLOUD_ACT_SET_POLICY,
        mCloudNextPolicy(mCloudStatusGet(status, H.CL_POLICY), dir)];
    }
    return [H.CLOUD_ACT_NONE];
  }
  tap(gx, gy, status) {
    if (!this.open) return [H.CLOUD_ACT_NONE];
    if (this.modal()) {
      const opt = mCloudPromptOptionAt(gx, gy);
      if (opt < 0) return [H.CLOUD_ACT_NONE];
      this.promptChoice = opt;
      if (opt === H.CLOUD_PROMPT_CANCEL) return this.promptCancel();
      return this.promptConfirm();
    }
    const row = mCloudRowAt(gx, gy);
    if (row < 0) return [H.CLOUD_ACT_NONE];
    return this.activateRow(row, status);
  }
  promptMove(dir) {
    if (!this.modal()) return this.promptChoice;
    const step = dir < 0 ? -1 : 1;
    this.promptChoice = (this.promptChoice + step + H.CLOUD_PROMPT_CHOICES)
      % H.CLOUD_PROMPT_CHOICES;
    return this.promptChoice;
  }
  promptConfirm() {
    if (!this.modal()) return [H.CLOUD_ACT_NONE];
    const id = this.promptId;
    const choice = mCloudPromptResolveChoice(this.promptChoice);
    this.lastResolvedPromptId = id;
    this.promptId = 0;
    return [H.CLOUD_ACT_RESOLVE, id, choice];
  }
  promptCancel() {
    if (!this.modal()) return [H.CLOUD_ACT_NONE];
    const id = this.promptId;
    this.lastResolvedPromptId = id;
    this.promptId = 0;
    return [H.CLOUD_ACT_RESOLVE, id, H.CLOUD_CHOICE_CANCEL];
  }
  forceClose() {
    const act = this.modal() ? this.promptCancel() : [H.CLOUD_ACT_NONE];
    this.open = false;
    this.focus = H.CLOUD_ROW_SYNC;
    this.promptId = 0;
    this.promptChoice = H.CLOUD_PROMPT_CANCEL;
    return act;
  }
  dump() {
    return (this.open ? '1' : '0') + '|' + this.focus + '|' + this.promptId + '|'
      + this.promptChoice + '|' + this.lastResolvedPromptId + '|'
      + this.promptLocal + '|' + this.promptRemote;
  }
}

// Records every probe so the JAVA branch can execute the exact same operations
// against the compiled Java TouchState and compare results probe-by-probe.
class Recorder {
  constructor() {
    this.cmds = [];
    this.expectedResults = [];
    this.sticks = new Map();
    this.walks = new Map();
    this.menus = new Map();
  }

  _add(cmd, rendered) {
    this.cmds.push(cmd);
    this.expectedResults.push(String(rendered));
    return rendered;
  }

  _num(v) { return String(v); }
  _time(v) { return v === M.MIN_LONG ? 'MIN' : String(v); }

  consts() {
    return this._add('consts', mirrorConsts());
  }

  sector(latched, sectors, enter, release, hold, x, y) {
    const r = mUpdateSector(latched, sectors, enter, release, hold, x, y);
    this._add(['sector', latched, sectors, this._num(enter), this._num(release),
      this._num(hold), this._num(x), this._num(y)].join('\t'), String(r));
    return r;
  }

  moveMask(s) {
    const r = mMoveMask(s);
    this._add(['moveMask', s].join('\t'), String(r));
    return r;
  }

  fireMask(s) {
    const r = mFireMask(s);
    this._add(['fireMask', s].join('\t'), String(r));
    return r;
  }

  clamp(v) {
    const r = mClamp(v);
    this._add(['clamp', this._num(v)].join('\t'), fmt(r));
    return r;
  }

  clampRange(v, lo, hi) {
    const r = mClampRange(v, lo, hi);
    this._add(['clampRange', this._num(v), this._num(lo), this._num(hi)].join('\t'), fmt(r));
    return r;
  }

  clampBaseX(x, w) {
    const r = mClampBaseX(x, w);
    this._add(['clampBaseX', this._num(x), this._num(w)].join('\t'), fmt(r));
    return r;
  }

  clampBaseY(y, h) {
    const r = mClampBaseY(y, h);
    this._add(['clampBaseY', this._num(y), this._num(h)].join('\t'), fmt(r));
    return r;
  }

  fade(start, now) {
    const r = mFadeAlpha(start, now);
    this._add(['fade', this._time(start), now].join('\t'), fmt(r));
    return r;
  }

  reland(lastTime, now, lastX, lastY, x, y) {
    const r = mCanReland(lastTime, now, lastX, lastY, x, y);
    this._add(['reland', this._time(lastTime), now, this._num(lastX), this._num(lastY),
      this._num(x), this._num(y)].join('\t'), r ? '1' : '0');
    return r ? 1 : 0;
  }

  tap(durationMs, moved, swiped, held) {
    const r = mIsTap(durationMs, !!moved, !!swiped, !!held);
    this._add(['tap', durationMs, moved ? '1' : '0', swiped ? '1' : '0', held ? '1' : '0'].join('\t'),
      r ? '1' : '0');
    return r ? 1 : 0;
  }

  swipe(dx, dy) {
    const r = mSwipeDirection(dx, dy);
    this._add(['swipe', this._num(dx), this._num(dy)].join('\t'), String(r));
    return r;
  }

  moved(dx, dy) {
    const r = mMovedBeyondSlop(dx, dy);
    this._add(['moved', this._num(dx), this._num(dy)].join('\t'), r ? '1' : '0');
    return r ? 1 : 0;
  }

  stick(key, fire) {
    this.sticks.set(key, new MirrorStick(fire));
    this._add(['stick', key, fire ? '1' : '0'].join('\t'), 'ok');
  }

  down(key, x, y, w, h, now) {
    this.sticks.get(key).down(x, y, w, h, now);
    this._add(['down', key, this._num(x), this._num(y), this._num(w), this._num(h), now].join('\t'), 'ok');
  }

  moveStick(key, x, y, w, h) {
    this.sticks.get(key).move(x, y, w, h);
    this._add(['move', key, this._num(x), this._num(y), this._num(w), this._num(h)].join('\t'), 'ok');
  }

  up(key, now) {
    this.sticks.get(key).up(now);
    this._add(['up', key, now].join('\t'), 'ok');
  }

  dump(key, now) {
    const r = mirrorDump(this.sticks.get(key), now);
    this._add(['dump', key, now].join('\t'), r);
    return r;
  }

  _stateCmd(op, state, extra) {
    return [op, ...(extra || []), state.join(',')].join('\t');
  }

  schema() { return this._add('schema', schemaConstsMirror()); }

  hudLayout(o) {
    const r = mHudLayout(o);
    return this._add(['hudlayout', this._num(o)].join('\t'), r.map(fmt).join(','));
  }

  markGrow(w, h, scale) {
    const r = mMarkGrow(w, h, scale);
    this._add(['markgrow', this._num(w), this._num(h), this._num(scale)].join('\t'), fmt(r));
    return r;
  }

  twinRole(state) {
    const r = mTwinRole(state);
    this._add(this._stateCmd('twinrole', state), String(r));
    return r;
  }
  esauIndex(state) {
    const r = mEsauIndex(state);
    this._add(this._stateCmd('esauindex', state), String(r));
    return r;
  }
  hudOffset(state) {
    const r = mHudOffset(state);
    this._add(this._stateCmd('hudoffset', state), fmt(r));
    return r;
  }
  betterTwins(state) {
    const r = mBetterTwins(state) ? 1 : 0;
    this._add(this._stateCmd('bettertwins', state), r ? '1' : '0');
    return r;
  }
  activeFlags(state, p, slot) {
    const r = (mActiveSpecial(state, p, slot) ? '1' : '0') + ','
      + (mActiveTimed(state, p, slot) ? '1' : '0');
    return this._add(['activeflags', p, slot, state.join(',')].join('\t'), r);
  }
  hudHit(state, gx, gy, scale) {
    const r = mHudHit(state, gx, gy, scale);
    this._add(['hudhit', this._num(gx), this._num(gy), this._num(scale),
      state.join(',')].join('\t'), String(r));
    return r;
  }
  planBar(state) {
    const flat = mBarPlan(state);
    const entries = [];
    for (let i = 0; i + 3 < flat.length; i += 4) {
      entries.push([flat[i], flat[i + 1], flat[i + 2], flat[i + 3]].join(','));
    }
    return this._add(this._stateCmd('plan', state), entries.length ? entries.join(';') : 'NONE');
  }
  barHit(state, gx, gy, scale) {
    const r = mBarHit(state, gx, gy, scale);
    const out = r ? r.join(',') : 'NONE';
    return this._add(['barhit', this._num(gx), this._num(gy), this._num(scale),
      state.join(',')].join('\t'), out);
  }
  barHot(kind) {
    const r = mBarHot(kind);
    this._add(['barhot', kind].join('\t'), String(r));
    return r;
  }
  chargeFraction(charge, max) {
    const r = mChargeFraction(charge, max);
    this._add(['chargefrac', charge, max].join('\t'), fmt(r));
    return r;
  }
  chargeFill(frac) {
    const r = mChargeFill(frac);
    this._add(['chargefill', this._num(frac)].join('\t'), String(r));
    return r;
  }
  chargeOverlay(max, timed) {
    const r = mChargeOverlayCell(max, timed);
    return this._add(['chargeoverlay', max, timed ? '1' : '0'].join('\t'),
      r ? r.join(',') : 'NONE');
  }
  chargeShown(charge, max, special) {
    const r = mChargeShown(charge, max, special) ? 1 : 0;
    this._add(['chargeshown', charge, max, special ? '1' : '0'].join('\t'), r ? '1' : '0');
    return r;
  }
  twinAction(better, esau, action) {
    const r = mTwinAction(better, esau, action);
    return this._add(['twinaction', better ? '1' : '0', esau ? '1' : '0', action].join('\t'),
      r.join(','));
  }
  bombText(bombs) {
    const r = mBombCountText(bombs);
    return this._add(['bombtext', bombs].join('\t'), r);
  }
  hotConverts(hot, role) {
    const r = mHotConverts(hot, role) ? 1 : 0;
    this._add(['hotconverts', hot, role].join('\t'), r ? '1' : '0');
    return r;
  }
  hotDownAction(kind, who, twinPair, betterTwins, twinRole) {
    const r = mHotDownAction(kind, who, twinPair, betterTwins, twinRole);
    return this._add(['hotdownaction', kind, who, twinPair ? '1' : '0',
      betterTwins ? '1' : '0', twinRole].join('\t'), r.join(','));
  }
  hotTapAction(kind, who, twinPair, betterTwins, twinRole) {
    const r = mHotTapAction(kind, who, twinPair, betterTwins, twinRole);
    return this._add(['hottapaction', kind, who, twinPair ? '1' : '0',
      betterTwins ? '1' : '0', twinRole].join('\t'), r ? r.join(',') : 'NONE');
  }
  hotHoldKey(kind) {
    const r = mHotHoldKey(kind);
    this._add(['hotholdkey', kind].join('\t'), String(r));
    return r;
  }
  padVisible(button, padOn, inRun) {
    const r = mPadVisible(button, padOn, inRun) ? 1 : 0;
    this._add(['padvisible', button, padOn ? '1' : '0', inRun ? '1' : '0'].join('\t'), r ? '1' : '0');
    return r;
  }
  padButtons(padOn, inRun) {
    const r = mPadButtons(padOn, inRun);
    this._add(['padbuttons', padOn ? '1' : '0', inRun ? '1' : '0'].join('\t'), String(r));
    return r;
  }
  padBit(button) {
    const r = mPadBit(button);
    this._add(['padbit', button].join('\t'), String(r));
    return r;
  }
  padKey(button) {
    const r = mPadKey(button);
    this._add(['padkey', button].join('\t'), String(r));
    return r;
  }
  padRect(button) {
    const r = mPadRect(button);
    return this._add(['padrect', button].join('\t'), r.map(fmt).join(','));
  }
  padHit(gx, gy, padOn, inRun) {
    const r = mPadHit(gx, gy, padOn, inRun);
    this._add(['padhit', this._num(gx), this._num(gy), padOn ? '1' : '0',
      inRun ? '1' : '0'].join('\t'), String(r));
    return r;
  }
  padToggleRect() {
    const r = mPadToggleRect();
    return this._add('padtogglerect', r.map(fmt).join(','));
  }
  padToggleHit(gx, gy) {
    const r = mPadToggleHit(gx, gy) ? 1 : 0;
    this._add(['padtogglehit', this._num(gx), this._num(gy)].join('\t'), r ? '1' : '0');
    return r;
  }
  toggledPadVisible(current) {
    const r = mToggledPadVisible(current) ? 1 : 0;
    this._add(['toggledpadvisible', current ? '1' : '0'].join('\t'), r ? '1' : '0');
    return r;
  }
  triggerAxis(v) {
    const r = mTriggerAxis(v);
    this._add(['triggeraxis', this._num(v)].join('\t'), String(r));
    return r;
  }
  triggerCombine(heldKey, axisValue) {
    const r = mTriggerCombine(heldKey, axisValue);
    this._add(['triggercombine', heldKey, this._num(axisValue)].join('\t'), String(r));
    return r;
  }
  hatBits(hx, hy) {
    const r = mHatBits(hx, hy);
    this._add(['hatbits', this._num(hx), this._num(hy)].join('\t'), String(r));
    return r;
  }
  stickKeyBits(fire, sector) {
    const r = mStickKeyBits(!!fire, sector);
    this._add(['stickkeybits', fire ? '1' : '0', sector].join('\t'), String(r));
    return r;
  }
  sourceRect(atX, atY, cell) {
    const r = mSourceRect(atX, atY, cell);
    return this._add(['atlasrect', atX, atY, cell].join('\t'),
      r ? r.join(',') : 'NONE');
  }
  backShown(state) {
    const r = mBackShown(state) ? 1 : 0;
    this._add(this._stateCmd('backshown', state), r ? '1' : '0');
    return r;
  }
  backLayout(scale, srcW, srcH) {
    const r = mBackLayout(scale, srcW, srcH);
    return this._add(['backlayout', this._num(scale), this._num(srcW), this._num(srcH)].join('\t'),
      r.map(fmt).join(','));
  }
  backHit(gx, gy, scale, srcW, srcH) {
    const r = mBackHit(gx, gy, scale, srcW, srcH) ? 1 : 0;
    this._add(['backhit', this._num(gx), this._num(gy), this._num(scale),
      this._num(srcW), this._num(srcH)].join('\t'), r ? '1' : '0');
    return r;
  }
  manifest(json) {
    return this._add(['manifest', json].join('\t'), mManifestSummary(json));
  }
  menuSchema() {
    return this._add('menuschema', menuSchemaMirror());
  }
  readField(name, state) {
    const r = mReadField(name, state);
    this._add(['readfield', name, state.join(',')].join('\t'), String(r));
    return r;
  }
  viewSettled(state, lastViewY) {
    const r = mViewSettled(state, lastViewY) ? 1 : 0;
    this._add(['viewsettled', lastViewY, state.join(',')].join('\t'), r ? '1' : '0');
    return r;
  }
  pageKey(inRun, screen, pauseState) {
    const r = mPageKey(inRun, screen, pauseState);
    this._add(['pagekey', inRun ? '1' : '0', screen, pauseState].join('\t'), String(r));
    return r;
  }
  rowConfirm(target, cursor, pitch) {
    const r = mRowTapConfirms(target, cursor, pitch) ? 1 : 0;
    this._add(['rowconfirm', target, cursor, this._num(pitch)].join('\t'), r ? '1' : '0');
    return r;
  }
  walkKey(cursor, target, vertical) {
    const r = mWalkKeyFor(cursor, target, vertical);
    this._add(['walkkey', cursor, target, vertical ? '1' : '0'].join('\t'), String(r));
    return r;
  }
  walkOpposite(a, b) {
    const r = mWalkOpposite(a, b) ? 1 : 0;
    this._add(['walkopposite', a, b].join('\t'), r ? '1' : '0');
    return r;
  }
  swipeKeyLogical(dir) {
    const r = mSwipeKeyLogical(dir);
    this._add(['swipekeylogical', dir].join('\t'), String(r));
    return r;
  }
  twoFingerTap(durationMs, moved, swiped) {
    const r = mTwoFingerTap(durationMs, moved, swiped) ? 1 : 0;
    this._add(['twofingertap', durationMs, moved ? '1' : '0', swiped ? '1' : '0'].join('\t'),
      r ? '1' : '0');
    return r;
  }
  confirmReady(paperFrames, cursorFrames) {
    const r = mConfirmReady(paperFrames, cursorFrames) ? 1 : 0;
    this._add(['confirmready', paperFrames, cursorFrames].join('\t'), r ? '1' : '0');
    return r;
  }
  backRelease(state, gx, gy, scale, srcW, srcH) {
    const r = mBackReleaseFires(state, gx, gy, scale, srcW, srcH) ? 1 : 0;
    this._add(['backrelease', this._num(gx), this._num(gy), this._num(scale),
      this._num(srcW), this._num(srcH), state.join(',')].join('\t'), r ? '1' : '0');
    return r;
  }
  pauseTap(state, gx, gy, scale) {
    const r = mPauseTap(state, gx, gy, scale);
    this._add(['pausetap', this._num(gx), this._num(gy), this._num(scale),
      state.join(',')].join('\t'), r.join(','));
    return r;
  }
  menuTap(state, screen, gx, gy, scale) {
    const r = mMenuTap(state, screen, gx, gy, scale);
    this._add(['menutap', screen, this._num(gx), this._num(gy), this._num(scale),
      state.join(',')].join('\t'), r.join(','));
    return r;
  }
  walkNew(key, target, vertical) {
    this.walks.set(key, new MirrorWalk(target, vertical));
    this._add(['walknew', key, target, vertical ? '1' : '0'].join('\t'), 'ok');
  }
  walkNewMode(key, target, mode) {
    this.walks.set(key, new MirrorWalk(target, false, mode));
    this._add(['walknewmode', key, target, mode].join('\t'), 'ok');
  }
  walkStep(key, cursor, frame) {
    const r = this.walks.get(key).step(cursor, frame);
    this._add(['walkstep', key, cursor, frame].join('\t'), String(r));
    return r;
  }
  walkDump(key) {
    const r = mWalkDump(this.walks.get(key));
    this._add(['walkdump', key].join('\t'), r);
    return r;
  }

  // ---- Steam Cloud menu mirror probes ----
  cloudChipRect() {
    return this._add('cloudchiprect', mCloudChipRect().map(fmt).join(','));
  }
  cloudChipVisible(inRun) {
    const r = mCloudChipVisible(inRun) ? 1 : 0;
    this._add(['cloudchipvisible', inRun].join('\t'), r ? '1' : '0');
    return r;
  }
  cloudChipHit(gx, gy, inRun) {
    const r = mCloudChipHit(gx, gy, inRun) ? 1 : 0;
    this._add(['cloudchiphit', this._num(gx), this._num(gy), inRun].join('\t'),
      r ? '1' : '0');
    return r;
  }
  cloudPanelRect() {
    return this._add('cloudpanelrect', mCloudPanelRect().map(fmt).join(','));
  }
  cloudRowRect(row) {
    return this._add(['cloudrowrect', row].join('\t'),
      mCloudRowRect(row).map(fmt).join(','));
  }
  cloudRowHit(row) {
    return this._add(['cloudrowhit', row].join('\t'),
      mCloudRowHit(row).map(fmt).join(','));
  }
  cloudRowAt(gx, gy) {
    const r = mCloudRowAt(gx, gy);
    this._add(['cloudrowat', this._num(gx), this._num(gy)].join('\t'), String(r));
    return r;
  }
  cloudPromptRect() {
    return this._add('cloudpromptrect', mCloudPromptRect().map(fmt).join(','));
  }
  cloudPromptOptionRect(choice) {
    return this._add(['cloudpromptoptrect', choice].join('\t'),
      mCloudPromptOptionRect(choice).map(fmt).join(','));
  }
  cloudPromptOptionAt(gx, gy) {
    const r = mCloudPromptOptionAt(gx, gy);
    this._add(['cloudpromptoptat', this._num(gx), this._num(gy)].join('\t'), String(r));
    return r;
  }
  cloudPromptResolve(uiChoice) {
    const r = mCloudPromptResolveChoice(uiChoice);
    this._add(['cloudpromptresolve', uiChoice].join('\t'), String(r));
    return r;
  }
  cloudSelectOpens(holdMs, inRun) {
    const r = mCloudSelectOpens(holdMs, inRun) ? 1 : 0;
    this._add(['cloudselectopens', holdMs, inRun].join('\t'), r ? '1' : '0');
    return r;
  }
  cloudStickFocus(y) {
    const r = mCloudStickFocusDir(y);
    this._add(['cloudstickfocus', this._num(y)].join('\t'), String(r));
    return r;
  }
  cloudStickAdjust(x) {
    const r = mCloudStickAdjustDir(x);
    this._add(['cloudstickadjust', this._num(x)].join('\t'), String(r));
    return r;
  }
  cloudRowEnabled(row, status) {
    const r = mCloudRowEnabled(row, status) ? 1 : 0;
    this._add(['cloudrowenabled', row, status.join(',')].join('\t'), r ? '1' : '0');
    return r;
  }
  cloudNextPolicy(policy, dir) {
    const r = mCloudNextPolicy(policy, dir);
    this._add(['cloudnextpolicy', policy, dir].join('\t'), String(r));
    return r;
  }
  cloudGate(status) {
    const r = mCloudGateReason(status);
    this._add(['cloudgate', status.join(',')].join('\t'), r);
    return r;
  }
  cloudSyncText(status) {
    const r = mCloudSyncText(status);
    this._add(['cloudsynctext', status.join(',')].join('\t'), r);
    return r;
  }
  cloudPolicyText(policy) {
    const r = mCloudPolicyText(policy);
    this._add(['cloudpolicytext', policy].join('\t'), r);
    return r;
  }
  cloudTokenText(flags) {
    const r = mCloudTokenText(flags);
    this._add(['cloudtokentext', flags].join('\t'), r);
    return r;
  }
  cloudErrorCat(error) {
    const r = mCloudErrorCategory(error);
    this._add(['clouderrorcat', error].join('\t'), r);
    return r;
  }
  cloudResultCat(live, last, err) {
    const r = mCloudResultCategory(live, last, err);
    this._add(['cloudresultcat', live, last, err].join('\t'), r);
    return r;
  }
  cloudStatusSummary(status, timeText) {
    const r = mCloudStatusSummary(status, timeText);
    this._add(['cloudstatussummary', status.join(','), timeText].join('\t'), r);
    return r;
  }
  cloudRowText(row, status, timeText) {
    const r = mCloudRowText(row, status, timeText);
    this._add(['cloudrowtext', row, status.join(','), timeText].join('\t'), r);
    return r;
  }
  cloudFormatEpoch(epoch) {
    const r = mCloudFormatEpoch(epoch);
    this._add(['cloudformat', epoch].join('\t'), r);
    return r;
  }
  cloudNew(key) {
    this.menus.set(key, new MirrorCloudMenu());
    this._add(['cloudnew', key].join('\t'), 'ok');
  }
  _cloudMenu(key) {
    const m = this.menus.get(key);
    if (!m) throw new Error(`no cloud menu ${key}`);
    return m;
  }
  cloudOpen(key, status) {
    const m = this._cloudMenu(key);
    m.openMenu();
    m.syncPrompt(status);
    const r = m.dump();
    this._add(['cloudopen', key, status.join(',')].join('\t'), r);
    return r;
  }
  cloudSyncPrompt(key, status) {
    const m = this._cloudMenu(key);
    m.syncPrompt(status);
    const r = m.dump();
    this._add(['cloudsync', key, status.join(',')].join('\t'), r);
    return r;
  }
  cloudFocus(key, dir, status) {
    const m = this._cloudMenu(key);
    const r = m.moveFocus(dir, status);
    this._add(['cloudfocus', key, dir, status.join(',')].join('\t'), String(r));
    return r;
  }
  cloudEnsureFocus(key, status) {
    const m = this._cloudMenu(key);
    m.ensureFocus(status);
    const r = m.focus;
    this._add(['cloudensure', key, status.join(',')].join('\t'), String(r));
    return r;
  }
  cloudActivate(key, row, status) {
    const m = this._cloudMenu(key);
    const r = m.activateRow(row, status);
    this._add(['cloudactivate', key, row, status.join(',')].join('\t'), r.join(','));
    return r;
  }
  cloudAdjust(key, dir, status) {
    const m = this._cloudMenu(key);
    const r = m.adjustFocused(dir, status);
    this._add(['cloudadjust', key, dir, status.join(',')].join('\t'), r.join(','));
    return r;
  }
  cloudTap(key, gx, gy, status) {
    const m = this._cloudMenu(key);
    const r = m.tap(gx, gy, status);
    this._add(['cloudtap', key, this._num(gx), this._num(gy), status.join(',')].join('\t'),
      r.join(','));
    return r;
  }
  cloudPromptMove(key, dir) {
    const m = this._cloudMenu(key);
    const r = m.promptMove(dir);
    this._add(['cloudpromptmove', key, dir].join('\t'), String(r));
    return r;
  }
  cloudPromptConfirm(key) {
    const m = this._cloudMenu(key);
    const r = m.promptConfirm();
    this._add(['cloudpromptconfirm', key].join('\t'), r.join(','));
    return r;
  }
  cloudPromptCancel(key) {
    const m = this._cloudMenu(key);
    const r = m.promptCancel();
    this._add(['cloudpromptcancel', key].join('\t'), r.join(','));
    return r;
  }
  cloudForceClose(key) {
    const m = this._cloudMenu(key);
    const r = m.forceClose();
    this._add(['cloudforceclose', key].join('\t'), r.join(','));
    return r;
  }
  cloudModal(key) {
    const m = this._cloudMenu(key);
    const r = m.modal();
    this._add(['cloudmodal', key].join('\t'), r ? '1' : '0');
    return r ? 1 : 0;
  }
  cloudDump(key) {
    const m = this._cloudMenu(key);
    const r = m.dump();
    this._add(['clouddump', key].join('\t'), r);
    return r;
  }
}

function parseDump(str) {
  const p = str.split('|');
  const base = p[1].split(',').map(Number);
  const vec = p[2].split(',').map(Number);
  const last = p[4].split(',').map(Number);
  return {
    active: p[0] === '1',
    baseX: base[0], baseY: base[1],
    vecX: vec[0], vecY: vec[1],
    sector: Number(p[3]),
    lastBaseX: last[0], lastBaseY: last[1],
    lastLiftTime: p[5],
    alpha: Number(p[6]),
  };
}

function vecForAngle(angleDeg, mag) {
  const rad = angleDeg * Math.PI / 180;
  return [Math.cos(rad) * mag, Math.sin(rad) * mag];
}

// ============================================================================
// Assertions over the recorder (mirror in fallback, parity-checked vs Java)
// ============================================================================

function testConstants(R) {
  const expected = [
    'STICK_RADIUS=52.000000',
    'BASE_MARGIN=60.000000',
    'RELAND_RADIUS=65.000000',
    'TAP_SLOP=14.000000',
    'HOLD_MS=450',
    'SWIPE_STEP=34.000000',
    'FINGER=40.000000',
    'RELAND_MS=1200',
    'FADE_MS=200',
    'MOVE_SECTORS=8',
    'FIRE_SECTORS=4',
    'MOVE_ENTER=0.250000',
    'MOVE_RELEASE=0.200000',
    'MOVE_HOLD_DEG=6.000000',
    'FIRE_ENTER=0.120000',
    'FIRE_RELEASE=0.090000',
    'FIRE_HOLD_DEG=8.000000',
    'MOVE_KEYS=d,d+s,s,a+s,a,a+w,w,d+w',
    'FIRE_KEYS=right,down,left,up',
  ].join('|');
  eq(R.consts(), expected, 'constants and sector key tables');
}

function testSectors(R) {
  const configs = [
    { name: 'move', sectors: M.MOVE_SECTORS, enter: M.MOVE_ENTER, release: M.MOVE_RELEASE, hold: M.MOVE_HOLD_DEG },
    { name: 'fire', sectors: M.FIRE_SECTORS, enter: M.FIRE_ENTER, release: M.FIRE_RELEASE, hold: M.FIRE_HOLD_DEG },
  ];
  for (const cfg of configs) {
    const n = cfg.sectors;
    const width = 360 / n;
    const half = width / 2;
    const mag = Math.max(0.5, cfg.enter * 2);

    // exact enter/release edges on the +x axis (no trig length rounding).
    // Reference touch_input.mjs uses `length <= (current < 0 ? deadzone : release)`.
    eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, cfg.enter, 0), -1,
      `${cfg.name} enter edge stays clear (<= deadzone)`);
    eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, cfg.enter * 0.999, 0), -1,
      `${cfg.name} below enter stays clear`);
    eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, cfg.enter * 1.001, 0), 0,
      `${cfg.name} just above enter engages at +x`);
    eq(R.sector(0, n, cfg.enter, cfg.release, cfg.hold, cfg.release, 0), -1,
      `${cfg.name} release edge clears latched (<= release)`);
    eq(R.sector(0, n, cfg.enter, cfg.release, cfg.hold, cfg.release * 0.999, 0), -1,
      `${cfg.name} below release clears latched`);
    eq(R.sector(0, n, cfg.enter, cfg.release, cfg.hold, cfg.release * 1.001, 0), 0,
      `${cfg.name} just above release keeps latched`);

    for (let s = 0; s < n; s++) {
      const center = s * width;

      let [x, y] = vecForAngle(center, mag);
      eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
        `${cfg.name} fresh centre sector ${s}`);

      // every sector boundary, both sides, just inside and just across
      for (const side of [-1, 1]) {
        [x, y] = vecForAngle(center + side * (half - 0.02), mag);
        eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
          `${cfg.name} fresh inside boundary sector ${s} side ${side}`);
        [x, y] = vecForAngle(center + side * (half + 0.02), mag);
        eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, x, y), (s + side + n) % n,
          `${cfg.name} fresh across boundary sector ${s} side ${side}`);
      }

      // enter/release magnitude edges at every sector centre
      [x, y] = vecForAngle(center, cfg.enter * 0.99);
      eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, x, y), -1,
        `${cfg.name} enter deadzone sector ${s}`);
      [x, y] = vecForAngle(center, cfg.enter * 1.01);
      eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
        `${cfg.name} above enter sector ${s}`);

      [x, y] = vecForAngle(center, cfg.release * 0.99);
      eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), -1,
        `${cfg.name} release clears sector ${s}`);
      [x, y] = vecForAngle(center, cfg.release * 1.01);
      eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
        `${cfg.name} release keeps sector ${s}`);
      [x, y] = vecForAngle(center, (cfg.release + cfg.enter) / 2);
      eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
        `${cfg.name} latched release..enter gap keeps sector ${s}`);
      const gapMid = (cfg.release + cfg.enter) / 2;
      eq(R.sector(-1, n, cfg.enter, cfg.release, cfg.hold, gapMid, 0), -1,
        `${cfg.name} fresh release..enter gap stays clear`);

      // centre reset
      eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, 0, 0), -1,
        `${cfg.name} centre reset sector ${s}`);
      [x, y] = vecForAngle(center, 0.001);
      eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), -1,
        `${cfg.name} near-centre reset sector ${s}`);

      // latch hold boundary (half-width + hold degrees), both sides
      for (const side of [-1, 1]) {
        [x, y] = vecForAngle(center + side * (half + cfg.hold), mag);
        eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
          `${cfg.name} hold boundary keeps sector ${s} side ${side}`);
        [x, y] = vecForAngle(center + side * (half + cfg.hold - 0.02), mag);
        eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), s,
          `${cfg.name} inside hold keeps sector ${s} side ${side}`);
        [x, y] = vecForAngle(center + side * (half + cfg.hold + 0.02), mag);
        eq(R.sector(s, n, cfg.enter, cfg.release, cfg.hold, x, y), (s + side + n) % n,
          `${cfg.name} outside hold switches sector ${s} side ${side}`);
      }
    }
  }

  const moveMasks = [
    M.DIR_RIGHT,
    M.DIR_RIGHT | M.DIR_DOWN,
    M.DIR_DOWN,
    M.DIR_LEFT | M.DIR_DOWN,
    M.DIR_LEFT,
    M.DIR_LEFT | M.DIR_UP,
    M.DIR_UP,
    M.DIR_RIGHT | M.DIR_UP,
  ];
  for (let s = 0; s < 8; s++) eq(R.moveMask(s), moveMasks[s], `moveMask sector ${s}`);
  eq(R.moveMask(-1), 0, 'moveMask none');
  eq(R.moveMask(8), 0, 'moveMask out of range');

  const fireMasks = [M.DIR_RIGHT, M.DIR_DOWN, M.DIR_LEFT, M.DIR_UP];
  for (let s = 0; s < 4; s++) eq(R.fireMask(s), fireMasks[s], `fireMask sector ${s}`);
  eq(R.fireMask(-1), 0, 'fireMask none');
  eq(R.fireMask(4), 0, 'fireMask out of range');

  // never two fire directions: sweep angles/magnitudes while keeping the latch
  let latched = -1;
  for (let angle = 0; angle < 360; angle += 5) {
    for (const mm of [0.05, 0.08, 0.09, 0.10, 0.11, 0.12, 0.13, 0.5, 1.0]) {
      const [x, y] = vecForAngle(angle, mm);
      latched = R.sector(latched, 4, M.FIRE_ENTER, M.FIRE_RELEASE, M.FIRE_HOLD_DEG, x, y);
      ok(latched >= -1 && latched <= 3, `fire sector in range at angle ${angle}/${mm}: ${latched}`);
      if (latched >= 0) {
        const mask = R.fireMask(latched);
        ok(popcount(mask) === 1, `fire sector ${latched} emits exactly one direction (mask ${mask})`);
      }
    }
  }
}

function testGeometry(R) {
  // base clamp margin 60 css px
  R.stick('m1', false);
  R.down('m1', 10, 10, 800, 400, 1000);
  let d = parseDump(R.dump('m1', 1000));
  close(d.baseX, 60, 1e-6, 'base clamp left margin');
  close(d.baseY, 60, 1e-6, 'base clamp top margin');
  eq(d.active, true, 'stick active after down');
  eq(d.sector, -1, 'fresh stick down alone has no sector');
  close(d.vecX, 0, 1e-6, 'fresh stick zero vecX');
  close(d.vecY, 0, 1e-6, 'fresh stick zero vecY');
  // pointerDown calls move right after down (reference startStick -> moveStick).
  // Edge-clamped touch: the base cannot leave the margin, so the vector and
  // sector are live immediately, before any ACTION_MOVE.
  R.moveStick('m1', 10, 10, 800, 400);
  d = parseDump(R.dump('m1', 1000));
  close(d.baseX, 60, 1e-6, 'edge-clamped immediate move base x');
  close(d.baseY, 60, 1e-6, 'edge-clamped immediate move base y');
  close(d.vecX, -50 / 52, 1e-6, 'edge-clamped immediate move vecX');
  close(d.vecY, -50 / 52, 1e-6, 'edge-clamped immediate move vecY');
  eq(d.sector, 5, 'edge-clamped immediate move latches sector');
  R.down('m1', 790, 390, 800, 400, 1100);
  d = parseDump(R.dump('m1', 1100));
  close(d.baseX, 740, 1e-6, 'base clamp right margin');
  close(d.baseY, 340, 1e-6, 'base clamp bottom margin');
  R.down('m1', 400, 200, 800, 400, 1200);
  d = parseDump(R.dump('m1', 1200));
  close(d.baseX, 400, 1e-6, 'base stays at touch inside bounds x');
  close(d.baseY, 200, 1e-6, 'base stays at touch inside bounds y');
  R.moveStick('m1', 400, 200, 800, 400);
  d = parseDump(R.dump('m1', 1200));
  close(d.vecX, 0, 1e-6, 'interior immediate move keeps zero vecX');
  close(d.vecY, 0, 1e-6, 'interior immediate move keeps zero vecY');
  eq(d.sector, -1, 'interior immediate move stays in deadzone');
  close(R.clampBaseX(30, 100), 50, 1e-6, 'viewport smaller than 2*margin centres x');
  close(R.clampBaseY(30, 100), 50, 1e-6, 'viewport smaller than 2*margin centres y');
  close(R.clamp(2), 1, 1e-6, 'clamp upper');
  close(R.clamp(-2), -1, 1e-6, 'clamp lower');

  // rim drag: base follows one radius behind the thumb, turning around
  R.stick('m2', false);
  R.down('m2', 200, 200, 800, 400, 1000);
  R.moveStick('m2', 262, 200, 800, 400);
  d = parseDump(R.dump('m2', 1000));
  close(d.baseX, 210, 1e-6, 'rim drag base follows thumb (x)');
  close(d.baseY, 200, 1e-6, 'rim drag base follows thumb (y)');
  close(d.vecX, 1, 1e-6, 'rim drag vector clamped to 1');
  close(d.vecY, 0, 1e-6, 'rim drag vector y zero');
  eq(d.sector, 0, 'rim drag right move sector 0');
  R.moveStick('m2', 200, 200, 800, 400);
  d = parseDump(R.dump('m2', 1000));
  close(d.baseX, 210, 1e-6, 'base stays during return');
  close(d.vecX, -10 / 52, 1e-6, 'return vector inside radius');
  eq(d.sector, -1, 'return inside release clears sector');
  R.moveStick('m2', 148, 200, 800, 400);
  d = parseDump(R.dump('m2', 1000));
  close(d.baseX, 200, 1e-6, 'turnaround rim drag base');
  close(d.vecX, -1, 1e-6, 'turnaround vector -1');
  eq(d.sector, 4, 'turnaround left move sector 4');

  // diagonal rim drag
  R.stick('m3', false);
  R.down('m3', 200, 200, 800, 400, 1000);
  R.moveStick('m3', 252, 252, 800, 400);
  d = parseDump(R.dump('m3', 1000));
  close(d.baseX, 215.2304, 0.001, 'diagonal rim drag base x');
  close(d.baseY, 215.2304, 0.001, 'diagonal rim drag base y');
  close(d.vecX, 0.707107, 0.001, 'diagonal rim drag vec x');
  close(d.vecY, 0.707107, 0.001, 'diagonal rim drag vec y');
  eq(d.sector, 1, 'diagonal rim drag sector 1');

  // drag base clamped at the screen edge; vector still clamps to [-1, 1]
  R.stick('m4', false);
  R.down('m4', 60, 200, 800, 400, 1000);
  R.moveStick('m4', 0, 200, 800, 400);
  d = parseDump(R.dump('m4', 1000));
  close(d.baseX, 60, 1e-6, 'edge rim drag base clamped');
  close(d.vecX, -1, 1e-6, 'edge rim drag vector clamped -1');
  eq(d.sector, 4, 'edge rim drag left sector');

  R.stick('m5', false);
  R.down('m5', 60, 60, 800, 400, 1000);
  R.moveStick('m5', 0, 0, 800, 400);
  d = parseDump(R.dump('m5', 1000));
  close(d.baseX, 60, 1e-6, 'corner base clamp x');
  close(d.baseY, 60, 1e-6, 'corner base clamp y');
  close(d.vecX, -1, 1e-6, 'corner vector clamp x');
  close(d.vecY, -1, 1e-6, 'corner vector clamp y');
  eq(d.sector, 5, 'corner diagonal sector 5');
}

function testStickLatches(R) {
  // move stick 8-way latch inside Stick
  R.stick('mseg', false);
  R.down('mseg', 200, 200, 800, 400, 1000);
  R.moveStick('mseg', 252, 200, 800, 400);
  let d = parseDump(R.dump('mseg', 1000));
  eq(d.sector, 0, 'move stick right sector');
  R.moveStick('mseg', 240, 220, 800, 400);
  d = parseDump(R.dump('mseg', 1000));
  eq(d.sector, 0, 'move stick holds sector inside 22.5+6 deg');
  R.moveStick('mseg', 238, 223, 800, 400);
  d = parseDump(R.dump('mseg', 1000));
  eq(d.sector, 1, 'move stick switches sector past hold');
  R.moveStick('mseg', 210, 200, 800, 400);
  d = parseDump(R.dump('mseg', 1000));
  eq(d.sector, -1, 'move stick near centre clears sector');

  // fire stick 4-way latch: diagonal still one direction, then hold, then clear
  R.stick('fseg', true);
  R.down('fseg', 600, 300, 800, 400, 1000);
  R.moveStick('fseg', 652, 300, 800, 400);
  d = parseDump(R.dump('fseg', 1000));
  eq(d.sector, 0, 'fire stick right sector');
  R.moveStick('fseg', 630, 330, 800, 400);
  d = parseDump(R.dump('fseg', 1000));
  eq(d.sector, 0, 'fire stick holds sector inside 45+8 deg (diagonal)');
  R.moveStick('fseg', 626, 345, 800, 400);
  d = parseDump(R.dump('fseg', 1000));
  eq(d.sector, 1, 'fire stick switches down past hold');
  R.moveStick('fseg', 604, 300, 800, 400);
  d = parseDump(R.dump('fseg', 1000));
  eq(d.sector, -1, 'fire stick near centre clears sector');
}

function testRelandAndFade(R) {
  R.stick('f1', true);
  R.down('f1', 400, 250, 800, 400, 1000);
  let d = parseDump(R.dump('f1', 1000));
  close(d.baseX, 400, 1e-6, 'fire initial base x');
  close(d.baseY, 250, 1e-6, 'fire initial base y');

  R.up('f1', 2000);
  d = parseDump(R.dump('f1', 2000));
  eq(d.active, false, 'lift clears active');
  close(d.vecX, 0, 1e-6, 'lift zeroes vecX');
  close(d.vecY, 0, 1e-6, 'lift zeroes vecY');
  eq(d.sector, -1, 'lift resets latch');
  close(d.lastBaseX, 400, 1e-6, 'lift records last base x');
  close(d.lastBaseY, 250, 1e-6, 'lift records last base y');
  eq(d.lastLiftTime, '2000', 'lift records last lift time');
  close(d.alpha, 1, 1e-6, 'fade starts at 1');
  d = parseDump(R.dump('f1', 2100));
  close(d.alpha, 0.5, 1e-6, 'fade halfway at 100ms');
  d = parseDump(R.dump('f1', 2200));
  close(d.alpha, 0, 1e-6, 'fade gone at 200ms');
  d = parseDump(R.dump('f1', 5000));
  close(d.alpha, 0, 1e-6, 'fade stays gone');
  close(R.fade(M.MIN_LONG, 1000), 0, 1e-6, 'fade never started is zero');

  // reland: dt exactly 1200 and distance 64 -> previous base reused
  R.down('f1', 464, 250, 800, 400, 3200);
  d = parseDump(R.dump('f1', 3200));
  eq(d.active, true, 'reland reactivates stick');
  close(d.alpha, 1, 1e-6, 'reland cancels fade');
  close(d.baseX, 400, 1e-6, 'fire reland reuses base x');
  close(d.baseY, 250, 1e-6, 'fire reland reuses base y');
  // pointerDown immediately moves after re-landing, so the fire vector/sector
  // is live before the first ACTION_MOVE; beyond the rim the base drags along.
  R.moveStick('f1', 464, 250, 800, 400);
  d = parseDump(R.dump('f1', 3200));
  close(d.baseX, 412, 1e-6, 'reland immediate move rim-drags base x');
  close(d.vecX, 1, 1e-6, 'reland immediate move vecX');
  close(d.vecY, 0, 1e-6, 'reland immediate move vecY');
  eq(d.sector, 0, 'reland immediate move latches fire sector');
  R.up('f1', 3300);
  d = parseDump(R.dump('f1', 3300));
  close(d.lastBaseX, 412, 1e-6, 'reland base recorded on lift after immediate move');

  // distance exactly 65 from the lifted base -> reused
  R.down('f1', 477, 250, 800, 400, 4000);
  d = parseDump(R.dump('f1', 4000));
  close(d.baseX, 412, 1e-6, 'fire reland distance 65 edge reuses base');
  R.moveStick('f1', 477, 250, 800, 400);
  d = parseDump(R.dump('f1', 4000));
  close(d.baseX, 425, 1e-6, 'reland edge immediate move rim-drags base');
  eq(d.sector, 0, 'reland edge immediate move latches sector');
  R.up('f1', 5000);

  // dt 1201 -> fresh base
  R.down('f1', 405, 250, 800, 400, 6201);
  d = parseDump(R.dump('f1', 6201));
  close(d.baseX, 405, 1e-6, 'fire reland dt 1201 starts fresh base');
  R.up('f1', 7000);

  // distance 65.01 within 1200ms -> fresh base
  R.down('f1', 470.01, 250, 800, 400, 7200);
  d = parseDump(R.dump('f1', 7200));
  close(d.baseX, 470.01, 0.001, 'fire reland distance 65.01 starts fresh base');
  R.moveStick('f1', 470.01, 250, 800, 400);
  R.up('f1', 8000);

  // dt 1200 inclusive at new base
  R.down('f1', 535.01, 250, 800, 400, 9200);
  d = parseDump(R.dump('f1', 9200));
  close(d.baseX, 470.01, 0.001, 'fire reland dt 1200 inclusive reuses base');
  R.moveStick('f1', 535.01, 250, 800, 400);
  R.up('f1', 9300);
  R.down('f1', 471, 250, 800, 400, 10501);
  d = parseDump(R.dump('f1', 10501));
  close(d.baseX, 471, 1e-6, 'fire reland dt 1201 from new base starts fresh');

  // move/left stick never relands
  R.stick('mrel', false);
  R.down('mrel', 400, 250, 800, 400, 1000);
  R.up('mrel', 2000);
  R.down('mrel', 410, 250, 800, 400, 2200);
  d = parseDump(R.dump('mrel', 2200));
  close(d.baseX, 410, 1e-6, 'move stick always starts a fresh base');

  // pure reland helper edges
  eq(R.reland(2000, 3200, 400, 250, 464, 250), 1, 'reland dt 1200 helper inclusive');
  eq(R.reland(2000, 3201, 400, 250, 400, 250), 0, 'reland dt 1201 helper rejected');
  eq(R.reland(2000, 3000, 400, 250, 465, 250), 1, 'reland distance 65 helper inclusive');
  eq(R.reland(2000, 3000, 400, 250, 465.01, 250), 0, 'reland distance 65.01 helper rejected');
  eq(R.reland(M.MIN_LONG, 1000, 0, 0, 0, 0), 0, 'reland without lift rejected');
  eq(R.reland(2000, 1999, 400, 250, 400, 250), 0, 'reland clock backwards rejected');
}

function testTapSwipeHold(R) {
  // TAP_SLOP = 14 css px
  eq(R.moved(0, 0), 0, 'no movement not beyond slop');
  eq(R.moved(14, 0), 0, 'slop edge 14 not beyond');
  eq(R.moved(-14, 0), 0, 'slop edge -14 not beyond');
  eq(R.moved(14.01, 0), 1, 'slop beyond 14');
  eq(R.moved(9.9, 9.9), 1, 'diagonal beyond slop');
  eq(R.moved(9.89, 9.89), 0, 'diagonal inside slop');
  const moved = R.moved(14.01, 0);
  eq(R.tap(100, moved, 0, 0), 0, 'movement beyond TAP_SLOP cancels tap');

  // SWIPE_STEP = 34 css px, dominant axis mapping
  eq(R.swipe(0, 0), M.SWIPE_NONE, 'no swipe at rest');
  eq(R.swipe(33.9, 0), M.SWIPE_NONE, 'swipe below 34 right');
  eq(R.swipe(-33.9, 0), M.SWIPE_NONE, 'swipe below 34 left');
  eq(R.swipe(0, 33.9), M.SWIPE_NONE, 'swipe below 34 down');
  eq(R.swipe(0, -33.9), M.SWIPE_NONE, 'swipe below 34 up');
  eq(R.swipe(-34, 0), M.SWIPE_RIGHT, 'swipe dx<0 -> right key at 34');
  eq(R.swipe(34, 0), M.SWIPE_LEFT, 'swipe dx>0 -> left key at 34');
  eq(R.swipe(0, -34), M.SWIPE_DOWN, 'swipe dy<0 -> down key at 34');
  eq(R.swipe(0, 34), M.SWIPE_UP, 'swipe dy>0 -> up key at 34');
  eq(R.swipe(-40, 33), M.SWIPE_RIGHT, 'swipe dominant horizontal right');
  eq(R.swipe(40, -33), M.SWIPE_LEFT, 'swipe dominant horizontal left');
  eq(R.swipe(-33, -40), M.SWIPE_DOWN, 'swipe dominant vertical down');
  eq(R.swipe(33, 40), M.SWIPE_UP, 'swipe dominant vertical up');
  eq(R.swipe(-40, 40), M.SWIPE_UP, 'swipe tie resolves vertical (up)');
  eq(R.swipe(40, -40), M.SWIPE_DOWN, 'swipe tie resolves vertical (down)');

  // TAP/HOLD thresholds: HOLD_MS = 450
  eq(R.tap(0, 0, 0, 0), 1, 'instant tap');
  eq(R.tap(449, 0, 0, 0), 1, 'tap just under HOLD_MS');
  eq(R.tap(450, 0, 0, 0), 0, 'hold at HOLD_MS never taps');
  eq(R.tap(451, 0, 0, 0), 0, 'after hold never taps');
  eq(R.tap(-1, 0, 0, 0), 0, 'negative duration not a tap');
  eq(R.tap(100, 1, 0, 0), 0, 'moved pointer never taps');
  eq(R.tap(100, 0, 1, 0), 0, 'swiped pointer never taps');
  eq(R.tap(100, 0, 0, 1), 0, 'held pointer never taps');
}

function testPointerGestures(R) {
  // Menu swipe: each >= SWIPE_STEP step emits one pulse and resets the anchor,
  // so a 100 css px drag emits two direction pulses (reference swipe()).
  const pulses = [];
  let anchorX = 100;
  for (let x = 110; x <= 200; x += 10) {
    const dir = R.swipe(x - anchorX, 0);
    if (dir !== M.SWIPE_NONE) {
      pulses.push(dir);
      anchorX = x;
    }
  }
  eq(pulses.length, 2, '100 css px drag emits two direction pulses');
  ok(pulses.every((d) => d === M.SWIPE_LEFT), 'drag pulses all left for +x swipe');
  eq(R.swipe(200 - anchorX, 0), M.SWIPE_NONE,
    'remaining 20 px after last pulse does not step');

  // Per-pointer hold timers: two hold-capable pointers schedule independently
  // so both fire, and lifting one cancels only that pointer's timer/state.
  function makeHoldMachine() {
    const slots = new Map();
    const timers = new Map();
    const events = [];
    return {
      down(pid, slot, kind, now) {
        slots.set(slot, { pid, kind, moved: false, held: false, active: true });
        timers.set(slot, { pid, due: now + M.HOLD_MS });
      },
      lift(pid) {
        for (const [slot, s] of slots) {
          if (s.pid !== pid || !s.active) continue;
          timers.delete(slot);
          if (s.held) events.push(`${pid}:release:${s.kind}`);
          s.active = false;
        }
      },
      tick(now) {
        for (const [slot, t] of [...timers]) {
          if (now < t.due) continue;
          timers.delete(slot);
          const s = slots.get(slot);
          if (!s || !s.active || s.moved || s.held) continue;
          s.held = true;
          events.push(`${t.pid}:hold:${s.kind}`);
        }
      },
      events,
    };
  }

  const both = makeHoldMachine();
  both.down(1, 0, 'pocket', 0);
  both.down(2, 1, 'map', 100);
  both.tick(449);
  eq(both.events.length, 0, 'holds wait for HOLD_MS');
  both.tick(450);
  eq(both.events.join('|'), '1:hold:pocket', 'first pointer hold fires at HOLD_MS');
  both.tick(549);
  eq(both.events.join('|'), '1:hold:pocket', 'second pointer hold waits its own deadline');
  both.tick(550);
  eq(both.events.join('|'), '1:hold:pocket|2:hold:map', 'simultaneous holds both fire');
  both.lift(1);
  eq(both.events.join('|'), '1:hold:pocket|2:hold:map|1:release:pocket',
    'lifting one held pointer releases only it');
  both.lift(2);
  eq(both.events.join('|'), '1:hold:pocket|2:hold:map|1:release:pocket|2:release:map',
    'lifting the second held pointer releases it too');

  const cancel = makeHoldMachine();
  cancel.down(3, 0, 'pocket', 0);
  cancel.down(4, 1, 'map', 0);
  cancel.lift(3);
  cancel.tick(450);
  eq(cancel.events.join('|'), '4:hold:map',
    'lifting an unheld pointer cancels only its own pending hold');

  // Menu tap suppression: a lift taps only after no other pointer remains.
  function makeMenu(pointers) {
    const active = new Set(pointers);
    const taps = [];
    return {
      up(pid, durationMs, moved = false, swiped = false) {
        if (!active.delete(pid)) return;
        if (active.size > 0) return;
        if (durationMs >= 0 && durationMs < M.HOLD_MS && !moved && !swiped) taps.push(pid);
      },
      taps,
    };
  }
  const two = makeMenu([1, 2]);
  two.up(1, 100);
  eq(two.taps.length, 0, 'menu tap suppressed while another pointer remains active');
  two.up(2, 120);
  eq(two.taps.length, 1, 'last lifted menu pointer taps');
  eq(two.taps[0], 2, 'suppressed first pointer never taps later');
  const one = makeMenu([7]);
  one.up(7, 100);
  eq(one.taps.length, 1, 'single menu pointer still taps');
  const movedMenu = makeMenu([8]);
  movedMenu.up(8, 100, true, false);
  eq(movedMenu.taps.length, 0, 'moved menu pointer never taps');
}

function newState() {
  const s = new Array(H.ST_STATE_LEN).fill(0);
  s[H.ST_MENU_SCREEN] = 1;
  return s;
}
function setActive(state, p, slot, id, charge, max, flags = 0) {
  state[mActiveIdx(p, slot, H.ST_ACTIVE_ID)] = id;
  state[mActiveIdx(p, slot, H.ST_ACTIVE_CHARGE)] = charge;
  state[mActiveIdx(p, slot, H.ST_ACTIVE_MAX)] = max;
  state[mActiveIdx(p, slot, H.ST_ACTIVE_FLAGS)] = flags;
}
function setPocket(state, p, slot, id, kind) {
  state[mPocketIdx(p, slot, H.ST_POCKET_ID)] = id;
  state[mPocketIdx(p, slot, H.ST_POCKET_KIND)] = kind;
}
function setTrinket(state, p, slot, id) {
  state[mPBase(p) + H.ST_TRINKET + slot] = id;
}
function setBombs(state, p, bombs, golden) {
  state[mPBase(p) + H.ST_BOMBS] = bombs;
  state[mPBase(p) + H.ST_GOLDEN] = golden;
}
function setType(state, p, type) {
  state[mPBase(p) + H.ST_PLAYER_TYPE] = type;
}
function setCount(state, n) {
  state[H.ST_PLAYER_COUNT] = n;
  state[H.ST_CAPS] |= H.CAP_PLAYERS | H.CAP_INVENTORY;
}
function numsCsv(csv) {
  return csv.split(',').map(Number);
}

function testHudSchema(R) {
  eq(R.schema(),
    'STATE_LEN=142|IN_RUN=0|MENU_SCREEN=1|PLAYER_COUNT=2|CAPS=7|HUD_OFFSET=19'
    + '|BETTER_TWINS=21|PLAYER_BASE=22|PLAYER_STRIDE=30|ACTIVE=2|ACTIVE_STRIDE=4'
    + '|POCKET=18|POCKET_STRIDE=2|TRINKET=26|BOMBS=28|GOLDEN=29|MAX_PLAYERS=4'
    + '|CAP_PLAYERS=2|CAP_INVENTORY=4|CAP_MGR_OPTIONS=32|CAP_PLAYER_TYPE=64'
    + '|CAP_ACTIVE_FLAGS=128', 'HUD schema constants mirror NativeBridge 142-int schema');
}

function testHudLayout(R) {
  const l1 = numsCsv(R.hudLayout(1));
  close(l1[0], 394, 1e-4, 'hudLayout o=1 map.x');
  close(l1[1], 12, 1e-4, 'hudLayout o=1 map.y');
  close(l1[2], 86, 1e-4, 'hudLayout o=1 map.w');
  close(l1[3], 56, 1e-4, 'hudLayout o=1 map.h');
  close(l1[4], 365, 1e-4, 'hudLayout o=1 pause.x');
  close(l1[5], 13, 1e-4, 'hudLayout o=1 pause.y');
  close(l1[6], 26, 1e-4, 'hudLayout o=1 pause.w');
  close(l1[7], 25, 1e-4, 'hudLayout o=1 pause.h');
  close(l1[8], 337, 1e-4, 'hudLayout o=1 twin.x');
  close(l1[9], 13, 1e-4, 'hudLayout o=1 twin.y');
  close(l1[10], 26, 1e-4, 'hudLayout o=1 twin.w');
  close(l1[11], 25, 1e-4, 'hudLayout o=1 twin.h');
  close(l1[12], 8, 1e-4, 'hudLayout o=1 active.x');
  close(l1[13], 12, 1e-4, 'hudLayout o=1 active.y');
  close(l1[14], 52, 1e-4, 'hudLayout o=1 active.w');
  close(l1[15], 40, 1e-4, 'hudLayout o=1 active.h');
  close(l1[16], 24, 1e-4, 'hudLayout o=1 trinket.x');
  close(l1[17], 210, 1e-4, 'hudLayout o=1 trinket.y');
  close(l1[18], 56, 1e-4, 'hudLayout o=1 trinket.w');
  close(l1[19], 60, 1e-4, 'hudLayout o=1 trinket.h');
  close(l1[20], 408, 1e-4, 'hudLayout o=1 pocket.x');
  close(l1[21], 214, 1e-4, 'hudLayout o=1 pocket.y');
  close(l1[22], 72, 1e-4, 'hudLayout o=1 pocket.w');
  close(l1[23], 56, 1e-4, 'hudLayout o=1 pocket.h');

  const l0 = numsCsv(R.hudLayout(0));
  close(l0[0], 414, 1e-4, 'hudLayout o=0 map.x');
  close(l0[1], 0, 1e-4, 'hudLayout o=0 map.y');
  close(l0[2], 66, 1e-4, 'hudLayout o=0 map.w');
  close(l0[4], 385, 1e-4, 'hudLayout o=0 pause.x');
  close(l0[5], 1, 1e-4, 'hudLayout o=0 pause.y');
  close(l0[8], 357, 1e-4, 'hudLayout o=0 twin.x');
  close(l0[12], 0, 1e-4, 'hudLayout o=0 active.x');
  close(l0[13], 0, 1e-4, 'hudLayout o=0 active.y');
  close(l0[17], 226, 1e-4, 'hudLayout o=0 trinket.y');
  close(l0[19], 44, 1e-4, 'hudLayout o=0 trinket.h');
  close(l0[20], 424, 1e-4, 'hudLayout o=0 pocket.x');
  close(l0[21], 220, 1e-4, 'hudLayout o=0 pocket.y');
  close(l0[22], 56, 1e-4, 'hudLayout o=0 pocket.w');
  close(l0[23], 50, 1e-4, 'hudLayout o=0 pocket.h');

  const lh = numsCsv(R.hudLayout(0.5));
  close(lh[0], 404, 1e-4, 'hudLayout o=0.5 map.x');
  close(lh[1], 6, 1e-4, 'hudLayout o=0.5 map.y');
  close(lh[2], 76, 1e-4, 'hudLayout o=0.5 map.w');
  close(lh[4], 375, 1e-4, 'hudLayout o=0.5 pause.x');
  close(lh[8], 347, 1e-4, 'hudLayout o=0.5 twin.x');
  close(lh[12], 0, 1e-4, 'hudLayout o=0.5 active.x');
  close(lh[16], 14, 1e-4, 'hudLayout o=0.5 trinket.x');
  close(lh[17], 218, 1e-4, 'hudLayout o=0.5 trinket.y');
  close(lh[19], 52, 1e-4, 'hudLayout o=0.5 trinket.h');
  close(lh[20], 416, 1e-4, 'hudLayout o=0.5 pocket.x');
  close(lh[21], 217, 1e-4, 'hudLayout o=0.5 pocket.y');
  close(lh[22], 64, 1e-4, 'hudLayout o=0.5 pocket.w');
  close(lh[23], 53, 1e-4, 'hudLayout o=0.5 pocket.h');

  close(Number(R.markGrow(26, 25, 2)), 4, 1e-4, 'markGrow floor 4 at scale 2');
  close(Number(R.markGrow(26, 25, 1)), 9.5, 1e-4, 'markGrow 44 css px at scale 1');
  close(Number(R.markGrow(26, 25, 0.5)), 31.5, 1e-4, 'markGrow 44 css px at scale 0.5');
}

function testHudCapabilitiesAndRoles(R) {
  let s = newState();
  s[H.ST_HUD_OFFSET] = 0x3f000000; // 0.5f raw float bits
  close(Number(R.hudOffset(s)), 1, 1e-6, 'hudOffset gated field ignored -> reference default 1');
  s[H.ST_CAPS] |= H.CAP_MGR_OPTIONS;
  close(Number(R.hudOffset(s)), 0.5, 1e-6, 'hudOffset reads float bits when CAP_MGR_OPTIONS set');
  s[H.ST_HUD_OFFSET] = -1090519040; // -0.5f raw float bits
  close(Number(R.hudOffset(s)), 0, 1e-6, 'hudOffset clamps low to 0');
  s[H.ST_HUD_OFFSET] = 0x40200000; // 2.5f raw float bits
  close(Number(R.hudOffset(s)), 1, 1e-6, 'hudOffset clamps high to 1');
  s[H.ST_HUD_OFFSET] = 0x3f800000; // 1.0f raw float bits
  close(Number(R.hudOffset(s)), 1, 1e-6, 'hudOffset reads 1.0f float bits');

  s = newState();
  s[H.ST_CAPS] |= H.CAP_MGR_OPTIONS;
  s[H.ST_BETTER_TWINS] = 1;
  eq(R.betterTwins(s), 1, 'betterTwins true with capability');
  s[H.ST_CAPS] = 0;
  eq(R.betterTwins(s), 0, 'betterTwins gated off without capability');

  s = newState();
  setActive(s, 0, 0, 1, 2, 4, 3);
  eq(R.activeFlags(s, 0, 0), '0,0', 'active flags gated off without CAP_ACTIVE_FLAGS');
  s[H.ST_CAPS] |= H.CAP_ACTIVE_FLAGS;
  eq(R.activeFlags(s, 0, 0), '1,1', 'active flags read when CAP_ACTIVE_FLAGS set');

  s = newState();
  setCount(s, 1);
  setType(s, 0, H.PLAYER_JACOB);
  eq(R.twinRole(s), H.TWIN_NONE, 'player type gated -> no twin role');
  s[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  eq(R.twinRole(s), H.TWIN_FREEZE, 'Jacob main player -> freeze role');
  setType(s, 0, H.PLAYER_FORGOTTEN);
  eq(R.twinRole(s), H.TWIN_SWITCH, 'Forgotten main player -> switch role');
  setType(s, 0, H.PLAYER_SOUL);
  eq(R.twinRole(s), H.TWIN_SWITCH, 'Soul main player -> switch role');
  setType(s, 0, H.PLAYER_ESAU);
  eq(R.twinRole(s), H.TWIN_NONE, 'Esau main player -> no role');

  s = newState();
  setCount(s, 2);
  setType(s, 0, H.PLAYER_JACOB);
  setType(s, 1, H.PLAYER_ESAU);
  eq(R.esauIndex(s), -1, 'esau index gated without CAP_PLAYER_TYPE');
  s[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  eq(R.esauIndex(s), 1, 'esau found at player 1');
  setType(s, 1, H.PLAYER_JACOB);
  setCount(s, 3);
  setType(s, 2, H.PLAYER_ESAU);
  eq(R.esauIndex(s), 2, 'esau found at player 2');
  setType(s, 0, H.PLAYER_FORGOTTEN);
  eq(R.esauIndex(s), -1, 'no twins pair unless main player is Jacob');

  s = newState();
  s[H.ST_MENU_SCREEN] = 3;
  eq(R.backShown(s), 1, 'BACK shown on main menu screen');
  s[H.ST_MENU_SCREEN] = 1;
  eq(R.backShown(s), 0, 'BACK hidden on title');
  s[H.ST_MENU_SCREEN] = 2;
  eq(R.backShown(s), 0, 'BACK hidden on saves (owns its BACK paper)');
  for (const screen of [5, 7, 9, 10, 16, 19]) {
    s[H.ST_MENU_SCREEN] = screen;
    eq(R.backShown(s), 1, `BACK shown on screen ${screen}`);
  }
  s[H.ST_MENU_SCREEN] = 3;
  s[H.ST_IN_RUN] = 1;
  eq(R.backShown(s), 0, 'BACK hidden while in run');
}

function testHudHitPriority(R) {
  const s = newState();
  setCount(s, 1);
  setActive(s, 0, 0, 1, 2, 4);
  setPocket(s, 0, 0, 6, H.POCKET_CARD);
  setTrinket(s, 0, 0, 5);

  eq(R.hudHit(s, 378, 25.5, 2), H.HOT_PAUSE, 'pause mark centre hit');
  eq(R.hudHit(s, 350, 25.5, 2), H.HOT_NONE, 'twin area empty without twin role');
  eq(R.hudHit(s, 430, 30, 2), H.HOT_MAP, 'minimap hit');
  eq(R.hudHit(s, 391, 60, 2), H.HOT_MAP, 'minimap padding hit (4 game px)');
  eq(R.hudHit(s, 389, 60, 2), H.HOT_NONE, 'outside map padding none');
  eq(R.hudHit(s, 386, 80, 2), H.HOT_NONE, 'below map/pocket none');
  eq(R.hudHit(s, 30, 30, 2), H.HOT_ACTIVE, 'active corner hit');
  eq(R.hudHit(s, 52, 240, 2), H.HOT_TRINKET, 'trinket corner hit');
  eq(R.hudHit(s, 444, 242, 2), H.HOT_POCKET, 'pocket corner hit');

  // marks growth: scale 1 grows hit region to 44 css px, scale 4 floors at 4
  eq(R.hudHit(s, 356, 25, 4), H.HOT_NONE, 'scale 4 mark grown 4 -> 356 outside');
  eq(R.hudHit(s, 356, 25, 1), H.HOT_PAUSE, 'scale 1 mark grow 9.5 -> 356 inside');
  eq(R.hudHit(s, 366, 25.5, 4), H.HOT_PAUSE, 'overlap of grown marks resolves nearest pause');

  // twin mark shown when player type capability is set
  const tw = newState();
  setCount(tw, 2);
  tw[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(tw, 0, H.PLAYER_JACOB);
  setType(tw, 1, H.PLAYER_ESAU);
  setActive(tw, 0, 0, 1, 0, 0);
  setPocket(tw, 0, 0, 6, H.POCKET_CARD);
  setActive(tw, 1, 0, 2, 0, 0);
  eq(R.hudHit(tw, 350, 25.5, 2), H.HOT_TWIN, 'twin mark hit when twins present');
  eq(R.hudHit(tw, 362, 25.5, 2), H.HOT_TWIN, 'nearest mark centre wins near twin');
  eq(R.hudHit(tw, 366, 25.5, 2), H.HOT_PAUSE, 'nearest mark centre wins near pause');
  eq(R.hudHit(tw, 30, 30, 2), H.HOT_NONE, 'active corner disabled for twins');
  eq(R.hudHit(tw, 444, 242, 2), H.HOT_NONE, 'pocket corner disabled for twins');
  setTrinket(tw, 0, 1, 8);
  eq(R.hudHit(tw, 52, 240, 2), H.HOT_TRINKET, 'trinket corner still works for twins');

  // HUD offset from gated capability changes layout
  const os = newState();
  setCount(os, 1);
  setActive(os, 0, 0, 1, 0, 0);
  os[H.ST_CAPS] |= H.CAP_MGR_OPTIONS;
  os[H.ST_HUD_OFFSET] = 0;
  eq(R.hudHit(os, 2, 2, 2), H.HOT_ACTIVE, 'o=0 active corner hit at 2,2');
  eq(R.hudHit(os, 3, 30, 2), H.HOT_ACTIVE, 'o=0 active corner reaches x=3');
  eq(R.hudHit(os, 398, 13.5, 2), H.HOT_PAUSE, 'o=0 pause mark shifted');
  os[H.ST_HUD_OFFSET] = 0x3f800000; // 1.0f raw float bits
  eq(R.hudHit(os, 3, 30, 2), H.HOT_NONE, 'o=1 active corner starts at x=8');
}

function testBarPlan(R) {
  let s = newState();
  setCount(s, 1);
  setActive(s, 0, 0, 10, 2, 4);
  setActive(s, 0, 1, 11, 0, 0);
  setPocket(s, 0, 0, 5, H.POCKET_CARD);
  setPocket(s, 0, 1, 6, H.POCKET_CARD);
  setBombs(s, 0, 3, 0);
  eq(R.planBar(s), '1,0,0,0;4,0,0,0;2,0,1,0;5,0,1,0;3,0,2,0',
    'single bar order: active, swapA, pocket, swapP, bomb');

  // pocket active placeholder maps to actives[2]; swap badge maps to actives[3]
  s = newState();
  setCount(s, 1);
  setActive(s, 0, 0, 10, 0, 0);
  setActive(s, 0, 2, 21, 0, 0);
  setPocket(s, 0, 0, 0, H.POCKET_ACTIVE);
  setPocket(s, 0, 1, 0, H.POCKET_ACTIVE);
  eq(R.planBar(s), '1,0,0,0;2,0,1,0',
    'pocket active shown only with matching actives; swap-pocket requires actives[3]');
  setActive(s, 0, 3, 23, 0, 0);
  eq(R.planBar(s), '1,0,0,0;2,0,1,0;5,0,1,0',
    'swap-pocket active badge shown when actives[3] exists');
  setActive(s, 0, 2, 0, 0, 0);
  eq(R.planBar(s), '1,0,0,0;5,0,0,0',
    'pocket slot hidden when matching active slot missing');

  // golden bomb lights the bomb slot
  s = newState();
  setCount(s, 1);
  setActive(s, 0, 0, 10, 0, 0);
  setBombs(s, 0, 0, 1);
  eq(R.planBar(s), '1,0,0,0;3,0,1,0', 'golden bomb shows bomb slot');
  setBombs(s, 0, 0, 0);
  eq(R.planBar(s), '1,0,0,0', 'bomb slot hidden with no bombs/golden');

  // twins: Jacob active/pocket, shared bomb, Esau active/pocket; no badges
  s = newState();
  setCount(s, 2);
  s[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(s, 0, H.PLAYER_JACOB);
  setType(s, 1, H.PLAYER_ESAU);
  setActive(s, 0, 0, 10, 0, 0);
  setActive(s, 0, 1, 11, 0, 0);
  setPocket(s, 0, 0, 5, H.POCKET_CARD);
  setPocket(s, 0, 1, 7, H.POCKET_CARD);
  setBombs(s, 0, 2, 0);
  setActive(s, 1, 0, 20, 0, 0);
  setPocket(s, 1, 0, 6, H.POCKET_PILL);
  eq(R.planBar(s), '1,0,0,0;2,0,1,0;3,0,2,0;1,1,3,1;2,1,4,1',
    'twins order: Jacob active/pocket, shared bomb, Esau active/pocket; no badges');
  eq(R.esauIndex(s), 1, 'twins esau is player 1');

  // LITERAL reference quirk: shared bomb uses players[0] counters only
  setBombs(s, 0, 0, 0);
  setBombs(s, 1, 5, 1);
  eq(R.planBar(s), '1,0,0,0;2,0,1,0;1,1,2,1;2,1,3,1',
    'shared bomb checks Jacob counters only (reference literal quirk)');

  // Esau can be later in the player list
  s = newState();
  setCount(s, 3);
  s[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(s, 0, H.PLAYER_JACOB);
  setType(s, 1, H.PLAYER_FORGOTTEN);
  setType(s, 2, H.PLAYER_ESAU);
  setActive(s, 1, 0, 33, 0, 0);
  setActive(s, 2, 0, 30, 0, 0);
  eq(R.planBar(s), '1,2,0,1', 'Esau slot uses found Esau player index, not player 1');

  // empty bar
  s = newState();
  setCount(s, 1);
  eq(R.planBar(s), 'NONE', 'empty plan yields none');
}

function testBarHitAndBadges(R) {
  const s = newState();
  setCount(s, 1);
  setActive(s, 0, 0, 10, 2, 4);
  setActive(s, 0, 1, 11, 0, 0);
  setPocket(s, 0, 0, 5, H.POCKET_CARD);
  setPocket(s, 0, 1, 6, H.POCKET_CARD);
  setBombs(s, 0, 3, 0);
  // 3 slots -> width 132, x=174, y=232
  eq(R.barHit(s, 196, 250, 2), '1,0,0,0', 'bar active slot center hit');
  eq(R.barHit(s, 183, 240, 2), '4,0,0,0',
    'swap-active badge tested before overlapping active slot');
  eq(R.barHit(s, 173.5, 240, 2), '4,0,0,0',
    'swap-active badge padding accepted at scale 2');
  eq(R.barHit(s, 172, 240, 2), '1,0,0,0',
    'outside badge padding falls through to active slot padding');
  eq(R.barHit(s, 253, 240, 2), '5,0,1,0',
    'swap-pocket badge tested before overlapping pocket slot');
  eq(R.barHit(s, 228, 255, 2), '2,0,1,0', 'pocket slot hit away from badge');
  eq(R.barHit(s, 284, 250, 2), '3,0,2,0', 'bomb slot hit');
  eq(R.barHit(s, 100, 250, 2), 'NONE', 'outside bar hits nothing');
  eq(R.barHit(s, 174.75, 240, 4), '4,0,0,0',
    'badge hit at scale 4 within 0.5 game px pad');
  eq(R.barHit(s, 174.25, 240, 4), '1,0,0,0',
    'outside scale-4 badge pad falls to slot');

  const empty = newState();
  setCount(empty, 1);
  eq(R.barHit(empty, 240, 250, 2), 'NONE', 'empty bar has no hits');

  const tw = newState();
  setCount(tw, 2);
  tw[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(tw, 0, H.PLAYER_JACOB);
  setType(tw, 1, H.PLAYER_ESAU);
  setActive(tw, 0, 0, 10, 0, 0);
  setPocket(tw, 0, 0, 5, H.POCKET_CARD);
  setBombs(tw, 0, 2, 0);
  setActive(tw, 1, 0, 20, 0, 0);
  setPocket(tw, 1, 0, 6, H.POCKET_PILL);
  // 5 slots -> width 220, x=130, y=232
  eq(R.barHit(tw, 152, 250, 2), '1,0,0,0', 'twins Jacob active hit');
  eq(R.barHit(tw, 196, 250, 2), '2,0,1,0', 'twins Jacob pocket hit');
  eq(R.barHit(tw, 240, 250, 2), '3,0,2,0', 'shared bomb sits between twins');
  eq(R.barHit(tw, 284, 250, 2), '1,1,3,1', 'second character active slot visible/usable');
  eq(R.barHit(tw, 328, 250, 2), '2,1,4,1', 'second character pocket slot visible/usable');
}

function testBarKindRouting(R) {
  eq(R.barHot(H.BAR_ACTIVE), H.HOT_ACTIVE, 'bar active kind maps to HOT_ACTIVE');
  eq(R.barHot(H.BAR_POCKET), H.HOT_POCKET, 'bar pocket kind maps to HOT_POCKET');
  eq(R.barHot(H.BAR_BOMB), H.HOT_BOMB, 'bar bomb kind maps to HOT_BOMB (not HOT_TRINKET)');
  eq(R.barHot(H.BAR_SWAP_A), H.HOT_SWAP_A, 'bar swap-active maps to HOT_SWAP_A (not HOT_BOMB)');
  eq(R.barHot(H.BAR_SWAP_P), H.HOT_SWAP_P, 'bar swap-pocket maps to HOT_SWAP_P (not HOT_BACK)');
  eq(R.barHot(H.HOT_NONE), H.HOT_NONE, 'zero bar kind maps to HOT_NONE');
  eq(R.barHot(99), H.HOT_NONE, 'unknown bar kind maps to HOT_NONE');
  eq(R.hotConverts(R.barHot(H.BAR_BOMB), H.TWIN_NONE), 0,
    'bar bomb routed to HOT_BOMB keeps immediate down (no stick convert)');
  eq(R.hotConverts(R.barHot(H.BAR_SWAP_A), H.TWIN_NONE), 1,
    'bar swap-active routed to HOT_SWAP_A stays tap-convertible');
  eq(R.hotConverts(R.barHot(H.BAR_SWAP_P), H.TWIN_NONE), 1,
    'bar swap-pocket routed to HOT_SWAP_P stays tap-convertible');
}

function testChargeBarAndBombs(R) {
  close(Number(R.chargeFraction(2, 0)), -1, 1e-6, 'chargeFraction max<=0 -> null sentinel');
  close(Number(R.chargeFraction(0, 4)), 0, 1e-6, 'chargeFraction zero');
  close(Number(R.chargeFraction(2, 4)), 0.5, 1e-6, 'chargeFraction half');
  close(Number(R.chargeFraction(8, 4)), 1, 1e-6, 'chargeFraction clamps high');
  close(Number(R.chargeFraction(-1, 4)), 0, 1e-6, 'chargeFraction clamps low');
  eq(R.chargeShown(2, 4, false), 1, 'charge bar shown for charged non-special');
  eq(R.chargeShown(2, 4, true), 0, 'charge bar hidden for special item');
  eq(R.chargeShown(2, 0, false), 0, 'charge bar hidden without max');
  eq(R.chargeFill(0), 0, 'charge fill 0');
  eq(R.chargeFill(1), 26, 'charge fill full 26 px');
  eq(R.chargeFill(0.5), 13, 'charge fill half');
  eq(R.chargeFill(0.25), 7, 'charge fill rounds 6.5 up');
  eq(R.chargeFill(0.1), 3, 'charge fill rounds 2.6 up');
  eq(R.chargeFill(-1), 0, 'charge fill clamps low');
  eq(R.chargeFill(2), 26, 'charge fill clamps high');
  const overlays = {
    1: '48,32', 2: '32,32', 3: '16,32', 4: '0,32',
    5: '64,0', 6: '48,0', 8: '64,32', 12: '32,0',
  };
  for (const max of Object.keys(overlays)) {
    eq(R.chargeOverlay(Number(max), false), overlays[max], `charge overlay cell max ${max}`);
    eq(R.chargeOverlay(Number(max), true), 'NONE', `timed item hides overlay max ${max}`);
  }
  for (const max of [0, 7, 9, 10, 16]) {
    eq(R.chargeOverlay(max, false), 'NONE', `no overlay cell for max ${max}`);
  }
  eq(R.bombText(-1), '00', 'bomb count negative -> 00');
  eq(R.bombText(0), '00', 'bomb count 0 -> 00');
  eq(R.bombText(3), '03', 'bomb count 3 -> 03');
  eq(R.bombText(10), '10', 'bomb count 10 -> 10');
  eq(R.bombText(99), '99', 'bomb count 99 -> 99');
  eq(R.bombText(150), '99', 'bomb count caps 99');
}

function testTwinActionsAndHotConverts(R) {
  const cases = [
    [false, false, H.ACTION_ITEM, '1,0', 'jacob-item betterTwins=false -> space'],
    [true, false, H.ACTION_ITEM, '1,0', 'jacob-item betterTwins=true -> space'],
    [false, true, H.ACTION_ITEM, '2,0', 'esau-item betterTwins=false -> q'],
    [true, true, H.ACTION_ITEM, '1,1', 'esau-item betterTwins=true -> space+ctrl'],
    [false, false, H.ACTION_POCKET, '1,1', 'jacob-pocket false -> space+ctrl'],
    [true, false, H.ACTION_POCKET, '2,0', 'jacob-pocket true -> q'],
    [false, true, H.ACTION_POCKET, '2,1', 'esau-pocket false -> q+ctrl'],
    [true, true, H.ACTION_POCKET, '2,1', 'esau-pocket true -> q+ctrl'],
  ];
  for (const [better, esau, action, expected, msg] of cases) {
    eq(R.twinAction(better, esau, action), expected, msg);
  }
  eq(R.hotConverts(H.HOT_ACTIVE, H.TWIN_NONE), 0, 'active has immediate down -> no convert');
  eq(R.hotConverts(H.HOT_BOMB, H.TWIN_NONE), 0, 'bomb has immediate down -> no convert');
  eq(R.hotConverts(H.HOT_MAP, H.TWIN_NONE), 0, 'map has immediate down -> no convert');
  eq(R.hotConverts(H.HOT_TWIN, H.TWIN_FREEZE), 0, 'twin freeze has immediate down -> no convert');
  eq(R.hotConverts(H.HOT_TWIN, H.TWIN_SWITCH), 1, 'twin switch tap converts');
  eq(R.hotConverts(H.HOT_POCKET, H.TWIN_NONE), 1, 'pocket tap/hold converts');
  eq(R.hotConverts(H.HOT_TRINKET, H.TWIN_NONE), 1, 'trinket tap/hold converts');
  eq(R.hotConverts(H.HOT_TRINKET2, H.TWIN_NONE), 1, 'trinket2 converts');
  eq(R.hotConverts(H.HOT_SWAP_A, H.TWIN_NONE), 1, 'swap-active badge converts');
  eq(R.hotConverts(H.HOT_SWAP_P, H.TWIN_NONE), 1, 'swap-pocket badge converts');
  eq(R.hotConverts(H.HOT_PAUSE, H.TWIN_NONE), 1, 'pause mark tap converts');
  eq(R.hotConverts(H.HOT_BACK, H.TWIN_NONE), 0, 'BACK is menu mode, not converted');
  eq(R.hotConverts(H.HOT_NONE, H.TWIN_NONE), 0, 'no hotspot does not convert');
}

function testPadGatingAndHotInteractions(R) {
  // Default: optional pad hidden -> no pad buttons anywhere, no pad hits.
  for (let b = H.PAD_A; b <= H.PAD_CTL; b++) {
    eq(R.padVisible(b, false, true), 0, `pad hidden: button ${b} not visible in run`);
    eq(R.padVisible(b, false, false), 0, `pad hidden: button ${b} not visible outside run`);
  }
  eq(R.padButtons(false, true), 0, 'pad hidden: no pad buttons visible in run');
  eq(R.padButtons(false, false), 0, 'pad hidden: no pad buttons visible outside run');
  eq(R.padHit(420, 234, false, true), H.PAD_NONE, 'pad hidden: A touch ignored in run');
  eq(R.padHit(187, 20, false, true), H.PAD_NONE, 'pad hidden: STR touch ignored');
  eq(R.padHit(225, 20, false, true), H.PAD_NONE, 'pad hidden: SEL touch ignored');
  eq(R.padHit(295, 20, false, true), H.PAD_NONE, 'pad hidden: CTL touch ignored');

  // Pad visible outside a run: A/B/X/Y/L1/R1/STR/SEL/CTL visible, R hidden.
  for (const b of [H.PAD_A, H.PAD_B, H.PAD_X, H.PAD_Y, H.PAD_L1, H.PAD_R1,
    H.PAD_STR, H.PAD_SEL, H.PAD_CTL]) {
    eq(R.padVisible(b, true, false), 1, `pad outside run: button ${b} visible`);
    eq(R.padVisible(b, true, true), 1, `pad in run: button ${b} visible`);
  }
  eq(R.padVisible(H.PAD_R, true, false), 0, 'pad outside run: R hidden');
  eq(R.padVisible(H.PAD_R, true, true), 1, 'pad in run: R visible');
  eq(R.padButtons(true, false), 1534, 'pad outside run: bitmask excludes R');
  eq(R.padButtons(true, true), 2046, 'pad in run: bitmask includes all 10 buttons');

  // Pad button hit testing follows the same visibility matrix.
  const centers = [
    [H.PAD_A, 420, 234], [H.PAD_B, 452, 202], [H.PAD_X, 388, 202],
    [H.PAD_Y, 420, 170], [H.PAD_L1, 357, 151], [H.PAD_R1, 461, 151],
    [H.PAD_STR, 187, 20], [H.PAD_SEL, 225, 20], [H.PAD_CTL, 295, 20],
  ];
  for (const [b, x, y] of centers) {
    eq(R.padHit(x, y, true, false), b, `pad outside run: button ${b} hit`);
    eq(R.padHit(x, y, true, true), b, `pad in run: button ${b} hit`);
  }
  eq(R.padHit(260, 20, true, false), H.PAD_NONE, 'pad outside run: R hit ignored');
  eq(R.padHit(260, 20, true, true), H.PAD_R, 'pad in run: R hit');
  eq(R.padHit(330, 140, true, true), H.PAD_NONE, 'pad hit outside rect none');

  // Pad key/bit mapping: face/L1/R1/STR/SEL are touch-mask bits; R/CTL send keys.
  eq(R.padBit(H.PAD_A), 0x1000, 'pad A bit');
  eq(R.padBit(H.PAD_B), 0x2000, 'pad B bit');
  eq(R.padBit(H.PAD_X), 0x4000, 'pad X bit');
  eq(R.padBit(H.PAD_Y), 0x8000, 'pad Y bit');
  eq(R.padBit(H.PAD_L1), 0x0100, 'pad L1 bit');
  eq(R.padBit(H.PAD_R1), 0x0200, 'pad R1 bit');
  eq(R.padBit(H.PAD_STR), 0x0010, 'pad STR bit (BTN_START)');
  eq(R.padBit(H.PAD_SEL), 0x0020, 'pad SEL bit (BTN_SELECT)');
  eq(R.padBit(H.PAD_R), 0, 'pad R has no touch-mask bit (key event)');
  eq(R.padBit(H.PAD_CTL), 0, 'pad CTL has no touch-mask bit (key event)');
  eq(R.padKey(H.PAD_R), H.KEY_R, 'pad R maps to logical R');
  eq(R.padKey(H.PAD_CTL), H.KEY_CTRL, 'pad CTL maps to logical Ctrl');
  eq(R.padKey(H.PAD_A), 0, 'pad A has no logical key');
  const rectA = numsCsv(R.padRect(H.PAD_A));
  close(rectA[0], 406, 1e-6, 'padRect A x');
  close(rectA[1], 220, 1e-6, 'padRect A y');
  close(rectA[2], 28, 1e-6, 'padRect A w');
  close(rectA[3], 28, 1e-6, 'padRect A h');

  // Default HUD hotspots/bar never emit R or the optional-pad-only keys.
  for (let kind = H.HOT_NONE; kind <= H.HOT_TWIN; kind++) {
    const down = R.hotDownAction(kind, 0, false, false, H.TWIN_NONE).split(',').map(Number);
    const tap = R.hotTapAction(kind, 0, false, false, H.TWIN_NONE);
    ok(down[1] !== H.KEY_R, `default HUD down for hotspot ${kind} never fires R`);
    ok(tap === 'NONE' || Number(tap.split(',')[0]) !== H.KEY_R,
      `default HUD tap for hotspot ${kind} never fires R`);
  }

  // Minimap: down holds Tab; tap latch is on lift (no extra tap pulse); hold key Tab.
  eq(R.hotDownAction(H.HOT_MAP, 0, false, false, H.TWIN_NONE), '1,5,0',
    'map down holds Tab');
  eq(R.hotHoldKey(H.HOT_MAP), H.KEY_TAB, 'map hold key is Tab');
  eq(R.hotTapAction(H.HOT_MAP, 0, false, false, H.TWIN_NONE), 'NONE',
    'map tap/quick lift has no pulse (latch handled on lift)');
  eq(R.hotConverts(H.HOT_MAP, H.TWIN_NONE), 0, 'map never converts to stick');

  // Pause mark: tap sends Esc.
  eq(R.hotTapAction(H.HOT_PAUSE, 0, false, false, H.TWIN_NONE), '6,0',
    'pause tap sends Esc');
  eq(R.hotDownAction(H.HOT_PAUSE, 0, false, false, H.TWIN_NONE), '0,0,0',
    'pause press has no immediate key');

  // Active item: press/hold Space; twins use twinAction(ACTION_ITEM).
  eq(R.hotDownAction(H.HOT_ACTIVE, 0, false, false, H.TWIN_NONE), '1,1,0',
    'active press holds Space');
  eq(R.hotTapAction(H.HOT_ACTIVE, 0, false, false, H.TWIN_NONE), 'NONE',
    'active lift has no extra tap pulse');
  eq(R.hotDownAction(H.HOT_ACTIVE, 0, true, false, H.TWIN_NONE), '1,1,0',
    'twin Jacob active holds Space');
  eq(R.hotDownAction(H.HOT_ACTIVE, 1, true, false, H.TWIN_NONE), '1,2,0',
    'twin Esau active holds Q');
  eq(R.hotDownAction(H.HOT_ACTIVE, 1, true, true, H.TWIN_NONE), '1,1,1',
    'twin Esau active betterTwins holds Space+Ctrl');

  // Pocket: tap Q (twins use twinAction pocket), hold emits/holds Ctrl.
  eq(R.hotTapAction(H.HOT_POCKET, 0, false, false, H.TWIN_NONE), '2,0',
    'single pocket tap sends Q');
  eq(R.hotHoldKey(H.HOT_POCKET), H.KEY_CTRL, 'pocket hold sends Ctrl');
  eq(R.hotDownAction(H.HOT_POCKET, 0, false, false, H.TWIN_NONE), '0,0,0',
    'pocket press has no immediate key');
  eq(R.hotTapAction(H.HOT_POCKET, 0, true, false, H.TWIN_NONE), '1,1',
    'twin Jacob pocket betterTwins=false -> Space+Ctrl');
  eq(R.hotTapAction(H.HOT_POCKET, 1, true, false, H.TWIN_NONE), '2,1',
    'twin Esau pocket betterTwins=false -> Q+Ctrl');
  eq(R.hotTapAction(H.HOT_POCKET, 0, true, true, H.TWIN_NONE), '2,0',
    'twin Jacob pocket betterTwins=true -> Q');
  eq(R.hotTapAction(H.HOT_POCKET, 1, true, true, H.TWIN_NONE), '2,1',
    'twin Esau pocket betterTwins=true -> Q+Ctrl');

  // Trinkets (either slot): tap Ctrl, hold Ctrl.
  eq(R.hotTapAction(H.HOT_TRINKET, 0, false, false, H.TWIN_NONE), '3,0',
    'trinket slot 0 tap sends Ctrl');
  eq(R.hotTapAction(H.HOT_TRINKET2, 0, false, false, H.TWIN_NONE), '3,0',
    'trinket slot 1 tap sends Ctrl');
  eq(R.hotHoldKey(H.HOT_TRINKET), H.KEY_CTRL, 'trinket slot 0 hold sends Ctrl');
  eq(R.hotHoldKey(H.HOT_TRINKET2), H.KEY_CTRL, 'trinket slot 1 hold sends Ctrl');

  // Swap badges (Tainted/second-item swaps): tap Ctrl, no hold timer key.
  eq(R.hotTapAction(H.HOT_SWAP_A, 0, false, false, H.TWIN_NONE), '3,0',
    'swap-active badge tap sends Ctrl');
  eq(R.hotTapAction(H.HOT_SWAP_P, 0, false, false, H.TWIN_NONE), '3,0',
    'swap-pocket badge tap sends Ctrl');
  eq(R.hotHoldKey(H.HOT_SWAP_A), 0, 'swap-active badge has no hold key');
  eq(R.hotHoldKey(H.HOT_SWAP_P), 0, 'swap-pocket badge has no hold key');

  // Tainted swap semantics: second active/pocket appear as corner badges and
  // route bar kind -> HOT_SWAP_* -> Ctrl.
  const ts = newState();
  setCount(ts, 1);
  setActive(ts, 0, 0, 10, 0, 0);
  setActive(ts, 0, 1, 11, 0, 0);
  setPocket(ts, 0, 0, 5, H.POCKET_CARD);
  setPocket(ts, 0, 1, 6, H.POCKET_CARD);
  eq(R.planBar(ts), '1,0,0,0;4,0,0,0;2,0,1,0;5,0,1,0',
    'Tainted second active/pocket appear as corner badges');
  eq(R.barHit(ts, 208, 240, 2), '4,0,0,0', 'Tainted swap-active badge hit');
  eq(R.barHit(ts, 275, 240, 2), '5,0,1,0', 'Tainted swap-pocket badge hit');
  eq(R.hotTapAction(R.barHot(H.BAR_SWAP_A), 0, false, false, H.TWIN_NONE), '3,0',
    'Tainted swap-active badge sends Ctrl');
  eq(R.hotTapAction(R.barHot(H.BAR_SWAP_P), 0, false, false, H.TWIN_NONE), '3,0',
    'Tainted swap-pocket badge sends Ctrl');

  // Forgotten/Soul: twin role switch -> twin mark tap Ctrl, no immediate down.
  let fs = newState();
  setCount(fs, 1);
  fs[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(fs, 0, H.PLAYER_FORGOTTEN);
  eq(R.twinRole(fs), H.TWIN_SWITCH, 'Forgotten twin role switch');
  eq(R.hotDownAction(H.HOT_TWIN, 0, false, false, R.twinRole(fs)), '0,0,0',
    'Forgotten twin mark press no immediate key');
  eq(R.hotTapAction(H.HOT_TWIN, 0, false, false, R.twinRole(fs)), '3,0',
    'Forgotten twin mark tap sends Ctrl');
  setType(fs, 0, H.PLAYER_SOUL);
  eq(R.twinRole(fs), H.TWIN_SWITCH, 'Soul twin role switch');
  eq(R.hotTapAction(H.HOT_TWIN, 0, false, false, R.twinRole(fs)), '3,0',
    'Soul twin mark tap sends Ctrl');

  // Jacob/Esau: twin role freeze -> press/hold Ctrl until lift, no tap pulse.
  const je = newState();
  setCount(je, 2);
  je[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(je, 0, H.PLAYER_JACOB);
  setType(je, 1, H.PLAYER_ESAU);
  eq(R.twinRole(je), H.TWIN_FREEZE, 'Jacob twin role freeze');
  eq(R.esauIndex(je), 1, 'Jacob/Esau pair detected');
  eq(R.hotDownAction(H.HOT_TWIN, 0, false, false, R.twinRole(je)), '1,3,0',
    'Jacob/Esau twin mark press holds Ctrl');
  eq(R.hotTapAction(H.HOT_TWIN, 0, false, false, R.twinRole(je)), 'NONE',
    'Jacob/Esau twin mark tap has no pulse (held until lift)');
  eq(R.hotConverts(H.HOT_TWIN, R.twinRole(je)), 0,
    'Jacob/Esau freeze mark never converts to stick');
}

function testPadToggleIcon(R) {
  const rect = numsCsv(R.padToggleRect());
  close(rect[0], 116, 1e-6, 'padToggleRect x');
  close(rect[1], 8, 1e-6, 'padToggleRect y');
  close(rect[2], 30, 1e-6, 'padToggleRect w');
  close(rect[3], 28, 1e-6, 'padToggleRect h');

  eq(R.padToggleHit(116, 8), 1, 'pad toggle hit top-left inclusive');
  eq(R.padToggleHit(145.9, 35.9), 1, 'pad toggle hit bottom-right inside');
  eq(R.padToggleHit(146, 36), 0, 'pad toggle hit bottom-right exclusive');
  eq(R.padToggleHit(115.9, 20), 0, 'pad toggle hit left outside');
  eq(R.padToggleHit(130, 7.9), 0, 'pad toggle hit above outside');
  eq(R.padToggleHit(130, 36), 0, 'pad toggle hit below outside');

  eq(R.toggledPadVisible(false), 1, 'toggle hidden -> visible');
  eq(R.toggledPadVisible(true), 0, 'toggle visible -> hidden');

  ok(rect[0] >= 76, 'pad toggle starts clear of BACK sticker padded hit');
  ok(rect[0] + rect[2] <= 170, 'pad toggle ends left of pad STR button');
  for (let b = H.PAD_A; b <= H.PAD_CTL; b++) {
    const pr = numsCsv(R.padRect(b));
    const overlap = !(rect[0] + rect[2] <= pr[0] || pr[0] + pr[2] <= rect[0]
      || rect[1] + rect[3] <= pr[1] || pr[1] + pr[3] <= rect[1]);
    ok(!overlap, `pad toggle rect does not overlap pad button ${b}`);
  }

  const probePoints = [
    [rect[0], rect[1]], [rect[0] + rect[2], rect[1]],
    [rect[0], rect[1] + rect[3]], [rect[0] + rect[2], rect[1] + rect[3]],
    [rect[0] + rect[2] * 0.5, rect[1] + rect[3] * 0.5],
  ];
  for (const sc of [1, 1.5, 2, 3]) {
    for (const [sw, sh] of [[30, 36], [96, 48]]) {
      for (const [x, y] of probePoints) {
        eq(R.backHit(x, y, sc, sw, sh), 0,
          `pad toggle clear of BACK hit at scale ${sc} src ${sw}x${sh}`);
      }
    }
  }

  const hudStates = [];
  const single = newState();
  setCount(single, 1);
  setActive(single, 0, 0, 10, 2, 4);
  setPocket(single, 0, 0, 5, H.POCKET_CARD);
  setTrinket(single, 0, 0, 7);
  setBombs(single, 0, 3, 0);
  hudStates.push(['single', single]);
  const twins = newState();
  setCount(twins, 2);
  twins[H.ST_CAPS] |= H.CAP_PLAYER_TYPE;
  setType(twins, 0, H.PLAYER_JACOB);
  setType(twins, 1, H.PLAYER_ESAU);
  setActive(twins, 0, 0, 10, 2, 4);
  setPocket(twins, 0, 0, 5, H.POCKET_CARD);
  setBombs(twins, 0, 3, 0);
  setActive(twins, 1, 0, 20, 2, 4);
  hudStates.push(['twins', twins]);
  for (const [name, st] of hudStates) {
    for (const raw of [0, 0x3f000000, 0x3f800000]) {
      const hs = st.slice();
      hs[H.ST_CAPS] |= H.CAP_MGR_OPTIONS;
      hs[H.ST_HUD_OFFSET] = raw;
      for (const [x, y] of probePoints) {
        eq(R.hudHit(hs, x, y, 2), H.HOT_NONE,
          `pad toggle clear of HUD hotspots (${name} offset ${raw})`);
        eq(R.barHit(hs, x, y, 2), 'NONE',
          `pad toggle clear of item bar (${name} offset ${raw})`);
      }
    }
  }
}

function testPhysicalPadMapping(R) {
  eq(R.triggerAxis(0), 0, 'trigger released axis 0 resets to 0');
  eq(R.triggerAxis(1), 255, 'trigger full axis -> 255');
  eq(R.triggerAxis(-1), 0, 'trigger negative clamps to 0');
  eq(R.triggerAxis(2), 255, 'trigger >1 clamps to 255');
  eq(R.triggerAxis(0.5), 127, 'trigger half axis -> 127');
  eq(R.triggerAxis(0.25), 63, 'trigger quarter axis -> 63');
  eq(R.triggerAxis(0.1), 25, 'trigger small axis -> 25');

  eq(R.triggerCombine(-1, 0), 255, 'held L2 survives motion sample with zero trigger axes');
  eq(R.triggerCombine(-2, 0), 255, 'held R2 survives motion sample with zero trigger axes');
  eq(R.triggerCombine(-1, 0.25), 255, 'held L2 max-combines with partial trigger axis');
  eq(R.triggerCombine(-2, 0.5), 255, 'held R2 max-combines with partial trigger axis');
  eq(R.triggerCombine(-1, 1), 255, 'held L2 with full axis stays 255');
  eq(R.triggerCombine(0, 0.5), 127, 'no held key uses trigger axis');
  eq(R.triggerCombine(0, 0), 0, 'trigger release resets to 0');
  eq(R.triggerCombine(-1, 0), 255, 'held L2 still active before release');
  eq(R.triggerCombine(0, 0), 0, 'released L2 falls back to 0 axis');

  eq(R.hatBits(0, 0), 0, 'hat neutral');
  eq(R.hatBits(0, -1), 1, 'hat up');
  eq(R.hatBits(0, 1), 2, 'hat down');
  eq(R.hatBits(-1, 0), 4, 'hat left');
  eq(R.hatBits(1, 0), 8, 'hat right');
  eq(R.hatBits(-1, -1), 5, 'hat up-left diagonal');
  eq(R.hatBits(1, 1), 10, 'hat down-right diagonal');
  eq(R.hatBits(0.4, 0.4), 0, 'hat inside deadzone');
  eq(R.hatBits(0.6, 0.6), 10, 'hat above threshold diagonal');

  // Reference key-based sticks: move = WASD (bits 0..3), fire = arrows (bits 4..7)
  eq(R.stickKeyBits(false, 0), 2, 'move right -> D');
  eq(R.stickKeyBits(false, 2), 8, 'move down -> S');
  eq(R.stickKeyBits(false, 4), 1, 'move left -> A');
  eq(R.stickKeyBits(false, 6), 4, 'move up -> W');
  eq(R.stickKeyBits(false, 1), 10, 'move right-down -> D+S');
  eq(R.stickKeyBits(false, 3), 9, 'move left-down -> A+S');
  eq(R.stickKeyBits(false, 5), 5, 'move left-up -> A+W');
  eq(R.stickKeyBits(false, 7), 6, 'move right-up -> D+W');
  eq(R.stickKeyBits(true, 0), 128, 'fire right -> Right arrow');
  eq(R.stickKeyBits(true, 1), 32, 'fire down -> Down arrow');
  eq(R.stickKeyBits(true, 2), 64, 'fire left -> Left arrow');
  eq(R.stickKeyBits(true, 3), 16, 'fire up -> Up arrow');
  eq(R.stickKeyBits(false, -1), 0, 'move neutral -> no keys');
  eq(R.stickKeyBits(true, -1), 0, 'fire neutral -> no keys');
}

function testAtlasBackAndManifest(R) {
  eq(R.sourceRect(32, 0, 32), '32,0,32,32', 'active atlas rect from manifest at');
  eq(R.sourceRect(0, 0, 0), 'NONE', 'invalid cell has no atlas rect');

  const bl = numsCsv(R.backLayout(2, 30, 36));
  close(bl[0], 6, 1e-4, 'backLayout x');
  close(bl[1], 6, 1e-4, 'backLayout y');
  close(bl[2], 26, 1e-4, 'backLayout min 52 css px width');
  close(bl[3], 31.2, 0.02, 'backLayout preserves aspect');
  const bl2 = numsCsv(R.backLayout(1, 120, 60));
  close(bl2[2], 60, 1e-4, 'backLayout uses half source width');
  close(bl2[3], 30, 1e-4, 'backLayout 2:1 aspect');
  eq(R.backHit(2, 2, 2, 30, 36), 1, 'back sticker hit inside padding');
  eq(R.backHit(0.5, 2, 2, 30, 36), 0, 'back sticker hit outside padding');
  eq(R.backHit(36.5, 40, 2, 30, 36), 1, 'back sticker lower padded hit');
  eq(R.backHit(38, 20, 2, 30, 36), 0, 'back sticker right outside padding');

  const manifestExpected = [
    'ok', 'cell=32', 'act7=32,0', 'max7=4', 'card5=8,1,16,24',
    'pill1=0,0,16,24', 'front5=2,2,16,24', 'bomb=0,0,32,32',
    'golden=32,0,32,32', 'pause=0,0,52,49', 'twin=56,0,52,49',
    'back=112,0,30,36', 'size=16,32', 'empty=0,0', 'full=16,0',
    'ov4=0,32', 'font=hud-font.fnt,hud-font_0.png',
    'sheets=a.png,p.png,f.png,b.png,m.png,c.png',
  ].join('|');
  eq(R.manifest(MANIFEST_JSON), manifestExpected,
    'pack-present manifest parse: atlas cells, frames, chargebar, font');

  eq(R.manifest('{not json'), 'fallback', 'malformed manifest -> vector fallback');
  const wrongFormat = JSON.parse(MANIFEST_JSON);
  wrongFormat.format = 'isaac-touch-hud-1';
  eq(R.manifest(JSON.stringify(wrongFormat)), 'fallback', 'wrong format -> fallback');
  const noCharge = JSON.parse(MANIFEST_JSON);
  delete noCharge.chargebar;
  eq(R.manifest(JSON.stringify(noCharge)), 'fallback', 'missing chargebar sheet -> fallback');
  const noItems = JSON.parse(MANIFEST_JSON);
  noItems.actives.items = {};
  eq(R.manifest(JSON.stringify(noItems)), 'fallback',
    'empty actives items (incomplete pack) -> fallback');
  const badAt = JSON.parse(MANIFEST_JSON);
  badAt.actives.items['7'].at = [32];
  eq(R.manifest(JSON.stringify(badAt)), 'fallback', 'invalid atlas at -> fallback');
  const noFont = JSON.parse(MANIFEST_JSON);
  delete noFont.font.png;
  eq(R.manifest(JSON.stringify(noFont)), 'fallback', 'missing font sheet entry -> fallback');
}

function testMenuCoreSchemaAndReadLayer(R) {
  const expectedSchema = [
    'WALK_LIMIT=14',
    'WALK_RETRY_FRAMES=10',
    'CONFIRM_SETTLE_FRAMES=32',
    'CURSOR_SETTLE_FRAMES=12',
    'TWO_FINGER_MS=400',
    'FRAME_MS=33',
    'PAUSE_PITCH=19.000000',
    'PAUSE_OPTIONS_TOP=72.000000',
    'PAUSE_OPTIONS_PITCH=23.000000',
    'PAUSE_REACH=13.000000',
    'KEY_SPACE=1',
    'KEY_Q=2',
    'KEY_CTRL=3',
    'KEY_E=4',
    'KEY_TAB=5',
    'KEY_ESC=6',
    'KEY_UP=7',
    'KEY_DOWN=8',
    'KEY_LEFT=9',
    'KEY_RIGHT=10',
    'KEY_ENTER=11',
    'MENU_NONE=0',
    'MENU_KEY=1',
    'MENU_CONFIRM=2',
    'MENU_WALK=3',
    'ST_MENU_VIEW_Y=8',
    'ST_MENU_SAVE_CURSOR=9',
    'ST_MENU_GAME_CURSOR=10',
    'ST_MENU_OPTIONS_CURSOR=11',
    'ST_CHAR_SEED_ENTRY=12',
    'ST_CHAR_DIFFICULTY=13',
    'ST_CHAR_CURSOR=14',
    'ST_PAUSE_STATE=15',
    'ST_PAUSE_CURSOR=16',
    'ST_PAUSE_OPTIONS_CURSOR=17',
    'ST_PAUSE_OPTIONS_SCROLL=18',
    'CAP_PAUSE=8',
    'CAP_MENU=16',
    'MENU_KEYBOARD=4',
    'WALK_VERTICAL=0',
    'WALK_HORIZONTAL=1',
    'WALK_SAVES=2',
    'SCREEN_TITLE=1',
    'SCREEN_SAVES=2',
    'SCREEN_GAME=3',
    'SCREEN_CHARACTER=5',
    'SCREEN_CHALLENGES=7',
    'SCREEN_STATS=9',
    'SCREEN_OPTIONS=10',
    'SCREEN_MODS=16',
    'SCREEN_ONLINE=19',
    'MAIN_PITCH=22.000000',
    'MAIN_REACH=15.000000',
    'OPTIONS_TOP=72.000000',
    'OPTIONS_PITCH=20.000000',
    'OPTIONS_THRESHOLD=262.000000',
    'OPTIONS_MAX_ROW=22',
    'CHAR_DIFF_TOP=136.000000',
    'CHAR_DIFF_PITCH=21.000000',
    'CHAR_DIFF_MAX=3',
  ].join('|');
  eq(R.menuSchema(), expectedSchema, 'menu core constants and gated schema slots');

  const s = newState();
  s[H.ST_MENU_VIEW_Y] = -1087;
  s[H.ST_MENU_SAVE_CURSOR] = 2;
  s[H.ST_MENU_GAME_CURSOR] = 5;
  s[H.ST_MENU_OPTIONS_CURSOR] = 7;
  s[H.ST_CHAR_SEED_ENTRY] = 1;
  s[H.ST_CHAR_DIFFICULTY] = 2;
  s[H.ST_CHAR_CURSOR] = 4;
  s[H.ST_PAUSE_STATE] = 1;
  s[H.ST_PAUSE_CURSOR] = 3;
  s[H.ST_PAUSE_OPTIONS_CURSOR] = 6;
  s[H.ST_PAUSE_OPTIONS_SCROLL] = -46;
  s[H.ST_CAPS] = 0;

  eq(R.readField('viewY', s), 0, 'menu viewY gated -> 0');
  eq(R.readField('saveCursor', s), -1, 'save cursor gated -> unavailable -1');
  eq(R.readField('gameCursor', s), -1, 'game cursor gated -> unavailable -1');
  eq(R.readField('optionsCursor', s), -1, 'options cursor gated -> unavailable -1');
  eq(R.readField('seedEntry', s), 0, 'char seed entry gated -> 0');
  eq(R.readField('difficulty', s), -1, 'char difficulty gated -> unavailable -1');
  eq(R.readField('charCursor', s), -1, 'char cursor gated -> unavailable -1');
  eq(R.readField('pauseState', s), 0, 'pause state gated -> 0');
  eq(R.readField('pauseCursor', s), -1, 'pause cursor gated -> unavailable -1');
  eq(R.readField('pauseOptionsCursor', s), -1, 'pause options cursor gated -> -1');
  eq(R.readField('pauseOptionsScroll', s), 0, 'pause options scroll gated -> 0');
  eq(R.readField('menuCaps', s), 0, 'CAP_MENU clear');
  eq(R.readField('pauseCaps', s), 0, 'CAP_PAUSE clear');
  eq(R.readField('pauseMenuActive', s), 0, 'pause menu inactive while gated');
  eq(R.viewSettled(s, 123), 1, 'viewSettled fallback true when CAP_MENU unavailable');

  s[H.ST_CAPS] |= H.CAP_MENU;
  eq(R.readField('viewY', s), -1087, 'menu viewY reads when CAP_MENU set');
  eq(R.readField('saveCursor', s), 2, 'save cursor reads when CAP_MENU set');
  eq(R.readField('gameCursor', s), 5, 'game cursor reads when CAP_MENU set');
  eq(R.readField('optionsCursor', s), 7, 'options cursor reads when CAP_MENU set');
  eq(R.readField('seedEntry', s), 1, 'char seed entry reads when CAP_MENU set');
  eq(R.readField('difficulty', s), 2, 'char difficulty reads when CAP_MENU set');
  eq(R.readField('charCursor', s), 4, 'char cursor reads when CAP_MENU set');
  eq(R.readField('menuCaps', s), 1, 'CAP_MENU reported');
  eq(R.readField('pauseCaps', s), 0, 'CAP_PAUSE remains gated under CAP_MENU only');
  eq(R.readField('pauseState', s), 0, 'pause state still gated without CAP_PAUSE');
  eq(R.readField('pauseCursor', s), -1, 'pause cursor still unavailable without CAP_PAUSE');
  eq(R.readField('pauseOptionsScroll', s), 0, 'pause scroll still gated');
  eq(R.readField('pauseMenuActive', s), 0, 'pause menu inactive without CAP_PAUSE');
  eq(R.viewSettled(s, -1087), 1, 'viewSettled true when viewY matches last');
  eq(R.viewSettled(s, -1088), 0, 'viewSettled false when viewY changed');

  s[H.ST_CAPS] |= H.CAP_PAUSE;
  eq(R.readField('pauseState', s), 1, 'pause state reads when CAP_PAUSE set');
  eq(R.readField('pauseCursor', s), 3, 'pause cursor reads when CAP_PAUSE set');
  eq(R.readField('pauseOptionsCursor', s), 6, 'pause options cursor reads with CAP_PAUSE');
  eq(R.readField('pauseOptionsScroll', s), -46, 'pause options scroll reads with CAP_PAUSE');
  eq(R.readField('pauseCaps', s), 1, 'CAP_PAUSE reported');
  eq(R.readField('pauseMenuActive', s), 1, 'pause menu active with readable pause state');

  eq(R.confirmReady(31, 12), 0, 'confirm waits 32 frames after paper change');
  eq(R.confirmReady(32, 11), 0, 'confirm waits 12 frames after cursor move');
  eq(R.confirmReady(32, 12), 1, 'confirm ready at both settle thresholds');
  eq(R.confirmReady(40, 20), 1, 'confirm ready past both thresholds');
  eq(R.confirmReady(31, 50), 0, 'confirm blocked only by paper guard');

  eq(R.rowConfirm(2, 1, 39.9), 0, 'different row 39.9 css pitch -> select only (2-tap)');
  eq(R.rowConfirm(2, 1, 40), 1, 'different row 40 css pitch -> confirm on arrival (1-tap)');
  eq(R.rowConfirm(2, 1, 40.1), 1, 'different row 40.1 css pitch -> 1-tap');
  eq(R.rowConfirm(1, 1, 0), 1, 'same row always confirms regardless of pitch');
  eq(R.rowConfirm(1, 1, 39.9), 1, 'same row confirms below 40 pitch (second tap)');
  eq(R.rowConfirm(0, 0, 19), 1, 'same row confirms at pause 19 px pitch');
  eq(R.rowConfirm(-1, 0, 40), 0, 'no target row never confirms');
}

function testMenuRowWalk(R) {
  eq(R.walkKey(0, 3, 1), H.KEY_DOWN, 'vertical walk toward larger row sends down');
  eq(R.walkKey(3, 0, 1), H.KEY_UP, 'vertical walk toward smaller row sends up');
  eq(R.walkKey(2, 2, 1), 0, 'walk key none when already at target');
  eq(R.walkKey(0, 2, 0), H.KEY_RIGHT, 'horizontal walk toward larger column sends right');
  eq(R.walkKey(2, 0, 0), H.KEY_LEFT, 'horizontal walk toward smaller column sends left');
  eq(R.walkKey(-1, 2, 1), 0, 'walk key none when cursor unavailable');
  eq(R.walkOpposite(H.KEY_UP, H.KEY_DOWN), 1, 'up/down are opposite');
  eq(R.walkOpposite(H.KEY_DOWN, H.KEY_UP), 1, 'down/up are opposite');
  eq(R.walkOpposite(H.KEY_LEFT, H.KEY_RIGHT), 1, 'left/right are opposite');
  eq(R.walkOpposite(H.KEY_RIGHT, H.KEY_LEFT), 1, 'right/left are opposite');
  eq(R.walkOpposite(H.KEY_DOWN, H.KEY_DOWN), 0, 'same direction not opposite');
  eq(R.walkOpposite(H.KEY_DOWN, H.KEY_RIGHT), 0, 'orthogonal not opposite');

  // Normal walk: immediate retry after cursor change, 10-frame wait while static
  R.walkNew('w1', 3, true);
  eq(R.walkStep('w1', 0, 0), H.KEY_DOWN, 'walk sends first movement key');
  eq(R.walkStep('w1', 0, 1), 0, 'walk waits while cursor unchanged');
  eq(R.walkStep('w1', 0, 9), 0, 'walk still waiting before 10 frames');
  eq(R.walkStep('w1', 0, 10), H.KEY_DOWN, 'walk retries at 10-frame wait');
  eq(R.walkStep('w1', 1, 11), H.KEY_DOWN, 'walk steps immediately when cursor changes');
  eq(R.walkStep('w1', 2, 12), H.KEY_DOWN, 'walk keeps stepping toward target');
  eq(R.walkStep('w1', 2, 13), 0, 'walk waits before cursor reaches target');
  eq(R.walkStep('w1', 3, 14), 0, 'walk stops emitting once cursor reaches target');
  eq(R.walkDump('w1'), '1|0|4|8|2|22', 'walk done after 4 presses at target');

  // Disabled-row stop: cursor skips target 3 from 2 -> 4; next key would be up
  R.walkNew('skip', 3, true);
  eq(R.walkStep('skip', 0, 0), H.KEY_DOWN, 'skip walk press 1');
  eq(R.walkStep('skip', 1, 1), H.KEY_DOWN, 'skip walk press 2');
  eq(R.walkStep('skip', 2, 2), H.KEY_DOWN, 'skip walk press 3');
  eq(R.walkStep('skip', 4, 3), 0, 'skip past target aborts instead of reversing');
  eq(R.walkDump('skip'), '0|1|3|8|2|12', 'skipped disabled row stops at game cursor');

  // WALK_LIMIT = 14 presses max
  R.walkNew('lim', 5, true);
  for (let k = 0; k < 14; k++) {
    eq(R.walkStep('lim', 0, k * 10), H.KEY_DOWN, `walk retry ${k + 1} within limit`);
  }
  eq(R.walkStep('lim', 0, 140), 0, 'walk aborts after 14 presses');
  eq(R.walkDump('lim'), '0|1|14|8|0|140', 'walk limit reached at 14 presses');

  R.walkNew('same', 2, true);
  eq(R.walkStep('same', 2, 0), 0, 'walk at target emits nothing');
  eq(R.walkDump('same'), '1|0|0|0|-1|0', 'walk immediately done at target');

  R.walkNew('hor', 0, false);
  eq(R.walkStep('hor', 2, 0), H.KEY_LEFT, 'horizontal walk sends left');
}

function testMenuSwipeHoldBack(R) {
  // Swipe anchor lock: 34 css px steps, anchor resets after each pulse
  let anchorX = 200;
  const pulses = [];
  for (const x of [233.9, 234, 250, 268]) {
    const dir = R.swipe(x - anchorX, 0);
    if (dir !== M.SWIPE_NONE) {
      pulses.push(dir);
      anchorX = x;
    }
  }
  eq(pulses.length, 2, '34 css px anchor lock emits two pulses over 68 px');
  ok(pulses.every((d) => d === M.SWIPE_LEFT), 'anchor-locked pulses step left');
  eq(R.swipe(300 - anchorX, 0), M.SWIPE_NONE, 'remaining 32 px below threshold');
  eq(R.swipe(-33.9, 0), M.SWIPE_NONE, 'swipe threshold 33.9 no step');
  eq(R.swipe(-34, 0), M.SWIPE_RIGHT, 'swipe threshold 34 emits one step');
  eq(R.swipe(-40, 33), M.SWIPE_RIGHT, 'dominant horizontal axis wins');
  eq(R.swipe(33, -40), M.SWIPE_DOWN, 'dominant vertical axis wins');

  eq(R.swipeKeyLogical(M.SWIPE_RIGHT), H.KEY_RIGHT, 'SWIPE_RIGHT -> right key');
  eq(R.swipeKeyLogical(M.SWIPE_DOWN), H.KEY_DOWN, 'SWIPE_DOWN -> down key');
  eq(R.swipeKeyLogical(M.SWIPE_LEFT), H.KEY_LEFT, 'SWIPE_LEFT -> left key');
  eq(R.swipeKeyLogical(M.SWIPE_UP), H.KEY_UP, 'SWIPE_UP -> up key');
  eq(R.swipeKeyLogical(M.SWIPE_NONE), 0, 'no swipe -> no key');

  // Hold/tap threshold (menu pointers never tap after HOLD_MS)
  eq(R.tap(449, 0, 0, 0), 1, 'menu tap just below 450 ms');
  eq(R.tap(450, 0, 0, 0), 0, 'menu hold at 450 ms does not tap');
  eq(R.tap(449, 0, 1, 0), 0, 'swiped pointer never taps');
  eq(R.tap(449, 1, 0, 0), 0, 'moved pointer never taps');

  // Two-finger tap < 400 ms (second pointer, no move/swipe)
  eq(R.twoFingerTap(0, 0, 0), 1, 'two-finger tap instant');
  eq(R.twoFingerTap(399, 0, 0), 1, 'two-finger tap just under 400 ms');
  eq(R.twoFingerTap(400, 0, 0), 0, 'two-finger tap at 400 ms rejected');
  eq(R.twoFingerTap(401, 0, 0), 0, 'two-finger tap after 400 ms rejected');
  eq(R.twoFingerTap(100, 1, 0), 0, 'moved second pointer is not a tap');
  eq(R.twoFingerTap(100, 0, 1), 0, 'swiped second pointer is not a tap');
  eq(R.twoFingerTap(-1, 0, 0), 0, 'negative duration rejected');

  // BACK sticker lift on/off (screen 3; layout scale 2, src 30x36)
  const bs = newState();
  bs[H.ST_MENU_SCREEN] = 3;
  eq(R.backRelease(bs, 10, 10, 2, 30, 36), 1, 'BACK lift on sticker fires Escape');
  eq(R.backRelease(bs, 36.5, 40, 2, 30, 36), 1, 'BACK lift on padded edge fires');
  eq(R.backRelease(bs, 0.5, 2, 2, 30, 36), 0, 'BACK lift outside padding cancels');
  eq(R.backRelease(bs, 38, 20, 2, 30, 36), 0, 'BACK lift off sticker range cancels');
  eq(R.backRelease(bs, 10, 10, 2, 30, 36), 1, 'BACK re-press on sticker fires again');
  bs[H.ST_MENU_SCREEN] = 1;
  eq(R.backRelease(bs, 10, 10, 2, 30, 36), 0, 'BACK never fires on title screen');
  bs[H.ST_MENU_SCREEN] = 3;
  bs[H.ST_IN_RUN] = 1;
  eq(R.backRelease(bs, 10, 10, 2, 30, 36), 0, 'BACK never fires in run');
}

function testMenuPageKeyAndSettle(R) {
  // Composed page key: run/menu mode, screen id and pause paper state.
  const menuTitle = R.pageKey(0, 1, 0);
  eq(R.pageKey(0, 1, 0), menuTitle, 'pageKey stable for identical state');
  ok(R.pageKey(0, 2, 0) !== menuTitle, 'pageKey changes with screen id');
  ok(R.pageKey(1, 1, 0) !== menuTitle, 'pageKey changes on run transition');
  ok(R.pageKey(0, 1, 1) !== R.pageKey(0, 1, 2),
    'pause paper and pause options share a screen id but have distinct page keys');
  ok(R.pageKey(0, 3, 0) !== R.pageKey(0, 3, 1),
    'entering pause paper resets the page key');
  ok(R.pageKey(0, 3, 1) !== R.pageKey(0, 3, 2),
    'pause paper -> pause options resets the page key');
  ok(R.pageKey(0, 3, 2) !== R.pageKey(0, 3, 0),
    'leaving pause paper resets the page key');
  ok(R.pageKey(0, 1, 4095) !== R.pageKey(0, 2, 0),
    'pause state bits stay in their field and do not collide with the screen id');
}

function testPausePaperGeometry(R) {
  const act = (s, gx, gy, sc) => R.pauseTap(s, gx, gy, sc).join(',');

  // Pause state is a gated field: unreadable -> reference fallback confirm()
  let s = newState();
  s[H.ST_PAUSE_STATE] = 1;
  eq(act(s, 200, 188, 1), String(H.MENU_CONFIRM),
    'pause state gated -> documented confirm() fallback');

  // Pause paper state 1: rows 188/208/226/245, 19 px pitch
  s = newState();
  s[H.ST_CAPS] |= H.CAP_PAUSE;
  s[H.ST_PAUSE_STATE] = 1;
  s[H.ST_PAUSE_CURSOR] = 1;
  eq(act(s, 100, 100, 1), '1,' + H.KEY_ESC, 'pause clear left of paper resumes');
  eq(act(s, 365, 200, 1), '1,' + H.KEY_ESC, 'pause clear right of paper resumes');
  eq(act(s, 200, 149, 1), '1,' + H.KEY_ESC, 'pause clear above paper resumes');
  eq(act(s, 140, 188, 1), '0', 'pause near left margin does nothing');
  eq(act(s, 164.9, 188, 1), '0', 'pause near left margin edge does nothing');
  eq(act(s, 339.9, 188, 1), '3,0,0', 'pause rows live up to x 340');
  eq(act(s, 340, 188, 1), '0', 'pause near right margin does nothing');
  eq(act(s, 364.9, 188, 1), '0', 'pause near right margin edge does nothing');
  eq(act(s, 165, 188, 1), '3,0,0', 'pause row 0 select-only at 19 px pitch (<40)');
  eq(act(s, 200, 208, 1), '2', 'pause row 1 already selected confirms');
  eq(act(s, 200, 226, 1), '3,2,0', 'pause row 2 select-only');
  eq(act(s, 200, 245, 1), '3,3,0', 'pause row 3 select-only');
  eq(act(s, 200, 175, 1), '3,0,0', 'pause row 0 within 13 px reach');
  eq(act(s, 200, 174, 1), '0', 'pause beyond 13 px reach does nothing');
  eq(act(s, 200, 188, 2), '3,0,0', 'pause 19*2=38 css pitch still 2-tap');
  eq(act(s, 200, 188, 2.2), '3,0,1', 'pause 19*2.2=41.8 css pitch 1-tap confirm');
  s[H.ST_PAUSE_CURSOR] = 0;
  eq(act(s, 200, 188, 1), '2', 'pause same row confirms even below pitch');
  s[H.ST_PAUSE_CURSOR] = 3;
  eq(act(s, 200, 245, 1), '2', 'pause row 3 selected confirms');

  // Pause options state 2: 23 px rows, scroll offset, left/right on selected
  s = newState();
  s[H.ST_CAPS] |= H.CAP_PAUSE;
  s[H.ST_PAUSE_STATE] = 2;
  s[H.ST_PAUSE_OPTIONS_CURSOR] = 3;
  s[H.ST_PAUSE_OPTIONS_SCROLL] = 0;
  eq(act(s, 104, 200, 1), '1,' + H.KEY_ESC, 'pause options left outside escapes');
  eq(act(s, 380, 200, 1), '1,' + H.KEY_ESC, 'pause options right outside escapes');
  eq(act(s, 105, 72, 1), '0', 'pause options left margin does nothing');
  eq(act(s, 134.9, 72, 1), '0', 'pause options left margin edge does nothing');
  eq(act(s, 350, 72, 1), '0', 'pause options right margin does nothing');
  eq(act(s, 379.9, 72, 1), '0', 'pause options right margin edge does nothing');
  eq(act(s, 135, 72, 1), '3,0,0', 'pause options row 0 walks');
  eq(act(s, 200, 95, 1), '3,1,0', 'pause options row 1 walks at 23 px pitch');
  eq(act(s, 200, 118, 1), '3,2,0', 'pause options row 2 walks');
  eq(act(s, 200, 141, 1), '1,' + H.KEY_LEFT, 'pause options selected row left half -> left');
  eq(act(s, 261.9, 141, 1), '1,' + H.KEY_LEFT, 'pause options left threshold below 262');
  eq(act(s, 262, 141, 1), '1,' + H.KEY_RIGHT, 'pause options selected row right half -> right');
  eq(act(s, 349, 141, 1), '1,' + H.KEY_RIGHT, 'pause options usable up to x 350');
  eq(act(s, 200, 60, 1), '0', 'pause options negative row does nothing');
  s[H.ST_PAUSE_OPTIONS_CURSOR] = 0;
  eq(act(s, 200, 72, 1), '2', 'pause options row 0 selected confirms');
  eq(act(s, 300, 95, 1), '3,1,0', 'pause options row 1 walks without confirm');
  s[H.ST_PAUSE_OPTIONS_SCROLL] = -46;
  s[H.ST_PAUSE_OPTIONS_CURSOR] = 2;
  eq(act(s, 200, 26, 1), '3,0,0', 'pause options scrolled row 0');
  eq(act(s, 200, 49, 1), '3,1,0', 'pause options scrolled row 1');
  eq(act(s, 200, 72, 1), '1,' + H.KEY_LEFT, 'pause options scrolled row 2 selected');

  // Other pause states -> Escape
  s = newState();
  s[H.ST_CAPS] |= H.CAP_PAUSE;
  s[H.ST_PAUSE_STATE] = 3;
  eq(act(s, 200, 188, 1), '1,' + H.KEY_ESC, 'other pause state 3 -> Escape');
  s[H.ST_PAUSE_STATE] = 0;
  eq(act(s, 200, 188, 1), '1,' + H.KEY_ESC, 'other pause state 0 -> Escape');
}

function testMenuPerScreenRouting(R) {
  const act = (s, screen, gx, gy, sc = 2) => R.menuTap(s, screen, gx, gy, sc).join(',');

  // Title: any tap confirms (Enter), no BACK.
  let s = newState();
  eq(act(s, H.SCREEN_TITLE, 240, 135, 2), '2', 'title any tap confirms');
  eq(act(s, H.SCREEN_TITLE, 0, 0, 1), '2', 'title corner still confirms');
  eq(act(s, H.SCREEN_TITLE, 479.9, 269.9, 3), '2', 'title far corner confirms');
  eq(act(s, H.SCREEN_TITLE, -5, 300, 2), '2', 'title out-of-picture tap confirms');

  // SAVES with CAP_MENU clear: BACK/SELECT direct, cursor targets fail closed.
  s = newState();
  eq(act(s, H.SCREEN_SAVES, 10, 210), '1,6', 'saves BACK paper sends Escape');
  eq(act(s, H.SCREEN_SAVES, 50, 210), '1,6', 'saves BACK paper precedes column 0');
  eq(act(s, H.SCREEN_SAVES, 400, 200), '2', 'saves SELECT paper confirms');
  eq(act(s, H.SCREEN_SAVES, 410, 200), '2', 'saves SELECT paper precedes column 2');
  eq(act(s, H.SCREEN_SAVES, 50, 100), '2', 'saves column 0 gated fallback confirm');
  eq(act(s, H.SCREEN_SAVES, 200, 100), '2', 'saves column 1 gated fallback confirm');
  eq(act(s, H.SCREEN_SAVES, 200, 240), '0', 'saves EDIT strip gated does nothing');
  eq(act(s, H.SCREEN_SAVES, 20, 100), '0', 'saves left of columns none');
  eq(act(s, H.SCREEN_SAVES, 310, 100), '0', 'saves gap between columns none');
  eq(act(s, H.SCREEN_SAVES, 450, 100), '0', 'saves right of columns none');

  // SAVES with CAP_MENU set: columns, EDIT strip and cursor-based walk.
  s = newState();
  s[H.ST_CAPS] |= H.CAP_MENU;
  s[H.ST_MENU_SAVE_CURSOR] = 0;
  eq(act(s, H.SCREEN_SAVES, 10, 210), '1,6', 'saves BACK still first with CAP_MENU');
  eq(act(s, H.SCREEN_SAVES, 400, 200), '2', 'saves SELECT still before columns');
  eq(act(s, H.SCREEN_SAVES, 40, 100), '2', 'saves selected column confirms');
  eq(act(s, H.SCREEN_SAVES, 100, 214.9), '2', 'saves columns include y up to 215');
  eq(act(s, H.SCREEN_SAVES, 100, 215), '0', 'saves columns end at y 215');
  eq(act(s, H.SCREEN_SAVES, 34.9, 100), '0', 'saves column starts at x 35');
  eq(act(s, H.SCREEN_SAVES, 35, 100), '2', 'saves x35 is column 0');
  eq(act(s, H.SCREEN_SAVES, 159.9, 100), '2', 'saves column 0 ends at 160');
  eq(act(s, H.SCREEN_SAVES, 160, 100), '0', 'saves gap 160..175 none');
  eq(act(s, H.SCREEN_SAVES, 175, 100), '3,1,1,2', 'saves column 1 walks right');
  eq(act(s, H.SCREEN_SAVES, 304.9, 100), '3,1,1,2', 'saves column 1 end x305');
  eq(act(s, H.SCREEN_SAVES, 305, 100), '0', 'saves gap 305..318 none');
  eq(act(s, H.SCREEN_SAVES, 318, 100), '3,2,1,2', 'saves column 2 walks right');
  eq(act(s, H.SCREEN_SAVES, 444.9, 100), '3,2,1,2', 'saves column 2 end x445');
  eq(act(s, H.SCREEN_SAVES, 445, 100), '0', 'saves right of column 2 none');
  eq(act(s, H.SCREEN_SAVES, 200, 25), '3,1,1,2', 'saves columns start y25');
  eq(act(s, H.SCREEN_SAVES, 200, 24.9), '0', 'saves above y25 none');
  eq(act(s, H.SCREEN_SAVES, 200, 240), '3,3,1,2', 'saves EDIT strip walks to target 3');
  eq(act(s, H.SCREEN_SAVES, 110, 222), '3,3,1,2', 'saves EDIT strip starts x110 y222');
  eq(act(s, H.SCREEN_SAVES, 109.9, 240), '0', 'saves EDIT strip left none');
  eq(act(s, H.SCREEN_SAVES, 360, 240), '0', 'saves EDIT strip right none');
  eq(act(s, H.SCREEN_SAVES, 359.9, 267.9), '3,3,1,2', 'saves EDIT strip end');
  s[H.ST_MENU_SAVE_CURSOR] = 3;
  eq(act(s, H.SCREEN_SAVES, 200, 240), '2', 'saves EDIT strip selected confirms');
  eq(act(s, H.SCREEN_SAVES, 200, 100), '3,1,1,2', 'saves file column from EDIT walks');
  s[H.ST_MENU_SAVE_CURSOR] = 2;
  eq(act(s, H.SCREEN_SAVES, 40, 100), '3,0,1,2', 'saves column 0 walks left');
  s[H.ST_MENU_SAVE_CURSOR] = -1;
  eq(act(s, H.SCREEN_SAVES, 40, 100), '0', 'saves invalid cursor fails closed');

  // Main menu with CAP_MENU clear: MODS paper direct, rows fallback confirm.
  s = newState();
  eq(act(s, H.SCREEN_GAME, 340, 180), '1,5', 'main MODS paper Tab');
  eq(act(s, H.SCREEN_GAME, 200, 90), '2', 'main row gated fallback confirm');
  eq(act(s, H.SCREEN_GAME, 200, 50), '0', 'main between rows none');
  eq(act(s, H.SCREEN_GAME, 10, 90), '0', 'main left of rows none');

  // Main menu with CAP_MENU set: row walk, pitch threshold, MODS precedence.
  s = newState();
  s[H.ST_CAPS] |= H.CAP_MENU;
  s[H.ST_MENU_GAME_CURSOR] = 0;
  eq(act(s, H.SCREEN_GAME, 200, 68), '2', 'main selected row confirms');
  eq(act(s, H.SCREEN_GAME, 200, 90, 2), '3,1,1', 'main 44 css pitch walks and confirms');
  eq(act(s, H.SCREEN_GAME, 200, 90, 1.8), '3,1,0', 'main 39.6 css pitch selects only');
  eq(act(s, H.SCREEN_GAME, 200, 90, 1.82), '3,1,1', 'main 40.04 css pitch confirms');
  eq(act(s, H.SCREEN_GAME, 200, 90, 1.81), '3,1,0', 'main 39.82 css pitch selects only');
  s[H.ST_MENU_GAME_CURSOR] = 1;
  eq(act(s, H.SCREEN_GAME, 200, 90, 1.8), '2', 'main second tap confirms selected row');
  eq(act(s, H.SCREEN_GAME, 200, 68, 2), '3,0,1', 'main row 0 walks upward');
  eq(act(s, H.SCREEN_GAME, 200, 158, 2), '3,4,1', 'main row 4 walks');
  // MODS paper precedence over rows (check duplicate in overlap).
  s[H.ST_MENU_GAME_CURSOR] = 0;
  eq(act(s, H.SCREEN_GAME, 335, 180, 2), '1,5', 'main MODS paper beats row overlap');
  eq(act(s, H.SCREEN_GAME, 330, 150, 2), '1,5', 'main MODS paper starts 330,150');
  eq(act(s, H.SCREEN_GAME, 329, 180, 2), '3,5,1', 'main row works left of MODS paper');
  eq(act(s, H.SCREEN_GAME, 330, 149, 2), '3,4,1', 'main row works above MODS paper');
  eq(act(s, H.SCREEN_GAME, 464.9, 180, 2), '1,5', 'main MODS paper ends 465');
  eq(act(s, H.SCREEN_GAME, 465, 180, 2), '0', 'main right of MODS paper none');
  // Row bounds and 15 px reach.
  s[H.ST_MENU_GAME_CURSOR] = 1;
  eq(act(s, H.SCREEN_GAME, 119, 68, 2), '0', 'main row starts x120');
  eq(act(s, H.SCREEN_GAME, 120, 68, 2), '3,0,1', 'main x120 row walk');
  eq(act(s, H.SCREEN_GAME, 344.9, 68, 2), '3,0,1', 'main row up to x345');
  eq(act(s, H.SCREEN_GAME, 345, 68, 2), '0', 'main row ends x345');
  eq(act(s, H.SCREEN_GAME, 200, 53, 2), '3,0,1', 'main row reach 15 px');
  eq(act(s, H.SCREEN_GAME, 200, 52.9, 2), '0', 'main beyond 15 px none');
  eq(act(s, H.SCREEN_GAME, 200, 40, 2), '0', 'main y40 no row in reach');
  eq(act(s, H.SCREEN_GAME, 200, 214.9, 2), '0', 'main y below last row none');
  eq(act(s, H.SCREEN_GAME, 200, 215, 2), '0', 'main y ends 215');
  eq(act(s, H.SCREEN_GAME, 260, 180, 2), '3,5,1', 'main row 5 within reach');
  s[H.ST_MENU_GAME_CURSOR] = -1;
  eq(act(s, H.SCREEN_GAME, 200, 90, 2), '0', 'main invalid cursor fails closed');

  // Options with CAP_MENU clear: viewY fallback (-1080+1080=0) and gating.
  s = newState();
  s[H.ST_MENU_VIEW_Y] = -5000;
  eq(act(s, H.SCREEN_OPTIONS, 200, 72), '2', 'options gated uses fallback scroll 0');
  eq(act(s, H.SCREEN_OPTIONS, 200, 61), '0', 'options gated negative row none');
  eq(act(s, H.SCREEN_OPTIONS, 119, 72), '0', 'options left of x120 none');
  eq(act(s, H.SCREEN_OPTIONS, 365, 72), '0', 'options x365 none');

  // Options with CAP_MENU set: rows, scroll, selected left/right, row bound.
  s = newState();
  s[H.ST_CAPS] |= H.CAP_MENU;
  s[H.ST_MENU_VIEW_Y] = -1080; // scroll 0
  s[H.ST_MENU_OPTIONS_CURSOR] = 0;
  eq(act(s, H.SCREEN_OPTIONS, 120, 72), '2', 'options row 0 selected confirms');
  eq(act(s, H.SCREEN_OPTIONS, 364.9, 72), '2', 'options x up to 365');
  eq(act(s, H.SCREEN_OPTIONS, 200, 82), '3,1,0', 'options row 1 walks');
  eq(act(s, H.SCREEN_OPTIONS, 200, 81.9), '2', 'options 9.9 px still row 0');
  eq(act(s, H.SCREEN_OPTIONS, 200, 61), '0', 'options negative row none');
  eq(act(s, H.SCREEN_OPTIONS, 200, 512), '3,22,0', 'options row 22 walks');
  eq(act(s, H.SCREEN_OPTIONS, 200, 532), '0', 'options row 23 invalid none');
  s[H.ST_MENU_OPTIONS_CURSOR] = 3;
  eq(act(s, H.SCREEN_OPTIONS, 200, 132), '1,9', 'options selected row left half sends left');
  eq(act(s, H.SCREEN_OPTIONS, 261.9, 132), '1,9', 'options left threshold below 262');
  eq(act(s, H.SCREEN_OPTIONS, 262, 132), '1,10', 'options right threshold at 262');
  eq(act(s, H.SCREEN_OPTIONS, 200, 72), '3,0,0', 'options row 0 walks from row 3');
  eq(act(s, H.SCREEN_OPTIONS, 200, 92), '3,1,0', 'options row 1 walks from row 3');
  s[H.ST_MENU_VIEW_Y] = -1126; // scroll -46
  eq(act(s, H.SCREEN_OPTIONS, 200, 72), '3,2,0', 'options scroll -46 maps y72 to row 2');
  s[H.ST_MENU_OPTIONS_CURSOR] = 22;
  s[H.ST_MENU_VIEW_Y] = -1500; // scroll -420
  eq(act(s, H.SCREEN_OPTIONS, 200, 92), '1,9', 'options scrolled row 22 selected left');
  eq(act(s, H.SCREEN_OPTIONS, 200, 112), '0', 'options scrolled row 23 invalid');
  s[H.ST_MENU_OPTIONS_CURSOR] = -1;
  eq(act(s, H.SCREEN_OPTIONS, 200, 72), '0', 'options invalid cursor fails closed');

  // MODS: Tab paper precedence over the list paper, fixed regions.
  s = newState();
  eq(act(s, H.SCREEN_MODS, 270, 0), '1,5', 'mods Tab paper starts x270 y<80');
  eq(act(s, H.SCREEN_MODS, 414.9, 79.9), '1,5', 'mods Tab paper upper edge');
  eq(act(s, H.SCREEN_MODS, 269.9, 50), '2', 'mods left of Tab falls to list paper');
  eq(act(s, H.SCREEN_MODS, 269.9, 10), '0', 'mods above list none');
  eq(act(s, H.SCREEN_MODS, 321, 50), '1,5', 'mods Tab paper extends to x415');
  eq(act(s, H.SCREEN_MODS, 415, 50), '0', 'mods Tab paper ends x415');
  eq(act(s, H.SCREEN_MODS, 280, 50), '1,5', 'mods Tab wins overlap with list');
  eq(act(s, H.SCREEN_MODS, 100, 80), '2', 'mods list paper confirms');
  eq(act(s, H.SCREEN_MODS, 70, 20), '2', 'mods list paper starts 70,20');
  eq(act(s, H.SCREEN_MODS, 319.9, 239.9), '2', 'mods list paper ends 320,240');
  eq(act(s, H.SCREEN_MODS, 69.9, 100), '0', 'mods left of list none');
  eq(act(s, H.SCREEN_MODS, 320, 100), '0', 'mods right of list none');
  eq(act(s, H.SCREEN_MODS, 100, 240), '0', 'mods below list none');
  eq(act(s, H.SCREEN_MODS, 350, 100), '0', 'mods outside papers none');

  // Character select with CAP_MENU clear: geometry direct, seed entry ignored.
  s = newState();
  s[H.ST_CHAR_SEED_ENTRY] = 1;
  s[H.ST_CHAR_DIFFICULTY] = 2;
  eq(act(s, H.SCREEN_CHARACTER, 400, 50), '1,5', 'char seed paper Tab (gated seed entry)');
  eq(act(s, H.SCREEN_CHARACTER, 340, 30), '1,5', 'char seed paper starts 340,30');
  eq(act(s, H.SCREEN_CHARACTER, 474.9, 104.9), '1,5', 'char seed paper ends 475,105');
  eq(act(s, H.SCREEN_CHARACTER, 345, 80), '1,5', 'char seed paper precedes right arrow');
  eq(act(s, H.SCREEN_CHARACTER, 350, 150), '0', 'char difficulty gated does nothing');
  eq(act(s, H.SCREEN_CHARACTER, 349.9, 150), '1,10', 'char right arrow before difficulty edge');
  eq(act(s, H.SCREEN_CHARACTER, 205, 60), '2', 'char centre confirm');
  eq(act(s, H.SCREEN_CHARACTER, 274.9, 174.9), '2', 'char centre confirm ends 275,175');
  eq(act(s, H.SCREEN_CHARACTER, 120, 40), '1,9', 'char left arrow starts 120,40');
  eq(act(s, H.SCREEN_CHARACTER, 204.9, 199.9), '1,9', 'char left arrow ends 205,200');
  eq(act(s, H.SCREEN_CHARACTER, 275, 40), '1,10', 'char right arrow starts 275,40');
  eq(act(s, H.SCREEN_CHARACTER, 349.9, 199.9), '1,10', 'char right arrow ends 350,200');
  eq(act(s, H.SCREEN_CHARACTER, 50, 250), '1,6', 'char lower-left Escape');
  eq(act(s, H.SCREEN_CHARACTER, 10, 100), '0', 'char out-of-region none');
  eq(act(s, H.SCREEN_CHARACTER, 300, 220), '0', 'char below regions none');

  // Character select with CAP_MENU set: seed entry open, difficulty walk.
  s = newState();
  s[H.ST_CAPS] |= H.CAP_MENU;
  s[H.ST_CHAR_DIFFICULTY] = 2;
  eq(act(s, H.SCREEN_CHARACTER, 350, 150), '3,1,0', 'char difficulty row 1 walks');
  eq(act(s, H.SCREEN_CHARACTER, 350, 136), '3,0,0', 'char difficulty row 0 walks');
  eq(act(s, H.SCREEN_CHARACTER, 350, 199.9), '3,3,0', 'char difficulty clamps to row 3');
  eq(act(s, H.SCREEN_CHARACTER, 350, 112), '3,0,0', 'char difficulty clamps to row 0');
  eq(act(s, H.SCREEN_CHARACTER, 350, 188), '0', 'char difficulty selected row no confirm');
  eq(act(s, H.SCREEN_CHARACTER, 479.9, 150), '3,1,0', 'char difficulty right edge');
  eq(act(s, H.SCREEN_CHARACTER, 350, 111.9), '0', 'char just above difficulty none');
  s[H.ST_CHAR_DIFFICULTY] = 1;
  eq(act(s, H.SCREEN_CHARACTER, 350, 146.5), '0', 'char difficulty 146.5 rounds to row 1');
  s[H.ST_CHAR_DIFFICULTY] = 0;
  eq(act(s, H.SCREEN_CHARACTER, 350, 112), '0', 'char difficulty row 0 selected');
  s[H.ST_CHAR_DIFFICULTY] = 2;
  s[H.ST_CHAR_SEED_ENTRY] = 1;
  eq(act(s, H.SCREEN_CHARACTER, 140, 0), '4', 'char seed entry open re-summons keyboard');
  eq(act(s, H.SCREEN_CHARACTER, 319.9, 139.9), '4', 'char seed entry region ends 320,140');
  eq(act(s, H.SCREEN_CHARACTER, 139.9, 50), '1,6', 'char seed entry outside left Escape');
  eq(act(s, H.SCREEN_CHARACTER, 200, 140), '1,6', 'char seed entry below 140 Escape');
  eq(act(s, H.SCREEN_CHARACTER, 400, 50), '1,6', 'char seed entry open beats seed paper');
  eq(act(s, H.SCREEN_CHARACTER, 50, 250), '1,6', 'char seed entry open lower-left Escape');
  s[H.ST_CHAR_SEED_ENTRY] = 0;
  eq(act(s, H.SCREEN_CHARACTER, 10, 100), '0', 'char seed entry closed no Escape outside regions');
  s[H.ST_CHAR_DIFFICULTY] = -1;
  eq(act(s, H.SCREEN_CHARACTER, 350, 150), '0', 'char invalid difficulty cursor fails closed');

  // Challenges, stats, online: generic confirm; no invented row geometry.
  for (const screen of [H.SCREEN_CHALLENGES, H.SCREEN_STATS, H.SCREEN_ONLINE]) {
    s = newState();
    eq(act(s, screen, 240, 135, 2), '2', `screen ${screen} tap generic confirm`);
    eq(act(s, screen, 0, 0, 1), '2', `screen ${screen} corner generic confirm`);
    s[H.ST_CAPS] |= H.CAP_MENU;
    eq(act(s, screen, 479, 269, 3), '2', `screen ${screen} caps tap generic confirm`);
  }
  s = newState();
  eq(act(s, 0, 100, 100, 2), '2', 'screen 0 generic confirm');
  eq(act(s, 4, 100, 100, 2), '2', 'unknown screen 4 generic confirm');
  eq(act(s, 8, 100, 100, 2), '2', 'unknown screen 8 generic confirm');

  // SAVES walker mode: target 3 -> down, cursor 3 -> up, columns left/right.
  R.walkNewMode('save3', 3, H.WALK_SAVES);
  eq(R.walkStep('save3', 0, 0), H.KEY_DOWN, 'saves walk sends down toward EDIT FILE');
  eq(R.walkStep('save3', 0, 1), 0, 'saves walk waits on unchanged cursor');
  eq(R.walkStep('save3', 3, 12), 0, 'saves walk stops at EDIT target');
  eq(R.walkDump('save3'), '1|0|1|8|0|10', 'saves walk dump at EDIT target');
  R.walkNewMode('saveFromEdit', 1, H.WALK_SAVES);
  eq(R.walkStep('saveFromEdit', 3, 0), H.KEY_UP, 'saves walk from EDIT sends up');
  R.walkNewMode('saveRight', 2, H.WALK_SAVES);
  eq(R.walkStep('saveRight', 0, 0), H.KEY_RIGHT, 'saves walk to higher column right');
  eq(R.walkStep('saveRight', 1, 1), H.KEY_RIGHT, 'saves walk continues right');
  eq(R.walkStep('saveRight', 2, 2), 0, 'saves walk stops at column');
  R.walkNewMode('saveLeft', 0, H.WALK_SAVES);
  eq(R.walkStep('saveLeft', 2, 0), H.KEY_LEFT, 'saves walk to lower column left');
}

// ---- Steam Cloud menu (Task 3.7) -----------------------------------------
function makeCloudStatus(opts) {
  opts = opts || {};
  const s = new Array(H.CLOUD_STATUS_LEN).fill(0);
  s[H.CL_SCHEMA] = 1;
  if (opts.flags !== undefined) s[H.CL_FLAGS] = opts.flags;
  if (opts.policy !== undefined) s[H.CL_POLICY] = opts.policy;
  if (opts.live !== undefined) s[H.CL_LIVE] = opts.live;
  if (opts.last !== undefined) s[H.CL_LAST_STATUS] = opts.last;
  if (opts.err !== undefined) s[H.CL_LAST_ERROR] = opts.err;
  if (opts.epoch !== undefined) s[H.CL_LAST_EPOCH] = opts.epoch;
  if (opts.pulled !== undefined) s[H.CL_LAST_PULLED] = opts.pulled;
  if (opts.pushed !== undefined) s[H.CL_LAST_PUSHED] = opts.pushed;
  if (opts.backups !== undefined) s[H.CL_LAST_BACKUPS] = opts.backups;
  if (opts.promptId !== undefined) s[H.CL_PROMPT_ID] = opts.promptId;
  if (opts.promptLocal !== undefined) s[H.CL_PROMPT_LOCAL_MTIME] = opts.promptLocal;
  if (opts.promptRemote !== undefined) s[H.CL_PROMPT_REMOTE_MTIME] = opts.promptRemote;
  return s;
}

function rectsOverlap(a, b) {
  return !(a[0] + a[2] <= b[0] || b[0] + b[2] <= a[0]
    || a[1] + a[3] <= b[1] || b[1] + b[3] <= a[1]);
}

function testCloudMenuGeometry(R) {
  const chip = numsCsv(R.cloudChipRect());
  close(chip[0], 152, 1e-6, 'cloud chip x');
  close(chip[1], 8, 1e-6, 'cloud chip y');
  close(chip[2], 70, 1e-6, 'cloud chip w');
  close(chip[3], 28, 1e-6, 'cloud chip h');
  eq(R.cloudChipVisible(0), 1, 'cloud chip visible outside a run');
  eq(R.cloudChipVisible(1), 0, 'cloud chip hidden inside a run');
  eq(R.cloudChipVisible(0), 1, 'cloud chip restored back on menu');
  eq(R.cloudChipHit(148, 4, 0), 1, 'cloud chip padded hit top-left inclusive');
  eq(R.cloudChipHit(225.9, 39.9, 0), 1, 'cloud chip padded hit bottom-right inside');
  eq(R.cloudChipHit(147.9, 20, 0), 0, 'cloud chip hit left outside padding');
  eq(R.cloudChipHit(170, 3.9, 0), 0, 'cloud chip hit above padding');
  eq(R.cloudChipHit(226, 20, 0), 0, 'cloud chip hit right outside padding');
  eq(R.cloudChipHit(170, 40, 0), 0, 'cloud chip hit below padding');
  eq(R.cloudChipHit(170, 20, 1), 0, 'cloud chip hit rejected in run');

  const padToggle = numsCsv(R.padToggleRect());
  const chipHit = [148, 4, 78, 36];
  ok(!rectsOverlap(chip, padToggle), 'cloud chip clear of pad toggle rect');
  ok(!rectsOverlap(chipHit, padToggle), 'cloud chip padded hit clear of pad toggle');
  const hudRects = [
    ['active', [6, 8, 56, 36]],
    ['pause', [366, 8, 32, 32]],
    ['MAP', [404, 8, 68, 36]],
    ['BACK', [6, 6, 60, 60]],
  ];
  for (const [name, rr] of hudRects) {
    ok(!rectsOverlap(chip, rr), `cloud chip clear of ${name}`);
    ok(!rectsOverlap(chipHit, rr), `cloud chip hit clear of ${name}`);
  }

  const panel = numsCsv(R.cloudPanelRect());
  close(panel[0], 90, 1e-6, 'cloud panel x');
  close(panel[1], 42, 1e-6, 'cloud panel y');
  close(panel[2], 300, 1e-6, 'cloud panel w');
  close(panel[3], 186, 1e-6, 'cloud panel h');
  ok(panel[1] >= chipHit[1] + chipHit[3], 'cloud panel starts below chip hit padding');

  let prevHitBottom = -1;
  let prevRectBottom = -1;
  for (let row = 0; row < H.CLOUD_ROWS; row++) {
    const rr = numsCsv(R.cloudRowRect(row));
    const hit = numsCsv(R.cloudRowHit(row));
    close(rr[0], 98, 1e-6, `cloud row ${row} x`);
    close(rr[1], 46 + row * 26, 1e-6, `cloud row ${row} y`);
    close(rr[2], 284, 1e-6, `cloud row ${row} w`);
    close(rr[3], 26, 1e-6, `cloud row ${row} h`);
    close(hit[0], 94, 1e-6, `cloud row ${row} hit x`);
    close(hit[1], 46 + row * 26, 1e-6, `cloud row ${row} hit y`);
    close(hit[2], 292, 1e-6, `cloud row ${row} hit w`);
    close(hit[3], 26, 1e-6, `cloud row ${row} hit h`);
    ok(rr[0] >= hit[0] && rr[0] + rr[2] <= hit[0] + hit[2]
      && rr[1] >= hit[1] && rr[1] + rr[3] <= hit[1] + hit[3],
      `cloud row ${row} hit contains row rect`);
    ok(rr[1] >= panel[1] && rr[1] + rr[3] <= panel[1] + panel[3],
      `cloud row ${row} inside panel vertically`);
    ok(hit[0] >= panel[0] && hit[0] + hit[2] <= panel[0] + panel[2],
      `cloud row ${row} hit inside panel horizontally`);
    if (row > 0) {
      ok(prevHitBottom <= hit[1], `cloud row ${row} hit does not overlap previous`);
      ok(prevRectBottom <= rr[1], `cloud row ${row} rect does not overlap previous`);
    }
    prevHitBottom = hit[1] + hit[3];
    prevRectBottom = rr[1] + rr[3];
  }
  close(prevHitBottom, 228, 1e-6, 'cloud Close row ends at panel bottom 228');
  close(prevRectBottom, 228, 1e-6, 'cloud Close row rect ends at 228');

  eq(R.cloudRowAt(200, 59), 0, 'cloud rowAt row 0 centre');
  eq(R.cloudRowAt(200, 137), 3, 'cloud rowAt row 3 centre');
  eq(R.cloudRowAt(200, 214), 6, 'cloud rowAt Close row centre');
  eq(R.cloudRowAt(200, 72), 1, 'cloud rowAt boundary belongs to row 1');
  eq(R.cloudRowAt(200, 201.9), 5, 'cloud rowAt just before Close');
  eq(R.cloudRowAt(200, 202), 6, 'cloud rowAt Close starts 202');
  eq(R.cloudRowAt(200, 227.9), 6, 'cloud rowAt Close padded bottom inside');
  eq(R.cloudRowAt(200, 228), -1, 'cloud rowAt panel bottom outside');
  eq(R.cloudRowAt(200, 42.5), -1, 'cloud rowAt panel top margin no row');
  eq(R.cloudRowAt(200, 45.9), -1, 'cloud rowAt above row 0 no row');
  eq(R.cloudRowAt(94, 59), 0, 'cloud rowAt left padded edge inclusive');
  eq(R.cloudRowAt(93.9, 59), -1, 'cloud rowAt left outside no row');
  eq(R.cloudRowAt(385.9, 59), 0, 'cloud rowAt right padded edge inside');
  eq(R.cloudRowAt(386, 59), -1, 'cloud rowAt right outside no row');
  eq(R.cloudRowAt(50, 100), -1, 'cloud rowAt outside panel no row');

  const pr = numsCsv(R.cloudPromptRect());
  close(pr[0], 130, 1e-6, 'cloud prompt x');
  close(pr[1], 87, 1e-6, 'cloud prompt y');
  close(pr[2], 220, 1e-6, 'cloud prompt w');
  close(pr[3], 96, 1e-6, 'cloud prompt h');
  ok(pr[0] >= panel[0] && pr[0] + pr[2] <= panel[0] + panel[2]
    && pr[1] >= panel[1] && pr[1] + pr[3] <= panel[1] + panel[3],
    'cloud prompt inside panel');
  let prevOptBottom = -1;
  for (let i = 0; i < H.CLOUD_PROMPT_CHOICES; i++) {
    const or = numsCsv(R.cloudPromptOptionRect(i));
    close(or[0], 138, 1e-6, `cloud prompt option ${i} x`);
    close(or[1], 111 + i * 22, 1e-6, `cloud prompt option ${i} y`);
    close(or[2], 204, 1e-6, `cloud prompt option ${i} w`);
    close(or[3], 22, 1e-6, `cloud prompt option ${i} h`);
    ok(or[1] >= pr[1] && or[1] + or[3] <= pr[1] + pr[3],
      `cloud prompt option ${i} inside prompt`);
    if (i > 0) ok(prevOptBottom <= or[1], `cloud prompt option ${i} no overlap`);
    prevOptBottom = or[1] + or[3];
  }
  eq(R.cloudPromptOptionAt(240, 122), 0, 'cloud prompt option 0 tap');
  eq(R.cloudPromptOptionAt(240, 144), 1, 'cloud prompt option 1 tap');
  eq(R.cloudPromptOptionAt(240, 166), 2, 'cloud prompt option 2 tap');
  eq(R.cloudPromptOptionAt(240, 133), 1, 'cloud prompt option boundary 133 -> 1');
  eq(R.cloudPromptOptionAt(135, 122), 0, 'cloud prompt option padded left edge');
  eq(R.cloudPromptOptionAt(133, 122), -1, 'cloud prompt option left outside padding');
  eq(R.cloudPromptOptionAt(240, 80), -1, 'cloud prompt tap outside prompt none');
}

function testCloudMenuModel(R) {
  const sync = H.CL_FLAG_SYNC, envOff = H.CL_FLAG_ENV_OFF;
  const present = H.CL_FLAG_AUTH_PRESENT, valid = H.CL_FLAG_AUTH_VALID;
  const inRun = H.CL_FLAG_IN_RUN, busy = H.CL_FLAG_BUSY;
  const goodFlags = sync | present | valid;
  const off = makeCloudStatus();
  const good = makeCloudStatus({ flags: goodFlags });

  eq(R.cloudRowEnabled(H.CLOUD_ROW_SYNC, off), 1, 'sync row enabled always');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, off), 0, 'pull disabled with sync off');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PUSH, off), 0, 'push disabled with sync off');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_POLICY, off), 1, 'policy row enabled');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_TOKEN, off), 0, 'token row read-only');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_LAST, off), 0, 'last row read-only');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_CLOSE, off), 1, 'close row enabled');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, good), 1, 'pull enabled with all gates');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PUSH, good), 1, 'push enabled with all gates');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, makeCloudStatus({ flags: goodFlags | envOff })), 0,
    'pull disabled when env off');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, makeCloudStatus({ flags: sync | valid })), 0,
    'pull disabled when presence flag missing');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, makeCloudStatus({ flags: sync | present })), 0,
    'pull disabled when validity flag clear');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, makeCloudStatus({ flags: goodFlags | inRun })), 0,
    'pull disabled in run');
  eq(R.cloudRowEnabled(H.CLOUD_ROW_PULL, makeCloudStatus({ flags: goodFlags | busy })), 0,
    'pull disabled busy');

  eq(R.cloudGate(off), 'sync off', 'gate reason sync off');
  eq(R.cloudGate(makeCloudStatus({ flags: goodFlags | envOff })), 'env disabled',
    'gate reason env disabled');
  eq(R.cloudGate(makeCloudStatus({ flags: goodFlags | inRun })), 'in run',
    'gate reason in run');
  eq(R.cloudGate(makeCloudStatus({ flags: goodFlags | busy })), 'busy',
    'gate reason busy');
  eq(R.cloudGate(makeCloudStatus({ flags: sync })), 'no token', 'gate reason no token');
  eq(R.cloudGate(makeCloudStatus({ flags: sync | present })), 'token invalid',
    'gate reason token invalid');
  eq(R.cloudGate(good), '', 'gate reason empty when enabled');

  eq(R.cloudSyncText(off), 'Sync: OFF', 'sync text off');
  eq(R.cloudSyncText(good), 'Sync: ON', 'sync text on');
  eq(R.cloudPolicyText(0), 'On conflict: Ask', 'policy text ask');
  eq(R.cloudPolicyText(1), 'On conflict: Keep phone', 'policy text keep phone');
  eq(R.cloudPolicyText(2), 'On conflict: Keep Steam', 'policy text keep Steam');
  eq(R.cloudPolicyText(9), 'On conflict: Ask', 'unknown policy text ask');
  eq(R.cloudTokenText(0), 'Token: not installed', 'token text missing');
  eq(R.cloudTokenText(present), 'Token: invalid', 'token text present invalid');
  eq(R.cloudTokenText(valid), 'Token: not installed', 'validity alone fails closed');
  eq(R.cloudTokenText(present | valid), 'Token: present', 'token text present');

  const errCats = ['none', 'offline', 'timeout', 'no_token', 'token_invalid',
    'sync_disabled', 'env_disabled', 'in_run', 'conflict', 'partial_failure',
    'state_corrupt', 'save_invalid', 'version_mismatch'];
  for (let i = 0; i < errCats.length; i++) {
    eq(R.cloudErrorCat(i), errCats[i], `error category ${i}`);
  }
  eq(R.cloudErrorCat(99), 'unknown', 'unknown error category fixed fallback');

  const resultCases = [
    [0, 0, 0, 'never'],
    [2, 1, 0, 'running'],
    [3, 1, 0, 'conflict'],
    [1, 1, 0, 'synced'],
    [1, 1, 1, 'synced'],
    [1, 2, 9, 'partial/partial_failure'],
    [1, 3, 8, 'conflict/conflict'],
    [1, 4, 7, 'deferred/in_run'],
    [1, 5, 3, 'disabled/no_token'],
    [1, 5, 4, 'disabled/token_invalid'],
    [1, 6, 1, 'failed/offline'],
    [1, 6, 2, 'failed/timeout'],
    [1, 6, 10, 'failed/state_corrupt'],
    [1, 6, 11, 'failed/save_invalid'],
    [1, 6, 12, 'failed/version_mismatch'],
    [1, 77, 0, 'failed'],
    [1, 2, 99, 'partial/unknown'],
  ];
  for (const [live, last, err, expect] of resultCases) {
    eq(R.cloudResultCat(live, last, err), expect,
      `result category live=${live} last=${last} err=${err}`);
  }

  const summarySt = makeCloudStatus({
    live: H.CLOUD_LIVE_IDLE, last: H.CLOUD_ST_SYNCED, err: 0,
    epoch: 1790000000, pulled: 2, pushed: 1, backups: 0,
  });
  eq(R.cloudStatusSummary(summarySt, '2026-12-22 14:03'),
    'Last: synced, 2026-12-22 14:03, pulled 2, pushed 1, backups 0',
    'status summary fixed format with timestamp and counts');
  eq(R.cloudStatusSummary(makeCloudStatus(), '2026-12-22 14:03'),
    'Last: never, pulled 0, pushed 0, backups 0', 'status summary never omits timestamp');
  eq(R.cloudStatusSummary(makeCloudStatus({
    live: H.CLOUD_LIVE_IDLE, last: H.CLOUD_ST_FAILED, err: 1, epoch: 1790000000,
    pulled: -5, pushed: 12000, backups: 3,
  }), '2026-12-22 14:03'),
  'Last: failed/offline, 2026-12-22 14:03, pulled 0, pushed 9999, backups 3',
  'status summary clamps counts and keeps fixed category');

  eq(R.cloudRowText(H.CLOUD_ROW_SYNC, good, ''), 'Sync: ON', 'row text sync');
  eq(R.cloudRowText(H.CLOUD_ROW_PULL, good, ''), 'Pull now', 'row text pull');
  eq(R.cloudRowText(H.CLOUD_ROW_PUSH, good, ''), 'Push now', 'row text push');
  eq(R.cloudRowText(H.CLOUD_ROW_POLICY, makeCloudStatus({ policy: 1 }), ''),
    'On conflict: Keep phone', 'row text policy');
  eq(R.cloudRowText(H.CLOUD_ROW_TOKEN, good, ''), 'Token: present', 'row text token');
  eq(R.cloudRowText(H.CLOUD_ROW_LAST, summarySt, '2026-12-22 14:03'),
    'Last: synced, 2026-12-22 14:03, pulled 2, pushed 1, backups 0', 'row text last');
  eq(R.cloudRowText(H.CLOUD_ROW_CLOSE, good, ''), 'Close', 'row text close');
  eq(R.cloudRowText(99, good, ''), '', 'row text invalid row empty');

  eq(R.cloudFormatEpoch(0), '', 'epoch 0 formats empty');
  eq(R.cloudSelectOpens(599, 0), 0, 'select long press below 600 ms');
  eq(R.cloudSelectOpens(600, 0), 1, 'select long press at 600 ms');
  eq(R.cloudSelectOpens(2000, 1), 0, 'select long press ignored in run');
  eq(R.cloudSelectOpens(0, 0), 0, 'select tap is not long press');

  eq(R.cloudStickFocus(0), 0, 'stick focus neutral');
  eq(R.cloudStickFocus(-0.59), 0, 'stick focus up inside deadzone');
  eq(R.cloudStickFocus(-0.6), -1, 'stick focus up at threshold');
  eq(R.cloudStickFocus(0.6), 1, 'stick focus down at threshold');
  eq(R.cloudStickFocus(1), 1, 'stick focus down full');
  eq(R.cloudStickAdjust(0), 0, 'stick adjust neutral');
  eq(R.cloudStickAdjust(-0.6), -1, 'stick adjust left at threshold');
  eq(R.cloudStickAdjust(0.6), 1, 'stick adjust right at threshold');

  eq(R.cloudPromptResolve(0), 1, 'prompt Keep phone maps keep_local');
  eq(R.cloudPromptResolve(1), 2, 'prompt Keep Steam maps keep_remote');
  eq(R.cloudPromptResolve(2), 0, 'prompt Cancel maps cancel');
  eq(R.cloudPromptResolve(99), 0, 'prompt unknown choice maps cancel');
}

function testCloudMenuNavigation(R) {
  const sync = H.CL_FLAG_SYNC, present = H.CL_FLAG_AUTH_PRESENT;
  const valid = H.CL_FLAG_AUTH_VALID;
  const good = makeCloudStatus({ flags: sync | present | valid });
  const off = makeCloudStatus();

  R.cloudNew('nav');
  eq(R.cloudOpen('nav', off), '1|0|0|2|0|0|0', 'open focuses Sync row');
  eq(R.cloudModal('nav'), 0, 'no prompt modal on plain open');
  eq(R.cloudFocus('nav', 1, off), 3, 'focus skips disabled Pull/Push to policy');
  eq(R.cloudFocus('nav', 1, off), 6, 'focus reaches Close skipping read-only');
  eq(R.cloudFocus('nav', 1, off), 0, 'focus wraps to Sync');
  eq(R.cloudFocus('nav', -1, off), 6, 'focus up wraps to Close');
  eq(R.cloudFocus('nav', -1, off), 3, 'focus up reaches policy');
  eq(R.cloudFocus('nav', -1, off), 0, 'focus up reaches Sync');

  R.cloudNew('navGood');
  R.cloudOpen('navGood', good);
  eq(R.cloudFocus('navGood', 1, good), 1, 'enabled focus visits Pull row');
  eq(R.cloudFocus('navGood', 1, good), 2, 'enabled focus visits Push row');
  eq(R.cloudFocus('navGood', 1, good), 3, 'enabled focus visits policy row');
  eq(R.cloudFocus('navGood', 1, good), 6, 'enabled focus skips read-only rows');
  eq(R.cloudFocus('navGood', 1, good), 0, 'enabled focus wraps to Sync');
  eq(R.cloudFocus('navGood', -1, good), 6, 'enabled focus up wraps');
  eq(R.cloudFocus('navGood', -1, good), 3, 'enabled focus up policy');
  eq(R.cloudFocus('navGood', -1, good), 2, 'enabled focus up Push');
  eq(R.cloudFocus('navGood', -1, good), 1, 'enabled focus up Pull');
  eq(R.cloudFocus('navGood', -1, good), 0, 'enabled focus up Sync');

  R.cloudFocus('navGood', 1, good); // focus Pull
  eq(R.cloudEnsureFocus('navGood', off), 3,
    'ensureFocus moves off a now-disabled control');
  eq(R.cloudEnsureFocus('navGood', good), 3, 'ensureFocus keeps Focusable row');

  // Touch taps on rows: enabled rows act, disabled/read-only rows are inert.
  R.cloudNew('tapNav');
  R.cloudOpen('tapNav', off);
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_SYNC, off).join(','), '1,1',
    'activate Sync off -> enable');
  eq(R.cloudTap('tapNav', 200, 59, off).join(','), '1,1', 'tap Sync row toggles');
  eq(R.cloudTap('tapNav', 200, 85, off).join(','), '0', 'tap disabled Pull inert');
  eq(R.cloudTap('tapNav', 200, 111, off).join(','), '0', 'tap disabled Push inert');
  eq(R.cloudTap('tapNav', 200, 85, good).join(','), '2', 'tap enabled Pull queues pull');
  eq(R.cloudTap('tapNav', 200, 111, good).join(','), '3', 'tap enabled Push queues push');
  eq(R.cloudTap('tapNav', 200, 163, good).join(','), '0', 'tap read-only Token inert');
  eq(R.cloudTap('tapNav', 200, 189, good).join(','), '0', 'tap read-only Last inert');
  eq(R.cloudTap('tapNav', 50, 50, good).join(','), '0', 'tap outside panel consumes none');
  eq(R.cloudTap('tapNav', 200, 44, good).join(','), '0', 'tap panel top margin none');
  eq(R.cloudTap('tapNav', 200, 215, good).join(','), '5', 'tap Close row closes');
  eq(R.cloudDump('tapNav'), '0|0|0|2|0|0|0', 'tap Close resets open/focus');

  R.cloudOpen('tapNav', good);
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_POLICY, makeCloudStatus({ policy: 0 })).join(','),
    '4,1', 'activate policy cycles ask->keep_local');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_POLICY, makeCloudStatus({ policy: 1 })).join(','),
    '4,2', 'activate policy cycles keep_local->keep_remote');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_POLICY, makeCloudStatus({ policy: 2 })).join(','),
    '4,0', 'activate policy cycles keep_remote->ask');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_POLICY, makeCloudStatus({ policy: 9 })).join(','),
    '4,1', 'activate unknown policy maps ask then cycles');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_TOKEN, good).join(','), '0',
    'activate read-only Token inert');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_LAST, good).join(','), '0',
    'activate read-only Last inert');
  eq(R.cloudActivate('tapNav', -1, good).join(','), '0', 'activate invalid row inert');
  eq(R.cloudActivate('tapNav', 7, good).join(','), '0', 'activate out-of-range row inert');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_CLOSE, good).join(','), '5',
    'activate Close closes');
  eq(R.cloudDump('tapNav'), '0|0|0|2|0|0|0', 'activate Close resets state');
  eq(R.cloudActivate('tapNav', H.CLOUD_ROW_SYNC, good).join(','), '0',
    'activate after close inert');

  // Left/Right toggles/cycles only at Sync/Policy and respects disabled rows.
  R.cloudNew('adj');
  R.cloudOpen('adj', good);
  eq(R.cloudAdjust('adj', 1, good).join(','), '1,0', 'Right on Sync toggles off');
  eq(R.cloudAdjust('adj', -1, off).join(','), '1,1', 'Left on Sync toggles on');
  R.cloudFocus('adj', 1, good);
  R.cloudFocus('adj', 1, good);
  R.cloudFocus('adj', 1, good); // policy row
  eq(R.cloudAdjust('adj', 1, makeCloudStatus({ policy: 0 })).join(','), '4,1',
    'Right on policy cycles forward');
  eq(R.cloudAdjust('adj', -1, makeCloudStatus({ policy: 0 })).join(','), '4,2',
    'Left on policy cycles backward');
  eq(R.cloudAdjust('adj', 1, makeCloudStatus({ policy: 2 })).join(','), '4,0',
    'Right on policy wraps to ask');
  R.cloudFocus('adj', -1, good);
  R.cloudFocus('adj', -1, good); // Pull row 1
  eq(R.cloudAdjust('adj', 1, good).join(','), '0', 'Left/Right on Pull row inert');
  R.cloudFocus('adj', 1, good);
  R.cloudFocus('adj', 1, good);
  R.cloudFocus('adj', 1, good); // Close row 6
  eq(R.cloudAdjust('adj', 1, good).join(','), '0', 'Left/Right on Close row inert');

  // Next-policy wrap table directly as well.
  eq(R.cloudNextPolicy(0, 1), 1, 'policy ask + right');
  eq(R.cloudNextPolicy(1, 1), 2, 'policy keep_local + right');
  eq(R.cloudNextPolicy(2, 1), 0, 'policy keep_remote + right wrap');
  eq(R.cloudNextPolicy(0, -1), 2, 'policy ask + left wrap');
  eq(R.cloudNextPolicy(2, -1), 1, 'policy keep_remote + left');
  eq(R.cloudNextPolicy(9, 1), 1, 'policy unknown + right maps ask');
}

function testCloudMenuPromptFlow(R) {
  const sync = H.CL_FLAG_SYNC, present = H.CL_FLAG_AUTH_PRESENT;
  const valid = H.CL_FLAG_AUTH_VALID;
  const good = makeCloudStatus({ flags: sync | present | valid });
  const prompt = (id, local, remote) => makeCloudStatus({
    flags: sync | present | valid,
    promptId: id, promptLocal: local, promptRemote: remote,
  });

  R.cloudNew('pr');
  R.cloudOpen('pr', good);
  eq(R.cloudSyncPrompt('pr', makeCloudStatus({ promptLocal: 123, promptRemote: 456 })),
    '1|0|0|2|0|0|0', 'prompt only appears with pending prompt id');

  const p7 = prompt(7, 1700000000, 1700001000);
  eq(R.cloudSyncPrompt('pr', p7), '1|0|7|2|0|1700000000|1700001000',
    'pending prompt id adopts timestamps and safe default choice');
  eq(R.cloudModal('pr'), 1, 'pending prompt makes panel modal');
  eq(R.cloudActivate('pr', H.CLOUD_ROW_SYNC, p7).join(','), '0',
    'modal blocks row activation');
  eq(R.cloudActivate('pr', H.CLOUD_ROW_CLOSE, p7).join(','), '0',
    'modal blocks Close row activation');
  eq(R.cloudAdjust('pr', 1, p7).join(','), '0', 'modal blocks Left/Right adjust');
  eq(R.cloudFocus('pr', 1, p7), 0, 'modal blocks focus traversal');
  eq(R.cloudTap('pr', 200, 215, p7).join(','), '0',
    'modal blocks tapping underlying Close row');
  eq(R.cloudTap('pr', 50, 50, p7).join(','), '0', 'modal blocks outside panel tap');

  eq(R.cloudPromptMove('pr', 1), 0, 'prompt choice cycles cancel->Keep phone');
  eq(R.cloudPromptMove('pr', 1), 1, 'prompt choice cycles Keep phone->Keep Steam');
  eq(R.cloudPromptMove('pr', 1), 2, 'prompt choice cycles Keep Steam->cancel');
  eq(R.cloudPromptMove('pr', -1), 1, 'prompt choice cycles backward');
  eq(R.cloudPromptMove('pr', 1), 2, 'prompt choice wraps to cancel');
  eq(R.cloudPromptMove('pr', 1), 0, 'prompt choice back to Keep phone');
  eq(R.cloudPromptConfirm('pr').join(','), '6,7,1',
    'Keep phone answers resolvePromptId with keep_local');
  eq(R.cloudDump('pr'), '1|0|0|0|7|1700000000|1700001000',
    'confirm clears prompt UI and records resolved id');
  eq(R.cloudModal('pr'), 0, 'modal clears after answer');
  eq(R.cloudSyncPrompt('pr', p7), '1|0|0|0|7|1700000000|1700001000',
    'stale same prompt id ignored after answer');
  eq(R.cloudSyncPrompt('pr', prompt(0, 0, 0)), '1|0|0|0|0|1700000000|1700001000',
    'cleared status resets stale guard');

  const p8 = prompt(8, 1800000000, 1800001000);
  eq(R.cloudSyncPrompt('pr', p8), '1|0|8|2|0|1800000000|1800001000',
    'new prompt id appears and resets choice');
  eq(R.cloudPromptMove('pr', 1), 0, 'new prompt right -> Keep phone');
  eq(R.cloudPromptMove('pr', 1), 1, 'new prompt right -> Keep Steam');
  eq(R.cloudPromptConfirm('pr').join(','), '6,8,2',
    'Keep Steam answers resolvePromptId with keep_remote');
  eq(R.cloudSyncPrompt('pr', p8), '1|0|0|1|8|1800000000|1800001000',
    'stale new id also ignored');

  const p9 = prompt(9, 1900000000, 1900001000);
  R.cloudSyncPrompt('pr', p9);
  eq(R.cloudPromptCancel('pr').join(','), '6,9,0', 'prompt cancel answers cancel choice');
  eq(R.cloudSyncPrompt('pr', p9), '1|0|0|2|9|1900000000|1900001000',
    'stale id ignored after cancel');

  // Tap choices inside the modal prompt resolve immediately.
  R.cloudNew('tp');
  R.cloudOpen('tp', good);
  R.cloudSyncPrompt('tp', prompt(11, 2000000000, 2000001000));
  eq(R.cloudTap('tp', 240, 122, prompt(11, 2000000000, 2000001000)).join(','),
    '6,11,1', 'tap Keep phone resolves keep_local');
  R.cloudSyncPrompt('tp', prompt(12, 2000000100, 2000001100));
  eq(R.cloudTap('tp', 240, 144, prompt(12, 2000000100, 2000001100)).join(','),
    '6,12,2', 'tap Keep Steam resolves keep_remote');
  R.cloudSyncPrompt('tp', prompt(13, 2000000200, 2000001200));
  eq(R.cloudTap('tp', 240, 166, prompt(13, 2000000200, 2000001200)).join(','),
    '6,13,0', 'tap Cancel sync resolves cancel');
  R.cloudSyncPrompt('tp', prompt(14, 2000000300, 2000001300));
  eq(R.cloudTap('tp', 240, 100, prompt(14, 2000000300, 2000001300)).join(','),
    '0', 'tap outside prompt options does nothing');
  eq(R.cloudModal('tp'), 1, 'prompt stays modal after outside tap');
  eq(R.cloudTap('tp', 135, 122, prompt(14, 2000000300, 2000001300)).join(','),
    '6,14,1', 'padded option tap resolves keep_local');

  R.cloudSyncPrompt('tp', prompt(15, 2000000400, 2000001400));
  eq(R.cloudForceClose('tp').join(','), '6,15,0',
    'closing panel cancels active prompt');
  eq(R.cloudModal('tp'), 0, 'prompt cleared on panel close');
  eq(R.cloudDump('tp'), '0|0|0|2|15|2000000400|2000001400',
    'forceClose resets open/focus/choice');
  eq(R.cloudForceClose('tp').join(','), '0', 'forceClose without prompt returns none');
}

// Static check: no 1.9.7.17 reference-only offsets in any Android source.
function testStaticNoReferenceOffsets() {
  const forbidden = /\b0x(?:2a388|2a38e|2a3d4|2a404|23a74|23a7c|2402c|2403c|264f8|26508|173|13bc|13c0|16c8|c7169c|c71678|c72a20|2f8|b94|ced4|1530)\b/i;
  const roots = ['android'];
  const files = [];
  const walk = (dir) => {
    let entries = [];
    try {
      entries = fs.readdirSync(dir, { withFileTypes: true });
    } catch {
      return;
    }
    for (const e of entries) {
      const p = path.join(dir, e.name);
      if (e.isDirectory()) walk(p);
      else if (/\.(java|c|h)$/.test(e.name)) files.push(p);
    }
  };
  for (const root of roots) walk(path.join(ROOT, root));
  ok(files.length > 0, 'android sources found for reference-offset scan');
  let hits = [];
  for (const file of files) {
    let text = '';
    try {
      text = fs.readFileSync(file, 'utf8');
    } catch {
      continue;
    }
    const m = text.match(forbidden);
    if (m) hits.push(`${path.relative(ROOT, file)}:${m[0]}`);
  }
  eq(hits.join(','), '', 'no 1.9.7.17 reference-only offsets in Android sources');
}

// Static checks of the actual Java source (run in both modes).
function methodBody(src, signature) {
  const start = src.indexOf(signature);
  if (start < 0) return '';
  const brace = src.indexOf('{', start);
  if (brace < 0) return '';
  let depth = 0;
  for (let i = brace; i < src.length; i++) {
    if (src[i] === '{') depth++;
    else if (src[i] === '}') {
      depth--;
      if (depth === 0) return src.slice(brace + 1, i);
    }
  }
  return '';
}

function testStaticJavaSource() {
  let src;
  try {
    src = fs.readFileSync(CONTROLS_PATH, 'utf8');
  } catch (err) {
    ok(false, `cannot read ControlsView.java: ${err.message}`);
    return;
  }
  const has = (re, msg) => ok(re.test(src), `static java: ${msg}`);
  const lacks = (re, msg) => ok(!re.test(src), `static java: ${msg}`);

  has(/^public class ControlsView extends View \{/m, 'ControlsView is the public View');
  has(/^final class TouchState \{/m, 'TouchState is an Android-free package-private top-level class');

  has(/static final float STICK_RADIUS\s*=\s*52f\s*;/, 'STICK_RADIUS = 52f');
  has(/static final float BASE_MARGIN\s*=\s*60f\s*;/, 'BASE_MARGIN = 60f (52+8)');
  has(/static final float RELAND_RADIUS\s*=\s*65f\s*;/, 'RELAND_RADIUS = 65f');
  has(/static final float TAP_SLOP\s*=\s*14f\s*;/, 'TAP_SLOP = 14f');
  has(/static final long HOLD_MS\s*=\s*450L\s*;/, 'HOLD_MS = 450L');
  has(/static final float SWIPE_STEP\s*=\s*34f\s*;/, 'SWIPE_STEP = 34f');
  has(/static final float FINGER\s*=\s*40f\s*;/, 'FINGER = 40f');
  has(/static final long RELAND_MS\s*=\s*1200L\s*;/, 'RELAND_MS = 1200L');
  has(/static final long FADE_MS\s*=\s*200L\s*;/, 'FADE_MS = 200L');
  has(/static final int MOVE_SECTORS\s*=\s*8\s*;/, 'MOVE_SECTORS = 8');
  has(/static final int FIRE_SECTORS\s*=\s*4\s*;/, 'FIRE_SECTORS = 4');
  has(/static final float MOVE_ENTER\s*=\s*0\.25f\s*;/, 'MOVE_ENTER = 0.25f');
  has(/static final float MOVE_RELEASE\s*=\s*0\.20f\s*;/, 'MOVE_RELEASE = 0.20f');
  has(/static final float MOVE_HOLD_DEG\s*=\s*6f\s*;/, 'MOVE_HOLD_DEG = 6f');
  has(/static final float FIRE_ENTER\s*=\s*0\.12f\s*;/, 'FIRE_ENTER = 0.12f');
  has(/static final float FIRE_RELEASE\s*=\s*0\.09f\s*;/, 'FIRE_RELEASE = 0.09f');
  has(/static final float FIRE_HOLD_DEG\s*=\s*8f\s*;/, 'FIRE_HOLD_DEG = 8f');
  has(/MOVE_KEYS\s*=\s*\{\s*"d"\s*,\s*"d\+s"\s*,\s*"s"\s*,\s*"a\+s"\s*,\s*"a"\s*,\s*"a\+w"\s*,\s*"w"\s*,\s*"d\+w"\s*\}\s*;/,
    'MOVE_KEYS table d,d+s,s,a+s,a,a+w,w,d+w');
  has(/FIRE_KEYS\s*=\s*\{\s*"right"\s*,\s*"down"\s*,\s*"left"\s*,\s*"up"\s*\}\s*;/,
    'FIRE_KEYS table right,down,left,up');

  // no idle overlay: no permanent pad buttons, stick rings, or legacy text panels
  lacks(/\bpaintedCircle\b/, 'no painted pad circles');
  lacks(/\bhitButton\b/, 'no pad button hit testing');
  lacks(/\bROLE_BUTTON\b/, 'no pad button pointer role');
  lacks(/\bString\[\]\s+labels\s*=/, 'no pad button labels');
  lacks(/\bfloat\[\]\s+bx\b/, 'no pad button coordinates');
  lacks(/\bdrawPanel\b/, 'no legacy text panel drawing');
  lacks(/\bdrawHud\b/, 'no legacy HUD text panels');
  lacks(/\bdrawBar\b/, 'no legacy text item bar');
  lacks(/\bdrawBack\b/, 'no legacy BACK panel');
  lacks(/\bpanelFill\b|\bpanelStroke\b|\bpanelText\b|\bbarFill\b|\bbarStroke\b|\bbarText\b/,
    'no legacy panel/bar paints');
  lacks(/\bbarSlots\b|\blayoutBar\b|\bhotForSlot\b/, 'no legacy bar layout/hit testing');
  lacks(/"MAP"|"ACT"|"TRK"|"TRK2"|"CARD"|"PILL"|"ITEM"|"ITEM2"|"BOMB"|"GOLD"|"< BACK"/,
    'no old text-panel labels for existing icons');
  lacks(/"NB\b|labels\[|stickDrawR|setBtn\(/, 'no legacy pad/stick layout fields');
  lacks(/\bNB\b/, 'no 10-button overlay count');

  // HUD only in game mode, gated off in cinematics; marks/bar drawn, not panels
  has(/private boolean hudShown\(\) \{ return stInRun != 0 && !stCinematic; \}/,
    'HUD visibility gated by in-run + cinematic hook');
  const onDrawBody = methodBody(src, 'protected void onDraw(Canvas c)');
  ok(/TouchState\.Stick s = i == 0 \? leftStick : rightStick;/.test(onDrawBody),
    'onDraw selects the floating sticks');
  ok(/float alpha = s\.alpha\(now\);/.test(onDrawBody),
    'onDraw uses active/fade alpha');
  ok(/if \(alpha > 0f\) drawStick\(c, s, alpha\);/.test(onDrawBody),
    'onDraw draws a stick only when alpha > 0');
  ok(/if \(hudShown\(\)\) \{[\s\S]{0,80}?drawHudMarks\(c\);[\s\S]{0,80}?drawItemBar\(c\);/.test(onDrawBody),
    'onDraw draws HUD marks + item bar only while HUD shown');
  ok(/else if \(TouchState\.backShown\(stateBuf\)\) \{[\s\S]{0,60}?drawBackSticker\(c\);/.test(onDrawBody),
    'onDraw draws the BACK sticker only on BACK menu screens');
  ok(!/drawPanel|paintedCircle/.test(onDrawBody),
    'onDraw has no always-on pad circles or legacy panels');
  ok(/drawCircle\(bx, by, r, ring\)/.test(src) && /drawCircle\(kx, ky, r \* 0\.42f, fill\)/.test(src),
    'drawStick draws ring + knob only');
  ok(/drawCircle\(bx, by, r, stickBase\)/.test(src) && /drawCircle\(kx, ky, r \* 0\.42f, stickEdge\)/.test(src),
    'drawStick draws reference base fill + knob outline');
  ok(/fill\.setColor\(0x42FFFFFF\)/.test(src) && /ring\.setColor\(0x38FFFFFF\)/.test(src)
    && /stickBase\.setColor\(0x29000000\)/.test(src) && /stickEdge\.setColor\(0x38000000\)/.test(src),
    'stick paint colours match reference CSS (rgba alpha 0.26/0.22/0.16/0.22)');

  // Optional on-screen pad: default off, drawn/routed only when visible,
  // R only in a run, CTL/STR/SEL only in this optional pad.
  has(/private boolean padVisible;/, 'optional pad visibility field defaults to false');
  lacks(/private boolean padVisible\s*=\s*true/, 'optional pad is not enabled by default');
  has(/public void setPadVisible\(boolean visible\)/, 'setPadVisible exposed for Task 2.6 toggle');
  has(/public boolean isPadVisible\(\)/, 'isPadVisible getter exposed');
  ok(/if \(padVisible\) drawPad\(c\);/.test(onDrawBody),
    'onDraw draws the optional pad only when padVisible');
  const pointerDownPad = methodBody(src, 'private void pointerDown(int id, float x, float y)');
  ok(/if \(padVisible\) \{[\s\S]{0,220}?TouchState\.padHit\(gx, gy, true, stInRun != 0\)[\s\S]{0,220}?pRole\[i\] = ROLE_PAD[\s\S]{0,120}?padDown\(i, pad\);/.test(pointerDownPad),
    'pointerDown routes pad touches only when padVisible and gated by padHit');
  has(/static boolean padVisible\(int button, boolean padOn, boolean inRun\)/,
    'TouchState.padVisible gating helper present');
  const padVisibleBody = methodBody(src, 'static boolean padVisible(int button, boolean padOn, boolean inRun)');
  ok(/if \(!padOn \|\| button < PAD_A \|\| button > PAD_CTL\) return false;/.test(padVisibleBody)
    && /if \(button == PAD_R\) return inRun;/.test(padVisibleBody),
    'pad visibility: hidden pad shows none, R only in run');
  const padButtonsBody = methodBody(src, 'static int padButtons(boolean padOn, boolean inRun)');
  ok(/if \(padVisible\(b, padOn, inRun\)\) mask \|= 1 << b;/.test(padButtonsBody),
    'padButtons bitmask helper present');
  const padHitBody = methodBody(src, 'static int padHit(float gx, float gy, boolean padOn, boolean inRun)');
  ok(/if \(!padOn\) return PAD_NONE;/.test(padHitBody)
    && /if \(!padVisible\(b, padOn, inRun\)\) continue;/.test(padHitBody),
    'padHit ignores hidden pad and invisible (R outside run) buttons');
  const padDownBody = methodBody(src, 'private void padDown(int slot, int button)');
  ok(/TouchState\.padVisible\(button, padVisible, stInRun != 0\)/.test(padDownBody)
    && /TouchState\.padKey\(button\)/.test(padDownBody)
    && /NativeBridge\.keyEvent\(code, 1\);/.test(padDownBody),
    'padDown fires R/CTL key events only for visible pad buttons');
  const padTouchMaskBody = methodBody(src, 'private int padTouchMask()');
  ok(/pRole\[i\] == ROLE_PAD/.test(padTouchMaskBody) && /TouchState\.padBit\(pPad\[i\]\)/.test(padTouchMaskBody),
    'padTouchMask maps pressed pad buttons to touch bits (STR/SEL included)');
  const pushTouchPad = methodBody(src, 'private void pushTouch()');
  ok(/mask \|= padTouchMask\(\);/.test(pushTouchPad) && /checkQuit\(mask \| padButtons\)/.test(pushTouchPad),
    'pushTouch merges optional pad bits and keeps STR+SEL clean-quit latch');
  ok(/syncStickKeys\(\);/.test(pushTouchPad)
    && /NativeBridge\.setTouch\(0, 0, 0, 0, mask, 0, 0\);/.test(pushTouchPad)
    && !/setTouch\(lx, ly/.test(pushTouchPad),
    'pushTouch emits stick keys instead of XInput stick axes (reference layout)');
  const syncStickBody = methodBody(src, 'private void syncStickKeys()');
  ok(/NativeBridge\.keyEvent\(TouchState\.STICK_KEYS\[b\]/.test(syncStickBody)
    && /want \^ stickKeys/.test(syncStickBody),
    'syncStickKeys diffs held keys and emits key down/up edges');
  const clearTouchKeysBody = methodBody(src, 'private void clearTouch()');
  ok(/leftStick\.reset\(\);[\s\S]*?syncStickKeys\(\);/.test(clearTouchKeysBody),
    'clearTouch releases stick keys after resetting sticks');
  const drawPadBody = methodBody(src, 'private void drawPad(Canvas c)');
  ok(/if \(!padVisible\) return;/.test(drawPadBody)
    && /TouchState\.padVisible\(b, true, inRun\)/.test(drawPadBody)
    && /TouchState\.PAD_LABELS\[b\]/.test(drawPadBody)
    && /padPressed\(b\)/.test(drawPadBody),
    'drawPad draws visible buttons with pressed feedback from the pad table');
  const padPressedBody = methodBody(src, 'private boolean padPressed(int button)');
  ok(/pRole\[i\] == ROLE_PAD && pPad\[i\] == button/.test(padPressedBody),
    'pad pressed feedback tracks ROLE_PAD slots');
  has(/static float\[\] padRect\(int button\)/, 'padRect game-coordinate layout table present');
  has(/static final String\[\] PAD_LABELS =/, 'pad labels table present');

  // In-run hotspot interaction tables (maps, pause, active/pocket/trinket,
  // swaps, twin roles) wired into ControlsView.
  const hotTapBody = methodBody(src, 'private void hotTap(int kind, int who)');
  ok(/TouchState\.hotTapAction\(kind, who,/.test(hotTapBody) && !/KEYCODE_R|padKey/.test(hotTapBody),
    'default HUD tap routing uses the hotspot table only (no pad R/CTL/STR/SEL)');
  eq((src.match(/KeyEvent\.KEYCODE_R/g) || []).length, 1,
    'KEYCODE_R appears only in keyCodeFor (pad R path)');
  ok(/TouchState\.hotHoldKey\(kind\)/.test(src) && /holdKey == TouchState\.KEY_CTRL/.test(src),
    'hold timer uses hotHoldKey (pocket/trinket Ctrl, map Tab)');
  ok(/TouchState\.hotDownAction\(kind, who, TouchState\.isTwinPair\(stateBuf\)/.test(src),
    'active/twin press mapping uses hotDownAction');
  has(/static int\[\] hotDownAction\(int kind, int who, boolean twinPair, boolean betterTwins, int twinRole\)/,
    'hotDownAction table present');
  has(/static int\[\] hotTapAction\(int kind, int who, boolean twinPair, boolean betterTwins, int twinRole\)/,
    'hotTapAction table present');
  has(/static int hotHoldKey\(int kind\)/, 'hotHoldKey table present');

  // fade scheduler and TouchState wiring
  has(/handler\.postDelayed\(fadeRun, 16L\)/, 'stick fade is scheduled on lift');
  has(/float alpha\(long now\)/, 'Stick.alpha implemented');
  has(/boolean fading\(long now\)/, 'Stick.fading implemented');
  has(/\bsector = updateSector\(/, 'Stick.move drives updateSector');
  has(/if \(fire && canReland\(lastLiftTime, now, lastBaseX, lastBaseY, x, y\)\)/,
    'fire stick uses canReland (move stick always fresh)');
  has(/TouchState\.moveMask\(/, 'pushTouch uses moveMask');
  has(/TouchState\.fireMask\(/, 'pushTouch uses fireMask');
  has(/TouchState\.movedBeyondSlop\(/, 'pointerMove uses TAP_SLOP');
  has(/TouchState\.swipeDirection\(/, 'pointerMove uses SWIPE_STEP direction mapping');
  // corrected pointerDown: immediate move after down (reference startStick)
  const pointerDown = methodBody(src, 'private void pointerDown(int id, float x, float y)');
  const startStick = methodBody(src, 'private int startStick(int id, float startX, float startY, float curX, float curY, long now)');
  const downAt = startStick.indexOf('s.down(');
  const moveAt = startStick.indexOf('s.move(');
  ok(downAt >= 0 && moveAt > downAt, 'startStick invokes s.move immediately after s.down');
  ok(/s\.down\(startX \* inv, startY \* inv, cssW, cssH, now\);[\s\S]{0,220}?s\.move\(curX \* inv, curY \* inv, cssW, cssH\);/.test(startStick),
    'startStick passes the press point to down and the current point to move');
  ok(/startStick\(id, x, y, x, y, now\)/.test(pointerDown),
    'pointerDown starts a stick at the same touch point');
  const pointerMove = methodBody(src, 'private void pointerMove(int id, float x, float y)');
  const pointerUp = methodBody(src, 'private void pointerUp(int id)');

  // per-pointer hold timers: one runnable per pointer slot, no shared holdPid
  has(/private final Runnable\[\] holdRun = new Runnable\[MAXP\];/,
    'hold timers are per pointer slot');
  lacks(/\bholdPid\b/, 'no single shared holdPid');
  ok(/handler\.removeCallbacks\(holdRun\[slot\]\);[\s\S]{0,120}?handler\.postDelayed\(holdRun\[slot\], TouchState\.HOLD_MS\)/.test(src),
    'hotDown schedules the slot hold timer with HOLD_MS');
  ok(/handler\.removeCallbacks\(holdRun\[i\]\)/.test(pointerUp),
    'pointerUp cancels only its own slot hold timer');
  ok(/for \(int i = 0; i < MAXP; i\+\+\) \{[\s\S]{0,120}?holdRun\[i\] = new Runnable\(\)/.test(src),
    'constructor creates one hold runnable per slot');
  ok(/pHeld\[slot\] = 1;/.test(src), 'hold runnable marks its own slot held');
  has(/TouchState\.isTap\(now - pDownTime\[i\], pMoved\[i\], pSwiped\[i\] != 0, false\)/,
    'taps require quick non-moved non-swiped release');
  ok(/if \(role == ROLE_MENU\) \{/.test(pointerMove) && !/pSwiped\[i\] == 0/.test(pointerMove),
    'menu swipe can step repeatedly (no one-swipe-per-gesture gate)');
  ok(/pSwiped\[i\] = 1;[\s\S]{0,200}?pAnchorX\[i\] = x;[\s\S]{0,80}?pAnchorY\[i\] = y;/.test(pointerMove),
    'swipe resets menu anchor after each pulse');
  has(/if \(pHeld\[i\] != 0\)/, 'held pointer releases held key instead of tapping');
  ok(/hasOtherPointers\(int slot\)/.test(src),
    'menu lift checks whether other pointers remain active');
  ok(/!hasOtherPointers\(i\)[\s\S]{0,180}?TouchState\.isTap\(/.test(pointerUp),
    'menu tap suppressed while another pointer stays active');

  // HUD hotspots + item bar: bar hit before HUD hotspot, twins disable corners
  ok(/int\[\] bar = TouchState\.barHit\(stateBuf, gx, gy, sc\);[\s\S]{0,300}?int hot = TouchState\.hudHit\(stateBuf, gx, gy, sc\);/.test(pointerDown),
    'pointerDown checks item bar before HUD hotspots');
  const hotDown = methodBody(src, 'private void hotDown(int slot, int kind, int who)');
  ok(/case HOT_MAP:[\s\S]{0,240}?handler\.postDelayed\(holdRun\[slot\], TouchState\.HOLD_MS\)/.test(hotDown),
    'map hotspot schedules its hold timer so hold peeks instead of latching');
  ok(/else if \(kind == HOT_MAP\)[\s\S]{0,160}?pHeld\[slot\] = 1;[\s\S]{0,160}?mapLatch = false;/.test(src),
    'map hold timer marks held and clears a latched map');
  ok(/if \(kind == HOT_MAP\)[\s\S]{0,700}?pHeld\[i\] == 0[\s\S]{0,300}?mapLatch = true;/.test(pointerUp)
    && /if \(kind == HOT_MAP\)[\s\S]{0,900}?NativeBridge\.keyEvent\(KeyEvent\.KEYCODE_TAB, 0\);/.test(pointerUp),
    'map lift toggles latch on quick tap and releases TAB after hold');
  ok(/TouchState\.barHot\(bar\[0\]\); hotDown\(i, pHot\[i\]/.test(pointerDown)
    && /pBar\[i\] = bar\[0\]/.test(pointerDown)
    && /pHot\[i\] = TouchState\.barHot\(bar\[0\]\)/.test(pointerDown),
    'pointerDown maps item-bar kinds to HOT_* actions before hotDown');
  const barPressed = methodBody(src, 'private boolean barPressed(int barKind, int who)');
  const drawItemBar = methodBody(src, 'private void drawItemBar(Canvas c)');
  ok(/float down = barPressed\(kind, who\)/.test(drawItemBar)
    && /int hot = TouchState\.barHot\(barKind\)/.test(barPressed)
    && /pBar\[i\] == barKind/.test(barPressed),
    'bar pressed feedback uses bar kind -> HOT mapping without corner cross-light');
  ok(/static int barHot\(int barKind\)/.test(src)
    && /case BAR_BOMB: return HOT_BOMB;/.test(src)
    && /case BAR_SWAP_A: return HOT_SWAP_A;/.test(src)
    && /case BAR_SWAP_P: return HOT_SWAP_P;/.test(src),
    'TouchState.barHot maps every bar kind to its HOT action');
  ok(/Deferred to Task 2\.3\/2\.4/.test(src),
    'Task 2.2 BACK deferral note retained in comment history while Task 2.3 implements lift rules');
  ok(/TouchState\.barPlan\(stateBuf\)/.test(src) && /TouchState\.barLayout\(slots\)/.test(src),
    'item bar layout comes from barPlan/barLayout');
  ok(/BAR_SWAP_A[\s\S]{0,120}?!twins/ || /!twins && hasActiveSlot\(state, 0, 1\)/.test(src),
    'swap-active badge suppressed for twins');
  ok(/if \(twins\) \{[\s\S]{0,120}?BAR_BOMB[\s\S]{0,220}?hasActiveSlot\(state, esau, 0\)/.test(src),
    'twins bar emits shared bomb between Jacob and Esau slots');
  ok(/int\[\] barHit\(int\[\] state, float gx, float gy, float scaleCss\)/.test(src)
    && /for \(int phase = 0; phase < 2; phase\+\+\)/.test(src),
    'barHit tests badges before normal slots');
  has(/static float\[\] hudLayout\(float offset\)/, 'hudLayout(o) formulas present');
  has(/static float markGrow\(float w, float h, float scaleCss\)/, 'small-mark grow rule present');
  has(/static int\[\] chargeOverlayCell\(int max, boolean timed\)/, 'charge bar overlay cells present');
  has(/static int\[\] twinAction\(boolean better, boolean esau, int action\)/, 'twin action table present');

  // icon-to-stick conversion rules (Task 2.1 INFO follow-up, spec 1.3)
  ok(/TouchState\.movedBeyondSlop\(\(x - pStartX\[i\]\) \* inv, \(y - pStartY\[i\]\) \* inv\)/
    .test(pointerMove), 'pointerMove computes TAP_SLOP travel from press point');
  ok(/TouchState\.hotConverts\(pHot\[i\], TouchState\.twinRole\(stateBuf\)\)/.test(pointerMove)
    && /convertHotToStick\(i, x, y\)/.test(pointerMove),
    'pointerMove converts tap/hold-only hotspots to a stick');
  ok(/pMoved\[i\] && pHeld\[i\] == 0 && pKeyCode\[i\] == 0 && pModCode\[i\] == 0/.test(pointerMove),
    'conversion cancelled after hold/immediate-down');
  const convertBody = methodBody(src, 'private void convertHotToStick(int i, float x, float y)');
  ok(/startStick\(pId\[i\], pStartX\[i\], pStartY\[i\], x, y, now\)/.test(convertBody),
    'convertHotToStick starts the stick at the original press point');
  ok(/hotConverts[\s\S]{0,600}?case HOT_BACK:\s*return false;/.test(src)
    && /case HOT_TWIN:\s*return twinRole == TWIN_SWITCH;/.test(src),
    'hotConverts gates immediate-down hotspots (active/bomb/map/freeze)');
  has(/HOT_PAUSE|HOT_TWIN/, 'pause/twin HUD mark hotspots present');
  ok(/case HOT_ACTIVE: \{[\s\S]{0,1200}?NativeBridge\.keyEvent\(code, 1\);[\s\S]{0,80}?pKeyCode\[slot\] = code;/.test(src),
    'active item fires held key on press');
  has(/case HOT_BOMB:\s*pulseAction\(TouchState\.KEY_E, false\);/, 'bomb fires immediately on press');
  has(/case HOT_TWIN:[\s\S]{0,140}?TWIN_FREEZE/, 'twin freeze mark holds ctrl on press');

  // local HUD asset-pack loader + one-time vector fallback (never committed art)
  const assetsBody = methodBody(src, 'static HudAssets load(Context context)');
  ok(/new File\(new File\(files, "game"\), "hud-assets"\)/.test(assetsBody),
    'loader reads app-internal files/game/hud-assets');
  ok(/new File\(dir, "hud\.json"\)/.test(assetsBody), 'loader reads hud.json');
  ok(/HudManifest\.parse\(readText\(manifestFile\)\)/.test(assetsBody),
    'loader validates hud.json via HudManifest');
  ok(/BitmapFactory\.decodeFile\(file\.getAbsolutePath\(\)\)/.test(src),
    'loader decodes sheets with BitmapFactory');
  ok(/catch \(Exception e\) \{[\s\S]{0,40}?return null;/.test(assetsBody),
    'unreadable pack returns null fallback without crashing');
  const ensureBody = methodBody(src, 'private void ensureHudAssets()');
  ok(/hudAssetsTried = true;/.test(ensureBody) && /!hudAssetsLogged/.test(ensureBody)
    && /hudAssetsLogged = true;/.test(ensureBody) && /Log\.i\(/.test(ensureBody),
    'pack load is one-time and logs once');
  has(/if \(hudAssets == null && !hudAssetsLogged\)/, 'fallback path present');
  ok(/drawVectorActive\(/.test(src) && /drawVectorPocket\(/.test(src)
    && /drawVectorBomb\(/.test(src) && /drawVectorChargeBar\(/.test(src)
    && /drawVectorBack\(/.test(src),
    'readable vector fallback renderers present');
  const vecActive = methodBody(src, 'private void drawVectorActive(Canvas c, float gx, float gy, float size)');
  const vecPocket = methodBody(src, 'private void drawVectorPocket(Canvas c, int kind, float gx, float gy, float size)');
  const vecBomb = methodBody(src, 'private void drawVectorBomb(Canvas c, float gx, float gy, float size, boolean golden)');
  ok(vecActive.length > 0 && vecPocket.length > 0 && vecBomb.length > 0,
    'vector icon renderers are non-empty');
  ok(!/drawText/.test(vecActive) && !/drawText/.test(vecPocket) && !/drawText/.test(vecBomb),
    'vector fallback icons are shapes, not text-only panels');
  ok(/drawHudMarks\(Canvas c\)/.test(src) && /drawItemBar\(Canvas c\)/.test(src)
    && /drawBackSticker\(Canvas c\)/.test(src),
    'HUD marks/item bar/BACK drawing methods present');
  has(/hudAssets\.manifest\.activeAt\(/, 'active icons indexed from pack manifest');
  has(/pocketFrame\(/, 'pocket card/pill frames indexed from pack manifest');
  has(/hudAssets\.fronts/, 'held card fronts drawn from pack');
  has(/hudAssets\.manifest\.goldenBombCell/, 'golden bomb cell supported');
  has(/hudAssets\.extraFont|hudAssets\.font\.draw|hudAssets\.font\.measure/, 'pack BMFont used for bomb count');
  has(/29f - fill/, 'charge bar fill drawn bottom-up 29-fill');
  const chargeBarBody = methodBody(src, 'private void drawChargeBar(Canvas c, float gx, float gy, float fraction, int max, boolean timed)');
  ok(/int sy = m\.chargeFull\[1\] \+ 29 - fill;/.test(chargeBarBody),
    'charge fill source slice uses the 26-px well rows (full.y + 29 - fill)');
  ok(!/m\.chargeFull\[1\] \+ h - fill/.test(chargeBarBody),
    'charge fill source slice is not shifted by cell height');
  const bombBody = methodBody(src, 'private void drawBombSlot(Canvas c, float baseX, float iconY, int bombs, boolean golden)');
  ok(/float pickupX = baseX \+ 6f;/.test(bombBody)
    && /pickupX = baseX \+ \(44f - sw\) \/ 2f;/.test(bombBody)
    && /float countX = pickupX \+ 26f;/.test(bombBody)
    && /Math\.round\(tw \* 0\.5f\)/.test(bombBody),
    'bomb count x is pickup left edge + 26, centred with round(tw*0.5)');
  has(/chargeFill\(fraction\)/, 'charge bar fill fraction wired');
  has(/m\.chargeOverlay\(max\)/, 'charge bar notches read from manifest');
  has(/activeSpecial\(stateBuf, player, 0\)/, 'special active hides charge bar');
  has(/TouchState\.bombCountText\(bombs\)/, 'bomb count text helper used');
  has(/String count = TouchState\.bombCountText/, 'bomb count drawn as 2-digit');
  lacks(/hud-font\.fnt|hud-font_0\.png|hud-actives\.png|hud-pocket\.png|hud-bombs\.png|hud-marks\.png/,
    'no hardcoded HUD sheet file names in Java (manifest-driven)');

  // capability-gated unverified fields + no 1.9.7.17 offsets
  has(/private float hudOffset\(\) \{ return TouchState\.hudOffset\(stateBuf\); \}/,
    'HUD offset goes through capability-gated helper');
  ok(/if \(\(caps\(state\) & CAP_MGR_OPTIONS\) == 0\) return 1f;/.test(src),
    'HUD offset stays reference default while gated');
  ok(/Float\.intBitsToFloat\(stGet\(state, ST_HUD_OFFSET\)\)/.test(src),
    'HUD offset decodes schema slot 19 as IEEE-754 float bits');
  ok(/if \(\(caps\(state\) & CAP_PLAYER_TYPE\) == 0\) return 0;/.test(src),
    'player type read gated');
  ok(/if \(\(caps\(state\) & CAP_ACTIVE_FLAGS\) == 0\) return false;/.test(src),
    'active charge flags gated');
  ok(/if \(\(caps\(state\) & CAP_PLAYER_TYPE\) == 0\) return TWIN_NONE;/.test(src),
    'twin role gated');
  lacks(/0x2a388|0x2a38e|0x2a3d4|0x23a74|0x23a7c|0x2402c|0x2403c|0x13c0|0xc7169c|0xc71678|0xc72a20/,
    'no 1.9.7.17 reference offsets copied into Java');
  lacks(/\b0x1580\b|\b0x16c0\b|\b0x17a0\b|\b0x1364\b|\b0x1361\b/,
    'schema offsets live only in android_jni.c; Java reads schema indices');

  // Task 2.3 shared menu core + gated cursor/scroll read layer
  has(/static boolean rowTapConfirms\(int target, int cursor, float pitchCss\)/,
    'TouchState.rowTapConfirms(target, cursor, pitchCss) defined');
  ok(/return target >= 0 && \(target == cursor \|\| pitchCss >= FINGER\);/.test(src),
    'row tap confirm uses target==cursor or pitchCss >= FINGER');
  has(/static int walkKeyFor\(int cursor, int target, boolean vertical\)/, 'walkKeyFor defined');
  has(/static boolean walkOpposite\(int a, int b\)/, 'walkOpposite defined');
  has(/static final int WALK_LIMIT = 14;/, 'WALK_LIMIT = 14');
  has(/static final int WALK_RETRY_FRAMES = 10;/, 'WALK_RETRY_FRAMES = 10');
  has(/static final int CONFIRM_SETTLE_FRAMES = 32;/, 'CONFIRM_SETTLE_FRAMES = 32');
  has(/static final int CURSOR_SETTLE_FRAMES = 12;/, 'CURSOR_SETTLE_FRAMES = 12');
  has(/static final long TWO_FINGER_MS = 400L;/, 'TWO_FINGER_MS = 400L');
  has(/static final class MenuWalk \{/, 'frame-stepped MenuWalk core present');
  ok(/presses >= WALK_LIMIT[\s\S]{0,100}?aborted = true;/.test(src)
    && /walkOpposite\(lastKey, next\)[\s\S]{0,80}?aborted = true;/.test(src),
    'MenuWalk aborts on 14-press limit and skipped-target reversal');
  has(/static int swipeKeyLogical\(int dir\)/, 'swipe logical direction mapping present');
  has(/static boolean twoFingerTap\(long durationMs, boolean moved, boolean swiped\)/,
    'twoFingerTap helper present');
  has(/static boolean backReleaseFires\(int\[\] state, float gx, float gy, float scaleCss/,
    'backReleaseFires helper present');
  has(/static int\[\] pauseTap\(int\[\] state, float gx, float gy, float scaleCss\)/,
    'pauseTap geometry helper present');
  has(/static final float\[\] PAUSE_ROWS = \{188f, 208f, 226f, 245f\};/,
    'pause paper rows 188/208/226/245 present');
  has(/static final float PAUSE_PITCH = 19f;/, 'pause row pitch 19 px');
  ok(/if \(!pauseCapsAvailable\(state\)\) return new int\[\]\{MENU_CONFIRM\};/.test(src),
    'pause state unreadable falls back to documented confirm()');
  ok(/rowFromScroll\(gy, scroll, PAUSE_OPTIONS_TOP, PAUSE_OPTIONS_PITCH\)/.test(src),
    'pause options row uses 72/23 scroll geometry');
  has(/static boolean confirmReady\(int paperFrames, int cursorFrames\)/,
    'confirm settle guard helper present');
  has(/static boolean viewSettled\(int\[\] state, int lastViewY\)/, 'viewSettled guard present');
  has(/static int menuViewY\(int\[\] state\)/, 'menu viewY gated reader present');
  has(/static int menuSaveCursor\(int\[\] state\)/, 'menu save cursor gated reader present');
  has(/static int menuGameCursor\(int\[\] state\)/, 'menu game cursor gated reader present');
  has(/static int menuOptionsCursor\(int\[\] state\)/, 'menu options cursor gated reader present');
  has(/static int charDifficulty\(int\[\] state\)/, 'char difficulty gated reader present');
  has(/static int charCursor\(int\[\] state\)/, 'char cursor gated reader present');
  has(/static int pauseState\(int\[\] state\)/, 'pause state gated reader present');
  has(/static int pauseCursor\(int\[\] state\)/, 'pause cursor gated reader present');
  has(/static int pauseOptionsCursor\(int\[\] state\)/, 'pause options cursor gated reader present');
  has(/static int pauseOptionsScroll\(int\[\] state\)/, 'pause options scroll gated reader present');
  ok(/if \(!menuCapsAvailable\(state\)\) return -1;/.test(src)
    && /if \(!pauseCapsAvailable\(state\)\) return -1;/.test(src),
    'gated cursor readers fail closed to unavailable (-1)');
  ok(/if \(!menuCapsAvailable\(state\)\) return 0;/.test(src)
    && /if \(!pauseCapsAvailable\(state\)\) return 0;/.test(src),
    'gated scroll/state readers fail closed to 0');
  ok(/if \(\(caps\(state\) & CAP_MENU\) == 0\)/.test(src)
    || /if \(!menuCapsAvailable\(state\)\)/.test(src),
    'menu cursor reads gated by CAP_MENU');
  ok(/if \(\(caps\(state\) & CAP_PAUSE\) == 0\)/.test(src)
    || /if \(!pauseCapsAvailable\(state\)\)/.test(src),
    'pause cursor/scroll reads gated by CAP_PAUSE');
  ok(/TouchState\.pauseTap\(/.test(src) && /TouchState\.viewSettled\(/.test(src),
    'pause paper geometry and per-poll viewSettled guard wired');
  ok(/if \(stCinematic\) \{[\s\S]{0,350}?KEYCODE_ENTER/.test(methodBody(src, 'private void menuTap(float x, float y)')),
    'deferred Task 2.4 cutscene hook (unreachable until wired) emits Enter before menu routing');
  ok(!/stCinematic\s*=/.test(src),
    'stCinematic has no invented source and stays false until Task 2.4');

  // Reviewer fix 1: viewSettled refreshed per pollState; menuTap only consults it.
  const pollBody = methodBody(src, 'private void pollState()');
  ok(/int prevViewY = lastMenuViewY;[\s\S]{0,120}?lastMenuViewY = TouchState\.menuViewY\(stateBuf\);[\s\S]{0,120}?menuViewSettled = TouchState\.viewSettled\(stateBuf, prevViewY\);/
    .test(pollBody),
    'pollState computes menuViewSettled from the prior poll viewY');
  const menuTapBody = methodBody(src, 'private void menuTap(float x, float y)');
  ok(/if \(!menuViewSettled\)/.test(menuTapBody) && !/lastMenuViewY\s*=/.test(menuTapBody),
    'menuTap consults menuViewSettled without mutating lastMenuViewY');
  has(/private boolean menuViewSettled = true;/, 'menuViewSettled field initialized');

  // Reviewer fix 2: composed page key resets menuPaperAt + pending walk/confirm.
  ok(/int pageKey = TouchState\.pageKey\(inRun, screen, TouchState\.pauseState\(stateBuf\)\);/.test(pollBody)
    && /if \(pageKey != menuPageKey\) \{[\s\S]{0,120}?menuPageKey = pageKey;[\s\S]{0,80}?resetMenuSettle\(\);/.test(pollBody),
    'pollState resets menu settle state on composed page-key change');
  const resetSettleBody = methodBody(src, 'private void resetMenuSettle()');
  ok(/menuPaperAt = SystemClock\.uptimeMillis\(\);/.test(resetSettleBody)
    && /menuCursorAt = Long\.MIN_VALUE;/.test(resetSettleBody)
    && /menuWalkPressed = false;/.test(resetSettleBody)
    && /cancelMenuWalk\(\);/.test(resetSettleBody),
    'resetMenuSettle clears paper/cursor guards and cancels pending walk/confirm');
  const clearTouchBody = methodBody(src, 'private void clearTouch()');
  ok(/resetMenuSettle\(\);/.test(clearTouchBody),
    'clearTouch resets the menu paper and pending settle state');
  has(/static int pageKey\(int inRun, int screen, int pauseState\)/,
    'TouchState.pageKey composes run mode, screen id and pause state');

  // Reviewer fix 3: 12-frame cursor guard only after an actual walk press.
  const stepWalkBody = methodBody(src, 'private void stepMenuWalk()');
  ok(/menuCursorAt = SystemClock\.uptimeMillis\(\);[\s\S]{0,60}?menuWalkPressed = true;/.test(stepWalkBody),
    'stepMenuWalk marks cursor movement only after an actual press');
  const confirmBody = methodBody(src, 'private void requestMenuConfirm()');
  ok(/!menuWalkPressed \|\| menuCursorAt == Long\.MIN_VALUE/.test(confirmBody),
    'requestMenuConfirm applies the cursor guard only after an actual walk press');
  ok(/TouchState\.backReleaseFires\(/.test(pointerUp),
    'BACK hotspot fires on lift over sticker and cancels off it');
  ok(/TouchState\.twoFingerTap\(/.test(pointerUp),
    'second-pointer quick tap emits Escape and cancels walk');
  ok(/cancelMenuWalk\(\);/.test(pointerMove) && /pulseKey\(swipeKey\(dir\)\);/.test(pointerMove),
    'menu swipe cancels row walk and emits one direction key');
  has(/private void startMenuWalk\(int target, boolean vertical, boolean confirmOnArrive\)/,
    'row walk driver wired in ControlsView');
  has(/TouchState\.confirmReady\(/, 'confirm uses paper/cursor settle guard at runtime');

  // Task 2.4 per-screen menu routing (§3.5)
  const precedes = (body, a, b) => {
    const ia = body.indexOf(a), ib = body.indexOf(b);
    return ia >= 0 && ib >= 0 && ia < ib;
  };
  has(/static final int SCREEN_TITLE = 1, SCREEN_SAVES = 2, SCREEN_GAME = 3,\s*SCREEN_CHARACTER = 5, SCREEN_CHALLENGES = 7, SCREEN_STATS = 9,\s*SCREEN_OPTIONS = 10, SCREEN_MODS = 16, SCREEN_ONLINE = 19;/,
    'screen id constants 1/2/3/5/7/9/10/16/19 present');
  has(/static final float\[\] MAIN_ROWS = \{68f, 90f, 113f, 136f, 158f, 180f\};/,
    'main menu rows 68/90/113/136/158/180 present');
  has(/static final float MAIN_PITCH = 22f, MAIN_REACH = 15f;/,
    'main menu 22 px pitch and 15 px reach');
  has(/static final float OPTIONS_TOP = 72f, OPTIONS_PITCH = 20f;/,
    'options 72 top and 20 px pitch');
  has(/static final float OPTIONS_THRESHOLD = 262f;/, 'options left/right threshold 262');
  has(/static final int OPTIONS_MAX_ROW = 22;/, 'options valid rows 0..22');
  has(/static final float CHAR_DIFF_TOP = 136f, CHAR_DIFF_PITCH = 21f;/,
    'character difficulty 136 top and 21 px pitch');
  has(/static final int CHAR_DIFF_MAX = 3;/, 'character difficulty clamps 0..3');
  has(/static final int MENU_NONE = 0, MENU_KEY = 1, MENU_CONFIRM = 2, MENU_WALK = 3,\s*MENU_KEYBOARD = 4;/,
    'MENU_KEYBOARD action encoded');
  has(/static final int WALK_VERTICAL = 0, WALK_HORIZONTAL = 1, WALK_SAVES = 2;/,
    'walk modes vertical/horizontal/saves present');
  has(/static int\[\] menuTap\(int\[\] state, int screen, float gx, float gy, float scaleCss\)/,
    'TouchState.menuTap per-screen router defined');
  const routeBody = methodBody(src, 'static int[] menuTap(int[] state, int screen, float gx, float gy, float scaleCss)');
  ok(/case SCREEN_TITLE:\s*return new int\[\]\{MENU_CONFIRM\};/.test(routeBody),
    'title any tap confirms');
  ok(precedes(routeBody, 'inside(gx, gy, 0f, 200f, 76f, 70f)',
    'inside(gx, gy, 392f, 192f, 88f, 78f)')
    && precedes(routeBody, 'inside(gx, gy, 392f, 192f, 88f, 78f)', 'saveTarget(gx, gy)'),
    'SAVES BACK precedes SELECT precedes file columns/EDIT strip');
  ok(/new int\[\]\{MENU_WALK, target, 1, WALK_SAVES\}/.test(routeBody),
    'SAVES cursor walk uses WALK_SAVES with confirm on arrival');
  ok(precedes(routeBody, 'inside(gx, gy, 330f, 150f, 135f, 60f)', 'nearestRow(MAIN_ROWS'),
    'main MODS paper precedence checked before row walking');
  ok(/rowTapConfirms\(row, cursor, MAIN_PITCH \* scale\)/.test(routeBody),
    'main row confirm threshold uses 22 px pitch * stage scale');
  ok(precedes(routeBody, 'gx >= 270f && gx < 415f && gy < 80f',
    'inside(gx, gy, 70f, 20f, 250f, 220f)'),
    'MODS Tab paper precedence checked before list paper');
  ok(/rowFromScroll\(gy, optionsScroll\(state\),[\s\S]{0,40}OPTIONS_TOP, OPTIONS_PITCH\)/.test(routeBody)
    && /if \(row < 0 \|\| row > OPTIONS_MAX_ROW\)/.test(routeBody)
    && /if \(row != cursor\) return new int\[\]\{MENU_WALK, row, 0\};/.test(routeBody)
    && /if \(row == 0\) return new int\[\]\{MENU_CONFIRM\};/.test(routeBody)
    && /gx < OPTIONS_THRESHOLD \? KEY_LEFT : KEY_RIGHT/.test(routeBody),
    'options rows/walk/confirm/left-right follow §3.5');
  ok(/if \(caps && charSeedEntry\(state\) != 0\)/.test(routeBody)
    && /return new int\[\]\{MENU_KEYBOARD\};/.test(routeBody),
    'character seed-entry open gated on CAP_MENU and returns keyboard action');
  ok(/inside\(gx, gy, 350f, 112f, 130f, 88f\)/.test(routeBody)
    && /new int\[\]\{MENU_WALK, target, 0\}/.test(routeBody),
    'character difficulty column walks without confirm');
  ok(/gx < 120f && gy >= 205f/.test(routeBody)
    && /inside\(gx, gy, 205f, 60f, 70f, 115f\)/.test(routeBody)
    && /inside\(gx, gy, 120f, 40f, 85f, 160f\)/.test(routeBody)
    && /inside\(gx, gy, 275f, 40f, 75f, 160f\)/.test(routeBody),
    'character lower-left/centre/left/right regions present');
  ok(!/SCREEN_CHALLENGES|SCREEN_STATS|SCREEN_ONLINE|case 7|case 9|case 19/.test(routeBody),
    'no specialised row geometry invented for challenges/stats/online');
  ok(/default:\s*return new int\[\]\{MENU_CONFIRM\};/.test(routeBody),
    'other/unlisted pages fall through to generic confirm');
  ok(/if \(!caps\) return new int\[\]\{MENU_CONFIRM\};/.test(routeBody),
    'gated cursor row taps fall back to generic confirm');
  ok(/if \(!caps\) return new int\[\]\{MENU_NONE\};/.test(routeBody),
    'gated difficulty/EDIT targets fail closed to no-op');
  ok(/if \(cursor < 0\) return new int\[\]\{MENU_NONE\};/.test(routeBody),
    'invalid gated cursor slot fails closed');
  const walkModeBody = methodBody(src, 'static int walkKeyForMode(int mode, int cursor, int target)');
  ok(/if \(target == 3\) return KEY_DOWN;/.test(walkModeBody)
    && /if \(cursor == 3\) return KEY_UP;/.test(walkModeBody)
    && /return cursor < target \? KEY_RIGHT : KEY_LEFT;/.test(walkModeBody),
    'SAVES walk keys: target 3 down, cursor 3 up, columns right/left');
  const optionsScrollBody = methodBody(src, 'static int optionsScroll(int[] state)');
  ok(/if \(!menuCapsAvailable\(state\)\) return 0;/.test(optionsScrollBody)
    && /menuViewY\(state\) \+ 1080/.test(optionsScrollBody),
    'options scroll uses gated viewY with -1080+1080 fallback');
  const saveTargetBody = methodBody(src, 'static int saveTarget(float gx, float gy)');
  ok(/inside\(gx, gy, 110f, 222f, 250f, 46f\)\) return 3;/.test(saveTargetBody)
    && /gx >= 35f && gx < 160f/.test(saveTargetBody)
    && /gx >= 175f && gx < 305f/.test(saveTargetBody)
    && /gx >= 318f && gx < 445f/.test(saveTargetBody),
    'SAVES columns [35..160)/[175..305)/[318..445) and EDIT strip present');
  const diffTargetBody = methodBody(src, 'static int charDifficultyTarget(float gy)');
  ok(/rowFromScroll\(gy, 0, CHAR_DIFF_TOP, CHAR_DIFF_PITCH\)/.test(diffTargetBody)
    && /row > CHAR_DIFF_MAX \? CHAR_DIFF_MAX : row/.test(diffTargetBody),
    'difficulty target uses 136/21 with 0..3 clamp');
  ok(/final int mode;[\s\S]{0,400}?MenuWalk\(int target, int mode\)/.test(src)
    && /walkKeyForMode\(mode, cursor, target\)/.test(src),
    'MenuWalk supports mode-aware saves walk keys');
  const cursorForBody = methodBody(src, 'private int menuCursorForScreen(int screen)');
  ok(/if \(screen == 5\) return TouchState\.charDifficulty\(stateBuf\);/.test(cursorForBody),
    'character select walk reads charDifficulty cursor');
  const execBody = methodBody(src, 'private void executeMenuAction(int[] act)');
  ok(/startMenuWalk\(act\[1\], act\[3\], act\[2\] != 0\)/.test(execBody),
    'executeMenuAction forwards walk mode');
  ok(/private void startMenuWalk\(int target, int mode, boolean confirmOnArrive\)/.test(src)
    && /menuWalk = new TouchState\.MenuWalk\(target, mode\);/.test(src),
    'startMenuWalk accepts a walk mode');
  const controlsMenuTap = methodBody(src, 'private void menuTap(float x, float y)');
  ok(/TouchState\.menuTap\(stateBuf, screen, gx, gy, scale\)/.test(controlsMenuTap),
    'ControlsView.menuTap delegates per-screen routing to TouchState.menuTap');
  ok(!/queueRepeat\(/.test(controlsMenuTap),
    'ControlsView.menuTap no longer queues fixed repeat taps');
  ok(/if \(screen < 2\)[\s\S]{0,180}?TouchState\.menuTap\(/.test(controlsMenuTap),
    'title routes to generic confirm before bounds/back checks');

  // Pause paper state 1 / pause options state 2 geometry coverage (§3.5).
  const pauseTapBody = methodBody(src, 'static int[] pauseTap(int[] state, float gx, float gy, float scaleCss)');
  ok(/gx < 140f \|\| gx >= 365f \|\| gy < 150f/.test(pauseTapBody)
    && /gx < 165f \|\| gx >= 340f/.test(pauseTapBody)
    && /PAUSE_PITCH \* scale/.test(pauseTapBody),
    'pause paper outside Escape, margins no-op and 19 px pitch confirm rule');
  ok(/gx < 105f \|\| gx >= 380f/.test(pauseTapBody)
    && /gx < 135f \|\| gx >= 350f/.test(pauseTapBody)
    && /rowFromScroll\(gy, scroll, PAUSE_OPTIONS_TOP, PAUSE_OPTIONS_PITCH\)/.test(pauseTapBody)
    && /gx < 262f \? KEY_LEFT : KEY_RIGHT/.test(pauseTapBody),
    'pause options outside/margins/scroll row/left-right threshold match §3.5');
  ok(/return new int\[\]\{MENU_KEY, KEY_ESC\};/.test(pauseTapBody),
    'unknown pause states send Escape');

  // touch and physical pad stay independent
  const pushTouch = methodBody(src, 'private void pushTouch()');
  const pushPad = methodBody(src, 'private void pushPad()');
  const handleKey = methodBody(src, 'public boolean handleKey(KeyEvent e)');
  const handleMotion = methodBody(src, 'public boolean handleMotion(MotionEvent e)');
  ok(/NativeBridge\.setTouch\(/.test(pushTouch), 'pushTouch calls setTouch');
  ok(!/NativeBridge\.setPad\(/.test(pushTouch), 'pushTouch never touches setPad');
  ok(/NativeBridge\.setPad\(/.test(pushPad), 'pushPad calls setPad');
  ok(!/NativeBridge\.setTouch\(/.test(pushPad), 'pushPad never touches setTouch');
  ok(/pushPad\(\)/.test(handleKey) && /NativeBridge\.keyEvent\(/.test(handleKey),
    'physical keyboard/gamepad handleKey still pushes pad and forwards keys');
  ok(/pushPad\(\)/.test(handleMotion), 'physical gamepad handleMotion still pushes pad');
  has(/SOURCE_JOYSTICK/, 'physical joystick source still handled');
  has(/KEYCODE_BUTTON_A/, 'physical pad button mapping preserved');
  has(/AXIS_LTRIGGER/, 'physical trigger axes preserved');
  ok(!/setPad\([^)]*0\s*,\s*0\s*,\s*0\s*,\s*0\s*,\s*0\s*,\s*0\s*,\s*0\)/.test(pushTouch),
    'touch path never disables pad state');

  // scale/unit conversion, no hardcoded art or adb dependency
  has(/STICK_RADIUS \* density/, 'stick geometry converts CSS px by display density');
  lacks(/\.png|\.jpg|\.webp|\badb\b/, 'ControlsView.java has no hardcoded art files or adb');

  // schema lockstep: NativeBridge.java and TouchState mirror the 142-int layout
  let nativeSrc = '';
  try {
    nativeSrc = fs.readFileSync(NATIVE_PATH, 'utf8');
  } catch (err) {
    ok(false, `cannot read NativeBridge.java: ${err.message}`);
  }
  const nHas = (re, msg) => ok(re.test(nativeSrc), `static native: ${msg}`);
  nHas(/public static final int STATE_LEN = 142;/, 'NativeBridge STATE_LEN = 142');
  nHas(/public static final int ST_PLAYER_BASE = 22;/, 'NativeBridge ST_PLAYER_BASE = 22');
  nHas(/public static final int ST_PLAYER_STRIDE = 30;/, 'NativeBridge ST_PLAYER_STRIDE = 30');
  nHas(/public static final int ST_ACTIVE = 2;/, 'NativeBridge ST_ACTIVE = 2');
  nHas(/public static final int ST_ACTIVE_STRIDE = 4;/, 'NativeBridge ST_ACTIVE_STRIDE = 4');
  nHas(/public static final int ST_POCKET = 18;/, 'NativeBridge ST_POCKET = 18');
  nHas(/public static final int ST_POCKET_STRIDE = 2;/, 'NativeBridge ST_POCKET_STRIDE = 2');
  nHas(/public static final int ST_TRINKET = 26;/, 'NativeBridge ST_TRINKET = 26');
  nHas(/public static final int ST_BOMBS = 28;/, 'NativeBridge ST_BOMBS = 28');
  nHas(/public static final int ST_GOLDEN = 29;/, 'NativeBridge ST_GOLDEN = 29');
  nHas(/public static final int ST_HUD_OFFSET = 19;/, 'NativeBridge ST_HUD_OFFSET = 19');
  nHas(/public static final int ST_BETTER_TWINS = 21;/, 'NativeBridge ST_BETTER_TWINS = 21');
  nHas(/public static final int UNAVAILABLE = -1;/, 'NativeBridge UNAVAILABLE sentinel');
  nHas(/public static final int ST_MENU_VIEW_Y = 8;/, 'NativeBridge ST_MENU_VIEW_Y = 8');
  nHas(/public static final int ST_PAUSE_STATE = 15;/, 'NativeBridge ST_PAUSE_STATE = 15');
  nHas(/public static final int ST_PAUSE_OPTIONS_SCROLL = 18;/,
    'NativeBridge ST_PAUSE_OPTIONS_SCROLL = 18');
  nHas(/CAP_PAUSE = 1 << 3;/, 'CAP_PAUSE bit 3');
  nHas(/CAP_MENU = 1 << 4;/, 'CAP_MENU bit 4');
  nHas(/public static int get\(int\[\] state, int index\)/, 'NativeBridge bounds-safe state getter');
  nHas(/CAP_PLAYER_TYPE = 1 << 6;/, 'CAP_PLAYER_TYPE bit 6');
  nHas(/CAP_ACTIVE_FLAGS = 1 << 7;/, 'CAP_ACTIVE_FLAGS bit 7');
  nHas(/CAP_GATED_MASK = CAP_PAUSE \| CAP_MENU \| CAP_MGR_OPTIONS/, 'gated capability mask stays clear');
  ok(!/\bhasCap\b/.test(nativeSrc), 'unused NativeBridge.hasCap helper removed');
  ok(/ST_STATE_LEN = 142;/.test(src) && /ST_PLAYER_BASE = 22, ST_PLAYER_STRIDE = 30;/.test(src)
    && /ST_ACTIVE = 2, ST_ACTIVE_STRIDE = 4;/.test(src)
    && /ST_POCKET = 18, ST_POCKET_STRIDE = 2/.test(src)
    && /ST_TRINKET = 26, ST_BOMBS = 28, ST_GOLDEN = 29;/.test(src),
    'TouchState mirrors the 142-int schema indices');
  ok(/static final int CAP_PLAYERS = 1 << 1, CAP_INVENTORY = 1 << 2;/.test(src)
    && /CAP_MGR_OPTIONS = 1 << 5, CAP_PLAYER_TYPE = 1 << 6, CAP_ACTIVE_FLAGS = 1 << 7;/.test(src),
    'TouchState mirrors capability bit values');
  // HUD pack loader stays out of git/APK: only app-internal files dir, no assets/raw
  const packBlock = src.slice(src.indexOf('final class HudAssets'), src.indexOf('final class HudFont'));
  ok(!/getAssets\(\)|R\.raw|R\.drawable|openRawResource/.test(packBlock),
    'HUD pack loader never reads APK assets/raw resources');

  // Task 2.6 compact gamepad toggle icon + physical pad coexistence
  has(/static float\[\] padToggleRect\(\)/, 'TouchState.padToggleRect defined');
  has(/static boolean padToggleHit\(float gx, float gy\)/, 'TouchState.padToggleHit defined');
  has(/static boolean toggledPadVisible\(boolean current\)/, 'TouchState.toggledPadVisible defined');
  has(/static int triggerAxis\(float v\)/, 'TouchState.triggerAxis defined');
  has(/static int triggerCombine\(int heldKey, float axisValue\)/, 'TouchState.triggerCombine defined');
  has(/static int hatBits\(float hx, float hy\)/, 'TouchState.hatBits defined');
  has(/static final int\[\] STICK_KEYS =/, 'TouchState.STICK_KEYS key table present');
  has(/static int stickKeyBits\(boolean fire, int sector\)/, 'TouchState.stickKeyBits maps sectors to WASD/arrow keys');
  ok(precedes(pointerDown, 'TouchState.padToggleHit(gx, gy)', 'TouchState.padHit(')
    && precedes(pointerDown, 'TouchState.padToggleHit(gx, gy)', 'TouchState.barHit(')
    && precedes(pointerDown, 'TouchState.padToggleHit(gx, gy)', 'TouchState.hudHit(')
    && precedes(pointerDown, 'TouchState.padToggleHit(gx, gy)', 'TouchState.backHit(')
    && precedes(pointerDown, 'TouchState.padToggleHit(gx, gy)', 'pRole[i] = ROLE_MENU'),
    'pointerDown checks pad toggle before pad, bar, HUD, BACK and menu routing');
  ok(/pRole\[i\] = ROLE_TOGGLE;/.test(pointerDown)
    && /setPadVisible\(TouchState\.toggledPadVisible\(padVisible\)\);/.test(pointerDown),
    'pad toggle hit toggles pad visibility and consumes the pointer');
  ok(/if \(role == ROLE_PAD \|\| role == ROLE_TOGGLE\) return;/.test(pointerMove),
    'pad toggle pointer never converts to a stick or menu swipe');
  ok(/drawPadToggle\(c\);/.test(onDrawBody) && !/if \(padVisible\) drawPadToggle/.test(onDrawBody),
    'pad toggle drawn in menus and runs regardless of pad visibility');
  const drawToggleBody = methodBody(src, 'private void drawPadToggle(Canvas c)');
  ok(drawToggleBody.length > 0 && /TouchState\.padToggleRect\(\)/.test(drawToggleBody)
    && /drawRoundRect/.test(drawToggleBody) && !/drawText/.test(drawToggleBody)
    && /padVisible \?/.test(drawToggleBody),
    'pad toggle drawn as a vector glyph with active highlight, no text');
  const releaseAllBody = methodBody(src, 'public void releaseAll()');
  ok(releaseAllBody.length > 0 && !/padVisible\s*=/.test(releaseAllBody),
    'releaseAll never resets padVisible');
  ok(!/padVisible/.test(handleKey) && !/padVisible/.test(handleMotion)
    && !/padVisible/.test(pushPad),
    'physical keyboard/controller paths never gated on padVisible');
  ok(!/padVisible/.test(pushTouch), 'touch source 0 path never gated on padVisible');
  ok(/InputDevice\.SOURCE_JOYSTICK/.test(handleMotion)
    && /InputDevice\.SOURCE_GAMEPAD/.test(handleMotion),
    'handleMotion accepts both joystick and gamepad motion sources');
  ok(/if \(v == -1\) heldL2 = -1;\s*else if \(v == -2\) heldR2 = -2;/.test(handleMotion)
    && /padLt = TouchState\.triggerCombine\(heldL2, e\.getAxisValue\(MotionEvent\.AXIS_LTRIGGER\)\);/.test(handleMotion)
    && /padRt = TouchState\.triggerCombine\(heldR2, e\.getAxisValue\(MotionEvent\.AXIS_RTRIGGER\)\);/.test(handleMotion)
    && !/if \(lt > 0f\)/.test(handleMotion) && !/if \(rt > 0f\)/.test(handleMotion),
    'handleMotion combines held L2/R2 triggers with axes via max and resets on release');
  ok(/padHat = TouchState\.hatBits\(e\.getAxisValue\(MotionEvent\.AXIS_HAT_X\)/.test(handleMotion)
    && /padButtons = bits \| padHat;/.test(handleMotion),
    'handleMotion stores D-pad hat and combines it with held button bits');
  const refreshPadButtons = methodBody(src, 'private void refreshPadButtons()');
  ok(refreshPadButtons !== ''
    && /padButtons = bits \| padHat;/.test(refreshPadButtons),
    'refreshPadButtons keeps D-pad hat bits when face-button key events fire');
  ok(/case KeyEvent\.KEYCODE_BUTTON_L2: return -1;/.test(src)
    && /case KeyEvent\.KEYCODE_BUTTON_R2: return -2;/.test(src)
    && /else if \(b == -1\) lt = 255;/.test(src)
    && /else if \(b == -2\) rt = 255;/.test(src),
    'L2/R2 key events map to trigger values');
  ok(/case KeyEvent\.KEYCODE_BUTTON_START: return BTN_START;/.test(src)
    && /case KeyEvent\.KEYCODE_BUTTON_SELECT: return BTN_SELECT;/.test(src)
    && /case KeyEvent\.KEYCODE_BUTTON_A: return BTN_A;/.test(src)
    && /case KeyEvent\.KEYCODE_BUTTON_L1: return BTN_L1;/.test(src)
    && /case KeyEvent\.KEYCODE_DPAD_UP: return DP_UP;/.test(src),
    'physical Start/Select/face/bumper/D-pad mappings preserved');
  ok(/NativeBridge\.setPad\(padLx, padLy, padRx, padRy, padButtons, padLt, padRt\);/.test(pushPad),
    'physical pad bits and triggers reach NativeBridge.setPad');
  ok(/NativeBridge\.keyEvent\(code, down \? 1 : 0\);/.test(handleKey),
    'physical keyboard keys reach NativeBridge.keyEvent');
}

function testStaticActivitySource() {
  let src;
  try {
    src = fs.readFileSync(ACTIVITY_PATH, 'utf8');
  } catch (err) {
    ok(false, `cannot read IsaacActivity.java: ${err.message}`);
    return;
  }
  const has = (re, msg) => ok(re.test(src), `static activity: ${msg}`);
  has(/PREFS_TOUCH\s*=\s*"isaac_touch"/, 'app-private touch prefs name isaac_touch');
  has(/PREF_PAD_VISIBLE\s*=\s*"pad_visible"/, 'pad visibility key is pad_visible');
  const onCreateBody = methodBody(src, 'protected void onCreate(Bundle savedInstanceState)');
  ok(/controls\.setPadVisible\(getSharedPreferences\(PREFS_TOUCH, MODE_PRIVATE\)[\s\S]{0,160}?getBoolean\(PREF_PAD_VISIBLE, false\)\)/
    .test(onCreateBody),
    'onCreate reads pad_visible (default false) and applies setPadVisible');
  const onPauseBody = methodBody(src, 'protected void onPause()');
  ok(/getSharedPreferences\(PREFS_TOUCH, MODE_PRIVATE\)\.edit\(\)[\s\S]{0,160}?putBoolean\(PREF_PAD_VISIBLE, controls\.isPadVisible\(\)\)\.apply\(\)/
    .test(onPauseBody),
    'onPause persists controls.isPadVisible() to pad_visible');
  ok(/controls\.releaseAll\(\);/.test(onPauseBody),
    'onPause still releases touch/pad state');
  const dispatchKeyBody = methodBody(src, 'public boolean dispatchKeyEvent(KeyEvent event)');
  ok(/controls\.handleKey\(event\)/.test(dispatchKeyBody)
    && !/padVisible/.test(dispatchKeyBody),
    'dispatchKeyEvent forwards physical keys regardless of pad visibility');
  const dispatchMotionBody = methodBody(src, 'public boolean dispatchGenericMotionEvent(MotionEvent event)');
  ok(/controls\.handleMotion\(event\)/.test(dispatchMotionBody)
    && !/padVisible/.test(dispatchMotionBody),
    'dispatchGenericMotionEvent forwards physical motion regardless of pad visibility');
}

function testStaticCloudMenuSource() {
  let src = '', nativeSrc = '', activitySrc = '';
  try {
    src = fs.readFileSync(CONTROLS_PATH, 'utf8');
    nativeSrc = fs.readFileSync(NATIVE_PATH, 'utf8');
    activitySrc = fs.readFileSync(ACTIVITY_PATH, 'utf8');
  } catch (err) {
    ok(false, `cannot read cloud menu sources: ${err.message}`);
    return;
  }
  const has = (re, msg) => ok(re.test(src), `static cloud java: ${msg}`);
  const prefix = (body, a, b) => {
    const ia = body.indexOf(a), ib = body.indexOf(b);
    return ia >= 0 && ib >= 0 && ia < ib;
  };

  // NativeBridge declarations + conflict callback marshalling.
  ok(/public static native int steamCloudStatus\(int\[\] out\);/.test(nativeSrc),
    'NativeBridge steamCloudStatus(int[]) declared');
  ok(/public static native int steamCloudSetEnabled\(boolean enabled\);/.test(nativeSrc),
    'NativeBridge steamCloudSetEnabled(boolean) declared');
  ok(/public static native int steamCloudSetPolicy\(int policy\);/.test(nativeSrc),
    'NativeBridge steamCloudSetPolicy(int) declared');
  ok(/public static native int steamCloudPullNow\(\);/.test(nativeSrc)
    && /public static native int steamCloudPushNow\(\);/.test(nativeSrc),
    'NativeBridge steamCloudPullNow/PushNow declared');
  ok(/public static native int steamCloudResolveConflict\(int promptId, int choice\);/
    .test(nativeSrc), 'NativeBridge steamCloudResolveConflict(int,int) declared');
  ok(/CLOUD_STATUS_LEN = 16;/.test(nativeSrc), 'NativeBridge CLOUD_STATUS_LEN = 16');
  ok(/CLOUD_FLAG_AUTH_PRESENT = 1 << 2;/.test(nativeSrc)
    && /CLOUD_FLAG_AUTH_VALID = 1 << 3;/.test(nativeSrc),
    'NativeBridge presence/validity flag constants match native bits');
  ok(/CLOUD_POLICY_ASK = 0;/.test(nativeSrc)
    && /CLOUD_CHOICE_CANCEL = 0;/.test(nativeSrc), 'NativeBridge policy/choice constants');
  ok(/public static final int STATE_LEN = 142;/.test(nativeSrc),
    'NativeBridge STATE_LEN stays 142');
  ok(!/token|account/i.test(nativeSrc),
    'NativeBridge Cloud bridge free of token/account names');
  ok(!/java\.io|java\.net|SharedPreferences|new File|Socket/.test(nativeSrc),
    'NativeBridge has no file/network/prefs code');
  const cbBody = methodBody(nativeSrc, 'public static void steamCloudOnConflict');
  ok(/Handler\(Looper\.getMainLooper\(\)\)/.test(cbBody)
    && /\.post\(/.test(cbBody)
    && /cloudConflictListener/.test(cbBody),
    'steamCloudOnConflict marshals via Handler(Looper.getMainLooper()).post');
  ok(/setCloudConflictListener\(CloudConflictListener listener\)/.test(nativeSrc),
    'NativeBridge has install/clear conflict listener hook');

  // IsaacActivity installs/clears the target and keeps pad prefs isolated.
  const onCreateBody = methodBody(activitySrc, 'protected void onCreate(Bundle savedInstanceState)');
  const onPauseBody = methodBody(activitySrc, 'protected void onPause()');
  ok(/NativeBridge\.setCloudConflictListener\(new NativeBridge\.CloudConflictListener\(\)/
    .test(onCreateBody), 'onCreate installs conflict listener');
  ok(/controls\.onCloudConflictPrompt\(promptId, localMtime, remoteMtime\)/.test(onCreateBody),
    'onCreate listener forwards prompts to ControlsView');
  ok(/NativeBridge\.setCloudConflictListener\(null\);/.test(onPauseBody),
    'onPause clears conflict listener');
  ok(/controls\.releaseAll\(\);/.test(onPauseBody), 'onPause releases all controls');
  ok(!/steam-cloud-settings|steamCloudSetEnabled|steamCloudSetPolicy/.test(activitySrc),
    'IsaacActivity keeps Cloud settings persistence out of SharedPreferences');

  // Geometry constants and pure helpers.
  has(/CLOUD_CHIP_X\s*=\s*152f/, 'chip x=152');
  has(/CLOUD_CHIP_W\s*=\s*70f/, 'chip w=70');
  has(/CLOUD_HIT_PAD\s*=\s*4f/, 'hit padding=4');
  has(/CLOUD_PANEL_X\s*=\s*90f/, 'panel x=90');
  has(/CLOUD_PANEL_Y\s*=\s*42f/, 'panel y=42');
  has(/CLOUD_PANEL_W\s*=\s*300f/, 'panel w=300');
  has(/CLOUD_PANEL_H\s*=\s*186f/, 'panel h=186');
  has(/CLOUD_ROW_X\s*=\s*98f/, 'row x=98 inset 8');
  has(/CLOUD_ROW_W\s*=\s*284f/, 'row w=284');
  has(/CLOUD_ROW_TOP\s*=\s*46f/, 'row top=46');
  has(/CLOUD_ROW_H\s*=\s*26f/, 'row h=26');
  has(/CLOUD_ROWS\s*=\s*7/, '7 rows');
  has(/CLOUD_SELECT_HOLD_MS\s*=\s*600L/, 'long Select 600 ms');
  has(/static float\[\] cloudChipRect\(\)/, 'cloudChipRect helper');
  has(/static boolean cloudChipHit\(float gx, float gy, int inRun\)/, 'cloudChipHit helper');
  has(/static float\[\] cloudPanelRect\(\)/, 'cloudPanelRect helper');
  has(/static float\[\] cloudRowRect\(int row\)/, 'cloudRowRect helper');
  has(/static float\[\] cloudRowHit\(int row\)/, 'cloudRowHit helper');
  has(/static int cloudRowAt\(float gx, float gy\)/, 'cloudRowAt helper');
  has(/static float\[\] cloudPromptRect\(\)/, 'cloudPromptRect helper');
  has(/static float\[\] cloudPromptOptionRect\(int choice\)/, 'cloudPromptOptionRect helper');
  has(/static int cloudPromptOptionAt\(float gx, float gy\)/, 'cloudPromptOptionAt helper');
  has(/static int cloudPromptResolveChoice\(int uiChoice\)/, 'prompt choice mapping helper');
  has(/static int cloudNextPolicy\(int policy, int dir\)/, 'policy cycle helper');
  has(/static boolean cloudRowEnabled\(int row, int\[\] status\)/, 'row enable gating helper');
  has(/static String cloudTokenText\(int flags\)/, 'presence-only token text helper');
  has(/static String cloudStatusSummary\(int\[\] status, String timeText\)/,
    'last-result summary helper');
  has(/static String cloudErrorCategory\(int error\)/, 'fixed error category helper');
  has(/static final String CLOUD_CHIP_TEXT = "CLOUD";/, 'chip label CLOUD');
  has(/static final String CLOUD_PANEL_TITLE = "STEAM CLOUD";/, 'panel header STEAM CLOUD');

  // Input precedence: panel consumes all touches; chip after pad toggle before menu.
  const pointerDown = methodBody(src, 'private void pointerDown(int id, float x, float y)');
  ok(prefix(pointerDown, 'if (cloudMenu.open)', 'TouchState.padToggleHit(gx, gy)'),
    'pointerDown checks open Cloud panel before pad toggle/pad/HUD/menu');
  ok(prefix(pointerDown, 'TouchState.padToggleHit(gx, gy)',
    'TouchState.cloudChipHit(gx, gy, stInRun)'),
    'cloud chip checked after pad toggle');
  ok(prefix(pointerDown, 'TouchState.cloudChipHit(gx, gy, stInRun)', 'TouchState.padHit(')
    && prefix(pointerDown, 'TouchState.cloudChipHit(gx, gy, stInRun)', 'TouchState.barHit(')
    && prefix(pointerDown, 'TouchState.cloudChipHit(gx, gy, stInRun)', 'TouchState.hudHit(')
    && prefix(pointerDown, 'TouchState.cloudChipHit(gx, gy, stInRun)', 'TouchState.backShown(')
    && prefix(pointerDown, 'TouchState.cloudChipHit(gx, gy, stInRun)', 'pRole[i] = ROLE_MENU'),
    'cloud chip before pad, item bar, HUD, BACK and menu routing');
  ok(/pRole\[i\] = ROLE_CLOUD/.test(pointerDown),
    'open Cloud panel marks pointer ROLE_CLOUD');
  ok(/if \(cloudMenu\.open\)[\s\S]{0,80}?if \(stInRun != 0\)[\s\S]{0,80}?closeCloudPanel\(\);/
    .test(pointerDown), 'pointerDown closes a stale panel on run transition');
  ok(/static boolean cloudChipVisible\(int inRun\) \{[\s\S]{0,40}?return inRun == 0;/
    .test(src), 'cloud chip visibility is non-run only');
  ok(/static boolean cloudSelectOpens\(long holdMs, int inRun\) \{[\s\S]{0,80}?inRun == 0/
    .test(src), 'long Select shortcut is non-run only');
  const pointerMove = methodBody(src, 'private void pointerMove(int id, float x, float y)');
  ok(/if \(role == ROLE_CLOUD\) \{[\s\S]{0,400}?return;/.test(pointerMove),
    'ROLE_CLOUD pointer never converts to stick/menu swipe');
  const pointerUp = methodBody(src, 'private void pointerUp(int id)');
  ok(/else if \(role == ROLE_CLOUD\) \{[\s\S]{0,260}?cloudTap\(pStartX\[i\], pStartY\[i\]\)/
    .test(pointerUp), 'ROLE_CLOUD tap routes to Cloud panel');
  const onDrawBody = methodBody(src, 'protected void onDraw(Canvas c)');
  ok(/if \(TouchState\.cloudChipVisible\(stInRun\)\) drawCloudChip\(c\);/.test(onDrawBody),
    'onDraw shows cloud chip only outside a run');
  ok(/if \(cloudMenu\.open\) drawCloudPanel\(c\);/.test(onDrawBody),
    'onDraw draws open Cloud panel on top');
  has(/private void drawCloudChip\(Canvas c\)/, 'drawCloudChip present');
  has(/private void drawCloudPanel\(Canvas c\)/, 'drawCloudPanel present');
  has(/private void drawCloudPrompt\(Canvas c\)/, 'drawCloudPrompt present');
  const panelDraw = methodBody(src, 'private void drawCloudPanel(Canvas c)');
  ok(/TouchState\.cloudPanelRect\(\)/.test(panelDraw)
    && /TouchState\.cloudRowRect\(row\)/.test(panelDraw)
    && /TouchState\.cloudRowEnabled\(row, cloudStatus\)/.test(panelDraw)
    && /0xFF6B655C/.test(panelDraw), 'panel draws frame/rows with dimmed disabled state');
  ok(/TouchState\.cloudGateReason\(cloudStatus\)/.test(panelDraw),
    'disabled controls show fixed gate reason');

  // Polling / UI thread / no IO or worker waits.
  const statePollBody = methodBody(src, 'private void pollState()');
  ok(/if \(stInRun != 0 && cloudMenu\.open\) closeCloudPanel\(\);/.test(statePollBody),
    'run transition closes Cloud panel');
  ok(/pollCloudStatus\(\);/.test(statePollBody), 'pollState polls Cloud status');
  const pollCloudBody = methodBody(src, 'private void pollCloudStatus()');
  ok(/NativeBridge\.steamCloudStatus\(cloudStatus\)/.test(pollCloudBody)
    && /cloudMenu\.syncPrompt\(cloudStatus\)/.test(pollCloudBody)
    && /cloudMenu\.ensureFocus\(cloudStatus\)/.test(pollCloudBody),
    'pollCloudStatus reads snapshot and refreshes prompt/focus on UI thread');
  const closeCloudBody = methodBody(src, 'private void closeCloudPanel()');
  ok(/cloudMenu\.forceClose\(\)/.test(closeCloudBody)
    && /releasePhysicalHeld\(\);/.test(closeCloudBody)
    && /clearTouch\(\);/.test(closeCloudBody),
    'closeCloudPanel cancels prompt, releases keys and clears touch');
  const releaseHeldBody = methodBody(src, 'private void releasePhysicalHeld()');
  ok(/held\.clear\(\);/.test(releaseHeldBody)
    && /NativeBridge\.setPad\(0, 0, 0, 0, 0, 0, 0\);/.test(releaseHeldBody),
    'releasePhysicalHeld zeroes held keys/pad on close');
  const runCloudBody = methodBody(src, 'private void runCloudAction(int[] act)');
  for (const m of ['steamCloudSetEnabled', 'steamCloudSetPolicy', 'steamCloudPullNow',
    'steamCloudPushNow', 'steamCloudResolveConflict']) {
    ok(runCloudBody.includes(`NativeBridge.${m}(`), `runCloudAction calls ${m}`);
  }
  ok(/TouchState\.CLOUD_ACT_CLOSE:[\s\S]{0,80}?closeCloudPanel\(\);/.test(runCloudBody),
    'Close action closes panel');
  const conflictBody = methodBody(src, 'public void onCloudConflictPrompt');
  ok(/NativeBridge\.steamCloudResolveConflict\(/.test(conflictBody)
    && /cloudMenu\.syncPrompt\(cloudStatus\)/.test(conflictBody),
    'onCloudConflictPrompt resolves/updates only from UI callback');
  ok(/if \(stInRun != 0 \|\| !cloudMenu\.open\)/.test(conflictBody),
    'unavailable panel cancels pending prompt');
  const cloudMethodNames = [
    'private void pollCloudStatus()', 'private void openCloudPanel()',
    'private void closeCloudPanel()', 'private void releasePhysicalHeld()',
    'public void onCloudConflictPrompt', 'private void cloudTap(float x, float y)',
    'private void cloudKey(int code)', 'private void runCloudAction(int[] act)',
    'private void drawCloudChip(Canvas c)', 'private void drawCloudPanel(Canvas c)',
    'private void drawCloudPrompt(Canvas c)',
  ];
  for (const sig of cloudMethodNames) {
    const b = methodBody(src, sig);
    ok(b.length > 0 && !/new File|FileInputStream|FileOutputStream|Socket|URL|openConnection|SharedPreferences|new Thread|\.wait\(|\.join\(|Thread\.sleep|getMessage\(|printStackTrace/.test(b),
      `${sig} does no file/network/worker-wait work`);
  }
  const releaseAllBody = methodBody(src, 'public void releaseAll()');
  ok(/closeCloudPanel\(\);/.test(releaseAllBody),
    'releaseAll closes Cloud panel and clears prompt UI');
  ok(!/padVisible\s*=/.test(releaseAllBody), 'releaseAll never resets padVisible');

  // Controller: focus navigation, activation, close, long Select, clean quit.
  const handleKeyBody = methodBody(src, 'public boolean handleKey(KeyEvent e)');
  ok(/if \(cloudMenu\.open\)/.test(handleKeyBody)
    && /cloudKey\(code\);/.test(handleKeyBody),
    'open panel consumes physical keys through cloudKey');
  ok(/CLOUD_SELECT_HOLD_MS/.test(handleKeyBody)
    && /postDelayed\(cloudSelectLongRun/.test(handleKeyBody)
    && /e\.getRepeatCount\(\) > 0/.test(handleKeyBody),
    'non-run Select long-press timer at 600 ms with repeats ignored');
  ok(/cloudSelectDown/.test(handleKeyBody) && /held\.put\(code, b\)/.test(handleKeyBody),
    'short Select tap replayed; initial ACTION_DOWN withheld');
  ok(/if \(code == KeyEvent\.KEYCODE_BUTTON_SELECT && stInRun == 0\)/.test(handleKeyBody),
    'long Select shortcut gated out of a run');
  ok(/boolean nav = code == KeyEvent\.KEYCODE_DPAD_UP[\s\S]{0,80}?KEYCODE_DPAD_DOWN;/
    .test(handleKeyBody), 'D-pad repeat moves focus only (up/down)');
  ok(prefix(handleKeyBody, 'if (cloudMenu.open)', 'NativeBridge.keyEvent(code, down ? 1 : 0);'),
    'open Cloud panel consumes keys before game keyEvent');
  const checkQuitBody = methodBody(src, 'private void checkQuit(int mask)');
  ok(/BTN_START \| BTN_SELECT/.test(checkQuitBody)
    && /cloudSelectDown/.test(checkQuitBody),
    'Start+Select clean quit combo preserved incl. pending Select');
  const cloudKeyBody = methodBody(src, 'private void cloudKey(int code)');
  ok(prefix(cloudKeyBody, 'if (cloudMenu.modal())', 'cloudMenu.moveFocus(-1, cloudStatus)'),
    'modal prompt branch blocks underlying focus/row handling');
  for (const code of ['KEYCODE_DPAD_UP', 'KEYCODE_DPAD_DOWN', 'KEYCODE_DPAD_LEFT',
    'KEYCODE_DPAD_RIGHT', 'KEYCODE_BUTTON_A', 'KEYCODE_BUTTON_B', 'KEYCODE_ENTER',
    'KEYCODE_SPACE', 'KEYCODE_ESCAPE', 'KEYCODE_BACK']) {
    ok(cloudKeyBody.includes(`KeyEvent.${code}`), `cloudKey maps ${code}`);
  }
  ok(/moveFocus\(-1, cloudStatus\)/.test(cloudKeyBody)
    && /moveFocus\(1, cloudStatus\)/.test(cloudKeyBody)
    && /adjustFocused\(-1, cloudStatus\)/.test(cloudKeyBody)
    && /adjustFocused\(1, cloudStatus\)/.test(cloudKeyBody)
    && /activateRow\(cloudMenu\.focus, cloudStatus\)/.test(cloudKeyBody)
    && /promptMove\(-1\)/.test(cloudKeyBody) && /promptMove\(1\)/.test(cloudKeyBody)
    && /promptConfirm\(\)/.test(cloudKeyBody) && /promptCancel\(\)/.test(cloudKeyBody),
    'cloudKey drives focus, adjust, activate, prompt choice/confirm/cancel');
  ok(/closeCloudPanel\(\);/.test(cloudKeyBody) && /runCloudAction\(cloudMenu\.promptCancel\(\)\)/.test(cloudKeyBody),
    'B/Esc/Back closes panel or cancels prompt');
  const handleMotionBody = methodBody(src, 'public boolean handleMotion(MotionEvent e)');
  ok(/if \(cloudMenu\.open\)/.test(handleMotionBody)
    && /TouchState\.cloudStickFocusDir\(/.test(handleMotionBody)
    && /TouchState\.cloudStickAdjustDir\(/.test(handleMotionBody)
    && /postDelayed\(cloudStickRepeatRun, TouchState\.CLOUD_STICK_REPEAT_MS\)/
      .test(handleMotionBody),
    'left stick focus repeat and horizontal adjust wired in handleMotion');
  ok(/cloudStickRepeatRun/.test(src) && /cloudMenu\.moveFocus\(cloudStickFocusDir, cloudStatus\)/.test(src),
    'stick repeat runnable moves focus while held');
  ok(/if \(cloudMenu\.open\) NativeBridge\.setPad\(0, 0, 0, 0, 0, 0, 0\);/.test(src),
    'game pad state zeroed while panel owns controller');
  const detachBody = methodBody(src, 'protected void onDetachedFromWindow()');
  ok(/cloudSelectLongRun/.test(detachBody) && /cloudStickRepeatRun/.test(detachBody),
    'detach removes Cloud controller timers');

  // Prompt modal + stale prompt + fixed strings (no raw error/token/account/path).
  const cloudMenuBody = methodBody(src, 'static final class CloudMenu');
  ok(/boolean modal\(\) \{ return open && promptId > 0; \}/.test(cloudMenuBody),
    'prompt modal only with pending prompt id');
  ok(/if \(id == lastResolvedPromptId\) return;/.test(cloudMenuBody),
    'stale/resolved prompt ids ignored safely');
  ok(/if \(!open \|\| modal\(\)\) return new int\[\]\{CLOUD_ACT_NONE\};/.test(cloudMenuBody),
    'modal blocks underlying activation');
  ok(/CLOUD_ACT_RESOLVE, id, choice/.test(cloudMenuBody)
    && /CLOUD_ACT_RESOLVE, id, CLOUD_CHOICE_CANCEL/.test(cloudMenuBody),
    'prompt confirm/cancel map to resolve action');
  ok(/static String cloudStatusSummary/.test(src)
    && /"Last: "/.test(src) && /"failed"/.test(src) && /"synced"/.test(src)
    && /"disabled"/.test(src) && /"no_token"/.test(src)
    && /"token_invalid"/.test(src) && /"Token: present"/.test(src)
    && /"Token: invalid"/.test(src) && /"Token: not installed"/.test(src),
    'status text uses fixed categories and presence-only token wording');
  has(/"Keep phone", "Keep Steam", "Cancel sync"/, 'prompt choice labels fixed');
  const allJava = src + '\n' + nativeSrc + '\n' + activitySrc;
  ok(!/\/home\//.test(allJava), 'no /home paths in Cloud Java sources');
  ok(!/\b(steamid|accountId|account_id|account)\b/i.test(allJava),
    'no raw account identifiers in Cloud Java sources');
  ok(!/steam-cloud-settings|steam-token\.txt|steam-cloud-backup/.test(allJava),
    'no credential/settings/backup paths in Java UI');
  ok(!/String\.valueOf\(e\)|getMessage\(\)|printStackTrace/.test(src),
    'no raw exception strings in Java UI');
}

// ============================================================================
// Java branch: compile ControlsView.java + generated temp driver, replay probes
// ============================================================================

const DRIVER_JAVA = `package org.tboi.recomp;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

public final class TouchStateDriver {
    private TouchStateDriver() {}

    private static float norm(float v) {
        return Math.abs(v) < 5e-7f ? 0f : v;
    }

    private static String fmt(float v) {
        return String.format(Locale.US, "%.6f", norm(v));
    }

    private static String b(boolean v) {
        return v ? "1" : "0";
    }

    private static long lng(String s) {
        return "MIN".equals(s) ? Long.MIN_VALUE : Long.parseLong(s);
    }

    private static String lngOut(long v) {
        return v == Long.MIN_VALUE ? "MIN" : Long.toString(v);
    }

    private static String join(String[] a) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < a.length; i++) {
            if (i > 0) sb.append(',');
            sb.append(a[i]);
        }
        return sb.toString();
    }

    private static TouchState.Stick stick(Map<String, TouchState.Stick> sticks, String key) {
        TouchState.Stick s = sticks.get(key);
        if (s == null) throw new IllegalStateException("no stick " + key);
        return s;
    }

    private static String dump(TouchState.Stick s, long now) {
        return b(s.active)
                + "|" + fmt(s.baseX) + "," + fmt(s.baseY)
                + "|" + fmt(s.vecX) + "," + fmt(s.vecY)
                + "|" + Integer.toString(s.sector)
                + "|" + fmt(s.lastBaseX) + "," + fmt(s.lastBaseY)
                + "|" + lngOut(s.lastLiftTime)
                + "|" + fmt(s.alpha(now));
    }

    private static String consts() {
        return "STICK_RADIUS=" + fmt(TouchState.STICK_RADIUS)
                + "|BASE_MARGIN=" + fmt(TouchState.BASE_MARGIN)
                + "|RELAND_RADIUS=" + fmt(TouchState.RELAND_RADIUS)
                + "|TAP_SLOP=" + fmt(TouchState.TAP_SLOP)
                + "|HOLD_MS=" + TouchState.HOLD_MS
                + "|SWIPE_STEP=" + fmt(TouchState.SWIPE_STEP)
                + "|FINGER=" + fmt(TouchState.FINGER)
                + "|RELAND_MS=" + TouchState.RELAND_MS
                + "|FADE_MS=" + TouchState.FADE_MS
                + "|MOVE_SECTORS=" + TouchState.MOVE_SECTORS
                + "|FIRE_SECTORS=" + TouchState.FIRE_SECTORS
                + "|MOVE_ENTER=" + fmt(TouchState.MOVE_ENTER)
                + "|MOVE_RELEASE=" + fmt(TouchState.MOVE_RELEASE)
                + "|MOVE_HOLD_DEG=" + fmt(TouchState.MOVE_HOLD_DEG)
                + "|FIRE_ENTER=" + fmt(TouchState.FIRE_ENTER)
                + "|FIRE_RELEASE=" + fmt(TouchState.FIRE_RELEASE)
                + "|FIRE_HOLD_DEG=" + fmt(TouchState.FIRE_HOLD_DEG)
                + "|MOVE_KEYS=" + join(TouchState.MOVE_KEYS)
                + "|FIRE_KEYS=" + join(TouchState.FIRE_KEYS);
    }

    private static boolean flag(String s) {
        return "1".equals(s);
    }

    private static int[] parseState(String csv) {
        int[] s = new int[TouchState.ST_STATE_LEN];
        if (csv == null || csv.isEmpty()) return s;
        String[] p = csv.split(",");
        for (int i = 0; i < p.length && i < s.length; i++) {
            try { s[i] = Integer.parseInt(p[i]); } catch (NumberFormatException e) { s[i] = 0; }
        }
        return s;
    }

    private static String fmtArr(float[] v) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < v.length; i++) {
            if (i > 0) sb.append(',');
            sb.append(fmt(v[i]));
        }
        return sb.toString();
    }

    private static String joinInts(int[] v) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < v.length; i++) {
            if (i > 0) sb.append(',');
            sb.append(v[i]);
        }
        return sb.toString();
    }

    private static String schemaConsts() {
        return "STATE_LEN=" + TouchState.ST_STATE_LEN
                + "|IN_RUN=" + TouchState.ST_IN_RUN
                + "|MENU_SCREEN=" + TouchState.ST_MENU_SCREEN
                + "|PLAYER_COUNT=" + TouchState.ST_PLAYER_COUNT
                + "|CAPS=" + TouchState.ST_CAPS
                + "|HUD_OFFSET=" + TouchState.ST_HUD_OFFSET
                + "|BETTER_TWINS=" + TouchState.ST_BETTER_TWINS
                + "|PLAYER_BASE=" + TouchState.ST_PLAYER_BASE
                + "|PLAYER_STRIDE=" + TouchState.ST_PLAYER_STRIDE
                + "|ACTIVE=" + TouchState.ST_ACTIVE
                + "|ACTIVE_STRIDE=" + TouchState.ST_ACTIVE_STRIDE
                + "|POCKET=" + TouchState.ST_POCKET
                + "|POCKET_STRIDE=" + TouchState.ST_POCKET_STRIDE
                + "|TRINKET=" + TouchState.ST_TRINKET
                + "|BOMBS=" + TouchState.ST_BOMBS
                + "|GOLDEN=" + TouchState.ST_GOLDEN
                + "|MAX_PLAYERS=" + TouchState.MAX_PLAYERS
                + "|CAP_PLAYERS=" + TouchState.CAP_PLAYERS
                + "|CAP_INVENTORY=" + TouchState.CAP_INVENTORY
                + "|CAP_MGR_OPTIONS=" + TouchState.CAP_MGR_OPTIONS
                + "|CAP_PLAYER_TYPE=" + TouchState.CAP_PLAYER_TYPE
                + "|CAP_ACTIVE_FLAGS=" + TouchState.CAP_ACTIVE_FLAGS;
    }

    private static String menuSchemaConsts() {
        return "WALK_LIMIT=" + TouchState.WALK_LIMIT
                + "|WALK_RETRY_FRAMES=" + TouchState.WALK_RETRY_FRAMES
                + "|CONFIRM_SETTLE_FRAMES=" + TouchState.CONFIRM_SETTLE_FRAMES
                + "|CURSOR_SETTLE_FRAMES=" + TouchState.CURSOR_SETTLE_FRAMES
                + "|TWO_FINGER_MS=" + TouchState.TWO_FINGER_MS
                + "|FRAME_MS=" + TouchState.FRAME_MS
                + "|PAUSE_PITCH=" + fmt(TouchState.PAUSE_PITCH)
                + "|PAUSE_OPTIONS_TOP=" + fmt(TouchState.PAUSE_OPTIONS_TOP)
                + "|PAUSE_OPTIONS_PITCH=" + fmt(TouchState.PAUSE_OPTIONS_PITCH)
                + "|PAUSE_REACH=" + fmt(TouchState.PAUSE_REACH)
                + "|KEY_SPACE=" + TouchState.KEY_SPACE
                + "|KEY_Q=" + TouchState.KEY_Q
                + "|KEY_CTRL=" + TouchState.KEY_CTRL
                + "|KEY_E=" + TouchState.KEY_E
                + "|KEY_TAB=" + TouchState.KEY_TAB
                + "|KEY_ESC=" + TouchState.KEY_ESC
                + "|KEY_UP=" + TouchState.KEY_UP
                + "|KEY_DOWN=" + TouchState.KEY_DOWN
                + "|KEY_LEFT=" + TouchState.KEY_LEFT
                + "|KEY_RIGHT=" + TouchState.KEY_RIGHT
                + "|KEY_ENTER=" + TouchState.KEY_ENTER
                + "|MENU_NONE=" + TouchState.MENU_NONE
                + "|MENU_KEY=" + TouchState.MENU_KEY
                + "|MENU_CONFIRM=" + TouchState.MENU_CONFIRM
                + "|MENU_WALK=" + TouchState.MENU_WALK
                + "|ST_MENU_VIEW_Y=" + TouchState.ST_MENU_VIEW_Y
                + "|ST_MENU_SAVE_CURSOR=" + TouchState.ST_MENU_SAVE_CURSOR
                + "|ST_MENU_GAME_CURSOR=" + TouchState.ST_MENU_GAME_CURSOR
                + "|ST_MENU_OPTIONS_CURSOR=" + TouchState.ST_MENU_OPTIONS_CURSOR
                + "|ST_CHAR_SEED_ENTRY=" + TouchState.ST_CHAR_SEED_ENTRY
                + "|ST_CHAR_DIFFICULTY=" + TouchState.ST_CHAR_DIFFICULTY
                + "|ST_CHAR_CURSOR=" + TouchState.ST_CHAR_CURSOR
                + "|ST_PAUSE_STATE=" + TouchState.ST_PAUSE_STATE
                + "|ST_PAUSE_CURSOR=" + TouchState.ST_PAUSE_CURSOR
                + "|ST_PAUSE_OPTIONS_CURSOR=" + TouchState.ST_PAUSE_OPTIONS_CURSOR
                + "|ST_PAUSE_OPTIONS_SCROLL=" + TouchState.ST_PAUSE_OPTIONS_SCROLL
                + "|CAP_PAUSE=" + TouchState.CAP_PAUSE
                + "|CAP_MENU=" + TouchState.CAP_MENU
                + "|MENU_KEYBOARD=" + TouchState.MENU_KEYBOARD
                + "|WALK_VERTICAL=" + TouchState.WALK_VERTICAL
                + "|WALK_HORIZONTAL=" + TouchState.WALK_HORIZONTAL
                + "|WALK_SAVES=" + TouchState.WALK_SAVES
                + "|SCREEN_TITLE=" + TouchState.SCREEN_TITLE
                + "|SCREEN_SAVES=" + TouchState.SCREEN_SAVES
                + "|SCREEN_GAME=" + TouchState.SCREEN_GAME
                + "|SCREEN_CHARACTER=" + TouchState.SCREEN_CHARACTER
                + "|SCREEN_CHALLENGES=" + TouchState.SCREEN_CHALLENGES
                + "|SCREEN_STATS=" + TouchState.SCREEN_STATS
                + "|SCREEN_OPTIONS=" + TouchState.SCREEN_OPTIONS
                + "|SCREEN_MODS=" + TouchState.SCREEN_MODS
                + "|SCREEN_ONLINE=" + TouchState.SCREEN_ONLINE
                + "|MAIN_PITCH=" + fmt(TouchState.MAIN_PITCH)
                + "|MAIN_REACH=" + fmt(TouchState.MAIN_REACH)
                + "|OPTIONS_TOP=" + fmt(TouchState.OPTIONS_TOP)
                + "|OPTIONS_PITCH=" + fmt(TouchState.OPTIONS_PITCH)
                + "|OPTIONS_THRESHOLD=" + fmt(TouchState.OPTIONS_THRESHOLD)
                + "|OPTIONS_MAX_ROW=" + TouchState.OPTIONS_MAX_ROW
                + "|CHAR_DIFF_TOP=" + fmt(TouchState.CHAR_DIFF_TOP)
                + "|CHAR_DIFF_PITCH=" + fmt(TouchState.CHAR_DIFF_PITCH)
                + "|CHAR_DIFF_MAX=" + TouchState.CHAR_DIFF_MAX;
    }

    private static int readField(String name, int[] st) {
        if ("viewY".equals(name)) return TouchState.menuViewY(st);
        if ("saveCursor".equals(name)) return TouchState.menuSaveCursor(st);
        if ("gameCursor".equals(name)) return TouchState.menuGameCursor(st);
        if ("optionsCursor".equals(name)) return TouchState.menuOptionsCursor(st);
        if ("seedEntry".equals(name)) return TouchState.charSeedEntry(st);
        if ("difficulty".equals(name)) return TouchState.charDifficulty(st);
        if ("charCursor".equals(name)) return TouchState.charCursor(st);
        if ("pauseState".equals(name)) return TouchState.pauseState(st);
        if ("pauseCursor".equals(name)) return TouchState.pauseCursor(st);
        if ("pauseOptionsCursor".equals(name)) return TouchState.pauseOptionsCursor(st);
        if ("pauseOptionsScroll".equals(name)) return TouchState.pauseOptionsScroll(st);
        if ("menuCaps".equals(name)) return TouchState.menuCapsAvailable(st) ? 1 : 0;
        if ("pauseCaps".equals(name)) return TouchState.pauseCapsAvailable(st) ? 1 : 0;
        if ("pauseMenuActive".equals(name)) return TouchState.pauseMenuActive(st) ? 1 : 0;
        return -999;
    }

    private static String walkDump(TouchState.MenuWalk w) {
        return b(w.done) + "|" + b(w.aborted) + "|" + w.presses + "|" + w.lastKey
                + "|" + w.lastCursor + "|" + w.waitFrame;
    }

    private static String first4(int[] v) {
        return v[0] + "," + v[1] + "," + v[2] + "," + v[3];
    }

    private static String manifestSummary(String json) {
        HudManifest m = HudManifest.parse(json);
        if (m == null) return "fallback";
        int[] at7 = m.activeAt("7");
        int[] ov4 = m.chargeOverlay(4);
        return "ok"
                + "|cell=" + m.activeCell
                + "|act7=" + at7[0] + "," + at7[1]
                + "|max7=" + m.activeMax("7")
                + "|card5=" + first4(m.pocketCards.get("5"))
                + "|pill1=" + first4(m.pocketPills.get("1"))
                + "|front5=" + first4(m.frontsCards.get("5"))
                + "|bomb=" + first4(m.bombCell)
                + "|golden=" + first4(m.goldenBombCell)
                + "|pause=" + first4(m.pauseCell)
                + "|twin=" + first4(m.twinCell)
                + "|back=" + first4(m.backCell)
                + "|size=" + joinInts(m.chargeSize)
                + "|empty=" + joinInts(m.chargeEmpty)
                + "|full=" + joinInts(m.chargeFull)
                + "|ov4=" + ov4[0] + "," + ov4[1]
                + "|font=" + m.fontFnt + "," + m.fontPng
                + "|sheets=" + m.activesSheet + "," + m.pocketSheet + "," + m.frontsSheet
                + "," + m.bombsSheet + "," + m.marksSheet + "," + m.chargeSheet;
    }

    private static String formatPlan(int[] flat) {
        if (flat.length == 0) return "NONE";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i + 3 < flat.length; i += 4) {
            if (i > 0) sb.append(';');
            sb.append(flat[i]).append(',').append(flat[i + 1]).append(',')
                    .append(flat[i + 2]).append(',').append(flat[i + 3]);
        }
        return sb.toString();
    }

    private static String parse(String[] a, Map<String, TouchState.Stick> sticks,
                                Map<String, TouchState.MenuWalk> walks,
                                Map<String, TouchState.CloudMenu> menus) {
        String op = a[0];
        if ("consts".equals(op)) return consts();
        if ("schema".equals(op)) return schemaConsts();
        if ("menuschema".equals(op)) return menuSchemaConsts();
        if ("readfield".equals(op)) return Integer.toString(readField(a[1], parseState(a[2])));
        if ("viewsettled".equals(op)) {
            return b(TouchState.viewSettled(parseState(a[2]), Integer.parseInt(a[1])));
        }
        if ("pagekey".equals(op)) {
            return Integer.toString(TouchState.pageKey(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2]), Integer.parseInt(a[3])));
        }
        if ("rowconfirm".equals(op)) {
            return b(TouchState.rowTapConfirms(Integer.parseInt(a[1]), Integer.parseInt(a[2]),
                    Float.parseFloat(a[3])));
        }
        if ("walkkey".equals(op)) {
            return Integer.toString(TouchState.walkKeyFor(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2]), flag(a[3])));
        }
        if ("walkopposite".equals(op)) {
            return b(TouchState.walkOpposite(Integer.parseInt(a[1]), Integer.parseInt(a[2])));
        }
        if ("swipekeylogical".equals(op)) {
            return Integer.toString(TouchState.swipeKeyLogical(Integer.parseInt(a[1])));
        }
        if ("twofingertap".equals(op)) {
            return b(TouchState.twoFingerTap(Long.parseLong(a[1]), flag(a[2]), flag(a[3])));
        }
        if ("confirmready".equals(op)) {
            return b(TouchState.confirmReady(Integer.parseInt(a[1]), Integer.parseInt(a[2])));
        }
        if ("backrelease".equals(op)) {
            return b(TouchState.backReleaseFires(parseState(a[6]),
                    Float.parseFloat(a[1]), Float.parseFloat(a[2]),
                    Float.parseFloat(a[3]), Float.parseFloat(a[4]), Float.parseFloat(a[5])));
        }
        if ("pausetap".equals(op)) {
            return joinInts(TouchState.pauseTap(parseState(a[4]), Float.parseFloat(a[1]),
                    Float.parseFloat(a[2]), Float.parseFloat(a[3])));
        }
        if ("menutap".equals(op)) {
            return joinInts(TouchState.menuTap(parseState(a[5]), Integer.parseInt(a[1]),
                    Float.parseFloat(a[2]), Float.parseFloat(a[3]),
                    Float.parseFloat(a[4])));
        }
        if ("walknew".equals(op)) {
            walks.put(a[1], new TouchState.MenuWalk(Integer.parseInt(a[2]), flag(a[3])));
            return "ok";
        }
        if ("walknewmode".equals(op)) {
            walks.put(a[1], new TouchState.MenuWalk(Integer.parseInt(a[2]),
                    Integer.parseInt(a[3])));
            return "ok";
        }
        if ("walkstep".equals(op)) {
            TouchState.MenuWalk w = walks.get(a[1]);
            if (w == null) return "ERR nowalk";
            return Integer.toString(w.step(Integer.parseInt(a[2]), Integer.parseInt(a[3])));
        }
        if ("walkdump".equals(op)) {
            TouchState.MenuWalk w = walks.get(a[1]);
            if (w == null) return "ERR nowalk";
            return walkDump(w);
        }
        if ("hudlayout".equals(op)) {
            return fmtArr(TouchState.hudLayout(Float.parseFloat(a[1])));
        }
        if ("markgrow".equals(op)) {
            return fmt(TouchState.markGrow(Float.parseFloat(a[1]), Float.parseFloat(a[2]),
                    Float.parseFloat(a[3])));
        }
        if ("twinrole".equals(op)) return Integer.toString(TouchState.twinRole(parseState(a[1])));
        if ("esauindex".equals(op)) return Integer.toString(TouchState.esauIndex(parseState(a[1])));
        if ("hudoffset".equals(op)) return fmt(TouchState.hudOffset(parseState(a[1])));
        if ("bettertwins".equals(op)) return b(TouchState.betterTwins(parseState(a[1])));
        if ("activeflags".equals(op)) {
            int[] st = parseState(a[3]);
            int p = Integer.parseInt(a[1]);
            int sl = Integer.parseInt(a[2]);
            return b(TouchState.activeSpecial(st, p, sl)) + ","
                    + b(TouchState.activeTimed(st, p, sl));
        }
        if ("hudhit".equals(op)) {
            return Integer.toString(TouchState.hudHit(parseState(a[4]),
                    Float.parseFloat(a[1]), Float.parseFloat(a[2]), Float.parseFloat(a[3])));
        }
        if ("plan".equals(op)) return formatPlan(TouchState.barPlan(parseState(a[1])));
        if ("barhit".equals(op)) {
            int[] r = TouchState.barHit(parseState(a[4]), Float.parseFloat(a[1]),
                    Float.parseFloat(a[2]), Float.parseFloat(a[3]));
            return r == null ? "NONE" : joinInts(r);
        }
        if ("barhot".equals(op)) {
            return Integer.toString(TouchState.barHot(Integer.parseInt(a[1])));
        }
        if ("chargefrac".equals(op)) {
            return fmt(TouchState.chargeFraction(Integer.parseInt(a[1]), Integer.parseInt(a[2])));
        }
        if ("chargefill".equals(op)) {
            return Integer.toString(TouchState.chargeFill(Float.parseFloat(a[1])));
        }
        if ("chargeoverlay".equals(op)) {
            int[] r = TouchState.chargeOverlayCell(Integer.parseInt(a[1]), flag(a[2]));
            return r == null ? "NONE" : joinInts(r);
        }
        if ("chargeshown".equals(op)) {
            return b(TouchState.chargeShown(Integer.parseInt(a[1]), Integer.parseInt(a[2]), flag(a[3])));
        }
        if ("twinaction".equals(op)) {
            return joinInts(TouchState.twinAction(flag(a[1]), flag(a[2]), Integer.parseInt(a[3])));
        }
        if ("bombtext".equals(op)) return TouchState.bombCountText(Integer.parseInt(a[1]));
        if ("hotconverts".equals(op)) {
            return b(TouchState.hotConverts(Integer.parseInt(a[1]), Integer.parseInt(a[2])));
        }
        if ("hotdownaction".equals(op)) {
            return joinInts(TouchState.hotDownAction(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2]), flag(a[3]), flag(a[4]), Integer.parseInt(a[5])));
        }
        if ("hottapaction".equals(op)) {
            int[] r = TouchState.hotTapAction(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2]), flag(a[3]), flag(a[4]), Integer.parseInt(a[5]));
            return r == null ? "NONE" : joinInts(r);
        }
        if ("hotholdkey".equals(op)) {
            return Integer.toString(TouchState.hotHoldKey(Integer.parseInt(a[1])));
        }
        if ("padvisible".equals(op)) {
            return b(TouchState.padVisible(Integer.parseInt(a[1]), flag(a[2]), flag(a[3])));
        }
        if ("padbuttons".equals(op)) {
            return Integer.toString(TouchState.padButtons(flag(a[1]), flag(a[2])));
        }
        if ("padbit".equals(op)) {
            return Integer.toString(TouchState.padBit(Integer.parseInt(a[1])));
        }
        if ("padkey".equals(op)) {
            return Integer.toString(TouchState.padKey(Integer.parseInt(a[1])));
        }
        if ("padrect".equals(op)) {
            return fmtArr(TouchState.padRect(Integer.parseInt(a[1])));
        }
        if ("padhit".equals(op)) {
            return Integer.toString(TouchState.padHit(Float.parseFloat(a[1]),
                    Float.parseFloat(a[2]), flag(a[3]), flag(a[4])));
        }
        if ("padtogglerect".equals(op)) {
            return fmtArr(TouchState.padToggleRect());
        }
        if ("padtogglehit".equals(op)) {
            return b(TouchState.padToggleHit(Float.parseFloat(a[1]), Float.parseFloat(a[2])));
        }
        if ("toggledpadvisible".equals(op)) {
            return b(TouchState.toggledPadVisible(flag(a[1])));
        }
        if ("triggeraxis".equals(op)) {
            return Integer.toString(TouchState.triggerAxis(Float.parseFloat(a[1])));
        }
        if ("triggercombine".equals(op)) {
            return Integer.toString(TouchState.triggerCombine(Integer.parseInt(a[1]),
                    Float.parseFloat(a[2])));
        }
        if ("hatbits".equals(op)) {
            return Integer.toString(TouchState.hatBits(Float.parseFloat(a[1]),
                    Float.parseFloat(a[2])));
        }
        if ("stickkeybits".equals(op)) {
            return Integer.toString(TouchState.stickKeyBits("1".equals(a[1]),
                    Integer.parseInt(a[2])));
        }
        if ("atlasrect".equals(op)) {
            int[] r = TouchState.sourceRect(Integer.parseInt(a[1]), Integer.parseInt(a[2]),
                    Integer.parseInt(a[3]));
            return r == null ? "NONE" : joinInts(r);
        }
        if ("backshown".equals(op)) return b(TouchState.backShown(parseState(a[1])));
        if ("backlayout".equals(op)) {
            return fmtArr(TouchState.backLayout(Float.parseFloat(a[1]), Float.parseFloat(a[2]),
                    Float.parseFloat(a[3])));
        }
        if ("backhit".equals(op)) {
            return b(TouchState.backHit(Float.parseFloat(a[1]), Float.parseFloat(a[2]),
                    Float.parseFloat(a[3]), Float.parseFloat(a[4]), Float.parseFloat(a[5])));
        }
        if ("manifest".equals(op)) return manifestSummary(a[1]);
        if ("sector".equals(op)) {
            return Integer.toString(TouchState.updateSector(
                    Integer.parseInt(a[1]), Integer.parseInt(a[2]),
                    Float.parseFloat(a[3]), Float.parseFloat(a[4]),
                    Float.parseFloat(a[5]), Float.parseFloat(a[6]),
                    Float.parseFloat(a[7])));
        }
        if ("moveMask".equals(op)) return Integer.toString(TouchState.moveMask(Integer.parseInt(a[1])));
        if ("fireMask".equals(op)) return Integer.toString(TouchState.fireMask(Integer.parseInt(a[1])));
        if ("clamp".equals(op)) return fmt(TouchState.clamp(Float.parseFloat(a[1])));
        if ("clampRange".equals(op)) {
            return fmt(TouchState.clampRange(Float.parseFloat(a[1]), Float.parseFloat(a[2]),
                    Float.parseFloat(a[3])));
        }
        if ("clampBaseX".equals(op)) {
            return fmt(TouchState.clampBaseX(Float.parseFloat(a[1]), Float.parseFloat(a[2])));
        }
        if ("clampBaseY".equals(op)) {
            return fmt(TouchState.clampBaseY(Float.parseFloat(a[1]), Float.parseFloat(a[2])));
        }
        if ("fade".equals(op)) {
            return fmt(TouchState.fadeAlpha(lng(a[1]), Long.parseLong(a[2])));
        }
        if ("reland".equals(op)) {
            return b(TouchState.canReland(lng(a[1]), Long.parseLong(a[2]),
                    Float.parseFloat(a[3]), Float.parseFloat(a[4]),
                    Float.parseFloat(a[5]), Float.parseFloat(a[6])));
        }
        if ("tap".equals(op)) {
            return b(TouchState.isTap(Long.parseLong(a[1]), flag(a[2]), flag(a[3]), flag(a[4])));
        }
        if ("swipe".equals(op)) {
            return Integer.toString(TouchState.swipeDirection(Float.parseFloat(a[1]),
                    Float.parseFloat(a[2])));
        }
        if ("moved".equals(op)) {
            return b(TouchState.movedBeyondSlop(Float.parseFloat(a[1]), Float.parseFloat(a[2])));
        }
        if ("stick".equals(op)) {
            sticks.put(a[1], new TouchState.Stick(flag(a[2])));
            return "ok";
        }
        if ("down".equals(op)) {
            stick(sticks, a[1]).down(Float.parseFloat(a[2]), Float.parseFloat(a[3]),
                    Float.parseFloat(a[4]), Float.parseFloat(a[5]), Long.parseLong(a[6]));
            return "ok";
        }
        if ("move".equals(op)) {
            stick(sticks, a[1]).move(Float.parseFloat(a[2]), Float.parseFloat(a[3]),
                    Float.parseFloat(a[4]), Float.parseFloat(a[5]));
            return "ok";
        }
        if ("up".equals(op)) {
            stick(sticks, a[1]).up(Long.parseLong(a[2]));
            return "ok";
        }
        if ("dump".equals(op)) {
            return dump(stick(sticks, a[1]), Long.parseLong(a[2]));
        }
        if ("cloudchiprect".equals(op)) return fmtArr(TouchState.cloudChipRect());
        if ("cloudchipvisible".equals(op)) {
            return b(TouchState.cloudChipVisible(Integer.parseInt(a[1])));
        }
        if ("cloudchiphit".equals(op)) {
            return b(TouchState.cloudChipHit(Float.parseFloat(a[1]),
                    Float.parseFloat(a[2]), Integer.parseInt(a[3])));
        }
        if ("cloudpanelrect".equals(op)) return fmtArr(TouchState.cloudPanelRect());
        if ("cloudrowrect".equals(op)) {
            return fmtArr(TouchState.cloudRowRect(Integer.parseInt(a[1])));
        }
        if ("cloudrowhit".equals(op)) {
            return fmtArr(TouchState.cloudRowHit(Integer.parseInt(a[1])));
        }
        if ("cloudrowat".equals(op)) {
            return Integer.toString(TouchState.cloudRowAt(Float.parseFloat(a[1]),
                    Float.parseFloat(a[2])));
        }
        if ("cloudpromptrect".equals(op)) return fmtArr(TouchState.cloudPromptRect());
        if ("cloudpromptoptrect".equals(op)) {
            return fmtArr(TouchState.cloudPromptOptionRect(Integer.parseInt(a[1])));
        }
        if ("cloudpromptoptat".equals(op)) {
            return Integer.toString(TouchState.cloudPromptOptionAt(
                    Float.parseFloat(a[1]), Float.parseFloat(a[2])));
        }
        if ("cloudpromptresolve".equals(op)) {
            return Integer.toString(TouchState.cloudPromptResolveChoice(
                    Integer.parseInt(a[1])));
        }
        if ("cloudselectopens".equals(op)) {
            return b(TouchState.cloudSelectOpens(Long.parseLong(a[1]),
                    Integer.parseInt(a[2])));
        }
        if ("cloudstickfocus".equals(op)) {
            return Integer.toString(TouchState.cloudStickFocusDir(Float.parseFloat(a[1])));
        }
        if ("cloudstickadjust".equals(op)) {
            return Integer.toString(TouchState.cloudStickAdjustDir(Float.parseFloat(a[1])));
        }
        if ("cloudrowenabled".equals(op)) {
            return b(TouchState.cloudRowEnabled(Integer.parseInt(a[1]),
                    parseState(a[2])));
        }
        if ("cloudnextpolicy".equals(op)) {
            return Integer.toString(TouchState.cloudNextPolicy(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2])));
        }
        if ("cloudgate".equals(op)) return TouchState.cloudGateReason(parseState(a[1]));
        if ("cloudsynctext".equals(op)) return TouchState.cloudSyncText(parseState(a[1]));
        if ("cloudpolicytext".equals(op)) {
            return TouchState.cloudPolicyText(Integer.parseInt(a[1]));
        }
        if ("cloudtokentext".equals(op)) {
            return TouchState.cloudTokenText(Integer.parseInt(a[1]));
        }
        if ("clouderrorcat".equals(op)) {
            return TouchState.cloudErrorCategory(Integer.parseInt(a[1]));
        }
        if ("cloudresultcat".equals(op)) {
            return TouchState.cloudResultCategory(Integer.parseInt(a[1]),
                    Integer.parseInt(a[2]), Integer.parseInt(a[3]));
        }
        if ("cloudstatussummary".equals(op)) {
            return TouchState.cloudStatusSummary(parseState(a[1]),
                    a.length > 2 ? a[2] : "");
        }
        if ("cloudrowtext".equals(op)) {
            return TouchState.cloudRowText(Integer.parseInt(a[1]), parseState(a[2]),
                    a.length > 3 ? a[3] : "");
        }
        if ("cloudformat".equals(op)) {
            return TouchState.cloudFormatEpoch(Long.parseLong(a[1]));
        }
        if ("cloudnew".equals(op)) {
            menus.put(a[1], new TouchState.CloudMenu());
            return "ok";
        }
        if ("cloudopen".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            m.open();
            if (a.length > 2 && !a[2].isEmpty()) m.syncPrompt(parseState(a[2]));
            return m.dump();
        }
        if ("cloudsync".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            m.syncPrompt(parseState(a[2]));
            return m.dump();
        }
        if ("cloudfocus".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return Integer.toString(m.moveFocus(Integer.parseInt(a[2]),
                    parseState(a[3])));
        }
        if ("cloudensure".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            m.ensureFocus(parseState(a[2]));
            return Integer.toString(m.focus);
        }
        if ("cloudactivate".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.activateRow(Integer.parseInt(a[2]), parseState(a[3])));
        }
        if ("cloudadjust".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.adjustFocused(Integer.parseInt(a[2]), parseState(a[3])));
        }
        if ("cloudtap".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.tap(Float.parseFloat(a[2]), Float.parseFloat(a[3]),
                    parseState(a[4])));
        }
        if ("cloudpromptmove".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return Integer.toString(m.promptMove(Integer.parseInt(a[2])));
        }
        if ("cloudpromptconfirm".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.promptConfirm());
        }
        if ("cloudpromptcancel".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.promptCancel());
        }
        if ("cloudforceclose".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return joinInts(m.forceClose());
        }
        if ("cloudmodal".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return b(m.modal());
        }
        if ("clouddump".equals(op)) {
            TouchState.CloudMenu m = menus.get(a[1]);
            if (m == null) return "ERR nomenu";
            return m.dump();
        }
        return "ERR " + op;
    }

    public static void main(String[] args) throws Exception {
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in));
        Map<String, TouchState.Stick> sticks = new HashMap<String, TouchState.Stick>();
        Map<String, TouchState.MenuWalk> walks = new HashMap<String, TouchState.MenuWalk>();
        Map<String, TouchState.CloudMenu> menus = new HashMap<String, TouchState.CloudMenu>();
        StringBuilder out = new StringBuilder();
        String line;
        int n = 0;
        while ((line = in.readLine()) != null) {
            if (line.isEmpty()) continue;
            String[] a = line.split("\\t", -1);
            out.append(n).append('\\t').append(parse(a, sticks, walks, menus)).append('\\n');
            n++;
        }
        System.out.print(out.toString());
    }
}
`;

function findAndroidJar() {
  const candidates = [];
  for (const k of ['ANDROID_HOME', 'ANDROID_SDK_ROOT']) {
    if (process.env[k]) {
      candidates.push(path.join(process.env[k], 'platforms', 'android-37.0', 'android.jar'));
    }
  }
  candidates.push('/home/caos/Android/platforms/android-37.0/android.jar');
  candidates.push(path.join(os.homedir(), 'Android', 'platforms', 'android-37.0', 'android.jar'));
  for (const c of candidates) {
    if (fs.existsSync(c)) return c;
  }
  // Also accept any installed platform under the standard SDK roots.
  const roots = [];
  for (const k of ['ANDROID_HOME', 'ANDROID_SDK_ROOT']) {
    if (process.env[k]) roots.push(path.join(process.env[k], 'platforms'));
  }
  roots.push('/home/caos/Android/platforms');
  roots.push(path.join(os.homedir(), 'Android', 'platforms'));
  for (const root of roots) {
    let entries = [];
    try {
      entries = fs.readdirSync(root, { withFileTypes: true });
    } catch {
      continue;
    }
    for (const e of entries) {
      if (!e.isDirectory()) continue;
      const c = path.join(root, e.name, 'android.jar');
      if (fs.existsSync(c)) return c;
    }
  }
  return null;
}

function hasJavac() {
  const r = spawnSync('javac', ['-version'], { encoding: 'utf8' });
  return r.status === 0;
}

/*
 * Compile-only Android API stubs used only when no android.jar is installed.
 * TouchState/TouchStateDriver never invoke Android at runtime; these stubs
 * let the JAVA branch compile and execute the real ControlsView.java logic
 * instead of falling back to the JS mirror.
 */
function buildAndroidStubs() {
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'touch-state-android-'));
  const srcRoot = path.join(tmp, 'src');
  const classes = path.join(tmp, 'classes');
  fs.mkdirSync(classes, { recursive: true });
  const files = {
    'android/content/Context.java': `package android.content;
import android.content.res.AssetManager;
import android.content.res.Resources;
public class Context {
    public Resources getResources() { return new Resources(); }
    public java.io.File getFilesDir() { return new java.io.File("."); }
    public AssetManager getAssets() { return new AssetManager(); }
}`,
    'android/content/res/Resources.java': `package android.content.res;
public class Resources {
    public android.util.DisplayMetrics getDisplayMetrics() { return new android.util.DisplayMetrics(); }
}`,
    'android/content/res/AssetManager.java': `package android.content.res;
public class AssetManager {
    public java.io.InputStream open(String name) throws java.io.IOException {
        return new java.io.ByteArrayInputStream(new byte[0]);
    }
}`,
    'android/util/DisplayMetrics.java': `package android.util;
public class DisplayMetrics { public float density = 1f; }`,
    'android/util/Log.java': `package android.util;
public class Log {
    public static int i(String tag, String msg) { return 0; }
}`,
    'android/graphics/Bitmap.java': `package android.graphics;
public class Bitmap {
    public int getWidth() { return 0; }
    public int getHeight() { return 0; }
}`,
    'android/graphics/BitmapFactory.java': `package android.graphics;
public class BitmapFactory {
    public static Bitmap decodeFile(String path) { return null; }
    public static Bitmap decodeStream(java.io.InputStream in) { return null; }
}`,
    'android/graphics/Canvas.java': `package android.graphics;
public class Canvas {
    public void drawCircle(float cx, float cy, float r, Paint paint) {}
    public void drawRoundRect(RectF rect, float rx, float ry, Paint paint) {}
    public void drawRect(RectF rect, Paint paint) {}
    public void drawLine(float sx, float sy, float ex, float ey, Paint paint) {}
    public void drawOval(RectF rect, Paint paint) {}
    public void drawText(String text, float x, float y, Paint paint) {}
    public void drawBitmap(Bitmap bitmap, Rect src, RectF dst, Paint paint) {}
    public void drawPath(Path path, Paint paint) {}
}`,
    'android/graphics/Color.java': `package android.graphics;
public class Color {
    public static final int BLACK = 0xFF000000;
    public static final int WHITE = 0xFFFFFFFF;
}`,
    'android/graphics/Paint.java': `package android.graphics;
public class Paint {
    public static final int ANTI_ALIAS_FLAG = 1;
    public enum Style { FILL, STROKE }
    public enum Align { LEFT, CENTER, RIGHT }
    public enum Cap { BUTT, ROUND, SQUARE }
    public enum Join { MITER, ROUND, BEVEL }
    public Paint() {}
    public Paint(int flags) {}
    public void setColor(int color) {}
    public void setStyle(Style style) {}
    public void setTextAlign(Align align) {}
    public void setTextSize(float size) {}
    public void setStrokeWidth(float width) {}
    public void setStrokeJoin(Join join) {}
    public void setStrokeCap(Cap cap) {}
    public void setAntiAlias(boolean aa) {}
    public void setFilterBitmap(boolean filter) {}
    public void setDither(boolean dither) {}
    public void setTypeface(Typeface tf) {}
    public void setAlpha(int alpha) {}
    public int getAlpha() { return 255; }
    public void setColorFilter(Object filter) {}
}`,
    'android/graphics/Path.java': `package android.graphics;
public class Path {
    public void reset() {}
    public void moveTo(float x, float y) {}
    public void lineTo(float x, float y) {}
    public void close() {}
}`,
    'android/graphics/PorterDuff.java': `package android.graphics;
public class PorterDuff {
    public enum Mode { SRC_IN }
}`,
    'android/graphics/PorterDuffColorFilter.java': `package android.graphics;
public class PorterDuffColorFilter {
    public PorterDuffColorFilter(int color, PorterDuff.Mode mode) {}
}`,
    'android/graphics/Rect.java': `package android.graphics;
public class Rect {
    public Rect() {}
    public void set(int left, int top, int right, int bottom) {}
}`,
    'android/graphics/RectF.java': `package android.graphics;
public class RectF {
    public RectF() {}
    public void set(float left, float top, float right, float bottom) {}
}`,
    'android/graphics/Typeface.java': `package android.graphics;
public class Typeface {
    public static final Typeface MONOSPACE = new Typeface();
    public static final Typeface DEFAULT_BOLD = new Typeface();
    public static final int BOLD = 1;
    public static Typeface create(Typeface family, int style) { return new Typeface(); }
}`,
    'android/os/Handler.java': `package android.os;
public class Handler {
    public Handler(Looper looper) {}
    public boolean post(Runnable r) { return true; }
    public boolean postDelayed(Runnable r, long delayMillis) { return true; }
    public void removeCallbacks(Runnable r) {}
}`,
    'android/os/Looper.java': `package android.os;
public class Looper {
    public static Looper getMainLooper() { return new Looper(); }
}`,
    'android/os/SystemClock.java': `package android.os;
public class SystemClock {
    public static long uptimeMillis() { return 0L; }
}`,
    'android/view/InputDevice.java': `package android.view;
public class InputDevice {
    public static final int SOURCE_JOYSTICK = 0x01000010;
    public static final int SOURCE_GAMEPAD = 0x00000401;
}`,
    'android/view/KeyEvent.java': `package android.view;
public class KeyEvent {
    public static final int ACTION_DOWN = 0;
    public static final int ACTION_UP = 1;
    public static final int KEYCODE_DPAD_UP = 19;
    public static final int KEYCODE_DPAD_DOWN = 20;
    public static final int KEYCODE_DPAD_LEFT = 21;
    public static final int KEYCODE_DPAD_RIGHT = 22;
    public static final int KEYCODE_DPAD_CENTER = 23;
    public static final int KEYCODE_VOLUME_UP = 24;
    public static final int KEYCODE_VOLUME_DOWN = 25;
    public static final int KEYCODE_Q = 45;
    public static final int KEYCODE_E = 33;
    public static final int KEYCODE_R = 46;
    public static final int KEYCODE_SPACE = 62;
    public static final int KEYCODE_ENTER = 66;
    public static final int KEYCODE_TAB = 61;
    public static final int KEYCODE_ESCAPE = 111;
    public static final int KEYCODE_BACK = 4;
    public static final int KEYCODE_CTRL_LEFT = 113;
    public static final int KEYCODE_BUTTON_A = 96;
    public static final int KEYCODE_BUTTON_B = 97;
    public static final int KEYCODE_BUTTON_X = 99;
    public static final int KEYCODE_BUTTON_Y = 100;
    public static final int KEYCODE_BUTTON_L1 = 102;
    public static final int KEYCODE_BUTTON_R1 = 103;
    public static final int KEYCODE_BUTTON_L2 = 104;
    public static final int KEYCODE_BUTTON_R2 = 105;
    public static final int KEYCODE_BUTTON_THUMBL = 106;
    public static final int KEYCODE_BUTTON_THUMBR = 107;
    public static final int KEYCODE_BUTTON_START = 108;
    public static final int KEYCODE_BUTTON_SELECT = 109;
    public int getKeyCode() { return 0; }
    public int getAction() { return 0; }
    public int getRepeatCount() { return 0; }
}`,
    'android/view/MotionEvent.java': `package android.view;
public class MotionEvent {
    public static final int ACTION_DOWN = 0;
    public static final int ACTION_UP = 1;
    public static final int ACTION_MOVE = 2;
    public static final int ACTION_CANCEL = 3;
    public static final int ACTION_POINTER_DOWN = 5;
    public static final int ACTION_POINTER_UP = 6;
    public static final int AXIS_X = 0;
    public static final int AXIS_Y = 1;
    public static final int AXIS_Z = 11;
    public static final int AXIS_RZ = 14;
    public static final int AXIS_RX = 12;
    public static final int AXIS_RY = 13;
    public static final int AXIS_HAT_X = 15;
    public static final int AXIS_HAT_Y = 16;
    public static final int AXIS_LTRIGGER = 17;
    public static final int AXIS_RTRIGGER = 18;
    public int getActionMasked() { return 0; }
    public int getActionIndex() { return 0; }
    public int getPointerCount() { return 0; }
    public int getPointerId(int index) { return 0; }
    public float getX(int index) { return 0f; }
    public float getY(int index) { return 0f; }
    public int getSource() { return 0; }
    public float getAxisValue(int axis) { return 0f; }
}`,
    'android/view/Surface.java': `package android.view;
public class Surface {}`,
    'android/view/View.java': `package android.view;
public class View {
    public View(android.content.Context context) {}
    public void setFocusable(boolean focusable) {}
    public void setFocusableInTouchMode(boolean focusable) {}
    public android.content.Context getContext() { return null; }
    public android.content.res.Resources getResources() { return null; }
    public int getWidth() { return 0; }
    public int getHeight() { return 0; }
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {}
    protected void onDraw(android.graphics.Canvas canvas) {}
    public boolean onTouchEvent(MotionEvent event) { return false; }
    protected void onAttachedToWindow() {}
    protected void onDetachedFromWindow() {}
    public void invalidate() {}
}`,
  };
  const sources = [];
  for (const rel of Object.keys(files)) {
    const p = path.join(srcRoot, rel);
    fs.mkdirSync(path.dirname(p), { recursive: true });
    fs.writeFileSync(p, files[rel]);
    sources.push(p);
  }
  const compile = spawnSync('javac', [
    '-source', '8', '-target', '8', '-encoding', 'UTF-8',
    '-d', classes, ...sources,
  ], { encoding: 'utf8', maxBuffer: 16 * 1024 * 1024 });
  if (compile.status !== 0) {
    fs.rmSync(tmp, { recursive: true, force: true });
    return null;
  }
  return { classes, tmp };
}

function runJavaBranch(androidJar, recorded) {
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'touch-state-'));
  try {
    const pkgDir = path.join(tmp, 'src', 'org', 'tboi', 'recomp');
    fs.mkdirSync(pkgDir, { recursive: true });
    const driverPath = path.join(pkgDir, 'TouchStateDriver.java');
    fs.writeFileSync(driverPath, DRIVER_JAVA);
    const classesDir = path.join(tmp, 'classes');
    fs.mkdirSync(classesDir, { recursive: true });
    const sources = [CONTROLS_PATH, NATIVE_PATH, FONT_PATH, driverPath];
    const compile = spawnSync('javac', [
      '-source', '8', '-target', '8', '-encoding', 'UTF-8',
      '-cp', androidJar, '-d', classesDir, ...sources,
    ], { encoding: 'utf8', maxBuffer: 16 * 1024 * 1024 });
    if (compile.status !== 0) {
      return { ok: false, error: `javac failed (status ${compile.status}):\n${compile.stdout || ''}${compile.stderr || ''}` };
    }
    const run = spawnSync('java', [
      '-cp', classesDir + path.delimiter + androidJar,
      'org.tboi.recomp.TouchStateDriver',
    ], {
      input: recorded.cmds.join('\n') + '\n',
      encoding: 'utf8',
      maxBuffer: 64 * 1024 * 1024,
    });
    if (run.status !== 0) {
      return { ok: false, error: `java driver failed (status ${run.status}):\n${run.stdout || ''}${run.stderr || ''}` };
    }
    const lines = run.stdout.split('\n').filter((l) => l.length > 0);
    if (lines.length !== recorded.expectedResults.length) {
      return { ok: false, error: `java driver returned ${lines.length} results for ${recorded.expectedResults.length} probes` };
    }
    const mismatches = [];
    for (let i = 0; i < lines.length; i++) {
      const tab = lines[i].indexOf('\t');
      const idx = Number(lines[i].slice(0, tab));
      const got = lines[i].slice(tab + 1);
      if (idx !== i) {
        mismatches.push(`probe ${i}: driver index ${idx} (${recorded.cmds[i]})`);
      } else if (got !== recorded.expectedResults[i]) {
        mismatches.push(`probe ${i}: ${recorded.cmds[i]} -> java=${got}, mirror=${recorded.expectedResults[i]}`);
      }
      if (mismatches.length >= 12) break;
    }
    if (mismatches.length) {
      return { ok: false, error: `Java TouchState / mirror mismatch:\n${mismatches.join('\n')}` };
    }
    return { ok: true, probes: lines.length };
  } finally {
    fs.rmSync(tmp, { recursive: true, force: true });
  }
}

// ============================================================================
// Main
// ============================================================================

const recorder = new Recorder();
testConstants(recorder);
testSectors(recorder);
testGeometry(recorder);
testStickLatches(recorder);
testRelandAndFade(recorder);
testTapSwipeHold(recorder);
testPointerGestures(recorder);
testHudSchema(recorder);
testHudLayout(recorder);
testHudCapabilitiesAndRoles(recorder);
testHudHitPriority(recorder);
testBarPlan(recorder);
testBarHitAndBadges(recorder);
testBarKindRouting(recorder);
testChargeBarAndBombs(recorder);
testTwinActionsAndHotConverts(recorder);
testPadGatingAndHotInteractions(recorder);
testPadToggleIcon(recorder);
testPhysicalPadMapping(recorder);
testAtlasBackAndManifest(recorder);
testMenuCoreSchemaAndReadLayer(recorder);
testMenuRowWalk(recorder);
testMenuSwipeHoldBack(recorder);
testMenuPageKeyAndSettle(recorder);
testPausePaperGeometry(recorder);
testMenuPerScreenRouting(recorder);
testCloudMenuGeometry(recorder);
testCloudMenuModel(recorder);
testCloudMenuNavigation(recorder);
testCloudMenuPromptFlow(recorder);
testStaticJavaSource();
testStaticActivitySource();
testStaticCloudMenuSource();
testStaticNoReferenceOffsets();

if (failures.length) {
  console.error(`FAIL ${failures.length} assertion(s):`);
  for (const m of failures) console.error(`  - ${m}`);
  process.exit(1);
}

const androidJar = findAndroidJar();
const javacOk = hasJavac();
let mode;
let probes = 0;

if (androidJar && javacOk) {
  const javaResult = runJavaBranch(androidJar, recorder);
  if (!javaResult.ok) {
    console.error(javaResult.error);
    process.exit(1);
  }
  mode = `JAVA (compiled ControlsView.java + generated driver against ${androidJar})`;
  probes = javaResult.probes;
} else if (javacOk) {
  const stubs = buildAndroidStubs();
  if (stubs) {
    let javaResult;
    try {
      javaResult = runJavaBranch(stubs.classes, recorder);
    } finally {
      fs.rmSync(stubs.tmp, { recursive: true, force: true });
    }
    if (!javaResult.ok) {
      console.error(javaResult.error);
      process.exit(1);
    }
    mode = 'JAVA (compiled ControlsView.java + generated driver against generated compile-only Android API stubs; android.jar not found)';
    probes = javaResult.probes;
  } else {
    mode = 'FALLBACK_JS_MIRROR (android.jar not found and stub compile failed; static Java checks passed)';
  }
} else {
  mode = 'FALLBACK_JS_MIRROR (javac not found; static Java checks passed)';
}

console.log(`MODE: ${mode}`);
console.log(`PASS ${passed} assertions; ${probes || recorder.cmds.length} probes recorded${probes ? ' and verified against Java' : ''}`);
