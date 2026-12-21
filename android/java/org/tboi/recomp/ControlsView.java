package org.tboi.recomp;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;

/**
 * On-screen touch controls + physical gamepad/keyboard routing.
 *
 * Touch follows the browsing-of-isaac reference model:
 *  - no idle overlay: sticks appear only under a thumb in game mode and fade
 *    out on lift; no permanent stick circles, pad buttons or text panels;
 *  - rim-drag floating sticks with sector-latched 8-way move / 4-way fire;
 *  - fire stick re-lands on its previous base within 1200 ms / 65 css px;
 *  - element taps cancel past TAP_SLOP, holds fire once at HOLD_MS and never
 *    also tap; menu swipes step once per SWIPE_STEP;
 *  - menus use direct taps/swipes via native key events.
 *
 * Touch (source 0) and a physical gamepad/keyboard (source 1) are combined in
 * the native XInput state and stay independent; touch never disables the pad.
 * Android-free gesture math lives in {@link TouchState} so it is testable
 * without a device (scripts/test_touch_state.mjs).
 */
public class ControlsView extends View {
    /* physical/source-1 pad bits */
    private static final int BTN_A = 0x1000, BTN_B = 0x2000, BTN_X = 0x4000, BTN_Y = 0x8000;
    private static final int BTN_L1 = 0x0100, BTN_R1 = 0x0200;
    private static final int BTN_START = 0x0010, BTN_SELECT = 0x0020;
    private static final int DP_UP = 0x0001, DP_DOWN = 0x0002, DP_LEFT = 0x0004, DP_RIGHT = 0x0008;

    private static final String CREDIT_TEXT = "RECOMP BY CAOS-OBLIQUO";

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private IsaacFont creditFont;

    private float creditX, creditY, creditSize, creditScale;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private float density = 1f;

    /* Read-only run state from NativeBridge.readGameState (schema v1). */
    private final int[] stateBuf = new int[NativeBridge.STATE_LEN];
    private int stInRun, stScreen = -1;
    private int stActiveId, stActiveCharge, stActiveMax, stActive2Id, stActive2Charge, stActive2Max;
    private int stPocketId, stPocketKind, stPocket2Id, stPocket2Kind;
    private int stTrinket0, stTrinket1, stBombs, stGolden;
    private long stateFingerprint = Long.MIN_VALUE;

    private final Runnable statePoll = new Runnable() {
        @Override
        public void run() {
            pollState();
            handler.postDelayed(this, 120);
        }
    };

    /* game viewport inside the drawable (the FBO is 960x540 letterboxed) */
    private float viewX, viewY, viewW, viewH;

    /* touch state (source 0) */
    private static final int MAXP = 12;
    private static final int ROLE_FREE = 0, ROLE_LEFT = 1, ROLE_RIGHT = 2,
                             ROLE_HOT = 4, ROLE_MENU = 5;
    private static final int HOT_NONE = 0, HOT_ACTIVE = 1, HOT_POCKET = 2, HOT_TRINKET = 3,
                             HOT_BOMB = 4, HOT_MAP = 5, HOT_PAUSE = 6, HOT_SWAP_A = 7,
                             HOT_SWAP_P = 8, HOT_BACK = 9, HOT_TRINKET2 = 10;
    private final int[] pId = new int[MAXP];
    private final int[] pRole = new int[MAXP];   /* 0 free, 1 left stick, 2 right stick, 4 hot, 5 menu */
    private final int[] pHot = new int[MAXP];
    private final int[] pHeld = new int[MAXP];
    private final int[] pSwiped = new int[MAXP];
    private final long[] pDownTime = new long[MAXP];
    private final float[] pStartX = new float[MAXP], pStartY = new float[MAXP];
    private final float[] pAnchorX = new float[MAXP], pAnchorY = new float[MAXP];
    private final boolean[] pMoved = new boolean[MAXP];
    private final TouchState.Stick leftStick = new TouchState.Stick(false);
    private final TouchState.Stick rightStick = new TouchState.Stick(true);
    private final int[] stickPid = {-1, -1};
    private boolean quitSent;

    /* one pending hold per pointer slot so simultaneous holds fire and cancel
     * independently (reference keeps a per-pointer holdTimer) */
    private final Runnable[] holdRun = new Runnable[MAXP];

    private final Runnable fadeRun = new Runnable() {
        @Override
        public void run() {
            long now = SystemClock.uptimeMillis();
            invalidate();
            if (leftStick.fading(now) || rightStick.fading(now)) handler.postDelayed(this, 16L);
        }
    };

    /* gamepad state (source 1) */
    private final java.util.HashMap<Integer, Integer> held = new java.util.HashMap<Integer, Integer>();
    private int padLx, padLy, padRx, padRy, padButtons, padLt, padRt;

    /* menu key sequence queue (direct tap -> key steps) */
    private final java.util.ArrayDeque<Integer> keyQueue = new java.util.ArrayDeque<Integer>();
    private boolean queueRunning;
    private final Runnable queueStep = new Runnable() {
        @Override
        public void run() {
            Integer k = keyQueue.poll();
            if (k == null) {
                queueRunning = false;
                return;
            }
            pulseKey(k.intValue());
            handler.postDelayed(this, 95L);
        }
    };

