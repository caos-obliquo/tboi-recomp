/* Steam achievement local core for the Android port. See android_achievements.h.
 *
 * Verified local artifacts:
 *   - Payload archives under guest/resources/packed (afterbirthp.a etc.) are
 *     KAGE ARCH000 containers
 *     (afterbirthp.a v2, afterbirth.a v2, config.a v1; see make_hud_assets.py).
 *     The first archive in mount order containing resources/achievements.xml
 *     wins.
 *   - persistentgamedataN.dat has the 16-byte magic ISAACNGSAVE10R, a 4-byte
 *     pre-section word at 0x10, section 1 header at 0x14 (id=1, count=642,
 *     cap=642), 642 payload bytes at 0x20 and a trailing LE32 checksum over
 *     bytes [0x10, len-4). The checksum is the game's non-standard CRC-32
 *     (seed 0xfedcba76, poly 0xedb88320, arithmetic-shift table rounds; table
 *     entry 1 is 0x09073096). This was checked against a local slot-1 file
 *     whose stored checksum matched byte-for-byte.
 */
#include "android_achievements.h"

#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>
#include <zlib.h>

#define AA_PATH_MAX 2048
#define AA_SAVE_SUBDIR "documents/my games/binding of isaac repentance+"
#define AA_SAVE_FILE_MAX (4u * 1024u * 1024u)
#define AA_STATE_FILE_MAX (512u * 1024u)
#define AA_LINE_MAX 768

#define ARCH_MAGIC "ARCH000"
#define ARCH_HEADER_SIZE 14
#define ARCH_TABLE_RECORD 20
#define ARCH_MAX_TABLE_BYTES (4u * 1024u * 1024u)
#define ARCH_MAX_ENTRY 4u * 1024u * 1024u
#define ARCH_MAX_RAW (8u * 1024u * 1024u)
#define ARCH_PIECE_MAX 0x7ffu
#define ARCH_BLOCK 0x400u
#define ARCH_RAW_XOR_CONST 0xF9524287u

#define AA_BACKOFF_BASE_SEC 60
#define AA_BACKOFF_MAX_SEC 3600

static const char *const PACKED_ARCHIVES[] = {
    "afterbirthp.a", "afterbirth.a", "graphics.a",
    "config.a", "fonts.a", "animations.a",
};

/* ---- logging ------------------------------------------------------------- */

static android_achievement_log_fn g_log;
static void *g_log_user;

void android_achievements_set_log(android_achievement_log_fn fn, void *user) {
    g_log = fn;
    g_log_user = user;
}

/* ---- injectable publish transport ---------------------------------------- */

static android_achievement_transport g_transport;
static int g_transport_installed;
static char g_transport_id[AA_TRANSPORT_ID_MAX] = "";

static void sanitize_category(char *dst, size_t cap, const char *src);

void android_achievements_set_transport(const android_achievement_transport *transport) {
    if (!transport || !transport->publish) {
        memset(&g_transport, 0, sizeof g_transport);
        g_transport_installed = 0;
        g_transport_id[0] = 0;
        return;
    }
    g_transport = *transport;
    g_transport_installed = 1;
    sanitize_category(g_transport_id, sizeof g_transport_id,
                      transport->id && *transport->id ? transport->id : "custom");
}

static int transport_usable(void) {
    return g_transport_installed && g_transport.verified && g_transport.publish;
}

static void ach_logf(const char *fmt, ...) {
    if (!g_log) return;
    char line[320];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(line, sizeof line, fmt, ap);
    va_end(ap);
    g_log(g_log_user, line);
}

static void set_err(char *err, size_t cap, const char *msg) {
    if (err && cap) snprintf(err, cap, "%s", msg);
}

static void sanitize_category(char *dst, size_t cap, const char *src) {
    if (!cap) return;
    if (!src || !*src) {
        snprintf(dst, cap, "%s", AA_DEFAULT_ERROR_CATEGORY);
        return;
    }
    size_t j = 0;
    for (size_t i = 0; src[i] && j + 1 < cap; ++i) {
        unsigned char c = (unsigned char)src[i];
        if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
            (c >= '0' && c <= '9') || c == '_' || c == '-') {
            dst[j++] = (char)c;
        } else if (c == ' ' || c == '/') {
            dst[j++] = '_';
        }
    }
    if (!j) {
        snprintf(dst, cap, "unknown");
        return;
    }
    dst[j] = 0;
}

/* ---- small helpers ------------------------------------------------------- */

static uint16_t le16(const uint8_t *p) {
    return (uint16_t)(p[0] | ((uint16_t)p[1] << 8));
}

static uint32_t le32(const uint8_t *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) |
           ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static int path_join(char *out, size_t cap, const char *dir, const char *name) {
    int n = snprintf(out, cap, "%s/%s", dir, name);
    return n > 0 && (size_t)n < cap;
}

static int is_dir(const char *path) {
    struct stat st;
    return stat(path, &st) == 0 && S_ISDIR(st.st_mode);
}

static int is_file(const char *path) {
    struct stat st;
    return stat(path, &st) == 0 && S_ISREG(st.st_mode);
}

static int pread_full(int fd, void *buf, size_t len, uint64_t off) {
    uint8_t *dst = (uint8_t *)buf;
    size_t done = 0;
    while (done < len) {
        if (off + (uint64_t)done > (uint64_t)0x7fffffffffffffffLL) return -1;
        ssize_t n = pread(fd, dst + done, len - done, (off_t)(off + (uint64_t)done));
        if (n < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (n == 0) return -1;
        done += (size_t)n;
    }
    return 0;
}

/* Reads at most max bytes. *missing is set for ENOENT. */
static int read_whole_file(const char *path, size_t max, uint8_t **out,
                           size_t *out_len, int *missing) {
    *out = NULL;
    *out_len = 0;
    if (missing) *missing = 0;
    int fd = open(path, O_RDONLY | O_CLOEXEC);
    if (fd < 0) {
        if (missing && errno == ENOENT) *missing = 1;
        return AA_ERR_IO;
    }
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size < 0) {
        close(fd);
        return AA_ERR_IO;
    }
    uint64_t size64 = (uint64_t)st.st_size;
    if (size64 > (uint64_t)max) {
        close(fd);
        return AA_ERR_LIMIT;
    }
    size_t len = (size_t)size64;
    uint8_t *buf = (uint8_t *)malloc(len ? len : 1);
    if (!buf) {
        close(fd);
        return AA_ERR_MEMORY;
    }
    size_t got = 0;
    while (got < len) {
        ssize_t n = read(fd, buf + got, len - got);
        if (n < 0) {
            if (errno == EINTR) continue;
            free(buf);
            close(fd);
            return AA_ERR_IO;
        }
        if (n == 0) break;
        got += (size_t)n;
    }
    close(fd);
    *out = buf;
    *out_len = got;
    return AA_OK;
}

/* ---- XML attribute helpers ---------------------------------------------- */

