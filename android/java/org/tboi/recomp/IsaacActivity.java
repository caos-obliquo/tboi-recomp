package org.tboi.recomp;

import android.app.Activity;
import android.content.pm.ActivityInfo;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.FrameLayout;

/**
 * Single activity hosting the recompiled Repentance+:
 *   SurfaceView -> native EGL/GLES3 window (libisaac.so)
 *   ControlsView (on top) -> on-screen sticks/buttons + gamepad/keyboard routing
 *
 * The game runs on its own thread (SurfaceHolder callback starts it once);
 * the game files are looked up by the native side in
 * ExternalFilesDir/game and FilesDir/game:
 *     game/isaac.segs.bin
 *     game/guest/resources/...
 */
public class IsaacActivity extends Activity {
    private static final String PREFS_TOUCH = "isaac_touch";
    private static final String PREF_PAD_VISIBLE = "pad_visible";
    private SurfaceView surfaceView;
    private ControlsView controls;
    private boolean started;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                | WindowManager.LayoutParams.FLAG_FULLSCREEN);

        FrameLayout root = new FrameLayout(this);
        surfaceView = new SurfaceView(this);
        root.addView(surfaceView, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        controls = new ControlsView(this);
        controls.setPadVisible(getSharedPreferences(PREFS_TOUCH, MODE_PRIVATE)
                .getBoolean(PREF_PAD_VISIBLE, false));
        NativeBridge.setCloudConflictListener(new NativeBridge.CloudConflictListener() {
            @Override
            public void onCloudConflict(int promptId, long localMtime, long remoteMtime) {
                controls.onCloudConflictPrompt(promptId, localMtime, remoteMtime);
            }
        });
        root.addView(controls, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        setContentView(root);
        // WindowInsetsController needs the DecorView installed by setContentView.
        hideSystemBars();
        // Cache SteamTls/NativeBridge JNI handles on this Java thread before
        // the game/Steam sync worker starts, so the worker never calls FindClass.
        NativeBridge.steamJniWarmup();

        surfaceView.getHolder().addCallback(new SurfaceHolder.Callback() {
            @Override
            public void surfaceCreated(SurfaceHolder holder) {
                NativeBridge.setSurface(holder.getSurface());
                if (!started) {
                    started = true;
                    final String internal = getFilesDir().getAbsolutePath();
                    java.io.File extf = getExternalFilesDir(null);
                    final String external = extf != null ? extf.getAbsolutePath() : null;
                    Thread t = new Thread(new Runnable() {
                        @Override
                        public void run() {
                            int rc = NativeBridge.start(internal, external);
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    finish();
                                }
                            });
                        }
                    }, "isaac-main");
                    t.start();
                }
            }

            @Override
            public void surfaceChanged(SurfaceHolder holder, int format, int w, int h) {
                NativeBridge.setDrawableSize(w, h);
            }

            @Override
            public void surfaceDestroyed(SurfaceHolder holder) {
                NativeBridge.setSurface(null);
            }
        });
    }

    private void hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController c = getWindow().getInsetsController();
            if (c != null) {
                c.hide(WindowInsets.Type.systemBars());
                c.setSystemBarsBehavior(
                        WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
            }
        } else {
            getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                            | View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) hideSystemBars();
    }

    @Override
    protected void onResume() {
        super.onResume();
        NativeBridge.setCloudConflictListener(new NativeBridge.CloudConflictListener() {
            @Override
            public void onCloudConflict(int promptId, long localMtime, long remoteMtime) {
                controls.onCloudConflictPrompt(promptId, localMtime, remoteMtime);
            }
        });
        NativeBridge.setPaused(0);
    }

    @Override
    protected void onPause() {
        super.onPause();
        NativeBridge.setCloudConflictListener(null);
        NativeBridge.setPaused(1);
        getSharedPreferences(PREFS_TOUCH, MODE_PRIVATE).edit()
                .putBoolean(PREF_PAD_VISIBLE, controls.isPadVisible()).apply();
        controls.releaseAll();
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        if (event.getAction() == KeyEvent.ACTION_DOWN || event.getAction() == KeyEvent.ACTION_UP) {
            if (controls.handleKey(event)) return true;
        }
        return super.dispatchKeyEvent(event);
    }

    @Override
    public boolean dispatchGenericMotionEvent(MotionEvent event) {
        if (controls.handleMotion(event)) return true;
        return super.dispatchGenericMotionEvent(event);
    }
}