    public ControlsView(Context c) {
        super(c);
        setFocusable(true);
        setFocusableInTouchMode(true);
        fill.setColor(0x66FFFFFF);
        ring.setColor(0xAAFFFFFF);
        ring.setStyle(Paint.Style.STROKE);
        ring.setStrokeWidth(3f);
        creditFont = IsaacFont.load(c);
        Typeface creditFace = Typeface.create(Typeface.MONOSPACE, Typeface.BOLD);
        creditStroke.setColor(Color.BLACK);
        creditStroke.setStyle(Paint.Style.STROKE);
        creditStroke.setStrokeJoin(Paint.Join.ROUND);
        creditStroke.setTypeface(creditFace);
        creditStroke.setTextAlign(Paint.Align.LEFT);
        creditFill.setColor(Color.WHITE);
        creditFill.setStyle(Paint.Style.FILL);
        creditFill.setTypeface(creditFace);
        creditFill.setTextAlign(Paint.Align.LEFT);
        float d = c.getResources().getDisplayMetrics().density;
        if (d > 0f) density = d;
        for (int i = 0; i < MAXP; i++) {
            pId[i] = -1;
            final int slot = i;
            holdRun[i] = new Runnable() {
                @Override
                public void run() {
                    if (pId[slot] < 0 || pRole[slot] != ROLE_HOT || pMoved[slot] || pHeld[slot] != 0)
                        return;
                    int kind = pHot[slot];
                    if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2) {
                        pHeld[slot] = 1;
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
                    } else if (kind == HOT_MAP) {
                        pHeld[slot] = 1;
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 1);
                    }
                    invalidate();
                }
            };
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        if (w <= 0 || h <= 0) return;
        float d = getResources().getDisplayMetrics().density;
        if (d > 0f) density = d;

        /* 960x540 frame aspect-scaled into the drawable with bars. Touch HUD
         * geometry is authored in the game's 480x270 logical coordinates and
         * mapped through this viewport (not the raw display). */
        float aspect = 480f / 270f;
        if ((float) w / (float) h > aspect) {
            viewH = h;
            viewW = h * aspect;
            viewX = (w - viewW) * 0.5f;
            viewY = 0f;
        } else {
            viewW = w;
            viewH = w / aspect;
            viewX = 0f;
            viewY = (h - viewH) * 0.5f;
        }

