package org.tboi.recomp;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;

/**
 * On-screen touch controls + physical gamepad/keyboard routing.
 *
 * Browsing-of-isaac-style touch model on Android:
 *  - left/right floating sticks appear where the thumb lands in the lower
 *    halves and disappear on release (no permanent idle circles);
 *  - the game's own HUD is tappable: minimap, pause mark, active item,
 *    trinket and pocket item;
 *  - a bottom-centre item bar shows active item + charge, pocket/card/pill,
 *    trinket and bombs, and is tappable (tap use, hold drop/swap);
 *  - menus are driven by direct taps and swipes rather than sticks;
 *  - the compact face/bumper/STR/SEL/R/CTL buttons remain available for
 *    anyone who prefers them.
 *
 * Touch (source 0) and a physical gamepad (source 1) are packed into the same
 * XInput state the recompiled game reads in isaac_native_pad_state. Menu/HUD
 * actions that are keyboard keys are delivered through NativeBridge.keyEvent.
 */
public class ControlsView extends View {
    private static final int BTN_A = 0x1000, BTN_B = 0x2000, BTN_X = 0x4000, BTN_Y = 0x8000;
    private static final int BTN_L1 = 0x0100, BTN_R1 = 0x0200;
    private static final int BTN_START = 0x0010, BTN_SELECT = 0x0020;
    private static final int DP_UP = 0x0001, DP_DOWN = 0x0002, DP_LEFT = 0x0004, DP_RIGHT = 0x0008;

    private static final int NB = 10;
    private final String[] labels = {"A", "B", "X", "Y", "L1", "R1", "STR", "SEL", "R", "CTL"};
    private final int[] bit = {BTN_A, BTN_B, BTN_X, BTN_Y, BTN_L1, BTN_R1, BTN_START, BTN_SELECT, 0, 0};
    /* Key-buttons (index >= 8) forward a keyboard event instead of a pad bit. */
    private final int[] keyCode = {0, 0, 0, 0, 0, 0, 0, 0,
                                   KeyEvent.KEYCODE_R, KeyEvent.KEYCODE_CTRL_LEFT};
    private final float[] bx = new float[NB], by = new float[NB], br = new float[NB];

    private static final String CREDIT_TEXT = "RECOMP BY CAOS-OBLIQUO";

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint panelFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint panelStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint panelText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint barFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint barStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint barText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private IsaacFont creditFont;

    private float creditX, creditY, creditSize, creditScale;
    private final Handler handler = new Handler(Looper.getMainLooper());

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

    private float stickR;
    private float stickDrawR;
    /* game viewport inside the drawable (the FBO is 960x540 letterboxed) */
    private float viewX, viewY, viewW, viewH;

    /* touch state (source 0) */
    private static final int MAXP = 12;
    private static final int ROLE_FREE = 0, ROLE_LEFT = 1, ROLE_RIGHT = 2, ROLE_BUTTON = 3,
                             ROLE_HOT = 4, ROLE_MENU = 5;
    private static final int HOT_NONE = 0, HOT_ACTIVE = 1, HOT_POCKET = 2, HOT_TRINKET = 3,
                             HOT_BOMB = 4, HOT_MAP = 5, HOT_PAUSE = 6, HOT_SWAP_A = 7,
                             HOT_SWAP_P = 8, HOT_BACK = 9, HOT_TRINKET2 = 10;
    private static final long HOLD_MS = 450L;
    private final int[] pId = new int[MAXP];
    private final int[] pRole = new int[MAXP];   /* 0 free, 1 left stick, 2 right stick, 3 button, 4 hot, 5 menu */
    private final int[] pBtn = new int[MAXP];
    private final int[] pHot = new int[MAXP];
    private final int[] pHeld = new int[MAXP];
    private final int[] pSwiped = new int[MAXP];
    private final float[] pStartX = new float[MAXP], pStartY = new float[MAXP];
    private final float[] pAnchorX = new float[MAXP], pAnchorY = new float[MAXP];
    private final boolean[] pMoved = new boolean[MAXP];
    private int lx, ly, rx, ry;                   /* XInput orientation: Y up positive */
    private boolean leftActive, rightActive;
    private float anchorLX, anchorLY, anchorRX, anchorRY;
    private int pressedBits;
    private boolean quitSent;
    private int holdPid = -1;