static int hex_val(int c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

/* Decodes the five common XML entities and simple numeric references.
 * Non-entity input bytes (including UTF-8 sequences >= 0x80) are copied
 * verbatim; only entity references go through the code-point encoder.
 * Sets *truncated when the decoded value did not fit in cap-1. */
static void xml_unescape(const char *src, size_t len, char *dst, size_t cap,
                         int *truncated) {
    size_t j = 0;
    int trunc = 0;
    if (truncated) *truncated = 0;
    for (size_t i = 0; i < len;) {
        unsigned int cp = 0;
        int consumed = 0;
        if (src[i] == '&') {
            if (i + 4 <= len && src[i + 1] == 'l' && src[i + 2] == 't' && src[i + 3] == ';') {
                cp = '<'; consumed = 4;
            } else if (i + 4 <= len && src[i + 1] == 'g' && src[i + 2] == 't' && src[i + 3] == ';') {
                cp = '>'; consumed = 4;
            } else if (i + 5 <= len && !memcmp(src + i, "&amp;", 5)) {
                cp = '&'; consumed = 5;
            } else if (i + 6 <= len && !memcmp(src + i, "&quot;", 6)) {
                cp = '"'; consumed = 6;
            } else if (i + 6 <= len && !memcmp(src + i, "&apos;", 6)) {
                cp = '\''; consumed = 6;
            } else if (i + 3 < len && src[i + 1] == '#') {
                size_t k = i + 2;
                int base = 10;
                if (k < len && (src[k] == 'x' || src[k] == 'X')) {
                    base = 16;
                    ++k;
                }
                unsigned int v = 0;
                size_t digits = 0;
                while (k < len && src[k] != ';' && digits < 8) {
                    int hv = base == 16 ? hex_val((unsigned char)src[k])
                                        : (src[k] >= '0' && src[k] <= '9' ? src[k] - '0' : -1);
                    if (hv < 0) break;
                    v = v * (unsigned int)base + (unsigned int)hv;
                    ++k;
                    ++digits;
                }
                if (digits && k < len && src[k] == ';') {
                    cp = v;
                    consumed = (int)(k - i + 1);
                }
            }
        }
        if (!consumed) {
            /* Raw input byte: copy verbatim so UTF-8 is not double-encoded. */
            if (j + 1 < cap) dst[j++] = src[i];
            else trunc = 1;
            ++i;
            continue;
        }
        i += (size_t)consumed;
        if (cp < 0x80) {
            if (j + 1 < cap) dst[j++] = (char)cp;
            else trunc = 1;
        } else if (cp < 0x800) {
            if (j + 2 < cap) {
                dst[j++] = (char)(0xc0 | (cp >> 6));
                dst[j++] = (char)(0x80 | (cp & 0x3f));
            } else {
                trunc = 1;
            }
        } else if (cp < 0x10000) {
            if (j + 3 < cap) {
                dst[j++] = (char)(0xe0 | (cp >> 12));
                dst[j++] = (char)(0x80 | ((cp >> 6) & 0x3f));
                dst[j++] = (char)(0x80 | (cp & 0x3f));
            } else {
                trunc = 1;
            }
        } else {
            if (j + 4 < cap) {
                dst[j++] = (char)(0xf0 | (cp >> 18));
                dst[j++] = (char)(0x80 | ((cp >> 12) & 0x3f));
                dst[j++] = (char)(0x80 | ((cp >> 6) & 0x3f));
                dst[j++] = (char)(0x80 | (cp & 0x3f));
            } else {
                trunc = 1;
            }
        }
    }
    if (cap) dst[j] = 0;
    if (truncated) *truncated = trunc;
}

static int tag_attr_name_is(const char *name, size_t len, const char *want) {
    return strlen(want) == len && !memcmp(name, want, len);
}

/* Parse a single <achievement ...> tag body (between the tag name and '>').
 * Missing/invalid id or empty steam_name is rejected by the caller. */
typedef struct {
    int has_id;
    int id;
    char steam_name[AA_STEAM_NAME_MAX];
    char text[AA_DEF_TEXT_MAX];
    char gfx[AA_DEF_GFX_MAX];
    char steam_description[AA_DEF_DESC_MAX];
    int name_too_long;
} parsed_tag;

static int parse_achievement_tag(const char *s, size_t len, parsed_tag *tag) {
    memset(tag, 0, sizeof *tag);
    size_t i = 0;
    while (i < len) {
        while (i < len && (s[i] == ' ' || s[i] == '\t' || s[i] == '\r' || s[i] == '\n')) ++i;
        if (i >= len) break;
        if (s[i] == '/') { ++i; continue; }
        size_t ns = i;
        while (i < len && s[i] != '=' && s[i] != ' ' && s[i] != '\t' &&
               s[i] != '\r' && s[i] != '\n' && s[i] != '/' && s[i] != '>') {
            ++i;
        }
        size_t nl = i - ns;
        while (i < len && (s[i] == ' ' || s[i] == '\t' || s[i] == '\r' || s[i] == '\n')) ++i;
        if (i >= len || s[i] != '=' || nl == 0) {
            /* Not a name=value pair; skip the stray token without looping. */
            if (i == ns) ++i;
            continue;
        }
        ++i;
        while (i < len && (s[i] == ' ' || s[i] == '\t' || s[i] == '\r' || s[i] == '\n')) ++i;
        if (i >= len || (s[i] != '"' && s[i] != '\'')) return -1;
        char quote = s[i++];
        size_t vs = i;
        while (i < len && s[i] != quote) ++i;
        if (i >= len) return -1;
        size_t vl = i - vs;
        ++i;
        if (tag_attr_name_is(s + ns, nl, "id")) {
            if (vl == 0 || vl > 12) continue;
            char tmp[16];
            memcpy(tmp, s + vs, vl);
            tmp[vl] = 0;
            char *endp = NULL;
            long v = strtol(tmp, &endp, 10);
            if (endp && *endp == 0 && v > 0 && v <= 1000000) {
                tag->id = (int)v;
                tag->has_id = 1;
            }
        } else if (tag_attr_name_is(s + ns, nl, "steam_name")) {
            int trunc = 0;
            xml_unescape(s + vs, vl, tag->steam_name, sizeof tag->steam_name, &trunc);
            if (trunc) tag->name_too_long = 1;
        } else if (tag_attr_name_is(s + ns, nl, "text")) {
            xml_unescape(s + vs, vl, tag->text, sizeof tag->text, NULL);
        } else if (tag_attr_name_is(s + ns, nl, "gfx")) {
            xml_unescape(s + vs, vl, tag->gfx, sizeof tag->gfx, NULL);
        } else if (tag_attr_name_is(s + ns, nl, "steam_description")) {
            xml_unescape(s + vs, vl, tag->steam_description,
                         sizeof tag->steam_description, NULL);
        }
    }
    return 0;
}

/* ---- archive decode ------------------------------------------------------ */

static uint8_t fold_path_byte(uint8_t c) {
    if (c >= 'A' && c <= 'Z') c = (uint8_t)(c + 32);
    if (c == '\\') c = '/';
    return c;
}

static uint32_t path_djb2(const char *path) {
    uint32_t h = 0x1505u;
    for (const unsigned char *p = (const unsigned char *)path; *p; ++p) {
        h = h * 33u + fold_path_byte(*p);
    }
    return h;
}

static uint32_t path_fnv1a(const char *path) {
    uint32_t h = 0x5BB2220Eu;
    for (const unsigned char *p = (const unsigned char *)path; *p; ++p) {
        h = (h ^ fold_path_byte(*p)) * 0x1000193u;
    }
    return h;
}

typedef struct {
    uint32_t h1;
    uint32_t h2;
    uint32_t offset;
    uint32_t size;
} archive_entry_info;

/* Returns 1 found, 0 not found, negative error. */
static int find_archive_entry(int fd, uint64_t file_size, uint32_t want_h1,
                              uint32_t want_h2, int *version,
                              archive_entry_info *out, char *err, size_t errcap) {
    uint8_t hdr[ARCH_HEADER_SIZE];
    if (file_size < ARCH_HEADER_SIZE) {
        set_err(err, errcap, "archive truncated header");
        return AA_ERR_INVALID;
    }
    if (pread_full(fd, hdr, ARCH_HEADER_SIZE, 0) != 0) {
        set_err(err, errcap, "archive header read failed");
        return AA_ERR_IO;
    }
    if (memcmp(hdr, ARCH_MAGIC, 7) != 0) {
        set_err(err, errcap, "archive magic mismatch");
        return AA_ERR_INVALID;
    }
    int ver = hdr[7];
    if (ver < 0 || ver > 2) {
        set_err(err, errcap, "archive version unsupported");
        return AA_ERR_UNSUPPORTED;
    }
    uint32_t table_off = le32(hdr + 8);
    uint16_t count = le16(hdr + 12);
    uint64_t table_bytes = (uint64_t)count * ARCH_TABLE_RECORD;
    if (table_bytes > ARCH_MAX_TABLE_BYTES) {
        set_err(err, errcap, "archive table too large");
        return AA_ERR_LIMIT;
    }
    if ((uint64_t)table_off + table_bytes > file_size) {
        set_err(err, errcap, "archive table out of bounds");
        return AA_ERR_TRUNCATED;
    }
    if (count == 0) return 0;
    uint8_t *table = (uint8_t *)malloc((size_t)table_bytes);
    if (!table) return AA_ERR_MEMORY;
    if (pread_full(fd, table, (size_t)table_bytes, table_off) != 0) {
        free(table);
        set_err(err, errcap, "archive table read failed");
        return AA_ERR_IO;
    }
    int found = 0;
    for (uint16_t i = 0; i < count; ++i) {
        const uint8_t *rec = table + (size_t)i * ARCH_TABLE_RECORD;
        if (le32(rec) != want_h1 || le32(rec + 4) != want_h2) continue;
        out->h1 = want_h1;
        out->h2 = want_h2;
        out->offset = le32(rec + 8);
        out->size = le32(rec + 12);
        *version = ver;
        found = 1;
        break;
    }
    free(table);
    if (!found) return 0;
    if (out->size > ARCH_MAX_ENTRY) {
        set_err(err, errcap, "archive entry too large");
        return AA_ERR_LIMIT;
    }
    if ((uint64_t)out->offset > file_size) {
        set_err(err, errcap, "archive entry out of bounds");
        return AA_ERR_TRUNCATED;
    }
    return 1;
}

static int archive_raw_extent(int fd, uint64_t file_size, int version,
                              const archive_entry_info *e, uint64_t *extent,
                              char *err, size_t errcap) {
    if (version == 0) {
        uint64_t extra = (4u - ((uint64_t)e->size % 4u)) % 4u;
        uint64_t ext = (uint64_t)e->size + extra;
        if ((uint64_t)e->offset + ext > file_size) {
            set_err(err, errcap, "archive entry truncated");
            return AA_ERR_TRUNCATED;
        }
        *extent = ext;
        return AA_OK;
    }
    size_t pieces = ((size_t)e->size + ARCH_BLOCK - 1u) / ARCH_BLOCK;
    if (pieces > 16384u) {
        set_err(err, errcap, "archive piece count too large");
        return AA_ERR_LIMIT;
    }
    uint64_t pos = e->offset;
    for (size_t i = 0; i < pieces; ++i) {
        if (pos + 4u > file_size || pos + 4u > (uint64_t)e->offset + ARCH_MAX_RAW) {
            set_err(err, errcap, "archive piece header out of bounds");
            return AA_ERR_TRUNCATED;
        }
        uint8_t ph[4];
        if (pread_full(fd, ph, sizeof ph, pos) != 0) {
            set_err(err, errcap, "archive piece header read failed");
            return AA_ERR_IO;
        }
        uint32_t hdr = le32(ph);
        uint32_t ln = hdr & 0x7fffffffu;
        if (ln > ARCH_PIECE_MAX) {
            set_err(err, errcap, "archive piece too long");
            return AA_ERR_INVALID;
        }
        pos += 4u;
        if (pos + (uint64_t)ln > file_size) {
            set_err(err, errcap, "archive piece truncated");
            return AA_ERR_TRUNCATED;
        }
        pos += ln;
    }
    uint64_t ext = pos - e->offset;
    if (ext > ARCH_MAX_RAW) {
        set_err(err, errcap, "archive entry raw size too large");
        return AA_ERR_LIMIT;
    }
    *extent = ext;
    return AA_OK;
}

static int decode_v0(const uint8_t *raw, size_t extent, uint32_t h2,
                     uint32_t size, uint8_t *out, char *err, size_t errcap) {
    if ((extent % 4u) != 0 || (uint64_t)size > (uint64_t)extent) {
        set_err(err, errcap, "raw archive entry malformed");
        return AA_ERR_INVALID;
    }
    size_t ndw = extent / 4u;
    uint32_t k = ((h2 ^ ARCH_RAW_XOR_CONST) | 1u);
    for (size_t i = 0; i < ndw; ++i) {
        uint32_t w = le32(raw + i * 4u) ^ k;
        uint8_t b[4] = {
            (uint8_t)(w & 0xffu), (uint8_t)((w >> 8) & 0xffu),
            (uint8_t)((w >> 16) & 0xffu), (uint8_t)((w >> 24) & 0xffu),
        };
        unsigned sel = k & 0xfu;
        if (sel == 2u) {
            uint8_t t0 = b[0], t1 = b[1];
            b[0] = b[3]; b[1] = b[2]; b[2] = t1; b[3] = t0;
        } else if (sel == 9u) {
            uint8_t t0 = b[0];
            b[0] = b[1]; b[1] = t0;
            uint8_t t2 = b[2];
            b[2] = b[3]; b[3] = t2;
        } else if (sel == 13u) {
            uint8_t t0 = b[0], t1 = b[1];
            b[0] = b[2]; b[1] = b[3]; b[2] = t0; b[3] = t1;
        }
        for (unsigned j = 0; j < 4u; ++j) {
            size_t pos = i * 4u + j;
            if (pos < (size_t)size) out[pos] = b[j];
        }
        k ^= (k << 8);
        k ^= (k >> 9);
        k ^= (k << 23);
    }
    return AA_OK;
}

/* ---- version 1 LZW ------------------------------------------------------- */

#define LZW_MAX_CODES 0x1000

typedef struct {
    int prefix[LZW_MAX_CODES];
    uint8_t byte[LZW_MAX_CODES];
    int next_code;
    int width;
} lzw_state;

typedef struct {
    const uint8_t *data;
    size_t pos;
    size_t n;
    uint32_t bitbuf;
    int nbits;
} lzw_bits;

static void lzw_init(lzw_state *st) {
    for (int i = 0; i < LZW_MAX_CODES; ++i) {
        st->prefix[i] = -1;
        st->byte[i] = (uint8_t)(i & 0xff);
    }
    st->next_code = 0x100;
    st->width = 8;
}

static void lzw_reset(lzw_state *st) {
    st->next_code = 0x100;
    st->width = 8;
}

static int lzw_read(lzw_bits *b, int width) {
    while (b->nbits < width) {
        uint8_t byte = (b->pos < b->n) ? b->data[b->pos] : 0;
        b->pos += 1;
        b->bitbuf = (b->bitbuf << 8) | byte;
        b->nbits += 8;
    }
    b->nbits -= width;
    return (int)((b->bitbuf >> b->nbits) & ((1u << width) - 1u));
}

static int lzw_emit(lzw_state *st, int code, uint8_t *out, size_t cap,
                    uint64_t *total, int *bad) {
    if (code == -1) return -1;
    if (code < 0 || code >= LZW_MAX_CODES) { *bad = 1; return -1; }
    uint8_t chain[LZW_MAX_CODES];
    int len = 0;
    int c = code;
    while (c != -1) {
        if (c < 0 || c >= LZW_MAX_CODES || len >= LZW_MAX_CODES) {
            *bad = 1;
            return -1;
        }
        chain[len++] = st->byte[c];
        c = st->prefix[c];
    }
    int first = chain[len - 1];
    for (int i = len - 1; i >= 0; --i) {
        if (*total < (uint64_t)cap) out[*total] = chain[i];
        *total += 1;
        if (*total > (uint64_t)cap + 65536u) {
            *bad = 1;
            return -1;
        }
    }
    return first;
}

static int lzw_decode_piece(lzw_state *st, const uint8_t *data, size_t n,
                            uint8_t *out, size_t cap, uint64_t *total,
                            int *bad) {
    if (n == 0) return 0;
    lzw_bits bits;
    bits.data = data;
    bits.pos = 0;
    bits.n = n;
    bits.bitbuf = 0;
    bits.nbits = 0;
    int prev = lzw_read(&bits, st->width);
    int last = lzw_emit(st, prev, out, cap, total, bad);
    if (*bad) return -1;
    for (;;) {
        if (st->next_code + 1 > 0xfff) {
            lzw_reset(st);
            prev = lzw_read(&bits, 8);
            last = lzw_emit(st, prev, out, cap, total, bad);
            if (*bad) return -1;
        }
        if (bits.pos >= bits.n) break;
        while ((1 << st->width) <= st->next_code) {
            if (st->width < 12) st->width++;
            else break;
        }
        int code = lzw_read(&bits, st->width);
        if (code == st->next_code) {
            if (prev != -1 && st->next_code < LZW_MAX_CODES) {
                st->prefix[st->next_code] = prev;
                st->byte[st->next_code] = (uint8_t)(last & 0xff);
                st->next_code++;
            }
            last = lzw_emit(st, code, out, cap, total, bad);
            if (*bad) return -1;
        } else {
            if (code > st->next_code) { *bad = 1; return -1; }
            last = lzw_emit(st, code, out, cap, total, bad);
            if (*bad) return -1;
            if (prev != -1 && st->next_code < LZW_MAX_CODES) {
                st->prefix[st->next_code] = prev;
                st->byte[st->next_code] = (uint8_t)(last & 0xff);
                st->next_code++;
            }
        }
        prev = code;
        if (bits.pos >= bits.n) break;
    }
    return 0;
}

static int decode_v1(const uint8_t *raw, size_t extent, uint32_t size,
                     uint8_t *out, char *err, size_t errcap) {
    size_t pieces = ((size_t)size + ARCH_BLOCK - 1u) / ARCH_BLOCK;
    size_t pos = 0;
    lzw_state st;
    lzw_init(&st);
    uint64_t total = 0;
    int bad = 0;
    for (size_t i = 0; i < pieces; ++i) {
        if (pos + 4u > extent) {
            set_err(err, errcap, "LZW piece truncated");
            return AA_ERR_TRUNCATED;
        }
        uint32_t hdr = le32(raw + pos);
        uint32_t ln = hdr & 0x7fffffffu;
        if (ln > ARCH_PIECE_MAX) {
            set_err(err, errcap, "LZW piece too long");
            return AA_ERR_INVALID;
        }
        pos += 4u;
        if (pos + (uint64_t)ln > extent) {
            set_err(err, errcap, "LZW piece truncated");
            return AA_ERR_TRUNCATED;
        }
        if (lzw_decode_piece(&st, raw + pos, ln, out, (size_t)size, &total, &bad) != 0 || bad) {
            set_err(err, errcap, "LZW decode failed");
            return AA_ERR_INVALID;
        }
        pos += ln;
    }
    if (total < (uint64_t)size) {
        set_err(err, errcap, "LZW output short");
        return AA_ERR_INVALID;
    }
    return AA_OK;
}

/* ---- version 2 ISAAC keystream + deflate -------------------------------- */

typedef struct {
    uint32_t rsl[256];
    uint32_t mm[256];
    uint32_t aa;
    uint32_t bb;
    uint32_t cc;
    int idx;
} isaac_ks;

static void isaac_mix(uint32_t v[8]) {
    uint32_t a = v[0], b = v[1], c = v[2], d = v[3];
    uint32_t e = v[4], f = v[5], g = v[6], h = v[7];
    a ^= (b << 11); d += a; b += c;
    b ^= (c >> 2); e += b; c += d;
    c ^= (d << 8); f += c; d += e;
    d ^= (e >> 16); g += d; e += f;
    e ^= (f << 10); h += e; f += g;
    f ^= (g >> 4); a += f; g += h;
    g ^= (h << 8); b += g; h += a;
    h ^= (a >> 9); c += h; a += b;
    v[0] = a; v[1] = b; v[2] = c; v[3] = d;
    v[4] = e; v[5] = f; v[6] = g; v[7] = h;
}

static void isaac_generate(isaac_ks *k) {
    k->cc += 1u;
    k->bb += k->cc;
    for (int i = 0; i < 256; ++i) {
        uint32_t x = k->mm[i];
        switch (i & 3) {
            case 0: k->aa ^= (k->aa << 13); break;
            case 1: k->aa ^= (k->aa >> 6); break;
            case 2: k->aa ^= (k->aa << 2); break;
            default: k->aa ^= (k->aa >> 16); break;
        }
        k->aa += k->mm[(i + 128) & 0xff];
        uint32_t y = k->mm[(x >> 2) & 0xff] + k->aa + k->bb;
        k->mm[i] = y;
        k->bb = k->mm[(y >> 10) & 0xff] + x;
        k->rsl[i] = k->bb;
    }
}

static void isaac_init(isaac_ks *k, uint32_t seed) {
    memset(k, 0, sizeof *k);
    seed &= 0xffffffffu;
    uint32_t low = (((seed << 15) ^ seed) << 8) ^ (seed >> 9) ^ seed;
    uint64_t state = ((uint64_t)seed << 32) | (uint64_t)low;
    for (int i = 0; i < 256; ++i) {
        uint32_t xs = (uint32_t)(((state ^ (state >> 18)) >> 27) & 0xffffffffu);
        unsigned rot = (unsigned)(state >> 59);
        k->rsl[i] = (xs >> rot) | (xs << ((32u - rot) & 31u));
        state = state * 0x5851F42D4C957F2DULL + 0x7FULL;
    }
    uint32_t v[8];
    for (int i = 0; i < 8; ++i) v[i] = 0x9E3779B9u;
    for (int r = 0; r < 4; ++r) isaac_mix(v);
    const uint32_t *src = k->rsl;
    for (int pass = 0; pass < 2; ++pass) {
        for (int i = 0; i < 256; i += 8) {
            for (int j = 0; j < 8; ++j) v[j] += src[i + j];
            isaac_mix(v);
            for (int j = 0; j < 8; ++j) k->mm[i + j] = v[j];
        }
        src = k->mm;
    }
    k->aa = 0;
    k->bb = 0;
    k->cc = 0;
    isaac_generate(k);
    k->idx = 0;
}

static void isaac_apply(isaac_ks *k, const uint8_t *in, size_t n,
                        uint8_t *out, size_t cap, size_t *out_pos) {
    size_t i = 0;
    while (i < n) {
        if (k->idx > 0xff) {
            isaac_generate(k);
            k->idx = 0;
        }
        uint32_t w = k->rsl[k->idx];
        for (unsigned j = 0; j < 4u && i < n; ++j, ++i) {
            uint8_t byte = (uint8_t)(in[i] ^ ((w >> (8u * j)) & 0xffu));
            if (*out_pos < cap) out[(*out_pos)++] = byte;
        }
        k->idx++;
    }
}

static int decode_v2(const uint8_t *raw, size_t extent, uint32_t h2,
                     uint32_t size, uint8_t *out, char *err, size_t errcap) {
    size_t pieces = ((size_t)size + ARCH_BLOCK - 1u) / ARCH_BLOCK;
    size_t pos = 0;
    size_t out_pos = 0;
    int stored = 0;
    isaac_ks ks;
    int ks_ready = 0;
    z_stream zs;
    int z_ready = 0;
    int z_done = 0;

    for (size_t i = 0; i < pieces; ++i) {
        if (pos + 4u > extent) {
            if (z_ready) inflateEnd(&zs);
            set_err(err, errcap, "miniz piece truncated");
            return AA_ERR_TRUNCATED;
        }
        uint32_t hdr = le32(raw + pos);
        uint32_t ln = hdr & 0x7fffffffu;
        uint32_t fin = hdr >> 31;
        if (ln > ARCH_PIECE_MAX) {
            if (z_ready) inflateEnd(&zs);
            set_err(err, errcap, "miniz piece too long");
            return AA_ERR_INVALID;
        }
        pos += 4u;
        if (pos + (uint64_t)ln > extent) {
            if (z_ready) inflateEnd(&zs);
            set_err(err, errcap, "miniz piece truncated");
            return AA_ERR_TRUNCATED;
        }
        const uint8_t *payload = raw + pos;
        pos += ln;
        if (!stored) stored = (fin == 0 && ln == ARCH_BLOCK);
        if (stored) {
            if (!ks_ready) {
                isaac_init(&ks, h2);
                ks_ready = 1;
            }
            isaac_apply(&ks, payload, ln, out, (size_t)size, &out_pos);
        } else if (!z_done && out_pos < (size_t)size) {
            if (!z_ready) {
                memset(&zs, 0, sizeof zs);
                if (inflateInit2(&zs, -15) != Z_OK) {
                    set_err(err, errcap, "miniz inflate init failed");
                    return AA_ERR_INVALID;
                }
                z_ready = 1;
            }
            zs.next_in = (Bytef *)(uintptr_t)payload;
            zs.avail_in = (uInt)ln;
            while (zs.avail_in > 0 && out_pos < (size_t)size) {
                zs.next_out = (Bytef *)(out + out_pos);
                zs.avail_out = (uInt)((size_t)size - out_pos);
                int r = inflate(&zs, Z_NO_FLUSH);
                out_pos = (size_t)size - (size_t)zs.avail_out;
                if (r == Z_STREAM_END) {
                    z_done = 1;
                    break;
                }
                if (r != Z_OK) {
                    if (r == Z_BUF_ERROR && (zs.avail_in == 0 || zs.avail_out > 0)) break;
                    if (z_ready) inflateEnd(&zs);
                    set_err(err, errcap, "miniz inflate failed");
                    return AA_ERR_INVALID;
                }
                if (zs.avail_out == 0 || zs.avail_in == 0) break;
            }
        }
    }
    if (z_ready) inflateEnd(&zs);
    if (out_pos < (size_t)size) {
        set_err(err, errcap, "miniz output short");
        return AA_ERR_INVALID;
    }
    return AA_OK;
}

static int decode_archive_entry(int fd, uint64_t file_size, int version,
                                const archive_entry_info *e, uint8_t **out,
                                size_t *out_len, char *err, size_t errcap) {
    uint64_t extent = 0;
    int rc = archive_raw_extent(fd, file_size, version, e, &extent, err, errcap);
    if (rc != AA_OK) return rc;
    uint8_t *raw = (uint8_t *)malloc(extent ? (size_t)extent : 1);
    if (!raw) return AA_ERR_MEMORY;
    if (extent && pread_full(fd, raw, (size_t)extent, e->offset) != 0) {
        free(raw);
        set_err(err, errcap, "archive entry read failed");
        return AA_ERR_IO;
    }
    uint8_t *data = (uint8_t *)malloc((size_t)e->size + 1u);
    if (!data) {
        free(raw);
        return AA_ERR_MEMORY;
    }
    if (version == 0) {
        rc = decode_v0(raw, (size_t)extent, e->h2, e->size, data, err, errcap);
    } else if (version == 1) {
        rc = decode_v1(raw, (size_t)extent, e->size, data, err, errcap);
    } else {
        rc = decode_v2(raw, (size_t)extent, e->h2, e->size, data, err, errcap);
    }
    free(raw);
    if (rc != AA_OK) {
        free(data);
        return rc;
    }
    data[e->size] = 0;
    *out = data;
    *out_len = (size_t)e->size;
    return AA_OK;
}

/* ---- definitions --------------------------------------------------------- */

static void definitions_free_contents(android_achievement_definitions *defs) {
    free(defs->items);
    memset(defs, 0, sizeof *defs);
}

void android_achievements_definitions_free(android_achievement_definitions *defs) {
    if (defs) definitions_free_contents(defs);
}

static int find_packed_dir(const char *payload_dir, char *out, size_t cap) {
    if (!payload_dir || !*payload_dir) return 0;
    char cand[AA_PATH_MAX];
    for (int i = 0; i < 3; ++i) {
        int n = 0;
        if (i == 0) n = snprintf(cand, sizeof cand, "%s/guest/resources/packed", payload_dir);
        else if (i == 1) n = snprintf(cand, sizeof cand, "%s/resources/packed", payload_dir);
        else n = snprintf(cand, sizeof cand, "%s", payload_dir);
        if (n <= 0 || (size_t)n >= sizeof cand) continue;
        if (!is_dir(cand)) continue;
        int any = 0;
        for (size_t a = 0; a < sizeof PACKED_ARCHIVES / sizeof PACKED_ARCHIVES[0]; ++a) {
            char p[AA_PATH_MAX];
            if (path_join(p, sizeof p, cand, PACKED_ARCHIVES[a]) && is_file(p)) {
                any = 1;
                break;
            }
        }
        if (any) {
            if ((size_t)n >= cap) return 0;
            memcpy(out, cand, (size_t)n + 1u);
            return 1;
        }
    }
    return 0;
}

static int bytes_contains(const char *hay, size_t hay_len, const char *needle) {
    size_t nlen = strlen(needle);
    if (nlen == 0 || hay_len < nlen) return 0;
    for (size_t i = 0; i + nlen <= hay_len; ++i) {
        if (memcmp(hay + i, needle, nlen) == 0) return 1;
    }
    return 0;
}

static int parse_definitions_xml(const uint8_t *xml, size_t len,
                                 android_achievement_definitions *out,
                                 char *err, size_t errcap) {
    const char *s = (const char *)xml;
    int item_cap = 64;
    android_achievement_definition *items =
        (android_achievement_definition *)calloc((size_t)item_cap, sizeof *items);
    if (!items) return AA_ERR_MEMORY;
    int count = 0;
    int rejected_empty = 0, rejected_dup = 0, rejected_invalid = 0;
    int malformed = 0;
    if (!bytes_contains(s, len, "</achievements>")) malformed = 1;

    size_t i = 0;
    while (!malformed && i < len) {
        if (s[i] != '<') { ++i; continue; }
        if (i + 3 < len && s[i + 1] == '!' && s[i + 2] == '-' && s[i + 3] == '-') {
            size_t j = i + 4;
            int done = 0;
            while (j + 2 < len) {
                if (s[j] == '-' && s[j + 1] == '-' && s[j + 2] == '>') {
                    i = j + 3;
                    done = 1;
                    break;
                }
                ++j;
            }
            if (!done) {
                malformed = 1;
                break;
            }
            continue;
        }
        const char tag[] = "achievement";
        size_t tlen = sizeof tag - 1u;
        if (i + 1 + tlen <= len && !memcmp(s + i + 1, tag, tlen)) {
            size_t after = i + 1 + tlen;
            if (after < len && (s[after] == ' ' || s[after] == '\t' ||
                                s[after] == '\r' || s[after] == '\n' ||
                                s[after] == '/' || s[after] == '>')) {
                size_t j = after;
                char quote = 0;
                while (j < len) {
                    char ch = s[j];
                    if (quote) {
                        if (ch == quote) quote = 0;
                    } else if (ch == '"' || ch == '\'') {
                        quote = ch;
                    } else if (ch == '>') {
                        break;
                    }
                    ++j;
                }
                if (j >= len) {
                    malformed = 1;
                    break;
                }
                parsed_tag tagv;
                if (parse_achievement_tag(s + after, j - after, &tagv) != 0) {
                    malformed = 1;
                    break;
                } else if (!tagv.has_id) {
                    rejected_invalid++;
                } else if (tagv.name_too_long) {
                    rejected_invalid++;
                } else if (!tagv.steam_name[0]) {
                    rejected_empty++;
                } else {
                    int duplicate_id = 0;
                    int duplicate_name = 0;
                    for (int k = 0; k < count; ++k) {
                        if (items[k].id == tagv.id) duplicate_id = 1;
                        if (!strcmp(items[k].steam_name, tagv.steam_name)) duplicate_name = 1;
                    }
                    if (duplicate_id) {
                        rejected_invalid++;
                    } else if (duplicate_name) {
                        rejected_dup++;
                    } else {
                        if (count == item_cap) {
                            if (item_cap >= AA_DEFINITIONS_MAX) {
                                free(items);
                                set_err(err, errcap, "definitions: too many entries");
                                return AA_ERR_LIMIT;
                            }
                            int next = item_cap * 2;
                            if (next > AA_DEFINITIONS_MAX) next = AA_DEFINITIONS_MAX;
                            android_achievement_definition *grown =
                                (android_achievement_definition *)realloc(
                                    items, (size_t)next * sizeof *items);
                            if (!grown) {
                                free(items);
                                return AA_ERR_MEMORY;
                            }
                            memset(grown + item_cap, 0,
                                   (size_t)(next - item_cap) * sizeof *grown);
                            items = grown;
                            item_cap = next;
                        }
                        android_achievement_definition *d = &items[count++];
                        d->id = tagv.id;
                        snprintf(d->steam_name, sizeof d->steam_name, "%s", tagv.steam_name);
                        snprintf(d->text, sizeof d->text, "%s", tagv.text);
                        snprintf(d->gfx, sizeof d->gfx, "%s", tagv.gfx);
                        snprintf(d->steam_description, sizeof d->steam_description,
                                 "%s", tagv.steam_description);
                    }
                }
                i = j + 1u;
                continue;
            }
        }
        ++i;
    }

    if (malformed) {
        free(items);
        set_err(err, errcap, "definitions: malformed xml");
        return AA_ERR_INVALID;
    }
    out->items = items;
    out->count = count;
    out->rejected_empty_name = rejected_empty;
    out->rejected_duplicate_name = rejected_dup;
    out->rejected_invalid = rejected_invalid;
    return AA_OK;
}

int android_achievements_parse_definitions(const char *payload_dir,
                                           android_achievement_definitions *out,
                                           char *err, size_t errcap) {
    if (!out) return AA_ERR_INVALID;
    memset(out, 0, sizeof *out);
    if (!payload_dir || !*payload_dir) {
        set_err(err, errcap, "definitions: payload dir missing");
        return AA_ERR_INVALID;
    }
    char packed[AA_PATH_MAX];
    if (!find_packed_dir(payload_dir, packed, sizeof packed)) {
        set_err(err, errcap, "definitions: packed archives not found");
        return AA_ERR_INVALID;
    }
    const char *key_path = "resources/achievements.xml";
    uint32_t want_h1 = path_djb2(key_path);
    uint32_t want_h2 = path_fnv1a(key_path);
    int found_any_archive = 0;
    for (size_t a = 0; a < sizeof PACKED_ARCHIVES / sizeof PACKED_ARCHIVES[0]; ++a) {
        char archive_path[AA_PATH_MAX];
        if (!path_join(archive_path, sizeof archive_path, packed, PACKED_ARCHIVES[a])) continue;
        if (!is_file(archive_path)) continue;
        found_any_archive = 1;
        int fd = open(archive_path, O_RDONLY | O_CLOEXEC);
        if (fd < 0) continue;
        struct stat st;
        if (fstat(fd, &st) != 0 || st.st_size < 0) {
            close(fd);
            continue;
        }
        uint64_t file_size = (uint64_t)st.st_size;
        int version = 0;
        archive_entry_info entry;
        char local_err[128] = "";
        int f = find_archive_entry(fd, file_size, want_h1, want_h2, &version,
                                   &entry, local_err, sizeof local_err);
        if (f < 0) {
            close(fd);
            set_err(err, errcap, local_err[0] ? local_err : "definitions: archive error");
            return f;
        }
        if (f == 0) {
            close(fd);
            continue;
        }
        uint8_t *xml = NULL;
        size_t xml_len = 0;
        int rc = decode_archive_entry(fd, file_size, version, &entry, &xml,
                                      &xml_len, local_err, sizeof local_err);
        close(fd);
        if (rc != AA_OK) {
            set_err(err, errcap, local_err[0] ? local_err : "definitions: decode failed");
            return rc;
        }
        android_achievement_definitions fresh;
        memset(&fresh, 0, sizeof fresh);
        rc = parse_definitions_xml(xml, xml_len, &fresh, err, errcap);
        free(xml);
        if (rc == AA_OK) *out = fresh;
        return rc;
    }
    set_err(err, errcap, found_any_archive ? "definitions: achievements.xml missing"
                                           : "definitions: no archives readable");
    return AA_ERR_INVALID;
}

const char *android_achievements_name_for_id(const android_achievement_definitions *defs,
                                             int id) {
    if (!defs || id <= 0) return NULL;
    for (int i = 0; i < defs->count; ++i) {
        if (defs->items[i].id == id) {
            return defs->items[i].steam_name[0] ? defs->items[i].steam_name : NULL;
        }
    }
    return NULL;
}

/* ---- persistentgamedata save parser ------------------------------------- */

static uint32_t pgd_table_entry(uint32_t index) {
    uint32_t c = index & 0xffu;
    c = (c >> 1) ^ ((c & 1u) ? 0xedb88320u : 0u);
    for (int round = 0; round < 7; ++round) {
        uint32_t poly = (c & 1u) ? 0xedb88320u : 0u;
        uint32_t shifted = c >> 1;
        if (c & 0x80000000u) shifted |= 0x80000000u;
        c = shifted ^ poly;
    }
    return c;
}

static uint32_t pgd_crc_step(uint32_t reg, uint8_t byte) {
    uint32_t idx = (reg ^ (uint32_t)byte) & 0xffu;
    return (reg >> 8) ^ pgd_table_entry(idx);
}

uint32_t android_achievements_save_checksum(const uint8_t *data, size_t start,
                                            size_t len) {
    if (!data || start > (size_t)-1 - len) return 0;
    uint32_t reg = ~0xfedcba76u;   /* ~seed from checksum_init(mode=CRC) */
    for (size_t i = 0; i < len; ++i) reg = pgd_crc_step(reg, data[start + i]);
    return ~reg;
}

int android_achievements_parse_save(const uint8_t *data, size_t len,
                                    android_achievement_save *out,
                                    char *err, size_t errcap) {
    if (!data || !out) return AA_ERR_INVALID;
    const size_t payload_off = 0x20u;
    const size_t min_len = payload_off + AA_SAVE_ACHIEVEMENT_COUNT + 4u;
    if (len < AA_SAVE_MAGIC_LEN || memcmp(data, AA_SAVE_MAGIC, AA_SAVE_MAGIC_LEN) != 0) {
        set_err(err, errcap, "save: bad magic");
        return AA_ERR_MAGIC;
    }
    if (len < min_len) {
        set_err(err, errcap, "save: truncated");
        return AA_ERR_TRUNCATED;
    }
    uint32_t section_id = le32(data + 0x14);
    uint32_t count = le32(data + 0x18);
    uint32_t cap = le32(data + 0x1c);
    if (section_id != 1u || count != AA_SAVE_ACHIEVEMENT_COUNT ||
        cap != AA_SAVE_ACHIEVEMENT_COUNT) {
        set_err(err, errcap, "save: unexpected section header");
        return AA_ERR_HEADER;
    }
    uint32_t stored = le32(data + (len - 4u));
    uint32_t computed = android_achievements_save_checksum(data, 0x10u, len - 4u - 0x10u);
    if (stored != computed) {
        set_err(err, errcap, "save: checksum mismatch");
        return AA_ERR_CHECKSUM;
    }
    android_achievement_save tmp;
    memset(&tmp, 0, sizeof tmp);
    int unlocked = 0;
    for (size_t i = 0; i < AA_SAVE_ACHIEVEMENT_COUNT; ++i) {
        uint8_t v = data[payload_off + i];
        /* The game's writer normalizes to 1; its reader treats signed > 0
         * as unlocked (0x80..0xff read as locked). */
        if (v > 0 && v < 0x80) {
            tmp.unlocked[i] = 1;
            unlocked++;
        }
    }
    tmp.unlocked_count = unlocked;
    *out = tmp;
    return AA_OK;
}

int android_achievements_read_save_file(const char *path,
                                        android_achievement_save *out,
                                        char *err, size_t errcap) {
    if (!path || !out) return AA_ERR_INVALID;
    uint8_t *buf = NULL;
    size_t len = 0;
    int missing = 0;
    int rc = read_whole_file(path, AA_SAVE_FILE_MAX, &buf, &len, &missing);
    if (rc != AA_OK) {
        if (missing) set_err(err, errcap, "save: file missing");
        else if (rc == AA_ERR_LIMIT) set_err(err, errcap, "save: file too large");
        else set_err(err, errcap, "save: read failed");
        return rc;
    }
    rc = android_achievements_parse_save(buf, len, out, err, errcap);
    free(buf);
    return rc;
}

/* ---- mapping ------------------------------------------------------------- */

void android_achievements_names_free(android_achievement_names *names) {
    if (!names) return;
    free(names->names);
    memset(names, 0, sizeof *names);
}

int android_achievements_map_unlocked(const android_achievement_definitions *defs,
                                      const android_achievement_save *save,
                                      android_achievement_names *out,
                                      char *err, size_t errcap) {
    if (!defs || !save || !out) return AA_ERR_INVALID;
    memset(out, 0, sizeof *out);
    size_t max_names = defs->count > 0 ? (size_t)defs->count : 1u;
    if (max_names > AA_QUEUE_MAX) max_names = AA_QUEUE_MAX;
    char (*names)[AA_STEAM_NAME_MAX] =
        (char (*)[AA_STEAM_NAME_MAX])calloc(max_names, sizeof *names);
    if (!names) return AA_ERR_MEMORY;
    int count = 0;
    int skipped = 0;
    for (int id = 1; id < AA_SAVE_ACHIEVEMENT_COUNT; ++id) {
        if (!save->unlocked[id]) continue;
        const char *name = android_achievements_name_for_id(defs, id);
        if (!name || !*name) {
            skipped++;
            continue;
        }
        int seen = 0;
        for (int k = 0; k < count; ++k) {
            if (!strcmp(names[k], name)) { seen = 1; break; }
        }
        if (seen) continue;
        if ((size_t)count >= max_names) {
            free(names);
            set_err(err, errcap, "map: name limit reached");
            return AA_ERR_LIMIT;
        }
        snprintf(names[count], AA_STEAM_NAME_MAX, "%s", name);
        count++;
    }
    out->names = names;
    out->count = count;
    out->skipped_unknown = skipped;
    return AA_OK;
}

int android_achievements_diff_save(const android_achievement_save *before,
                                   const android_achievement_save *after,
                                   android_achievement_save *newly) {
    if (!after || !newly) return AA_ERR_INVALID;
    memset(newly, 0, sizeof *newly);
    int count = 0;
    for (int i = 0; i < AA_SAVE_ACHIEVEMENT_COUNT; ++i) {
        int was = before ? before->unlocked[i] : 0;
        if (after->unlocked[i] && !was) {
            newly->unlocked[i] = 1;
            count++;
        }
    }
    newly->unlocked_count = count;
    return AA_OK;
}

/* ---- queue/state persistence -------------------------------------------- */

static char g_state_dir[AA_PATH_MAX];
static int g_initialized;
static int g_network_sync_enabled;
static int g_token_present;
static int g_state_corrupt_rejected;
static int g_last_added;
static int g_last_skipped_unknown;
static int g_last_rejected_achievements;
static char g_last_error[AA_ERROR_CATEGORY_MAX] = AA_DEFAULT_ERROR_CATEGORY;
static char g_last_flush_status[32] = "idle";

static android_achievement_queue_entry g_queue[AA_QUEUE_MAX];
static int g_queue_count;

static android_achievement_definitions g_defs;
static int g_defs_loaded;
static char g_payload_dir[AA_PATH_MAX];

static void set_last_error(const char *cat) {
    sanitize_category(g_last_error, sizeof g_last_error, cat);
}

static int sync_env_disabled(void) {
    const char *v = getenv("ISAAC_STEAM_SYNC");
    return v && strcmp(v, "0") == 0;
}

static int local_only_mode(void) {
    return (!g_network_sync_enabled || !g_token_present || sync_env_disabled()) ? 1 : 0;
}

static int queue_path(char *out, size_t cap) {
    return path_join(out, cap, g_state_dir, AA_QUEUE_FILENAME);
}

static int hex_digit_value(int c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

static int escape_name(const char *in, char *out, size_t cap) {
    static const char hex[] = "0123456789ABCDEF";
    size_t j = 0;
    for (const unsigned char *p = (const unsigned char *)in; *p; ++p) {
        unsigned char c = *p;
        if (c == '%' || c == ' ' || c < 0x20 || c == 0x7f) {
            if (j + 3 >= cap) return -1;
            out[j++] = '%';
            out[j++] = hex[c >> 4];
            out[j++] = hex[c & 0x0f];
        } else {
            if (j + 1 >= cap) return -1;
            out[j++] = (char)c;
        }
    }
    if (j >= cap) return -1;
    out[j] = 0;
    return 0;
}

static int unescape_name(const char *in, char *out, size_t cap) {
    size_t j = 0;
    size_t n = strlen(in);
    for (size_t i = 0; i < n; ++i) {
        char c = in[i];
        if (c == '%') {
            if (i + 2 >= n) return -1;
            int hi = hex_digit_value((unsigned char)in[i + 1]);
            int lo = hex_digit_value((unsigned char)in[i + 2]);
            if (hi < 0 || lo < 0) return -1;
            c = (char)((hi << 4) | lo);
            i += 2;
        }
        if (!c) return -1;
        if (j + 1 >= cap) return -1;
        out[j++] = c;
    }
    out[j] = 0;
    return j > 0 ? 0 : -1;
}

static void queue_clear(void) {
    memset(g_queue, 0, sizeof g_queue);
    g_queue_count = 0;
}

static int queue_find(const char *steam_name) {
    for (int i = 0; i < g_queue_count; ++i) {
        if (!strcmp(g_queue[i].name, steam_name)) return i;
    }
    return -1;
}

static int queue_name_valid(const char *name) {
    if (!name || !*name) return 0;
    size_t n = strlen(name);
    return n < AA_STEAM_NAME_MAX;
}

static int queue_load_file(void) {
    queue_clear();
    g_state_corrupt_rejected = 0;
    char path[AA_PATH_MAX];
    if (!queue_path(path, sizeof path)) return AA_ERR_STATE;
    uint8_t *data = NULL;
    size_t len = 0;
    int missing = 0;
    int rc = read_whole_file(path, AA_STATE_FILE_MAX, &data, &len, &missing);
    if (rc == AA_ERR_IO && missing) return AA_OK; /* first launch */
    if (rc != AA_OK) {
        g_state_corrupt_rejected = 1;
        ach_logf("state: rejected (%s); rebuilding empty", rc == AA_ERR_LIMIT ? "too_large" : "io");
        return AA_OK;
    }
    const char header[] = "ISAACACHQ1\n";
    const size_t hlen = sizeof header - 1u;
    int corrupt = 0;
    if (len < hlen || memcmp(data, header, hlen) != 0) {
        corrupt = 1;
    } else if (len > hlen && data[len - 1] != '\n') {
        corrupt = 1;
    }
    size_t pos = hlen;
    while (!corrupt && pos < len) {
        size_t eol = pos;
        while (eol < len && data[eol] != '\n') ++eol;
        if (eol >= len) { corrupt = 1; break; }
        size_t llen = eol - pos;
        if (llen == 0 || llen >= AA_LINE_MAX) { corrupt = 1; break; }
        char line[AA_LINE_MAX];
        memcpy(line, data + pos, llen);
        line[llen] = 0;
        pos = eol + 1u;
        /* five tab-separated fields: state attempts next_retry error name */
        char *fields[5];
        char *p = line;
        int nf = 0;
        for (; nf < 4; ++nf) {
            char *tab = strchr(p, '\t');
            if (!tab) { corrupt = 1; break; }
            *tab = 0;
            fields[nf] = p;
            p = tab + 1;
        }
        if (corrupt) break;
        fields[4] = p;
        if (strchr(fields[4], '\t')) { corrupt = 1; break; }
        int state;
        if (!strcmp(fields[0], "pending")) state = AA_QUEUE_PENDING;
        else if (!strcmp(fields[0], "confirmed")) state = AA_QUEUE_CONFIRMED;
        else { corrupt = 1; break; }
        char *endp = NULL;
        long attempts = strtol(fields[1], &endp, 10);
        if (!endp || *endp || attempts < 0 || attempts > 1000000) { corrupt = 1; break; }
        long long retry = strtoll(fields[2], &endp, 10);
        if (!endp || *endp || retry < 0) { corrupt = 1; break; }
        char cat[AA_ERROR_CATEGORY_MAX];
        sanitize_category(cat, sizeof cat, fields[3]);
        char name[AA_STEAM_NAME_MAX];
        if (unescape_name(fields[4], name, sizeof name) != 0) { corrupt = 1; break; }
        if (queue_find(name) >= 0 || g_queue_count >= AA_QUEUE_MAX) {
            corrupt = 1;
            break;
        }
        android_achievement_queue_entry *e = &g_queue[g_queue_count++];
        snprintf(e->name, sizeof e->name, "%s", name);
        e->state = state;
        e->attempts = (int)attempts;
        e->next_retry_epoch = (int64_t)retry;
        snprintf(e->last_error, sizeof e->last_error, "%s", cat);
    }
    free(data);
    if (corrupt) {
        queue_clear();
        g_state_corrupt_rejected = 1;
        ach_logf("state: rejected (corrupt); rebuilding empty");
    }
    return AA_OK;
}

static int write_all_fd(int fd, const void *buf, size_t len) {
    const uint8_t *p = (const uint8_t *)buf;
    size_t done = 0;
    while (done < len) {
        ssize_t n = write(fd, p + done, len - done);
        if (n < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        if (n == 0) return -1;
        done += (size_t)n;
    }
    return 0;
}

int android_achievements_queue_save(char *err, size_t errcap) {
    if (!g_initialized || !g_state_dir[0]) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    char path[AA_PATH_MAX];
    char tmp[AA_PATH_MAX];
    if (!queue_path(path, sizeof path) ||
        snprintf(tmp, sizeof tmp, "%s.tmp.%ld", path, (long)getpid()) >= (int)sizeof tmp) {
        set_err(err, errcap, "state: path too long");
        return AA_ERR_STATE;
    }
    int fd = open(tmp, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0600);
    if (fd < 0) {
        set_err(err, errcap, "state: create failed");
        return AA_ERR_IO;
    }
    int ok = 1;
    const char header[] = "ISAACACHQ1\n";
    if (write_all_fd(fd, header, sizeof header - 1u) != 0) ok = 0;
    for (int i = 0; ok && i < g_queue_count; ++i) {
        const android_achievement_queue_entry *e = &g_queue[i];
        char esc[AA_STEAM_NAME_MAX * 3 + 1];
        if (escape_name(e->name, esc, sizeof esc) != 0) { ok = 0; break; }
        char cat[AA_ERROR_CATEGORY_MAX];
        sanitize_category(cat, sizeof cat, e->last_error);
        char line[AA_LINE_MAX];
        int n = snprintf(line, sizeof line, "%s\t%d\t%lld\t%s\t%s\n",
                         e->state == AA_QUEUE_CONFIRMED ? "confirmed" : "pending",
                         e->attempts, (long long)e->next_retry_epoch, cat, esc);
        if (n <= 0 || (size_t)n >= sizeof line) { ok = 0; break; }
        if (write_all_fd(fd, line, (size_t)n) != 0) ok = 0;
    }
    if (ok && fsync(fd) != 0) ok = 0;
    if (close(fd) != 0) ok = 0;
    if (!ok) {
        unlink(tmp);
        set_err(err, errcap, "state: write failed");
        return AA_ERR_IO;
    }
    if (rename(tmp, path) != 0) {
        unlink(tmp);
        set_err(err, errcap, "state: rename failed");
        return AA_ERR_IO;
    }
    g_state_corrupt_rejected = 0;
    int dfd = open(g_state_dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
    if (dfd >= 0) {
        fsync(dfd);
        close(dfd);
    }
    return AA_OK;
}

/* Enqueues without persisting; returns 1 added, 0 already present, negative error. */
static int queue_enqueue_mem(const char *steam_name) {
    if (!queue_name_valid(steam_name)) return AA_ERR_INVALID;
    int at = queue_find(steam_name);
    if (at >= 0) {
        /* Confirmed stays confirmed; pending stays as-is. */
        return 0;
    }
    if (g_queue_count >= AA_QUEUE_MAX) return AA_ERR_LIMIT;
    android_achievement_queue_entry *e = &g_queue[g_queue_count++];
    memset(e, 0, sizeof *e);
    snprintf(e->name, sizeof e->name, "%s", steam_name);
    e->state = AA_QUEUE_PENDING;
    e->attempts = 0;
    e->next_retry_epoch = 0;
    snprintf(e->last_error, sizeof e->last_error, "%s", AA_DEFAULT_ERROR_CATEGORY);
    return 1;
}

/* ---- runtime operations -------------------------------------------------- */

void android_achievements_shutdown(void) {
    queue_clear();
    memset(&g_transport, 0, sizeof g_transport);
    g_transport_installed = 0;
    g_transport_id[0] = 0;
    definitions_free_contents(&g_defs);
    g_defs_loaded = 0;
    g_payload_dir[0] = 0;
    g_state_dir[0] = 0;
    g_initialized = 0;
    g_network_sync_enabled = 0;
    g_token_present = 0;
    g_state_corrupt_rejected = 0;
    g_last_added = 0;
    g_last_skipped_unknown = 0;
    g_last_rejected_achievements = 0;
    snprintf(g_last_error, sizeof g_last_error, "%s", AA_DEFAULT_ERROR_CATEGORY);
    snprintf(g_last_flush_status, sizeof g_last_flush_status, "idle");
}

int android_achievements_init_state(const char *app_private_dir,
                                    int network_sync_enabled, int token_present,
                                    char *err, size_t errcap) {
    if (!app_private_dir || !*app_private_dir) {
        set_err(err, errcap, "state: directory missing");
        return AA_ERR_INVALID;
    }
    size_t len = strlen(app_private_dir);
    if (len >= sizeof g_state_dir) {
        set_err(err, errcap, "state: directory too long");
        return AA_ERR_STATE;
    }
    memcpy(g_state_dir, app_private_dir, len + 1u);
    g_network_sync_enabled = network_sync_enabled ? 1 : 0;
    g_token_present = token_present ? 1 : 0;
    g_initialized = 1;
    g_last_added = 0;
    g_last_skipped_unknown = 0;
    g_last_rejected_achievements = 0;
    snprintf(g_last_flush_status, sizeof g_last_flush_status, "idle");
    set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    if (mkdir(g_state_dir, 0700) != 0 && errno != EEXIST) {
        set_err(err, errcap, "state: cannot create directory");
        ach_logf("state: init failed (directory)");
        set_last_error("io");
        return AA_ERR_IO;
    }
    int rc = queue_load_file();
    if (rc != AA_OK) {
        set_last_error("state");
        set_err(err, errcap, "state: load failed");
        return rc;
    }
    ach_logf("state: init entries=%d local_only=%d corrupt_rejected=%d",
             g_queue_count, local_only_mode(), g_state_corrupt_rejected);
    return AA_OK;
}

int android_achievements_load_definitions(const char *payload_dir,
                                          char *err, size_t errcap) {
    if (!payload_dir || !*payload_dir) {
        set_last_error("definitions");
        set_err(err, errcap, "definitions: payload dir missing");
        return AA_ERR_INVALID;
    }
    android_achievement_definitions fresh;
    memset(&fresh, 0, sizeof fresh);
    int rc = android_achievements_parse_definitions(payload_dir, &fresh, err, errcap);
    if (rc != AA_OK) {
        set_last_error("definitions");
        ach_logf("definitions: rejected (%s)",
                 rc == AA_ERR_INVALID ? "invalid" :
                 rc == AA_ERR_TRUNCATED ? "truncated" :
                 rc == AA_ERR_UNSUPPORTED ? "unsupported" :
                 rc == AA_ERR_MEMORY ? "memory" : "io");
        return rc;
    }
    definitions_free_contents(&g_defs);
    g_defs = fresh;
    g_defs_loaded = 1;
    size_t plen = strlen(payload_dir);
    if (plen >= sizeof g_payload_dir) plen = sizeof g_payload_dir - 1u;
    memcpy(g_payload_dir, payload_dir, plen);
    g_payload_dir[plen] = 0;
    g_last_rejected_achievements = g_defs.rejected_empty_name +
                                   g_defs.rejected_duplicate_name +
                                   g_defs.rejected_invalid;
    g_last_skipped_unknown = 0;
    set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    ach_logf("definitions: loaded=%d empty_name=%d duplicate_name=%d invalid=%d",
             g_defs.count, g_defs.rejected_empty_name,
             g_defs.rejected_duplicate_name, g_defs.rejected_invalid);
    return AA_OK;
}

static int scan_saves_enqueue(const char *saves_dir, const char *label,
                              char *err, size_t errcap) {
    if (!g_initialized) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    if (!g_defs_loaded) {
        set_err(err, errcap, "definitions: not loaded");
        set_last_error("definitions");
        return AA_ERR_STATE;
    }
    if (!saves_dir || !*saves_dir) {
        set_err(err, errcap, "saves: directory missing");
        return AA_ERR_INVALID;
    }
    char doc_dir[AA_PATH_MAX];
    int n = snprintf(doc_dir, sizeof doc_dir, "%s/%s", saves_dir, AA_SAVE_SUBDIR);
    if (n <= 0 || (size_t)n >= sizeof doc_dir) {
        set_err(err, errcap, "saves: path too long");
        return AA_ERR_INVALID;
    }
    android_achievement_save combined;
    memset(&combined, 0, sizeof combined);
    int valid = 0, missing = 0, rejected = 0;
    int any_unlocked = 0;
    for (int slot = 1; slot <= 3; ++slot) {
        char path[AA_PATH_MAX];
        int pn = snprintf(path, sizeof path, "%s/persistentgamedata%d.dat", doc_dir, slot);
        if (pn <= 0 || (size_t)pn >= sizeof path) continue;
        uint8_t *buf = NULL;
        size_t len = 0;
        int miss = 0;
        int rc = read_whole_file(path, AA_SAVE_FILE_MAX, &buf, &len, &miss);
        if (rc == AA_ERR_IO && miss) {
            missing++;
            continue;
        }
        if (rc != AA_OK) {
            rejected++;
            ach_logf("%s: save slot %d rejected (%s)", label, slot,
                     rc == AA_ERR_LIMIT ? "too_large" : "io");
            continue;
        }
        android_achievement_save parsed;
        char perr[96] = "";
        rc = android_achievements_parse_save(buf, len, &parsed, perr, sizeof perr);
        free(buf);
        if (rc != AA_OK) {
            rejected++;
            ach_logf("%s: save slot %d rejected (%s)", label, slot,
                     rc == AA_ERR_MAGIC ? "magic" :
                     rc == AA_ERR_HEADER ? "header" :
                     rc == AA_ERR_TRUNCATED ? "truncated" :
                     rc == AA_ERR_CHECKSUM ? "checksum" : "invalid");
            continue;
        }
        valid++;
        for (int i = 0; i < AA_SAVE_ACHIEVEMENT_COUNT; ++i) {
            if (parsed.unlocked[i]) {
                combined.unlocked[i] = 1;
                any_unlocked = 1;
            }
        }
    }
    int mapped_count = 0;
    int skipped_unknown = 0;
    int added = 0;
    if (any_unlocked) {
        android_achievement_names names;
        int rc = android_achievements_map_unlocked(&g_defs, &combined, &names, err, errcap);
        if (rc != AA_OK) {
            set_last_error("map");
            return rc;
        }
        mapped_count = names.count;
        skipped_unknown = names.skipped_unknown;
        for (int i = 0; i < names.count; ++i) {
            int r = queue_enqueue_mem(names.names[i]);
            if (r == 1) added++;
            else if (r < 0) {
                android_achievements_names_free(&names);
                set_last_error("queue");
                set_err(err, errcap, "queue: enqueue failed");
                return r;
            }
        }
        android_achievements_names_free(&names);
    }
    g_last_added = added;
    g_last_skipped_unknown = skipped_unknown;
    if (added > 0 || g_state_corrupt_rejected) {
        int rc = android_achievements_queue_save(err, errcap);
        if (rc != AA_OK) {
            set_last_error("state");
            return rc;
        }
    }
    if (valid == 0) {
        ach_logf("%s: no valid local save (missing=%d rejected=%d); local-only re-earn",
                 label, missing, rejected);
        set_last_error(rejected ? "save_rejected" : AA_DEFAULT_ERROR_CATEGORY);
    } else {
        ach_logf("%s: slots valid=%d rejected=%d missing=%d mapped=%d added=%d unknown=%d pending=%d",
                 label, valid, rejected, missing, mapped_count, added,
                 skipped_unknown, g_queue_count);
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    }
    return AA_OK;
}

int android_achievements_backfill(const char *payload_dir, const char *saves_dir,
                                  char *err, size_t errcap) {
    int rc = android_achievements_load_definitions(payload_dir, err, errcap);
    if (rc != AA_OK) return rc;
    return scan_saves_enqueue(saves_dir, "backfill", err, errcap);
}

int android_achievements_capture_save(const uint8_t *data, size_t len,
                                      char *err, size_t errcap) {
    if (!g_initialized) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    if (!g_defs_loaded) {
        set_err(err, errcap, "definitions: not loaded");
        set_last_error("definitions");
        return AA_ERR_STATE;
    }
    android_achievement_save save;
    int rc = android_achievements_parse_save(data, len, &save, err, errcap);
    if (rc != AA_OK) {
        set_last_error(rc == AA_ERR_MAGIC ? "magic" :
                       rc == AA_ERR_HEADER ? "header" :
                       rc == AA_ERR_TRUNCATED ? "truncated" :
                       rc == AA_ERR_CHECKSUM ? "checksum" : "invalid");
        ach_logf("capture: save rejected (%s)", g_last_error);
        return rc;
    }
    android_achievement_names names;
    rc = android_achievements_map_unlocked(&g_defs, &save, &names, err, errcap);
    if (rc != AA_OK) {
        set_last_error("map");
        return rc;
    }
    int mapped_count = names.count;
    int skipped = names.skipped_unknown;
    int added = 0;
    for (int i = 0; i < names.count; ++i) {
        int r = queue_enqueue_mem(names.names[i]);
        if (r == 1) added++;
        else if (r < 0) {
            android_achievements_names_free(&names);
            set_last_error("queue");
            set_err(err, errcap, "queue: enqueue failed");
            return r;
        }
    }
    android_achievements_names_free(&names);
    g_last_added = added;
    g_last_skipped_unknown = skipped;
    if (added > 0 || g_state_corrupt_rejected) {
        rc = android_achievements_queue_save(err, errcap);
        if (rc != AA_OK) {
            set_last_error("state");
            return rc;
        }
    }
    set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    ach_logf("capture: unlock events mapped=%d added=%d unknown=%d pending=%d",
             mapped_count, added, skipped, g_queue_count);
    return AA_OK;
}

int android_achievements_enqueue_save_diff(const android_achievement_save *before,
                                           const android_achievement_save *after,
                                           char *err, size_t errcap) {
    if (!g_initialized) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    if (!g_defs_loaded) {
        set_err(err, errcap, "definitions: not loaded");
        set_last_error("definitions");
        return AA_ERR_STATE;
    }
    if (!before || !after) {
        set_err(err, errcap, "save: diff input missing");
        return AA_ERR_INVALID;
    }
    android_achievement_save diff;
    int rc = android_achievements_diff_save(before, after, &diff);
    if (rc != AA_OK) return rc;
    android_achievement_names names;
    rc = android_achievements_map_unlocked(&g_defs, &diff, &names, err, errcap);
    if (rc != AA_OK) {
        set_last_error("map");
        return rc;
    }
    int mapped_count = names.count;
    int skipped = names.skipped_unknown;
    int added = 0;
    for (int i = 0; i < names.count; ++i) {
        int r = queue_enqueue_mem(names.names[i]);
        if (r == 1) added++;
        else if (r < 0) {
            android_achievements_names_free(&names);
            set_last_error("queue");
            set_err(err, errcap, "queue: enqueue failed");
            return r;
        }
    }
    android_achievements_names_free(&names);
    g_last_added = added;
    g_last_skipped_unknown = skipped;
    if (added > 0 || g_state_corrupt_rejected) {
        rc = android_achievements_queue_save(err, errcap);
        if (rc != AA_OK) {
            set_last_error("state");
            return rc;
        }
    }
    set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    ach_logf("capture: save diff mapped=%d added=%d unknown=%d pending=%d",
             mapped_count, added, skipped, g_queue_count);
    return AA_OK;
}

int android_achievements_capture_saves_dir(const char *saves_dir,
                                           char *err, size_t errcap) {
    return scan_saves_enqueue(saves_dir, "capture", err, errcap);
}

int android_achievements_enqueue(const char *steam_name, char *err, size_t errcap) {
    if (!g_initialized) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    int rc = queue_enqueue_mem(steam_name);
    if (rc < 0) {
        set_last_error("queue");
        set_err(err, errcap, rc == AA_ERR_LIMIT ? "queue: full" : "queue: invalid name");
        return rc;
    }
    if (rc == 1) {
        g_last_added = 1;
        int s = android_achievements_queue_save(err, errcap);
        if (s != AA_OK) {
            set_last_error("state");
            return s;
        }
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    } else {
        g_last_added = 0;
    }
    return AA_OK;
}

static int entry_is_due(const android_achievement_queue_entry *e,
                        int64_t now_epoch) {
    return e->state == AA_QUEUE_PENDING && now_epoch >= e->next_retry_epoch;
}

int android_achievements_due_count(int64_t now_epoch) {
    if (!g_initialized) return AA_ERR_STATE;
    int due = 0;
    for (int i = 0; i < g_queue_count; ++i) {
        if (entry_is_due(&g_queue[i], now_epoch)) due++;
    }
    return due;
}

int android_achievements_queue_due_names(int64_t now_epoch,
                                         android_achievement_names *out) {
    if (!out) return AA_ERR_INVALID;
    memset(out, 0, sizeof *out);
    if (!g_initialized) return AA_ERR_STATE;
    int due = android_achievements_due_count(now_epoch);
    if (due < 0) return due;
    size_t cap = due > 0 ? (size_t)due : 1u;
    char (*names)[AA_STEAM_NAME_MAX] =
        (char (*)[AA_STEAM_NAME_MAX])calloc(cap, sizeof *names);
    if (!names) return AA_ERR_MEMORY;
    int count = 0;
    for (int i = 0; i < g_queue_count; ++i) {
        if (!entry_is_due(&g_queue[i], now_epoch)) continue;
        snprintf(names[count], AA_STEAM_NAME_MAX, "%s", g_queue[i].name);
        count++;
    }
    out->names = names;
    out->count = count;
    out->skipped_unknown = 0;
    return AA_OK;
}

int android_achievements_flush_request(int64_t now_epoch, char *err, size_t errcap) {
    if (!g_initialized) {
        set_err(err, errcap, "state: not initialized");
        return AA_ERR_STATE;
    }
    int due = 0;
    int waiting = 0;
    int pending = 0;
    int confirmed = 0;
    for (int i = 0; i < g_queue_count; ++i) {
        const android_achievement_queue_entry *e = &g_queue[i];
        if (e->state == AA_QUEUE_CONFIRMED) {
            confirmed++;
            continue;
        }
        pending++;
        if (entry_is_due(e, now_epoch)) due++;
        else waiting++;
    }
    if (local_only_mode()) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "local-only");
        ach_logf("flush: deferred (local-only; due=%d waiting=%d)", due, waiting);
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
        return AA_FLUSH_DEFERRED_UNVERIFIED;
    }
    if (!transport_usable()) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "deferred/unverified");
        ach_logf("flush: deferred/unverified (transport not verified; due=%d waiting=%d)",
                 due, waiting);
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
        return AA_FLUSH_DEFERRED_UNVERIFIED;
    }
    if (due == 0) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "nothing-due");
        ach_logf("flush: transport=%s due=0 waiting=%d ok=0 fail=0 unverified=0 "
                 "pending=%d confirmed=%d",
                 g_transport_id, waiting, pending, confirmed);
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
        return AA_FLUSH_OK;
    }
    android_achievement_names due_names;
    int rc = android_achievements_queue_due_names(now_epoch, &due_names);
    if (rc != AA_OK) {
        set_last_error("queue");
        set_err(err, errcap, "flush: due selection failed");
        return rc;
    }
    int ok = 0, fail = 0, unverified = 0;
    int state_failed = 0;
    for (int i = 0; i < due_names.count; ++i) {
        char perr[128] = "";
        int prc = g_transport.publish(g_transport.user, due_names.names[i],
                                      perr, sizeof perr);
        if (prc == AA_PUBLISH_OK) {
            if (android_achievements_apply_ack(due_names.names[i]) != AA_OK) {
                fail++;
                state_failed = 1;
                break;
            }
            ok++;
        } else if (prc == AA_PUBLISH_UNVERIFIED) {
            if (android_achievements_apply_failure(due_names.names[i],
                                                   "transport_unverified",
                                                   now_epoch) != AA_OK) {
                fail++;
                state_failed = 1;
                break;
            }
            unverified++;
            break; /* transport not verified: stop this flush */
        } else {
            if (android_achievements_apply_failure(due_names.names[i],
                                                   "publish_failed",
                                                   now_epoch) != AA_OK) {
                fail++;
                state_failed = 1;
                break;
            }
            fail++;
        }
    }
    int attempted = due_names.count;
    android_achievements_names_free(&due_names);
    pending = 0;
    confirmed = 0;
    for (int i = 0; i < g_queue_count; ++i) {
        if (g_queue[i].state == AA_QUEUE_CONFIRMED) confirmed++;
        else pending++;
    }
    int flush_rc;
    if (state_failed) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "failed");
        flush_rc = AA_FLUSH_FAILED;
        set_last_error("state");
        set_err(err, errcap, "flush: state update failed");
    } else if (ok > 0 && fail == 0 && unverified == 0) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "published");
        flush_rc = AA_FLUSH_OK;
        set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    } else if (ok > 0) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "partial");
        flush_rc = AA_FLUSH_PARTIAL;
        set_last_error(fail ? "publish_failed" : "transport_unverified");
    } else if (unverified > 0) {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "deferred/unverified");
        flush_rc = AA_FLUSH_DEFERRED_UNVERIFIED;
        set_last_error("transport_unverified");
    } else {
        snprintf(g_last_flush_status, sizeof g_last_flush_status, "failed");
        flush_rc = AA_FLUSH_FAILED;
        set_last_error("publish_failed");
    }
    ach_logf("flush: transport=%s due=%d waiting=%d ok=%d fail=%d unverified=%d "
             "pending=%d confirmed=%d",
             g_transport_id, attempted, waiting, ok, fail, unverified,
             pending, confirmed);
    return flush_rc;
}