        /* Same size as the browsing-of-isaac credit: 0.72 of the game's
         * 480x270 menu-font scale. ControlsView is in physical pixels, so
         * one game pixel is h / 270. */
        creditScale = (h / 270f) * 0.72f;
        float fh = creditFont != null ? creditFont.lineHeight() : 16f;
        creditSize = fh * creditScale;
        creditStroke.setStrokeWidth(Math.max(2f, creditSize * 0.14f));
        creditStroke.setTextSize(creditSize);
        creditFill.setTextSize(creditSize);
        creditX = w * 0.015f;
        creditY = h - h * 0.022f - creditSize;
    }

    /* ---------------- state polling ---------------- */

    private void pollState() {
        int inRun = NativeBridge.readGameState(stateBuf);
        int screen = stateBuf[NativeBridge.ST_MENU_SCREEN];
        int a0 = NativeBridge.activeSlotBase(0, 0);
        int a1 = NativeBridge.activeSlotBase(0, 1);
        int p0 = NativeBridge.pocketSlotBase(0, 0);
        int p1 = NativeBridge.pocketSlotBase(0, 1);
        int aId = stateBuf[a0 + NativeBridge.ST_ACTIVE_ID];
        int aCh = stateBuf[a0 + NativeBridge.ST_ACTIVE_CHARGE];
        int aMax = stateBuf[a0 + NativeBridge.ST_ACTIVE_MAX];
        int a2Id = stateBuf[a1 + NativeBridge.ST_ACTIVE_ID];
        int a2Ch = stateBuf[a1 + NativeBridge.ST_ACTIVE_CHARGE];
        int a2Max = stateBuf[a1 + NativeBridge.ST_ACTIVE_MAX];
        int pId0 = stateBuf[p0 + NativeBridge.ST_POCKET_ID];
        int pKind0 = stateBuf[p0 + NativeBridge.ST_POCKET_KIND];
        int pId1 = stateBuf[p1 + NativeBridge.ST_POCKET_ID];
        int pKind1 = stateBuf[p1 + NativeBridge.ST_POCKET_KIND];
        int t0 = stateBuf[NativeBridge.trinketIndex(0, 0)];
        int t1 = stateBuf[NativeBridge.trinketIndex(0, 1)];
        int bombs = stateBuf[NativeBridge.bombsIndex(0)];
        int golden = stateBuf[NativeBridge.goldenIndex(0)];
        long fp = inRun;
        fp = fp * 31 + screen;
        fp = fp * 31 + aId;
        fp = fp * 31 + aCh;
        fp = fp * 31 + aMax;
        fp = fp * 31 + a2Id;
        fp = fp * 31 + pId0;
        fp = fp * 31 + pKind0;
        fp = fp * 31 + pId1;
        fp = fp * 31 + pKind1;
        fp = fp * 31 + t0;
        fp = fp * 31 + t1;
        fp = fp * 31 + bombs;
        fp = fp * 31 + golden;
        int prevRun = stInRun, prevScreen = stScreen;
        stInRun = inRun;
        stScreen = screen;
        stActiveId = aId; stActiveCharge = aCh; stActiveMax = aMax;
        stActive2Id = a2Id; stActive2Charge = a2Ch; stActive2Max = a2Max;
        stPocketId = pId0; stPocketKind = pKind0;
        stPocket2Id = pId1; stPocket2Kind = pKind1;
        stTrinket0 = t0; stTrinket1 = t1; stBombs = bombs; stGolden = golden;
        if (inRun != prevRun || screen != prevScreen) {
            Log.i("IsaacRecomp", "[touch] run=" + inRun + " screen=" + screen);
            if (prevRun != inRun) clearTouch();
        }
        if (fp != stateFingerprint) {
            stateFingerprint = fp;
            invalidate();
        }
    }

    /* ---------------- geometry helpers ---------------- */

    private float toGameX(float x) { return viewW > 0f ? (x - viewX) / viewW * 480f : 0f; }
    private float toGameY(float y) { return viewH > 0f ? (y - viewY) / viewH * 270f : 0f; }
    private boolean inGameBox(float gx, float gy, float x, float y, float w, float h) {
        return gx >= x && gx < x + w && gy >= y && gy < y + h;
    }

    /* ---------------- touch ---------------- */

    private int slotFor(int id) {
        for (int i = 0; i < MAXP; i++) if (pId[i] == id) return i;
        for (int i = 0; i < MAXP; i++) if (pId[i] < 0) {
            pId[i] = id; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false; pDownTime[i] = 0L;
            return i;
        }
        return -1;
    }

    private int hudHit(float gx, float gy) {
        if (stInRun == 0) return HOT_NONE;
        if (inGameBox(gx, gy, 362f, 4f, 36f, 40f)) return HOT_PAUSE;
        if (inGameBox(gx, gy, 400f, 4f, 76f, 48f)) return HOT_MAP;
        if (stActiveId > 0 && inGameBox(gx, gy, 4f, 4f, 62f, 44f)) return HOT_ACTIVE;
        if ((stTrinket0 > 0 || stTrinket1 > 0) && inGameBox(gx, gy, 4f, 224f, 62f, 42f))
            return HOT_TRINKET;
        if ((stPocketId > 0 || stPocketKind == 2) && inGameBox(gx, gy, 414f, 224f, 62f, 42f))
            return HOT_POCKET;
        return HOT_NONE;
    }

    private void pointerDown(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        long now = SystemClock.uptimeMillis();
        pStartX[i] = x; pStartY[i] = y; pAnchorX[i] = x; pAnchorY[i] = y;
        pMoved[i] = false; pSwiped[i] = 0; pHeld[i] = 0; pHot[i] = HOT_NONE;
        pDownTime[i] = now;
        if (stInRun != 0) {
            int hot = hudHit(toGameX(x), toGameY(y));
            if (hot != HOT_NONE) {
                pRole[i] = ROLE_HOT;
                pHot[i] = hot;
                if (hot == HOT_POCKET || hot == HOT_TRINKET || hot == HOT_TRINKET2 || hot == HOT_MAP) {
                    handler.removeCallbacks(holdRun[i]);
                    handler.postDelayed(holdRun[i], TouchState.HOLD_MS);
                }
                return;
            }
            /* Floating sticks: left half selects move, right half selects
             * fire; if that stick is owned, try the other, else ignore.
             * IsaacActivity locks sensor landscape, so the portrait rest
             * sticks from reference §1.2 are intentionally omitted. */
            int first = x < getWidth() * 0.5f ? 0 : 1;
            int chosen = -1;
            if (stickPid[first] < 0) chosen = first;
            else if (stickPid[1 - first] < 0) chosen = 1 - first;
            if (chosen < 0) {
                /* both sticks owned by other pointers: ignore (no click-through) */
                pRole[i] = ROLE_FREE;
                return;
            }
            TouchState.Stick s = chosen == 0 ? leftStick : rightStick;
            float inv = 1f / density;   /* CSS px; view bounds are the safe viewport */
            float cssX = x * inv, cssY = y * inv;
            float cssW = getWidth() * inv, cssH = getHeight() * inv;
            s.down(cssX, cssY, cssW, cssH, now);
            /* Reference startStick places the base then immediately calls
             * moveStick with the touch point: re-landing and edge-clamped
             * touches get their vector/sector without waiting for a move. */
            s.move(cssX, cssY, cssW, cssH);
            stickPid[chosen] = id;
            pRole[i] = chosen == 0 ? ROLE_LEFT : ROLE_RIGHT;
            return;
        }
        /* menus: direct tap or swipe, no sticks */
        pRole[i] = ROLE_MENU;
    }

    private void pointerMove(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        int role = pRole[i];
        if (role == ROLE_LEFT || role == ROLE_RIGHT) {
            TouchState.Stick s = role == ROLE_LEFT ? leftStick : rightStick;
            float inv = 1f / density;
            s.move(x * inv, y * inv, getWidth() * inv, getHeight() * inv);
            return;
        }
        if (role == ROLE_HOT || role == ROLE_MENU) {
            float inv = 1f / density;
            if (!pMoved[i]
                    && TouchState.movedBeyondSlop((x - pStartX[i]) * inv, (y - pStartY[i]) * inv))
                pMoved[i] = true;
            if (role == ROLE_MENU) {
                int dir = TouchState.swipeDirection(
                        (x - pAnchorX[i]) * inv, (y - pAnchorY[i]) * inv);
                if (dir != TouchState.SWIPE_NONE) {
                    pSwiped[i] = 1;
                    pulseKey(swipeKey(dir));
                    /* reset the anchor so another SWIPE_STEP steps again */
                    pAnchorX[i] = x;
                    pAnchorY[i] = y;
                }
            }
        }
    }

    private static int swipeKey(int dir) {
        switch (dir) {
            case TouchState.SWIPE_RIGHT: return KeyEvent.KEYCODE_DPAD_RIGHT;
            case TouchState.SWIPE_DOWN: return KeyEvent.KEYCODE_DPAD_DOWN;
            case TouchState.SWIPE_LEFT: return KeyEvent.KEYCODE_DPAD_LEFT;
            case TouchState.SWIPE_UP: return KeyEvent.KEYCODE_DPAD_UP;
            default: return 0;
        }
    }

    private boolean hasOtherPointers(int slot) {
        for (int j = 0; j < MAXP; j++) {
            if (j != slot && pId[j] >= 0) return true;
        }
        return false;
    }

    private void pointerUp(int id) {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] != id) continue;
            long now = SystemClock.uptimeMillis();
            int role = pRole[i];
            handler.removeCallbacks(holdRun[i]);
            if (role == ROLE_LEFT || role == ROLE_RIGHT) {
                int idx = role == ROLE_LEFT ? 0 : 1;
                if (stickPid[idx] == id) {
                    TouchState.Stick s = idx == 0 ? leftStick : rightStick;
                    s.up(now);
                    stickPid[idx] = -1;
                    startFade();
                }
            } else if (role == ROLE_HOT) {
                int kind = pHot[i];
                if (pHeld[i] != 0) {
                    if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2)
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 0);
                    else if (kind == HOT_MAP)
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
                } else if (TouchState.isTap(now - pDownTime[i], pMoved[i], pSwiped[i] != 0, false)) {
                    hotTap(kind);
                }
            } else if (role == ROLE_MENU) {
                /* A lift only taps once no other pointer is still down. The
                 * two-finger Escape itself is deferred to Task 2.3. */
                if (!hasOtherPointers(i)
                        && TouchState.isTap(now - pDownTime[i], pMoved[i], pSwiped[i] != 0, false)) {
                    menuTap(pStartX[i], pStartY[i]);
                }
            }
            pId[i] = -1; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false; pDownTime[i] = 0L;
            return;
        }
    }

    private void startFade() {
        handler.removeCallbacks(fadeRun);
        handler.postDelayed(fadeRun, 16L);
        invalidate();
    }

    private void hotTap(int kind) {
        switch (kind) {
            case HOT_ACTIVE: pulseKey(KeyEvent.KEYCODE_SPACE); break;
            case HOT_POCKET: pulseKey(KeyEvent.KEYCODE_Q); break;
            case HOT_TRINKET:
            case HOT_TRINKET2:
            case HOT_SWAP_A:
            case HOT_SWAP_P: pulseKey(KeyEvent.KEYCODE_CTRL_LEFT); break;
            case HOT_BOMB: pulseKey(KeyEvent.KEYCODE_E); break;
            case HOT_MAP: pulseKey(KeyEvent.KEYCODE_TAB); break;
            case HOT_PAUSE:
            case HOT_BACK: pulseKey(KeyEvent.KEYCODE_ESCAPE); break;
            default: break;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            int idx = ev.getActionIndex();
            pointerDown(ev.getPointerId(idx), ev.getX(idx), ev.getY(idx));
        } else if (action == MotionEvent.ACTION_MOVE) {
            for (int i = 0; i < ev.getPointerCount(); i++) {
                pointerMove(ev.getPointerId(i), ev.getX(i), ev.getY(i));
            }
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP) {
            int idx = ev.getActionIndex();
            pointerUp(ev.getPointerId(idx));
            if (action == MotionEvent.ACTION_UP) {
                /* last finger up: release anything left */
                for (int i = 0; i < MAXP; i++) if (pId[i] >= 0) pointerUp(pId[i]);
            }
        } else if (action == MotionEvent.ACTION_CANCEL) {
            clearTouch();
        }
        pushTouch();
        invalidate();
        return true;
    }

    private void pushTouch() {
        int lx = 0, ly = 0, rx = 0, ry = 0;
        int mask = 0;
        if (leftStick.active && leftStick.sector >= 0) {
            int mm = TouchState.moveMask(leftStick.sector);
            mask |= mm;
            float mx = ((mm & DP_RIGHT) != 0 ? 1f : 0f) - ((mm & DP_LEFT) != 0 ? 1f : 0f);
            float my = ((mm & DP_DOWN) != 0 ? 1f : 0f) - ((mm & DP_UP) != 0 ? 1f : 0f);
            if (mx != 0f && my != 0f) {
                mx *= 0.70710678f;
                my *= 0.70710678f;
            }
            lx = (int) (mx * 32767f);
            ly = (int) (-my * 32767f);
        }
        if (rightStick.active && rightStick.sector >= 0) {
            int fm = TouchState.fireMask(rightStick.sector);
            float mx = ((fm & DP_RIGHT) != 0 ? 1f : 0f) - ((fm & DP_LEFT) != 0 ? 1f : 0f);
            float my = ((fm & DP_DOWN) != 0 ? 1f : 0f) - ((fm & DP_UP) != 0 ? 1f : 0f);
            rx = (int) (mx * 32767f);
            ry = (int) (-my * 32767f);
        }
        NativeBridge.setTouch(lx, ly, rx, ry, mask, 0, 0);
        checkQuit(mask | padButtons);
    }

    private void checkQuit(int mask) {
        boolean combo = (mask & (BTN_START | BTN_SELECT)) == (BTN_START | BTN_SELECT);
        if (combo && !quitSent) {
            quitSent = true;
            NativeBridge.requestQuit();
        } else if (!combo) {
            quitSent = false;
        }
    }

    private void clearTouch() {
        handler.removeCallbacks(fadeRun);
        for (int i = 0; i < MAXP; i++) {
            handler.removeCallbacks(holdRun[i]);
            if (pId[i] >= 0 && pRole[i] == ROLE_HOT && pHeld[i] != 0) {
                int kind = pHot[i];
                if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2)
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 0);
                else if (kind == HOT_MAP)
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
            }
            pId[i] = -1; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false; pDownTime[i] = 0L;
        }
        leftStick.reset();
        rightStick.reset();
        stickPid[0] = -1;
        stickPid[1] = -1;
    }

    /* ---------------- menu key injection ---------------- */

    private void pulseKey(final int code) {
        NativeBridge.keyEvent(code, 1);
        handler.postDelayed(new Runnable() {
            @Override public void run() { NativeBridge.keyEvent(code, 0); }
        }, 45L);
    }

    private void queueKey(int code) {
        keyQueue.add(Integer.valueOf(code));
        if (!queueRunning) {
            queueRunning = true;
            handler.postDelayed(queueStep, 15L);
        }
    }

    private void queueRepeat(int code, int n) {
        for (int i = 0; i < n; i++) queueKey(code);
    }

    private boolean menuBackHit(float gx, float gy) {
        return stScreen >= 2 && gx >= 0f && gx < 62f && gy >= 0f && gy < 42f;
    }

    private void menuTap(float x, float y) {
        float gx = toGameX(x), gy = toGameY(y);
        int screen = stScreen;
        if (screen < 2) {
            queueKey(KeyEvent.KEYCODE_ENTER);
            return;
        }
        if (menuBackHit(gx, gy) || gx < 0f || gx >= 480f || gy < 0f || gy >= 270f) {
            queueKey(KeyEvent.KEYCODE_ESCAPE);
            return;
        }
        if (screen == 2) {
            /* file select: three files plus EDIT FILE strip along the bottom */
            if (gy >= 25f && gy < 220f) {
                int idx = gx < 160f ? 0 : (gx < 320f ? 1 : 2);
                queueRepeat(KeyEvent.KEYCODE_DPAD_LEFT, 3);
                queueRepeat(KeyEvent.KEYCODE_DPAD_RIGHT, idx);
                queueKey(KeyEvent.KEYCODE_ENTER);
            }
            return;
        }
        if (screen == 3) {
            /* main menu paper: OPTIONS etc rows, and the MODS paper on the right */
            if (gx >= 330f && gx < 465f && gy >= 150f && gy < 210f) {
                queueKey(KeyEvent.KEYCODE_TAB);
                return;
            }
            float[] rows = {68f, 90f, 113f, 136f, 158f, 180f};
            int best = -1;
            float dist = 1e9f;
            for (int i = 0; i < rows.length; i++) {
                float d = Math.abs(gy - rows[i]);
                if (d < dist) { dist = d; best = i; }
            }
            if (best >= 0 && dist <= 16f && gx >= 120f && gx < 350f) {
                queueRepeat(KeyEvent.KEYCODE_DPAD_UP, 6);
                queueRepeat(KeyEvent.KEYCODE_DPAD_DOWN, best);
                queueKey(KeyEvent.KEYCODE_ENTER);
            }
            return;
        }
        if (screen == 5) {
            /* character select: seed paper, difficulty, arrows and confirm */
            if (gx >= 340f && gx < 475f && gy >= 30f && gy < 105f) {
                queueKey(KeyEvent.KEYCODE_TAB);
                return;
            }
            if (gx >= 350f && gx < 480f && gy >= 110f && gy < 202f) {
                int target = Math.max(0, Math.min(3, Math.round((gy - 136f) / 21f)));
                queueRepeat(KeyEvent.KEYCODE_DPAD_UP, 4);
                queueRepeat(KeyEvent.KEYCODE_DPAD_DOWN, target);
                return;
            }
            if (gx >= 205f && gx < 275f && gy >= 60f && gy < 175f) {
                queueKey(KeyEvent.KEYCODE_ENTER);
            } else if (gx >= 120f && gx < 205f && gy >= 40f && gy < 200f) {
                queueKey(KeyEvent.KEYCODE_DPAD_LEFT);
            } else if (gx >= 275f && gx < 350f && gy >= 40f && gy < 200f) {
                queueKey(KeyEvent.KEYCODE_DPAD_RIGHT);
            } else {
                queueKey(KeyEvent.KEYCODE_ESCAPE);
            }
            return;
        }
        if (screen == 10) {
            /* Options: swipe moves; a tap steps the selected row left/right. */
            if (gy >= 70f && gy <= 240f) {
                queueKey(gx < 262f ? KeyEvent.KEYCODE_DPAD_LEFT : KeyEvent.KEYCODE_DPAD_RIGHT);
            }
            return;
        }
        /* other papers (challenges, stats, mods, online): tap confirms */
        queueKey(KeyEvent.KEYCODE_ENTER);
    }

    /* ---------------- physical gamepad + keyboard ---------------- */

    private static int padKeyBit(int code) {
        switch (code) {
            case KeyEvent.KEYCODE_BUTTON_A: return BTN_A;
            case KeyEvent.KEYCODE_BUTTON_B: return BTN_B;
            case KeyEvent.KEYCODE_BUTTON_X: return BTN_X;
            case KeyEvent.KEYCODE_BUTTON_Y: return BTN_Y;
            case KeyEvent.KEYCODE_BUTTON_L1: return BTN_L1;
            case KeyEvent.KEYCODE_BUTTON_R1: return BTN_R1;
            case KeyEvent.KEYCODE_BUTTON_START: return BTN_START;
            case KeyEvent.KEYCODE_BUTTON_SELECT: return BTN_SELECT;
            case KeyEvent.KEYCODE_BUTTON_THUMBL: return 0x0040;
            case KeyEvent.KEYCODE_BUTTON_THUMBR: return 0x0080;
            case KeyEvent.KEYCODE_BUTTON_L2: return -1;
            case KeyEvent.KEYCODE_BUTTON_R2: return -2;
            case KeyEvent.KEYCODE_DPAD_UP: return DP_UP;
            case KeyEvent.KEYCODE_DPAD_DOWN: return DP_DOWN;
            case KeyEvent.KEYCODE_DPAD_LEFT: return DP_LEFT;
            case KeyEvent.KEYCODE_DPAD_RIGHT: return DP_RIGHT;
            default: return 0;
        }
    }

    private void refreshPadButtons() {
        int bits = 0, lt = 0, rt = 0;
        for (Integer v : held.values()) {
            int b = v;
            if (b > 0) bits |= b;
            else if (b == -1) lt = 255;
            else if (b == -2) rt = 255;
        }
        padButtons = bits;
        padLt = lt;
        padRt = rt;
    }

    private void pushPad() {
        NativeBridge.setPad(padLx, padLy, padRx, padRy, padButtons, padLt, padRt);
        checkQuit(padButtons);
    }

    public boolean handleKey(KeyEvent e) {
        int code = e.getKeyCode();
        int action = e.getAction();
        if (action != KeyEvent.ACTION_DOWN && action != KeyEvent.ACTION_UP) return false;
        if (code == KeyEvent.KEYCODE_VOLUME_UP || code == KeyEvent.KEYCODE_VOLUME_DOWN)
            return false;
        boolean down = action == KeyEvent.ACTION_DOWN;
        int b = padKeyBit(code);
        if (b != 0) {
            if (down) {
                if (e.getRepeatCount() == 0) held.put(code, b);
            } else {
                held.remove(code);
            }
            refreshPadButtons();
            pushPad();
            return true;
        }
        NativeBridge.keyEvent(code, down ? 1 : 0);
        return true;
    }

    public boolean handleMotion(MotionEvent e) {
        if ((e.getSource() & InputDevice.SOURCE_JOYSTICK) != InputDevice.SOURCE_JOYSTICK)
            return false;
        float x = e.getAxisValue(MotionEvent.AXIS_X);
        float y = e.getAxisValue(MotionEvent.AXIS_Y);
        float ax = e.getAxisValue(MotionEvent.AXIS_Z);
        float ay = e.getAxisValue(MotionEvent.AXIS_RZ);
        if (ax == 0f && ay == 0f) {
            ax = e.getAxisValue(MotionEvent.AXIS_RX);
            ay = e.getAxisValue(MotionEvent.AXIS_RY);
        }
        padLx = (int) (TouchState.clamp(x) * 32767f);
        padLy = (int) (-TouchState.clamp(y) * 32767f);
        padRx = (int) (TouchState.clamp(ax) * 32767f);
        padRy = (int) (-TouchState.clamp(ay) * 32767f);
        float lt = e.getAxisValue(MotionEvent.AXIS_LTRIGGER);
        float rt = e.getAxisValue(MotionEvent.AXIS_RTRIGGER);
        if (lt > 0f) padLt = (int) (TouchState.clamp(lt) * 255f);
        if (rt > 0f) padRt = (int) (TouchState.clamp(rt) * 255f);
        float hx = e.getAxisValue(MotionEvent.AXIS_HAT_X);
        float hy = e.getAxisValue(MotionEvent.AXIS_HAT_Y);
        int hat = 0;
        if (hy < -0.5f) hat |= DP_UP;
        if (hy > 0.5f) hat |= DP_DOWN;
        if (hx < -0.5f) hat |= DP_LEFT;
        if (hx > 0.5f) hat |= DP_RIGHT;
        int bits = 0;
        for (Integer v : held.values()) if (v > 0) bits |= v;
        padButtons = bits | hat;
        pushPad();
        return true;
    }

    /** Called from onPause: drop all touch/gamepad state. */
    public void releaseAll() {
        keyQueue.clear();
        queueRunning = false;
        handler.removeCallbacks(queueStep);
        clearTouch();
        held.clear();
        padLx = padLy = padRx = padRy = 0;
        padButtons = 0; padLt = padRt = 0;
        NativeBridge.setTouch(0, 0, 0, 0, 0, 0, 0);
        NativeBridge.setPad(0, 0, 0, 0, 0, 0, 0);
        invalidate();
    }

    /* ---------------- drawing ---------------- */

    @Override
    protected void onDraw(Canvas c) {
        long now = SystemClock.uptimeMillis();
        for (int i = 0; i < 2; i++) {
            TouchState.Stick s = i == 0 ? leftStick : rightStick;
            float alpha = s.alpha(now);
            if (alpha > 0f) drawStick(c, s, alpha);
        }

        /* Port credit, bottom-left of the picture (like browsing-of-isaac's
         * "ported by xreamm"): on the title screen (screen 1) and main menu
         * paper (screen 3), dark outline first, then white fill. */
        final int menuScreen = stScreen;
        if (creditSize > 0f && (menuScreen == 1 || menuScreen == 3)) {
            if (creditFont != null) {
                float sh = Math.max(1f, creditScale);
                creditFont.draw(c, CREDIT_TEXT, creditX + sh, creditY + sh, creditScale, 0xFF1A1A1A);
                creditFont.draw(c, CREDIT_TEXT, creditX, creditY, creditScale, 0xFFFFFFFF);
            } else {
                c.drawText(CREDIT_TEXT, creditX, creditY + creditSize * 0.8f, creditStroke);
                c.drawText(CREDIT_TEXT, creditX, creditY + creditSize * 0.8f, creditFill);
            }
        }
    }

    private void drawStick(Canvas c, TouchState.Stick s, float alpha) {
        float r = TouchState.STICK_RADIUS * density;
        float bx = s.baseX * density;
        float by = s.baseY * density;
        float kx = bx + s.vecX * r;
        float ky = by + s.vecY * r;
        int ringAlpha = ring.getAlpha();
        int fillAlpha = fill.getAlpha();
        ring.setStrokeWidth(Math.max(2f, r * 0.06f));
        ring.setAlpha((int) (ringAlpha * alpha));
        fill.setAlpha((int) (fillAlpha * alpha));
        c.drawCircle(bx, by, r, ring);
        c.drawCircle(kx, ky, r * 0.42f, fill);
        ring.setAlpha(ringAlpha);
        fill.setAlpha(fillAlpha);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        handler.removeCallbacks(statePoll);
        handler.post(statePoll);
    }

    @Override
    protected void onDetachedFromWindow() {
        handler.removeCallbacks(statePoll);
        for (int i = 0; i < MAXP; i++) handler.removeCallbacks(holdRun[i]);
        handler.removeCallbacks(fadeRun);
        handler.removeCallbacks(queueStep);
        keyQueue.clear();
        queueRunning = false;
        super.onDetachedFromWindow();
    }
}

