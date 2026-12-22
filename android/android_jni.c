#define _GNU_SOURCE
/* JNI bridge between IsaacActivity / NativeBridge and the recompiled game.
 *
 * The game itself (isaac_native_main) is the Linux aarch64 host from
 * erofey88/isaac-repentance-plus-native-aarch64 rebuilt for bionic; this
 * file only marshals the Android lifecycle, the Surface and input into it.
 */
#include <android/log.h>
#include <android/native_window.h>
#include <android/native_window_jni.h>
#include <jni.h>
#include <errno.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#include "android_achievements.h"
#include "android_input.h"
#include "android_steam_tls.h"
#include "native_steamcm.h"
#include "native_steamsync.h"

/* All host/x86-translated logging goes to stderr; an app's stderr is not
 * visible in logcat. Pipe it to logcat (tag IsaacRecomp) once the library
 * loads. */
#define LOGCAT_TAG "IsaacRecomp"
static int g_log_pipe[2] = {-1, -1};

static void *log_thread(void *arg) {
    (void)arg;
    char buf[512], line[1024];
    size_t n = 0;
    for (;;) {
        ssize_t got = read(g_log_pipe[0], buf, sizeof buf);
        if (got <= 0) break;
        for (ssize_t i = 0; i < got; ++i) {
            char ch = buf[i];
            if (ch == '\n' || n >= sizeof line - 1) {
                line[n] = 0;
                n = 0;
                if (line[0]) __android_log_print(ANDROID_LOG_INFO, LOGCAT_TAG, "%s", line);
            } else if (ch != '\r') {
                line[n++] = ch;
            }
        }
    }
    return NULL;
}

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM *vm, void *reserved) {
    (void)reserved;
    android_steam_jni_init((void *)vm);
    if (g_log_pipe[0] < 0 && pipe(g_log_pipe) == 0) {
        pthread_t t;
        if (pthread_create(&t, NULL, log_thread, NULL) == 0) pthread_detach(t);
        dup2(g_log_pipe[1], STDOUT_FILENO);
        dup2(g_log_pipe[1], STDERR_FILENO);
    }
    return JNI_VERSION_1_6;
}

int isaac_native_main(int argc, char **argv);
void isaac_native_request_quit(void);

void android_window_set_pending(ANativeWindow *w);
void android_window_set_drawable(int w, int h);
void android_window_set_paused(int paused);

static int path_ok(const char *dir) {
    char b[4096];
    struct stat st;
    snprintf(b, sizeof b, "%s/isaac.segs.bin", dir);
    if (stat(b, &st) != 0) return 0;
    snprintf(b, sizeof b, "%s/guest", dir);
    return stat(b, &st) == 0;
}

static void log_path(const char *tag, const char *dir) {
    fprintf(stderr, "[android] %s: %s%s\n", tag, dir, path_ok(dir) ? " (game files ok)" : "");
}

/* ---- Steam Cloud saves ---------------------------------------------------
 * The same sync engine and CM transport the Switch build uses
 * (native_steamsync.c / native_steamcm.c): pull before the game opens its
 * saves, push after it closes them, against the app-private internal game
 * directory's steam-token.txt (never the external game root). The token file is
 * the two-line format from STEAM-CLOUD.md; with no file the sync is skipped
 * silently and the game runs offline. All progress goes to logcat (tag
 * IsaacRecomp) through the stderr pipe. ISAAC_STEAM_SYNC=0 disables it.
 */
static void steam_sync_log(void *user, const char *line) {
    (void)user;
    fprintf(stderr, "[steam-sync] %s\n", line);
    fflush(stderr);
}

static void steam_sync_slot(void *user, int slot, int status) {
    (void)user;
    static const char *const names[] = {
        "empty", "same", "downloaded", "upload", "local-only", "failed",
    };
    const char *s = (status >= 0 && status < (int)(sizeof names / sizeof names[0]))
                        ? names[status] : "?";
    fprintf(stderr, "[steam-sync] slot %d (%s): %s\n", slot,
            isaac_steamsync_local_name(slot) ? isaac_steamsync_local_name(slot) : "", s);
    fflush(stderr);
}

