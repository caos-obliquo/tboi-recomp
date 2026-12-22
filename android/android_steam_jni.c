/* JNI bridge from native_steamcm.c's TLS calls to org.tboi.recomp.SteamTls.
 *
 * The Steam Cloud transport (CM websocket, CM list HTTP, S3 upload/download)
 * runs in native C. On Android the TLS layer is the platform's SSLSocket via
 * SteamTls.java (system trust store + hostname verification); this file
 * marshals the four tls_* operations across JNI. The SteamTls class/static
 * method handles are cached from a Java thread (JNI_OnLoad's loading thread
 * and the explicit Java startup warmup) so the sync worker pthread, which may
 * run attached to the VM, never calls FindClass. If the cache is incomplete
 * the TLS calls fail closed with "SteamTls class not found".
 */
#include "android_steam_tls.h"

#include <android/log.h>
#include <jni.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define TAG "IsaacRecomp"
#define TLS_CLASS "org/tboi/recomp/SteamTls"

static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;
static JavaVM *g_vm;
static jclass g_cls;
static jmethodID g_open, g_write, g_read, g_close, g_last_error;
static int g_handles_ready;

static void set_err(char *err, size_t cap, const char *fmt, ...) {
    if (!err || !cap) return;
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(err, cap, fmt, ap);
    va_end(ap);
}

void android_steam_jni_init(void *vm) {
    pthread_mutex_lock(&g_lock);
    g_vm = (JavaVM *)vm;
    pthread_mutex_unlock(&g_lock);
}

static JNIEnv *get_env(int *attached) {
    *attached = 0;
    JNIEnv *env = NULL;
    if (!g_vm) return NULL;
    if ((*g_vm)->GetEnv(g_vm, (void **)&env, JNI_VERSION_1_6) == JNI_OK) return env;
    if ((*g_vm)->AttachCurrentThread(g_vm, (void **)&env, NULL) == JNI_OK) {
        *attached = 1;
        return env;
    }
    return NULL;
}

/* Populates the SteamTls class/method cache. MUST be called only from a Java
 * thread (JNI_OnLoad's loading thread or the explicit Java warmup), never
 * from an attached native worker thread: FindClass only sees app classes
 * through the calling Java thread's class loader. All-or-nothing so a
 * partial lookup is never reported as cached. Caller holds g_lock. */
static int cache_handles_locked(JNIEnv *env) {
    if (g_handles_ready) return 0;
    if (!env) return -1;
    jclass c = (*env)->FindClass(env, TLS_CLASS);
    if (!c) {
        (*env)->ExceptionClear(env);
        return -1;
    }
    jmethodID open_id = (*env)->GetStaticMethodID(
        env, c, "open", "(Ljava/lang/String;II)I");
    if (!open_id) goto fail;
    jmethodID write_id = (*env)->GetStaticMethodID(env, c, "write", "(I[BII)I");
    if (!write_id) goto fail;
    jmethodID read_id = (*env)->GetStaticMethodID(env, c, "read", "(I[BI)I");
    if (!read_id) goto fail;
    jmethodID close_id = (*env)->GetStaticMethodID(env, c, "close", "(I)V");
    if (!close_id) goto fail;
    jmethodID last_error_id = (*env)->GetStaticMethodID(
        env, c, "lastError", "()Ljava/lang/String;");
    if (!last_error_id) goto fail;
    jclass global = (jclass)(*env)->NewGlobalRef(env, c);
    if (!global) {
        (*env)->ExceptionClear(env);
        goto fail;
    }
    (*env)->DeleteLocalRef(env, c);
    g_cls = global;
    g_open = open_id;
    g_write = write_id;
    g_read = read_id;
    g_close = close_id;
    g_last_error = last_error_id;
    g_handles_ready = 1;
    return 0;
fail:
    (*env)->ExceptionClear(env);
    (*env)->DeleteLocalRef(env, c);
    return -1;
}

/* Explicit warmup entry point for Java threads (JNI_OnLoad prewarm and the
 * Java startup warmup). Safe to call repeatedly. */
int android_steam_jni_warmup(JNIEnv *env) {
    int rc;
    pthread_mutex_lock(&g_lock);
    rc = cache_handles_locked(env);
    pthread_mutex_unlock(&g_lock);
    return rc;
}

/* Worker-thread path: reuse the fully cached handles only and fail closed if
 * the Java-thread warmup did not complete. Never calls FindClass here, so an
 * attached Steam sync pthread cannot trip the class-loader lookup. Caller
 * holds g_lock. */
static int ensure_class(JNIEnv *env) {
    (void)env;
    if (!g_handles_ready || !g_cls || !g_open || !g_write || !g_read ||
        !g_close || !g_last_error)
        return -1;
    return 0;
}

static void read_last_error(JNIEnv *env, char *err, size_t errcap) {
    if (!g_last_error) {
        set_err(err, errcap, "SteamTls error");
        return;
    }
    jstring js = (jstring)(*env)->CallStaticObjectMethod(env, g_cls, g_last_error);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        set_err(err, errcap, "SteamTls error");
        return;
    }
    if (!js) {
        set_err(err, errcap, "SteamTls error");
        return;
    }
    const char *s = (*env)->GetStringUTFChars(env, js, NULL);
    if (s) {
        set_err(err, errcap, "%s", s);
        (*env)->ReleaseStringUTFChars(env, js, s);
    } else {
        set_err(err, errcap, "SteamTls error");
    }
    (*env)->DeleteLocalRef(env, js);
}

