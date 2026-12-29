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
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>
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

static void steam_cloud_bridge_init(void *vm);
static int steam_cloud_bridge_warmup(JNIEnv *env);
static int android_in_run_now(void);

/* Explicit Java-thread warmup from android_steam_jni.c (definition is not in
 * android_steam_tls.h yet because that header is intentionally jni.h-free). */
int android_steam_jni_warmup(JNIEnv *env);

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM *vm, void *reserved) {
    (void)reserved;
    android_steam_jni_init((void *)vm);
    steam_cloud_bridge_init((void *)vm);
    /* Prewarm the SteamTls/NativeBridge JNI caches on the Java thread loading
     * this library. Never attach from here: if GetEnv fails, the explicit Java
     * startup warmup retries on a later Java thread. */
    JNIEnv *env = NULL;
    if (vm && (*vm)->GetEnv(vm, (void **)&env, JNI_VERSION_1_6) == JNI_OK &&
        env) {
        (void)android_steam_jni_warmup(env);
        (void)steam_cloud_bridge_warmup(env);
    }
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

typedef struct {
    int downloaded;
    int uploaded;
    int failed_slots;
    int is_push;
} steam_sync_slot_counts;

static void cloud_count_slot_status(int is_push, int status,
                                    int *downloaded, int *uploaded, int *failed);

static void steam_sync_slot(void *user, int slot, int status) {
    steam_sync_slot_counts *counts = (steam_sync_slot_counts *)user;
    if (counts) {
        cloud_count_slot_status(counts->is_push, status,
                                &counts->downloaded, &counts->uploaded,
                                &counts->failed_slots);
    }
    static const char *const names[] = {
        "empty", "same", "downloaded", "upload", "local-only", "failed",
        "deferred",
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

/* STEAM_CLOUD_HOST_BEGIN
 * Host-testable Steam Cloud state/persistence section. Everything between
 * these markers uses only libc/POSIX (no Android, JNI, or network calls) so
 * scripts/test_steam_cloud.py can compile it on the host. It stores only
 * settings/status counts and fixed categories: never token contents, account
 * identifiers, personal paths, or raw error strings. */
#ifndef O_CLOEXEC
#define O_CLOEXEC 0
#endif
#ifndef O_NOFOLLOW
#define O_NOFOLLOW 0
#endif

/* 0 = missing, 1 = private regular file, -1 = present but not private/regular. */
static int token_file_status(const char *path) {
    struct stat st;
    if (!path || stat(path, &st) != 0) return 0;
    if (!S_ISREG(st.st_mode)) return -1;
    if (st.st_uid != geteuid()) return -1;
    if ((st.st_mode & 0077) != 0) return -1;
    return 1;
}

#define CLOUD_SCHEMA_VERSION 1
#define CLOUD_SETTINGS_FILENAME "steam-cloud-settings.txt"
#define CLOUD_BACKUP_DIRNAME "steam-cloud-backup"
#define CLOUD_SYNC_STATE_FILENAME "steam-sync-state.txt"
#define CLOUD_STATUS_LEN 16
#define CLOUD_PROMPT_TIMEOUT_MS 30000

/* JNI return codes (magnitudes; entry points return 0 or negative). */
#define CLOUD_OK 0
#define CLOUD_ERR_NOT_READY 1
#define CLOUD_ERR_IN_RUN 2
#define CLOUD_ERR_BUSY 3
#define CLOUD_ERR_DISABLED 4
#define CLOUD_ERR_ENV_DISABLED 5
#define CLOUD_ERR_NO_TOKEN 6
#define CLOUD_ERR_TOKEN_INVALID 7
#define CLOUD_ERR_BAD_ARG 8
#define CLOUD_ERR_STALE_PROMPT 9
#define CLOUD_ERR_IO 10

/* Conflict policies. */
#define CLOUD_POLICY_ASK 0
#define CLOUD_POLICY_KEEP_LOCAL 1
#define CLOUD_POLICY_KEEP_REMOTE 2

/* Persisted last-result statuses. */
#define CLOUD_STATUS_NEVER 0
#define CLOUD_STATUS_SYNCED 1
#define CLOUD_STATUS_PARTIAL 2
#define CLOUD_STATUS_CONFLICT 3
#define CLOUD_STATUS_DEFERRED 4
#define CLOUD_STATUS_DISABLED 5
#define CLOUD_STATUS_FAILED 6

/* Fixed last-result error categories (no raw error strings). */
#define CLOUD_CAT_NONE 0
#define CLOUD_CAT_OFFLINE 1
#define CLOUD_CAT_TIMEOUT 2
#define CLOUD_CAT_NO_TOKEN 3
#define CLOUD_CAT_TOKEN_INVALID 4
#define CLOUD_CAT_SYNC_DISABLED 5
#define CLOUD_CAT_ENV_DISABLED 6
#define CLOUD_CAT_IN_RUN 7
#define CLOUD_CAT_CONFLICT 8
#define CLOUD_CAT_PARTIAL_FAILURE 9
#define CLOUD_CAT_STATE_CORRUPT 10
#define CLOUD_CAT_SAVE_INVALID 11
#define CLOUD_CAT_VERSION_MISMATCH 12

/* steamCloudStatus flags (index 1). */
#define CLOUD_FLAG_SYNC_ENABLED (1 << 0)
#define CLOUD_FLAG_ENV_DISABLED (1 << 1)
#define CLOUD_FLAG_TOKEN_PRESENT (1 << 2)
#define CLOUD_FLAG_TOKEN_VALID (1 << 3)
#define CLOUD_FLAG_IN_RUN (1 << 4)
#define CLOUD_FLAG_OPERATION_ACTIVE (1 << 5)
#define CLOUD_FLAG_CONFLICT_PENDING (1 << 6)
#define CLOUD_FLAG_SETTINGS_CORRUPT (1 << 7)

/* Live status (index 3). */
#define CLOUD_LIVE_NEVER 0
#define CLOUD_LIVE_IDLE 1
#define CLOUD_LIVE_RUNNING 2
#define CLOUD_LIVE_CONFLICT 3

/* How a run handles a conflict ask. */
#define CLOUD_ASK_MODE_NONE 0
#define CLOUD_ASK_MODE_POLICY 1
#define CLOUD_ASK_MODE_UI 2

/* Values the native ask hook returns to the patched upstream engine
 * (patches/0003-steamsync-conflict-defer.patch): 0 keeps the phone copy,
 * 1 uses the cloud copy, 2 defers the slot with no save/state/marker write.
 * Java-facing choices are 0=cancel, 1=keep_local, 2=keep_remote. */
#define CLOUD_ASK_RET_KEEP_LOCAL 0
#define CLOUD_ASK_RET_USE_CLOUD 1
#define CLOUD_ASK_RET_DEFER 2
#define CLOUD_ASK_CHOICE_CANCEL 0
#define CLOUD_ASK_CHOICE_KEEP_LOCAL 1
#define CLOUD_ASK_CHOICE_KEEP_REMOTE 2

/* Upstream return value after a deferred pull (patch 0003). */
#define CLOUD_SYNC_DEFERRED_RC (-3)

/* Upstream slot callback statuses (native_steamsync.h) and backup filenames. */
#define CLOUD_SLOT_DOWNLOADED 2
#define CLOUD_SLOT_UPLOAD 3
#define CLOUD_SLOT_FAILED 5
#define CLOUD_SLOT_DEFERRED 6
#define CLOUD_BACKUP_SLOTS 6
#define CLOUD_BACKUP_KEEP 5

typedef struct {
    int schema;
    int sync_enabled;
    int conflict_policy;
    int last_result_status;
    int last_result_error;
    int64_t last_result_epoch;
    int64_t last_success_epoch;
    int last_pulled;
    int last_pushed;
    int last_conflicts;
    int last_backups;
    int settings_corrupt;

    char app_dir[4096];
    char saves_dir[4096];
    int initialized;
    int shutting_down;
    int operation_active;
    int cancel_pending;
    int cancel_on_run;
    int (*cancel_poll)(void *);
    void *cancel_poll_user;
    int next_prompt_id;
    int pending_prompt_id;
    int64_t prompt_local_mtime;
    int64_t prompt_remote_mtime;
    int prompt_choice;
    int prompt_resolved;
} steam_cloud_state;

typedef struct {
    int rc;
    int downloaded;
    int uploaded;
    int failed_slots;
    int conflicts;
    int unresolved_conflict;
    int deferred;
    int backups;
    int transport_error;  /* CLOUD_CAT_NONE/OFFLINE/TIMEOUT */
    int skip_error;       /* CLOUD_CAT_* when precheck refused the run */
} cloud_attempt_result;

static const char *cloud_policy_name(int policy) {
    switch (policy) {
        case CLOUD_POLICY_KEEP_LOCAL: return "keep_local";
        case CLOUD_POLICY_KEEP_REMOTE: return "keep_remote";
        default: return "ask";
    }
}

static int cloud_parse_policy_name(const char *s, size_t n) {
    if (n == 3 && memcmp(s, "ask", 3) == 0) return CLOUD_POLICY_ASK;
    if (n == 10 && memcmp(s, "keep_local", 10) == 0) return CLOUD_POLICY_KEEP_LOCAL;
    if (n == 11 && memcmp(s, "keep_remote", 11) == 0) return CLOUD_POLICY_KEEP_REMOTE;
    return -1;
}

static int cloud_normalize_policy(int policy) {
    if (policy == CLOUD_POLICY_KEEP_LOCAL || policy == CLOUD_POLICY_KEEP_REMOTE)
        return policy;
    return CLOUD_POLICY_ASK;
}

static const char *cloud_status_name(int status) {
    static const char *const names[] = {
        "never", "synced", "partial", "conflict", "deferred", "disabled", "failed",
    };
    if (status >= 0 && status < (int)(sizeof names / sizeof names[0]))
        return names[status];
    return "failed";
}

static int cloud_parse_status_name(const char *s, size_t n) {
    static const char *const names[] = {
        "never", "synced", "partial", "conflict", "deferred", "disabled", "failed",
    };
    for (int i = 0; i < (int)(sizeof names / sizeof names[0]); ++i) {
        if (n == strlen(names[i]) && memcmp(s, names[i], n) == 0) return i;
    }
    return -1;
}

static const char *cloud_error_name(int error) {
    static const char *const names[] = {
        "none", "offline", "timeout", "no_token", "token_invalid",
        "sync_disabled", "env_disabled", "in_run", "conflict",
        "partial_failure", "state_corrupt", "save_invalid", "version_mismatch",
    };
    if (error >= 0 && error < (int)(sizeof names / sizeof names[0]))
        return names[error];
    return "none";
}

static int cloud_parse_error_name(const char *s, size_t n) {
    static const char *const names[] = {
        "none", "offline", "timeout", "no_token", "token_invalid",
        "sync_disabled", "env_disabled", "in_run", "conflict",
        "partial_failure", "state_corrupt", "save_invalid", "version_mismatch",
    };
    for (int i = 0; i < (int)(sizeof names / sizeof names[0]); ++i) {
        if (n == strlen(names[i]) && memcmp(s, names[i], n) == 0) return i;
    }
    return -1;
}

static void cloud_reset_persisted(steam_cloud_state *s) {
    s->schema = CLOUD_SCHEMA_VERSION;
    s->sync_enabled = 0;
    s->conflict_policy = CLOUD_POLICY_ASK;
    s->last_result_status = CLOUD_STATUS_NEVER;
    s->last_result_error = CLOUD_CAT_NONE;
    s->last_result_epoch = 0;
    s->last_success_epoch = 0;
    s->last_pulled = 0;
    s->last_pushed = 0;
    s->last_conflicts = 0;
    s->last_backups = 0;
    s->settings_corrupt = 0;
}

static void cloud_state_defaults(steam_cloud_state *s) {
    memset(s, 0, sizeof *s);
    cloud_reset_persisted(s);
    s->prompt_choice = -1;
}

static int cloud_path_join(char *out, size_t cap, const char *dir, const char *name) {
    if (!out || cap == 0 || !dir || !*dir || !name) return -1;
    int n = snprintf(out, cap, "%s/%s", dir, name);
    return (n > 0 && (size_t)n < cap) ? 0 : -1;
}

static int cloud_slice_bool(const char *v, size_t n, int *out) {
    if (n == 1 && (v[0] == '0' || v[0] == '1')) {
        *out = v[0] - '0';
        return 0;
    }
    return -1;
}

static int cloud_slice_uint64(const char *v, size_t n, uint64_t *out) {
    if (n == 0 || n > 18) return -1;
    uint64_t acc = 0;
    for (size_t i = 0; i < n; ++i) {
        if (v[i] < '0' || v[i] > '9') return -1;
        uint64_t d = (uint64_t)(v[i] - '0');
        if (acc > (UINT64_MAX - d) / 10u) return -1;
        acc = acc * 10u + d;
    }
    *out = acc;
    return 0;
}

static int cloud_parse_settings_buffer(steam_cloud_state *dest,
                                       const char *buf, size_t len) {
    steam_cloud_state tmp;
    unsigned seen = 0;
    cloud_reset_persisted(&tmp);
    if (!buf || len == 0) return -1;
    size_t pos = 0;
    while (pos < len) {
        size_t start = pos;
        while (pos < len && buf[pos] != '\n') {
            if (buf[pos] == '\0') return -1;
            ++pos;
        }
        size_t end = pos;
        if (pos < len && buf[pos] == '\n') ++pos;
        if (end == start) return -1;
        size_t eq = start;
        while (eq < end && buf[eq] != '=') ++eq;
        if (eq == start || eq >= end) return -1;
        const char *k = buf + start;
        size_t kn = eq - start;
        const char *v = buf + eq + 1;
        size_t vn = end - (eq + 1);
        unsigned bit = 0;
        uint64_t u = 0;
        int iv = 0;
        if (kn == 6 && memcmp(k, "schema", 6) == 0) { bit = 1u << 0; }
        else if (kn == 12 && memcmp(k, "sync_enabled", 12) == 0) { bit = 1u << 1; }
        else if (kn == 15 && memcmp(k, "conflict_policy", 15) == 0) { bit = 1u << 2; }
        else if (kn == 18 && memcmp(k, "last_result_status", 18) == 0) { bit = 1u << 3; }
        else if (kn == 17 && memcmp(k, "last_result_error", 17) == 0) { bit = 1u << 4; }
        else if (kn == 17 && memcmp(k, "last_result_epoch", 17) == 0) { bit = 1u << 5; }
        else if (kn == 18 && memcmp(k, "last_success_epoch", 18) == 0) { bit = 1u << 6; }
        else if (kn == 11 && memcmp(k, "last_pulled", 11) == 0) { bit = 1u << 7; }
        else if (kn == 11 && memcmp(k, "last_pushed", 11) == 0) { bit = 1u << 8; }
        else if (kn == 14 && memcmp(k, "last_conflicts", 14) == 0) { bit = 1u << 9; }
        else if (kn == 12 && memcmp(k, "last_backups", 12) == 0) { bit = 1u << 10; }
        else return -1;
        if (seen & bit) return -1;
        seen |= bit;
        switch (bit) {
            case (1u << 0):
                if (cloud_slice_uint64(v, vn, &u) != 0 ||
                    u != (uint64_t)CLOUD_SCHEMA_VERSION) return -1;
                tmp.schema = (int)u;
                break;
            case (1u << 1):
                if (cloud_slice_bool(v, vn, &iv) != 0) return -1;
                tmp.sync_enabled = iv;
                break;
            case (1u << 2) :
                iv = cloud_parse_policy_name(v, vn);
                if (iv < 0) return -1;
                tmp.conflict_policy = iv;
                break;
            case (1u << 3):
                iv = cloud_parse_status_name(v, vn);
                if (iv < 0) return -1;
                tmp.last_result_status = iv;
                break;
            case (1u << 4):
                iv = cloud_parse_error_name(v, vn);
                if (iv < 0) return -1;
                tmp.last_result_error = iv;
                break;
            case (1u << 5):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 4102444800ull) return -1;
                tmp.last_result_epoch = (int64_t)u;
                break;
            case (1u << 6):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 4102444800ull) return -1;
                tmp.last_success_epoch = (int64_t)u;
                break;
            case (1u << 7):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 100000000ull) return -1;
                tmp.last_pulled = (int)u;
                break;
            case (1u << 8):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 100000000ull) return -1;
                tmp.last_pushed = (int)u;
                break;
            case (1u << 9):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 100000000ull) return -1;
                tmp.last_conflicts = (int)u;
                break;
            case (1u << 10):
                if (cloud_slice_uint64(v, vn, &u) != 0 || u > 100000000ull) return -1;
                tmp.last_backups = (int)u;
                break;
            default:
                return -1;
        }
    }
    if (!(seen & (1u << 0))) return -1;
    *dest = tmp;
    return 0;
}