/**
 * Android-free reference touch gesture math (browsing-of-isaac parity).
 * Units are reference CSS pixels and milliseconds; ControlsView converts
 * physical pixels through display density before calling these helpers.
 */
final class TouchState {
    static final float STICK_RADIUS = 52f;
    static final float BASE_MARGIN = 60f;       /* STICK_RADIUS + 8 */
    static final float RELAND_RADIUS = 65f;     /* STICK_RADIUS * 1.25 */
    static final float TAP_SLOP = 14f;
    static final long HOLD_MS = 450L;
    static final float SWIPE_STEP = 34f;
    static final float FINGER = 40f;            /* row-tap pitch threshold */
    static final long RELAND_MS = 1200L;
    static final long FADE_MS = 120L;

    static final int MOVE_SECTORS = 8;
    static final int FIRE_SECTORS = 4;
    static final float MOVE_ENTER = 0.25f;
    static final float MOVE_RELEASE = 0.20f;
    static final float MOVE_HOLD_DEG = 6f;
    static final float FIRE_ENTER = 0.12f;
    static final float FIRE_RELEASE = 0.09f;
    static final float FIRE_HOLD_DEG = 8f;
    static final String[] MOVE_KEYS = {"d", "d+s", "s", "a+s", "a", "a+w", "w", "d+w"};
    static final String[] FIRE_KEYS = {"right", "down", "left", "up"};

