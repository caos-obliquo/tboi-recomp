package org.tboi.recomp;

import android.view.Surface;

/** JNI boundary to libisaac.so (the recompiled game) and libopenal.so. */
public final class NativeBridge {
    static {
        System.loadLibrary("openal");
        System.loadLibrary("isaac");
    }

    private NativeBridge() {}

    /** Android Surface (from SurfaceView holder) or null when it is destroyed. */
    public static native void setSurface(Surface surface);

    /** Current drawable size; the game surface always stays 960x540. */
    public static native void setDrawableSize(int w, int h);

    /** 1 = activity is paused/surface gone (game thread blocks, 0% CPU). */
    public static native void setPaused(int paused);

    /**
     * Starts the recompiled game on the calling thread and returns when the
     * game exits. Looks for the game files (isaac.segs.bin + guest/) in
     * external/files/game first, then internal/files/game.
     */
    public static native int start(String internalFilesDir, String externalFilesDir);

    /** On-screen touch controls state (source 0). */
    public static native void setTouch(int lx, int ly, int rx, int ry,
                                      int buttons, int lt, int rt);

    /** Physical gamepad state (source 1). */
    public static native void setPad(int lx, int ly, int rx, int ry,
                                    int buttons, int lt, int rt);

    /** Physical keyboard: delivers the key to the game's Win32 key shim. */
    public static native void keyEvent(int androidKeyCode, int down);

    /** Ask the game to quit cleanly (Start+Select). */
    public static native void requestQuit();

    /**
     * Engine MenuManager screen id (3 = main menu paper, 9 = stats, 10 = options,
     * 16 = mods, 5 = character select, ...), or -1 before the manager exists /
     * when unavailable.
     */
    public static native int menuScreen();

    /** Number of ints in the finalized 1.9.7.20.J514 readGameState schema. */
    public static final int STATE_LEN = 142;

    /* readGameState schema v1 header (index -> meaning). */
    public static final int ST_IN_RUN = 0;
    public static final int ST_MENU_SCREEN = 1;
    public static final int ST_PLAYER_COUNT = 2;
    public static final int ST_PLAYER_PTR = 3;          /* [3..6] players 0..3 */
    public static final int ST_CAPS = 7;

    /* Parity slots kept at fixed indices so reads never shift. Their
     * 1.9.7.20.J514 source offsets are not verified yet, so the native reader
     * never reads guest memory for them and always writes 0. The ControlsView
     * cursor/scroll read layer (TouchState.menu* / char* / pause*) additionally
     * gates every menu slot behind CAP_MENU and every pause slot behind
     * CAP_PAUSE and fails closed to 0 or UNAVAILABLE (-1). Those capability
     * bits remain in CAP_GATED_MASK until 1.9.7.20.J514 evidence is recorded
     * in docs/touch-hud.md (never use the 1.9.7.17 reference addresses). */
    public static final int UNAVAILABLE = -1;
    public static final int ST_MENU_VIEW_Y = 8;
    public static final int ST_MENU_SAVE_CURSOR = 9;
    public static final int ST_MENU_GAME_CURSOR = 10;
    public static final int ST_MENU_OPTIONS_CURSOR = 11;
    public static final int ST_CHAR_SEED_ENTRY = 12;
    public static final int ST_CHAR_DIFFICULTY = 13;
    public static final int ST_CHAR_CURSOR = 14;
    public static final int ST_PAUSE_STATE = 15;
    public static final int ST_PAUSE_CURSOR = 16;
    public static final int ST_PAUSE_OPTIONS_CURSOR = 17;
    public static final int ST_PAUSE_OPTIONS_SCROLL = 18;
    public static final int ST_HUD_OFFSET = 19;
    public static final int ST_RUMBLE = 20;
    public static final int ST_BETTER_TWINS = 21;

