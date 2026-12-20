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
#include <unistd.h>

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
 * saves, push after it closes them, against <root>/steam-token.txt. The token
 * file is the two-line format from STEAM-CLOUD.md; with no file the sync is
 * skipped silently and the game runs offline. All progress goes to logcat
 * (tag IsaacRecomp) through the stderr pipe. ISAAC_STEAM_SYNC=0 disables it.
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

static int steam_sync_run(int push, const char *root, const char *saves) {
    const char *off = getenv("ISAAC_STEAM_SYNC");
    if (off && !strcmp(off, "0")) return 0;
    char tokpath[4096];
    snprintf(tokpath, sizeof tokpath, "%s/steam-token.txt", root);
    uint64_t steamid = 0;
    char token[1000];
    char err[256] = "";
    if (isaac_steamsync_read_token(tokpath, &steamid, token, sizeof token, err, sizeof err) != 0) {
        fprintf(stderr, "[steam-sync] %s: %s (sync skipped)\n", push ? "push" : "pull", err);
        fflush(stderr);
        return -1;
    }
    fprintf(stderr, "[steam-sync] %s: account %llu\n", push ? "push" : "pull",
            (unsigned long long)steamid);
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

/* MenuManager* global and its screen id (+0x40) for the 1.9.7.20 build
 * (MenuManager::Init loads the pointer at 0x00c9b9a4 and clears [mgr+0x40]). */
extern uint8_t *recomp_mem_base;
#define ANDROID_MENU_MGR_PTR 0x00c9b9a4u
#define ANDROID_GUEST_LIMIT  0x4c100000u
JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_menuScreen(JNIEnv *env, jclass cls) {
    (void)env; (void)cls;
    if (!recomp_mem_base) return -1;
    uint32_t mgr = 0;
    memcpy(&mgr, recomp_mem_base + ANDROID_MENU_MGR_PTR, 4);
    if (!mgr || mgr > ANDROID_GUEST_LIMIT - 0x44u) return -1;
    int32_t screen = -1;
    memcpy(&screen, recomp_mem_base + mgr + 0x40u, 4);
    return (jint)screen;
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
     * them. Failures are logged and never keep the game from running. */
    steam_sync_run(0, root, saves);

    int rc = isaac_native_main(4, argv);
    fprintf(stderr, "[android] isaac_native_main returned %d\n", rc);

    steam_sync_run(1, root, saves);
    fflush(stderr);
    return (jint)rc;
}
