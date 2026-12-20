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
 * Touch (source 0): floating left stick (move), floating right stick
 * (shoot/aim), buttons A shoot/confirm, B bomb/cancel, X item, Y pill/card,
 * L1 drop, R1 swap, START pause, SELECT back, R restart, CTL ctrl (drop item
 * / Tainted swap). Start+Select quits.
 *
 * The button bits / axes are the XInput layout the game reads in
 * isaac_native_pad_state (same as the SDL2 handheld backend).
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
    private final Paint creditStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint creditFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private IsaacFont creditFont;

    private float creditX, creditY, creditSize, creditScale;
    private int lastMenuScreen = Integer.MIN_VALUE;
    private final Handler creditHandler = new Handler(Looper.getMainLooper());
    private final Runnable creditPoll = new Runnable() {
        @Override
        public void run() {
            int s = NativeBridge.menuScreen();
            if (s != lastMenuScreen) {
                lastMenuScreen = s;
                Log.i("IsaacRecomp", "[credit] menuScreen=" + s);
                invalidate();
            }
            creditHandler.postDelayed(this, 250);
        }
    };
    private float stickR;
    private float lidleX, lidleY, ridleX, ridleY, idleR;

    /* touch state (source 0) */
    private static final int MAXP = 12;
    private final int[] pId = new int[MAXP];
    private final int[] pRole = new int[MAXP];   /* 0 free, 1 left stick, 2 right stick, 3 button */
    private final int[] pBtn = new int[MAXP];
    private int lx, ly, rx, ry;                   /* XInput orientation: Y up positive */
    private boolean leftActive, rightActive;
    private float anchorLX, anchorLY, anchorRX, anchorRY;
    private int pressedBits;
    private boolean quitSent;

    /* gamepad state (source 1) */
    private final java.util.HashMap<Integer, Integer> held = new java.util.HashMap<Integer, Integer>();
    private int padLx, padLy, padRx, padRy, padButtons, padLt, padRt;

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
        idleR = h * 0.105f;
        lidleX = w * 0.13f; lidleY = h * 0.72f;
        ridleX = w * 0.70f; ridleY = h * 0.80f;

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

    private void setBtn(int i, float x, float y, float r) {
        bx[i] = x; by[i] = y; br[i] = r;
    }

    /* ---------------- touch ---------------- */

    private int slotFor(int id) {
        for (int i = 0; i < MAXP; i++) if (pId[i] == id) return i;
        for (int i = 0; i < MAXP; i++) if (pId[i] < 0) { pId[i] = id; pRole[i] = 0; pBtn[i] = 0; return i; }
        return -1;
    }

    private int hitButton(float x, float y) {
        for (int i = 0; i < NB; i++) {
            float dx = x - bx[i], dy = y - by[i];
            if (dx * dx + dy * dy <= (br[i] * 1.25f) * (br[i] * 1.25f)) return i;
        }
        return -1;
    }

    private void pointerDown(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        int b = hitButton(x, y);
        if (b >= 0) {
            pRole[i] = 3;
            pBtn[i] = b;
            if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 1);
            else pressedBits |= bit[b];
        } else if (x < getWidth() * 0.42f && y > getHeight() * 0.30f) {
            pRole[i] = 1;
            leftActive = true;
            anchorLX = x; anchorLY = y;
        } else if (x > getWidth() * 0.45f && y > getHeight() * 0.35f) {
            pRole[i] = 2;
            rightActive = true;
            anchorRX = x; anchorRY = y;
        } else {
            pRole[i] = 0;
        }
    }

    private void pointerMove(int id, float x, float y) {
        int i = slotFor(id);
        if (i < 0) return;
        if (pRole[i] == 1) {
            float dx = clamp((x - anchorLX) / stickR), dy = clamp((y - anchorLY) / stickR);
            lx = (int) (dx * 32767); ly = (int) (-dy * 32767);
        } else if (pRole[i] == 2) {
            float dx = clamp((x - anchorRX) / stickR), dy = clamp((y - anchorRY) / stickR);
            rx = (int) (dx * 32767); ry = (int) (-dy * 32767);
        }
    }

    private void pointerUp(int id) {
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] != id) continue;
            if (pRole[i] == 1) { lx = 0; ly = 0; leftActive = false; }
            else if (pRole[i] == 2) { rx = 0; ry = 0; rightActive = false; }
            else if (pRole[i] == 3) {
                int b = pBtn[i];
                if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 0);
                else pressedBits &= ~bit[b];
            }
            pId[i] = -1; pRole[i] = 0; pBtn[i] = 0;
            return;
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
        for (int i = 0; i < MAXP; i++) {
            if (pId[i] >= 0 && pRole[i] == 3) {
                int b = pBtn[i];
                if (keyCode[b] != 0) NativeBridge.keyEvent(keyCode[b], 0);
            }
            pId[i] = -1; pRole[i] = 0; pBtn[i] = 0;
        }
        lx = ly = rx = ry = 0;
        leftActive = rightActive = false;
        pressedBits = 0;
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

        float lsx = leftActive ? anchorLX : lidleX;
        float lsy = leftActive ? anchorLY : lidleY;
        float rsx = rightActive ? anchorRX : ridleX;
        float rsy = rightActive ? anchorRY : ridleY;
        c.drawCircle(lsx, lsy, idleR, ring);
        c.drawCircle(rsx, rsy, idleR, ring);
        if (leftActive) c.drawCircle(lsx + lx * idleR / 32767f, lsy - ly * idleR / 32767f,
                                      idleR * 0.42f, fill);
        if (rightActive) c.drawCircle(rsx + rx * idleR / 32767f, rsy - ry * idleR / 32767f,
                                       idleR * 0.42f, fill);

        for (int i = 0; i < NB; i++) {
            int mask = (i < 4) ? bit[i] : (i < 6 ? bit[i] : bit[i]);
            boolean pressed = false;
            for (int k = 0; k < MAXP; k++)
                if (pRole[k] == 3 && pBtn[k] == i) pressed = true;
            paintedCircle(c, bx[i], by[i], br[i], pressed, labels[i], r * 0.85f);
        }

        /* Port credit, bottom-left of the picture (like browsing-of-isaac's
         * "ported by xreamm"): on the title screen (MenuManager screen 1)
         * and the main menu paper (screen 3), dark outline first, then white
         * fill. */
        final int menuScreen = NativeBridge.menuScreen();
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

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        creditHandler.post(creditPoll);
    }

    @Override
    protected void onDetachedFromWindow() {
        creditHandler.removeCallbacks(creditPoll);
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