    private final Runnable holdRun = new Runnable() {
        @Override
        public void run() {
            int i = slotForPointer(holdPid);
            holdPid = -1;
            if (i < 0 || pRole[i] != ROLE_HOT || pMoved[i]) return;
            int kind = pHot[i];
            if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2) {
                pHeld[i] = 1;
                NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
            } else if (kind == HOT_MAP) {
                pHeld[i] = 1;
                NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 1);
            }
            invalidate();
        }
    };

    /* gamepad state (source 1) */
    private final java.util.HashMap<Integer, Integer> held = new java.util.HashMap<Integer, Integer>();
    private int padLx, padLy, padRx, padRy, padButtons, padLt, padRt;

    /* item bar slots, laid out in display pixels for drawing + hit testing */
    private static final int SLOT_ACTIVE = 0, SLOT_POCKET = 1, SLOT_TRINKET = 2, SLOT_BOMB = 3,
                             SLOT_SWAP_A = 4, SLOT_SWAP_P = 5, SLOT_TRINKET2 = 6;
    private static final int MAX_SLOTS = 8;
    private static final class Slot {
        int kind, id, charge, max, pkind, count;
        boolean golden;
        float x, y, w, h;
    }
    private final Slot[] barSlots = new Slot[MAX_SLOTS];
    private int barCount;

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
        text.setColor(Color.WHITE);
        text.setTextAlign(Paint.Align.CENTER);
        panelFill.setColor(0x55000000);
        panelStroke.setColor(0x99FFFFFF);
        panelStroke.setStyle(Paint.Style.STROKE);
        panelStroke.setStrokeWidth(2f);
        panelText.setColor(0xFFFFFFFF);
        panelText.setTextAlign(Paint.Align.CENTER);
        panelText.setTypeface(Typeface.DEFAULT_BOLD);
        barFill.setColor(0x77000000);
        barStroke.setColor(0xCCFFFFFF);
        barStroke.setStyle(Paint.Style.STROKE);
        barStroke.setStrokeWidth(2f);
        barText.setColor(Color.WHITE);
        barText.setTextAlign(Paint.Align.CENTER);
        barText.setTypeface(Typeface.DEFAULT_BOLD);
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
        for (int i = 0; i < MAXP; i++) pId[i] = -1;
        for (int i = 0; i < MAX_SLOTS; i++) barSlots[i] = new Slot();
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        if (w <= 0 || h <= 0) return;
        float r = h * 0.058f;
        float off = h * 0.105f;
        float cx = w * 0.855f, cy = h * 0.60f;
        setBtn(0, cx, cy + off, r);      /* A (bottom, Xbox position) */
        setBtn(1, cx + off, cy, r);      /* B (right) */
        setBtn(2, cx - off, cy, r);      /* X (left) */
        setBtn(3, cx, cy - off, r);      /* Y (top) */
        setBtn(4, w * 0.65f, h * 0.17f, r * 0.80f);   /* L1 */
        setBtn(5, w * 0.93f, h * 0.17f, r * 0.80f);   /* R1 */
        setBtn(6, w * 0.535f, h * 0.085f, r * 0.72f); /* START */
        setBtn(7, w * 0.45f, h * 0.085f, r * 0.72f);  /* SELECT */
        setBtn(8, w * 0.365f, h * 0.085f, r * 0.72f); /* R (restart) */
        setBtn(9, w * 0.28f, h * 0.085f, r * 0.72f);  /* CTL */
        stickR = h * 0.11f;
        stickDrawR = h * 0.095f;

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
        layoutBar();
    }

    private void setBtn(int i, float x, float y, float r) {
        bx[i] = x; by[i] = y; br[i] = r;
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
            layoutBar();
            invalidate();
        }
    }

    /* ---------------- geometry helpers ---------------- */

    private float toGameX(float x) { return viewW > 0f ? (x - viewX) / viewW * 480f : 0f; }
    private float toGameY(float y) { return viewH > 0f ? (y - viewY) / viewH * 270f : 0f; }
    private float gamePx(float gx) { return viewX + gx / 480f * viewW; }
    private float gamePy(float gy) { return viewY + gy / 270f * viewH; }
    private float gamePw(float gw) { return gw / 480f * viewW; }
    private float gamePh(float gh) { return gh / 270f * viewH; }
    private boolean inGameBox(float gx, float gy, float x, float y, float w, float h) {
        return gx >= x && gx < x + w && gy >= y && gy < y + h;
    }

    private void layoutBar() {
        barCount = 0;
        if (stInRun == 0) return;
        if (stActiveId > 0) addSlot(SLOT_ACTIVE, stActiveId, stActiveCharge, stActiveMax, 0, 0, false);
        if (stActive2Id > 0) addSlot(SLOT_SWAP_A, stActive2Id, stActive2Charge, stActive2Max, 0, 0, false);
        if (stPocketId > 0 || stPocketKind == 2) addSlot(SLOT_POCKET, stPocketId, 0, 0, stPocketKind, 0, false);
        if (stPocket2Id > 0 || stPocket2Kind == 2) addSlot(SLOT_SWAP_P, stPocket2Id, 0, 0, stPocket2Kind, 0, false);
        if (stTrinket0 > 0) addSlot(SLOT_TRINKET, stTrinket0, 0, 0, 0, 0, false);
        if (stTrinket1 > 0) addSlot(SLOT_TRINKET2, stTrinket1, 0, 0, 0, 0, false);
        if (stBombs > 0 || stGolden != 0) addSlot(SLOT_BOMB, 0, 0, 0, 0, stBombs, stGolden != 0);
        if (barCount == 0 || viewW <= 0f) return;
        float sw = Math.max(54f, viewH * 0.125f);
        float sh = sw * 0.78f;
        float gap = Math.max(4f, sw * 0.07f);
        float total = barCount * sw + (barCount - 1) * gap;
        float x = viewX + (viewW - total) * 0.5f;
        float y = viewY + viewH - sh - viewH * 0.012f;
        for (int i = 0; i < barCount; i++) {
            Slot s = barSlots[i];
            s.x = x; s.y = y; s.w = sw; s.h = sh;
            x += sw + gap;
        }
    }

    private void addSlot(int kind, int id, int charge, int max, int pkind, int count, boolean golden) {
        if (barCount >= MAX_SLOTS) return;
        Slot s = barSlots[barCount++];
        s.kind = kind; s.id = id; s.charge = charge; s.max = max;
        s.pkind = pkind; s.count = count; s.golden = golden;
    }

    /* ---------------- touch ---------------- */

    private int slotFor(int id) {
        for (int i = 0; i < MAXP; i++) if (pId[i] == id) return i;
        for (int i = 0; i < MAXP; i++) if (pId[i] < 0) {
            pId[i] = id; pRole[i] = ROLE_FREE; pBtn[i] = 0; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false;
            return i;
        }
        return -1;
    }

    private int slotForPointer(int id) {
        if (id < 0) return -1;
        for (int i = 0; i < MAXP; i++) if (pId[i] == id) return i;
        return -1;
    }

    private int hitButton(float x, float y) {
        for (int i = 0; i < NB; i++) {
            float dx = x - bx[i], dy = y - by[i];
            if (dx * dx + dy * dy <= (br[i] * 1.25f) * (br[i] * 1.25f)) return i;
        }
        return -1;
    }

    private int barHit(float x, float y) {
        for (int i = 0; i < barCount; i++) {
            Slot s = barSlots[i];
            if (x >= s.x - 4f && x <= s.x + s.w + 4f && y >= s.y - 4f && y <= s.y + s.h + 4f)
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

    private int hotForSlot(int idx) {
        Slot s = barSlots[idx];
        switch (s.kind) {
            case SLOT_ACTIVE: return HOT_ACTIVE;
            case SLOT_SWAP_A: return HOT_SWAP_A;
            case SLOT_POCKET: return HOT_POCKET;
            case SLOT_SWAP_P: return HOT_SWAP_P;
            case SLOT_TRINKET: return HOT_TRINKET;
            case SLOT_TRINKET2: return HOT_TRINKET2;
            case SLOT_BOMB: return HOT_BOMB;
            default: return HOT_NONE;
        }
    }

    private void pointerDown(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        pStartX[i] = x; pStartY[i] = y; pAnchorX[i] = x; pAnchorY[i] = y;
        pMoved[i] = false; pSwiped[i] = 0; pHeld[i] = 0; pHot[i] = HOT_NONE;
        int b = hitButton(x, y);
        if (b >= 0) {
            pRole[i] = ROLE_BUTTON;
            pBtn[i] = b;
            if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 1);
            else pressedBits |= bit[b];
            return;
        }
        layoutBar();
        if (stInRun != 0) {
            int slot = barHit(x, y);
            int hot = slot >= 0 ? hotForSlot(slot) : hudHit(toGameX(x), toGameY(y));
            if (hot != HOT_NONE) {
                pRole[i] = ROLE_HOT;
                pHot[i] = hot;
                if (hot == HOT_POCKET || hot == HOT_TRINKET || hot == HOT_TRINKET2 || hot == HOT_MAP) {
                    holdPid = id;
                    handler.removeCallbacks(holdRun);
                    handler.postDelayed(holdRun, HOLD_MS);
                }
                return;
            }
            if (x < getWidth() * 0.42f && y > getHeight() * 0.30f) {
                pRole[i] = ROLE_LEFT;
                leftActive = true;
                anchorLX = x; anchorLY = y;
                lx = 0; ly = 0;
                return;
            }
            if (x > getWidth() * 0.45f && y > getHeight() * 0.35f) {
                pRole[i] = ROLE_RIGHT;
                rightActive = true;
                anchorRX = x; anchorRY = y;
                rx = 0; ry = 0;
                return;
            }
            pRole[i] = ROLE_FREE;
            return;
        }
        /* menus: a tap or swipe, no sticks */
        pRole[i] = ROLE_MENU;
    }

    private void pointerMove(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        if (pRole[i] == ROLE_LEFT) {
            float dx = clamp((x - anchorLX) / stickR), dy = clamp((y - anchorLY) / stickR);
            lx = (int) (dx * 32767); ly = (int) (-dy * 32767);
            return;
        }
        if (pRole[i] == ROLE_RIGHT) {
            float dx = clamp((x - anchorRX) / stickR), dy = clamp((y - anchorRY) / stickR);
            rx = (int) (dx * 32767); ry = (int) (-dy * 32767);
            return;
        }
        if (pRole[i] == ROLE_HOT) {
            float slop = Math.max(12f, viewW * 0.015f);
            if (Math.hypot(x - pStartX[i], y - pStartY[i]) > slop) pMoved[i] = true;
            return;
        }
        if (pRole[i] == ROLE_MENU) {
            float slop = Math.max(14f, viewW * 0.020f);
            if (Math.hypot(x - pStartX[i], y - pStartY[i]) > slop) pMoved[i] = true;
            if (pSwiped[i] == 0) {
                float dx = x - pAnchorX[i], dy = y - pAnchorY[i];
                float step = Math.max(28f, viewW * 0.065f);
                if (Math.max(Math.abs(dx), Math.abs(dy)) >= step) {
                    pSwiped[i] = 1;
                    int key = Math.abs(dx) > Math.abs(dy)
                            ? (dx < 0 ? KeyEvent.KEYCODE_DPAD_RIGHT : KeyEvent.KEYCODE_DPAD_LEFT)
                            : (dy < 0 ? KeyEvent.KEYCODE_DPAD_DOWN : KeyEvent.KEYCODE_DPAD_UP);
                    pulseKey(key);
                    pAnchorX[i] = x; pAnchorY[i] = y;
                }
            }
            return;
        }
    }

    private void pointerUp(int id) {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] != id) continue;
            int role = pRole[i];
            if (holdPid == id) {
                handler.removeCallbacks(holdRun);
                holdPid = -1;
            }
            if (role == ROLE_LEFT) {
                lx = 0; ly = 0; leftActive = false;
            } else if (role == ROLE_RIGHT) {
                rx = 0; ry = 0; rightActive = false;
            } else if (role == ROLE_BUTTON) {
                int b = pBtn[i];
                if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 0);
                else pressedBits &= ~bit[b];
            } else if (role == ROLE_HOT) {
                int kind = pHot[i];
                if (pHeld[i] != 0) {
                    if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2)
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 0);
                    else if (kind == HOT_MAP)
                        NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
                } else if (!pMoved[i]) {
                    hotTap(kind);
                }
            } else if (role == ROLE_MENU) {
                if (pSwiped[i] == 0 && !pMoved[i]) menuTap(pStartX[i], pStartY[i]);
            }
            pId[i] = -1; pRole[i] = ROLE_FREE; pBtn[i] = 0; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false;
            return;
        }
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

    private static float clamp(float v) {
        return v > 1f ? 1f : (v < -1f ? -1f : v);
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
        int mask = pressedBits;
        if (ly > 10922) mask |= DP_UP;
        if (ly < -10922) mask |= DP_DOWN;
        if (lx < -10922) mask |= DP_LEFT;
        if (lx > 10922) mask |= DP_RIGHT;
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
        handler.removeCallbacks(holdRun);
        holdPid = -1;
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_BUTTON) {
                int b = pBtn[i];
                if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 0);
            } else if (pId[i] >= 0 && pRole[i] == ROLE_HOT && pHeld[i] != 0) {
                int kind = pHot[i];
                if (kind == HOT_POCKET || kind == HOT_TRINKET || kind == HOT_TRINKET2)
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 0);
                else if (kind == HOT_MAP)
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
            }
            pId[i] = -1; pRole[i] = ROLE_FREE; pBtn[i] = 0; pHot[i] = HOT_NONE;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false;
        }
        lx = ly = rx = ry = 0;
        leftActive = rightActive = false;
        pressedBits = 0;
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
        checkQuit(pressedBits | padButtons);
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
        padLx = (int) (clamp(x) * 32767f);
        padLy = (int) (-clamp(y) * 32767f);
        padRx = (int) (clamp(ax) * 32767f);
        padRy = (int) (-clamp(ay) * 32767f);
        float lt = e.getAxisValue(MotionEvent.AXIS_LTRIGGER);
        float rt = e.getAxisValue(MotionEvent.AXIS_RTRIGGER);
        if (lt > 0f) padLt = (int) (clamp(lt) * 255f);
        if (rt > 0f) padRt = (int) (clamp(rt) * 255f);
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
        float r = getHeight() * 0.058f;
        ring.setStrokeWidth(Math.max(2f, r * 0.06f));
        text.setTextSize(r * 0.85f);
        layoutBar();

        /* Floating sticks: drawn only while a thumb is down (no idle circles). */
        if (leftActive) drawStick(c, anchorLX, anchorLY, lx, ly);
        if (rightActive) drawStick(c, anchorRX, anchorRY, rx, ry);

        for (int i = 0; i < NB; i++) {
            boolean pressed = false;
            for (int k = 0; k < MAXP; k++)
                if (pRole[k] == ROLE_BUTTON && pBtn[k] == i) pressed = true;
            paintedCircle(c, bx[i], by[i], br[i], pressed, labels[i], r * 0.85f);
        }

        if (stInRun != 0) {
            drawHud(c);
            drawBar(c);
        } else if (stScreen >= 2) {
            drawBack(c);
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

    private void drawStick(Canvas c, float ax, float ay, int nx, int ny) {
        c.drawCircle(ax, ay, stickDrawR, ring);
        float kx = ax + (nx / 32767f) * stickDrawR;
        float ky = ay - (ny / 32767f) * stickDrawR;
        c.drawCircle(kx, ky, stickDrawR * 0.42f, fill);
    }

    private void drawPanel(Canvas c, float gx, float gy, float gw, float gh, String label) {
        float x = gamePx(gx), y = gamePy(gy), w = gamePw(gw), h = gamePh(gh);
        c.drawRoundRect(x, y, x + w, y + h, h * 0.28f, h * 0.28f, panelFill);
        c.drawRoundRect(x, y, x + w, y + h, h * 0.28f, h * 0.28f, panelStroke);
        panelText.setTextSize(h * 0.42f);
        Paint.FontMetrics fm = panelText.getFontMetrics();
        c.drawText(label, x + w * 0.5f, y + h * 0.5f - (fm.ascent + fm.descent) * 0.5f, panelText);
    }

    private void drawHud(Canvas c) {
        drawPanel(c, 404f, 8f, 68f, 36f, "MAP");
        drawPanel(c, 366f, 8f, 32f, 32f, "II");
        if (stActiveId > 0) drawPanel(c, 6f, 8f, 56f, 36f, "ACT");
        if (stTrinket0 > 0 || stTrinket1 > 0) drawPanel(c, 6f, 230f, 56f, 32f, "TRK");
        if (stPocketId > 0 || stPocketKind == 2) {
            String label = stPocketKind == 2 ? "ACT" : (stPocketKind == 1 ? "CARD" : "PILL");
            drawPanel(c, 418f, 230f, 56f, 32f, label);
        }
    }

    private void drawBack(Canvas c) {
        float x = gamePx(4f), y = gamePy(6f), w = gamePw(56f), h = gamePh(32f);
        c.drawRoundRect(x, y, x + w, y + h, h * 0.28f, h * 0.28f, panelFill);
        c.drawRoundRect(x, y, x + w, y + h, h * 0.28f, h * 0.28f, panelStroke);
        panelText.setTextSize(h * 0.46f);
        Paint.FontMetrics fm = panelText.getFontMetrics();
        c.drawText("< BACK", x + w * 0.5f, y + h * 0.5f - (fm.ascent + fm.descent) * 0.5f, panelText);
    }

    private void drawBar(Canvas c) {
        if (barCount == 0) return;
        for (int i = 0; i < barCount; i++) {
            Slot s = barSlots[i];
            c.drawRoundRect(s.x, s.y, s.x + s.w, s.y + s.h, s.h * 0.22f, s.h * 0.22f, barFill);
            c.drawRoundRect(s.x, s.y, s.x + s.w, s.y + s.h, s.h * 0.22f, s.h * 0.22f, barStroke);
            String top, bottom;
            switch (s.kind) {
                case SLOT_ACTIVE:
                    top = "ITEM";
                    bottom = "#" + s.id + (s.max > 0 ? "  " + s.charge + "/" + s.max : "  " + s.charge);
                    break;
                case SLOT_SWAP_A:
                    top = "ITEM2";
                    bottom = "#" + s.id;
                    break;
                case SLOT_POCKET:
                case SLOT_SWAP_P:
                    top = s.pkind == 2 ? "ACT" : (s.pkind == 1 ? "CARD" : "PILL");
                    if (s.kind == SLOT_SWAP_P) top = "2 " + top;
                    bottom = "#" + s.id;
                    break;
                case SLOT_TRINKET:
                    top = "TRK";
                    bottom = "#" + s.id;
                    break;
                case SLOT_TRINKET2:
                    top = "TRK2";
                    bottom = "#" + s.id;
                    break;
                case SLOT_BOMB:
                    top = s.golden ? "GOLD" : "BOMB";
                    bottom = "x" + Math.min(99, s.count);
                    break;
                default:
                    top = ""; bottom = "";
            }
            barText.setTextSize(s.h * 0.22f);
            Paint.FontMetrics fm = barText.getFontMetrics();
            float baseline = s.y + s.h * 0.30f - (fm.ascent + fm.descent) * 0.5f;
            c.drawText(top, s.x + s.w * 0.5f, baseline, barText);
            barText.setTextSize(s.h * 0.28f);
            fm = barText.getFontMetrics();
            baseline = s.y + s.h * 0.62f - (fm.ascent + fm.descent) * 0.5f;
            c.drawText(bottom, s.x + s.w * 0.5f, baseline, barText);
            if (s.kind == SLOT_ACTIVE && s.max > 0) {
                float frac = Math.max(0f, Math.min(1f, (float) s.charge / (float) s.max));
                float bx0 = s.x + s.w * 0.12f, bx1 = s.x + s.w * 0.88f;
                float by0 = s.y + s.h * 0.84f, by1 = s.y + s.h * 0.93f;
                c.drawRect(bx0, by0, bx1, by1, panelStroke);
                if (frac > 0f) c.drawRect(bx0, by0, bx0 + (bx1 - bx0) * frac, by1, panelText);
            }
        }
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
        handler.removeCallbacks(holdRun);
        handler.removeCallbacks(queueStep);
        keyQueue.clear();
        queueRunning = false;
        super.onDetachedFromWindow();
    }

    private void paintedCircle(Canvas c, float x, float y, float r, boolean pressed,
                               String label, float textSize) {
        c.drawCircle(x, y, r, pressed ? fill : ring);
        text.setTextSize(textSize * 0.9f);
        Paint.FontMetrics fm = text.getFontMetrics();
        c.drawText(label, x, y - (fm.ascent + fm.descent) / 2f, text);
    }
}