    /* direction bits mirror the Android touch d-pad bits (y down) */
    static final int DIR_UP = 0x0001, DIR_DOWN = 0x0002, DIR_LEFT = 0x0004, DIR_RIGHT = 0x0008;

    static final int SWIPE_NONE = 0, SWIPE_RIGHT = 1, SWIPE_DOWN = 2, SWIPE_LEFT = 3, SWIPE_UP = 4;

    private TouchState() {}

    static float clamp(float v) {
        return v > 1f ? 1f : (v < -1f ? -1f : v);
    }

    static float clampRange(float v, float lo, float hi) {
        if (hi < lo) return (lo + hi) * 0.5f;
        return v < lo ? lo : (v > hi ? hi : v);
    }

    static float clampBaseX(float x, float w) {
        return clampRange(x, BASE_MARGIN, w - BASE_MARGIN);
    }

    static float clampBaseY(float y, float h) {
        return clampRange(y, BASE_MARGIN, h - BASE_MARGIN);
    }

    static int updateSector(int latched, int sectors, float enter, float release,
                            float holdDeg, float x, float y) {
        if (sectors <= 0) return -1;
        boolean held = latched >= 0 && latched < sectors;
        float len = (float) Math.hypot(x, y);
        if (held) {
            if (len <= release) return -1;
        } else if (len <= enter) {
            return -1;
        }
        float width = 360f / sectors;
        float angle = (float) Math.toDegrees(Math.atan2(y, x));
        if (angle < 0f) angle += 360f;
        if (held) {
            float delta = angle - latched * width;
            while (delta > 180f) delta -= 360f;
            while (delta < -180f) delta += 360f;
            if (Math.abs(delta) <= width * 0.5f + holdDeg + 1e-4f) return latched;
        }
        int nearest = (int) Math.round(angle / width);
        if (nearest >= sectors) nearest -= sectors;
        if (nearest < 0) nearest += sectors;
        return nearest;
    }