/* Returns 0 = loaded valid, 1 = missing (defaults), -1 = corrupt/insecure. */
static int cloud_settings_load(steam_cloud_state *s) {
    char path[4096];
    if (cloud_path_join(path, sizeof path, s->app_dir, CLOUD_SETTINGS_FILENAME) != 0)
        return -1;
    int fd = open(path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (fd < 0) {
        if (errno == ENOENT) return 1;
        return -1;
    }
    struct stat st;
    if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) ||
        st.st_uid != geteuid() || (st.st_mode & 0077) != 0 ||
        st.st_size <= 0 || (uint64_t)st.st_size >= 4096u) {
        close(fd);
        return -1;
    }
    char buf[4096];
    size_t len = 0;
    while (len < (size_t)st.st_size) {
        ssize_t n = read(fd, buf + len, (size_t)st.st_size - len);
        if (n < 0) { if (errno == EINTR) continue; close(fd); return -1; }
        if (n == 0) break;
        len += (size_t)n;
    }
    close(fd);
    if (len != (size_t)st.st_size) return -1;
    steam_cloud_state parsed;
    if (cloud_parse_settings_buffer(&parsed, buf, len) != 0) return -1;
    s->schema = parsed.schema;
    s->sync_enabled = parsed.sync_enabled;
    s->conflict_policy = parsed.conflict_policy;
    s->last_result_status = parsed.last_result_status;
    s->last_result_error = parsed.last_result_error;
    s->last_result_epoch = parsed.last_result_epoch;
    s->last_success_epoch = parsed.last_success_epoch;
    s->last_pulled = parsed.last_pulled;
    s->last_pushed = parsed.last_pushed;
    s->last_conflicts = parsed.last_conflicts;
    s->last_backups = parsed.last_backups;
    s->settings_corrupt = 0;
    return 0;
}

