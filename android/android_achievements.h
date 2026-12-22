/* Local-friendly C core for Steam achievement backfill and unlock capture.
 *
 * The game's own payload definitions (packed archives under
 * guest/resources/packed -> resources/achievements.xml) and the local
 * persistentgamedataN.dat files are
 * the only sources of achievement names and local unlocked state. Nothing in
 * this API reads a token or opens a network connection; publishing goes
 * through an injectable transport callback that the host installs only when a
 * verified transport exists (default: none installed, network sends disabled).
 *
 * All parsers are bounded and reject malformed input without partial unlocks.
 * Queued keys are the definitions' stable steam_name values, never local ids.
 * State contains no token, steamid or account identifier fields.
 */
#ifndef ANDROID_ACHIEVEMENTS_H
#define ANDROID_ACHIEVEMENTS_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define AA_SAVE_ACHIEVEMENT_COUNT 642
#define AA_SAVE_MAGIC "ISAACNGSAVE10R  "
#define AA_SAVE_MAGIC_LEN 16
#define AA_DEFINITIONS_MAX 2048
#define AA_QUEUE_MAX 2048
#define AA_STEAM_NAME_MAX 128
#define AA_DEF_TEXT_MAX 512
#define AA_DEF_GFX_MAX 256
#define AA_DEF_DESC_MAX 1024
#define AA_ERROR_CATEGORY_MAX 32
#define AA_QUEUE_FILENAME "isaac-achievements-queue-v1.txt"

/* Status codes (negative values are errors). */
#define AA_OK 0
#define AA_ERR_INVALID (-1)
#define AA_ERR_MAGIC (-2)
#define AA_ERR_HEADER (-3)
#define AA_ERR_TRUNCATED (-4)
#define AA_ERR_CHECKSUM (-5)
#define AA_ERR_IO (-6)
#define AA_ERR_MEMORY (-7)
#define AA_ERR_LIMIT (-8)
#define AA_ERR_UNSUPPORTED (-9)
#define AA_ERR_STATE (-10)

#define AA_QUEUE_PENDING 0
#define AA_QUEUE_CONFIRMED 1

/* Flush result codes. AA_FLUSH_DEFERRED_UNVERIFIED is also returned for the
 * local-only path (no network sync, no token, or ISAAC_STEAM_SYNC=0). */
#define AA_FLUSH_OK 0
#define AA_FLUSH_DEFERRED_UNVERIFIED 1
#define AA_FLUSH_PARTIAL 2
#define AA_FLUSH_FAILED 3

#define AA_DEFAULT_ERROR_CATEGORY "none"
#define AA_TRANSPORT_ID_MAX 32

/* Injectable publish transport. The callback returns one of the result codes
 * below; only AA_PUBLISH_OK may confirm a queue entry. The id is a short
 * non-secret label used in logs (sanitized before logging); the transport is
 * treated as disabled unless verified is non-zero. */
#define AA_PUBLISH_OK 0
#define AA_PUBLISH_FAIL 1
#define AA_PUBLISH_UNVERIFIED 2

typedef struct android_achievement_transport {
    const char *id;
    int verified;
    int (*publish)(void *user, const char *steam_name, char *err, size_t errcap);
    void *user;
} android_achievement_transport;

typedef struct {
    int id;
    char steam_name[AA_STEAM_NAME_MAX];
    char text[AA_DEF_TEXT_MAX];
    char gfx[AA_DEF_GFX_MAX];
    char steam_description[AA_DEF_DESC_MAX];
} android_achievement_definition;

typedef struct {
    android_achievement_definition *items;
    int count;
    int rejected_empty_name;
    int rejected_duplicate_name;
    int rejected_invalid;
} android_achievement_definitions;

typedef struct {
    uint8_t unlocked[AA_SAVE_ACHIEVEMENT_COUNT];
    int unlocked_count;
} android_achievement_save;

typedef struct {
    char (*names)[AA_STEAM_NAME_MAX];
    int count;
    int skipped_unknown;
} android_achievement_names;

typedef struct {
    char name[AA_STEAM_NAME_MAX];
    int state;
    int attempts;
    int64_t next_retry_epoch;
    char last_error[AA_ERROR_CATEGORY_MAX];
} android_achievement_queue_entry;

typedef struct {
    int total;
    int pending;
    int confirmed;
    int retrying;
    int local_only;
    int network_sync_enabled;
    int token_present;
    int transport_verified;
    int state_corrupt_rejected;
    int last_added;
    int last_skipped_unknown;
    int last_rejected_achievements;
    char last_error_category[AA_ERROR_CATEGORY_MAX];
    char last_flush_status[32];
} android_achievement_status;

typedef void (*android_achievement_log_fn)(void *user, const char *line);
void android_achievements_set_log(android_achievement_log_fn fn, void *user);

/* Installs the publish transport (copied by value; pass NULL to clear).
 * Default is no transport installed: flush_request stays local-only/deferred
 * and never sends anything. A transport with verified == 0 or without a
 * publish callback is treated the same as no transport. */