    static int moveMask(int sector) {
        switch (sector) {
            case 0: return DIR_RIGHT;
            case 1: return DIR_RIGHT | DIR_DOWN;
            case 2: return DIR_DOWN;
            case 3: return DIR_LEFT | DIR_DOWN;
            case 4: return DIR_LEFT;
            case 5: return DIR_LEFT | DIR_UP;
            case 6: return DIR_UP;
            case 7: return DIR_RIGHT | DIR_UP;
            default: return 0;
        }
    }

    static int fireMask(int sector) {
        switch (sector) {
            case 0: return DIR_RIGHT;
            case 1: return DIR_DOWN;
            case 2: return DIR_LEFT;
            case 3: return DIR_UP;
            default: return 0;
        }
    }

    static boolean movedBeyondSlop(float dx, float dy) {
        return (float) Math.hypot(dx, dy) > TAP_SLOP;
    }

    static int swipeDirection(float dx, float dy) {
        float ax = Math.abs(dx), ay = Math.abs(dy);
        if (Math.max(ax, ay) < SWIPE_STEP) return SWIPE_NONE;
        if (ax > ay) {
            if (dx < 0f) return SWIPE_RIGHT;
            if (dx > 0f) return SWIPE_LEFT;
            return SWIPE_NONE;
        }
        if (dy < 0f) return SWIPE_DOWN;
        if (dy > 0f) return SWIPE_UP;
        return SWIPE_NONE;
    }