int android_achievements_apply_ack(const char *steam_name) {
    if (!g_initialized || !queue_name_valid(steam_name)) return AA_ERR_INVALID;
    int at = queue_find(steam_name);
    if (at < 0) return AA_ERR_INVALID;
    android_achievement_queue_entry *e = &g_queue[at];
    if (e->state != AA_QUEUE_CONFIRMED) {
        android_achievement_queue_entry prev = *e;
        e->state = AA_QUEUE_CONFIRMED;
        e->next_retry_epoch = 0;
        e->attempts = 0;
        snprintf(e->last_error, sizeof e->last_error, "%s", AA_DEFAULT_ERROR_CATEGORY);
        if (android_achievements_queue_save(NULL, 0) != AA_OK) {
            /* Confirmation is only valid once persisted: roll back memory so a
             * failed state write never leaves an unconfirmed-looking entry. */
            *e = prev;
            set_last_error("state");
            return AA_ERR_IO;
        }
    }
    set_last_error(AA_DEFAULT_ERROR_CATEGORY);
    ach_logf("queue: transport ack confirmed entries=%d", g_queue_count);
    return AA_OK;
}

static int64_t backoff_delay(int attempts) {
    int shift = attempts > 1 ? attempts - 1 : 0;
    if (shift > 6) shift = 6;
    int64_t delay = (int64_t)AA_BACKOFF_BASE_SEC << shift;
    if (delay > AA_BACKOFF_MAX_SEC) delay = AA_BACKOFF_MAX_SEC;
    if (delay < AA_BACKOFF_BASE_SEC) delay = AA_BACKOFF_BASE_SEC;
    return delay;
}

