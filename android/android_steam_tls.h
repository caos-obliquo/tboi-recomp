/* TLS client for the Android Steam Cloud code.
 *
 * native_steamcm.c speaks the CM websocket / Web API / S3 HTTPS over these
 * four calls; android_steam_jni.c forwards them to org.tboi.recomp.SteamTls
 * (a platform SSLSocket with the system trust store).
 */
#ifndef ANDROID_STEAM_TLS_H
#define ANDROID_STEAM_TLS_H

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Called once from JNI_OnLoad with the JavaVM* (void* avoids jni.h here). */
void android_steam_jni_init(void *vm);

/* >= 0 handle on success, -1 on failure (err explains). */
int isaac_android_tls_open(const char *host, int port, int timeout_ms,
                           char *err, size_t errcap);

/* 0 on success, -1 on failure. */
int isaac_android_tls_write(int handle, const void *data, size_t len);

/* >0 bytes read, 0 on clean close, -1 on error/timeout. */
int isaac_android_tls_read(int handle, void *buf, size_t cap);

void isaac_android_tls_close(int handle);

#ifdef __cplusplus
}
#endif

#endif