static void steam_sync_own(void *user, int status, const char *missing) {
    (void)user;
    static const char *const names[] = { "unknown", "all", "partial", "none" };
    const char *s = (status >= 0 && status < (int)(sizeof names / sizeof names[0]))
                        ? names[status] : "?";
    fprintf(stderr, "[steam-sync] ownership: %s%s%s\n", s,
            (missing && *missing) ? ", missing " : "", missing ? missing : "");
    fflush(stderr);
}

static int steam_sync_disabled(void) {
    const char *off = getenv("ISAAC_STEAM_SYNC");
    return off && !strcmp(off, "0");
}

/* 0 = missing, 1 = private regular file, -1 = present but not private/regular. */
static int token_file_status(const char *path) {
    struct stat st;
    if (!path || stat(path, &st) != 0) return 0;
    if (!S_ISREG(st.st_mode)) return -1;
    if (st.st_uid != geteuid()) return -1;
    if ((st.st_mode & 0077) != 0) return -1;
    return 1;
}

static int steam_sync_run(int push, const char *internal_game, const char *saves) {
    if (steam_sync_disabled()) return 0;
    char tokpath[4096];
    if (!internal_game ||
        snprintf(tokpath, sizeof tokpath, "%s/steam-token.txt", internal_game) >=
            (int)sizeof tokpath) {
        fprintf(stderr, "[steam-sync] %s: token path unavailable (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return -1;
    }
    int tstate = token_file_status(tokpath);
    if (tstate == 0) {
        fprintf(stderr, "[steam-sync] %s: no token file (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return -1;
    }
    if (tstate < 0) {
        fprintf(stderr, "[steam-sync] %s: token file not private or invalid (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return -1;
    }
    uint64_t steamid = 0;
    char token[1000];
    char err[256] = "";
    if (isaac_steamsync_read_token(tokpath, &steamid, token, sizeof token, err, sizeof err) != 0) {
        fprintf(stderr, "[steam-sync] %s: %s (sync skipped)\n", push ? "push" : "pull",
                err[0] ? err : "token unreadable");
        fflush(stderr);
        return -1;
    }
    fprintf(stderr, "[steam-sync] %s: token present\n", push ? "push" : "pull");
    fflush(stderr);

    isaac_steamcm_set_log(steam_sync_log, NULL);
    isaac_steamsync_set_log(steam_sync_log, NULL);
    isaac_steamsync_set_slot_fn(steam_sync_slot, NULL);
    isaac_steamsync_set_own_fn(steam_sync_own, NULL);
    isaac_steamsync_set_ask(NULL, NULL);

    isaac_steamsync_cfg cfg;
    memset(&cfg, 0, sizeof cfg);
    cfg.save_dir = saves;
    cfg.steamid = steamid;
    cfg.token = token;
    cfg.prompt = 0;
    cfg.timeout_ms = 20000;
    cfg.keep_pull_marker = 0;
    int rc = push ? isaac_steamsync_push(&cfg) : isaac_steamsync_pull(&cfg);
    fprintf(stderr, "[steam-sync] %s done: rc=%d\n", push ? "push" : "pull", rc);
    fflush(stderr);
    memset(token, 0, sizeof token);
    return rc;
}

/* ---- achievements local capture ------------------------------------------
 * The upstream host patch adds isaac_fs_set_persist_observer(); the callback
 * sees bytes after a successful atomic save rename. Only direct
 * persistentgamedata1..3.dat writes feed the local queue; backup copies are
 * ignored. Failures are logged by category and never interrupt the game.
 */
typedef void (*isaac_fs_persist_observer_fn)(const char *key, const char *src,
                                             const uint8_t *data, uint32_t len);
void isaac_fs_set_persist_observer(isaac_fs_persist_observer_fn fn);

static void achievements_log(void *user, const char *line) {
    (void)user;
    fprintf(stderr, "[achievements] %s\n", line);
    fflush(stderr);
}

static void achievements_log_flush(const char *stage, int rc) {
    android_achievement_status st;
    if (android_achievements_status(&st) != AA_OK) {
        fprintf(stderr, "[achievements] %s flush rc=%d (status unavailable)\n",
                stage, rc);
        fflush(stderr);
        return;
    }
    fprintf(stderr, "[achievements] %s flush rc=%d pending=%d confirmed=%d "
                    "local_only=%d verified=%d\n",
            stage, rc, st.pending, st.confirmed, st.local_only,
            st.transport_verified);
    fflush(stderr);
}

static int is_persistent_save_path(const char *path) {
    if (!path || !*path) return 0;
    const char *base = path;
    for (const char *q = path; *q; ++q) {
        if (*q == '/' || *q == '\\') base = q + 1;
    }
    static const char prefix[] = "persistentgamedata";
    if (strncmp(base, prefix, sizeof prefix - 1) != 0) return 0;
    const char *rest = base + sizeof prefix - 1;
    if (rest[0] < '1' || rest[0] > '3') return 0;
    return strcmp(rest + 1, ".dat") == 0;
}

static void android_save_observer(const char *key, const char *src,
                                  const uint8_t *data, uint32_t len) {
    if (!data || len == 0) return;
    if (!is_persistent_save_path(src) && !is_persistent_save_path(key)) return;
    char err[96] = "";
    int rc = android_achievements_capture_save(data, (size_t)len, err, sizeof err);
    if (rc != AA_OK) {
        fprintf(stderr, "[achievements] capture skipped (%s)\n",
                err[0] ? err : "save rejected");
        fflush(stderr);
    }
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_setSurface(JNIEnv *env, jclass cls, jobject surface) {
    (void)cls;
    ANativeWindow *w = NULL;
    if (surface != NULL) {
        w = ANativeWindow_fromSurface(env, surface);
        if (w == NULL)
            fprintf(stderr, "[android] ANativeWindow_fromSurface failed\n");
    }
    android_window_set_pending(w);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_setDrawableSize(JNIEnv *env, jclass cls, jint w, jint h) {
    (void)env; (void)cls;
    android_window_set_drawable((int)w, (int)h);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_setPaused(JNIEnv *env, jclass cls, jint paused) {
    (void)env; (void)cls;
    android_window_set_paused((int)paused);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_setTouch(JNIEnv *env, jclass cls,
                                           jint lx, jint ly, jint rx, jint ry,
                                           jint buttons, jint lt, jint rt) {
    (void)env; (void)cls;
    android_input_set(0, (int)lx, (int)ly, (int)rx, (int)ry,
                      (int)buttons, (int)lt, (int)rt);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_setPad(JNIEnv *env, jclass cls,
                                         jint lx, jint ly, jint rx, jint ry,
                                         jint buttons, jint lt, jint rt) {
    (void)env; (void)cls;
    android_input_set(1, (int)lx, (int)ly, (int)rx, (int)ry,
                      (int)buttons, (int)lt, (int)rt);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_keyEvent(JNIEnv *env, jclass cls, jint keycode, jint down) {
    (void)env; (void)cls;
    android_input_keycode((int)keycode, (int)down);
}

JNIEXPORT void JNICALL
Java_org_tboi_recomp_NativeBridge_requestQuit(JNIEnv *env, jclass cls) {
    (void)env; (void)cls;
    isaac_native_request_quit();
}

/* ---- 1.9.7.20.J514 state offsets -----------------------------------------
 * Each offset below was checked against inputs/isaac-ng.exe.unpacked.exe
 * (sha256 b29ce1c1...fd79ace) by disassembly; none is taken from the older
 * 1.9.7.17 web lift (whose globals differ):
 *   Game*        0x00c9a5f8 - 0x004304a8 loads it before walking +0x1baa8
 *   Manager*     0x00c9b194 - 0x006f1a70 uses it for ItemConfig at +0x2a6d4
 *   MenuManager* 0x00c9b9a4 - screen id at +0x40 (existing credit overlay)
 *   Player vector Game+0x1baa8 (begin) / +0x1baaac (end)
 *   ActiveItemDesc[4] Player+0x1580, stride 0x20:
 *     id +0x00, charge +0x08 (getter 0x0050c470 shifts slot <<5),
 *     max charges +0x1c (0x005c5cee copies ItemConfig item+0x74 there)
 *   PocketItem[4] Player+0x17a0, stride 0x08: id +0, kind +4
 *   Trinket[2] Player+0x16c0 (0x005c432a / 0x005c4759), stride 4
 *   Bombs Player+0x1364 (0x00430c32); golden bomb byte Player+0x1361
 *
 * readGameState schema v1 (ANDROID_STATE_LEN ints, fixed indices):
 *   [0]       in-run flag (derived; see android_screen_is_menu)
 *   [1]       MenuManager screen id (0 when unavailable)
 *   [2]       players-vector count (0..ANDROID_MAX_PLAYERS)
 *   [3..6]    player pointer 0..3 (0 if absent or outside guest memory)
 *   [7]       capability mask (ANDROID_STATE_CAP_*; gated bits stay 0)
 *   [8..21]   parity fields whose 1.9.7.20.J514 offsets are NOT verified;
 *             never read from guest memory, always written as 0:
 *             menu viewY/save/game/options cursor, character seed/difficulty/
 *             cursor, pause state/cursor/options cursor/options scroll,
 *             Manager HUD offset/rumble/better-twins
 *   [22 + p*30 + ...] per-player block for p = 0..3:
 *             +0 player type (gated, 0), +1 dead flag (gated, 0),
 *             +2  active[4] x {id, charge, max, charge flags(gated, 0)},
 *             +18 pocket[4] x {id, kind},
 *             +26 trinket[2], +28 bombs, +29 golden bomb flag
 * Anything not backed by the verified table above (including player types /
 * twin role, pause and menu cursors, charge type/timed flags, Manager options)
 * is gated: the indices exist so the layout never shifts, but they are never
 * populated. See docs/touch-hud.md for the evidence and gating table.
 */
extern uint8_t *recomp_mem_base;
#define ANDROID_MENU_MGR_PTR  0x00c9b9a4u
#define ANDROID_GAME_PTR      0x00c9a5f8u
#define ANDROID_MGR_PTR       0x00c9b194u
#define ANDROID_GUEST_LIMIT   0x4c100000u
#define ANDROID_GAME_PLAYERS  0x1baa8u
#define ANDROID_GAME_SPAN     0x1bab0u   /* through players end + 4 */
#define ANDROID_P_ACTIVES     0x1580u
#define ANDROID_ACTIVE_STRIDE 0x20u
#define ANDROID_ACTIVE_ID     0x00u
#define ANDROID_ACTIVE_CHARGE 0x08u
#define ANDROID_ACTIVE_MAX    0x1cu
#define ANDROID_ACTIVE_COUNT  4u
#define ANDROID_P_POCKETS     0x17a0u
#define ANDROID_POCKET_STRIDE 0x08u
#define ANDROID_POCKET_ID     0x00u
#define ANDROID_POCKET_KIND   0x04u
#define ANDROID_POCKET_COUNT  4u
#define ANDROID_P_TRINKETS    0x16c0u
#define ANDROID_TRINKET_STRIDE 4u
#define ANDROID_TRINKET_COUNT 2u
#define ANDROID_P_BOMBS       0x1364u
#define ANDROID_P_GOLDEN_BOMB 0x1361u
#define ANDROID_PLAYER_SPAN   0x17c0u    /* highest byte read: pockets[3].kind */

#define ANDROID_MAX_PLAYERS   4u
#define ANDROID_STATE_PLAYER_STRIDE 30
#define ANDROID_STATE_PLAYER_BASE   22
#define ANDROID_STATE_LEN     (ANDROID_STATE_PLAYER_BASE + \
                               ANDROID_STATE_PLAYER_STRIDE * (int)ANDROID_MAX_PLAYERS)

/* readGameState schema indices (mirrored in NativeBridge.java). */
#define ANDROID_STATE_IDX_IN_RUN       0
#define ANDROID_STATE_IDX_MENU_SCREEN  1
#define ANDROID_STATE_IDX_PLAYER_COUNT 2
#define ANDROID_STATE_IDX_PLAYER_PTR   3
#define ANDROID_STATE_IDX_CAPS         7
#define ANDROID_STATE_IDX_MENU_VIEW_Y      8   /* gated */
#define ANDROID_STATE_IDX_MENU_SAVE_CURSOR 9   /* gated */
#define ANDROID_STATE_IDX_MENU_GAME_CURSOR 10  /* gated */
#define ANDROID_STATE_IDX_MENU_OPT_CURSOR  11  /* gated */
#define ANDROID_STATE_IDX_CHAR_SEED    12      /* gated */
#define ANDROID_STATE_IDX_CHAR_DIFF    13      /* gated */
#define ANDROID_STATE_IDX_CHAR_CURSOR  14      /* gated */
#define ANDROID_STATE_IDX_PAUSE_STATE  15      /* gated */
#define ANDROID_STATE_IDX_PAUSE_CURSOR 16      /* gated */
#define ANDROID_STATE_IDX_PAUSE_OPT_CURSOR 17  /* gated */
#define ANDROID_STATE_IDX_PAUSE_OPT_SCROLL 18  /* gated */
#define ANDROID_STATE_IDX_HUD_OFFSET   19      /* gated */
#define ANDROID_STATE_IDX_RUMBLE       20      /* gated */
#define ANDROID_STATE_IDX_BETTER_TWINS 21      /* gated */

#define ANDROID_STATE_P_TYPE    0   /* gated */
#define ANDROID_STATE_P_DEAD    1   /* gated */
#define ANDROID_STATE_P_ACTIVE  2   /* 4 slots x 4 ints */
#define ANDROID_STATE_P_ACTIVE_STRIDE 4
#define ANDROID_STATE_P_ACTIVE_ID     0
#define ANDROID_STATE_P_ACTIVE_CHARGE 1
#define ANDROID_STATE_P_ACTIVE_MAX    2
#define ANDROID_STATE_P_ACTIVE_FLAGS  3   /* gated */
#define ANDROID_STATE_P_POCKET  18  /* 4 slots x 2 ints */
#define ANDROID_STATE_P_POCKET_STRIDE 2
#define ANDROID_STATE_P_POCKET_ID     0
#define ANDROID_STATE_P_POCKET_KIND   1
#define ANDROID_STATE_P_TRINKET 26  /* 2 ints */
#define ANDROID_STATE_P_BOMBS   28
#define ANDROID_STATE_P_GOLDEN  29

/* Capability bits: set only for groups populated from verified offsets. */
#define ANDROID_STATE_CAP_MENU_SCREEN (1u << 0)
#define ANDROID_STATE_CAP_PLAYERS     (1u << 1)
#define ANDROID_STATE_CAP_INVENTORY   (1u << 2)
/* Gated groups (never set until 1.9.7.20.J514 PE evidence exists):
 *   bit 3 pause state/cursor/options scroll, bit 4 menu viewY/cursors/
 *   character state, bit 5 Manager options, bit 6 player type/dead,
 *   bit 7 active charge flags. */
#define ANDROID_STATE_CAP_PAUSE       (1u << 3)
#define ANDROID_STATE_CAP_MENU        (1u << 4)
#define ANDROID_STATE_CAP_MGR_OPTIONS (1u << 5)
#define ANDROID_STATE_CAP_PLAYER_TYPE (1u << 6)
#define ANDROID_STATE_CAP_ACTIVE_FLAGS (1u << 7)
#define ANDROID_STATE_CAP_GATED_MASK  0xf8u

static int android_guest_ok(uint32_t addr, uint32_t len) {
    if (!recomp_mem_base || addr < 0x10000u) return 0;
    return (uint64_t)addr + (uint64_t)len <= (uint64_t)ANDROID_GUEST_LIMIT;
}

static uint32_t android_rd32(uint32_t addr) {
    uint32_t v = 0;
    if (android_guest_ok(addr, 4)) memcpy(&v, recomp_mem_base + addr, 4);
    return v;
}

static int32_t android_rd32s(uint32_t addr) {
    int32_t v = 0;
    if (android_guest_ok(addr, 4)) memcpy(&v, recomp_mem_base + addr, 4);
    return v;
}

static uint16_t android_rd16(uint32_t addr) {
    uint16_t v = 0;
    if (android_guest_ok(addr, 2)) memcpy(&v, recomp_mem_base + addr, 2);
    return v;
}

static uint8_t android_rd8(uint32_t addr) {
    uint8_t v = 0;
    if (android_guest_ok(addr, 1)) memcpy(&v, recomp_mem_base + addr, 1);
    return v;
}

static int android_screen_is_menu(int screen) {
    /* Top-level menu ids (reference screen ids; not memory offsets) plus an
     * unreadable menu manager. In-run is inferred from the verified screen id
     * plus a valid player vector; no verified in-run flag exists yet. */
    if (screen < 0) return 1;
    switch (screen) {
        case 1:  /* title */
        case 2:  /* file select / saves */
        case 3:  /* main menu paper */
        case 5:  /* character select */
        case 7:  /* challenges */
        case 9:  /* stats */
        case 10: /* options */
        case 16: /* mods */
        case 19: /* online */
            return 1;
        default:
            return 0;
    }
}

static void android_fill_player_state(jint *state, int player_idx, uint32_t player) {
    int base = ANDROID_STATE_PLAYER_BASE + player_idx * ANDROID_STATE_PLAYER_STRIDE;
    uint32_t s;
    state[base + ANDROID_STATE_P_TYPE] = 0;   /* gated: unverified offset */
    state[base + ANDROID_STATE_P_DEAD] = 0;   /* gated: unverified offset */
    for (s = 0; s < ANDROID_ACTIVE_COUNT; ++s) {
        uint32_t desc = player + ANDROID_P_ACTIVES + s * ANDROID_ACTIVE_STRIDE;
        int32_t id = android_rd32s(desc + ANDROID_ACTIVE_ID);
        if (id > 0) {
            int slot = base + ANDROID_STATE_P_ACTIVE
                     + (int)s * ANDROID_STATE_P_ACTIVE_STRIDE;
            state[slot + ANDROID_STATE_P_ACTIVE_ID] = (jint)id;
            state[slot + ANDROID_STATE_P_ACTIVE_CHARGE] =
                (jint)android_rd32s(desc + ANDROID_ACTIVE_CHARGE);
            state[slot + ANDROID_STATE_P_ACTIVE_MAX] =
                (jint)android_rd16(desc + ANDROID_ACTIVE_MAX);
            state[slot + ANDROID_STATE_P_ACTIVE_FLAGS] = 0; /* gated */
        }
    }
    for (s = 0; s < ANDROID_POCKET_COUNT; ++s) {
        uint32_t pk = player + ANDROID_P_POCKETS + s * ANDROID_POCKET_STRIDE;
        int32_t id = android_rd32s(pk + ANDROID_POCKET_ID);
        int32_t kind = android_rd32s(pk + ANDROID_POCKET_KIND);
        if (id > 0 || kind == 2) {
            int slot = base + ANDROID_STATE_P_POCKET
                     + (int)s * ANDROID_STATE_P_POCKET_STRIDE;
            state[slot + ANDROID_STATE_P_POCKET_ID] = (jint)id;
            state[slot + ANDROID_STATE_P_POCKET_KIND] = (jint)kind;
        }
    }
    for (s = 0; s < ANDROID_TRINKET_COUNT; ++s) {
        state[base + ANDROID_STATE_P_TRINKET + (int)s] =
            (jint)android_rd32s(player + ANDROID_P_TRINKETS
                                + s * ANDROID_TRINKET_STRIDE);
    }
    state[base + ANDROID_STATE_P_BOMBS] =
        (jint)android_rd32s(player + ANDROID_P_BOMBS);
    state[base + ANDROID_STATE_P_GOLDEN] =
        android_rd8(player + ANDROID_P_GOLDEN_BOMB) ? 1 : 0;
}

static int android_menu_screen(void) {
    uint32_t mgr = android_rd32(ANDROID_MENU_MGR_PTR);
    if (!mgr || !android_guest_ok(mgr, 0x44u)) return -1;
    return (int)android_rd32s(mgr + 0x40u);
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_menuScreen(JNIEnv *env, jclass cls) {
    (void)env; (void)cls;
    return (jint)android_menu_screen();
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_readGameState(JNIEnv *env, jclass cls, jintArray out) {
    (void)cls;
    if (out == NULL) return 0;
    jsize out_len = (*env)->GetArrayLength(env, out);
    if (out_len <= 0) return 0;
    jint state[ANDROID_STATE_LEN];
    memset(state, 0, sizeof state);
    int in_run = 0;

    if (out_len >= ANDROID_STATE_LEN && recomp_mem_base != NULL) {
        int screen = android_menu_screen();
        int screen_ok = screen >= 0;
        if (screen_ok) {
            state[ANDROID_STATE_IDX_MENU_SCREEN] = (jint)screen;
            state[ANDROID_STATE_IDX_CAPS] |= ANDROID_STATE_CAP_MENU_SCREEN;
        }
        uint32_t game = android_rd32(ANDROID_GAME_PTR);
        if (android_guest_ok(game, ANDROID_GAME_SPAN)) {
            uint32_t begin = android_rd32(game + ANDROID_GAME_PLAYERS);
            uint32_t end = android_rd32(game + ANDROID_GAME_PLAYERS + 4u);
            if (begin >= 0x10000u && end > begin) {
                uint32_t bytes = end - begin;
                if ((uint64_t)bytes <= (uint64_t)ANDROID_MAX_PLAYERS * 4u &&
                    (bytes & 3u) == 0u && android_guest_ok(begin, bytes)) {
                    int count = (int)(bytes / 4u);
                    uint32_t first = android_rd32(begin);
                    if (count > 0 && screen_ok &&
                        !android_screen_is_menu(screen) &&
                        android_guest_ok(first, ANDROID_PLAYER_SPAN)) {
                        int i;
                        in_run = 1;
                        state[ANDROID_STATE_IDX_IN_RUN] = 1;
                        state[ANDROID_STATE_IDX_PLAYER_COUNT] = (jint)count;
                        state[ANDROID_STATE_IDX_CAPS] |=
                            ANDROID_STATE_CAP_PLAYERS | ANDROID_STATE_CAP_INVENTORY;
                        for (i = 0; i < count; ++i) {
                            uint32_t player = android_rd32(begin + (uint32_t)i * 4u);
                            if (!android_guest_ok(player, ANDROID_PLAYER_SPAN))
                                continue;
                            state[ANDROID_STATE_IDX_PLAYER_PTR + i] = (jint)player;
                            android_fill_player_state(state, i, player);
                        }
                    }
                }
            }
        }
    }
    jsize copy = out_len < ANDROID_STATE_LEN ? out_len : ANDROID_STATE_LEN;
    (*env)->SetIntArrayRegion(env, out, 0, copy, state);
    return (jint)in_run;
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_start(JNIEnv *env, jclass cls,
                                        jstring jinternal, jstring jexternal) {
    (void)cls;
    const char *internal = (*env)->GetStringUTFChars(env, jinternal, NULL);
    const char *external = jexternal ? (*env)->GetStringUTFChars(env, jexternal, NULL) : NULL;
    if (!internal) return 95;

    char root[4096];
    root[0] = 0;
    char cand[4096];

    /* 1) /sdcard/Android/data/org.tboi.recomp/files/game (adb push friendly)
     * 2) /data/user/0/org.tboi.recomp/files/game   (app-private/internal)
     * 3) the base dirs themselves, if the files sit directly in them */
    if (external && *external) {
        snprintf(cand, sizeof cand, "%s/game", external);
        log_path("external game", cand);
        if (path_ok(cand)) snprintf(root, sizeof root, "%s", cand);
        if (!root[0] && path_ok(external)) snprintf(root, sizeof root, "%s", external);
    }
    if (!root[0]) {
        snprintf(cand, sizeof cand, "%s/game", internal);
        log_path("internal game", cand);
        if (path_ok(cand)) snprintf(root, sizeof root, "%s", cand);
    }
    if (!root[0] && path_ok(internal)) snprintf(root, sizeof root, "%s", internal);

    if (!root[0]) {
        fprintf(stderr, "[android] game files not found. Put isaac.segs.bin and guest/ under\n"
                        "[android]   %s/game   or   %s/game\n",
                internal, external ? external : "(no external dir)");
        (*env)->ReleaseStringUTFChars(env, jinternal, internal);
        if (external) (*env)->ReleaseStringUTFChars(env, jexternal, external);
        return 97;
    }

    char segs[4096], guest[4096], saves[4096], crash[4096], mods[4096];
    snprintf(segs, sizeof segs, "%s/isaac.segs.bin", root);
    snprintf(guest, sizeof guest, "%s/guest", root);
    snprintf(saves, sizeof saves, "%s/saves", root);
    snprintf(crash, sizeof crash, "%s/crash.txt", root);
    snprintf(mods, sizeof mods, "%s/mods", root);

    /* The token and achievement state always live in the app-private internal
     * game directory, even when the game payload/root is external. */
    char internal_game[4096];
    internal_game[0] = 0;
    if (snprintf(internal_game, sizeof internal_game, "%s/game", internal) <
        (int)sizeof internal_game) {
        mkdir(internal_game, 0755);
    }

    fprintf(stderr, "[android] game root: %s\n", root);
    fprintf(stderr, "[android] binary: %s (%s), payload: %s\n",
            "libisaac.so", "aarch64", segs);

    mkdir(saves, 0755);
    mkdir(mods, 0755);
    setenv("HOME", root, 1);
    setenv("XDG_DATA_HOME", root, 1);
    setenv("ISAAC_SAVE_DIR", saves, 1);
    setenv("ISAAC_NATIVE_WINDOW", "1", 1);
    setenv("ISAAC_NATIVE_MODS", "1", 1);
    setenv("ISAAC_NATIVE_MODS_DIR", mods, 1);
    setenv("PORTMASTER_FULLSCREEN", "1", 1);
    setenv("ISAAC_LOG_TIME", "1", 1);
    setenv("ISAAC_SKIP_SIZE_CHECK", "1", 1);
    setenv("ISAAC_CRASH_LOG", crash, 1);
    unsetenv("ALSOFT_DRIVERS");   /* OpenAL Soft: default Android OpenSL backend */

    char *argv[5];
    argv[0] = (char *)"isaac";
    argv[1] = segs;
    argv[2] = guest;
    argv[3] = (char *)"main";
    argv[4] = NULL;

    (*env)->ReleaseStringUTFChars(env, jinternal, internal);
    if (external) (*env)->ReleaseStringUTFChars(env, jexternal, external);

    /* Save sync: pull before the game opens its saves, push after it closes
     * them. Failures are logged and never keep the game from running. The
     * token is resolved from the app-private internal game directory only. */
    char tokpath[4096];
    int token_present = 0;
    if (snprintf(tokpath, sizeof tokpath, "%s/steam-token.txt", internal_game) <
        (int)sizeof tokpath) {
        token_present = token_file_status(tokpath) == 1;
    }
    steam_sync_run(0, internal_game, saves);

    /* Local achievement state/backfill: runs after the Cloud pull so the
     * newest local save is visible. Never blocks game start on failure, and
     * remains local-only without a token or with ISAAC_STEAM_SYNC=0. The
     * persist observer is only installed when state init succeeds. */
    android_achievements_set_log(achievements_log, NULL);
    /* No verified achievement transport is installed by default. The CM
     * achievement framing (Player.* / ClientGetUserStats /
     * ClientStoreUserStats2) is unverified (docs/steam-achievements.md §2.3),
     * so flush_request stays local-only/deferred: no network achievement call
     * happens and nothing is marked confirmed. A verified transport can be
     * installed later with android_achievements_set_transport() over the
     * existing token/SteamTls session path once a live probe exists. */
    android_achievements_set_transport(NULL);
    int ach_ready = 0;
    {
        char aerr[128] = "";
        int arc = android_achievements_init_state(
            internal_game, steam_sync_disabled() ? 0 : 1, token_present,
            aerr, sizeof aerr);
        if (arc != AA_OK) {
            fprintf(stderr, "[achievements] state init skipped (%s)\n",
                    aerr[0] ? aerr : "error");
            fflush(stderr);
        } else {
            ach_ready = 1;
            char berr[128] = "";
            arc = android_achievements_backfill(root, saves, berr, sizeof berr);
            if (arc != AA_OK) {
                fprintf(stderr, "[achievements] backfill skipped (%s)\n",
                        berr[0] ? berr : "error");
                fflush(stderr);
            }
            char ferr[128] = "";
            int frc = android_achievements_flush_request((int64_t)time(NULL),
                                                         ferr, sizeof ferr);
            achievements_log_flush("startup", frc);
        }
    }
    if (ach_ready) isaac_fs_set_persist_observer(android_save_observer);

    int rc = isaac_native_main(4, argv);
    fprintf(stderr, "[android] isaac_native_main returned %d\n", rc);
    if (ach_ready) isaac_fs_set_persist_observer(NULL);

    /* Clean-quit capture of any save bytes not already seen by the persist
     * observer, then the deferred/unverified flush request (no network). State
     * is freed after the flush and before the Cloud push. */
    {
        char cerr[128] = "";
        int crc = android_achievements_capture_saves_dir(saves, cerr, sizeof cerr);
        if (crc != AA_OK) {
            fprintf(stderr, "[achievements] clean-quit capture skipped (%s)\n",
                    cerr[0] ? cerr : "error");
            fflush(stderr);
        }
        char ferr[128] = "";
        int frc = android_achievements_flush_request((int64_t)time(NULL),
                                                     ferr, sizeof ferr);
        achievements_log_flush("clean-quit", frc);
    }
    android_achievements_shutdown();

    steam_sync_run(1, internal_game, saves);
    fflush(stderr);
    return (jint)rc;
}