int android_achievements_apply_failure(const char *steam_name, const char *category,
                                       int64_t now_epoch) {
    if (!g_initialized || !queue_name_valid(steam_name)) return AA_ERR_INVALID;
    int at = queue_find(steam_name);
    if (at < 0) return AA_ERR_INVALID;
    android_achievement_queue_entry *e = &g_queue[at];
    if (e->state == AA_QUEUE_CONFIRMED) {
        return AA_OK; /* never demote a confirmed entry */
    }
    android_achievement_queue_entry prev = *e;
    if (e->attempts < 1000000) e->attempts++;
    int64_t delay = backoff_delay(e->attempts);
    e->next_retry_epoch = now_epoch + delay;
    sanitize_category(e->last_error, sizeof e->last_error,
                      category && *category ? category : "unknown");
    if (android_achievements_queue_save(NULL, 0) != AA_OK) {
        /* Retry state only changes once persisted; keep the old in-memory
         * entry if the atomic save failed so attempts/backoff cannot drift. */
        *e = prev;
        set_last_error("state");
        return AA_ERR_IO;
    }
    set_last_error(e->last_error);
    ach_logf("queue: failure kept pending attempts=%d backoff=%lld", e->attempts,
             (long long)delay);
    return AA_OK;
}

int android_achievements_status(android_achievement_status *out) {
    if (!out) return AA_ERR_INVALID;
    memset(out, 0, sizeof *out);
    out->total = g_queue_count;
    for (int i = 0; i < g_queue_count; ++i) {
        if (g_queue[i].state == AA_QUEUE_CONFIRMED) {
            out->confirmed++;
        } else {
            out->pending++;
            if (g_queue[i].attempts > 0) out->retrying++;
        }
    }
    out->local_only = local_only_mode();
    out->network_sync_enabled = (g_network_sync_enabled && !sync_env_disabled()) ? 1 : 0;
    out->token_present = g_token_present ? 1 : 0;
    out->transport_verified = transport_usable() ? 1 : 0;
    out->state_corrupt_rejected = g_state_corrupt_rejected;
    out->last_added = g_last_added;
    out->last_skipped_unknown = g_last_skipped_unknown;
    out->last_rejected_achievements = g_last_rejected_achievements;
    snprintf(out->last_error_category, sizeof out->last_error_category, "%s", g_last_error);
    snprintf(out->last_flush_status, sizeof out->last_flush_status, "%s", g_last_flush_status);
    return AA_OK;
}

int android_achievements_queue_count(void) {
    return g_queue_count;
}

int android_achievements_queue_get(int index, android_achievement_queue_entry *out) {
    if (!out || index < 0 || index >= g_queue_count) return AA_ERR_INVALID;
    *out = g_queue[index];
    return AA_OK;
}
