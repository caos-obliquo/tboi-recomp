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
    (void)vm; (void)reserved;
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

    int rc = isaac_native_main(4, argv);
    fprintf(stderr, "[android] isaac_native_main returned %d\n", rc);
    fflush(stderr);
    return (jint)rc;
}