static int cloud_write_all(int fd, const char *data, size_t len) {
    size_t off = 0;
    while (off < len) {
        ssize_t n = write(fd, data + off, len - off);
        if (n < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (n == 0) return -1;
        off += (size_t)n;
    }
    return 0;
}

static int cloud_settings_save(steam_cloud_state *s) {
    if (!s || !s->initialized) return -CLOUD_ERR_NOT_READY;
    char path[4096], tmp[4096];
    if (cloud_path_join(path, sizeof path, s->app_dir, CLOUD_SETTINGS_FILENAME) != 0)
        return -CLOUD_ERR_IO;
    if (snprintf(tmp, sizeof tmp, "%s.tmp", path) >= (int)sizeof tmp)
        return -CLOUD_ERR_IO;
    char content[1024];
    int n = snprintf(content, sizeof content,
        "schema=%d\n"
        "sync_enabled=%d\n"
        "conflict_policy=%s\n"
        "last_result_status=%s\n"
        "last_result_error=%s\n"
        "last_result_epoch=%lld\n"
        "last_success_epoch=%lld\n"
        "last_pulled=%d\n"
        "last_pushed=%d\n"
        "last_conflicts=%d\n"
        "last_backups=%d\n",
        CLOUD_SCHEMA_VERSION, s->sync_enabled ? 1 : 0,
        cloud_policy_name(s->conflict_policy),
        cloud_status_name(s->last_result_status),
        cloud_error_name(s->last_result_error),
        (long long)s->last_result_epoch, (long long)s->last_success_epoch,
        s->last_pulled, s->last_pushed, s->last_conflicts, s->last_backups);
    if (n <= 0 || (size_t)n >= sizeof content) return -CLOUD_ERR_IO;
    int fd = open(tmp, O_WRONLY | O_CREAT | O_TRUNC | O_NOFOLLOW | O_CLOEXEC, 0600);
    if (fd < 0) return -CLOUD_ERR_IO;
    int ok = 1;
    if (fchmod(fd, 0600) != 0) ok = 0;
    if (ok && cloud_write_all(fd, content, (size_t)n) != 0) ok = 0;
    if (ok && fsync(fd) != 0) ok = 0;
    if (close(fd) != 0) ok = 0;
    if (ok && rename(tmp, path) != 0) ok = 0;
    if (!ok) {
        (void)unlink(tmp);
        return -CLOUD_ERR_IO;
    }
    int dfd = open(s->app_dir, O_RDONLY | O_CLOEXEC);
    if (dfd >= 0) {
        (void)fsync(dfd);
        close(dfd);
    }
    s->settings_corrupt = 0;
    return CLOUD_OK;
}

static void cloud_state_init(steam_cloud_state *s, const char *app_dir,
                             const char *saves_dir) {
    cloud_state_defaults(s);
    if (app_dir && *app_dir && strlen(app_dir) < sizeof s->app_dir)
        snprintf(s->app_dir, sizeof s->app_dir, "%s", app_dir);
    if (saves_dir && *saves_dir && strlen(saves_dir) < sizeof s->saves_dir)
        snprintf(s->saves_dir, sizeof s->saves_dir, "%s", saves_dir);
    if (!s->app_dir[0]) return;
    s->initialized = 1;
    int rc = cloud_settings_load(s);
    if (rc == 1) {
        /* Missing file: safe defaults, no corruption flag. */
        cloud_reset_persisted(s);
    } else if (rc != 0) {
        char path[4096], aside[4096];
        cloud_reset_persisted(s);
        s->settings_corrupt = 1;
        if (cloud_path_join(path, sizeof path, s->app_dir, CLOUD_SETTINGS_FILENAME) == 0 &&
            snprintf(aside, sizeof aside, "%s.corrupt", path) < (int)sizeof aside) {
            (void)rename(path, aside);
        }
    }
}

static int cloud_token_state_for_dir(const char *app_dir) {
    char tokpath[4096];
    if (!app_dir || !*app_dir) return 0;
    if (snprintf(tokpath, sizeof tokpath, "%s/steam-token.txt", app_dir) >=
        (int)sizeof tokpath) return 0;
    return token_file_status(tokpath);
}

static void cloud_prompt_reset(steam_cloud_state *s) {
    s->pending_prompt_id = 0;
    s->prompt_local_mtime = 0;
    s->prompt_remote_mtime = 0;
    s->prompt_choice = -1;
    s->prompt_resolved = 0;
}

static void cloud_cancel_prompt_choice(steam_cloud_state *s) {
    if (!s || s->pending_prompt_id == 0) return;
    s->prompt_choice = CLOUD_ASK_CHOICE_CANCEL;
    s->prompt_resolved = 1;
}

/* Run start / shutdown: cancel any pending prompt and flag the active attempt
 * so the next stage defers without mutating saves. */
static int cloud_cancel_for_run(steam_cloud_state *s) {
    if (!s || !s->initialized) return 0;
    s->cancel_pending = 1;
    cloud_cancel_prompt_choice(s);
    return 1;
}

/* Whether a run-start observation should cancel the current sync attempt.
 * Automatic startup/quit runs leave cancel_on_run=0 and must not be cancelled
 * by a stale in-run poll; a pending conflict prompt is always cancelled when a
 * run starts. Manual attempts opt in with cancel_on_run=1. */
static int cloud_should_cancel_for_run(const steam_cloud_state *s, int in_run) {
    if (!s || !s->initialized || !in_run) return 0;
    if (s->pending_prompt_id != 0) return 1;
    return s->cancel_on_run != 0 && s->operation_active != 0;
}

static int cloud_prompt_begin(steam_cloud_state *s, int64_t local_mtime,
                              int64_t remote_mtime) {
    if (!s || !s->initialized || s->pending_prompt_id != 0) return 0;
    s->next_prompt_id++;
    if (s->next_prompt_id <= 0) s->next_prompt_id = 1;
    s->pending_prompt_id = s->next_prompt_id;
    s->prompt_local_mtime = local_mtime;
    s->prompt_remote_mtime = remote_mtime;
    s->prompt_choice = -1;
    s->prompt_resolved = 0;
    return s->pending_prompt_id;
}

static int cloud_prompt_is_current(const steam_cloud_state *s, int prompt_id) {
    if (!s || prompt_id <= 0) return 0;
    if (!s->initialized || s->pending_prompt_id == 0 ||
        s->pending_prompt_id != prompt_id || s->prompt_resolved)
        return 0;
    return 1;
}

static int cloud_resolve_prompt(steam_cloud_state *s, int prompt_id, int choice) {
    if (!s || prompt_id <= 0 || choice < 0 || choice > 2) return -CLOUD_ERR_BAD_ARG;
    if (!cloud_prompt_is_current(s, prompt_id)) return -CLOUD_ERR_STALE_PROMPT;
    s->prompt_choice = choice;
    s->prompt_resolved = 1;
    return CLOUD_OK;
}

static int cloud_prompt_abort(steam_cloud_state *s, int prompt_id) {
    if (!s || s->pending_prompt_id == 0 || s->pending_prompt_id != prompt_id)
        return -CLOUD_ERR_STALE_PROMPT;
    cloud_prompt_reset(s);
    return CLOUD_OK;
}

static int cloud_prompt_wait(steam_cloud_state *s, pthread_mutex_t *mu,
                             pthread_cond_t *cv, int prompt_id, int timeout_ms) {
    int choice = CLOUD_ASK_CHOICE_CANCEL;
    if (!s || !mu || !cv || prompt_id <= 0) return CLOUD_ASK_CHOICE_CANCEL;
    if (s->pending_prompt_id != prompt_id) return CLOUD_ASK_CHOICE_CANCEL;
    if (timeout_ms < 0) timeout_ms = 0;
    struct timespec deadline;
    clock_gettime(CLOCK_REALTIME, &deadline);
    deadline.tv_sec += timeout_ms / 1000;
    deadline.tv_nsec += (long)(timeout_ms % 1000) * 1000000L;
    if (deadline.tv_nsec >= 1000000000L) {
        deadline.tv_sec += 1;
        deadline.tv_nsec -= 1000000000L;
    }
    while (s->pending_prompt_id == prompt_id && !s->prompt_resolved) {
        if (s->cancel_pending) {
            cloud_cancel_prompt_choice(s);
            break;
        }
        if (s->cancel_poll && s->cancel_poll(s->cancel_poll_user)) {
            s->cancel_pending = 1;
            cloud_cancel_prompt_choice(s);
            break;
        }
        struct timespec now, slice;
        clock_gettime(CLOCK_REALTIME, &now);
        if (now.tv_sec > deadline.tv_sec ||
            (now.tv_sec == deadline.tv_sec && now.tv_nsec >= deadline.tv_nsec))
            break;
        slice = now;
        slice.tv_nsec += 100L * 1000000L;
        if (slice.tv_nsec >= 1000000000L) {
            slice.tv_sec += 1;
            slice.tv_nsec -= 1000000000L;
        }
        if (slice.tv_sec > deadline.tv_sec ||
            (slice.tv_sec == deadline.tv_sec && slice.tv_nsec > deadline.tv_nsec)) {
            slice = deadline;
        }
        int rc = pthread_cond_timedwait(cv, mu, &slice);
        if (rc == ETIMEDOUT) continue;
        if (rc != 0) break;
    }
    if (s->pending_prompt_id == prompt_id) {
        if (s->prompt_resolved && s->prompt_choice >= CLOUD_ASK_CHOICE_CANCEL &&
            s->prompt_choice <= CLOUD_ASK_CHOICE_KEEP_REMOTE)
            choice = s->prompt_choice;
        cloud_prompt_reset(s);
    }
    return choice;
}

static int cloud_parse_digits(const char *p, int n, int *out) {
    int v = 0;
    for (int i = 0; i < n; ++i) {
        if (p[i] < '0' || p[i] > '9') return -1;
        v = v * 10 + (p[i] - '0');
    }
    *out = v;
    return 0;
}

static int64_t cloud_parse_desc_mtime(const char *desc) {
    if (!desc) return 0;
    const char *p = desc;
    while (*p == ' ' || *p == '\t') ++p;
    /* Upstream describe_time() emits localtime "%Y-%m-%d %H:%M". Accept only
     * a valid round-tripped local date-time so callers get real epoch mtimes. */
    if (strlen(p) == 16 && p[4] == '-' && p[7] == '-' && p[10] == ' ' &&
        p[13] == ':') {
        int y = 0, mo = 0, d = 0, hh = 0, mm = 0;
        if (cloud_parse_digits(p, 4, &y) == 0 &&
            cloud_parse_digits(p + 5, 2, &mo) == 0 &&
            cloud_parse_digits(p + 8, 2, &d) == 0 &&
            cloud_parse_digits(p + 11, 2, &hh) == 0 &&
            cloud_parse_digits(p + 14, 2, &mm) == 0) {
            struct tm tm;
            memset(&tm, 0, sizeof tm);
            tm.tm_year = y - 1900;
            tm.tm_mon = mo - 1;
            tm.tm_mday = d;
            tm.tm_hour = hh;
            tm.tm_min = mm;
            tm.tm_sec = 0;
            tm.tm_isdst = -1;
            time_t t = mktime(&tm);
            if (t != (time_t)-1) {
                struct tm chk;
                if (localtime_r(&t, &chk) != NULL &&
                    chk.tm_year == y - 1900 && chk.tm_mon == mo - 1 &&
                    chk.tm_mday == d && chk.tm_hour == hh && chk.tm_min == mm &&
                    chk.tm_sec == 0) {
                    int64_t epoch = (int64_t)t;
                    if (epoch >= 1000000000ll && epoch <= 4102444800ll)
                        return epoch;
                }
            }
        }
    }
    /* Fallback: a 10-digit epoch embedded in an arbitrary description. */
    p = desc;
    while (*p && (*p < '0' || *p > '9')) ++p;
    if (!*p) return 0;
    int digits = 0;
    int64_t v = 0;
    while (p[digits] >= '0' && p[digits] <= '9' && digits < 12) {
        v = v * 10 + (p[digits] - '0');
        ++digits;
    }
    if (digits == 10 && v >= 1000000000ll && v <= 4102444800ll) return v;
    return 0;
}

static int cloud_ask_mode(int manual, int policy) {
    if (!manual) return CLOUD_ASK_MODE_NONE;
    return policy == CLOUD_POLICY_ASK ? CLOUD_ASK_MODE_UI : CLOUD_ASK_MODE_POLICY;
}

/* Java prompt choice -> upstream patched ask return value. */
static int cloud_ask_return_for_choice(int choice) {
    if (choice == CLOUD_ASK_CHOICE_KEEP_REMOTE) return CLOUD_ASK_RET_USE_CLOUD;
    if (choice == CLOUD_ASK_CHOICE_KEEP_LOCAL) return CLOUD_ASK_RET_KEEP_LOCAL;
    return CLOUD_ASK_RET_DEFER;
}

/* Automatic startup/quit path: never prompts, always defers on a conflict. */
static int cloud_auto_conflict_return(void) {
    return CLOUD_ASK_RET_DEFER;
}

/* The upstream sync baseline (saves/steam-sync-state.txt) is the actual cache
 * that lets the engine tell local/cloud changes apart. Missing, empty,
 * unreadable, or non-regular state must never authorize an explicit policy
 * overwrite, even when the settings file still has old timestamps. */
static int cloud_sync_state_present(const steam_cloud_state *s) {
    if (!s || !s->saves_dir[0]) return 0;
    char path[4096];
    if (cloud_path_join(path, sizeof path, s->saves_dir,
                        CLOUD_SYNC_STATE_FILENAME) != 0)
        return 0;
    int fd = open(path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (fd < 0) return 0;
    struct stat st;
    if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) || st.st_size <= 0) {
        close(fd);
        return 0;
    }
    char buf[512];
    ssize_t n;
    do {
        n = read(fd, buf, sizeof buf);
    } while (n < 0 && errno == EINTR);
    close(fd);
    if (n <= 0) return 0;
    for (ssize_t i = 0; i < n; ++i) {
        if (buf[i] == '\0') return 0;
    }
    return 1;
}

static int cloud_explicit_policy_choice(const steam_cloud_state *s, int policy) {
    if (!s || !s->initialized) return CLOUD_ASK_RET_DEFER;
    if (policy != CLOUD_POLICY_KEEP_LOCAL && policy != CLOUD_POLICY_KEEP_REMOTE)
        return CLOUD_ASK_RET_DEFER;
    /* A missing corrupt/unreadable sync cache/baseline is a conflict, never
     * permission to overwrite. */
    if (!cloud_sync_state_present(s)) return CLOUD_ASK_RET_DEFER;
    return policy == CLOUD_POLICY_KEEP_LOCAL ? CLOUD_ASK_RET_KEEP_LOCAL
                                             : CLOUD_ASK_RET_USE_CLOUD;
}

static int cloud_request_manual(steam_cloud_state *s, int env_disabled,
                                int in_run, int token_state) {
    if (!s || !s->initialized) return -CLOUD_ERR_NOT_READY;
    if (in_run) return -CLOUD_ERR_IN_RUN;
    if (s->operation_active || s->pending_prompt_id != 0 || s->shutting_down)
        return -CLOUD_ERR_BUSY;
    if (env_disabled) return -CLOUD_ERR_ENV_DISABLED;
    if (!s->sync_enabled) return -CLOUD_ERR_DISABLED;
    if (token_state == 0) return -CLOUD_ERR_NO_TOKEN;
    if (token_state < 0) return -CLOUD_ERR_TOKEN_INVALID;
    s->operation_active = 1;
    s->cancel_pending = 0;
    s->cancel_on_run = 1;
    return CLOUD_OK;
}

/* Slot status counting for the sync logs/result snapshot. A pull's
 * ISAAC_SYNC_SLOT_UPLOAD means "pending upload at exit", not an upload that
 * happened, so only a push run counts uploaded slots. */
static void cloud_count_slot_status(int is_push, int status,
                                    int *downloaded, int *uploaded, int *failed) {
    if (!downloaded || !uploaded || !failed) return;
    if (status == CLOUD_SLOT_DOWNLOADED) (*downloaded)++;
    else if (status == CLOUD_SLOT_UPLOAD) {
        if (is_push) (*uploaded)++;
    } else if (status == CLOUD_SLOT_FAILED) (*failed)++;
    else if (status == CLOUD_SLOT_DEFERRED) { /* counted as a conflict by ask */ }
}

/* Copy the engine slot-callback counts into an attempt result. Pulls report
 * pending-upload slots as UPLOAD, so only a push run's uploaded count is
 * meaningful; failed_slots applies to either direction. */
static void cloud_apply_slot_counts(cloud_attempt_result *r, int rc,
                                    int downloaded, int uploaded,
                                    int failed_slots) {
    if (!r) return;
    r->rc = rc;
    r->downloaded = downloaded;
    r->uploaded = uploaded;
    r->failed_slots = failed_slots;
}

static int cloud_clamp_int(int v) {
    if (v < 0) return 0;
    return v;
}

static int cloud_clamp_epoch(int64_t v) {
    if (v <= 0) return 0;
    if (v > (int64_t)INT_MAX) return INT_MAX;
    return (int)v;
}