    static boolean isTap(long durationMs, boolean moved, boolean swiped, boolean held) {
        return durationMs >= 0L && durationMs < HOLD_MS && !moved && !swiped && !held;
    }

    static boolean canReland(long lastLiftTime, long now, float lastX, float lastY,
                             float x, float y) {
        if (lastLiftTime == Long.MIN_VALUE) return false;
        long dt = now - lastLiftTime;
        if (dt < 0L || dt > RELAND_MS) return false;
        return (float) Math.hypot(x - lastX, y - lastY) <= RELAND_RADIUS + 1e-4f;
    }

    static float fadeAlpha(long fadeStart, long now) {
        if (fadeStart == Long.MIN_VALUE) return 0f;
        long dt = now - fadeStart;
        if (dt < 0L) return 1f;
        if (dt >= FADE_MS) return 0f;
        return 1f - (float) dt / (float) FADE_MS;
    }

    static final class Stick {
        final boolean fire;
        boolean active;
        float baseX, baseY;
        float vecX, vecY;
        int sector = -1;
        float lastBaseX, lastBaseY;
        long lastLiftTime = Long.MIN_VALUE;
        long fadeStart = Long.MIN_VALUE;

        Stick(boolean fire) {
            this.fire = fire;
        }

        void down(float x, float y, float w, float h, long now) {
            if (fire && canReland(lastLiftTime, now, lastBaseX, lastBaseY, x, y)) {
                baseX = lastBaseX;
                baseY = lastBaseY;
            } else {
                baseX = clampBaseX(x, w);
                baseY = clampBaseY(y, h);
            }
            vecX = 0f;
            vecY = 0f;
            sector = -1;
            active = true;
            fadeStart = Long.MIN_VALUE;
        }