void android_achievements_set_transport(const android_achievement_transport *transport);

/* Parser / mapping API (offline, deterministic).
 *
 * Output-struct contracts (callers may pass uninitialized stack structs):
 *   - android_achievements_parse_definitions: *out is zeroed on entry and
 *     populated only on AA_OK; after either outcome it is safe to pass to
 *     android_achievements_definitions_free.
 *   - android_achievements_parse_save: *out is written only on AA_OK and is
 *     left untouched on failure (no partial unlocks).
 *   - android_achievements_map_unlocked: *out is zeroed on entry and
 *     populated only on AA_OK; free with android_achievements_names_free. */
int android_achievements_parse_definitions(const char *payload_dir,
                                           android_achievement_definitions *out,
                                           char *err, size_t errcap);
void android_achievements_definitions_free(android_achievement_definitions *defs);
const char *android_achievements_name_for_id(const android_achievement_definitions *defs,
                                             int id);

int android_achievements_parse_save(const uint8_t *data, size_t len,
                                    android_achievement_save *out,
                                    char *err, size_t errcap);
int android_achievements_read_save_file(const char *path,
                                        android_achievement_save *out,
                                        char *err, size_t errcap);
/* Custom save checksum (seed 0xfedcba76, poly 0xedb88320, arithmetic-shift
 * table generator, bytes [start, start+len)). */
uint32_t android_achievements_save_checksum(const uint8_t *data, size_t start, size_t len);

int android_achievements_map_unlocked(const android_achievement_definitions *defs,
                                      const android_achievement_save *save,
                                      android_achievement_names *out,
                                      char *err, size_t errcap);
void android_achievements_names_free(android_achievement_names *names);
int android_achievements_diff_save(const android_achievement_save *before,
                                   const android_achievement_save *after,
                                   android_achievement_save *newly);

/* Runtime state and JNI-facing entry points. */
int android_achievements_init_state(const char *app_private_dir,
                                    int network_sync_enabled, int token_present,
                                    char *err, size_t errcap);
void android_achievements_shutdown(void);
int android_achievements_load_definitions(const char *payload_dir,
                                          char *err, size_t errcap);
int android_achievements_backfill(const char *payload_dir, const char *saves_dir,
                                  char *err, size_t errcap);
int android_achievements_capture_save(const uint8_t *data, size_t len,
                                      char *err, size_t errcap);
int android_achievements_enqueue_save_diff(const android_achievement_save *before,
                                           const android_achievement_save *after,
                                           char *err, size_t errcap);
int android_achievements_capture_saves_dir(const char *saves_dir,
                                           char *err, size_t errcap);
int android_achievements_enqueue(const char *steam_name, char *err, size_t errcap);

/* Retry policy and due selection:
 *   - A pending entry is due when now_epoch >= next_retry_epoch. New pending
 *     entries start with next_retry_epoch = 0, so they are due immediately.
 *   - Confirmed entries are never due and are never demoted by failures.
 *   - android_achievements_apply_failure() increments attempts and sets
 *     next_retry_epoch = now_epoch + bounded exponential backoff
 *     (60s .. 3600s). attempts, next_retry_epoch, state and last_error persist
 *     across process restarts in the atomic state file.
 *   - android_achievements_flush_request() evaluates due vs waiting-backoff
 *     counts. With no installed verified transport (the default) it logs
 *     counts only and returns AA_FLUSH_DEFERRED_UNVERIFIED; it never marks
 *     entries confirmed and never clears attempts. When a verified transport
 *     is installed it calls publish() once per due pending entry (respecting
 *     next_retry_epoch), calls android_achievements_apply_ack() only for
 *     AA_PUBLISH_OK, and android_achievements_apply_failure() for
 *     AA_PUBLISH_FAIL (category publish_failed) or AA_PUBLISH_UNVERIFIED
 *     (category transport_unverified; the flush stops). Logs counts,
 *     categories and the sanitized transport id only, never entry names.
 *     Only an explicit transport acknowledgement
 *     (android_achievements_apply_ack) may confirm an entry.
 *
 * android_achievements_due_count() returns the number of due pending entries
 * at now_epoch (or a negative AA_ERR_* when state is not initialized).
 * android_achievements_queue_due_names() zeroes *out on entry, fills it with
 * the due pending steam_name values only on AA_OK, and is freed with
 * android_achievements_names_free(). */
int android_achievements_due_count(int64_t now_epoch);
int android_achievements_queue_due_names(int64_t now_epoch,
                                         android_achievement_names *out);

int android_achievements_flush_request(int64_t now_epoch, char *err, size_t errcap);
int android_achievements_apply_ack(const char *steam_name);
int android_achievements_apply_failure(const char *steam_name, const char *category,
                                       int64_t now_epoch);
int android_achievements_status(android_achievement_status *out);
int android_achievements_queue_count(void);
int android_achievements_queue_get(int index, android_achievement_queue_entry *out);
int android_achievements_queue_save(char *err, size_t errcap);

#ifdef __cplusplus
}
#endif

#endif /* ANDROID_ACHIEVEMENTS_H */
