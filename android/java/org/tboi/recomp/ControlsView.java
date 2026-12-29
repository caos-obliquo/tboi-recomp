package org.tboi.recomp;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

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
    private final Paint stickBase = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint stickEdge = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint hudFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint hudStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint hudText = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint hudBitmapPaint = new Paint();
    private final Rect hudSrc = new Rect();
    private final RectF hudDst = new RectF();
    private final Path hudPath = new Path();
    private IsaacFont creditFont;

    private HudAssets hudAssets;
    private boolean hudAssetsTried;
    private boolean hudAssetsLogged;

    private float creditX, creditY, creditSize, creditScale;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private float density = 1f;

    /* Read-only run state from NativeBridge.readGameState (schema v1). */
    private final int[] stateBuf = new int[NativeBridge.STATE_LEN];
    private int stInRun, stScreen = -1;
    /* Deferred Task 2.4 cutscene hook: no verified 1.9.7.20 source exists yet,
     * so this stays false and is never assigned until Task 2.4 wires one. */
    private boolean stCinematic;
    private long stateFingerprint = Long.MIN_VALUE;
    /* Shared menu core state (walk + settle guards). */
    private int lastMenuViewY;
    private boolean menuViewSettled = true;
    private int menuPageKey = Integer.MIN_VALUE;
    private long menuPaperAt = Long.MIN_VALUE;
    private long menuCursorAt = Long.MIN_VALUE;
    private boolean menuWalkPressed;
    private TouchState.MenuWalk menuWalk;
    private boolean menuWalkConfirm;
    private int menuWalkFrame;
    private final Runnable menuWalkRun = new Runnable() {
        @Override
        public void run() { stepMenuWalk(); }
    };
    private final Runnable menuConfirmRun = new Runnable() {
        @Override
        public void run() { requestMenuConfirm(); }
    };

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
                             ROLE_HOT = 4, ROLE_MENU = 5, ROLE_PAD = 6,
                             ROLE_TOGGLE = 7, ROLE_CLOUD = 8;
    private static final int HOT_NONE = TouchState.HOT_NONE,
                             HOT_ACTIVE = TouchState.HOT_ACTIVE,
                             HOT_POCKET = TouchState.HOT_POCKET,
                             HOT_TRINKET = TouchState.HOT_TRINKET,
                             HOT_BOMB = TouchState.HOT_BOMB,
                             HOT_MAP = TouchState.HOT_MAP,
                             HOT_PAUSE = TouchState.HOT_PAUSE,
                             HOT_SWAP_A = TouchState.HOT_SWAP_A,
                             HOT_SWAP_P = TouchState.HOT_SWAP_P,
                             HOT_BACK = TouchState.HOT_BACK,
                             HOT_TRINKET2 = TouchState.HOT_TRINKET2,
                             HOT_TWIN = TouchState.HOT_TWIN;
    private final int[] pId = new int[MAXP];
    private final int[] pRole = new int[MAXP];   /* 0 free, 1 left stick, 2 right stick, 4 hot, 5 menu */
    private final int[] pHot = new int[MAXP];
    private final int[] pBar = new int[MAXP];   /* original item-bar kind; 0 for HUD hotspots */
    private final int[] pPad = new int[MAXP];   /* optional-pad button id for ROLE_PAD */
    private final int[] pWho = new int[MAXP];
    private final int[] pHeld = new int[MAXP];
    private final int[] pKeyCode = new int[MAXP];
    private final int[] pModCode = new int[MAXP];
    private final int[] pSwiped = new int[MAXP];
    private final boolean[] pSecond = new boolean[MAXP];
    private final long[] pDownTime = new long[MAXP];
    private final float[] pStartX = new float[MAXP], pStartY = new float[MAXP];
    private final float[] pCurX = new float[MAXP], pCurY = new float[MAXP];
    private final float[] pAnchorX = new float[MAXP], pAnchorY = new float[MAXP];
    private final boolean[] pMoved = new boolean[MAXP];
    private final TouchState.Stick leftStick = new TouchState.Stick(false);
    private final TouchState.Stick rightStick = new TouchState.Stick(true);
    private final int[] stickPid = {-1, -1};
    private boolean quitSent;
    private boolean mapLatch;
    /* Optional on-screen pad: hidden by default (touch-only HUD). Task 2.6
     * wires the compact always-visible toggle icon; R only shows/fires in a
     * run, and CTL/STR/SEL exist only in this optional pad (never in the
     * default HUD). */
    private boolean padVisible;

    /* ---- Steam Cloud control menu (Task 3.7) ----
     * State is transient here; settings/last-result persistence lives only in
     * the native app-private settings file (no Java SharedPreferences). */
    private static final long CLOUD_SELECT_HOLD_MS = TouchState.CLOUD_SELECT_HOLD_MS;
    private final int[] cloudStatus = new int[NativeBridge.CLOUD_STATUS_LEN];
    private final TouchState.CloudMenu cloudMenu = new TouchState.CloudMenu();
    private long cloudStatusFp = Long.MIN_VALUE;
    private boolean cloudSelectDown;
    private boolean cloudSelectLong;
    private int cloudStickFocusDir;
    private int cloudStickAdjustSign;
    private final Runnable cloudSelectLongRun = new Runnable() {
        @Override
        public void run() {
            if (!cloudSelectDown) return;
            cloudSelectDown = false;
            if (stInRun != 0 || quitSent) return;
            cloudSelectLong = true;
            openCloudPanel();
            invalidate();
        }
    };
    private final Runnable cloudSelectUpRun = new Runnable() {
        @Override
        public void run() {
            held.remove(KeyEvent.KEYCODE_BUTTON_SELECT);
            refreshPadButtons();
            pushPad();
        }
    };
    private final Runnable cloudStickRepeatRun = new Runnable() {
        @Override
        public void run() {
            if (!cloudMenu.open || cloudMenu.modal() || cloudStickFocusDir == 0) return;
            cloudMenu.moveFocus(cloudStickFocusDir, cloudStatus);
            invalidate();
            handler.postDelayed(this, TouchState.CLOUD_STICK_REPEAT_MS);
        }
    };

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
    /* D-pad hat bits from the last motion event. Kept separately from the held
     * key-event bits so a face-button key event (refreshPadButtons) does not
     * clobber a D-pad that is only reported as AXIS_HAT_X/Y. */
    private int padHat;

    /* Touch stick keys currently held (bitmask over TouchState.STICK_KEYS).
     * Mirrors the reference host: left stick = WASD walking, right stick =
     * arrow keys shooting. Bit i set = STICK_KEYS[i] is down. */
    private int stickKeys;
    /* bounded [touch] log of stick key edges (32 lines; proves the key path
     * on-device without spamming logcat). */
    private int stickKeyLogs;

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
        /* Reference touch stick (play.html): base 104 css px = rgba(0,0,0,.16)
         * fill + 2 px rgba(255,255,255,.22) ring; knob 44 css px =
         * rgba(255,255,255,.26) fill + 1 px rgba(0,0,0,.22) outline. */
        fill.setColor(0x42FFFFFF);
        ring.setColor(0x38FFFFFF);
        ring.setStyle(Paint.Style.STROKE);
        ring.setStrokeWidth(2f);
        stickBase.setColor(0x29000000);
        stickBase.setStyle(Paint.Style.FILL);
        stickEdge.setColor(0x38000000);
        stickEdge.setStyle(Paint.Style.STROKE);
        stickEdge.setStrokeWidth(1f);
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
        hudFill.setStyle(Paint.Style.FILL);
        hudStroke.setStyle(Paint.Style.STROKE);
        hudStroke.setStrokeJoin(Paint.Join.ROUND);
        hudStroke.setStrokeCap(Paint.Cap.ROUND);
        hudText.setTypeface(Typeface.DEFAULT_BOLD);
        hudText.setTextAlign(Paint.Align.CENTER);
        hudBitmapPaint.setAntiAlias(false);
        hudBitmapPaint.setFilterBitmap(false);
        hudBitmapPaint.setDither(false);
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
                    int holdKey = TouchState.hotHoldKey(kind);
                    if (holdKey == TouchState.KEY_CTRL) {
                        pHeld[slot] = 1;
                        if (pModCode[slot] == 0) {
                            NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
                            pModCode[slot] = KeyEvent.KEYCODE_CTRL_LEFT;
                        }
                    } else if (kind == HOT_MAP) {
                        pHeld[slot] = 1;
                        if (mapLatch) {
                            mapLatch = false;
                            if (pKeyCode[slot] == KeyEvent.KEYCODE_TAB) {
                                NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
                                pKeyCode[slot] = 0;
                            }
                        }
                    }
                    invalidate();
                }
            };
        }
        ensureHudAssets();
    }

    private void ensureHudAssets() {
        if (hudAssetsTried) return;
        hudAssetsTried = true;
        hudAssets = HudAssets.load(getContext());
        if (hudAssets == null && !hudAssetsLogged) {
            hudAssetsLogged = true;
            Log.i("IsaacRecomp", "[touch] HUD asset pack unavailable at files/game/hud-assets; using vector fallback");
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
        long fp = 1125899906842597L;
        for (int i = 0; i < NativeBridge.STATE_LEN; i++) {
            fp = fp * 31L + (long) stateBuf[i];
        }
        int prevRun = stInRun, prevScreen = stScreen;
        stInRun = inRun;
        stScreen = screen;
        /* viewSettled is refreshed every poll from the prior poll's viewY;
         * menuTap only consults the flag and never mutates the comparison. */
        int prevViewY = lastMenuViewY;
        lastMenuViewY = TouchState.menuViewY(stateBuf);
        menuViewSettled = TouchState.viewSettled(stateBuf, prevViewY);
        /* Reference shownAt resets on any composed page-key change (mode,
         * screen id, pause paper state, run transition). Pause paper and pause
         * options share one screen id, so a screen check alone goes stale. */
        int pageKey = TouchState.pageKey(inRun, screen, TouchState.pauseState(stateBuf));
        if (pageKey != menuPageKey) {
            menuPageKey = pageKey;
            resetMenuSettle();
        }
        if (inRun != prevRun || screen != prevScreen) {
            Log.i("IsaacRecomp", "[touch] run=" + inRun + " screen=" + screen);
            if (prevRun != inRun) clearTouch();
        }
        if (fp != stateFingerprint) {
            stateFingerprint = fp;
            invalidate();
        }
        /* Run transition closes the Cloud panel; status polling runs on the
         * main looper only (no file/network work here). */
        if (stInRun != 0 && cloudMenu.open) closeCloudPanel();
        pollCloudStatus();
    }

    /* ---------------- Steam Cloud control menu ---------------- */

    private static int cloudGet(int[] status, int index) {
        if (status == null || index < 0 || index >= NativeBridge.CLOUD_STATUS_LEN
                || index >= status.length) return 0;
        return status[index];
    }

    private void pollCloudStatus() {
        int rc = NativeBridge.steamCloudStatus(cloudStatus);
        if (rc != 0) {
            for (int i = 0; i < cloudStatus.length; i++) cloudStatus[i] = 0;
        }
        int pending = cloudGet(cloudStatus, NativeBridge.CL_PROMPT_ID);
        if (pending > 0 && !cloudMenu.open) {
            /* No panel to answer: cancel the pending prompt immediately so the
             * native worker defers without waiting for the timeout. */
            NativeBridge.steamCloudResolveConflict(pending, NativeBridge.CLOUD_CHOICE_CANCEL);
            NativeBridge.steamCloudStatus(cloudStatus);
        }
        cloudMenu.syncPrompt(cloudStatus);
        if (cloudMenu.open) cloudMenu.ensureFocus(cloudStatus);
        long fp = 1125899906842597L;
        for (int i = 0; i < cloudStatus.length; i++) fp = fp * 31L + (long) cloudStatus[i];
        fp = fp * 31L + (cloudMenu.open ? 1L : 0L);
        if (fp != cloudStatusFp) {
            cloudStatusFp = fp;
            invalidate();
        }
    }

    private void openCloudPanel() {
        if (stInRun != 0) return;
        handler.removeCallbacks(cloudSelectLongRun);
        handler.removeCallbacks(cloudSelectUpRun);
        cloudSelectDown = false;
        cancelMenuWalk();
        keyQueue.clear();
        handler.removeCallbacks(queueStep);
        queueRunning = false;
        clearTouch();
        releasePhysicalHeld();
        cloudMenu.open();
        pollCloudStatus();
        invalidate();
    }

    private void closeCloudPanel() {
        int[] act = cloudMenu.forceClose();
        cloudSelectDown = false;
        cloudSelectLong = false;
        handler.removeCallbacks(cloudSelectLongRun);
        handler.removeCallbacks(cloudSelectUpRun);
        cancelMenuWalk();
        keyQueue.clear();
        handler.removeCallbacks(queueStep);
        queueRunning = false;
        releasePhysicalHeld();
        if (act != null && act.length >= 3
                && act[0] == TouchState.CLOUD_ACT_RESOLVE) {
            NativeBridge.steamCloudResolveConflict(act[1], act[2]);
            pollCloudStatus();
        }
        clearTouch();
        invalidate();
    }

    private void releasePhysicalHeld() {
        handler.removeCallbacks(cloudStickRepeatRun);
        cloudStickFocusDir = 0;
        cloudStickAdjustSign = 0;
        held.clear();
        padLx = padLy = padRx = padRy = 0;
        padButtons = 0; padLt = padRt = 0;
        padHat = 0;
        NativeBridge.setPad(0, 0, 0, 0, 0, 0, 0);
    }

    /** Native conflict callback target, always invoked on the UI thread. */
    public void onCloudConflictPrompt(int promptId, long localMtime, long remoteMtime) {
        if (promptId <= 0) return;
        pollCloudStatus();
        int pending = cloudGet(cloudStatus, NativeBridge.CL_PROMPT_ID);
        if (stInRun != 0 || !cloudMenu.open) {
            int id = pending > 0 ? pending : promptId;
            NativeBridge.steamCloudResolveConflict(id, NativeBridge.CLOUD_CHOICE_CANCEL);
            pollCloudStatus();
            return;
        }
        if (pending == promptId) {
            cloudMenu.syncPrompt(cloudStatus);
            invalidate();
        }
    }

    private void cloudTap(float x, float y) {
        if (!cloudMenu.open) return;
        if (stInRun != 0) {
            closeCloudPanel();
            return;
        }
        float gx = toGameX(x), gy = toGameY(y);
        runCloudAction(cloudMenu.tap(gx, gy, cloudStatus));
    }

    private void cloudKey(int code) {
        if (!cloudMenu.open) return;
        if (stInRun != 0) {
            closeCloudPanel();
            return;
        }
        if (cloudMenu.modal()) {
            if (code == KeyEvent.KEYCODE_DPAD_LEFT) {
                cloudMenu.promptMove(-1);
            } else if (code == KeyEvent.KEYCODE_DPAD_RIGHT) {
                cloudMenu.promptMove(1);
            } else if (code == KeyEvent.KEYCODE_BUTTON_A || code == KeyEvent.KEYCODE_ENTER
                    || code == KeyEvent.KEYCODE_SPACE || code == KeyEvent.KEYCODE_DPAD_CENTER) {
                runCloudAction(cloudMenu.promptConfirm());
            } else if (code == KeyEvent.KEYCODE_BUTTON_B || code == KeyEvent.KEYCODE_ESCAPE
                    || code == KeyEvent.KEYCODE_BACK) {
                runCloudAction(cloudMenu.promptCancel());
            }
            invalidate();
            return;
        }
        if (code == KeyEvent.KEYCODE_DPAD_UP) {
            cloudMenu.moveFocus(-1, cloudStatus);
        } else if (code == KeyEvent.KEYCODE_DPAD_DOWN) {
            cloudMenu.moveFocus(1, cloudStatus);
        } else if (code == KeyEvent.KEYCODE_DPAD_LEFT) {
            runCloudAction(cloudMenu.adjustFocused(-1, cloudStatus));
        } else if (code == KeyEvent.KEYCODE_DPAD_RIGHT) {
            runCloudAction(cloudMenu.adjustFocused(1, cloudStatus));
        } else if (code == KeyEvent.KEYCODE_BUTTON_A || code == KeyEvent.KEYCODE_ENTER
                || code == KeyEvent.KEYCODE_SPACE || code == KeyEvent.KEYCODE_DPAD_CENTER) {
            runCloudAction(cloudMenu.activateRow(cloudMenu.focus, cloudStatus));
        } else if (code == KeyEvent.KEYCODE_BUTTON_B || code == KeyEvent.KEYCODE_ESCAPE
                || code == KeyEvent.KEYCODE_BACK) {
            closeCloudPanel();
        }
        invalidate();
    }

    private void runCloudAction(int[] act) {
        if (act == null || act.length == 0) return;
        switch (act[0]) {
            case TouchState.CLOUD_ACT_SET_ENABLED:
                if (act.length > 1) NativeBridge.steamCloudSetEnabled(act[1] != 0);
                pollCloudStatus();
                break;
            case TouchState.CLOUD_ACT_PULL:
                NativeBridge.steamCloudPullNow();
                pollCloudStatus();
                break;
            case TouchState.CLOUD_ACT_PUSH:
                NativeBridge.steamCloudPushNow();
                pollCloudStatus();
                break;
            case TouchState.CLOUD_ACT_SET_POLICY:
                if (act.length > 1) NativeBridge.steamCloudSetPolicy(act[1]);
                pollCloudStatus();
                break;
            case TouchState.CLOUD_ACT_CLOSE:
                closeCloudPanel();
                break;
            case TouchState.CLOUD_ACT_RESOLVE:
                if (act.length > 2) NativeBridge.steamCloudResolveConflict(act[1], act[2]);
                pollCloudStatus();
                break;
            default:
                break;
        }
        invalidate();
    }

    /* ---------------- geometry helpers ---------------- */

    private float toGameX(float x) { return viewW > 0f ? (x - viewX) / viewW * 480f : 0f; }
    private float toGameY(float y) { return viewH > 0f ? (y - viewY) / viewH * 270f : 0f; }
    private float gameToScreenX(float gx) { return viewX + gx * viewW / 480f; }
    private float gameToScreenY(float gy) { return viewY + gy * viewH / 270f; }
    private float gameScaleScreen() { return viewW > 0f ? viewW / 480f : 1f; }
    private float stageScaleCss() {
        float px = viewW > 0f ? viewW : 480f;
        float d = density > 0f ? density : 1f;
        return (px / d) / 480f;
    }
    private boolean hudShown() { return stInRun != 0 && !stCinematic; }
    private float hudOffset() { return TouchState.hudOffset(stateBuf); }
    private int backSrcW() {
        if (hudAssets != null && hudAssets.manifest.backCell != null && hudAssets.manifest.backCell[2] > 0)
            return hudAssets.manifest.backCell[2];
        return 96;
    }
    private int backSrcH() {
        if (hudAssets != null && hudAssets.manifest.backCell != null && hudAssets.manifest.backCell[3] > 0)
            return hudAssets.manifest.backCell[3];
        return 48;
    }

    /* ---------------- touch ---------------- */

    private int slotFor(int id) {
        for (int i = 0; i < MAXP; i++) if (pId[i] == id) return i;
        for (int i = 0; i < MAXP; i++) if (pId[i] < 0) {
            pId[i] = id; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE; pBar[i] = 0; pPad[i] = 0; pWho[i] = 0;
            pHeld[i] = 0; pWipePointerKeys(i); pSwiped[i] = 0; pMoved[i] = false;
            pSecond[i] = false; pCurX[i] = 0f; pCurY[i] = 0f;
            pDownTime[i] = 0L;
            return i;
        }
        return -1;
    }

    private void pWipePointerKeys(int i) {
        pKeyCode[i] = 0; pModCode[i] = 0;
    }

    private void releasePointerKey(int i) {
        if (pKeyCode[i] != 0) {
            NativeBridge.keyEvent(pKeyCode[i], 0);
            pKeyCode[i] = 0;
        }
        if (pModCode[i] != 0) {
            NativeBridge.keyEvent(pModCode[i], 0);
            pModCode[i] = 0;
        }
    }

    private static int keyCodeFor(int logical) {
        switch (logical) {
            case TouchState.KEY_SPACE: return KeyEvent.KEYCODE_SPACE;
            case TouchState.KEY_Q: return KeyEvent.KEYCODE_Q;
            case TouchState.KEY_CTRL: return KeyEvent.KEYCODE_CTRL_LEFT;
            case TouchState.KEY_E: return KeyEvent.KEYCODE_E;
            case TouchState.KEY_TAB: return KeyEvent.KEYCODE_TAB;
            case TouchState.KEY_ESC: return KeyEvent.KEYCODE_ESCAPE;
            case TouchState.KEY_UP: return KeyEvent.KEYCODE_DPAD_UP;
            case TouchState.KEY_DOWN: return KeyEvent.KEYCODE_DPAD_DOWN;
            case TouchState.KEY_LEFT: return KeyEvent.KEYCODE_DPAD_LEFT;
            case TouchState.KEY_RIGHT: return KeyEvent.KEYCODE_DPAD_RIGHT;
            case TouchState.KEY_ENTER: return KeyEvent.KEYCODE_ENTER;
            case TouchState.KEY_R: return KeyEvent.KEYCODE_R;
            default: return 0;
        }
    }

    private int startStick(int id, float startX, float startY, float curX, float curY, long now) {
        /* Floating sticks: left half selects move, right half selects fire;
         * if that stick is owned, try the other, else ignore. */
        int first = startX < getWidth() * 0.5f ? 0 : 1;
        int chosen = -1;
        if (stickPid[first] < 0) chosen = first;
        else if (stickPid[1 - first] < 0) chosen = 1 - first;
        if (chosen < 0) return -1;
        TouchState.Stick s = chosen == 0 ? leftStick : rightStick;
        float inv = 1f / density;   /* CSS px; view bounds are the safe viewport */
        float cssW = getWidth() * inv, cssH = getHeight() * inv;
        s.down(startX * inv, startY * inv, cssW, cssH, now);
        /* Reference startStick places the base then immediately calls
         * moveStick: re-landing/edge-clamped touches get a live vector. */
        s.move(curX * inv, curY * inv, cssW, cssH);
        stickPid[chosen] = id;
        return chosen;
    }

    private void pointerDown(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        long now = SystemClock.uptimeMillis();
        pStartX[i] = x; pStartY[i] = y; pAnchorX[i] = x; pAnchorY[i] = y;
        pCurX[i] = x; pCurY[i] = y;
        pMoved[i] = false; pSwiped[i] = 0; pHeld[i] = 0; pHot[i] = HOT_NONE;
        pBar[i] = 0; pPad[i] = 0; pWho[i] = 0;
        pSecond[i] = hasOtherPointers(i);
        pWipePointerKeys(i);
        pDownTime[i] = now;
        float gx = toGameX(x), gy = toGameY(y);
        /* Open Cloud panel owns every multi-touch pointer; no game menu, HUD,
         * optional pad or stick sees the touch. A run transition closes it. */
        if (cloudMenu.open) {
            if (stInRun != 0) {
                closeCloudPanel();
            } else if (pId[i] >= 0) {
                pRole[i] = ROLE_CLOUD;
            }
            return;
        }
        /* Compact pad toggle icon is checked first for the touch pointer so
         * it never falls through to a pad button, HUD hotspot, BACK sticker,
         * menu tap or stick. Works in menus and runs. */
        if (TouchState.padToggleHit(gx, gy)) {
            setPadVisible(TouchState.toggledPadVisible(padVisible));
            if (pId[i] >= 0) pRole[i] = ROLE_TOGGLE;
            return;
        }
        /* Cloud entry chip: after the pad toggle, before pad/HUD/menu paths. */
        if (TouchState.cloudChipHit(gx, gy, stInRun)) {
            openCloudPanel();
            if (pId[i] >= 0) pRole[i] = ROLE_CLOUD;
            return;
        }
        if (padVisible) {
            int pad = TouchState.padHit(gx, gy, true, stInRun != 0);
            if (pad != TouchState.PAD_NONE) {
                pRole[i] = ROLE_PAD;
                pPad[i] = pad;
                padDown(i, pad);
                return;
            }
        }
        if (hudShown()) {
            float sc = stageScaleCss();
            int[] bar = TouchState.barHit(stateBuf, gx, gy, sc);
            if (bar != null) {
                pRole[i] = ROLE_HOT; pBar[i] = bar[0]; pWho[i] = bar[3];
                pHot[i] = TouchState.barHot(bar[0]); hotDown(i, pHot[i], pWho[i]);
                return;
            }
            int hot = TouchState.hudHit(stateBuf, gx, gy, sc);
            if (hot != HOT_NONE) {
                pRole[i] = ROLE_HOT;
                pHot[i] = hot;
                pWho[i] = 0;
                hotDown(i, hot, 0);
                return;
            }
            int chosen = startStick(id, x, y, x, y, now);
            if (chosen < 0) {
                /* both sticks owned by other pointers: ignore (no click-through) */
                pRole[i] = ROLE_FREE;
                return;
            }
            pRole[i] = chosen == 0 ? ROLE_LEFT : ROLE_RIGHT;
            return;
        }
        /* Menus: BACK sticker first (only for the first pointer), then menu
         * pointers. Per-screen geometry lives in TouchState.menuTap; the
         * shared menu core (walk/swipe/BACK/settle/pause) is wired here. */
        cancelMenuWalk();
        menuCursorAt = Long.MIN_VALUE;
        menuWalkPressed = false;
        if (TouchState.backShown(stateBuf) && !hasOtherPointers(i)) {
            if (TouchState.backHit(gx, gy, stageScaleCss(), backSrcW(), backSrcH())) {
                pRole[i] = ROLE_HOT;
                pHot[i] = HOT_BACK;
                pWho[i] = 0;
                return;
            }
        }
        pRole[i] = ROLE_MENU;
    }

    /** Optional-pad press: face/L1/R1/STR/SEL are touch-mask bits; R and CTL
     * send key events held until lift (R is gated to a run by padHit). */
    private void padDown(int slot, int button) {
        if (!TouchState.padVisible(button, padVisible, stInRun != 0)) return;
        int logical = TouchState.padKey(button);
        if (logical == 0) return;
        int code = keyCodeFor(logical);
        if (code == 0) return;
        NativeBridge.keyEvent(code, 1);
        pKeyCode[slot] = code;
    }

    private void hotDown(int slot, int kind, int who) {
        switch (kind) {
            case HOT_ACTIVE: {
                int[] act = TouchState.hotDownAction(kind, who, TouchState.isTwinPair(stateBuf),
                        TouchState.betterTwins(stateBuf), TouchState.twinRole(stateBuf));
                int logical = act[1];
                int control = act[2];
                int code = keyCodeFor(logical);
                if (control != 0) {
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
                    pModCode[slot] = KeyEvent.KEYCODE_CTRL_LEFT;
                }
                if (code != 0) {
                    NativeBridge.keyEvent(code, 1);
                    pKeyCode[slot] = code;
                }
                break;
            }
            case HOT_BOMB:
                pulseAction(TouchState.KEY_E, false);
                break;
            case HOT_MAP:
                NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 1);
                pKeyCode[slot] = KeyEvent.KEYCODE_TAB;
                handler.removeCallbacks(holdRun[slot]);
                handler.postDelayed(holdRun[slot], TouchState.HOLD_MS);
                break;
            case HOT_TWIN:
                if (TouchState.twinRole(stateBuf) == TouchState.TWIN_FREEZE) {
                    NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
                    pKeyCode[slot] = KeyEvent.KEYCODE_CTRL_LEFT;
                }
                break;
            case HOT_POCKET:
            case HOT_TRINKET:
            case HOT_TRINKET2:
                handler.removeCallbacks(holdRun[slot]);
                handler.postDelayed(holdRun[slot], TouchState.HOLD_MS);
                break;
            default:
                break;
        }
    }

    private void convertHotToStick(int i, float x, float y) {
        handler.removeCallbacks(holdRun[i]);
        releasePointerKey(i);
        long now = SystemClock.uptimeMillis();
        int chosen = startStick(pId[i], pStartX[i], pStartY[i], x, y, now);
        if (chosen < 0) {
            pRole[i] = ROLE_FREE;
            pHot[i] = HOT_NONE;
            pBar[i] = 0;
            pWho[i] = 0;
            return;
        }
        pRole[i] = chosen == 0 ? ROLE_LEFT : ROLE_RIGHT;
        pHot[i] = HOT_NONE;
        pBar[i] = 0;
        pWho[i] = 0;
    }

    private void pointerMove(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        pCurX[i] = x; pCurY[i] = y;
        int role = pRole[i];
        if (role == ROLE_LEFT || role == ROLE_RIGHT) {
            TouchState.Stick s = role == ROLE_LEFT ? leftStick : rightStick;
            float inv = 1f / density;
            s.move(x * inv, y * inv, getWidth() * inv, getHeight() * inv);
            return;
        }
        if (role == ROLE_PAD || role == ROLE_TOGGLE) return;
        if (role == ROLE_CLOUD) {
            float inv = 1f / density;
            if (!pMoved[i]
                    && TouchState.movedBeyondSlop((x - pStartX[i]) * inv, (y - pStartY[i]) * inv))
                pMoved[i] = true;
            return;
        }
        if (role == ROLE_HOT) {
            float inv = 1f / density;
            if (!pMoved[i]
                    && TouchState.movedBeyondSlop((x - pStartX[i]) * inv, (y - pStartY[i]) * inv))
                pMoved[i] = true;
            if (pMoved[i] && pHeld[i] == 0 && pKeyCode[i] == 0 && pModCode[i] == 0
                    && TouchState.hotConverts(pHot[i], TouchState.twinRole(stateBuf))) {
                convertHotToStick(i, x, y);
            }
            return;
        }
        if (role == ROLE_MENU) {
            float inv = 1f / density;
            if (!pMoved[i]
                    && TouchState.movedBeyondSlop((x - pStartX[i]) * inv, (y - pStartY[i]) * inv))
                pMoved[i] = true;
            int dir = TouchState.swipeDirection(
                    (x - pAnchorX[i]) * inv, (y - pAnchorY[i]) * inv);
            if (dir != TouchState.SWIPE_NONE) {
                pSwiped[i] = 1;
                pulseKey(swipeKey(dir));
                /* reset the anchor so another SWIPE_STEP steps again */
                pAnchorX[i] = x;
                pAnchorY[i] = y;
                /* swipe anchor lock: cancel any in-progress row walk */
                cancelMenuWalk();
            }
        }
    }

    private static int swipeKey(int dir) {
        return keyCodeFor(TouchState.swipeKeyLogical(dir));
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
                if (kind == HOT_MAP) {
                    if (pKeyCode[i] == KeyEvent.KEYCODE_TAB) {
                        if (pHeld[i] == 0) {
                            if (mapLatch) {
                                mapLatch = false;
                                NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
                                pKeyCode[i] = 0;
                            } else {
                                mapLatch = true;
                                pKeyCode[i] = 0;
                            }
                        } else {
                            NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
                            pKeyCode[i] = 0;
                        }
                    }
                } else if (kind == HOT_BACK) {
                    /* Task 2.3 resolves the Task 2.2 note (Deferred to Task 2.3/2.4):
                     * BACK fires Escape on lift over the sticker and is
                     * cancelled when released off it. */
                    if (TouchState.backReleaseFires(stateBuf,
                            toGameX(pCurX[i]), toGameY(pCurY[i]),
                            stageScaleCss(), backSrcW(), backSrcH())) {
                        cancelMenuWalk();
                        pulseAction(TouchState.KEY_ESC, false);
                    }
                    releasePointerKey(i);
                } else if (kind == HOT_ACTIVE
                        || (kind == HOT_TWIN && TouchState.twinRole(stateBuf) == TouchState.TWIN_FREEZE)) {
                    releasePointerKey(i);
                } else if (pHeld[i] != 0) {
                    releasePointerKey(i);
                } else if (TouchState.isTap(now - pDownTime[i], pMoved[i], pSwiped[i] != 0, false)) {
                    hotTap(kind, pWho[i]);
                } else {
                    releasePointerKey(i);
                }
            } else if (role == ROLE_PAD) {
                releasePointerKey(i);
            } else if (role == ROLE_MENU) {
                /* A lift only taps once no other pointer is still down; a
                 * second pointer quick tap (< TWO_FINGER_MS) is an Escape. */
                if (pSecond[i] && TouchState.twoFingerTap(now - pDownTime[i],
                        pMoved[i], pSwiped[i] != 0)) {
                    for (int j = 0; j < MAXP; j++) {
                        if (j != i && pId[j] >= 0) pSwiped[j] = 1;
                    }
                    cancelMenuWalk();
                    pulseAction(TouchState.KEY_ESC, false);
                } else if (!hasOtherPointers(i)
                        && TouchState.isTap(now - pDownTime[i], pMoved[i], pSwiped[i] != 0, false)) {
                    cancelMenuWalk();
                    menuTap(pStartX[i], pStartY[i]);
                }
            } else if (role == ROLE_CLOUD) {
                if (stInRun != 0) {
                    closeCloudPanel();
                } else if (!hasOtherPointers(i)
                        && TouchState.isTap(now - pDownTime[i], pMoved[i], pSwiped[i] != 0, false)) {
                    cloudTap(pStartX[i], pStartY[i]);
                }
            }
            releasePointerKey(i);
            pId[i] = -1; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE; pBar[i] = 0; pPad[i] = 0; pWho[i] = 0;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false; pSecond[i] = false; pDownTime[i] = 0L;
            return;
        }
    }

    private void startFade() {
        handler.removeCallbacks(fadeRun);
        handler.postDelayed(fadeRun, 16L);
        invalidate();
    }

    private void hotTap(int kind, int who) {
        int[] act = TouchState.hotTapAction(kind, who, TouchState.isTwinPair(stateBuf),
                TouchState.betterTwins(stateBuf), TouchState.twinRole(stateBuf));
        if (act != null) pulseAction(act[0], act[1] != 0);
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

    /** Emit key down/up edges for the touch sticks, reference layout:
     *  left stick = WASD walking, right stick = arrow-key shooting. */
    private void syncStickKeys() {
        int want = 0;
        if (leftStick.active && leftStick.sector >= 0)
            want |= TouchState.stickKeyBits(false, leftStick.sector);
        if (rightStick.active && rightStick.sector >= 0)
            want |= TouchState.stickKeyBits(true, rightStick.sector);
        int diff = want ^ stickKeys;
        if (diff != 0 && stickKeyLogs < 32) {
            stickKeyLogs++;
            Log.i("IsaacRecomp", "[touch] stickkeys want=0x" + Integer.toHexString(want)
                    + " left=" + (leftStick.active ? leftStick.sector : -1)
                    + " right=" + (rightStick.active ? rightStick.sector : -1));
        }
        for (int b = 0; b < TouchState.STICK_KEYS.length; b++) {
            int bit = 1 << b;
            if ((diff & bit) != 0)
                NativeBridge.keyEvent(TouchState.STICK_KEYS[b], (want & bit) != 0 ? 1 : 0);
        }
        stickKeys = want;
    }

    private void pushTouch() {
        syncStickKeys();
        int mask = 0;
        mask |= padTouchMask();
        NativeBridge.setTouch(0, 0, 0, 0, mask, 0, 0);
        checkQuit(mask | padButtons);
    }

    /** Optional-pad face/L1/R1/STR/SEL bits currently pressed (source 0). */
    private int padTouchMask() {
        int bits = 0;
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_PAD) {
                int bit = TouchState.padBit(pPad[i]);
                if (bit != 0) bits |= bit;
            }
        }
        return bits;
    }

    private void checkQuit(int mask) {
        if (cloudSelectDown) mask |= BTN_SELECT;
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
        resetMenuSettle();
        for (int i = 0; i < MAXP; i++) {
            handler.removeCallbacks(holdRun[i]);
            releasePointerKey(i);
            pId[i] = -1; pRole[i] = ROLE_FREE; pHot[i] = HOT_NONE; pBar[i] = 0; pPad[i] = 0; pWho[i] = 0;
            pHeld[i] = 0; pSwiped[i] = 0; pMoved[i] = false; pSecond[i] = false;
            pCurX[i] = 0f; pCurY[i] = 0f; pDownTime[i] = 0L;
        }
        if (mapLatch) {
            mapLatch = false;
            NativeBridge.keyEvent(KeyEvent.KEYCODE_TAB, 0);
        }
        leftStick.reset();
        rightStick.reset();
        stickPid[0] = -1;
        stickPid[1] = -1;
        syncStickKeys();
    }

    /* ---------------- menu key injection ---------------- */

    private void pulseKey(final int code) {
        NativeBridge.keyEvent(code, 1);
        handler.postDelayed(new Runnable() {
            @Override public void run() { NativeBridge.keyEvent(code, 0); }
        }, 45L);
    }

    private void pulseAction(int logical, boolean control) {
        final int code = keyCodeFor(logical);
        if (code == 0) return;
        if (control) NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 1);
        NativeBridge.keyEvent(code, 1);
        handler.postDelayed(new Runnable() {
            @Override public void run() {
                NativeBridge.keyEvent(code, 0);
                if (control) NativeBridge.keyEvent(KeyEvent.KEYCODE_CTRL_LEFT, 0);
            }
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
        return TouchState.backShown(stateBuf)
                && TouchState.backHit(gx, gy, stageScaleCss(), backSrcW(), backSrcH());
    }

    /* ---------------- shared menu core wiring ---------------- */

    private int menuCursorForScreen(int screen) {
        if (TouchState.pauseMenuActive(stateBuf)) {
            int ps = TouchState.pauseState(stateBuf);
            return ps == 2 ? TouchState.pauseOptionsCursor(stateBuf)
                    : TouchState.pauseCursor(stateBuf);
        }
        if (screen == 2) return TouchState.menuSaveCursor(stateBuf);
        if (screen == 10) return TouchState.menuOptionsCursor(stateBuf);
        if (screen == 5) return TouchState.charDifficulty(stateBuf);
        return TouchState.menuGameCursor(stateBuf);
    }

    private void cancelMenuWalk() {
        handler.removeCallbacks(menuWalkRun);
        handler.removeCallbacks(menuConfirmRun);
        menuWalk = null;
        menuWalkConfirm = false;
        menuWalkFrame = 0;
    }

    /** Paper change / touch reset: restart the 32-frame paper guard and drop
     * pending row-walk and confirm timers plus any cursor-move settle state. */
    private void resetMenuSettle() {
        menuPaperAt = SystemClock.uptimeMillis();
        menuCursorAt = Long.MIN_VALUE;
        menuWalkPressed = false;
        cancelMenuWalk();
    }

    private void startMenuWalk(int target, boolean vertical, boolean confirmOnArrive) {
        startMenuWalk(target, vertical ? TouchState.WALK_VERTICAL : TouchState.WALK_HORIZONTAL,
                confirmOnArrive);
    }

    private void startMenuWalk(int target, int mode, boolean confirmOnArrive) {
        cancelMenuWalk();
        menuCursorAt = Long.MIN_VALUE;
        menuWalkPressed = false;
        int cursor = menuCursorForScreen(stScreen);
        if (cursor < 0 || target < 0) return;
        if (cursor == target) {
            if (confirmOnArrive) requestMenuConfirm();
            return;
        }
        menuWalk = new TouchState.MenuWalk(target, mode);
        menuWalkConfirm = confirmOnArrive;
        menuWalkFrame = 0;
        handler.postDelayed(menuWalkRun, TouchState.FRAME_MS);
    }

    private void stepMenuWalk() {
        if (menuWalk == null) return;
        int cursor = menuCursorForScreen(stScreen);
        if (cursor < 0) {
            cancelMenuWalk();
            return;
        }
        int key = menuWalk.step(cursor, menuWalkFrame);
        if (key != 0) {
            int code = keyCodeFor(key);
            if (code != 0) pulseKey(code);
            menuCursorAt = SystemClock.uptimeMillis();
            menuWalkPressed = true;
        }
        menuWalkFrame++;
        if (menuWalk.done) {
            boolean confirm = menuWalkConfirm;
            cancelMenuWalk();
            if (confirm) requestMenuConfirm();
            return;
        }
        if (menuWalk.aborted) {
            cancelMenuWalk();
            return;
        }
        handler.postDelayed(menuWalkRun, TouchState.FRAME_MS);
    }

    private void requestMenuConfirm() {
        long now = SystemClock.uptimeMillis();
        int paperFrames = menuPaperAt == Long.MIN_VALUE ? TouchState.CONFIRM_SETTLE_FRAMES
                : (int) ((now - menuPaperAt) / TouchState.FRAME_MS);
        /* The 12-frame cursor guard applies only after an actual walk press
         * (reference nav.presses && frame < nav.moved + 12). */
        int cursorFrames = !menuWalkPressed || menuCursorAt == Long.MIN_VALUE
                ? TouchState.CURSOR_SETTLE_FRAMES
                : (int) ((now - menuCursorAt) / TouchState.FRAME_MS);
        if (TouchState.confirmReady(paperFrames, cursorFrames)) {
            queueKey(KeyEvent.KEYCODE_ENTER);
            return;
        }
        long wait = 0L;
        if (paperFrames < TouchState.CONFIRM_SETTLE_FRAMES) {
            wait = Math.max(wait,
                    (long) (TouchState.CONFIRM_SETTLE_FRAMES - paperFrames) * TouchState.FRAME_MS);
        }
        if (cursorFrames < TouchState.CURSOR_SETTLE_FRAMES) {
            wait = Math.max(wait,
                    (long) (TouchState.CURSOR_SETTLE_FRAMES - cursorFrames) * TouchState.FRAME_MS);
        }
        handler.removeCallbacks(menuConfirmRun);
        handler.postDelayed(menuConfirmRun, wait);
    }

    private void executeMenuAction(int[] act) {
        if (act == null || act.length == 0) return;
        switch (act[0]) {
            case TouchState.MENU_KEY:
                if (act.length > 1) {
                    int code = keyCodeFor(act[1]);
                    if (code != 0) queueKey(code);
                }
                break;
            case TouchState.MENU_CONFIRM:
                requestMenuConfirm();
                break;
            case TouchState.MENU_WALK:
                if (act.length > 3) startMenuWalk(act[1], act[3], act[2] != 0);
                else if (act.length > 2) startMenuWalk(act[1], true, act[2] != 0);
                break;
            case TouchState.MENU_KEYBOARD:
                /* Seed-entry re-summon hook: Android has no page keyboard yet;
                 * the tap is consumed while the gated CAP_MENU path is inert. */
                break;
            default:
                break;
        }
    }

    private void menuTap(float x, float y) {
        float gx = toGameX(x), gy = toGameY(y);
        int screen = stScreen;
        if (stCinematic) {
            /* Deferred Task 2.4 hook (unreachable until a verified 1.9.7.20
             * source is wired): cutscene tap skips with Enter before page
             * hooks / menu tap. */
            cancelMenuWalk();
            queueKey(KeyEvent.KEYCODE_ENTER);
            return;
        }
        if (TouchState.pauseMenuActive(stateBuf)) {
            /* Pause paper (state 1) and pause options (state 2); not gated by
             * viewSettled per spec §3.5 transitions. */
            executeMenuAction(TouchState.pauseTap(stateBuf, gx, gy, stageScaleCss()));
            return;
        }
        if (!menuViewSettled) {
            /* menu.viewY changed since the prior poll: swallow this tap
             * (reference viewSettled, refreshed by pollState). */
            return;
        }
        float scale = stageScaleCss();
        if (screen < 2) {
            /* Title: any tap confirms; no BACK sticker. */
            executeMenuAction(TouchState.menuTap(stateBuf, screen, gx, gy, scale));
            return;
        }
        if (menuBackHit(gx, gy) || gx < 0f || gx >= 480f || gy < 0f || gy >= 270f) {
            queueKey(KeyEvent.KEYCODE_ESCAPE);
            return;
        }
        /* Per-screen §3.5 geometry (SAVES/SELECT/EDIT, main rows + MODS paper,
         * options rows + scroll, MODS Tab/list papers, character select,
         * generic confirm for challenges/stats/online and other papers). */
        executeMenuAction(TouchState.menuTap(stateBuf, screen, gx, gy, scale));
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
        padButtons = bits | padHat;
        padLt = lt;
        padRt = rt;
    }

    private void pushPad() {
        if (cloudMenu.open) NativeBridge.setPad(0, 0, 0, 0, 0, 0, 0);
        else NativeBridge.setPad(padLx, padLy, padRx, padRy, padButtons, padLt, padRt);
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

        /* Open Cloud panel consumes every key; held pad bits still feed the
         * clean-quit combo (the game itself only receives zeroed pad state). */
        if (cloudMenu.open) {
            if (stInRun != 0) {
                closeCloudPanel();
                return true;
            }
            if (b != 0) {
                if (down) {
                    if (e.getRepeatCount() == 0) held.put(code, b);
                } else {
                    held.remove(code);
                }
                refreshPadButtons();
                pushPad();
            }
            if (down) {
                boolean nav = code == KeyEvent.KEYCODE_DPAD_UP
                        || code == KeyEvent.KEYCODE_DPAD_DOWN;
                if (e.getRepeatCount() == 0 || nav) cloudKey(code);
            }
            return true;
        }

        /* Non-run Select is withheld until tap vs long-press is known: short
         * taps are replayed unchanged, a >=600 ms hold opens the Cloud panel
         * and never forwards the initial ACTION_DOWN to the game. */
        if (code == KeyEvent.KEYCODE_BUTTON_SELECT && stInRun == 0) {
            if (down) {
                if (e.getRepeatCount() > 0) return true;
                handler.removeCallbacks(cloudSelectUpRun);
                cloudSelectDown = true;
                cloudSelectLong = false;
                pushPad();
                handler.removeCallbacks(cloudSelectLongRun);
                handler.postDelayed(cloudSelectLongRun, CLOUD_SELECT_HOLD_MS);
                return true;
            }
            handler.removeCallbacks(cloudSelectLongRun);
            if (cloudSelectLong) {
                cloudSelectLong = false;
                cloudSelectDown = false;
                return true;
            }
            if (cloudSelectDown) {
                cloudSelectDown = false;
                handler.removeCallbacks(cloudSelectUpRun);
                held.put(code, b);
                refreshPadButtons();
                pushPad();
                handler.postDelayed(cloudSelectUpRun, 45L);
                return true;
            }
        }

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
        int src = e.getSource();
        boolean joystick = (src & InputDevice.SOURCE_JOYSTICK) == InputDevice.SOURCE_JOYSTICK;
        boolean gamepad = (src & InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD;
        if (!joystick && !gamepad) return false;
        float x = e.getAxisValue(MotionEvent.AXIS_X);
        float y = e.getAxisValue(MotionEvent.AXIS_Y);
        float ax = e.getAxisValue(MotionEvent.AXIS_Z);
        float ay = e.getAxisValue(MotionEvent.AXIS_RZ);
        if (ax == 0f && ay == 0f) {
            ax = e.getAxisValue(MotionEvent.AXIS_RX);
            ay = e.getAxisValue(MotionEvent.AXIS_RY);
        }
        /* Open Cloud panel consumes physical motion: left stick (and D-pad
         * hat) moves focus with repeat, horizontal tilt cycles the focused
         * toggle/policy once per tilt; game pad state stays zeroed. */
        if (cloudMenu.open) {
            if (stInRun != 0) {
                closeCloudPanel();
                return true;
            }
            float fy = y != 0f ? y : e.getAxisValue(MotionEvent.AXIS_HAT_Y);
            int focusDir = TouchState.cloudStickFocusDir(fy);
            if (focusDir == 0) {
                cloudStickFocusDir = 0;
                handler.removeCallbacks(cloudStickRepeatRun);
            } else if (focusDir != cloudStickFocusDir) {
                cloudStickFocusDir = focusDir;
                cloudMenu.moveFocus(focusDir, cloudStatus);
                handler.removeCallbacks(cloudStickRepeatRun);
                handler.postDelayed(cloudStickRepeatRun, TouchState.CLOUD_STICK_REPEAT_MS);
                invalidate();
            }
            float fx = x != 0f ? x : e.getAxisValue(MotionEvent.AXIS_HAT_X);
            int adjSign = TouchState.cloudStickAdjustDir(fx);
            if (adjSign == 0) {
                cloudStickAdjustSign = 0;
            } else if (adjSign != cloudStickAdjustSign) {
                cloudStickAdjustSign = adjSign;
                runCloudAction(cloudMenu.adjustFocused(adjSign, cloudStatus));
            }
            padLx = 0; padLy = 0; padRx = 0; padRy = 0;
            padLt = 0; padRt = 0;
            padHat = 0;
            pushPad();
            return true;
        }
        padLx = (int) (TouchState.clamp(x) * 32767f);
        padLy = (int) (-TouchState.clamp(y) * 32767f);
        padRx = (int) (TouchState.clamp(ax) * 32767f);
        padRy = (int) (-TouchState.clamp(ay) * 32767f);
        /* Combine held L2/R2 key-event triggers (-1/-2 in held values) with the
         * trigger axes via max, so a stick motion event never clobbers a held
         * key-event trigger while releasing still returns to 0. */
        int heldL2 = 0, heldR2 = 0;
        for (Integer v : held.values()) {
            if (v == -1) heldL2 = -1;
            else if (v == -2) heldR2 = -2;
        }
        padLt = TouchState.triggerCombine(heldL2, e.getAxisValue(MotionEvent.AXIS_LTRIGGER));
        padRt = TouchState.triggerCombine(heldR2, e.getAxisValue(MotionEvent.AXIS_RTRIGGER));
        padHat = TouchState.hatBits(e.getAxisValue(MotionEvent.AXIS_HAT_X),
                e.getAxisValue(MotionEvent.AXIS_HAT_Y));
        int bits = 0;
        for (Integer v : held.values()) if (v > 0) bits |= v;
        padButtons = bits | padHat;
        pushPad();
        return true;
    }

    /**
     * Optional on-screen pad visibility (default false: touch-only HUD).
     * Hidden draws no pad buttons and routes no pad touches; Task 2.6 wires the
     * compact toggle icon to this setter.
     */
    public void setPadVisible(boolean visible) {
        if (padVisible == visible) return;
        padVisible = visible;
        if (!visible) clearTouch();
        invalidate();
    }

    public boolean isPadVisible() {
        return padVisible;
    }

    /** Called from onPause: drop all touch/gamepad state. */
    public void releaseAll() {
        closeCloudPanel();
        keyQueue.clear();
        queueRunning = false;
        handler.removeCallbacks(queueStep);
        clearTouch();
        held.clear();
        padLx = padLy = padRx = padRy = 0;
        padButtons = 0; padLt = padRt = 0;
        padHat = 0;
        NativeBridge.setTouch(0, 0, 0, 0, 0, 0, 0);
        NativeBridge.setPad(0, 0, 0, 0, 0, 0, 0);
        handler.removeCallbacks(cloudSelectLongRun);
        handler.removeCallbacks(cloudSelectUpRun);
        handler.removeCallbacks(cloudStickRepeatRun);
        cloudSelectDown = false;
        cloudSelectLong = false;
        cloudStickFocusDir = 0;
        cloudStickAdjustSign = 0;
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

        if (hudShown()) {
            drawHudMarks(c);
            drawItemBar(c);
        } else if (TouchState.backShown(stateBuf)) {
            drawBackSticker(c);
        }
        if (padVisible) drawPad(c);
        drawPadToggle(c);
        if (TouchState.cloudChipVisible(stInRun)) drawCloudChip(c);
        if (cloudMenu.open) drawCloudPanel(c);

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

    private void setGameRect(float gx, float gy, float gw, float gh) {
        float l = gameToScreenX(gx);
        float t = gameToScreenY(gy);
        hudDst.set(l, t, l + gw * viewW / 480f, t + gh * viewH / 270f);
    }

    private void drawSheet(Canvas c, Bitmap sheet, int sx, int sy, int sw, int sh,
                           float gx, float gy, float gw, float gh) {
        if (sheet == null || sw <= 0 || sh <= 0 || gw <= 0f || gh <= 0f) return;
        int bw = sheet.getWidth(), bh = sheet.getHeight();
        int x0 = Math.max(0, sx), y0 = Math.max(0, sy);
        int x1 = Math.min(bw, sx + sw), y1 = Math.min(bh, sy + sh);
        if (x1 <= x0 || y1 <= y0) return;
        hudSrc.set(x0, y0, x1, y1);
        setGameRect(gx, gy, gw, gh);
        c.drawBitmap(sheet, hudSrc, hudDst, hudBitmapPaint);
    }

    private boolean hotPressed(int kind, int who) {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_HOT && pBar[i] == 0 && pHot[i] == kind
                    && (who < 0 || pWho[i] == who)) return true;
        }
        return false;
    }

    private boolean barPressed(int barKind, int who) {
        int hot = TouchState.barHot(barKind);
        if (hot == HOT_NONE) return false;
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_HOT && pBar[i] == barKind
                    && pHot[i] == hot && (who < 0 || pWho[i] == who)) return true;
        }
        return false;
    }

    private boolean padPressed(int button) {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_PAD && pPad[i] == button) return true;
        }
        return false;
    }

    private boolean togglePressed() {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == ROLE_TOGGLE) return true;
        }
        return false;
    }

    private int activeId(int p, int slot) {
        return NativeBridge.get(stateBuf,
                NativeBridge.activeSlotBase(p, slot) + NativeBridge.ST_ACTIVE_ID);
    }

    private int activeCharge(int p, int slot) {
        return NativeBridge.get(stateBuf,
                NativeBridge.activeSlotBase(p, slot) + NativeBridge.ST_ACTIVE_CHARGE);
    }

    private int activeMax(int p, int slot) {
        return NativeBridge.get(stateBuf,
                NativeBridge.activeSlotBase(p, slot) + NativeBridge.ST_ACTIVE_MAX);
    }

    private int pocketId(int p, int slot) {
        return NativeBridge.get(stateBuf,
                NativeBridge.pocketSlotBase(p, slot) + NativeBridge.ST_POCKET_ID);
    }

    private int pocketKind(int p, int slot) {
        return NativeBridge.get(stateBuf,
                NativeBridge.pocketSlotBase(p, slot) + NativeBridge.ST_POCKET_KIND);
    }

    /* ---------------- HUD + item bar drawing ---------------- */

    private void drawHudMarks(Canvas c) {
        float[] L = TouchState.hudLayout(hudOffset());
        float downP = hotPressed(HOT_PAUSE, -1) ? 1f : 0f;
        drawMark(c, HOT_PAUSE, L[4], L[5] + downP, L[6], L[7]);
        if (TouchState.twinRole(stateBuf) != TouchState.TWIN_NONE) {
            float downT = hotPressed(HOT_TWIN, -1) ? 1f : 0f;
            drawMark(c, HOT_TWIN, L[8], L[9] + downT, L[10], L[11]);
        }
    }

    private void drawMark(Canvas c, int kind, float gx, float gy, float gw, float gh) {
        if (hudAssets != null && hudAssets.marks != null) {
            int[] cell = kind == HOT_TWIN ? hudAssets.manifest.twinCell : hudAssets.manifest.pauseCell;
            if (cell != null && cell.length >= 4) {
                drawSheet(c, hudAssets.marks, cell[0], cell[1], cell[2], cell[3], gx, gy, gw, gh);
                return;
            }
        }
        float ss = gameScaleScreen();
        setGameRect(gx, gy, gw, gh);
        hudFill.setColor(0xFFC7B29A);
        hudStroke.setColor(0xFF362F2D);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        float r = Math.max(1f, 2f * ss);
        c.drawRoundRect(hudDst, r, r, hudFill);
        c.drawRoundRect(hudDst, r, r, hudStroke);
        hudFill.setColor(0xFF362F2D);
        if (kind == HOT_PAUSE) {
            setGameRect(gx + gw * 0.30f, gy + gh * 0.22f, gw * 0.11f, gh * 0.38f);
            c.drawRect(hudDst, hudFill);
            setGameRect(gx + gw * 0.56f, gy + gh * 0.22f, gw * 0.11f, gh * 0.38f);
            c.drawRect(hudDst, hudFill);
        } else {
            setGameRect(gx + gw * 0.22f, gy + gh * 0.27f, gw * 0.26f, gh * 0.32f);
            c.drawOval(hudDst, hudFill);
            setGameRect(gx + gw * 0.52f, gy + gh * 0.27f, gw * 0.26f, gh * 0.32f);
            c.drawOval(hudDst, hudFill);
        }
    }

    private void drawBackSticker(Canvas c) {
        float sc = stageScaleCss();
        float[] br = TouchState.backLayout(sc, backSrcW(), backSrcH());
        float dy = hotPressed(HOT_BACK, -1) ? 2f / sc : 0f;
        float gx = br[0], gy = br[1] + dy, gw = br[2], gh = br[3];
        if (hudAssets != null && hudAssets.marks != null && hudAssets.manifest.backCell != null
                && hudAssets.manifest.backCell.length >= 4) {
            int[] b = hudAssets.manifest.backCell;
            drawSheet(c, hudAssets.marks, b[0], b[1], b[2], b[3], gx, gy, gw, gh);
            return;
        }
        drawVectorBack(c, gx, gy, gw, gh);
    }

    private void drawVectorBack(Canvas c, float gx, float gy, float gw, float gh) {
        float ss = gameScaleScreen();
        setGameRect(gx, gy, gw, gh);
        hudFill.setColor(0xFFC7B29A);
        hudStroke.setColor(0xFF362F2D);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        float r = Math.max(1f, 2f * ss);
        c.drawRoundRect(hudDst, r, r, hudFill);
        c.drawRoundRect(hudDst, r, r, hudStroke);
        hudPath.reset();
        float cx = gx + gw * 0.18f;
        hudPath.moveTo(gameToScreenX(cx + gw * 0.10f), gameToScreenY(gy + gh * 0.28f));
        hudPath.lineTo(gameToScreenX(cx), gameToScreenY(gy + gh * 0.50f));
        hudPath.lineTo(gameToScreenX(cx + gw * 0.10f), gameToScreenY(gy + gh * 0.72f));
        hudStroke.setStrokeWidth(Math.max(1.5f, 2f * ss));
        c.drawPath(hudPath, hudStroke);
        hudText.setColor(0xFF362F2D);
        hudText.setTextAlign(Paint.Align.CENTER);
        hudText.setTextSize(Math.max(6f, gh * 0.42f * viewH / 270f));
        c.drawText("BACK", gameToScreenX(gx + gw * 0.62f), gameToScreenY(gy + gh * 0.62f), hudText);
    }

    private void drawItemBar(Canvas c) {
        int[] plan = TouchState.barPlan(stateBuf);
        if (plan.length == 0) return;
        int slots = TouchState.barSlotCount(plan);
        float[] bar = TouchState.barLayout(slots);
        float bx = bar[0], by = bar[1];
        for (int n = 0; n + 3 < plan.length; n += 4) {
            int kind = plan[n], player = plan[n + 1], slot = plan[n + 2], who = plan[n + 3];
            float down = barPressed(kind, who) ? 1f : 0f;
            float baseX = bx + slot * TouchState.BAR_SLOT;
            float itemY = by;
            float iconY = itemY + down + 2f;
            if (kind == TouchState.BAR_ACTIVE) {
                int id = activeId(player, 0);
                if (id <= 0) continue;
                boolean special = TouchState.activeSpecial(stateBuf, player, 0);
                boolean timed = TouchState.activeTimed(stateBuf, player, 0);
                float frac = TouchState.chargeFraction(activeCharge(player, 0), activeMax(player, 0));
                boolean charged = frac >= 0f && !special;
                float iconX = baseX + (44f - (charged ? 42f : 32f)) / 2f;
                drawActiveIcon(c, id, iconX, iconY, 32f);
                if (charged) {
                    drawChargeBar(c, iconX + 30f, iconY, frac,
                            activeMax(player, 0), timed);
                }
            } else if (kind == TouchState.BAR_POCKET) {
                int pk = pocketKind(player, 0);
                int id = pocketId(player, 0);
                if (pk == TouchState.POCKET_ACTIVE) {
                    int aid = activeId(player, 2);
                    if (aid > 0) drawActiveIcon(c, aid, baseX + 6f, iconY, 32f);
                } else {
                    drawPocketSlot(c, pk, id, baseX, itemY + down, iconY);
                }
            } else if (kind == TouchState.BAR_BOMB) {
                int bombs = NativeBridge.get(stateBuf, NativeBridge.bombsIndex(player));
                boolean golden = NativeBridge.get(stateBuf, NativeBridge.goldenIndex(player)) != 0;
                drawBombSlot(c, baseX, iconY, bombs, golden);
            } else if (kind == TouchState.BAR_SWAP_A) {
                int id = activeId(player, 1);
                if (id > 0) drawActiveIcon(c, id, baseX + 1f, itemY + down, 16f);
            } else if (kind == TouchState.BAR_SWAP_P) {
                int pk = pocketKind(player, 1);
                int id = pocketId(player, 1);
                if (pk == TouchState.POCKET_ACTIVE) {
                    int aid = activeId(player, 3);
                    if (aid > 0) drawActiveIcon(c, aid, baseX + 27f, itemY + down, 16f);
                } else {
                    drawPocketBadge(c, pk, id, baseX + 27f, itemY + down, 16f);
                }
            }
        }
    }

    private int[] pocketFrame(HudManifest m, int kind, int id) {
        String key = Integer.toString(id);
        int[] frame = kind == TouchState.POCKET_PILL
                ? m.pocketPills.get(key) : m.pocketCards.get(key);
        if (frame == null && kind != TouchState.POCKET_PILL) frame = m.pocketCards.get("1");
        return frame;
    }

    private void drawPocketSlot(Canvas c, int kind, int id, float baseX, float slotY, float iconY) {
        if (hudAssets != null) {
            HudManifest m = hudAssets.manifest;
            if (kind != TouchState.POCKET_PILL) {
                int[] cr = m.frontsCards.get(Integer.toString(id));
                if (cr != null && cr.length >= 4 && hudAssets.fronts != null) {
                    drawSheet(c, hudAssets.fronts, cr[0], cr[1], cr[2], cr[3],
                            baseX + 10f, slotY, 24f, 36f);
                    return;
                }
            }
            int[] frame = pocketFrame(m, kind, id);
            if (frame != null && frame.length >= 4 && hudAssets.pocket != null) {
                drawSheet(c, hudAssets.pocket, frame[0], frame[1], frame[2], frame[3],
                        baseX + 6f, iconY, 32f, 32f);
                return;
            }
        }
        drawVectorPocket(c, kind, baseX + 6f, iconY, 32f);
    }

    private void drawPocketBadge(Canvas c, int kind, int id, float gx, float gy, float size) {
        if (hudAssets != null) {
            int[] frame = pocketFrame(hudAssets.manifest, kind, id);
            if (frame != null && frame.length >= 4 && hudAssets.pocket != null) {
                drawSheet(c, hudAssets.pocket, frame[0], frame[1], frame[2], frame[3],
                        gx, gy, size, size);
                return;
            }
        }
        drawVectorPocket(c, kind, gx, gy, size);
    }

    private void drawActiveIcon(Canvas c, int id, float gx, float gy, float size) {
        if (hudAssets != null && hudAssets.actives != null) {
            int[] at = hudAssets.manifest.activeAt(Integer.toString(id));
            int cell = hudAssets.manifest.activeCell;
            if (at != null && at.length >= 2) {
                drawSheet(c, hudAssets.actives, at[0], at[1], cell, cell, gx, gy, size, size);
                return;
            }
        }
        drawVectorActive(c, gx, gy, size);
    }

    private void drawVectorActive(Canvas c, float gx, float gy, float size) {
        float ss = gameScaleScreen();
        setGameRect(gx, gy, size, size);
        hudFill.setColor(0xFFF2C14E);
        hudStroke.setColor(0xFF3A2E20);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        float r = Math.max(1f, size * (viewW / 480f) * 0.16f);
        c.drawRoundRect(hudDst, r, r, hudFill);
        c.drawRoundRect(hudDst, r, r, hudStroke);
        hudPath.reset();
        float cx = gx + size * 0.5f, cy = gy + size * 0.5f;
        float d = size * 0.26f;
        hudPath.moveTo(gameToScreenX(cx), gameToScreenY(cy - d));
        hudPath.lineTo(gameToScreenX(cx + d), gameToScreenY(cy));
        hudPath.lineTo(gameToScreenX(cx), gameToScreenY(cy + d));
        hudPath.lineTo(gameToScreenX(cx - d), gameToScreenY(cy));
        hudPath.close();
        hudFill.setColor(0xFF7A4E12);
        c.drawPath(hudPath, hudFill);
    }

    private void drawVectorPocket(Canvas c, int kind, float gx, float gy, float size) {
        float ss = gameScaleScreen();
        if (kind == TouchState.POCKET_ACTIVE) {
            drawVectorActive(c, gx, gy, size);
            return;
        }
        if (kind == TouchState.POCKET_PILL) {
            setGameRect(gx + size * 0.14f, gy + size * 0.34f, size * 0.72f, size * 0.32f);
            hudFill.setColor(0xFFE58C8C);
            hudStroke.setColor(0xFF4A2020);
            hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
            float r = Math.max(2f, size * (viewW / 480f) * 0.16f);
            c.drawRoundRect(hudDst, r, r, hudFill);
            c.drawRoundRect(hudDst, r, r, hudStroke);
            c.drawLine(gameToScreenX(gx + size * 0.5f), gameToScreenY(gy + size * 0.35f),
                    gameToScreenX(gx + size * 0.5f), gameToScreenY(gy + size * 0.65f), hudStroke);
            return;
        }
        setGameRect(gx + size * 0.18f, gy + size * 0.10f, size * 0.64f, size * 0.80f);
        hudFill.setColor(0xFFF2EAD3);
        hudStroke.setColor(0xFF3A2E20);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        c.drawRoundRect(hudDst, Math.max(1f, 2f * ss), Math.max(1f, 2f * ss), hudFill);
        c.drawRoundRect(hudDst, Math.max(1f, 2f * ss), Math.max(1f, 2f * ss), hudStroke);
        hudFill.setColor(0xFFB04A3A);
        float cx = gx + size * 0.5f, cy = gy + size * 0.5f;
        float d = size * 0.16f;
        hudPath.reset();
        hudPath.moveTo(gameToScreenX(cx), gameToScreenY(cy - d));
        hudPath.lineTo(gameToScreenX(cx + d), gameToScreenY(cy));
        hudPath.lineTo(gameToScreenX(cx), gameToScreenY(cy + d));
        hudPath.lineTo(gameToScreenX(cx - d), gameToScreenY(cy));
        hudPath.close();
        c.drawPath(hudPath, hudFill);
    }

    private void drawBombSlot(Canvas c, float baseX, float iconY, int bombs, boolean golden) {
        float ss = gameScaleScreen();
        float pickupX = baseX + 6f;
        if (hudAssets != null && hudAssets.bombs != null) {
            int[] cell = golden ? hudAssets.manifest.goldenBombCell : hudAssets.manifest.bombCell;
            if (cell != null && cell.length >= 4) {
                float sw = cell[2], sh = cell[3];
                pickupX = baseX + (44f - sw) / 2f;
                drawSheet(c, hudAssets.bombs, cell[0], cell[1], cell[2], cell[3],
                        pickupX, iconY, sw, sh);
            } else {
                drawVectorBomb(c, pickupX, iconY, 32f, golden);
            }
        } else {
            drawVectorBomb(c, pickupX, iconY, 32f, golden);
        }
        String count = TouchState.bombCountText(bombs);
        float countX = pickupX + 26f;
        float countY = iconY + 17f;
        if (hudAssets != null && hudAssets.font != null) {
            float tw = hudAssets.font.measure(count);
            hudAssets.font.draw(c, count,
                    gameToScreenX(countX - Math.round(tw * 0.5f)),
                    gameToScreenY(countY), ss, 0xFFFFFFFF);
        } else {
            hudText.setColor(0xFFFFFFFF);
            hudText.setTextAlign(Paint.Align.CENTER);
            hudText.setTextSize(Math.max(6f, 12f * ss));
            float px = gameToScreenX(countX);
            float py = gameToScreenY(countY + 11f);
            hudStroke.setColor(0xFF000000);
            hudStroke.setStyle(Paint.Style.STROKE);
            hudStroke.setStrokeWidth(Math.max(1.5f, 2f * ss));
            hudStroke.setTextAlign(Paint.Align.CENTER);
            hudStroke.setTextSize(Math.max(6f, 12f * ss));
            c.drawText(count, px, py, hudStroke);
            hudStroke.setStyle(Paint.Style.STROKE);
            c.drawText(count, px, py, hudText);
        }
    }

    private void drawVectorBomb(Canvas c, float gx, float gy, float size, boolean golden) {
        float ss = gameScaleScreen();
        float cx = gx + size * 0.5f;
        float cy = gy + size * 0.56f;
        float r = size * 0.34f;
        setGameRect(cx - r, cy - r, r * 2f, r * 2f);
        hudFill.setColor(golden ? 0xFFE0B040 : 0xFF1A1A1A);
        hudStroke.setColor(golden ? 0xFF6A4A10 : 0xFF4A4A4A);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        c.drawOval(hudDst, hudFill);
        c.drawOval(hudDst, hudStroke);
        hudFill.setColor(golden ? 0xFFFFE9A0 : 0xFF8A8A8A);
        setGameRect(cx - r * 0.45f, cy - r * 0.5f, r * 0.4f, r * 0.4f);
        c.drawOval(hudDst, hudFill);
        hudStroke.setColor(golden ? 0xFF6A4A10 : 0xFF3A3A3A);
        hudStroke.setStrokeWidth(Math.max(1.5f, 2f * ss));
        c.drawLine(gameToScreenX(cx + r * 0.35f), gameToScreenY(cy - r * 0.85f),
                gameToScreenX(cx + r * 0.75f), gameToScreenY(cy - r * 1.35f), hudStroke);
        hudFill.setColor(0xFFFF8C1A);
        setGameRect(cx + r * 0.65f, cy - r * 1.55f, r * 0.45f, r * 0.45f);
        c.drawOval(hudDst, hudFill);
    }

    private void drawChargeBar(Canvas c, float gx, float gy, float fraction, int max, boolean timed) {
        if (hudAssets != null && hudAssets.chargebar != null) {
            HudManifest m = hudAssets.manifest;
            int[] size = m.chargeSize;
            if (size != null && size.length >= 2) {
                int w = size[0], h = size[1];
                if (m.chargeEmpty != null && m.chargeEmpty.length >= 2) {
                    drawSheet(c, hudAssets.chargebar, m.chargeEmpty[0], m.chargeEmpty[1], w, h,
                            gx, gy, w, h);
                }
                int fill = TouchState.chargeFill(fraction);
                if (fill > 0 && m.chargeFull != null && m.chargeFull.length >= 2) {
                    int sy = m.chargeFull[1] + 29 - fill;
                    drawSheet(c, hudAssets.chargebar, m.chargeFull[0], sy, w, fill,
                            gx, gy + 29f - fill, w, fill);
                }
                int[] ov = timed ? null : m.chargeOverlay(max);
                if (ov == null && !timed) ov = TouchState.chargeOverlayCell(max, false);
                if (ov != null && ov.length >= 2) {
                    drawSheet(c, hudAssets.chargebar, ov[0], ov[1], w, h, gx, gy, w, h);
                }
                return;
            }
        }
        drawVectorChargeBar(c, gx, gy, fraction, max, timed);
    }

    private void drawVectorChargeBar(Canvas c, float gx, float gy, float fraction, int max, boolean timed) {
        float ss = gameScaleScreen();
        setGameRect(gx, gy, 16f, 32f);
        hudFill.setColor(0xCC1A1A1A);
        c.drawRect(hudDst, hudFill);
        int fill = TouchState.chargeFill(fraction);
        if (fill > 0) {
            setGameRect(gx + 2f, gy + 29f - fill, 12f, fill);
            hudFill.setColor(0xFFF2C94C);
            c.drawRect(hudDst, hudFill);
        }
        setGameRect(gx, gy, 16f, 32f);
        hudStroke.setColor(0xFF33291F);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        c.drawRect(hudDst, hudStroke);
        if (!timed && isChargeNotchMax(max)) {
            hudStroke.setColor(0xFF6B5B4A);
            hudStroke.setStrokeWidth(Math.max(1f, 1f * ss));
            for (int i = 1; i < max; i++) {
                float y = gy + 29f - Math.round(26f * i / (float) max);
                c.drawLine(gameToScreenX(gx + 2f), gameToScreenY(y),
                        gameToScreenX(gx + 14f), gameToScreenY(y), hudStroke);
            }
        }
    }

    private static boolean isChargeNotchMax(int max) {
        return max == 1 || max == 2 || max == 3 || max == 4 || max == 5
                || max == 6 || max == 8 || max == 12;
    }

    /** Optional on-screen pad (hidden unless padVisible). A/B/X/Y/L1/R1/STR/SEL/
     * CTL are shown whenever the pad is visible; R only while in a run. */
    private void drawPad(Canvas c) {
        if (!padVisible) return;
        float ss = gameScaleScreen();
        boolean inRun = stInRun != 0;
        for (int b = TouchState.PAD_A; b <= TouchState.PAD_CTL; b++) {
            if (!TouchState.padVisible(b, true, inRun)) continue;
            float[] r = TouchState.padRect(b);
            boolean down = padPressed(b);
            float dy = down ? 1f : 0f;
            setGameRect(r[0], r[1] + dy, r[2], r[3]);
            hudFill.setColor(down ? 0xCCFFFFFF : 0x66222222);
            hudStroke.setColor(down ? 0xFFFFFFFF : 0xAAFFFFFF);
            hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
            float rad = Math.max(2f, Math.min(r[2], r[3]) * (viewW / 480f) * 0.28f);
            c.drawRoundRect(hudDst, rad, rad, hudFill);
            c.drawRoundRect(hudDst, rad, rad, hudStroke);
            hudText.setColor(down ? 0xFF111111 : 0xFFFFFFFF);
            hudText.setTextAlign(Paint.Align.CENTER);
            hudText.setTextSize(Math.max(6f, r[3] * 0.5f * viewH / 270f));
            c.drawText(TouchState.PAD_LABELS[b],
                    gameToScreenX(r[0] + r[2] * 0.5f),
                    gameToScreenY(r[1] + dy + r[3] * 0.62f), hudText);
        }
    }

    /** Compact always-visible gamepad toggle glyph (top-center-left, clear of
     * BACK, HUD corners and the optional pad buttons). Highlighted while the
     * optional pad is visible and nudged 1 px while pressed. */
    private void drawPadToggle(Canvas c) {
        float ss = gameScaleScreen();
        float[] r = TouchState.padToggleRect();
        boolean pressed = togglePressed();
        float gx = r[0], gy = r[1] + (pressed ? 1f : 0f), gw = r[2], gh = r[3];
        setGameRect(gx, gy, gw, gh);
        hudFill.setColor(padVisible ? (pressed ? 0xFFFFFFFF : 0xE6FFFFFF)
                : (pressed ? 0xAA333333 : 0x66222222));
        hudStroke.setColor(padVisible ? 0xFF111111 : 0xAAFFFFFF);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        float rad = Math.max(2f, 6f * ss);
        c.drawRoundRect(hudDst, rad, rad, hudFill);
        c.drawRoundRect(hudDst, rad, rad, hudStroke);
        int glyph = padVisible ? 0xFF111111 : 0xFFFFFFFF;
        /* gamepad body outline */
        setGameRect(gx + 4f, gy + 9f, gw - 8f, gh - 16f);
        float bodyRad = Math.max(1.5f, 4f * ss);
        hudStroke.setColor(glyph);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        c.drawRoundRect(hudDst, bodyRad, bodyRad, hudStroke);
        /* d-pad cross on the left, two face dots on the right */
        hudFill.setColor(glyph);
        setGameRect(gx + 7f, gy + 12f, 6f, 2f);
        c.drawRect(hudDst, hudFill);
        setGameRect(gx + 9f, gy + 10f, 2f, 6f);
        c.drawRect(hudDst, hudFill);
        setGameRect(gx + 19f, gy + 11f, 2.5f, 2.5f);
        c.drawOval(hudDst, hudFill);
        setGameRect(gx + 21.5f, gy + 13.5f, 2.5f, 2.5f);
        c.drawOval(hudDst, hudFill);
    }

    private void drawStick(Canvas c, TouchState.Stick s, float alpha) {
        float r = TouchState.STICK_RADIUS * density;
        float bx = s.baseX * density;
        float by = s.baseY * density;
        float kx = bx + s.vecX * r;
        float ky = by + s.vecY * r;
        int ringAlpha = ring.getAlpha();
        int fillAlpha = fill.getAlpha();
        int baseAlpha = stickBase.getAlpha();
        int edgeAlpha = stickEdge.getAlpha();
        ring.setStrokeWidth(2f * density);
        stickEdge.setStrokeWidth(1f * density);
        ring.setAlpha((int) (ringAlpha * alpha));
        fill.setAlpha((int) (fillAlpha * alpha));
        stickBase.setAlpha((int) (baseAlpha * alpha));
        stickEdge.setAlpha((int) (edgeAlpha * alpha));
        c.drawCircle(bx, by, r, stickBase);
        c.drawCircle(bx, by, r, ring);
        c.drawCircle(kx, ky, r * 0.42f, fill);
        c.drawCircle(kx, ky, r * 0.42f, stickEdge);
        ring.setAlpha(ringAlpha);
        fill.setAlpha(fillAlpha);
        stickBase.setAlpha(baseAlpha);
        stickEdge.setAlpha(edgeAlpha);
    }

    /** Compact CLOUD chip (152..222 x 8..36), visible only outside a run. */
    private void drawCloudChip(Canvas c) {
        float ss = gameScaleScreen();
        float[] r = TouchState.cloudChipRect();
        boolean open = cloudMenu.open;
        setGameRect(r[0], r[1], r[2], r[3]);
        hudFill.setColor(open ? 0xE6FFFFFF : 0x66222222);
        hudStroke.setColor(open ? 0xFF111111 : 0xAAFFFFFF);
        hudStroke.setStyle(Paint.Style.STROKE);
        hudStroke.setStrokeWidth(Math.max(1f, 1.5f * ss));
        float rad = Math.max(2f, 6f * ss);
        c.drawRoundRect(hudDst, rad, rad, hudFill);
        c.drawRoundRect(hudDst, rad, rad, hudStroke);
        hudText.setColor(open ? 0xFF111111 : 0xFFFFFFFF);
        hudText.setTextAlign(Paint.Align.CENTER);
        hudText.setTextSize(Math.max(6f, 13f * ss));
        c.drawText(TouchState.CLOUD_CHIP_TEXT,
                gameToScreenX(r[0] + r[2] * 0.5f),
                gameToScreenY(r[1] + r[3] * 0.5f + 4.5f), hudText);
    }

    /** Cloud panel: dimmed backdrop, 90..390 x 42..228 frame, 7 rows 26 px. */
    private void drawCloudPanel(Canvas c) {
        float ss = gameScaleScreen();
        setGameRect(0f, 0f, 480f, 270f);
        hudFill.setColor(0xB0000000);
        c.drawRect(hudDst, hudFill);
        float[] p = TouchState.cloudPanelRect();
        setGameRect(p[0], p[1], p[2], p[3]);
        hudFill.setColor(0xF01E1A17);
        c.drawRect(hudDst, hudFill);
        hudStroke.setColor(0xFFE8DFC8);
        hudStroke.setStyle(Paint.Style.STROKE);
        hudStroke.setStrokeWidth(Math.max(1f, 1f * ss));
        c.drawRect(hudDst, hudStroke);

        String timeText = TouchState.cloudFormatEpoch(
                TouchState.cloudStatusGet(cloudStatus, TouchState.CL_LAST_EPOCH));
        boolean modal = cloudMenu.modal();
        for (int row = 0; row < TouchState.CLOUD_ROWS; row++) {
            float[] r = TouchState.cloudRowRect(row);
            boolean enabled = TouchState.cloudRowEnabled(row, cloudStatus);
            boolean selected = !modal && row == cloudMenu.focus && enabled;
            setGameRect(r[0] + 1f, r[1] + 2f, r[2] - 2f, r[3] - 4f);
            if (selected) {
                hudFill.setColor(0x663D5A7A);
                c.drawRect(hudDst, hudFill);
                hudStroke.setColor(0xFF9CC7F0);
                hudStroke.setStyle(Paint.Style.STROKE);
                hudStroke.setStrokeWidth(Math.max(1f, 1f * ss));
                c.drawRect(hudDst, hudStroke);
            }
            boolean readOnly = row == TouchState.CLOUD_ROW_TOKEN
                    || row == TouchState.CLOUD_ROW_LAST;
            int color;
            if (selected) color = 0xFFFFFFFF;
            else if (readOnly || enabled) color = 0xFFE8DFC8;
            else color = 0xFF6B655C;
            hudText.setColor(color);
            hudText.setTextAlign(Paint.Align.LEFT);
            float ts = row == TouchState.CLOUD_ROW_LAST ? 7.2f : 10f;
            hudText.setTextSize(Math.max(5f, ts * ss));
            float baseline = row == TouchState.CLOUD_ROW_LAST ? r[1] + 16f : r[1] + 17f;
            c.drawText(TouchState.cloudRowText(row, cloudStatus, timeText),
                    gameToScreenX(r[0] + 6f), gameToScreenY(baseline), hudText);
            if ((row == TouchState.CLOUD_ROW_PULL || row == TouchState.CLOUD_ROW_PUSH)
                    && !enabled) {
                String reason = TouchState.cloudGateReason(cloudStatus);
                if (reason.length() > 0) {
                    hudText.setColor(0xFF6B655C);
                    hudText.setTextAlign(Paint.Align.RIGHT);
                    hudText.setTextSize(Math.max(5f, 7f * ss));
                    c.drawText(reason, gameToScreenX(r[0] + r[2] - 6f),
                            gameToScreenY(r[1] + 17f), hudText);
                }
            }
        }
        hudText.setColor(0xFFE8DFC8);
        hudText.setTextAlign(Paint.Align.LEFT);
        hudText.setTextSize(Math.max(6f, 8f * ss));
        c.drawText(TouchState.CLOUD_PANEL_TITLE,
                gameToScreenX(p[0] + 8f), gameToScreenY(p[1] + 8f), hudText);
        if (modal) drawCloudPrompt(c);
    }

    /** Modal conflict prompt inside the panel: timestamps + 3 choices. */
    private void drawCloudPrompt(Canvas c) {
        float ss = gameScaleScreen();
        float[] p = TouchState.cloudPromptRect();
        setGameRect(p[0], p[1], p[2], p[3]);
        hudFill.setColor(0xF02A2520);
        c.drawRect(hudDst, hudFill);
        hudStroke.setColor(0xFFE8DFC8);
        hudStroke.setStyle(Paint.Style.STROKE);
        hudStroke.setStrokeWidth(Math.max(1f, 1.2f * ss));
        c.drawRect(hudDst, hudStroke);
        hudText.setColor(0xFFFFFFFF);
        hudText.setTextAlign(Paint.Align.LEFT);
        hudText.setTextSize(Math.max(6f, 9f * ss));
        c.drawText(TouchState.CLOUD_PROMPT_TITLE,
                gameToScreenX(p[0] + 8f), gameToScreenY(p[1] + 13f), hudText);
        String local = TouchState.cloudFormatEpoch(cloudMenu.promptLocal);
        String remote = TouchState.cloudFormatEpoch(cloudMenu.promptRemote);
        if (local.length() == 0) local = "unknown";
        if (remote.length() == 0) remote = "unknown";
        hudText.setColor(0xFFE8DFC8);
        hudText.setTextSize(Math.max(5f, 7f * ss));
        c.drawText("Phone: " + local,
                gameToScreenX(p[0] + 8f), gameToScreenY(p[1] + 26f), hudText);
        c.drawText("Steam: " + remote,
                gameToScreenX(p[0] + 8f), gameToScreenY(p[1] + 37f), hudText);
        for (int i = 0; i < TouchState.CLOUD_PROMPT_CHOICES; i++) {
            float[] r = TouchState.cloudPromptOptionRect(i);
            boolean sel = i == cloudMenu.promptChoice;
            setGameRect(r[0], r[1] + 1f, r[2], r[3] - 2f);
            hudFill.setColor(sel ? 0x665A7A9A : 0x66222222);
            c.drawRect(hudDst, hudFill);
            if (sel) {
                hudStroke.setColor(0xFF9CC7F0);
                hudStroke.setStyle(Paint.Style.STROKE);
                hudStroke.setStrokeWidth(Math.max(1f, 1f * ss));
                c.drawRect(hudDst, hudStroke);
            }
            hudText.setColor(sel ? 0xFFFFFFFF : 0xFFE8DFC8);
            hudText.setTextAlign(Paint.Align.CENTER);
            hudText.setTextSize(Math.max(5f, 8f * ss));
            c.drawText(TouchState.CLOUD_PROMPT_LABELS[i],
                    gameToScreenX(r[0] + r[2] * 0.5f),
                    gameToScreenY(r[1] + 15f), hudText);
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
        for (int i = 0; i < MAXP; i++) handler.removeCallbacks(holdRun[i]);
        handler.removeCallbacks(fadeRun);
        handler.removeCallbacks(queueStep);
        handler.removeCallbacks(cloudSelectLongRun);
        handler.removeCallbacks(cloudSelectUpRun);
        handler.removeCallbacks(cloudStickRepeatRun);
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
    static final long FADE_MS = 200L;           /* reference stick opacity .2s */

    /* Shared menu core constants (docs/touch-hud-spec.md §3.2/§3.4). */
    static final int WALK_LIMIT = 14;           /* max row-walk presses */
    static final int WALK_RETRY_FRAMES = 10;    /* retry wait while cursor unchanged */
    static final int CONFIRM_SETTLE_FRAMES = 32; /* paper-change confirm guard */
    static final int CURSOR_SETTLE_FRAMES = 12;  /* cursor-move confirm guard */
    static final long TWO_FINGER_MS = 400L;     /* two-finger tap window */
    static final long FRAME_MS = 33L;           /* reference 30 logic frames/s */
    static final float PAUSE_PITCH = 19f;       /* pause-paper row pitch (game px) */
    static final float PAUSE_OPTIONS_TOP = 72f, PAUSE_OPTIONS_PITCH = 23f;
    static final float[] PAUSE_ROWS = {188f, 208f, 226f, 245f};
    static final float PAUSE_REACH = 13f;

    /* Per-screen menu layouts (docs/touch-hud-spec.md §3.5, game px). */
    static final int SCREEN_TITLE = 1, SCREEN_SAVES = 2, SCREEN_GAME = 3,
            SCREEN_CHARACTER = 5, SCREEN_CHALLENGES = 7, SCREEN_STATS = 9,
            SCREEN_OPTIONS = 10, SCREEN_MODS = 16, SCREEN_ONLINE = 19;
    static final float[] MAIN_ROWS = {68f, 90f, 113f, 136f, 158f, 180f};
    static final float MAIN_PITCH = 22f, MAIN_REACH = 15f;
    static final float OPTIONS_TOP = 72f, OPTIONS_PITCH = 20f;
    static final float OPTIONS_THRESHOLD = 262f;
    static final int OPTIONS_MAX_ROW = 22;
    static final float CHAR_DIFF_TOP = 136f, CHAR_DIFF_PITCH = 21f;
    static final int CHAR_DIFF_MAX = 3;

    /* Menu action encoding returned by pure geometry helpers. */
    static final int MENU_NONE = 0, MENU_KEY = 1, MENU_CONFIRM = 2, MENU_WALK = 3,
            MENU_KEYBOARD = 4;
    /* Row-walk modes: vertical (menu rows), horizontal, file-select cursor. */
    static final int WALK_VERTICAL = 0, WALK_HORIZONTAL = 1, WALK_SAVES = 2;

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

    /* Hotspot ids (shared with ControlsView). */
    static final int HOT_NONE = 0, HOT_ACTIVE = 1, HOT_POCKET = 2, HOT_TRINKET = 3,
            HOT_BOMB = 4, HOT_MAP = 5, HOT_PAUSE = 6, HOT_SWAP_A = 7,
            HOT_SWAP_P = 8, HOT_BACK = 9, HOT_TRINKET2 = 10, HOT_TWIN = 11;

    /* Reference enum ids; player type is capability-gated (CAP_PLAYER_TYPE). */
    static final int PLAYER_FORGOTTEN = 16, PLAYER_SOUL = 17, PLAYER_JACOB = 19, PLAYER_ESAU = 20;
    static final int POCKET_PILL = 0, POCKET_CARD = 1, POCKET_ACTIVE = 2;
    static final int TWIN_NONE = 0, TWIN_FREEZE = 1, TWIN_SWITCH = 2;

    /* Item-bar slot kinds and geometry (game px). */
    static final int BAR_ACTIVE = 1, BAR_POCKET = 2, BAR_BOMB = 3, BAR_SWAP_A = 4, BAR_SWAP_P = 5;
    static final float BAR_SLOT = 44f, BAR_SLOT_H = 36f, BAR_BADGE = 16f;

    /** Item-bar kind -> HUD hotspot id; bar ids 1..5 collide with HOT_* raw values. */
    static int barHot(int barKind) {
        switch (barKind) {
            case BAR_ACTIVE: return HOT_ACTIVE;
            case BAR_POCKET: return HOT_POCKET;
            case BAR_BOMB: return HOT_BOMB;
            case BAR_SWAP_A: return HOT_SWAP_A;
            case BAR_SWAP_P: return HOT_SWAP_P;
            default: return HOT_NONE;
        }
    }

    /* Logical keys used by the twin action table and menu core (mapped to Android keycodes). */
    static final int KEY_SPACE = 1, KEY_Q = 2, KEY_CTRL = 3, KEY_E = 4, KEY_TAB = 5, KEY_ESC = 6;
    static final int KEY_UP = 7, KEY_DOWN = 8, KEY_LEFT = 9, KEY_RIGHT = 10, KEY_ENTER = 11;
    static final int KEY_R = 12;
    static final int ACTION_ITEM = 0, ACTION_POCKET = 1;

    /* ---- Steam Cloud control menu (docs/steam-cloud-menu.md §3/§5/§8) ----
     * Android-free geometry, focus/activation rules and modal prompt state.
     * Settings/last-result persistence and network work stay in native code. */
    static final int CLOUD_STATUS_LEN = 16;
    static final int CL_SCHEMA = 0, CL_FLAGS = 1, CL_POLICY = 2, CL_LIVE = 3,
            CL_LAST_STATUS = 4, CL_LAST_ERROR = 5, CL_LAST_EPOCH = 6,
            CL_LAST_SUCCESS_EPOCH = 7, CL_LAST_PULLED = 8, CL_LAST_PUSHED = 9,
            CL_LAST_CONFLICTS = 10, CL_LAST_BACKUPS = 11, CL_PROMPT_ID = 12,
            CL_PROMPT_LOCAL_MTIME = 13, CL_PROMPT_REMOTE_MTIME = 14;
    static final int CL_FLAG_SYNC = 1 << 0, CL_FLAG_ENV_OFF = 1 << 1,
            CL_FLAG_AUTH_PRESENT = 1 << 2, CL_FLAG_AUTH_VALID = 1 << 3,
            CL_FLAG_IN_RUN = 1 << 4, CL_FLAG_BUSY = 1 << 5,
            CL_FLAG_CONFLICT = 1 << 6, CL_FLAG_CORRUPT = 1 << 7;
    static final int CLOUD_POLICY_ASK = 0, CLOUD_POLICY_KEEP_LOCAL = 1,
            CLOUD_POLICY_KEEP_REMOTE = 2;
    static final int CLOUD_LIVE_NEVER = 0, CLOUD_LIVE_IDLE = 1,
            CLOUD_LIVE_RUNNING = 2, CLOUD_LIVE_CONFLICT = 3;
    static final int CLOUD_ST_NEVER = 0, CLOUD_ST_SYNCED = 1, CLOUD_ST_PARTIAL = 2,
            CLOUD_ST_CONFLICT = 3, CLOUD_ST_DEFERRED = 4, CLOUD_ST_DISABLED = 5,
            CLOUD_ST_FAILED = 6;
    static final int CLOUD_ERRCAT_NONE = 0, CLOUD_ERRCAT_OFFLINE = 1,
            CLOUD_ERRCAT_TIMEOUT = 2, CLOUD_ERRCAT_NO_TOKEN = 3,
            CLOUD_ERRCAT_TOKEN_INVALID = 4, CLOUD_ERRCAT_SYNC_DISABLED = 5,
            CLOUD_ERRCAT_ENV_DISABLED = 6, CLOUD_ERRCAT_IN_RUN = 7,
            CLOUD_ERRCAT_CONFLICT = 8, CLOUD_ERRCAT_PARTIAL_FAILURE = 9,
            CLOUD_ERRCAT_STATE_CORRUPT = 10, CLOUD_ERRCAT_SAVE_INVALID = 11,
            CLOUD_ERRCAT_VERSION_MISMATCH = 12;
    static final int CLOUD_CHOICE_CANCEL = 0, CLOUD_CHOICE_KEEP_LOCAL = 1,
            CLOUD_CHOICE_KEEP_REMOTE = 2;
    static final int CLOUD_PROMPT_KEEP_PHONE = 0, CLOUD_PROMPT_KEEP_STEAM = 1,
            CLOUD_PROMPT_CANCEL = 2, CLOUD_PROMPT_CHOICES = 3;
    static final int CLOUD_ROW_SYNC = 0, CLOUD_ROW_PULL = 1, CLOUD_ROW_PUSH = 2,
            CLOUD_ROW_POLICY = 3, CLOUD_ROW_TOKEN = 4, CLOUD_ROW_LAST = 5,
            CLOUD_ROW_CLOSE = 6, CLOUD_ROWS = 7;
    static final int CLOUD_ACT_NONE = 0, CLOUD_ACT_SET_ENABLED = 1,
            CLOUD_ACT_PULL = 2, CLOUD_ACT_PUSH = 3, CLOUD_ACT_SET_POLICY = 4,
            CLOUD_ACT_CLOSE = 5, CLOUD_ACT_RESOLVE = 6;

    static final float CLOUD_CHIP_X = 152f, CLOUD_CHIP_Y = 8f,
            CLOUD_CHIP_W = 70f, CLOUD_CHIP_H = 28f, CLOUD_HIT_PAD = 4f;
    static final float CLOUD_PANEL_X = 90f, CLOUD_PANEL_Y = 42f,
            CLOUD_PANEL_W = 300f, CLOUD_PANEL_H = 186f;
    /* 7 rows x 26 px: row i = 46 + 26*i; Close row ends at panel bottom 228,
     * leaving the 42..46 top inset for the STEAM CLOUD header. */
    static final float CLOUD_ROW_X = 98f, CLOUD_ROW_W = 284f,
            CLOUD_ROW_H = 26f, CLOUD_ROW_TOP = 46f;
    static final float CLOUD_PROMPT_X = 130f, CLOUD_PROMPT_Y = 87f,
            CLOUD_PROMPT_W = 220f, CLOUD_PROMPT_H = 96f;
    static final float CLOUD_PROMPT_OPT_X = 138f, CLOUD_PROMPT_OPT_W = 204f,
            CLOUD_PROMPT_OPT_TOP = 111f, CLOUD_PROMPT_OPT_H = 22f;
    static final long CLOUD_SELECT_HOLD_MS = 600L;
    static final long CLOUD_STICK_REPEAT_MS = 150L;
    static final float CLOUD_STICK_THRESHOLD = 0.6f;

    static final String CLOUD_CHIP_TEXT = "CLOUD";
    static final String CLOUD_PANEL_TITLE = "STEAM CLOUD";
    static final String CLOUD_PROMPT_TITLE = "Sync conflict";
    static final String[] CLOUD_PROMPT_LABELS = {"Keep phone", "Keep Steam", "Cancel sync"};

    /* Optional on-screen pad buttons (0 = none). R only shows/fires in a run;
     * CTL/STR/SEL exist only in the optional pad, never in the default HUD. */
    static final int PAD_NONE = 0, PAD_A = 1, PAD_B = 2, PAD_X = 3, PAD_Y = 4,
            PAD_L1 = 5, PAD_R1 = 6, PAD_STR = 7, PAD_SEL = 8, PAD_R = 9, PAD_CTL = 10;
    static final String[] PAD_LABELS = {"", "A", "B", "X", "Y", "L1", "R1", "STR", "SEL", "R", "CTL"};

    /* Hotspot press modes: none, hold key until lift, pulse key on press. */
    static final int PRESS_NONE = 0, PRESS_HOLD = 1, PRESS_PULSE = 2;

    /* Mirrored 142-int state schema (keep lockstep with NativeBridge). */
    static final int ST_STATE_LEN = 142;
    static final int ST_IN_RUN = 0, ST_MENU_SCREEN = 1, ST_PLAYER_COUNT = 2, ST_PLAYER_PTR = 3, ST_CAPS = 7;
    /* Gated cursor/scroll slots (docs/touch-hud.md): never read until CAP_MENU /
     * CAP_PAUSE receive 1.9.7.20.J514 evidence; helpers below fail closed. */
    static final int ST_MENU_VIEW_Y = 8, ST_MENU_SAVE_CURSOR = 9, ST_MENU_GAME_CURSOR = 10,
            ST_MENU_OPTIONS_CURSOR = 11, ST_CHAR_SEED_ENTRY = 12, ST_CHAR_DIFFICULTY = 13,
            ST_CHAR_CURSOR = 14, ST_PAUSE_STATE = 15, ST_PAUSE_CURSOR = 16,
            ST_PAUSE_OPTIONS_CURSOR = 17, ST_PAUSE_OPTIONS_SCROLL = 18;
    static final int ST_HUD_OFFSET = 19, ST_BETTER_TWINS = 21;
    static final int ST_PLAYER_BASE = 22, ST_PLAYER_STRIDE = 30;
    static final int ST_PLAYER_TYPE = 0, ST_DEAD = 1;
    static final int ST_ACTIVE = 2, ST_ACTIVE_STRIDE = 4;
    static final int ST_ACTIVE_ID = 0, ST_ACTIVE_CHARGE = 1, ST_ACTIVE_MAX = 2, ST_ACTIVE_FLAGS = 3;
    static final int ST_POCKET = 18, ST_POCKET_STRIDE = 2, ST_POCKET_ID = 0, ST_POCKET_KIND = 1;
    static final int ST_TRINKET = 26, ST_BOMBS = 28, ST_GOLDEN = 29;
    static final int MAX_PLAYERS = 4;
    static final int CAP_PLAYERS = 1 << 1, CAP_INVENTORY = 1 << 2;
    static final int CAP_PAUSE = 1 << 3, CAP_MENU = 1 << 4;
    static final int CAP_MGR_OPTIONS = 1 << 5, CAP_PLAYER_TYPE = 1 << 6, CAP_ACTIVE_FLAGS = 1 << 7;
    /* Placeholder bit meanings; only consulted when CAP_ACTIVE_FLAGS is set. */
    static final int ACTIVE_FLAG_TIMED = 1, ACTIVE_FLAG_SPECIAL = 2;

    private TouchState() {}

    static int stGet(int[] state, int idx) {
        if (state == null || idx < 0 || idx >= ST_STATE_LEN || idx >= state.length) return 0;
        return state[idx];
    }

    static int pBase(int player) {
        return ST_PLAYER_BASE + player * ST_PLAYER_STRIDE;
    }

    static int activeIdx(int player, int slot, int field) {
        return pBase(player) + ST_ACTIVE + slot * ST_ACTIVE_STRIDE + field;
    }

    static int pocketIdx(int player, int slot, int field) {
        return pBase(player) + ST_POCKET + slot * ST_POCKET_STRIDE + field;
    }

    static int playerCount(int[] state) {
        int n = stGet(state, ST_PLAYER_COUNT);
        return n < 0 ? 0 : (n > MAX_PLAYERS ? MAX_PLAYERS : n);
    }

    static int caps(int[] state) {
        return stGet(state, ST_CAPS);
    }

    /* ---- Cursor/scroll read layer (schema v1 fixed slots) ----
     * Verified 1.9.7.20.J514 reads: ST_IN_RUN / ST_MENU_SCREEN (+0x40) /
     * players vector / inventory (see docs/touch-hud.md). The menu cursor,
     * character and pause fields have NO verified 1.9.7.20.J514 offset yet,
     * so they are gated behind CAP_MENU / CAP_PAUSE (never set in native code,
     * listed in CAP_GATED_MASK). While gated they fail closed to 0 or -1
     * (UNAVAILABLE) and callers use the documented fallback. Do not populate
     * these from the 1.9.7.17 reference addresses (§7.2). */
    static boolean menuCapsAvailable(int[] state) {
        return (caps(state) & CAP_MENU) != 0;
    }

    static boolean pauseCapsAvailable(int[] state) {
        return (caps(state) & CAP_PAUSE) != 0;
    }

    static boolean pauseStateAvailable(int[] state) {
        return pauseCapsAvailable(state);
    }

    static int menuViewY(int[] state) {
        if (!menuCapsAvailable(state)) return 0;
        return stGet(state, ST_MENU_VIEW_Y);
    }

    static int menuSaveCursor(int[] state) {
        if (!menuCapsAvailable(state)) return -1;
        return stGet(state, ST_MENU_SAVE_CURSOR);
    }

    static int menuGameCursor(int[] state) {
        if (!menuCapsAvailable(state)) return -1;
        return stGet(state, ST_MENU_GAME_CURSOR);
    }

    static int menuOptionsCursor(int[] state) {
        if (!menuCapsAvailable(state)) return -1;
        return stGet(state, ST_MENU_OPTIONS_CURSOR);
    }

    static int charSeedEntry(int[] state) {
        if (!menuCapsAvailable(state)) return 0;
        return stGet(state, ST_CHAR_SEED_ENTRY);
    }

    static int charDifficulty(int[] state) {
        if (!menuCapsAvailable(state)) return -1;
        return stGet(state, ST_CHAR_DIFFICULTY);
    }

    static int charCursor(int[] state) {
        if (!menuCapsAvailable(state)) return -1;
        return stGet(state, ST_CHAR_CURSOR);
    }

    static int pauseState(int[] state) {
        if (!pauseCapsAvailable(state)) return 0;
        return stGet(state, ST_PAUSE_STATE);
    }

    static int pauseCursor(int[] state) {
        if (!pauseCapsAvailable(state)) return -1;
        return stGet(state, ST_PAUSE_CURSOR);
    }

    static int pauseOptionsCursor(int[] state) {
        if (!pauseCapsAvailable(state)) return -1;
        return stGet(state, ST_PAUSE_OPTIONS_CURSOR);
    }

    static int pauseOptionsScroll(int[] state) {
        if (!pauseCapsAvailable(state)) return 0;
        return stGet(state, ST_PAUSE_OPTIONS_SCROLL);
    }

    static boolean pauseMenuActive(int[] state) {
        return pauseStateAvailable(state) && pauseState(state) != 0;
    }

    static int playerType(int[] state, int player) {
        if ((caps(state) & CAP_PLAYER_TYPE) == 0) return 0;
        return stGet(state, pBase(player) + ST_PLAYER_TYPE);
    }

    static int twinRole(int[] state) {
        if ((caps(state) & CAP_PLAYER_TYPE) == 0) return TWIN_NONE;
        int t = playerType(state, 0);
        if (t == PLAYER_JACOB) return TWIN_FREEZE;
        if (t == PLAYER_FORGOTTEN || t == PLAYER_SOUL) return TWIN_SWITCH;
        return TWIN_NONE;
    }

    static int esauIndex(int[] state) {
        if ((caps(state) & CAP_PLAYER_TYPE) == 0) return -1;
        int n = playerCount(state);
        if (n < 1 || playerType(state, 0) != PLAYER_JACOB) return -1;
        for (int p = 1; p < n; p++) {
            if (playerType(state, p) == PLAYER_ESAU) return p;
        }
        return -1;
    }

    static boolean isTwinPair(int[] state) {
        return esauIndex(state) >= 0;
    }

    static float hudOffset(int[] state) {
        /* Gated field: reference default 1 until CAP_MGR_OPTIONS is verified.
         * Schema slot 19 stores the raw IEEE-754 float bits of the Manager
         * HUD offset (docs/touch-hud.md), not a percentage. */
        if ((caps(state) & CAP_MGR_OPTIONS) == 0) return 1f;
        float value = Float.intBitsToFloat(stGet(state, ST_HUD_OFFSET));
        return clampRange(value, 0f, 1f);
    }

    static boolean betterTwins(int[] state) {
        return (caps(state) & CAP_MGR_OPTIONS) != 0 && stGet(state, ST_BETTER_TWINS) != 0;
    }

    static boolean activeSpecial(int[] state, int player, int slot) {
        if ((caps(state) & CAP_ACTIVE_FLAGS) == 0) return false;
        return (stGet(state, activeIdx(player, slot, ST_ACTIVE_FLAGS)) & ACTIVE_FLAG_SPECIAL) != 0;
    }

    static boolean activeTimed(int[] state, int player, int slot) {
        if ((caps(state) & CAP_ACTIVE_FLAGS) == 0) return false;
        return (stGet(state, activeIdx(player, slot, ST_ACTIVE_FLAGS)) & ACTIVE_FLAG_TIMED) != 0;
    }

    /** Reference hudLayout(o): map, pause, twin, active, trinket, pocket (24 floats). */
    static float[] hudLayout(float offset) {
        float o = clampRange(offset, 0f, 1f);
        float right = 480f - 20f * o;
        float top = 12f * o;
        float left = 20f * o;
        float mapX = right - 66f;
        float[] out = new float[24];
        out[0] = mapX; out[1] = top; out[2] = 66f + 20f * o; out[3] = 56f;
        out[4] = mapX - 29f; out[5] = top + 1f; out[6] = 26f; out[7] = 25f;
        out[8] = mapX - 57f; out[9] = top + 1f; out[10] = 26f; out[11] = 25f;
        out[12] = Math.max(0f, left - 12f); out[13] = top; out[14] = 52f; out[15] = 40f;
        out[16] = left + 4f; out[17] = 270f - 16f * o - 44f; out[18] = 56f; out[19] = 44f + 16f * o;
        out[20] = 480f - 16f * o - 56f; out[21] = 270f - 6f * o - 50f;
        out[22] = 56f + 16f * o; out[23] = 50f + 6f * o;
        return out;
    }

    static float markGrow(float w, float h, float scaleCss) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        float minSide = Math.min(w, h);
        float grow = (44f / scale - minSide) * 0.5f;
        return grow > 4f ? grow : 4f;
    }

    private static boolean inside(float gx, float gy, float x, float y, float w, float h) {
        return gx >= x && gx < x + w && gy >= y && gy < y + h;
    }

    static boolean hasActiveSlot(int[] state, int player, int slot) {
        return stGet(state, activeIdx(player, slot, ST_ACTIVE_ID)) > 0;
    }

    static boolean pocketShown(int[] state, int player, int slot) {
        int kind = stGet(state, pocketIdx(player, slot, ST_POCKET_KIND));
        if (kind == POCKET_ACTIVE) {
            return hasActiveSlot(state, player, 2 + slot);
        }
        return stGet(state, pocketIdx(player, slot, ST_POCKET_ID)) > 0;
    }

    static int[] barPlan(int[] state) {
        int[] out = new int[32];
        int n = 0;
        int slot = 0;
        int esau = esauIndex(state);
        boolean twins = esau >= 0;
        int jacobActiveSlot = (hasActiveSlot(state, 0, 0) ? slot : 0);
        if (hasActiveSlot(state, 0, 0)) {
            out[n++] = BAR_ACTIVE; out[n++] = 0; out[n++] = slot; out[n++] = 0;
            slot++;
        }
        if (!twins && hasActiveSlot(state, 0, 1)) {
            out[n++] = BAR_SWAP_A; out[n++] = 0; out[n++] = jacobActiveSlot; out[n++] = 0;
        }
        int jacobPocketSlot = (pocketShown(state, 0, 0) ? slot : 0);
        if (pocketShown(state, 0, 0)) {
            out[n++] = BAR_POCKET; out[n++] = 0; out[n++] = slot; out[n++] = 0;
            slot++;
        }
        if (!twins && pocketShown(state, 0, 1)) {
            out[n++] = BAR_SWAP_P; out[n++] = 0; out[n++] = jacobPocketSlot; out[n++] = 0;
        }
        if (twins) {
            if (bombsShown(state, 0)) {
                out[n++] = BAR_BOMB; out[n++] = 0; out[n++] = slot; out[n++] = 0;
                slot++;
            }
            if (hasActiveSlot(state, esau, 0)) {
                out[n++] = BAR_ACTIVE; out[n++] = esau; out[n++] = slot; out[n++] = 1;
                slot++;
            }
            if (pocketShown(state, esau, 0)) {
                out[n++] = BAR_POCKET; out[n++] = esau; out[n++] = slot; out[n++] = 1;
                slot++;
            }
        } else if (bombsShown(state, 0)) {
            out[n++] = BAR_BOMB; out[n++] = 0; out[n++] = slot; out[n++] = 0;
            slot++;
        }
        int[] result = new int[n];
        for (int i = 0; i < n; i++) result[i] = out[i];
        return result;
    }

    static boolean bombsShown(int[] state, int player) {
        return stGet(state, pBase(player) + ST_BOMBS) > 0
                || stGet(state, pBase(player) + ST_GOLDEN) != 0;
    }

    static int barSlotCount(int[] plan) {
        int max = -1;
        for (int i = 0; i + 3 < plan.length; i += 4) {
            int s = plan[i + 2];
            if (s > max) max = s;
        }
        return max + 1;
    }

    static float[] barLayout(int normalSlots) {
        int n = normalSlots < 0 ? 0 : normalSlots;
        float w = n * BAR_SLOT;
        return new float[]{(480f - w) * 0.5f, 270f - (BAR_SLOT_H + 2f), w, BAR_SLOT_H};
    }

    static float[] barEntryRect(int kind, int slot) {
        float x = slot * BAR_SLOT;
        if (kind == BAR_SWAP_A) return new float[]{x + 1f, 0f, BAR_BADGE, BAR_BADGE};
        if (kind == BAR_SWAP_P) return new float[]{x + 27f, 0f, BAR_BADGE, BAR_BADGE};
        return new float[]{x, 0f, BAR_SLOT, BAR_SLOT_H};
    }

    static float barBadgePadGame(float scaleCss) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        float padCss = 16f - 4f * scale;
        if (padCss < 4f) padCss = 4f;
        return padCss * 0.5f / scale;
    }

    static float barSlotPadGame(float scaleCss) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        float padCss = 16f - 4f * scale;
        if (padCss < 4f) padCss = 4f;
        return padCss / scale;
    }

    static int[] barHit(int[] state, float gx, float gy, float scaleCss) {
        int[] plan = barPlan(state);
        if (plan.length == 0) return null;
        int slots = barSlotCount(plan);
        float[] bar = barLayout(slots);
        float lx = gx - bar[0];
        float ly = gy - bar[1];
        float badgePad = barBadgePadGame(scaleCss);
        float slotPad = barSlotPadGame(scaleCss);
        for (int phase = 0; phase < 2; phase++) {
            for (int i = 0; i + 3 < plan.length; i += 4) {
                int kind = plan[i];
                boolean badge = kind == BAR_SWAP_A || kind == BAR_SWAP_P;
                if ((phase == 0) != badge) continue;
                float[] r = barEntryRect(kind, plan[i + 2]);
                float pad = badge ? badgePad : slotPad;
                if (inside(lx, ly, r[0] - pad, r[1] - pad, r[2] + 2f * pad, r[3] + 2f * pad)) {
                    return new int[]{plan[i], plan[i + 1], plan[i + 2], plan[i + 3]};
                }
            }
        }
        return null;
    }

    static int hudHit(int[] state, float gx, float gy, float scaleCss) {
        float[] L = hudLayout(hudOffset(state));
        float grow = markGrow(26f, 25f, scaleCss);
        float px = L[4], py = L[5], pw = L[6], ph = L[7];
        float tx = L[8], ty = L[9], tw = L[10], th = L[11];
        boolean twinMark = twinRole(state) != TWIN_NONE;
        boolean pauseHit = inside(gx, gy, px - grow, py - grow, pw + 2f * grow, ph + 2f * grow);
        boolean twinHit = twinMark
                && inside(gx, gy, tx - grow, ty - grow, tw + 2f * grow, th + 2f * grow);
        if (pauseHit && twinHit) {
            float pdx = gx - (px + pw * 0.5f), pdy = gy - (py + ph * 0.5f);
            float tdx = gx - (tx + tw * 0.5f), tdy = gy - (ty + th * 0.5f);
            if (tdx * tdx + tdy * tdy < pdx * pdx + pdy * pdy) return HOT_TWIN;
            return HOT_PAUSE;
        }
        if (pauseHit) return HOT_PAUSE;
        if (twinHit) return HOT_TWIN;
        if (inside(gx, gy, L[0] - 4f, L[1] - 4f, L[2] + 8f, L[3] + 8f)) return HOT_MAP;
        boolean twins = isTwinPair(state);
        if (!twins && hasActiveSlot(state, 0, 0)
                && inside(gx, gy, L[12], L[13], L[14], L[15])) return HOT_ACTIVE;
        boolean trinket = stGet(state, pBase(0) + ST_TRINKET) > 0
                || stGet(state, pBase(0) + ST_TRINKET + 1) > 0;
        if (trinket && inside(gx, gy, L[16], L[17], L[18], L[19])) return HOT_TRINKET;
        if (!twins && pocketShown(state, 0, 0)
                && inside(gx, gy, L[20], L[21], L[22], L[23])) return HOT_POCKET;
        return HOT_NONE;
    }

    static float chargeFraction(int charge, int max) {
        if (max <= 0) return -1f;
        float f = (float) charge / (float) max;
        return f < 0f ? 0f : (f > 1f ? 1f : f);
    }

    static boolean chargeShown(int charge, int max, boolean special) {
        return chargeFraction(charge, max) >= 0f && !special;
    }

    static int chargeFill(float fraction) {
        float f = fraction < 0f ? 0f : (fraction > 1f ? 1f : fraction);
        return Math.round(26f * f);
    }

    static int[] chargeOverlayCell(int max, boolean timed) {
        if (timed) return null;
        switch (max) {
            case 1: return new int[]{48, 32};
            case 2: return new int[]{32, 32};
            case 3: return new int[]{16, 32};
            case 4: return new int[]{0, 32};
            case 5: return new int[]{64, 0};
            case 6: return new int[]{48, 0};
            case 8: return new int[]{64, 32};
            case 12: return new int[]{32, 0};
            default: return null;
        }
    }

    /** Twin action bindings per §4.3: returns {logical key, control flag}. */
    static int[] twinAction(boolean better, boolean esau, int action) {
        if (action == ACTION_ITEM) {
            if (!esau) return new int[]{KEY_SPACE, 0};
            if (better) return new int[]{KEY_SPACE, 1};
            return new int[]{KEY_Q, 0};
        }
        if (!esau) {
            if (better) return new int[]{KEY_Q, 0};
            return new int[]{KEY_SPACE, 1};
        }
        return new int[]{KEY_Q, 1};
    }

    /**
     * Hotspot press mapping: returns {PRESS_* mode, logical key, control flag}.
     * Active holds its key (twins use twinAction); bomb pulses E; map holds Tab
     * (tap latch handled on lift); the twin mark holds Ctrl for freeze only.
     * Pocket/trinket use the hold timer and return PRESS_NONE here.
     */
    static int[] hotDownAction(int kind, int who, boolean twinPair, boolean betterTwins, int twinRole) {
        switch (kind) {
            case HOT_ACTIVE: {
                if (twinPair) {
                    int[] act = twinAction(betterTwins, who == 1, ACTION_ITEM);
                    return new int[]{PRESS_HOLD, act[0], act[1]};
                }
                return new int[]{PRESS_HOLD, KEY_SPACE, 0};
            }
            case HOT_BOMB:
                return new int[]{PRESS_PULSE, KEY_E, 0};
            case HOT_MAP:
                return new int[]{PRESS_HOLD, KEY_TAB, 0};
            case HOT_TWIN:
                if (twinRole == TWIN_FREEZE) return new int[]{PRESS_HOLD, KEY_CTRL, 0};
                return new int[]{PRESS_NONE, 0, 0};
            default:
                return new int[]{PRESS_NONE, 0, 0};
        }
    }

    /**
     * Quick-tap mapping: returns {logical key, control flag}, or null.
     * Pocket taps Q (twins use twinAction pocket); trinket (either slot) and
     * swap badges tap Ctrl; the twin mark taps Ctrl for switch only; pause Esc.
     */
    static int[] hotTapAction(int kind, int who, boolean twinPair, boolean betterTwins, int twinRole) {
        switch (kind) {
            case HOT_POCKET:
                if (twinPair) return twinAction(betterTwins, who == 1, ACTION_POCKET);
                return new int[]{KEY_Q, 0};
            case HOT_TRINKET:
            case HOT_TRINKET2:
            case HOT_SWAP_A:
            case HOT_SWAP_P:
                return new int[]{KEY_CTRL, 0};
            case HOT_TWIN:
                if (twinRole == TWIN_SWITCH) return new int[]{KEY_CTRL, 0};
                return null;
            case HOT_PAUSE:
                return new int[]{KEY_ESC, 0};
            default:
                return null;
        }
    }

    /** Logical key emitted at HOLD_MS for hold-capable hotspots (0 = none). */
    static int hotHoldKey(int kind) {
        switch (kind) {
            case HOT_POCKET:
            case HOT_TRINKET:
            case HOT_TRINKET2:
                return KEY_CTRL;
            case HOT_MAP:
                return KEY_TAB;
            default:
                return 0;
        }
    }

    /** Optional-pad visibility: hidden pad shows nothing; R needs a run. */
    static boolean padVisible(int button, boolean padOn, boolean inRun) {
        if (!padOn || button < PAD_A || button > PAD_CTL) return false;
        if (button == PAD_R) return inRun;
        return true;
    }

    /** Bitmask of visible pad buttons (bit 1<<PAD_*); 0 when the pad is hidden. */
    static int padButtons(boolean padOn, boolean inRun) {
        int mask = 0;
        for (int b = PAD_A; b <= PAD_CTL; b++) {
            if (padVisible(b, padOn, inRun)) mask |= 1 << b;
        }
        return mask;
    }

    /** Touch/pad button bit for face/L1/R1/STR/SEL (R and CTL send keys). */
    static int padBit(int button) {
        switch (button) {
            case PAD_A: return 0x1000;
            case PAD_B: return 0x2000;
            case PAD_X: return 0x4000;
            case PAD_Y: return 0x8000;
            case PAD_L1: return 0x0100;
            case PAD_R1: return 0x0200;
            case PAD_STR: return 0x0010;
            case PAD_SEL: return 0x0020;
            default: return 0;
        }
    }

    /** Logical key for key-event pad buttons (R, CTL); 0 for mask buttons. */
    static int padKey(int button) {
        if (button == PAD_R) return KEY_R;
        if (button == PAD_CTL) return KEY_CTRL;
        return 0;
    }

    /** Pad button rect in 480x270 game coordinates (optional overlay). */
    static float[] padRect(int button) {
        switch (button) {
            case PAD_A: return new float[]{406f, 220f, 28f, 28f};
            case PAD_B: return new float[]{438f, 188f, 28f, 28f};
            case PAD_X: return new float[]{374f, 188f, 28f, 28f};
            case PAD_Y: return new float[]{406f, 156f, 28f, 28f};
            case PAD_L1: return new float[]{340f, 140f, 34f, 22f};
            case PAD_R1: return new float[]{444f, 140f, 34f, 22f};
            case PAD_STR: return new float[]{170f, 10f, 34f, 20f};
            case PAD_SEL: return new float[]{208f, 10f, 34f, 20f};
            case PAD_R: return new float[]{246f, 10f, 28f, 20f};
            case PAD_CTL: return new float[]{278f, 10f, 34f, 20f};
            default: return new float[]{0f, 0f, 0f, 0f};
        }
    }

    /** Hit test visible pad buttons only (hidden pad never routes touches). */
    static int padHit(float gx, float gy, boolean padOn, boolean inRun) {
        if (!padOn) return PAD_NONE;
        for (int b = PAD_A; b <= PAD_CTL; b++) {
            if (!padVisible(b, padOn, inRun)) continue;
            float[] r = padRect(b);
            if (inside(gx, gy, r[0], r[1], r[2], r[3])) return b;
        }
        return PAD_NONE;
    }

    /** Compact always-visible optional-pad toggle icon rect (game px).
     * Sits right of the active corner/BACK sticker and left of pad STR. */
    static float[] padToggleRect() {
        return new float[]{116f, 8f, 30f, 28f};
    }

    static boolean padToggleHit(float gx, float gy) {
        float[] r = padToggleRect();
        return inside(gx, gy, r[0], r[1], r[2], r[3]);
    }

    /** Toggle target visibility for the optional on-screen pad. */
    static boolean toggledPadVisible(boolean current) {
        return !current;
    }

    /** Trigger axis -> 0..255 (released axis 0 returns 0). */
    static int triggerAxis(float v) {
        return (int) (clampRange(v, 0f, 1f) * 255f);
    }

    /**
     * Combine a held L2/R2 key-event marker (-1/-2 from padKeyBit) with a
     * trigger axis. Held key events win over axis 0 via max, while release
     * (heldKey 0 and axis 0) returns 0.
     */
    static int triggerCombine(int heldKey, float axisValue) {
        int held = (heldKey == -1 || heldKey == -2) ? 255 : 0;
        return Math.max(held, triggerAxis(axisValue));
    }

    /** D-pad hat axes -> direction bits (same bits as physical pad). */
    static int hatBits(float hx, float hy) {
        int hat = 0;
        if (hy < -0.5f) hat |= DIR_UP;
        if (hy > 0.5f) hat |= DIR_DOWN;
        if (hx < -0.5f) hat |= DIR_LEFT;
        if (hx > 0.5f) hat |= DIR_RIGHT;
        return hat;
    }

    static String bombCountText(int bombs) {
        int b = bombs < 0 ? 0 : (bombs > 99 ? 99 : bombs);
        return b < 10 ? "0" + b : Integer.toString(b);
    }

    static boolean hotConverts(int hot, int twinRole) {
        switch (hot) {
            case HOT_NONE:
            case HOT_ACTIVE:
            case HOT_BOMB:
            case HOT_MAP:
            case HOT_BACK:
                return false;
            case HOT_TWIN:
                return twinRole == TWIN_SWITCH;
            default:
                return true;
        }
    }

    static int[] sourceRect(int atX, int atY, int cell) {
        if (cell <= 0) return null;
        return new int[]{atX, atY, cell, cell};
    }

    static boolean backShown(int[] state) {
        if (stGet(state, ST_IN_RUN) != 0) return false;
        int screen = stGet(state, ST_MENU_SCREEN);
        return screen == 3 || screen == 5 || screen == 7 || screen == 9
                || screen == 10 || screen == 16 || screen == 19;
    }

    static float[] backLayout(float scaleCss, float srcW, float srcH) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        float wCss = (srcW > 0f ? srcW * 0.5f : 0f) * scale;
        if (wCss < 52f) wCss = 52f;
        float w = wCss / scale;
        float aspect = (srcW > 0f && srcH > 0f) ? srcH / srcW : 0.5f;
        return new float[]{6f, 6f, w, w * aspect};
    }

    static boolean backHit(float gx, float gy, float scaleCss, float srcW, float srcH) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        float[] r = backLayout(scale, srcW, srcH);
        float pad = 10f / scale;
        return inside(gx, gy, r[0] - pad, r[1] - pad, r[2] + 2f * pad, r[3] + 2f * pad);
    }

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

    /* Reference touch sticks emit keyboard keys, not XInput axes
     * (browsing-of-isaac touch_input.mjs: move = a/d/w/s, fire = arrows).
     * Bit positions: 0=A, 1=D, 2=W, 3=S, 4=Up, 5=Down, 6=Left, 7=Right. */
    static final int STICK_KEY_A = 0, STICK_KEY_D = 1, STICK_KEY_W = 2, STICK_KEY_S = 3;
    static final int STICK_KEY_UP = 4, STICK_KEY_DOWN = 5, STICK_KEY_LEFT = 6, STICK_KEY_RIGHT = 7;
    static final int[] STICK_KEYS = {
        KeyEvent.KEYCODE_A, KeyEvent.KEYCODE_D, KeyEvent.KEYCODE_W, KeyEvent.KEYCODE_S,
        KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN,
        KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT
    };

    static int stickKeyBits(boolean fire, int sector) {
        int m = fire ? TouchState.fireMask(sector) : TouchState.moveMask(sector);
        if (m == 0) return 0;
        if (fire) {
            return ((m & DIR_UP) != 0 ? 1 << STICK_KEY_UP : 0)
                 | ((m & DIR_DOWN) != 0 ? 1 << STICK_KEY_DOWN : 0)
                 | ((m & DIR_LEFT) != 0 ? 1 << STICK_KEY_LEFT : 0)
                 | ((m & DIR_RIGHT) != 0 ? 1 << STICK_KEY_RIGHT : 0);
        }
        return ((m & DIR_UP) != 0 ? 1 << STICK_KEY_W : 0)
             | ((m & DIR_DOWN) != 0 ? 1 << STICK_KEY_S : 0)
             | ((m & DIR_LEFT) != 0 ? 1 << STICK_KEY_A : 0)
             | ((m & DIR_RIGHT) != 0 ? 1 << STICK_KEY_D : 0);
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

    /* ---- Shared menu core (§3.2-§3.5) ---- */

    /** Row tap confirm rule: same row always confirms; a different row confirms
     * only when the stage-scaled row pitch is at least FINGER (40 css px). */
    static boolean rowTapConfirms(int target, int cursor, float pitchCss) {
        return target >= 0 && (target == cursor || pitchCss >= FINGER);
    }

    /** Movement key toward target, or 0 when already there / unavailable. */
    static int walkKeyFor(int cursor, int target, boolean vertical) {
        if (cursor < 0 || target < 0 || cursor == target) return 0;
        if (vertical) return target > cursor ? KEY_DOWN : KEY_UP;
        return target > cursor ? KEY_RIGHT : KEY_LEFT;
    }

    /** Mode-aware walk key; WALK_SAVES follows the file-select cursor rules. */
    static int walkKeyForMode(int mode, int cursor, int target) {
        if (mode == WALK_SAVES) {
            if (cursor < 0 || target < 0 || cursor == target) return 0;
            if (target == 3) return KEY_DOWN;
            if (cursor == 3) return KEY_UP;
            return cursor < target ? KEY_RIGHT : KEY_LEFT;
        }
        return walkKeyFor(cursor, target, mode != WALK_HORIZONTAL);
    }

    static boolean walkOpposite(int a, int b) {
        if (a == KEY_UP && b == KEY_DOWN) return true;
        if (a == KEY_DOWN && b == KEY_UP) return true;
        if (a == KEY_LEFT && b == KEY_RIGHT) return true;
        return a == KEY_RIGHT && b == KEY_LEFT;
    }

    /** Map a swipeDirection() result to the logical direction key it emits. */
    static int swipeKeyLogical(int dir) {
        switch (dir) {
            case SWIPE_RIGHT: return KEY_RIGHT;
            case SWIPE_DOWN: return KEY_DOWN;
            case SWIPE_LEFT: return KEY_LEFT;
            case SWIPE_UP: return KEY_UP;
            default: return 0;
        }
    }

    /** Two-finger tap (§3.4): second pointer < 400 ms, no move/swipe -> Escape. */
    static boolean twoFingerTap(long durationMs, boolean moved, boolean swiped) {
        return durationMs >= 0L && durationMs < TWO_FINGER_MS && !moved && !swiped;
    }

    /** BACK sticker lift: only fires Escape while the lift point is on the sticker. */
    static boolean backReleaseFires(int[] state, float gx, float gy, float scaleCss,
                                    float srcW, float srcH) {
        return backShown(state) && backHit(gx, gy, scaleCss, srcW, srcH);
    }

    /** Settle guards for confirm: 32 frames after paper change, 12 after cursor move. */
    static boolean confirmReady(int paperFrames, int cursorFrames) {
        return paperFrames >= CONFIRM_SETTLE_FRAMES
                && cursorFrames >= CURSOR_SETTLE_FRAMES;
    }

    /** Reference viewSettled (menu.viewY === lastViewY). When CAP_MENU is
     * unavailable the view position cannot be read, so taps are not swallowed
     * (documented gated fallback) and the guard reports settled. */
    static boolean viewSettled(int[] state, int lastViewY) {
        if (!menuCapsAvailable(state)) return true;
        return menuViewY(state) == lastViewY;
    }

    /** Composed menu page key: run/menu mode, screen id and pause paper state.
     * The reference shownAt resets whenever this key changes; pause paper and
     * pause options share one screen id but differ in pause state. */
    static int pageKey(int inRun, int screen, int pauseState) {
        return ((inRun != 0 ? 1 : 0) << 24)
                | ((screen & 0xFFF) << 12)
                | (pauseState & 0xFFF);
    }

    static int nearestRow(float[] rows, float gy, float reach) {
        if (rows == null) return -1;
        int best = -1;
        float bestDist = 0f;
        for (int i = 0; i < rows.length; i++) {
            float d = Math.abs(gy - rows[i]);
            if (d <= reach && (best < 0 || d < bestDist)) {
                best = i;
                bestDist = d;
            }
        }
        return best;
    }

    /** Row index from a scrolled list: round((gy - top - scroll) / pitch). */
    static int rowFromScroll(float gy, int scroll, float top, float pitch) {
        if (pitch <= 0f) return -1;
        return (int) Math.floor((gy - top - (float) scroll) / pitch + 0.5f);
    }

    /**
     * Pause paper tap geometry (§3.5) for pause state 1 (pause paper) and
     * state 2 (pause options). Returns an action encoded as
     * {MENU_NONE}, {MENU_KEY, logicalKey}, {MENU_CONFIRM},
     * {MENU_WALK, targetRow, confirmOnArrive}. Pause state is a gated
     * 1.9.7.20.J514 field: when CAP_PAUSE is clear the documented reference
     * fallback confirm() is returned. With CAP_PAUSE set, states other than
     * 1/2 send Escape.
     */
    static int[] pauseTap(int[] state, float gx, float gy, float scaleCss) {
        if (!pauseCapsAvailable(state)) return new int[]{MENU_CONFIRM};
        int ps = pauseState(state);
        if (ps == 1) {
            if (gx < 140f || gx >= 365f || gy < 150f) return new int[]{MENU_KEY, KEY_ESC};
            if (gx < 165f || gx >= 340f) return new int[]{MENU_NONE};
            int row = nearestRow(PAUSE_ROWS, gy, PAUSE_REACH);
            if (row < 0) return new int[]{MENU_NONE};
            int cursor = pauseCursor(state);
            if (cursor < 0) return new int[]{MENU_NONE};
            float scale = scaleCss > 0f ? scaleCss : 1f;
            if (!rowTapConfirms(row, cursor, PAUSE_PITCH * scale))
                return new int[]{MENU_WALK, row, 0};
            if (row == cursor) return new int[]{MENU_CONFIRM};
            return new int[]{MENU_WALK, row, 1};
        }
        if (ps == 2) {
            if (gx < 105f || gx >= 380f) return new int[]{MENU_KEY, KEY_ESC};
            if (gx < 135f || gx >= 350f) return new int[]{MENU_NONE};
            int scroll = pauseOptionsScroll(state);
            int row = rowFromScroll(gy, scroll, PAUSE_OPTIONS_TOP, PAUSE_OPTIONS_PITCH);
            if (row < 0) return new int[]{MENU_NONE};
            int cursor = pauseOptionsCursor(state);
            if (cursor < 0) return new int[]{MENU_NONE};
            if (row != cursor) return new int[]{MENU_WALK, row, 0};
            if (row == 0) return new int[]{MENU_CONFIRM};
            return new int[]{MENU_KEY, gx < 262f ? KEY_LEFT : KEY_RIGHT};
        }
        return new int[]{MENU_KEY, KEY_ESC};
    }

    /** Options list scroll = (menu viewY, or -1080 when unreadable) + 1080. */
    static int optionsScroll(int[] state) {
        if (!menuCapsAvailable(state)) return 0;
        return menuViewY(state) + 1080;
    }

    /** File-select tap target: 0..2 file columns, 3 EDIT FILE strip, -1 none. */
    static int saveTarget(float gx, float gy) {
        if (inside(gx, gy, 110f, 222f, 250f, 46f)) return 3;
        if (gy < 25f || gy >= 215f) return -1;
        if (gx >= 35f && gx < 160f) return 0;
        if (gx >= 175f && gx < 305f) return 1;
        if (gx >= 318f && gx < 445f) return 2;
        return -1;
    }

    /** Difficulty row 0..3 from y (rows start 136 px, 21 px pitch). */
    static int charDifficultyTarget(float gy) {
        int row = rowFromScroll(gy, 0, CHAR_DIFF_TOP, CHAR_DIFF_PITCH);
        if (row < 0) return 0;
        return row > CHAR_DIFF_MAX ? CHAR_DIFF_MAX : row;
    }

    /**
     * Per-screen menu routing (§3.5), returning an action encoded as
     * {MENU_NONE}, {MENU_KEY, logicalKey}, {MENU_CONFIRM},
     * {MENU_WALK, target, confirmOnArrive} (vertical),
     * {MENU_WALK, target, confirmOnArrive, WALK_SAVES}, or {MENU_KEYBOARD}.
     * Cursor/scroll reads stay behind CAP_MENU: when clear, cursor-dependent
     * row/column taps fall back to generic confirm (swipes still move the
     * cursor) except the EDIT FILE strip and difficulty column, which do
     * nothing. A gated/invalid cursor fails closed to MENU_NONE.
     */
    static int[] menuTap(int[] state, int screen, float gx, float gy, float scaleCss) {
        float scale = scaleCss > 0f ? scaleCss : 1f;
        boolean caps = menuCapsAvailable(state);
        switch (screen) {
            case SCREEN_TITLE:
                return new int[]{MENU_CONFIRM};
            case SCREEN_SAVES: {
                if (inside(gx, gy, 0f, 200f, 76f, 70f))
                    return new int[]{MENU_KEY, KEY_ESC};
                if (inside(gx, gy, 392f, 192f, 88f, 78f))
                    return new int[]{MENU_CONFIRM};
                int target = saveTarget(gx, gy);
                if (target < 0) return new int[]{MENU_NONE};
                if (!caps)
                    return new int[]{target == 3 ? MENU_NONE : MENU_CONFIRM};
                int cursor = menuSaveCursor(state);
                if (cursor < 0) return new int[]{MENU_NONE};
                if (cursor == target) return new int[]{MENU_CONFIRM};
                return new int[]{MENU_WALK, target, 1, WALK_SAVES};
            }
            case SCREEN_GAME: {
                /* MODS paper precedence: checked before row walking. */
                if (inside(gx, gy, 330f, 150f, 135f, 60f))
                    return new int[]{MENU_KEY, KEY_TAB};
                if (!inside(gx, gy, 120f, 40f, 225f, 175f))
                    return new int[]{MENU_NONE};
                int row = nearestRow(MAIN_ROWS, gy, MAIN_REACH);
                if (row < 0) return new int[]{MENU_NONE};
                if (!caps) return new int[]{MENU_CONFIRM};
                int cursor = menuGameCursor(state);
                if (cursor < 0) return new int[]{MENU_NONE};
                if (row == cursor) return new int[]{MENU_CONFIRM};
                boolean confirm = rowTapConfirms(row, cursor, MAIN_PITCH * scale);
                return new int[]{MENU_WALK, row, confirm ? 1 : 0};
            }
            case SCREEN_OPTIONS: {
                if (gx < 120f || gx >= 365f) return new int[]{MENU_NONE};
                int row = rowFromScroll(gy, optionsScroll(state),
                        OPTIONS_TOP, OPTIONS_PITCH);
                if (row < 0 || row > OPTIONS_MAX_ROW) return new int[]{MENU_NONE};
                if (!caps) return new int[]{MENU_CONFIRM};
                int cursor = menuOptionsCursor(state);
                if (cursor < 0) return new int[]{MENU_NONE};
                if (row != cursor) return new int[]{MENU_WALK, row, 0};
                if (row == 0) return new int[]{MENU_CONFIRM};
                return new int[]{MENU_KEY, gx < OPTIONS_THRESHOLD ? KEY_LEFT : KEY_RIGHT};
            }
            case SCREEN_MODS: {
                /* Tab paper precedence: checked before the list paper. */
                if (gx >= 270f && gx < 415f && gy < 80f)
                    return new int[]{MENU_KEY, KEY_TAB};
                if (inside(gx, gy, 70f, 20f, 250f, 220f))
                    return new int[]{MENU_CONFIRM};
                return new int[]{MENU_NONE};
            }
            case SCREEN_CHARACTER: {
                if (caps && charSeedEntry(state) != 0) {
                    if (gx >= 140f && gx < 320f && gy < 140f)
                        return new int[]{MENU_KEYBOARD};
                    return new int[]{MENU_KEY, KEY_ESC};
                }
                if (inside(gx, gy, 340f, 30f, 135f, 75f))
                    return new int[]{MENU_KEY, KEY_TAB};
                if (inside(gx, gy, 350f, 112f, 130f, 88f)) {
                    if (!caps) return new int[]{MENU_NONE};
                    int target = charDifficultyTarget(gy);
                    int cursor = charDifficulty(state);
                    if (cursor < 0 || cursor == target) return new int[]{MENU_NONE};
                    return new int[]{MENU_WALK, target, 0};
                }
                if (gx < 120f && gy >= 205f) return new int[]{MENU_KEY, KEY_ESC};
                if (inside(gx, gy, 205f, 60f, 70f, 115f))
                    return new int[]{MENU_CONFIRM};
                if (inside(gx, gy, 120f, 40f, 85f, 160f))
                    return new int[]{MENU_KEY, KEY_LEFT};
                if (inside(gx, gy, 275f, 40f, 75f, 160f))
                    return new int[]{MENU_KEY, KEY_RIGHT};
                return new int[]{MENU_NONE};
            }
            default:
                return new int[]{MENU_CONFIRM};
        }
    }

    /* ---- Steam Cloud menu geometry/state helpers ---- */

    static int cloudStatusGet(int[] status, int index) {
        if (status == null || index < 0 || index >= CLOUD_STATUS_LEN
                || index >= status.length) return 0;
        return status[index];
    }

    static float[] cloudChipRect() {
        return new float[]{CLOUD_CHIP_X, CLOUD_CHIP_Y, CLOUD_CHIP_W, CLOUD_CHIP_H};
    }

    static boolean cloudChipVisible(int inRun) {
        return inRun == 0;
    }

    static boolean cloudChipHit(float gx, float gy, int inRun) {
        if (!cloudChipVisible(inRun)) return false;
        return inside(gx, gy, CLOUD_CHIP_X - CLOUD_HIT_PAD, CLOUD_CHIP_Y - CLOUD_HIT_PAD,
                CLOUD_CHIP_W + 2f * CLOUD_HIT_PAD, CLOUD_CHIP_H + 2f * CLOUD_HIT_PAD);
    }

    static float[] cloudPanelRect() {
        return new float[]{CLOUD_PANEL_X, CLOUD_PANEL_Y, CLOUD_PANEL_W, CLOUD_PANEL_H};
    }

    static float[] cloudRowRect(int row) {
        if (row < 0 || row >= CLOUD_ROWS) return new float[]{0f, 0f, 0f, 0f};
        return new float[]{CLOUD_ROW_X, CLOUD_ROW_TOP + row * CLOUD_ROW_H,
                CLOUD_ROW_W, CLOUD_ROW_H};
    }

    /** Row hit box: 4 px horizontal padding; vertical bands stay inside the
     * 26 px row pitch so adjacent hit boxes never overlap (row 0 starts at 46
     * and the Close row ends at the panel bottom 228). */
    static float[] cloudRowHit(int row) {
        if (row < 0 || row >= CLOUD_ROWS) return new float[]{0f, 0f, 0f, 0f};
        return new float[]{CLOUD_ROW_X - CLOUD_HIT_PAD,
                CLOUD_ROW_TOP + row * CLOUD_ROW_H,
                CLOUD_ROW_W + 2f * CLOUD_HIT_PAD, CLOUD_ROW_H};
    }

    static int cloudRowAt(float gx, float gy) {
        if (!inside(gx, gy, CLOUD_PANEL_X, CLOUD_PANEL_Y, CLOUD_PANEL_W, CLOUD_PANEL_H))
            return -1;
        for (int row = 0; row < CLOUD_ROWS; row++) {
            float[] r = cloudRowHit(row);
            if (inside(gx, gy, r[0], r[1], r[2], r[3])) return row;
        }
        return -1;
    }

    static float[] cloudPromptRect() {
        return new float[]{CLOUD_PROMPT_X, CLOUD_PROMPT_Y, CLOUD_PROMPT_W, CLOUD_PROMPT_H};
    }

    static float[] cloudPromptOptionRect(int choice) {
        if (choice < 0 || choice >= CLOUD_PROMPT_CHOICES) return new float[]{0f, 0f, 0f, 0f};
        return new float[]{CLOUD_PROMPT_OPT_X,
                CLOUD_PROMPT_OPT_TOP + choice * CLOUD_PROMPT_OPT_H,
                CLOUD_PROMPT_OPT_W, CLOUD_PROMPT_OPT_H};
    }

    static int cloudPromptOptionAt(float gx, float gy) {
        if (!inside(gx, gy, CLOUD_PROMPT_X, CLOUD_PROMPT_Y, CLOUD_PROMPT_W, CLOUD_PROMPT_H))
            return -1;
        for (int i = 0; i < CLOUD_PROMPT_CHOICES; i++) {
            float[] r = cloudPromptOptionRect(i);
            if (inside(gx, gy, r[0] - CLOUD_HIT_PAD, r[1],
                    r[2] + 2f * CLOUD_HIT_PAD, r[3])) return i;
        }
        return -1;
    }

    static int cloudPromptResolveChoice(int uiChoice) {
        if (uiChoice == CLOUD_PROMPT_KEEP_PHONE) return CLOUD_CHOICE_KEEP_LOCAL;
        if (uiChoice == CLOUD_PROMPT_KEEP_STEAM) return CLOUD_CHOICE_KEEP_REMOTE;
        return CLOUD_CHOICE_CANCEL;
    }

    static boolean cloudSelectOpens(long holdMs, int inRun) {
        return inRun == 0 && holdMs >= CLOUD_SELECT_HOLD_MS;
    }

    static int cloudStickFocusDir(float y) {
        if (y <= -CLOUD_STICK_THRESHOLD) return -1;
        if (y >= CLOUD_STICK_THRESHOLD) return 1;
        return 0;
    }

    static int cloudStickAdjustDir(float x) {
        if (x <= -CLOUD_STICK_THRESHOLD) return -1;
        if (x >= CLOUD_STICK_THRESHOLD) return 1;
        return 0;
    }

    static boolean cloudSyncEnabled(int[] status) {
        return (cloudStatusGet(status, CL_FLAGS) & CL_FLAG_SYNC) != 0;
    }

    static boolean cloudPullPushEnabled(int[] status) {
        int f = cloudStatusGet(status, CL_FLAGS);
        if ((f & CL_FLAG_SYNC) == 0) return false;
        if ((f & CL_FLAG_ENV_OFF) != 0) return false;
        if ((f & CL_FLAG_AUTH_PRESENT) == 0) return false;
        if ((f & CL_FLAG_AUTH_VALID) == 0) return false;
        if ((f & CL_FLAG_IN_RUN) != 0) return false;
        if ((f & CL_FLAG_BUSY) != 0) return false;
        return true;
    }

    static boolean cloudRowEnabled(int row, int[] status) {
        switch (row) {
            case CLOUD_ROW_SYNC:
            case CLOUD_ROW_POLICY:
            case CLOUD_ROW_CLOSE:
                return true;
            case CLOUD_ROW_PULL:
            case CLOUD_ROW_PUSH:
                return cloudPullPushEnabled(status);
            default:
                return false;
        }
    }

    static int cloudNextPolicy(int policy, int dir) {
        int p = (policy == CLOUD_POLICY_KEEP_LOCAL || policy == CLOUD_POLICY_KEEP_REMOTE)
                ? policy : CLOUD_POLICY_ASK;
        int step = dir < 0 ? -1 : 1;
        int next = p + step;
        if (next < 0) next += 3;
        if (next > 2) next -= 3;
        return next;
    }

    static String cloudGateReason(int[] status) {
        int f = cloudStatusGet(status, CL_FLAGS);
        if ((f & CL_FLAG_ENV_OFF) != 0) return "env disabled";
        if ((f & CL_FLAG_IN_RUN) != 0) return "in run";
        if ((f & CL_FLAG_BUSY) != 0) return "busy";
        if ((f & CL_FLAG_SYNC) == 0) return "sync off";
        if ((f & CL_FLAG_AUTH_PRESENT) == 0) return "no token";
        if ((f & CL_FLAG_AUTH_VALID) == 0) return "token invalid";
        return "";
    }

    static String cloudSyncText(int[] status) {
        return cloudSyncEnabled(status) ? "Sync: ON" : "Sync: OFF";
    }

    static String cloudPolicyText(int policy) {
        switch (policy) {
            case CLOUD_POLICY_KEEP_LOCAL: return "On conflict: Keep phone";
            case CLOUD_POLICY_KEEP_REMOTE: return "On conflict: Keep Steam";
            default: return "On conflict: Ask";
        }
    }

    /** Presence-only wording; never a value, path, or identity string. */
    static String cloudTokenText(int flags) {
        if ((flags & (CL_FLAG_AUTH_PRESENT | CL_FLAG_AUTH_VALID))
                == (CL_FLAG_AUTH_PRESENT | CL_FLAG_AUTH_VALID)) return "Token: present";
        if ((flags & CL_FLAG_AUTH_PRESENT) != 0) return "Token: invalid";
        return "Token: not installed";
    }

    static String cloudErrorCategory(int error) {
        switch (error) {
            case CLOUD_ERRCAT_NONE: return "none";
            case CLOUD_ERRCAT_OFFLINE: return "offline";
            case CLOUD_ERRCAT_TIMEOUT: return "timeout";
            case CLOUD_ERRCAT_NO_TOKEN: return "no_token";
            case CLOUD_ERRCAT_TOKEN_INVALID: return "token_invalid";
            case CLOUD_ERRCAT_SYNC_DISABLED: return "sync_disabled";
            case CLOUD_ERRCAT_ENV_DISABLED: return "env_disabled";
            case CLOUD_ERRCAT_IN_RUN: return "in_run";
            case CLOUD_ERRCAT_CONFLICT: return "conflict";
            case CLOUD_ERRCAT_PARTIAL_FAILURE: return "partial_failure";
            case CLOUD_ERRCAT_STATE_CORRUPT: return "state_corrupt";
            case CLOUD_ERRCAT_SAVE_INVALID: return "save_invalid";
            case CLOUD_ERRCAT_VERSION_MISMATCH: return "version_mismatch";
            default: return "unknown";
        }
    }

    static String cloudResultCategory(int live, int lastStatus, int lastError) {
        if (live == CLOUD_LIVE_RUNNING) return "running";
        if (live == CLOUD_LIVE_CONFLICT) return "conflict";
        String s;
        switch (lastStatus) {
            case CLOUD_ST_NEVER: return "never";
            case CLOUD_ST_SYNCED: s = "synced"; break;
            case CLOUD_ST_PARTIAL: s = "partial"; break;
            case CLOUD_ST_CONFLICT: s = "conflict"; break;
            case CLOUD_ST_DEFERRED: s = "deferred"; break;
            case CLOUD_ST_DISABLED: s = "disabled"; break;
            case CLOUD_ST_FAILED: s = "failed"; break;
            default: return "failed";
        }
        if (lastError == CLOUD_ERRCAT_NONE || lastStatus == CLOUD_ST_SYNCED) return s;
        return s + "/" + cloudErrorCategory(lastError);
    }

    static int cloudClampCount(int v) {
        if (v < 0) return 0;
        return v > 9999 ? 9999 : v;
    }

    static String cloudStatusSummary(int[] status, String timeText) {
        int live = cloudStatusGet(status, CL_LIVE);
        int last = cloudStatusGet(status, CL_LAST_STATUS);
        int err = cloudStatusGet(status, CL_LAST_ERROR);
        int epoch = cloudStatusGet(status, CL_LAST_EPOCH);
        int pulled = cloudClampCount(cloudStatusGet(status, CL_LAST_PULLED));
        int pushed = cloudClampCount(cloudStatusGet(status, CL_LAST_PUSHED));
        int backups = cloudClampCount(cloudStatusGet(status, CL_LAST_BACKUPS));
        StringBuilder sb = new StringBuilder("Last: ");
        sb.append(cloudResultCategory(live, last, err));
        if (epoch > 0 && timeText != null && timeText.length() > 0) {
            sb.append(", ").append(timeText);
        }
        sb.append(", pulled ").append(pulled);
        sb.append(", pushed ").append(pushed);
        sb.append(", backups ").append(backups);
        return sb.toString();
    }

    static String cloudRowText(int row, int[] status, String timeText) {
        switch (row) {
            case CLOUD_ROW_SYNC: return cloudSyncText(status);
            case CLOUD_ROW_PULL: return "Pull now";
            case CLOUD_ROW_PUSH: return "Push now";
            case CLOUD_ROW_POLICY: return cloudPolicyText(cloudStatusGet(status, CL_POLICY));
            case CLOUD_ROW_TOKEN: return cloudTokenText(cloudStatusGet(status, CL_FLAGS));
            case CLOUD_ROW_LAST: return cloudStatusSummary(status, timeText);
            case CLOUD_ROW_CLOSE: return "Close";
            default: return "";
        }
    }

    static String cloudFormatEpoch(long epoch) {
        if (epoch <= 0L) return "";
        return new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US)
                .format(new Date(epoch * 1000L));
    }

    static int[] cloudRowAction(int row, int[] status) {
        switch (row) {
            case CLOUD_ROW_SYNC:
                return new int[]{CLOUD_ACT_SET_ENABLED, cloudSyncEnabled(status) ? 0 : 1};
            case CLOUD_ROW_PULL:
                if (cloudPullPushEnabled(status)) return new int[]{CLOUD_ACT_PULL};
                return new int[]{CLOUD_ACT_NONE};
            case CLOUD_ROW_PUSH:
                if (cloudPullPushEnabled(status)) return new int[]{CLOUD_ACT_PUSH};
                return new int[]{CLOUD_ACT_NONE};
            case CLOUD_ROW_POLICY:
                return new int[]{CLOUD_ACT_SET_POLICY,
                        cloudNextPolicy(cloudStatusGet(status, CL_POLICY), 1)};
            case CLOUD_ROW_CLOSE:
                return new int[]{CLOUD_ACT_CLOSE};
            default:
                return new int[]{CLOUD_ACT_NONE};
        }
    }

    /** Focus/modal state machine for the Steam Cloud panel (pure Java). */
    static final class CloudMenu {
        boolean open;
        int focus = CLOUD_ROW_SYNC;
        int promptId;
        int promptChoice = CLOUD_PROMPT_CANCEL;
        int promptLocal;
        int promptRemote;
        int lastResolvedPromptId;

        boolean modal() { return open && promptId > 0; }

        void open() {
            open = true;
            focus = CLOUD_ROW_SYNC;
        }

        void syncPrompt(int[] status) {
            if (!open) { promptId = 0; return; }
            int id = cloudStatusGet(status, CL_PROMPT_ID);
            if (id <= 0) {
                promptId = 0;
                lastResolvedPromptId = 0;
                return;
            }
            if (id == lastResolvedPromptId) return;
            if (id != promptId) {
                promptId = id;
                promptChoice = CLOUD_PROMPT_CANCEL;
                promptLocal = cloudStatusGet(status, CL_PROMPT_LOCAL_MTIME);
                promptRemote = cloudStatusGet(status, CL_PROMPT_REMOTE_MTIME);
            }
        }

        void ensureFocus(int[] status) {
            if (cloudRowEnabled(focus, status)) return;
            for (int step = 0; step < CLOUD_ROWS; step++) {
                int row = (focus + step) % CLOUD_ROWS;
                if (cloudRowEnabled(row, status)) { focus = row; return; }
            }
            focus = CLOUD_ROW_SYNC;
        }

        int moveFocus(int dir, int[] status) {
            if (!open || modal()) return focus;
            int step = dir < 0 ? -1 : 1;
            for (int n = 1; n <= CLOUD_ROWS; n++) {
                int row = focus + step * n;
                while (row < 0) row += CLOUD_ROWS;
                while (row >= CLOUD_ROWS) row -= CLOUD_ROWS;
                if (cloudRowEnabled(row, status)) { focus = row; return focus; }
            }
            return focus;
        }

        int[] activateRow(int row, int[] status) {
            if (!open || modal()) return new int[]{CLOUD_ACT_NONE};
            if (row < 0 || row >= CLOUD_ROWS) return new int[]{CLOUD_ACT_NONE};
            if (!cloudRowEnabled(row, status)) return new int[]{CLOUD_ACT_NONE};
            focus = row;
            if (row == CLOUD_ROW_CLOSE) {
                open = false;
                focus = CLOUD_ROW_SYNC;
                return new int[]{CLOUD_ACT_CLOSE};
            }
            return cloudRowAction(row, status);
        }

        int[] adjustFocused(int dir, int[] status) {
            if (!open || modal()) return new int[]{CLOUD_ACT_NONE};
            ensureFocus(status);
            if (!cloudRowEnabled(focus, status)) return new int[]{CLOUD_ACT_NONE};
            if (focus == CLOUD_ROW_SYNC) return cloudRowAction(focus, status);
            if (focus == CLOUD_ROW_POLICY) {
                int p = cloudStatusGet(status, CL_POLICY);
                return new int[]{CLOUD_ACT_SET_POLICY, cloudNextPolicy(p, dir)};
            }
            return new int[]{CLOUD_ACT_NONE};
        }

        int[] tap(float gx, float gy, int[] status) {
            if (!open) return new int[]{CLOUD_ACT_NONE};
            if (modal()) {
                int opt = cloudPromptOptionAt(gx, gy);
                if (opt < 0) return new int[]{CLOUD_ACT_NONE};
                promptChoice = opt;
                if (opt == CLOUD_PROMPT_CANCEL) return promptCancel();
                return promptConfirm();
            }
            int row = cloudRowAt(gx, gy);
            if (row < 0) return new int[]{CLOUD_ACT_NONE};
            return activateRow(row, status);
        }

        int promptMove(int dir) {
            if (!modal()) return promptChoice;
            int step = dir < 0 ? -1 : 1;
            promptChoice = (promptChoice + step + CLOUD_PROMPT_CHOICES) % CLOUD_PROMPT_CHOICES;
            return promptChoice;
        }

        int[] promptConfirm() {
            if (!modal()) return new int[]{CLOUD_ACT_NONE};
            int id = promptId;
            int choice = cloudPromptResolveChoice(promptChoice);
            lastResolvedPromptId = id;
            promptId = 0;
            return new int[]{CLOUD_ACT_RESOLVE, id, choice};
        }

        int[] promptCancel() {
            if (!modal()) return new int[]{CLOUD_ACT_NONE};
            int id = promptId;
            lastResolvedPromptId = id;
            promptId = 0;
            return new int[]{CLOUD_ACT_RESOLVE, id, CLOUD_CHOICE_CANCEL};
        }

        int[] forceClose() {
            int[] act = modal() ? promptCancel() : new int[]{CLOUD_ACT_NONE};
            open = false;
            focus = CLOUD_ROW_SYNC;
            promptId = 0;
            promptChoice = CLOUD_PROMPT_CANCEL;
            return act;
        }

        String dump() {
            return (open ? "1" : "0") + "|" + focus + "|" + promptId + "|" + promptChoice
                    + "|" + lastResolvedPromptId + "|" + promptLocal + "|" + promptRemote;
        }
    }

    /**
     * Frame-stepped row walker (§3.2): sends the movement key toward target,
     * retries every WALK_RETRY_FRAMES while the game cursor stays unchanged,
     * stops after WALK_LIMIT presses, and aborts when the next key would be
     * the opposite of the last key (the cursor skipped the target, e.g. a
     * disabled row) so the walker stops where the game put the cursor.
     */
    static final class MenuWalk {
        final int target;
        final int mode;
        int lastKey;
        int presses;
        int lastCursor = -1;
        int waitFrame;
        boolean done;
        boolean aborted;

        MenuWalk(int target, boolean vertical) {
            this(target, vertical ? WALK_VERTICAL : WALK_HORIZONTAL);
        }

        MenuWalk(int target, int mode) {
            this.target = target;
            this.mode = mode;
        }

        int step(int cursor, int frame) {
            if (done || aborted) return 0;
            if (cursor < 0 || target < 0) {
                aborted = true;
                return 0;
            }
            if (cursor == target) {
                done = true;
                return 0;
            }
            if (presses >= WALK_LIMIT) {
                aborted = true;
                return 0;
            }
            if (lastKey != 0 && cursor == lastCursor && frame < waitFrame) return 0;
            int next = walkKeyForMode(mode, cursor, target);
            if (next == 0 || (lastKey != 0 && walkOpposite(lastKey, next))) {
                aborted = true;
                return 0;
            }
            lastKey = next;
            lastCursor = cursor;
            presses++;
            waitFrame = frame + WALK_RETRY_FRAMES;
            return next;
        }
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

/** Minimal JSON reader for the local HUD manifest (Android-free, testable). */
final class HudJson {
    private final String s;
    private int i;

    private HudJson(String s) { this.s = s; }

    static Object parse(String text) {
        if (text == null) return null;
        HudJson p = new HudJson(text);
        try {
            p.ws();
            Object v = p.value(0);
            p.ws();
            if (p.i != text.length()) return null;
            return v;
        } catch (RuntimeException e) {
            return null;
        }
    }

    private void ws() {
        while (i < s.length()) {
            char c = s.charAt(i);
            if (c == ' ' || c == '\t' || c == '\n' || c == '\r') i++;
            else break;
        }
    }

    private void expect(String lit) {
        if (!s.startsWith(lit, i)) throw new RuntimeException("bad literal");
        i += lit.length();
    }

    private Object value(int depth) {
        if (depth > 64) throw new RuntimeException("too deep");
        ws();
        if (i >= s.length()) throw new RuntimeException("eof");
        char c = s.charAt(i);
        if (c == '{') return obj(depth + 1);
        if (c == '[') return arr(depth + 1);
        if (c == '"') return str();
        if (c == 't') { expect("true"); return Boolean.TRUE; }
        if (c == 'f') { expect("false"); return Boolean.FALSE; }
        if (c == 'n') { expect("null"); return null; }
        return num();
    }

    private Map<String, Object> obj(int depth) {
        i++;
        Map<String, Object> m = new LinkedHashMap<String, Object>();
        ws();
        if (i < s.length() && s.charAt(i) == '}') { i++; return m; }
        while (true) {
            ws();
            if (i >= s.length() || s.charAt(i) != '"') throw new RuntimeException("key");
            String k = str();
            ws();
            if (i >= s.length() || s.charAt(i) != ':') throw new RuntimeException("colon");
            i++;
            m.put(k, value(depth));
            ws();
            if (i >= s.length()) throw new RuntimeException("eof");
            char c = s.charAt(i++);
            if (c == '}') break;
            if (c != ',') throw new RuntimeException("comma");
        }
        return m;
    }

    private List<Object> arr(int depth) {
        i++;
        List<Object> out = new ArrayList<Object>();
        ws();
        if (i < s.length() && s.charAt(i) == ']') { i++; return out; }
        while (true) {
            out.add(value(depth));
            ws();
            if (i >= s.length()) throw new RuntimeException("eof");
            char c = s.charAt(i++);
            if (c == ']') break;
            if (c != ',') throw new RuntimeException("comma");
        }
        return out;
    }

    private String str() {
        if (i >= s.length() || s.charAt(i) != '"') throw new RuntimeException("str");
        i++;
        StringBuilder sb = new StringBuilder();
        while (i < s.length()) {
            char c = s.charAt(i++);
            if (c == '"') return sb.toString();
            if (c != '\\') { sb.append(c); continue; }
            if (i >= s.length()) throw new RuntimeException("esc");
            char e = s.charAt(i++);
            if (e == '"' || e == '\\' || e == '/') sb.append(e);
            else if (e == 'b') sb.append('\b');
            else if (e == 'f') sb.append('\f');
            else if (e == 'n') sb.append('\n');
            else if (e == 'r') sb.append('\r');
            else if (e == 't') sb.append('\t');
            else if (e == 'u') {
                if (i + 4 > s.length()) throw new RuntimeException("unicode");
                int v = Integer.parseInt(s.substring(i, i + 4), 16);
                sb.append((char) v);
                i += 4;
            } else throw new RuntimeException("esc");
        }
        throw new RuntimeException("unterminated");
    }

    private Object num() {
        int start = i;
        while (i < s.length()) {
            char c = s.charAt(i);
            if ((c >= '0' && c <= '9') || c == '-' || c == '+' || c == '.' || c == 'e' || c == 'E') i++;
            else break;
        }
        if (i == start) throw new RuntimeException("num");
        String tok = s.substring(start, i);
        try {
            if (tok.indexOf('.') >= 0 || tok.indexOf('e') >= 0 || tok.indexOf('E') >= 0)
                return Double.valueOf(tok);
            return Long.valueOf(tok);
        } catch (NumberFormatException ex) {
            throw new RuntimeException("num");
        }
    }
}

/** Parsed isaac-touch-hud-2 manifest (pure Java; no Android types). */
final class HudManifest {
    static final String FORMAT = "isaac-touch-hud-2";

    String activesSheet;
    int activeCell = 32;
    final Map<String, int[]> activeAt = new HashMap<String, int[]>();
    final Map<String, Integer> activeMax = new HashMap<String, Integer>();

    String pocketSheet;
    final Map<String, int[]> pocketCards = new HashMap<String, int[]>();
    final Map<String, int[]> pocketPills = new HashMap<String, int[]>();

    String frontsSheet;
    final Map<String, int[]> frontsCards = new HashMap<String, int[]>();

    String bombsSheet;
    int[] bombCell;
    int[] goldenBombCell;

    String marksSheet;
    int[] pauseCell;
    int[] twinCell;
    int[] backCell;

    String chargeSheet;
    int[] chargeSize;
    int[] chargePivot;
    int[] chargeEmpty;
    int[] chargeFull;
    final Map<String, int[]> chargeOverlays = new HashMap<String, int[]>();

    String fontFnt;
    String fontPng;

    int[] activeAt(String id) { return activeAt.get(id); }
    int activeMax(String id) {
        Integer v = activeMax.get(id);
        return v == null ? 0 : v.intValue();
    }
    int[] chargeOverlay(int max) { return chargeOverlays.get(Integer.toString(max)); }

    @SuppressWarnings("unchecked")
    static HudManifest parse(String json) {
        Object rootObj = HudJson.parse(json);
        if (!(rootObj instanceof Map)) return null;
        Map<String, Object> root = (Map<String, Object>) rootObj;
        if (!FORMAT.equals(root.get("format"))) return null;
        try {
            HudManifest m = new HudManifest();
            Map<String, Object> actives = asMap(root.get("actives"));
            if (actives == null) return null;
            m.activesSheet = asString(actives.get("sheet"));
            int cell = intOr(actives.get("cell"), -1);
            if (m.activesSheet == null || cell <= 0) return null;
            m.activeCell = cell;
            Map<String, Object> items = asMap(actives.get("items"));
            if (items == null || items.isEmpty()) return null;
            for (Map.Entry<String, Object> e : items.entrySet()) {
                Map<String, Object> item = asMap(e.getValue());
                if (item == null) return null;
                int[] at = asInts(item.get("at"), 2);
                if (at == null) return null;
                m.activeAt.put(e.getKey(), at);
                m.activeMax.put(e.getKey(), Integer.valueOf(intOr(item.get("max"), 0)));
            }

            Map<String, Object> pocket = asMap(root.get("pocket"));
            if (pocket == null) return null;
            m.pocketSheet = asString(pocket.get("sheet"));
            if (m.pocketSheet == null) return null;
            Map<String, Object> cards = asMap(pocket.get("cards"));
            Map<String, Object> pills = asMap(pocket.get("pills"));
            Map<String, Object> fronts = asMap(pocket.get("fronts"));
            if (cards == null || pills == null || fronts == null) return null;
            if (cards.isEmpty() || pills.isEmpty()) return null;
            if (!fillFrames(cards, m.pocketCards)) return null;
            if (!fillFrames(pills, m.pocketPills)) return null;
            m.frontsSheet = asString(fronts.get("sheet"));
            Map<String, Object> frontCards = asMap(fronts.get("cards"));
            if (m.frontsSheet == null || frontCards == null || frontCards.isEmpty()) return null;
            if (!fillFrames(frontCards, m.frontsCards)) return null;

            Map<String, Object> bombs = asMap(root.get("bombs"));
            if (bombs == null) return null;
            m.bombsSheet = asString(bombs.get("sheet"));
            m.bombCell = asInts(bombs.get("bomb"), 4);
            m.goldenBombCell = asInts(bombs.get("goldenBomb"), 4);
            if (m.bombsSheet == null || m.bombCell == null || m.goldenBombCell == null) return null;

            Map<String, Object> marks = asMap(root.get("marks"));
            if (marks == null) return null;
            m.marksSheet = asString(marks.get("sheet"));
            m.pauseCell = asInts(marks.get("pause"), 4);
            m.twinCell = asInts(marks.get("twin"), 4);
            m.backCell = asInts(marks.get("back"), 4);
            if (m.marksSheet == null || m.pauseCell == null || m.twinCell == null
                    || m.backCell == null) return null;

            Map<String, Object> bar = asMap(root.get("chargebar"));
            if (bar == null) return null;
            m.chargeSheet = asString(bar.get("sheet"));
            m.chargeSize = asInts(bar.get("size"), 2);
            m.chargePivot = asInts(bar.get("pivot"), 2);
            m.chargeEmpty = asInts(bar.get("empty"), 2);
            m.chargeFull = asInts(bar.get("full"), 2);
            Map<String, Object> overlay = asMap(bar.get("overlay"));
            if (m.chargeSheet == null || m.chargeSize == null || m.chargePivot == null
                    || m.chargeEmpty == null || m.chargeFull == null || overlay == null) return null;
            for (Map.Entry<String, Object> e : overlay.entrySet()) {
                int[] overlayCell = asInts(e.getValue(), 2);
                if (overlayCell == null) return null;
                m.chargeOverlays.put(e.getKey(), overlayCell);
            }

            Map<String, Object> font = asMap(root.get("font"));
            if (font == null) return null;
            m.fontFnt = asString(font.get("fnt"));
            m.fontPng = asString(font.get("png"));
            if (m.fontFnt == null || m.fontPng == null) return null;
            return m;
        } catch (RuntimeException e) {
            return null;
        }
    }

    @SuppressWarnings("unchecked")
    private static Map<String, Object> asMap(Object o) {
        if (!(o instanceof Map)) return null;
        return (Map<String, Object>) o;
    }

    private static String asString(Object o) {
        if (!(o instanceof String)) return null;
        String s = (String) o;
        return s.length() == 0 ? null : s;
    }

    private static int intOr(Object o, int def) {
        if (!(o instanceof Number)) return def;
        return ((Number) o).intValue();
    }

    private static int[] asInts(Object o, int minLen) {
        if (!(o instanceof List)) return null;
        List<?> list = (List<?>) o;
        if (list.size() < minLen) return null;
        int[] out = new int[list.size()];
        for (int i = 0; i < out.length; i++) {
            Object v = list.get(i);
            if (!(v instanceof Number)) return null;
            out[i] = ((Number) v).intValue();
        }
        return out;
    }

    private static boolean fillFrames(Map<String, Object> src, Map<String, int[]> dst) {
        for (Map.Entry<String, Object> e : src.entrySet()) {
            int[] frame = asInts(e.getValue(), 4);
            if (frame == null) return false;
            dst.put(e.getKey(), frame);
        }
        return true;
    }
}

/** Runtime loader for files/game/hud-assets (game-derived art, never in APK/git). */
final class HudAssets {
    final HudManifest manifest;
    final Bitmap actives;
    final Bitmap pocket;
    final Bitmap fronts;
    final Bitmap bombs;
    final Bitmap marks;
    final Bitmap chargebar;
    final HudFont font;

    private HudAssets(HudManifest manifest, Bitmap actives, Bitmap pocket, Bitmap fronts,
                      Bitmap bombs, Bitmap marks, Bitmap chargebar, HudFont font) {
        this.manifest = manifest;
        this.actives = actives;
        this.pocket = pocket;
        this.fronts = fronts;
        this.bombs = bombs;
        this.marks = marks;
        this.chargebar = chargebar;
        this.font = font;
    }

    static HudAssets load(Context context) {
        try {
            File files = context.getFilesDir();
            if (files == null) return null;
            File dir = new File(new File(files, "game"), "hud-assets");
            File manifestFile = new File(dir, "hud.json");
            if (!manifestFile.isFile()) return null;
            HudManifest m = HudManifest.parse(readText(manifestFile));
            if (m == null) return null;
            Bitmap actives = decode(new File(dir, m.activesSheet));
            Bitmap pocket = decode(new File(dir, m.pocketSheet));
            Bitmap fronts = decode(new File(dir, m.frontsSheet));
            Bitmap bombs = decode(new File(dir, m.bombsSheet));
            Bitmap marks = decode(new File(dir, m.marksSheet));
            Bitmap chargebar = decode(new File(dir, m.chargeSheet));
            Bitmap fontBmp = decode(new File(dir, m.fontPng));
            if (actives == null || pocket == null || fronts == null || bombs == null
                    || marks == null || chargebar == null || fontBmp == null) return null;
            HudFont font = HudFont.load(new File(dir, m.fontFnt), fontBmp);
            if (font == null) return null;
            return new HudAssets(m, actives, pocket, fronts, bombs, marks, chargebar, font);
        } catch (Exception e) {
            return null;
        }
    }

    private static Bitmap decode(File file) {
        if (file == null || !file.isFile()) return null;
        return BitmapFactory.decodeFile(file.getAbsolutePath());
    }

    private static String readText(File file) throws IOException {
        FileInputStream in = new FileInputStream(file);
        try {
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
            return new String(bo.toByteArray(), "UTF-8");
        } finally {
            in.close();
        }
    }
}

/** BMFont v3 reader for the local HUD pack font files. */
final class HudFont {
    private static final class Glyph {
        int x, y, w, h;
        int xo, yo, xa;
    }

    private final Map<Integer, Glyph> glyphs = new HashMap<Integer, Glyph>();
    private final Map<Long, Integer> kern = new HashMap<Long, Integer>();
    private final Bitmap atlas;
    private int lineHeight;
    private final Paint paint = new Paint();
    private final Rect src = new Rect();
    private final RectF dst = new RectF();

    private HudFont(Bitmap atlas, int lineHeight) {
        this.atlas = atlas;
        this.lineHeight = lineHeight;
        paint.setAntiAlias(false);
        paint.setFilterBitmap(false);
        paint.setDither(false);
    }

    static HudFont load(File fntFile, Bitmap atlas) {
        if (file(fntFile) == null || atlas == null) return null;
        try {
            byte[] b = read(fntFile);
            HudFont font = new HudFont(atlas, 16);
            return font.parse(b) ? font : null;
        } catch (IOException e) {
            return null;
        }
    }

    private static File file(File f) {
        return (f != null && f.isFile()) ? f : null;
    }

    private static byte[] read(File f) throws IOException {
        FileInputStream in = new FileInputStream(f);
        try {
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
            return bo.toByteArray();
        } finally {
            in.close();
        }
    }

    private static int u8(byte[] b, int p) { return b[p] & 0xff; }
    private static int u16(byte[] b, int p) {
        return (b[p] & 0xff) | ((b[p + 1] & 0xff) << 8);
    }
    private static int s16(byte[] b, int p) { return (short) u16(b, p); }
    private static long u32(byte[] b, int p) {
        return (long) (b[p] & 0xff)
                | ((long) (b[p + 1] & 0xff) << 8)
                | ((long) (b[p + 2] & 0xff) << 16)
                | ((long) (b[p + 3] & 0xff) << 24);
    }

    private boolean parse(byte[] b) {
        if (b == null || b.length < 4 || b[0] != 'B' || b[1] != 'M' || b[2] != 'F' || b[3] != 3)
            return false;
        int p = 4;
        while (p + 5 <= b.length) {
            int type = u8(b, p);
            int size = (int) u32(b, p + 1);
            p += 5;
            if (size < 0 || p + size > b.length) return false;
            if (type == 2 && size >= 6) {
                lineHeight = u16(b, p);
            } else if (type == 4) {
                int n = size / 20;
                for (int k = 0; k < n; k++) {
                    int q = p + k * 20;
                    Glyph g = new Glyph();
                    int id = (int) u32(b, q);
                    g.x = u16(b, q + 4);
                    g.y = u16(b, q + 6);
                    g.w = u16(b, q + 8);
                    g.h = u16(b, q + 10);
                    g.xo = s16(b, q + 12);
                    g.yo = s16(b, q + 14);
                    g.xa = s16(b, q + 16);
                    glyphs.put(Integer.valueOf(id), g);
                }
            } else if (type == 5) {
                int n = size / 10;
                for (int k = 0; k < n; k++) {
                    int q = p + k * 10;
                    long a = u32(b, q);
                    long c = u32(b, q + 4);
                    int amount = s16(b, q + 8);
                    kern.put(Long.valueOf((a << 32) | c), Integer.valueOf(amount));
                }
            }
            p += size;
        }
        return !glyphs.isEmpty();
    }

    int lineHeight() { return lineHeight; }

    float measure(String text) {
        float w = 0f;
        int prev = -1;
        for (int i = 0; i < text.length(); i++) {
            int cp = text.charAt(i);
            Glyph g = glyphs.get(Integer.valueOf(cp));
            if (g == null) { w += 4f; prev = -1; continue; }
            if (prev >= 0) {
                Integer k = kern.get(Long.valueOf(((long) prev << 32) | (long) cp));
                if (k != null) w += k.intValue();
            }
            w += g.xa;
            prev = cp;
        }
        return w;
    }

    void draw(Canvas c, String text, float x, float y, float scale, int color) {
        paint.setColorFilter(new PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN));
        float cx = 0f;
        int prev = -1;
        for (int i = 0; i < text.length(); i++) {
            int cp = text.charAt(i);
            Glyph g = glyphs.get(Integer.valueOf(cp));
            if (g == null) { cx += 4f; prev = -1; continue; }
            if (prev >= 0) {
                Integer k = kern.get(Long.valueOf(((long) prev << 32) | (long) cp));
                if (k != null) cx += k.intValue();
            }
            if (g.w > 0 && g.h > 0) {
                src.set(g.x, g.y, g.x + g.w, g.y + g.h);
                dst.set(x + (cx + g.xo) * scale, y + g.yo * scale,
                        x + (cx + g.xo + g.w) * scale, y + (g.yo + g.h) * scale);
                c.drawBitmap(atlas, src, dst, paint);
            }
            cx += g.xa;
            prev = cp;
        }
    }
}