        void move(float x, float y, float w, float h) {
            if (!active) return;
            float dx = x - baseX, dy = y - baseY;
            float len = (float) Math.hypot(dx, dy);
            if (len > STICK_RADIUS) {
                float over = len - STICK_RADIUS;
                baseX = clampBaseX(baseX + dx / len * over, w);
                baseY = clampBaseY(baseY + dy / len * over, h);
                dx = x - baseX;
                dy = y - baseY;
            }
            vecX = clamp(dx / STICK_RADIUS);
            vecY = clamp(dy / STICK_RADIUS);
            if (fire) {
                sector = updateSector(sector, FIRE_SECTORS, FIRE_ENTER, FIRE_RELEASE,
                        FIRE_HOLD_DEG, vecX, vecY);
            } else {
                sector = updateSector(sector, MOVE_SECTORS, MOVE_ENTER, MOVE_RELEASE,
                        MOVE_HOLD_DEG, vecX, vecY);
            }
        }

        void up(long now) {
            if (!active) return;
            active = false;
            vecX = 0f;
            vecY = 0f;
            sector = -1;
            lastBaseX = baseX;
            lastBaseY = baseY;
            lastLiftTime = now;
            fadeStart = now;
        }

        void reset() {
            active = false;
            vecX = 0f;
            vecY = 0f;
            baseX = 0f;
            baseY = 0f;
            sector = -1;
            lastBaseX = 0f;
            lastBaseY = 0f;
            lastLiftTime = Long.MIN_VALUE;
            fadeStart = Long.MIN_VALUE;
        }

        boolean fading(long now) {
            return !active && fadeAlpha(fadeStart, now) > 0f;
        }

        float alpha(long now) {
            return active ? 1f : fadeAlpha(fadeStart, now);
        }
    }
}
