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
 *
 * Fallback mode (FALLBACK_JS_MIRROR): when javac or android.jar is missing,
 * the assertions below run against a clearly-labelled JS mirror of TouchState,
 * and the Java source literals/tables/draw paths are static-checked.
 */
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const CONTROLS_PATH = path.join(ROOT, 'android/java/org/tboi/recomp/ControlsView.java');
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
  FADE_MS: 120,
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

// Records every probe so the JAVA branch can execute the exact same operations
// against the compiled Java TouchState and compare results probe-by-probe.
class Recorder {
  constructor() {
    this.cmds = [];
    this.expectedResults = [];
    this.sticks = new Map();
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
    'FADE_MS=120',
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
  d = parseDump(R.dump('f1', 2060));
  close(d.alpha, 0.5, 1e-6, 'fade halfway at 60ms');
  d = parseDump(R.dump('f1', 2120));
  close(d.alpha, 0, 1e-6, 'fade gone at 120ms');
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
  has(/static final long FADE_MS\s*=\s*120L\s*;/, 'FADE_MS = 120L');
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

  // no idle overlay: no permanent pad buttons, stick rings, or text panels
  lacks(/\bpaintedCircle\b/, 'no painted pad circles');
  lacks(/\bhitButton\b/, 'no pad button hit testing');
  lacks(/\bROLE_BUTTON\b/, 'no pad button pointer role');
  lacks(/\bString\[\]\s+labels\s*=/, 'no pad button labels');
  lacks(/\bfloat\[\]\s+bx\b/, 'no pad button coordinates');
  lacks(/\bdrawPanel\b/, 'no text panel drawing');
  lacks(/\bdrawHud\b/, 'no legacy HUD text panels');
  lacks(/\bdrawBar\b/, 'no legacy text item bar');
  lacks(/\bdrawBack\b/, 'no legacy BACK panel');
  lacks(/\bdrawRoundRect\b/, 'no rounded text panels');
  lacks(/\bpanelFill\b|\bpanelStroke\b|\bpanelText\b|\bbarFill\b|\bbarStroke\b|\bbarText\b/,
    'no panel/bar paints');
  lacks(/\bbarSlots\b|\blayoutBar\b|\bbarHit\b|\bhotForSlot\b/, 'no legacy bar layout/hit testing');
  lacks(/"MAP"|"ACT"|"TRK"|"TRK2"|"CARD"|"PILL"|"ITEM"|"ITEM2"|"BOMB"|"GOLD"|"< BACK"/,
    'no old text-panel labels');
  lacks(/"NB\b|labels\[|stickDrawR|setBtn\(/, 'no legacy pad/stick layout fields');
  lacks(/\bNB\b/, 'no 10-button overlay count');

  // onDraw: sticks only when active/fading, no permanent circles/panels
  const onDrawStart = src.indexOf('protected void onDraw(Canvas c)');
  ok(onDrawStart >= 0, 'static java: onDraw present');
  const drawStickStart = src.indexOf('private void drawStick(');
  const onDrawBody = onDrawStart >= 0
    ? src.slice(onDrawStart, drawStickStart > onDrawStart ? drawStickStart : onDrawStart + 2000)
    : '';
  ok(/TouchState\.Stick s = i == 0 \? leftStick : rightStick;/.test(onDrawBody),
    'onDraw selects the floating sticks');
  ok(/float alpha = s\.alpha\(now\);/.test(onDrawBody),
    'onDraw uses active/fade alpha');
  ok(/if \(alpha > 0f\) drawStick\(c, s, alpha\);/.test(onDrawBody),
    'onDraw draws a stick only when alpha > 0');
  ok(!/drawCircle|drawRoundRect|drawHud|drawBar|drawBack|paintedCircle/.test(onDrawBody),
    'onDraw has no always-on circles/panels');
  ok(/drawCircle\(bx, by, r, ring\)/.test(src) && /drawCircle\(kx, ky, r \* 0\.42f, fill\)/.test(src),
    'drawStick draws ring + knob only');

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
  const downAt = pointerDown.indexOf('s.down(');
  const moveAt = pointerDown.indexOf('s.move(');
  ok(downAt >= 0 && moveAt > downAt,
    'pointerDown invokes s.move immediately after s.down');
  ok(/s\.down\(cssX, cssY, cssW, cssH, now\);[\s\S]{0,300}?s\.move\(cssX, cssY, cssW, cssH\);/.test(pointerDown),
    'pointerDown passes the same css point to down and move');
  const pointerMove = methodBody(src, 'private void pointerMove(int id, float x, float y)');
  const pointerUp = methodBody(src, 'private void pointerUp(int id)');

  // per-pointer hold timers: one runnable per pointer slot, no shared holdPid
  has(/private final Runnable\[\] holdRun = new Runnable\[MAXP\];/,
    'hold timers are per pointer slot');
  lacks(/\bholdPid\b/, 'no single shared holdPid');
  has(/handler\.removeCallbacks\(holdRun\[i\]\);[\s\S]{0,120}?handler\.postDelayed\(holdRun\[i\], TouchState\.HOLD_MS\)/,
    'pointerDown schedules the slot hold timer with HOLD_MS');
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

  // scale/unit conversion and no game art / adb dependency
  has(/STICK_RADIUS \* density/, 'stick geometry converts CSS px by display density');
  ok(!/\.png|hud-assets|\badb\b/.test(src), 'ControlsView.java references no game art or adb');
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

    private static String parse(String[] a, Map<String, TouchState.Stick> sticks) {
        String op = a[0];
        if ("consts".equals(op)) return consts();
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
        return "ERR " + op;
    }

    public static void main(String[] args) throws Exception {
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in));
        Map<String, TouchState.Stick> sticks = new HashMap<String, TouchState.Stick>();
        StringBuilder out = new StringBuilder();
        String line;
        int n = 0;
        while ((line = in.readLine()) != null) {
            if (line.isEmpty()) continue;
            String[] a = line.split("\\t", -1);
            out.append(n).append('\\t').append(parse(a, sticks)).append('\\n');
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
testStaticJavaSource();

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
} else {
  const why = !javacOk
    ? 'javac not found'
    : `android.jar not found (checked ANDROID_HOME/ANDROID_SDK_ROOT and /home/caos/Android/platforms/android-37.0/android.jar)`;
  mode = `FALLBACK_JS_MIRROR (${why}; static Java checks passed)`;
}

console.log(`MODE: ${mode}`);
console.log(`PASS ${passed} assertions; ${probes || recorder.cmds.length} probes recorded${probes ? ' and verified against Java' : ''}`);
