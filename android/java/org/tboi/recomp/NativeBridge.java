package org.tboi.recomp;

import android.os.Handler;
import android.os.Looper;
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

    /* ---- Steam Cloud control menu bridge (Tasks 3.6/3.7) ----
     * Presence-only state flags and fixed categories; no secret value,
     * identity, file or network code lives on this Java boundary. */

    /** Fixed 16-int steamCloudStatus snapshot (schema v1). */
    public static final int CLOUD_STATUS_LEN = 16;
    public static final int CLOUD_STATUS_SCHEMA = 1;
    public static final int CL_SCHEMA = 0;
    public static final int CL_FLAGS = 1;
    public static final int CL_POLICY = 2;
    public static final int CL_LIVE = 3;
    public static final int CL_LAST_STATUS = 4;
    public static final int CL_LAST_ERROR = 5;
    public static final int CL_LAST_EPOCH = 6;
    public static final int CL_LAST_SUCCESS_EPOCH = 7;
    public static final int CL_LAST_PULLED = 8;
    public static final int CL_LAST_PUSHED = 9;
    public static final int CL_LAST_CONFLICTS = 10;
    public static final int CL_LAST_BACKUPS = 11;
    public static final int CL_PROMPT_ID = 12;
    public static final int CL_PROMPT_LOCAL_MTIME = 13;
    public static final int CL_PROMPT_REMOTE_MTIME = 14;

    /* CL_FLAGS bits. AUTH_* is presence/validity only, never a value. */
    public static final int CLOUD_FLAG_SYNC_ENABLED = 1 << 0;
    public static final int CLOUD_FLAG_ENV_DISABLED = 1 << 1;
    public static final int CLOUD_FLAG_AUTH_PRESENT = 1 << 2;
    public static final int CLOUD_FLAG_AUTH_VALID = 1 << 3;
    public static final int CLOUD_FLAG_IN_RUN = 1 << 4;
    public static final int CLOUD_FLAG_OPERATION_ACTIVE = 1 << 5;
    public static final int CLOUD_FLAG_CONFLICT_PENDING = 1 << 6;
    public static final int CLOUD_FLAG_SETTINGS_CORRUPT = 1 << 7;

    /* Conflict policy, live state, persisted result and fixed categories. */
    public static final int CLOUD_POLICY_ASK = 0;
    public static final int CLOUD_POLICY_KEEP_LOCAL = 1;
    public static final int CLOUD_POLICY_KEEP_REMOTE = 2;
    public static final int CLOUD_LIVE_NEVER = 0;
    public static final int CLOUD_LIVE_IDLE = 1;
    public static final int CLOUD_LIVE_RUNNING = 2;
    public static final int CLOUD_LIVE_CONFLICT = 3;

    public static final int CLOUD_STATUS_NEVER = 0;
    public static final int CLOUD_STATUS_SYNCED = 1;
    public static final int CLOUD_STATUS_PARTIAL = 2;
    public static final int CLOUD_STATUS_CONFLICT = 3;
    public static final int CLOUD_STATUS_DEFERRED = 4;
    public static final int CLOUD_STATUS_DISABLED = 5;
    public static final int CLOUD_STATUS_FAILED = 6;

    public static final int CLOUD_CAT_NONE = 0;
    public static final int CLOUD_CAT_OFFLINE = 1;
    public static final int CLOUD_CAT_TIMEOUT = 2;
    public static final int CLOUD_CAT_AUTH_MISSING = 3;
    public static final int CLOUD_CAT_AUTH_INVALID = 4;
    public static final int CLOUD_CAT_SYNC_DISABLED = 5;
    public static final int CLOUD_CAT_ENV_DISABLED = 6;
    public static final int CLOUD_CAT_IN_RUN = 7;
    public static final int CLOUD_CAT_CONFLICT = 8;
    public static final int CLOUD_CAT_PARTIAL_FAILURE = 9;
    public static final int CLOUD_CAT_STATE_CORRUPT = 10;
    public static final int CLOUD_CAT_SAVE_INVALID = 11;
    public static final int CLOUD_CAT_VERSION_MISMATCH = 12;

    /** Java-facing conflict choices (0=cancel, 1=keep_local, 2=keep_remote). */
    public static final int CLOUD_CHOICE_CANCEL = 0;
    public static final int CLOUD_CHOICE_KEEP_LOCAL = 1;
    public static final int CLOUD_CHOICE_KEEP_REMOTE = 2;

    /** Return codes returned as 0 or negative(unsigned magnitude from native). */
    public static final int CLOUD_OK = 0;
    public static final int CLOUD_ERR_NOT_READY = 1;
    public static final int CLOUD_ERR_IN_RUN = 2;
    public static final int CLOUD_ERR_BUSY = 3;
    public static final int CLOUD_ERR_DISABLED = 4;
    public static final int CLOUD_ERR_ENV_DISABLED = 5;
    public static final int CLOUD_ERR_NO_AUTH = 6;
    public static final int CLOUD_ERR_AUTH_INVALID = 7;
    public static final int CLOUD_ERR_BAD_ARG = 8;
    public static final int CLOUD_ERR_STALE_PROMPT = 9;
    public static final int CLOUD_ERR_IO = 10;

    /**
     * Cache the SteamTls and NativeBridge JNI class/method handles on this
     * Java thread. Called from IsaacActivity.onCreate after the library is
     * loaded (JNI_OnLoad also prewarms where possible). Native worker threads
     * only reuse these handles, never call FindClass, and fail closed until
     * both caches are complete. Returns 0 only when both caches succeeded.
     */
    public static native int steamJniWarmup();

    /** Native status snapshot; never carries secret or identity data. */
    public static native int steamCloudStatus(int[] out);

    /** Persist the opt-in sync flag; no network call. */
    public static native int steamCloudSetEnabled(boolean enabled);

    /** Persist the conflict policy (unknown values map to ask). */
    public static native int steamCloudSetPolicy(int policy);

    /** Queue a manual pull/push on the native worker (never on this thread). */
    public static native int steamCloudPullNow();
    public static native int steamCloudPushNow();

    /** Answer a pending conflict prompt; 0=cancel, 1=keep_local, 2=keep_remote. */
    public static native int steamCloudResolveConflict(int promptId, int choice);

    /** UI-thread target for native conflict notifications. */
    public interface CloudConflictListener {
        void onCloudConflict(int promptId, long localMtime, long remoteMtime);
    }

    private static volatile CloudConflictListener cloudConflictListener;

    /** Installs (or clears, with null) the Java conflict-notification target. */
    public static void setCloudConflictListener(CloudConflictListener listener) {
        cloudConflictListener = listener;
    }

    /**
     * Static callback invoked by the native sync worker (JNI signature (IJJ)V
     * on org.tboi.recomp.NativeBridge). Only marshals onto the main looper;
     * no UI, save or file work runs on the worker thread.
     */
    public static void steamCloudOnConflict(int promptId, long localMtime,
                                            long remoteMtime) {
        Handler main = new Handler(Looper.getMainLooper());
        main.post(new Runnable() {
            @Override
            public void run() {
                CloudConflictListener l = cloudConflictListener;
                if (l != null) l.onCloudConflict(promptId, localMtime, remoteMtime);
            }
        });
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