int isaac_android_tls_open(const char *host, int port, int timeout_ms,
                           char *err, size_t errcap) {
    int rc = -1;
    pthread_mutex_lock(&g_lock);
    int attached = 0;
    JNIEnv *env = get_env(&attached);
    if (!env) {
        set_err(err, errcap, "no Java VM for TLS");
        goto done;
    }
    if (ensure_class(env) != 0) {
        set_err(err, errcap, "SteamTls class not found");
        goto done;
    }
    jstring jh = (*env)->NewStringUTF(env, host);
    if (!jh) {
        (*env)->ExceptionClear(env);
        set_err(err, errcap, "out of memory");
        goto done;
    }
    jint r = (*env)->CallStaticIntMethod(env, g_cls, g_open, jh,
                                         (jint)port, (jint)timeout_ms);
    (*env)->DeleteLocalRef(env, jh);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        set_err(err, errcap, "TLS open threw an exception");
        goto done;
    }
    if (r >= 0) {
        rc = (int)r;
        __android_log_print(ANDROID_LOG_INFO, TAG,
                            "[steam-tls] connected to %s:%d (handle %d)", host, port, rc);
    } else {
        read_last_error(env, err, errcap);
        __android_log_print(ANDROID_LOG_WARN, TAG,
                            "[steam-tls] %s:%d failed: %s", host, port, err ? err : "");
    }
done:
    if (attached && g_vm) (*g_vm)->DetachCurrentThread(g_vm);
    pthread_mutex_unlock(&g_lock);
    return rc;
}

int isaac_android_tls_write(int handle, const void *data, size_t len) {
    int rc = -1;
    if (len == 0) return 0;
    if (len > 0x7fffffff) return -1;
    pthread_mutex_lock(&g_lock);
    int attached = 0;
    JNIEnv *env = get_env(&attached);
    if (!env || ensure_class(env) != 0) goto done;
    jbyteArray arr = (*env)->NewByteArray(env, (jsize)len);
    if (!arr) {
        (*env)->ExceptionClear(env);
        goto done;
    }
    (*env)->SetByteArrayRegion(env, arr, 0, (jsize)len, (const jbyte *)data);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        (*env)->DeleteLocalRef(env, arr);
        goto done;
    }
    jint r = (*env)->CallStaticIntMethod(env, g_cls, g_write, (jint)handle,
                                         arr, (jint)0, (jint)len);
    (*env)->DeleteLocalRef(env, arr);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        goto done;
    }
    if (r == (jint)len) rc = 0;
    else {
        char msg[200] = "";
        read_last_error(env, msg, sizeof msg);
        __android_log_print(ANDROID_LOG_WARN, TAG,
                            "[steam-tls] write %zu bytes failed: %s", len, msg);
    }
done:
    if (attached && g_vm) (*g_vm)->DetachCurrentThread(g_vm);
    pthread_mutex_unlock(&g_lock);
    return rc;
}

int isaac_android_tls_read(int handle, void *buf, size_t cap) {
    int rc = -1;
    if (cap == 0) return 0;
    if (cap > 0x7fffffff) cap = 0x7fffffff;
    pthread_mutex_lock(&g_lock);
    int attached = 0;
    JNIEnv *env = get_env(&attached);
    if (!env || ensure_class(env) != 0) goto done;
    jbyteArray arr = (*env)->NewByteArray(env, (jsize)cap);
    if (!arr) {
        (*env)->ExceptionClear(env);
        goto done;
    }
    jint r = (*env)->CallStaticIntMethod(env, g_cls, g_read, (jint)handle,
                                         arr, (jint)cap);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        (*env)->DeleteLocalRef(env, arr);
        goto done;
    }
    if (r > 0) {
        (*env)->GetByteArrayRegion(env, arr, 0, r, (jbyte *)buf);
        if ((*env)->ExceptionCheck(env)) {
            (*env)->ExceptionClear(env);
            (*env)->DeleteLocalRef(env, arr);
            goto done;
        }
        rc = (int)r;
    } else if (r == 0) {
        rc = 0;
    } else {
        char msg[200] = "";
        read_last_error(env, msg, sizeof msg);
        __android_log_print(ANDROID_LOG_WARN, TAG, "[steam-tls] read failed: %s", msg);
    }
    (*env)->DeleteLocalRef(env, arr);
done:
    if (attached && g_vm) (*g_vm)->DetachCurrentThread(g_vm);
    pthread_mutex_unlock(&g_lock);
    return rc;
}

void isaac_android_tls_close(int handle) {
    pthread_mutex_lock(&g_lock);
    int attached = 0;
    JNIEnv *env = get_env(&attached);
    if (env && ensure_class(env) == 0) {
        (*env)->CallStaticVoidMethod(env, g_cls, g_close, (jint)handle);
        if ((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
    }
    if (attached && g_vm) (*g_vm)->DetachCurrentThread(g_vm);
    pthread_mutex_unlock(&g_lock);
}