static void cloud_fill_status(const steam_cloud_state *s, int env_disabled,
                              int in_run, int token_state,
                              int out[CLOUD_STATUS_LEN]) {
    for (int i = 0; i < CLOUD_STATUS_LEN; ++i) out[i] = 0;
    out[0] = CLOUD_SCHEMA_VERSION;
    if (!s || !s->initialized) return;
    int flags = 0;
    if (s->sync_enabled) flags |= CLOUD_FLAG_SYNC_ENABLED;
    if (env_disabled) flags |= CLOUD_FLAG_ENV_DISABLED;
    if (token_state != 0) flags |= CLOUD_FLAG_TOKEN_PRESENT;
    if (token_state == 1) flags |= CLOUD_FLAG_TOKEN_VALID;
    if (in_run) flags |= CLOUD_FLAG_IN_RUN;
    if (s->operation_active) flags |= CLOUD_FLAG_OPERATION_ACTIVE;
    if (s->pending_prompt_id != 0) flags |= CLOUD_FLAG_CONFLICT_PENDING;
    if (s->settings_corrupt) flags |= CLOUD_FLAG_SETTINGS_CORRUPT;
    out[1] = flags;
    out[2] = s->conflict_policy;
    if (s->pending_prompt_id != 0) out[3] = CLOUD_LIVE_CONFLICT;
    else if (s->operation_active) out[3] = CLOUD_LIVE_RUNNING;
    else if (s->last_result_status == CLOUD_STATUS_NEVER) out[3] = CLOUD_LIVE_NEVER;
    else out[3] = CLOUD_LIVE_IDLE;
    out[4] = s->last_result_status;
    out[5] = s->last_result_error;
    out[6] = cloud_clamp_epoch(s->last_result_epoch);
    out[7] = cloud_clamp_epoch(s->last_success_epoch);
    out[8] = cloud_clamp_int(s->last_pulled);
    out[9] = cloud_clamp_int(s->last_pushed);
    out[10] = cloud_clamp_int(s->last_conflicts);
    out[11] = cloud_clamp_int(s->last_backups);
    out[12] = s->pending_prompt_id;
    out[13] = s->pending_prompt_id ? cloud_clamp_epoch(s->prompt_local_mtime) : 0;
    out[14] = s->pending_prompt_id ? cloud_clamp_epoch(s->prompt_remote_mtime) : 0;
    out[15] = 0;
}

static int cloud_set_enabled(steam_cloud_state *s, int enabled) {
    if (!s || !s->initialized) return -CLOUD_ERR_NOT_READY;
    if (enabled != 0 && enabled != 1) return -CLOUD_ERR_BAD_ARG;
    steam_cloud_state cand = *s;
    cand.sync_enabled = enabled;
    cand.settings_corrupt = 0;
    int rc = cloud_settings_save(&cand);
    if (rc != CLOUD_OK) return rc;
    s->sync_enabled = enabled;
    s->settings_corrupt = 0;
    return CLOUD_OK;
}

static int cloud_set_policy(steam_cloud_state *s, int policy) {
    if (!s || !s->initialized) return -CLOUD_ERR_NOT_READY;
    int normalized = cloud_normalize_policy(policy);
    steam_cloud_state cand = *s;
    cand.conflict_policy = normalized;
    cand.settings_corrupt = 0;
    int rc = cloud_settings_save(&cand);
    if (rc != CLOUD_OK) return rc;
    s->conflict_policy = normalized;
    s->settings_corrupt = 0;
    return CLOUD_OK;
}

static int cloud_finish_attempt(steam_cloud_state *s, int64_t now,
                                const cloud_attempt_result *r) {
    if (!s || !s->initialized) return -CLOUD_ERR_NOT_READY;
    if (!r) return -CLOUD_ERR_BAD_ARG;
    int status = CLOUD_STATUS_FAILED;
    int error = CLOUD_CAT_NONE;
    if (r->skip_error != CLOUD_CAT_NONE) {
        error = r->skip_error;
        switch (error) {
            case CLOUD_CAT_ENV_DISABLED:
            case CLOUD_CAT_SYNC_DISABLED:
            case CLOUD_CAT_NO_TOKEN:
            case CLOUD_CAT_TOKEN_INVALID:
                status = CLOUD_STATUS_DISABLED;
                break;
            case CLOUD_CAT_IN_RUN:
                status = CLOUD_STATUS_DEFERRED;
                break;
            default:
                status = CLOUD_STATUS_FAILED;
                break;
        }
    } else if (r->unresolved_conflict || r->conflicts > 0) {
        /* Any conflict (deferred or resolved) must not claim a clean sync or
         * advance last_success_epoch. */
        status = CLOUD_STATUS_CONFLICT;
        error = CLOUD_CAT_CONFLICT;
    } else if (r->deferred || r->rc == CLOUD_SYNC_DEFERRED_RC) {
        status = CLOUD_STATUS_DEFERRED;
        error = CLOUD_CAT_IN_RUN;
    } else if (r->rc != 0 || r->failed_slots > 0) {
        if (r->downloaded > 0 || r->uploaded > 0) {
            status = CLOUD_STATUS_PARTIAL;
            error = CLOUD_CAT_PARTIAL_FAILURE;
        } else if (r->conflicts > 0) {
            status = CLOUD_STATUS_CONFLICT;
            error = CLOUD_CAT_CONFLICT;
        } else {
            status = CLOUD_STATUS_FAILED;
            error = r->transport_error == CLOUD_CAT_TIMEOUT
                        ? CLOUD_CAT_TIMEOUT : CLOUD_CAT_OFFLINE;
        }
    } else {
        status = CLOUD_STATUS_SYNCED;
        error = CLOUD_CAT_NONE;
        s->last_success_epoch = now;
    }
    s->last_result_status = status;
    s->last_result_error = error;
    s->last_result_epoch = now;
    s->last_pulled = cloud_clamp_int(r->downloaded);
    s->last_pushed = cloud_clamp_int(r->uploaded);
    s->last_conflicts = cloud_clamp_int(r->conflicts);
    s->last_backups = cloud_clamp_int(r->backups);
    s->operation_active = 0;
    s->cancel_pending = 0;
    s->cancel_on_run = 0;
    cloud_prompt_reset(s);
    return cloud_settings_save(s);
}

/* Automatic startup pull / clean-quit push gate. An unresolved conflict (the
 * last finished result is conflict) blocks the automatic clean-quit push so
 * local saves are never uploaded over an unresolved conflict; the user resolves
 * it explicitly from the Cloud menu first. The startup pull stays allowed so
 * the engine can detect a conflict (and defer without mutating saves). */
static int cloud_auto_sync_blocked(const steam_cloud_state *s, int push) {
    if (!s || !s->initialized || !push) return 0;
    return s->last_result_status == CLOUD_STATUS_CONFLICT ? 1 : 0;
}