    /* Capability bits in ST_CAPS: set only for verified, populated groups. */
    public static final int CAP_MENU_SCREEN = 1 << 0;
    public static final int CAP_PLAYERS = 1 << 1;
    public static final int CAP_INVENTORY = 1 << 2;
    /** Gated capability bits: never set until the offset is verified. */
    public static final int CAP_PAUSE = 1 << 3;
    public static final int CAP_MENU = 1 << 4;
    public static final int CAP_MGR_OPTIONS = 1 << 5;
    public static final int CAP_PLAYER_TYPE = 1 << 6;
    public static final int CAP_ACTIVE_FLAGS = 1 << 7;
    public static final int CAP_GATED_MASK = CAP_PAUSE | CAP_MENU | CAP_MGR_OPTIONS
            | CAP_PLAYER_TYPE | CAP_ACTIVE_FLAGS;

    /* Per-player block: index = ST_PLAYER_BASE + player * ST_PLAYER_STRIDE. */
    public static final int MAX_PLAYERS = 4;
    public static final int ACTIVE_SLOTS = 4;
    public static final int POCKET_SLOTS = 4;
    public static final int TRINKETS = 2;
    public static final int ST_PLAYER_BASE = 22;
    public static final int ST_PLAYER_STRIDE = 30;
    public static final int ST_PLAYER_TYPE = 0;         /* gated, always 0 */
    public static final int ST_PLAYER_DEAD = 1;         /* gated, always 0 */
    public static final int ST_ACTIVE = 2;              /* 4 x 4 ints */
    public static final int ST_ACTIVE_STRIDE = 4;
    public static final int ST_ACTIVE_ID = 0;
    public static final int ST_ACTIVE_CHARGE = 1;
    public static final int ST_ACTIVE_MAX = 2;
    public static final int ST_ACTIVE_FLAGS = 3;        /* gated, always 0 */
    public static final int ST_POCKET = 18;             /* 4 x 2 ints */
    public static final int ST_POCKET_STRIDE = 2;
    public static final int ST_POCKET_ID = 0;
    public static final int ST_POCKET_KIND = 1;
    public static final int ST_TRINKET = 26;            /* 2 ints */
    public static final int ST_BOMBS = 28;
    public static final int ST_GOLDEN = 29;

    public static int playerBase(int player) {
        return ST_PLAYER_BASE + player * ST_PLAYER_STRIDE;
    }

    public static int activeSlotBase(int player, int slot) {
        return playerBase(player) + ST_ACTIVE + slot * ST_ACTIVE_STRIDE;
    }

    public static int pocketSlotBase(int player, int slot) {
        return playerBase(player) + ST_POCKET + slot * ST_POCKET_STRIDE;
    }

    public static int trinketIndex(int player, int slot) {
        return playerBase(player) + ST_TRINKET + slot;
    }

    public static int bombsIndex(int player) {
        return playerBase(player) + ST_BOMBS;
    }

    public static int goldenIndex(int player) {
        return playerBase(player) + ST_GOLDEN;
    }

    /** Bounds-safe state read (schema length 142, never past the array). */
    public static int get(int[] state, int index) {
        if (state == null || index < 0 || index >= STATE_LEN || index >= state.length) return 0;
        return state[index];
    }

    /**
     * Read-only snapshot of the 1.9.7.20.J514 run state used by the browsing-style
     * touch HUD. Returns 1 when a run is active, 0 otherwise. The array must hold
     * at least {@link #STATE_LEN} (142) ints; a shorter array is zero-filled and
     * returns 0. When guest memory is unavailable every slot is 0.
     *
     * Schema v1 (all indices fixed; gated slots are always 0):
     *  [0]  in-run flag          [1]  menu screen id      [2]  player count
     *  [3..6] player pointers 0..3
     *  [7]  capability mask (CAP_* bits; CAP_GATED_MASK bits stay clear)
     *  [8..21] gated parity slots (menu viewY/cursors, character state,
     *          pause state/options cursor/scroll, HUD offset, rumble,
     *          better twins) - always 0 until verified
     *  Per player p (base = 22 + p*30):
     *   +0 player type (gated)   +1 dead (gated)
     *   +2 + slot*4 active[4]: id, charge, max charge, charge flags (gated)
     *   +18 + slot*2 pocket[4]: id, kind
     *   +26 trinket 0, +27 trinket 1, +28 bombs, +29 golden bomb flag
     */
    public static native int readGameState(int[] out);
}