static int cloud_copy_save_file(const char *src, const char *dst) {
    int in = open(src, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (in < 0) return errno == ENOENT ? 1 : -1;
    struct stat st;
    if (fstat(in, &st) != 0 || !S_ISREG(st.st_mode)) {
        close(in);
        return -1;
    }
    int out = open(dst, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0600);
    if (out < 0) {
        close(in);
        return -1;
    }
    int ok = 1;
    if (fchmod(out, 0600) != 0) ok = 0;
    char buf[65536];
    while (ok) {
        ssize_t n = read(in, buf, sizeof buf);
        if (n < 0) {
            if (errno == EINTR) continue;
            ok = 0;
            break;
        }
        if (n == 0) break;
        if (cloud_write_all(out, buf, (size_t)n) != 0) {
            ok = 0;
            break;
        }
    }
    if (ok && fsync(out) != 0) ok = 0;
    if (close(out) != 0) ok = 0;
    close(in);
    if (!ok) {
        (void)unlink(dst);
        return -1;
    }
    return 0;
}

static const char *const cloud_backup_slot_names[CLOUD_BACKUP_SLOTS] = {
    "persistentgamedata1.dat", "persistentgamedata2.dat",
    "persistentgamedata3.dat", "gamestate1.dat",
    "gamestate2.dat", "gamestate3.dat",
};

/* Re-read the backup copy and require an exact byte match with the source
 * before it is counted as a valid pre-operation backup. */
static int cloud_verify_copy(const char *src, const char *dst) {
    int a = open(src, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (a < 0) return -1;
    int b = open(dst, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (b < 0) { close(a); return -1; }
    struct stat sa, sb;
    int ok = 1;
    if (fstat(a, &sa) != 0 || fstat(b, &sb) != 0 ||
        !S_ISREG(sa.st_mode) || !S_ISREG(sb.st_mode) ||
        sa.st_size != sb.st_size) {
        ok = 0;
    }
    char ba[16384], bb[16384];
    while (ok) {
        ssize_t na = read(a, ba, sizeof ba);
        if (na < 0) { if (errno == EINTR) continue; ok = 0; break; }
        if (na == 0) break;
        size_t off = 0;
        while (off < (size_t)na) {
            ssize_t nb = read(b, bb + off, (size_t)na - off);
            if (nb < 0) { if (errno == EINTR) continue; ok = 0; break; }
            if (nb == 0) { ok = 0; break; }
            off += (size_t)nb;
        }
        if (!ok) break;
        if (memcmp(ba, bb, (size_t)na) != 0) { ok = 0; break; }
    }
    if (ok) {
        char extra;
        ssize_t nb;
        do { nb = read(b, &extra, 1); } while (nb < 0 && errno == EINTR);
        if (nb != 0) ok = 0;
    }
    close(a);
    close(b);
    return ok ? 0 : -1;
}

typedef struct {
    char name[64];
    char stamp[17];
    int suffix;
} cloud_backup_entry;

/* Parse only our own backup directory names: YYYYMMDDTHHMMSSZ with an
 * optional collision suffix -N. Anything else is never a prune candidate. */
static int cloud_backup_name_parse(const char *name, char *stamp, int *suffix) {
    if (!name || strlen(name) < 16 || strlen(name) >= 64) return 0;
    for (int i = 0; i < 16; ++i) {
        char c = name[i];
        int ok = (i == 8) ? (c == 'T') : (i == 15) ? (c == 'Z')
                                                    : (c >= '0' && c <= '9');
        if (!ok) return 0;
    }
    memcpy(stamp, name, 16);
    stamp[16] = 0;
    if (name[16] == 0) { *suffix = 0; return 1; }
    if (name[16] != '-' || name[17] == 0) return 0;
    int val = 0, digits = 0;
    for (const char *p = name + 17; *p; ++p) {
        if (*p < '0' || *p > '9' || ++digits > 4) return 0;
        val = val * 10 + (*p - '0');
    }
    *suffix = val;
    return 1;
}

static int cloud_backup_entry_cmp_desc(const void *pa, const void *pb) {
    const cloud_backup_entry *a = (const cloud_backup_entry *)pa;
    const cloud_backup_entry *b = (const cloud_backup_entry *)pb;
    int c = strcmp(a->stamp, b->stamp);
    if (c != 0) return -c;
    if (a->suffix > b->suffix) return -1;
    if (a->suffix < b->suffix) return 1;
    return 0;
}

static int cloud_backup_dir_owned(const char *path) {
    struct stat st;
    if (lstat(path, &st) != 0 || !S_ISDIR(st.st_mode)) return 0;
    if (st.st_uid != geteuid() || (st.st_mode & 0077) != 0) return 0;
    char mp[4096];
    if (cloud_path_join(mp, sizeof mp, path, "manifest.txt") != 0) return 0;
    if (lstat(mp, &st) != 0 || !S_ISREG(st.st_mode)) return 0;
    if (st.st_uid != geteuid() || (st.st_mode & 0077) != 0 ||
        st.st_size <= 0) return 0;
    return 1;
}

/* Remove one old backup directory only when every entry inside is one of the
 * known slot files or the manifest; unknown content is left untouched. */
static int cloud_backup_dir_remove(const char *dir) {
    DIR *d = opendir(dir);
    if (!d) return -1;
    int known_all = 1;
    struct dirent *ent;
    while ((ent = readdir(d)) != NULL) {
        if (!strcmp(ent->d_name, ".") || !strcmp(ent->d_name, "..")) continue;
        int known = !strcmp(ent->d_name, "manifest.txt");
        for (int i = 0; i < CLOUD_BACKUP_SLOTS && !known; ++i) {
            if (!strcmp(ent->d_name, cloud_backup_slot_names[i])) known = 1;
        }
        if (!known) { known_all = 0; break; }
    }
    closedir(d);
    if (!known_all) return -1;
    char p[4096];
    for (int i = 0; i < CLOUD_BACKUP_SLOTS; ++i) {
        if (cloud_path_join(p, sizeof p, dir, cloud_backup_slot_names[i]) == 0)
            (void)unlink(p);
    }
    if (cloud_path_join(p, sizeof p, dir, "manifest.txt") == 0)
        (void)unlink(p);
    return rmdir(dir);
}

/* Newest-N retention for the timestamped backups in base. Best-effort: a
 * prune failure never fails the backup that was just written. */
static void cloud_prune_backups(const char *base, int keep) {
    if (!base || !*base || keep < 0) return;
    DIR *d = opendir(base);
    if (!d) return;
    cloud_backup_entry entries[256];
    int count = 0;
    struct dirent *ent;
    while ((ent = readdir(d)) != NULL) {
        if (count >= (int)(sizeof entries / sizeof entries[0])) break;
        cloud_backup_entry e;
        memset(&e, 0, sizeof e);
        if (!cloud_backup_name_parse(ent->d_name, e.stamp, &e.suffix)) continue;
        if (snprintf(e.name, sizeof e.name, "%s", ent->d_name) >=
            (int)sizeof e.name) continue;
        char full[4096];
        if (cloud_path_join(full, sizeof full, base, e.name) != 0) continue;
        if (!cloud_backup_dir_owned(full)) continue;
        entries[count++] = e;
    }
    closedir(d);
    if (count <= keep) return;
    qsort(entries, (size_t)count, sizeof entries[0], cloud_backup_entry_cmp_desc);
    for (int i = keep; i < count; ++i) {
        char full[4096];
        if (cloud_path_join(full, sizeof full, base, entries[i].name) != 0)
            continue;
        (void)cloud_backup_dir_remove(full);
    }
}

/* Best-effort rollback of a backup directory this attempt created. Unlinks
 * only the slot files this attempt copied and the manifest it created, then
 * rmdir. Never called on a pre-existing directory. */
static void cloud_backup_abort_dir(const char *dir, const int *copied,
                                   const char *manifest_path,
                                   int manifest_created) {
    if (!dir || !*dir) return;
    char p[4096];
    if (copied) {
        for (int i = 0; i < CLOUD_BACKUP_SLOTS; ++i) {
            if (!copied[i]) continue;
            if (cloud_path_join(p, sizeof p, dir, cloud_backup_slot_names[i]) == 0)
                (void)unlink(p);
        }
    }
    if (manifest_created && manifest_path && *manifest_path)
        (void)unlink(manifest_path);
    (void)rmdir(dir);
}

/* Copies all six local synced slot files (persistentgamedata1..3.dat and
 * gamestate1..3.dat, matching upstream SLOTS) into
 * <app_dir>/steam-cloud-backup/<UTC-stamp>/ before an explicit replace and
 * writes a metadata-only manifest. Returns copied file count or -1. */
static int cloud_backup_saves(const char *app_dir, const char *saves_dir,
                              const char *operation, int64_t now_epoch) {
    if (!app_dir || !*app_dir || !saves_dir || !*saves_dir) return -1;
    char base[4096];
    if (cloud_path_join(base, sizeof base, app_dir, CLOUD_BACKUP_DIRNAME) != 0)
        return -1;
    if (mkdir(base, 0700) != 0 && errno != EEXIST) return -1;
    struct stat bst;
    if (lstat(base, &bst) != 0 || !S_ISDIR(bst.st_mode) ||
        bst.st_uid != geteuid() || (bst.st_mode & 0077) != 0)
        return -1;
    time_t tt = (time_t)now_epoch;
    struct tm tmv;
    if (!gmtime_r(&tt, &tmv)) return -1;
    char stamp[32];
    int sn = snprintf(stamp, sizeof stamp, "%04d%02d%02dT%02d%02d%02dZ",
                      tmv.tm_year + 1900, tmv.tm_mon + 1, tmv.tm_mday,
                      tmv.tm_hour, tmv.tm_min, tmv.tm_sec);
    if (sn <= 0 || (size_t)sn >= sizeof stamp) return -1;
    char dir[4096];
    int made = 0;
    for (int attempt = 0; attempt < 100; ++attempt) {
        int n;
        if (attempt == 0)
            n = snprintf(dir, sizeof dir, "%s/%s", base, stamp);
        else
            n = snprintf(dir, sizeof dir, "%s/%s-%d", base, stamp, attempt);
        if (n <= 0 || (size_t)n >= sizeof dir) return -1;
        if (mkdir(dir, 0700) == 0) { made = 1; break; }
        if (errno != EEXIST) return -1;
    }
    if (!made) return -1;
    (void)chmod(dir, 0700);
    int copies = 0;
    int copied[CLOUD_BACKUP_SLOTS];
    memset(copied, 0, sizeof copied);
    char mp[4096];
    mp[0] = 0;
    int manifest_created = 0;
    int mp_joined = (cloud_path_join(mp, sizeof mp, dir, "manifest.txt") == 0);
    for (int slot = 0; slot < CLOUD_BACKUP_SLOTS; ++slot) {
        const char *name = cloud_backup_slot_names[slot];
        char src[4096], dst[4096];
        if (cloud_path_join(src, sizeof src, saves_dir, name) != 0 ||
            cloud_path_join(dst, sizeof dst, dir, name) != 0) {
            cloud_backup_abort_dir(dir, copied, mp, manifest_created);
            return -1;
        }
        int cr = cloud_copy_save_file(src, dst);
        if (cr < 0) {
            cloud_backup_abort_dir(dir, copied, mp, manifest_created);
            return -1;
        }
        if (cr == 0) {
            if (cloud_verify_copy(src, dst) != 0) {
                (void)unlink(dst);
                cloud_backup_abort_dir(dir, copied, mp, manifest_created);
                return -1;
            }
            copies++;
            copied[slot] = 1;
        }
    }
    const char *op = "sync";
    if (operation && strcmp(operation, "pull") == 0) op = "pull";
    else if (operation && strcmp(operation, "push") == 0) op = "push";
    char manifest[512];
    int mn = snprintf(manifest, sizeof manifest,
                      "schema=1\nside=local\noperation=%s\nstamp=%s\n",
                      op, stamp);
    if (mn <= 0 || (size_t)mn >= sizeof manifest) {
        cloud_backup_abort_dir(dir, copied, mp, manifest_created);
        return -1;
    }
    for (int slot = 0; slot < CLOUD_BACKUP_SLOTS; ++slot) {
        if (!copied[slot]) continue;
        int add = snprintf(manifest + mn, sizeof manifest - (size_t)mn,
                           "slot=%d\n", slot + 1);
        if (add <= 0 || (size_t)add >= sizeof manifest - (size_t)mn) {
            cloud_backup_abort_dir(dir, copied, mp, manifest_created);
            return -1;
        }
        mn += add;
    }
    int add = snprintf(manifest + mn, sizeof manifest - (size_t)mn,
                       "copies=%d\n", copies);
    if (add <= 0 || (size_t)add >= sizeof manifest - (size_t)mn) {
        cloud_backup_abort_dir(dir, copied, mp, manifest_created);
        return -1;
    }
    mn += add;
    if (!mp_joined) {
        cloud_backup_abort_dir(dir, copied, mp, manifest_created);
        return -1;
    }
    int mfd = open(mp, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0600);
    if (mfd < 0) {
        cloud_backup_abort_dir(dir, copied, mp, manifest_created);
        return -1;
    }
    manifest_created = 1;
    int ok = 1;
    if (fchmod(mfd, 0600) != 0) ok = 0;
    if (ok && cloud_write_all(mfd, manifest, (size_t)mn) != 0) ok = 0;
    if (ok && fsync(mfd) != 0) ok = 0;
    if (close(mfd) != 0) ok = 0;
    if (!ok) {
        cloud_backup_abort_dir(dir, copied, mp, manifest_created);
        return -1;
    }
    /* Keep the newest five verified local backups; older timestamped
     * directories owned by us are pruned best-effort. */
    cloud_prune_backups(base, CLOUD_BACKUP_KEEP);
    return copies;
}
/* STEAM_CLOUD_HOST_END */

/* ---- Steam Cloud menu runtime (Task 3.6 native side) -------------------- */
static steam_cloud_state g_steam_cloud;
static pthread_mutex_t g_steam_cloud_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t g_steam_cloud_cond = PTHREAD_COND_INITIALIZER;
static pthread_mutex_t g_cloud_worker_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_t g_cloud_worker_thread;
static int g_cloud_worker_joinable;
static int g_cloud_worker_finished;

/* STEAM_CLOUD_BRIDGE_HOST_BEGIN
 * Host-testable NativeBridge JNI cache/notification section. Caches the
 * org.tboi.recomp.NativeBridge class and steamCloudOnConflict(IJJ)V method
 * from a Java thread so the native Steam sync worker never calls FindClass. */
#define CLOUD_BRIDGE_CLASS "org/tboi/recomp/NativeBridge"
#define CLOUD_BRIDGE_METHOD "steamCloudOnConflict"
#define CLOUD_BRIDGE_SIG "(IJJ)V"

static JavaVM *g_cloud_vm;
static jclass g_cloud_bridge_cls;
static jmethodID g_cloud_bridge_method;
static int g_cloud_bridge_ready;
static pthread_mutex_t g_cloud_bridge_lock = PTHREAD_MUTEX_INITIALIZER;

static void steam_cloud_bridge_init(void *vm) {
    pthread_mutex_lock(&g_cloud_bridge_lock);
    g_cloud_vm = (JavaVM *)vm;
    pthread_mutex_unlock(&g_cloud_bridge_lock);
}

/* Populates the NativeBridge bridge cache. MUST be called only from a Java
 * thread (JNI_OnLoad's loading thread or the explicit Java warmup); FindClass
 * cannot resolve app classes from an attached native worker thread. All or
 * nothing so a partial lookup is never cached. Caller holds the bridge lock. */
static int steam_cloud_bridge_cache_locked(JNIEnv *env) {
    if (g_cloud_bridge_ready) return 1;
    if (!env) return 0;
    jclass c = (*env)->FindClass(env, CLOUD_BRIDGE_CLASS);
    if (!c) {
        (*env)->ExceptionClear(env);
        return 0;
    }
    jmethodID method = (*env)->GetStaticMethodID(
        env, c, CLOUD_BRIDGE_METHOD, CLOUD_BRIDGE_SIG);
    if (!method) {
        (*env)->ExceptionClear(env);
        (*env)->DeleteLocalRef(env, c);
        return 0;
    }
    jclass global = (jclass)(*env)->NewGlobalRef(env, c);
    (*env)->DeleteLocalRef(env, c);
    if (!global) {
        (*env)->ExceptionClear(env);
        return 0;
    }
    g_cloud_bridge_cls = global;
    g_cloud_bridge_method = method;
    g_cloud_bridge_ready = 1;
    return 1;
}

static int steam_cloud_bridge_warmup(JNIEnv *env) {
    int ok;
    pthread_mutex_lock(&g_cloud_bridge_lock);
    ok = steam_cloud_bridge_cache_locked(env);
    pthread_mutex_unlock(&g_cloud_bridge_lock);
    return ok;
}

/* Worker-thread resolution: reuse the fully cached refs only, never call
 * FindClass, and fail closed until the Java-thread warmup completes. Caller
 * holds g_cloud_bridge_lock. */
static int steam_cloud_bridge_resolve(JNIEnv *env) {
    (void)env;
    return (g_cloud_bridge_ready && g_cloud_bridge_cls &&
            g_cloud_bridge_method) ? 1 : 0;
}

/* Posts a conflict prompt request to the Java UI thread. The Java method only
 * posts to Handler(Looper.getMainLooper()); no save/file work happens here. */
static int steam_cloud_notify_java(int prompt_id, int64_t local_mtime,
                                   int64_t remote_mtime) {
    int ok = 0;
    int attached = 0;
    JNIEnv *env = NULL;
    pthread_mutex_lock(&g_cloud_bridge_lock);
    if (g_cloud_vm && steam_cloud_bridge_resolve(NULL)) {
        jint ge = (*g_cloud_vm)->GetEnv(g_cloud_vm, (void **)&env, JNI_VERSION_1_6);
        if (ge != JNI_OK &&
            (*g_cloud_vm)->AttachCurrentThread(g_cloud_vm, (void **)&env, NULL) == JNI_OK) {
            attached = 1;
        }
        if (env) {
            (*env)->CallStaticVoidMethod(env, g_cloud_bridge_cls, g_cloud_bridge_method,
                                         (jint)prompt_id, (jlong)local_mtime,
                                         (jlong)remote_mtime);
            if ((*env)->ExceptionCheck(env)) {
                (*env)->ExceptionClear(env);
            } else {
                ok = 1;
            }
        }
        if (attached && g_cloud_vm) (*g_cloud_vm)->DetachCurrentThread(g_cloud_vm);
    }
    pthread_mutex_unlock(&g_cloud_bridge_lock);
    return ok;
}
/* STEAM_CLOUD_BRIDGE_HOST_END */

static void steam_cloud_log_last_result(void) {
    int status = CLOUD_STATUS_NEVER;
    int error = CLOUD_CAT_NONE;
    int pulled = 0, pushed = 0, conflicts = 0, backups = 0;
    pthread_mutex_lock(&g_steam_cloud_lock);
    if (g_steam_cloud.initialized) {
        status = g_steam_cloud.last_result_status;
        error = g_steam_cloud.last_result_error;
        pulled = g_steam_cloud.last_pulled;
        pushed = g_steam_cloud.last_pushed;
        conflicts = g_steam_cloud.last_conflicts;
        backups = g_steam_cloud.last_backups;
    }
    pthread_mutex_unlock(&g_steam_cloud_lock);
    fprintf(stderr, "[steam-cloud] result status=%d error=%d pulled=%d pushed=%d "
                    "conflicts=%d backups=%d\n",
            status, error, pulled, pushed, conflicts, backups);
    fflush(stderr);
}

typedef struct {
    cloud_attempt_result *result;
    int manual;
    int policy;
} steam_sync_ask_ctx;

static int steam_sync_in_run_poll(void *user) {
    (void)user;
    return android_in_run_now();
}

/* Cancellation predicate passed to the patched upstream engine (patch 0003):
 * checked before prompt/mutation stages so a run start or shutdown defers
 * with no save write. Manual runs cancel on in-run; automatic startup/quit
 * cancels only on shutdown/cancel requests. */
static int steam_sync_cancel_requested(void *user) {
    (void)user;
    int cancel = 0;
    int check_run = 0;
    pthread_mutex_lock(&g_steam_cloud_lock);
    if (!g_steam_cloud.initialized || g_steam_cloud.shutting_down ||
        g_steam_cloud.cancel_pending) {
        cancel = 1;
    }
    check_run = g_steam_cloud.cancel_on_run;
    pthread_mutex_unlock(&g_steam_cloud_lock);
    if (!cancel && check_run && android_in_run_now()) cancel = 1;
    return cancel;
}

/* Conflict ask hook (verified upstream signature, extended by patch 0003):
 * int (*isaac_steamsync_ask_fn)(void *user, const char *slot,
 *                               const char *local_desc, const char *cloud_desc)
 * Runs on the sync worker only. It never writes saves or files; UI mode
 * marshals a prompt id/timestamps to Java and waits on the condition variable.
 * Return (upstream): 0 = keep the phone copy, 1 = use the cloud copy,
 * 2 = defer/skip this slot with no save/state/marker mutation. */
static int steam_sync_ask(void *user, const char *slot,
                          const char *local_desc, const char *cloud_desc) {
    (void)slot;
    steam_sync_ask_ctx *ctx = (steam_sync_ask_ctx *)user;
    if (!ctx || !ctx->result) return CLOUD_ASK_RET_DEFER;
    ctx->result->conflicts++;
    int mode = cloud_ask_mode(ctx->manual, ctx->policy);
    if (ctx->manual && android_in_run_now()) {
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
        return CLOUD_ASK_RET_DEFER;
    }
    if (mode == CLOUD_ASK_MODE_NONE) {
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
        return cloud_auto_conflict_return();
    }
    if (mode == CLOUD_ASK_MODE_POLICY) {
        pthread_mutex_lock(&g_steam_cloud_lock);
        int cancelled = !g_steam_cloud.initialized || g_steam_cloud.shutting_down ||
                        g_steam_cloud.cancel_pending;
        int decision = cancelled ? CLOUD_ASK_RET_DEFER
                                 : cloud_explicit_policy_choice(&g_steam_cloud,
                                                                ctx->policy);
        pthread_mutex_unlock(&g_steam_cloud_lock);
        if (android_in_run_now() || decision == CLOUD_ASK_RET_DEFER) {
            ctx->result->unresolved_conflict = 1;
            ctx->result->deferred = 1;
            return CLOUD_ASK_RET_DEFER;
        }
        return decision;
    }
    int64_t local_m = cloud_parse_desc_mtime(local_desc);
    int64_t remote_m = cloud_parse_desc_mtime(cloud_desc);
    pthread_mutex_lock(&g_steam_cloud_lock);
    int prompt_id = cloud_prompt_begin(&g_steam_cloud, local_m, remote_m);
    pthread_mutex_unlock(&g_steam_cloud_lock);
    if (prompt_id <= 0) {
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
        return CLOUD_ASK_RET_DEFER;
    }
    if (!steam_cloud_notify_java(prompt_id, local_m, remote_m)) {
        pthread_mutex_lock(&g_steam_cloud_lock);
        (void)cloud_prompt_abort(&g_steam_cloud, prompt_id);
        pthread_mutex_unlock(&g_steam_cloud_lock);
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
        return CLOUD_ASK_RET_DEFER;
    }
    pthread_mutex_lock(&g_steam_cloud_lock);
    int choice = cloud_prompt_wait(&g_steam_cloud, &g_steam_cloud_lock,
                                   &g_steam_cloud_cond, prompt_id,
                                   CLOUD_PROMPT_TIMEOUT_MS);
    int cancelled = !g_steam_cloud.initialized || g_steam_cloud.shutting_down ||
                    g_steam_cloud.cancel_pending;
    pthread_mutex_unlock(&g_steam_cloud_lock);
    if (cancelled || android_in_run_now()) {
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
        return CLOUD_ASK_RET_DEFER;
    }
    int ret = cloud_ask_return_for_choice(choice);
    if (ret == CLOUD_ASK_RET_DEFER) {
        ctx->result->unresolved_conflict = 1;
        ctx->result->deferred = 1;
    }
    return ret;
}

/* Runs the existing sync engine with optional manual conflict handling. The
 * token is always resolved from the app-private internal game directory. */
static int steam_sync_run_options(int push, const char *internal_game, const char *saves,
                                  int manual, int policy, cloud_attempt_result *result) {
    int tstate = -1;
    char tokpath[4096];
    if (!internal_game ||
        snprintf(tokpath, sizeof tokpath, "%s/steam-token.txt", internal_game) >=
            (int)sizeof tokpath) {
        fprintf(stderr, "[steam-sync] %s: token path unavailable (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        if (result) result->skip_error = CLOUD_CAT_NO_TOKEN;
        return -1;
    }
    tstate = token_file_status(tokpath);
    if (tstate == 0) {
        fprintf(stderr, "[steam-sync] %s: no token file (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        if (result) result->skip_error = CLOUD_CAT_NO_TOKEN;
        return -1;
    }
    if (tstate < 0) {
        fprintf(stderr, "[steam-sync] %s: token file not private or invalid (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        if (result) result->skip_error = CLOUD_CAT_TOKEN_INVALID;
        return -1;
    }
    uint64_t steamid = 0;
    char token[1000];
    char err[256] = "";
    if (isaac_steamsync_read_token(tokpath, &steamid, token, sizeof token, err, sizeof err) != 0) {
        fprintf(stderr, "[steam-sync] %s: token unreadable (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        memset(token, 0, sizeof token);
        if (result) result->skip_error = CLOUD_CAT_TOKEN_INVALID;
        return -1;
    }
    fprintf(stderr, "[steam-sync] %s: token present\n", push ? "push" : "pull");
    fflush(stderr);

    steam_sync_slot_counts slot_counts;
    memset(&slot_counts, 0, sizeof slot_counts);
    slot_counts.is_push = push ? 1 : 0;
    steam_sync_ask_ctx ask_ctx;
    memset(&ask_ctx, 0, sizeof ask_ctx);
    ask_ctx.result = result;
    ask_ctx.manual = manual;
    ask_ctx.policy = policy;

    isaac_steamcm_set_log(steam_sync_log, NULL);
    isaac_steamsync_set_log(steam_sync_log, NULL);
    isaac_steamsync_set_slot_fn(steam_sync_slot, &slot_counts);
    isaac_steamsync_set_own_fn(steam_sync_own, NULL);
    /* Both manual and automatic paths install the ask hook so a conflict can
     * defer cleanly (patch 0003; automatic mode never waits for UI input). */
    isaac_steamsync_set_ask(steam_sync_ask, &ask_ctx);
    isaac_steamsync_set_cancel(steam_sync_cancel_requested, NULL);

    struct timespec started;
    clock_gettime(CLOCK_MONOTONIC, &started);

    isaac_steamsync_cfg cfg;
    memset(&cfg, 0, sizeof cfg);
    cfg.save_dir = saves;
    cfg.steamid = steamid;
    cfg.token = token;
    cfg.prompt = 1;
    cfg.timeout_ms = 20000;
    cfg.keep_pull_marker = 0;
    int rc = push ? isaac_steamsync_push(&cfg) : isaac_steamsync_pull(&cfg);
    struct timespec ended;
    clock_gettime(CLOCK_MONOTONIC, &ended);
    long elapsed_ms = (ended.tv_sec - started.tv_sec) * 1000L +
                      (ended.tv_nsec - started.tv_nsec) / 1000000L;
    if (result) {
        cloud_apply_slot_counts(result, rc, slot_counts.downloaded,
                                slot_counts.uploaded, slot_counts.failed_slots);
        if (rc == CLOUD_SYNC_DEFERRED_RC) result->deferred = 1;
        if (rc != 0 && rc != CLOUD_SYNC_DEFERRED_RC &&
            result->transport_error == CLOUD_CAT_NONE) {
            result->transport_error = elapsed_ms >= 19000L ? CLOUD_CAT_TIMEOUT
                                                           : CLOUD_CAT_OFFLINE;
        }
    }
    isaac_steamsync_set_ask(NULL, NULL);
    isaac_steamsync_set_cancel(NULL, NULL);
    isaac_steamsync_set_slot_fn(steam_sync_slot, NULL);
    fprintf(stderr, "[steam-sync] %s done: rc=%d\n", push ? "push" : "pull", rc);
    fflush(stderr);
    memset(token, 0, sizeof token);
    return rc;
}

/* Automatic startup pull / clean-quit push: consults persisted sync_enabled
 * (default off), keeps ISAAC_STEAM_SYNC=0 as the hard override, never waits on
 * UI, and skips/defer when another operation is active or shutting down. */
static int steam_sync_run(int push, const char *internal_game, const char *saves) {
    if (steam_sync_disabled()) {
        fprintf(stderr, "[steam-sync] %s: disabled by environment (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return 0;
    }
    int init = 0, enabled = 0, busy = 0, shutting = 0, conflict_blocked = 0;
    pthread_mutex_lock(&g_steam_cloud_lock);
    init = g_steam_cloud.initialized;
    if (init) {
        enabled = g_steam_cloud.sync_enabled ? 1 : 0;
        busy = g_steam_cloud.operation_active;
        shutting = g_steam_cloud.shutting_down;
        /* An unresolved conflict must not be papered over by the automatic
         * clean-quit push: the user resolves it from the Cloud menu first. */
        conflict_blocked = cloud_auto_sync_blocked(&g_steam_cloud, push);
        if (enabled && !busy && !shutting && !conflict_blocked) {
            g_steam_cloud.operation_active = 1;
            g_steam_cloud.cancel_pending = 0;
            g_steam_cloud.cancel_on_run = 0;
            g_steam_cloud.cancel_poll = steam_sync_in_run_poll;
        }
    }
    pthread_mutex_unlock(&g_steam_cloud_lock);
    if (!init) {
        fprintf(stderr, "[steam-sync] %s: cloud state unavailable (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return -1;
    }
    if (!enabled) {
        fprintf(stderr, "[steam-sync] %s: disabled by setting (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return 0;
    }
    if (shutting) {
        fprintf(stderr, "[steam-sync] %s: shutting down (sync skipped)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return 0;
    }
    if (busy) {
        fprintf(stderr, "[steam-sync] %s: operation active (auto sync deferred)\n",
                push ? "push" : "pull");
        fflush(stderr);
        return 0;
    }
    if (conflict_blocked) {
        fprintf(stderr, "[steam-sync] push: unresolved conflict (auto sync deferred)\n");
        fflush(stderr);
        return 0;
    }
    cloud_attempt_result res;
    memset(&res, 0, sizeof res);
    res.transport_error = CLOUD_CAT_NONE;
    int rc = steam_sync_run_options(push, internal_game, saves, 0,
                                    CLOUD_POLICY_ASK, &res);
    res.rc = rc;
    pthread_mutex_lock(&g_steam_cloud_lock);
    if (g_steam_cloud.initialized) {
        (void)cloud_finish_attempt(&g_steam_cloud, (int64_t)time(NULL), &res);
    } else {
        g_steam_cloud.operation_active = 0;
    }
    pthread_mutex_unlock(&g_steam_cloud_lock);
    steam_cloud_log_last_result();
    return rc;
}

typedef struct {
    int push;
    char internal_game[4096];
    char saves[4096];
} steam_cloud_job;

static void steam_cloud_worker_mark_finished(void) {
    pthread_t self = pthread_self();
    pthread_mutex_lock(&g_cloud_worker_lock);
    /* Only the registered worker may mark its own slot finished; an old
     * worker exiting late can never mark a newer worker. */
    if (g_cloud_worker_joinable && pthread_equal(g_cloud_worker_thread, self))
        g_cloud_worker_finished = 1;
    pthread_mutex_unlock(&g_cloud_worker_lock);
}

static void steam_cloud_worker_finish(cloud_attempt_result *res) {
    pthread_mutex_lock(&g_steam_cloud_lock);
    if (g_steam_cloud.initialized) {
        (void)cloud_finish_attempt(&g_steam_cloud, (int64_t)time(NULL), res);
    } else {
        g_steam_cloud.operation_active = 0;
        cloud_prompt_reset(&g_steam_cloud);
    }
    /* Mark finished in the same locked transition that clears
     * operation_active so a new request cannot race the old worker handle. */
    steam_cloud_worker_mark_finished();
    pthread_mutex_unlock(&g_steam_cloud_lock);
    steam_cloud_log_last_result();
}

/* Caller holds g_steam_cloud_lock. Takes a finished worker handle so it can be
 * joined after releasing the state lock. */
static int steam_cloud_take_finished_worker(pthread_t *out) {
    int have = 0;
    pthread_mutex_lock(&g_cloud_worker_lock);
    if (g_cloud_worker_joinable && g_cloud_worker_finished) {
        if (out) *out = g_cloud_worker_thread;
        g_cloud_worker_joinable = 0;
        g_cloud_worker_finished = 0;
        have = 1;
    }
    pthread_mutex_unlock(&g_cloud_worker_lock);
    return have;
}

static void *steam_cloud_worker(void *arg) {
    steam_cloud_job *job = (steam_cloud_job *)arg;
    if (!job) {
        steam_cloud_worker_mark_finished();
        return NULL;
    }
    int init = 0, enabled = 0, policy = CLOUD_POLICY_ASK, shutting = 0;
    pthread_mutex_lock(&g_steam_cloud_lock);
    init = g_steam_cloud.initialized;
    if (init) {
        enabled = g_steam_cloud.sync_enabled ? 1 : 0;
        policy = g_steam_cloud.conflict_policy;
        shutting = g_steam_cloud.shutting_down;
        g_steam_cloud.cancel_poll = steam_sync_in_run_poll;
    }
    pthread_mutex_unlock(&g_steam_cloud_lock);

    cloud_attempt_result res;
    memset(&res, 0, sizeof res);
    res.transport_error = CLOUD_CAT_NONE;
    if (!init) {
        free(job);
        steam_cloud_worker_finish(&res);
        return NULL;
    }
    int env_disabled = steam_sync_disabled();
    int in_run = android_in_run_now();
    int token_state = cloud_token_state_for_dir(job->internal_game);
    int skip = CLOUD_CAT_NONE;
    if (shutting) skip = CLOUD_CAT_SYNC_DISABLED;
    else if (in_run) skip = CLOUD_CAT_IN_RUN;
    else if (env_disabled) skip = CLOUD_CAT_ENV_DISABLED;
    else if (!enabled) skip = CLOUD_CAT_SYNC_DISABLED;
    else if (token_state == 0) skip = CLOUD_CAT_NO_TOKEN;
    else if (token_state < 0) skip = CLOUD_CAT_TOKEN_INVALID;
    if (skip != CLOUD_CAT_NONE) {
        res.skip_error = skip;
        steam_cloud_worker_finish(&res);
        free(job);
        return NULL;
    }

    int64_t now = (int64_t)time(NULL);
    int backups = cloud_backup_saves(job->internal_game, job->saves,
                                     job->push ? "push" : "pull", now);
    if (backups < 0) {
        res.skip_error = CLOUD_CAT_SAVE_INVALID;
        steam_cloud_worker_finish(&res);
        free(job);
        return NULL;
    }
    res.backups = backups;
    /* Re-check after the backup stage: a run may have started while the
     * files were copied, and must defer before any network/save mutation. */
    if (android_in_run_now()) {
        res.skip_error = CLOUD_CAT_IN_RUN;
        steam_cloud_worker_finish(&res);
        free(job);
        return NULL;
    }
    int rc = steam_sync_run_options(job->push, job->internal_game, job->saves,
                                    1, policy, &res);
    res.rc = rc;
    steam_cloud_worker_finish(&res);
    free(job);
    return NULL;
}

static jint steam_cloud_request_manual(int push) {
    int env_disabled = steam_sync_disabled();
    int in_run = android_in_run_now();
    int token_state = 0;
    int rc = CLOUD_ERR_NOT_READY;
    steam_cloud_job *job = (steam_cloud_job *)calloc(1, sizeof *job);
    if (!job) return (jint)(-CLOUD_ERR_IO);
    for (;;) {
        pthread_mutex_lock(&g_steam_cloud_lock);
        /* Reap a finished previous worker before creating the next one. Its
         * finished flag was set while operation_active was cleared, so when
         * operation_active==0 a finished handle is safe to join here (outside
         * the state lock) and not overwrite. */
        pthread_t old_thread;
        if (steam_cloud_take_finished_worker(&old_thread)) {
            pthread_mutex_unlock(&g_steam_cloud_lock);
            pthread_join(old_thread, NULL);
            continue;
        }
        if (g_steam_cloud.initialized) {
            token_state = cloud_token_state_for_dir(g_steam_cloud.app_dir);
        }
        rc = cloud_request_manual(&g_steam_cloud, env_disabled, in_run, token_state);
        if (rc == CLOUD_OK) {
            job->push = push;
            snprintf(job->internal_game, sizeof job->internal_game, "%s",
                     g_steam_cloud.app_dir);
            snprintf(job->saves, sizeof job->saves, "%s",
                     g_steam_cloud.saves_dir);
            g_steam_cloud.cancel_poll = steam_sync_in_run_poll;
            pthread_t worker;
            int started = 0;
            pthread_mutex_lock(&g_cloud_worker_lock);
            g_cloud_worker_finished = 0;
            if (pthread_create(&worker, NULL, steam_cloud_worker, job) == 0) {
                g_cloud_worker_thread = worker;
                g_cloud_worker_joinable = 1;
                started = 1;
            }
            pthread_mutex_unlock(&g_cloud_worker_lock);
            if (!started) {
                if (g_steam_cloud.initialized) g_steam_cloud.operation_active = 0;
                rc = -CLOUD_ERR_IO;
            }
        }
        pthread_mutex_unlock(&g_steam_cloud_lock);
        break;
    }
    if (rc != CLOUD_OK) {
        free(job);
        return (jint)rc;
    }
    return (jint)CLOUD_OK;
}

static void steam_cloud_shutdown(void) {
    pthread_mutex_lock(&g_steam_cloud_lock);
    g_steam_cloud.shutting_down = 1;
    g_steam_cloud.cancel_pending = 1;
    cloud_cancel_prompt_choice(&g_steam_cloud);
    pthread_cond_broadcast(&g_steam_cloud_cond);
    pthread_mutex_unlock(&g_steam_cloud_lock);

    /* Join any in-flight manual worker after cancellation so no
     * save-mutating worker can outlive Java_start. */
    pthread_t thread;
    int have = 0;
    pthread_mutex_lock(&g_cloud_worker_lock);
    if (g_cloud_worker_joinable) {
        thread = g_cloud_worker_thread;
        g_cloud_worker_joinable = 0;
        g_cloud_worker_finished = 0;
        have = 1;
    }
    pthread_mutex_unlock(&g_cloud_worker_lock);
    if (have) pthread_join(thread, NULL);

    pthread_mutex_lock(&g_steam_cloud_lock);
    if (g_steam_cloud.initialized) {
        g_steam_cloud.operation_active = 0;
        g_steam_cloud.cancel_pending = 0;
        g_steam_cloud.cancel_on_run = 0;
        cloud_prompt_reset(&g_steam_cloud);
        g_steam_cloud.initialized = 0;
    }
    pthread_mutex_unlock(&g_steam_cloud_lock);
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudStatus(JNIEnv *env, jclass cls,
                                                   jintArray out) {
    (void)cls;
    if (out == NULL) return (jint)(-CLOUD_ERR_BAD_ARG);
    jsize len = (*env)->GetArrayLength(env, out);
    if (len < CLOUD_STATUS_LEN) {
        if (len > 0) {
            jint zeros[CLOUD_STATUS_LEN];
            memset(zeros, 0, sizeof zeros);
            (*env)->SetIntArrayRegion(env, out, 0, len, zeros);
        }
        return (jint)(-CLOUD_ERR_BAD_ARG);
    }
    int env_disabled = steam_sync_disabled();
    int in_run = android_in_run_now();
    int token_state = 0;
    int buf[CLOUD_STATUS_LEN];
    pthread_mutex_lock(&g_steam_cloud_lock);
    if (g_steam_cloud.initialized) {
        token_state = cloud_token_state_for_dir(g_steam_cloud.app_dir);
        g_steam_cloud.cancel_poll = steam_sync_in_run_poll;
        if (cloud_should_cancel_for_run(&g_steam_cloud, in_run)) {
            if (cloud_cancel_for_run(&g_steam_cloud))
                pthread_cond_broadcast(&g_steam_cloud_cond);
        }
    }
    cloud_fill_status(&g_steam_cloud, env_disabled, in_run, token_state, buf);
    pthread_mutex_unlock(&g_steam_cloud_lock);
    jint jbuf[CLOUD_STATUS_LEN];
    for (int i = 0; i < CLOUD_STATUS_LEN; ++i) jbuf[i] = (jint)buf[i];
    (*env)->SetIntArrayRegion(env, out, 0, CLOUD_STATUS_LEN, jbuf);
    return (jint)CLOUD_OK;
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudSetEnabled(JNIEnv *env, jclass cls,
                                                       jboolean enabled) {
    (void)env; (void)cls;
    if (enabled != JNI_TRUE && enabled != JNI_FALSE)
        return (jint)(-CLOUD_ERR_BAD_ARG);
    pthread_mutex_lock(&g_steam_cloud_lock);
    int rc = cloud_set_enabled(&g_steam_cloud, enabled == JNI_TRUE ? 1 : 0);
    pthread_mutex_unlock(&g_steam_cloud_lock);
    return (jint)rc;
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudSetPolicy(JNIEnv *env, jclass cls,
                                                      jint policy) {
    (void)env; (void)cls;
    pthread_mutex_lock(&g_steam_cloud_lock);
    int rc = cloud_set_policy(&g_steam_cloud, (int)policy);
    pthread_mutex_unlock(&g_steam_cloud_lock);
    return (jint)rc;
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudPullNow(JNIEnv *env, jclass cls) {
    (void)env; (void)cls;
    return steam_cloud_request_manual(0);
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudPushNow(JNIEnv *env, jclass cls) {
    (void)env; (void)cls;
    return steam_cloud_request_manual(1);
}

/* Explicit Java-thread warmup called from IsaacActivity.onCreate (in addition
 * to the JNI_OnLoad prewarm). Caches SteamTls and NativeBridge handles; the
 * native sync worker reuses them and never calls FindClass. Returns 0 only
 * when both caches are complete. */
JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamJniWarmup(JNIEnv *env, jclass cls) {
    (void)cls;
    if (!env) return (jint)-1;
    int tls_rc = android_steam_jni_warmup(env);
    int bridge_ok = steam_cloud_bridge_warmup(env);
    return (tls_rc == 0 && bridge_ok) ? (jint)0 : (jint)-1;
}

JNIEXPORT jint JNICALL
Java_org_tboi_recomp_NativeBridge_steamCloudResolveConflict(JNIEnv *env, jclass cls,
                                                            jint promptId, jint choice) {
    (void)env; (void)cls;
    if (choice < 0 || choice > 2) return (jint)(-CLOUD_ERR_BAD_ARG);
    /* Re-check before applying a choice: a run may have started while the
     * prompt was on screen. Cancel/defer instead of mutating saves. */
    int in_run = android_in_run_now();
    pthread_mutex_lock(&g_steam_cloud_lock);
    int rc;
    if (in_run) {
        /* Validate the prompt id before cancelling so a stale/unknown answer
         * cannot cancel or flag a newer prompt. */
        if (promptId <= 0) {
            rc = -CLOUD_ERR_BAD_ARG;
        } else if (!cloud_prompt_is_current(&g_steam_cloud, (int)promptId)) {
            rc = -CLOUD_ERR_STALE_PROMPT;
        } else {
            (void)cloud_cancel_for_run(&g_steam_cloud);
            rc = -CLOUD_ERR_IN_RUN;
        }
    } else {
        rc = cloud_resolve_prompt(&g_steam_cloud, (int)promptId, (int)choice);
    }
    pthread_cond_broadcast(&g_steam_cloud_cond);
    pthread_mutex_unlock(&g_steam_cloud_lock);
    return (jint)rc;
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
    /* Top-level menu ids (reference screen ids; not memory offsets).
     * An unreadable menu manager (-1) is NOT a menu: on device the MenuManager
     * global reads -1 in a run, and the pre-repagination reader treated only
     * the explicit ids below as blocking, so -1 lets the players vector decide.
     * In-run is inferred from the verified screen id plus a valid player
     * vector; no verified in-run flag exists yet. */
    if (screen < 0) return 0;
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

/* ---- bounded offline touch diagnostics ----------------------------------
 * Read-only trace of the in-run inference, written to stderr (piped to logcat
 * tag IsaacRecomp by JNI_OnLoad) so on-device capture is possible without a
 * debugger. Values are exactly those already read through the verified
 * 1.9.7.20.J514 offsets above; diagnostics add no guest reads and never change
 * results. Output is emitted only when the observed state changes, otherwise
 * at most once per 500 ms, and is hard-capped per process so it can never run
 * unbounded or log per frame. */
#define ANDROID_TOUCH_DIAG_INTERVAL_MS 500u
#define ANDROID_TOUCH_DIAG_CAP         64u

typedef struct {
    const char *site;
    int has_mem;
    int screen;
    int screen_ok;
    uint32_t game;
    int game_ok;
    uint32_t begin;
    uint32_t end;
    uint32_t bytes;
    int bytes_ok;
    int count;
    uint32_t first;
    int first_ok;
    int in_run;
} android_touch_diag;

static pthread_mutex_t g_touch_diag_lock = PTHREAD_MUTEX_INITIALIZER;
static unsigned g_touch_diag_lines = 0;
static uint64_t g_touch_diag_last_ms = 0;
static int g_touch_diag_have_last = 0;
static android_touch_diag g_touch_diag_last;

static uint64_t android_touch_now_ms(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0) return 0;
    return (uint64_t)ts.tv_sec * 1000u + (uint64_t)(ts.tv_nsec / 1000000L);
}

static int android_touch_diag_same(const android_touch_diag *a,
                                   const android_touch_diag *b) {
    return a->has_mem == b->has_mem &&
           a->screen == b->screen &&
           a->screen_ok == b->screen_ok &&
           a->game == b->game &&
           a->game_ok == b->game_ok &&
           a->begin == b->begin &&
           a->end == b->end &&
           a->bytes == b->bytes &&
           a->bytes_ok == b->bytes_ok &&
           a->count == b->count &&
           a->first == b->first &&
           a->first_ok == b->first_ok &&
           a->in_run == b->in_run;
}

static void android_touch_diag_emit(const android_touch_diag *d) {
    unsigned line_no;
    pthread_mutex_lock(&g_touch_diag_lock);
    if (g_touch_diag_lines >= ANDROID_TOUCH_DIAG_CAP) {
        pthread_mutex_unlock(&g_touch_diag_lock);
        return;
    }
    uint64_t now = android_touch_now_ms();
    int changed = !g_touch_diag_have_last ||
                  !android_touch_diag_same(d, &g_touch_diag_last);
    if (!changed && g_touch_diag_have_last &&
        now - g_touch_diag_last_ms < ANDROID_TOUCH_DIAG_INTERVAL_MS) {
        pthread_mutex_unlock(&g_touch_diag_lock);
        return;
    }
    g_touch_diag_last = *d;
    g_touch_diag_have_last = 1;
    g_touch_diag_last_ms = now;
    g_touch_diag_lines++;
    line_no = g_touch_diag_lines;
    pthread_mutex_unlock(&g_touch_diag_lock);

    fprintf(stderr,
            "[touch-diag] #%u site=%s mem=%d screen=%d screen_ok=%d "
            "game=0x%08x game_ok=%d begin=0x%08x end=0x%08x bytes=%u "
            "bytes_ok=%d count=%d first=0x%08x first_ok=%d in_run=%d\n",
            line_no, d->site, d->has_mem, d->screen, d->screen_ok,
            d->game, d->game_ok, d->begin, d->end, d->bytes,
            d->bytes_ok, d->count, d->first, d->first_ok, d->in_run);
    fflush(stderr);
}

/* Same derivation as readGameState's in-run flag: a non-menu screen id plus a
 * valid player vector. Never uses an invented global; guest memory
 * unavailable fails closed to 0 (not in a run). */
static int android_in_run_now(void) {
    android_touch_diag diag;
    uint32_t game = 0, begin = 0, end = 0, bytes = 0, first = 0;
    int screen = -1;
    int in_run = 0;

    memset(&diag, 0, sizeof diag);
    diag.site = "in_run_now";
    diag.screen = -1;
    diag.has_mem = recomp_mem_base != NULL;

    if (!recomp_mem_base) goto done;
    screen = android_menu_screen();
    diag.screen = screen;
    diag.screen_ok = screen >= 0;
    /* On device the MenuManager global is readable in menus (ids 1..5 seen)
     * but reads -1 in a run. Only a top-level menu id blocks; an unreadable
     * manager is not evidence of a menu, so the players vector decides. */
    if (android_screen_is_menu(screen)) goto done;
    game = android_rd32(ANDROID_GAME_PTR);
    diag.game = game;
    diag.game_ok = android_guest_ok(game, ANDROID_GAME_SPAN);
    if (!diag.game_ok) goto done;
    begin = android_rd32(game + ANDROID_GAME_PLAYERS);
    end = android_rd32(game + ANDROID_GAME_PLAYERS + 4u);
    diag.begin = begin;
    diag.end = end;
    if (begin < 0x10000u || end <= begin) goto done;
    bytes = end - begin;
    diag.bytes = bytes;
    diag.count = (int)(bytes / 4u);
    if ((uint64_t)bytes > (uint64_t)ANDROID_MAX_PLAYERS * 4u) goto done;
    if ((bytes & 3u) != 0u || !android_guest_ok(begin, bytes)) goto done;
    diag.bytes_ok = 1;
    if (diag.count <= 0) goto done;
    first = android_rd32(begin);
    diag.first = first;
    diag.first_ok = android_guest_ok(first, ANDROID_PLAYER_SPAN);
    if (!diag.first_ok) goto done;
    in_run = 1;
done:
    diag.in_run = in_run;
    android_touch_diag_emit(&diag);
    return in_run;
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
    android_touch_diag diag;

    memset(&diag, 0, sizeof diag);
    diag.site = "read_game_state";
    diag.screen = -1;
    diag.has_mem = recomp_mem_base != NULL;

    if (out_len >= ANDROID_STATE_LEN && recomp_mem_base != NULL) {
        int screen = android_menu_screen();
        int screen_ok = screen >= 0;
        diag.screen = screen;
        diag.screen_ok = screen_ok;
        if (screen_ok) {
            state[ANDROID_STATE_IDX_MENU_SCREEN] = (jint)screen;
            state[ANDROID_STATE_IDX_CAPS] |= ANDROID_STATE_CAP_MENU_SCREEN;
        }
        uint32_t game = android_rd32(ANDROID_GAME_PTR);
        diag.game = game;
        diag.game_ok = android_guest_ok(game, ANDROID_GAME_SPAN);
        if (diag.game_ok) {
            uint32_t begin = android_rd32(game + ANDROID_GAME_PLAYERS);
            uint32_t end = android_rd32(game + ANDROID_GAME_PLAYERS + 4u);
            diag.begin = begin;
            diag.end = end;
            if (begin >= 0x10000u && end > begin) {
                uint32_t bytes = end - begin;
                int count = (int)(bytes / 4u);
                diag.bytes = bytes;
                diag.count = count;
                if ((uint64_t)bytes <= (uint64_t)ANDROID_MAX_PLAYERS * 4u &&
                    (bytes & 3u) == 0u && android_guest_ok(begin, bytes)) {
                    diag.bytes_ok = 1;
                    uint32_t first = android_rd32(begin);
                    diag.first = first;
                    diag.first_ok = android_guest_ok(first, ANDROID_PLAYER_SPAN);
                    /* MenuManager is unavailable in-run (screen=-1 on device);
                     * a top-level menu id blocks, an unreadable one lets the
                     * valid players vector decide in-run. */
                    if (count > 0 &&
                        !android_screen_is_menu(screen) &&
                        diag.first_ok) {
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
    diag.in_run = in_run;
    if (out_len >= ANDROID_STATE_LEN)
        android_touch_diag_emit(&diag);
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
    /* Persisted Cloud settings/status live beside the token in the
     * app-private internal game directory. Corrupt state fails closed to
     * defaults (sync OFF, Ask) and keeps the bad file aside. */
    pthread_mutex_lock(&g_steam_cloud_lock);
    cloud_state_init(&g_steam_cloud, internal_game, saves);
    g_steam_cloud.cancel_poll = steam_sync_in_run_poll;
    g_steam_cloud.cancel_poll_user = NULL;
    int cloud_init_ok = g_steam_cloud.initialized;
    int cloud_corrupt = g_steam_cloud.settings_corrupt;
    pthread_mutex_unlock(&g_steam_cloud_lock);
    if (cloud_corrupt) {
        fprintf(stderr, "[steam-cloud] settings corrupt; defaults restored\n");
        fflush(stderr);
    }
    if (!cloud_init_ok) {
        fprintf(stderr, "[steam-cloud] app-private game dir unavailable\n");
        fflush(stderr);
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
    steam_cloud_shutdown();
    fflush(stderr);
    return (jint)rc;
}
