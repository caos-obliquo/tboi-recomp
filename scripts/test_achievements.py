#!/usr/bin/env python3
"""Deterministic offline tests for the local achievement core.

Synthetic fixtures only: no live Steam, no network, no adb, no real saves or
game definitions. The C implementation is compiled into a tiny harness under
/tmp/opencode when a host C compiler is available; otherwise only the static
checks run and the C tests are skipped with a clear message.
"""

from __future__ import annotations

import os
import shutil
import struct
import subprocess
import tempfile
import unittest
import urllib.parse
import zlib
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
REPO_ROOT = SCRIPT_DIR.parent
ANDROID_DIR = REPO_ROOT / "android"
ACH_C = ANDROID_DIR / "android_achievements.c"
ACH_H = ANDROID_DIR / "android_achievements.h"
JNI_C = ANDROID_DIR / "android_jni.c"
BUILD_PY = ANDROID_DIR / "build_android.py"
PATCH = REPO_ROOT / "patches" / "0002-steam-achievements-android.patch"

SAVE_MAGIC = b"ISAACNGSAVE10R  "
SAVE_MAGIC_OLD = b"ISAACNGSAVE09R  "
SAVE_COUNT = 642
MASK32 = 0xFFFFFFFF
ARCH_MAGIC = b"ARCH000"
ARCH_HEADER_SIZE = 14
ARCH_TABLE_RECORD = 20
ARCH_BLOCK = 0x400
ARCH_PIECE_MAX = 0x7FF
ARCH_RAW_XOR_CONST = 0xF9524287


def _fold_byte(c: int) -> int:
    if 65 <= c <= 90:
        c += 32
    if c == 92:
        c = 47
    return c


def _djb2(path: str) -> int:
    h = 0x1505
    for c in path.encode("utf-8"):
        h = (h * 33 + _fold_byte(c)) & MASK32
    return h


def _fnv1a(path: str) -> int:
    h = 0x5BB2220E
    for c in path.encode("utf-8"):
        h = ((h ^ _fold_byte(c)) * 0x1000193) & MASK32
    return h


def _raw_keys(h2: int, ndw: int) -> list[int]:
    k = ((h2 ^ ARCH_RAW_XOR_CONST) | 1) & MASK32
    keys: list[int] = []
    for _ in range(ndw):
        keys.append(k)
        k ^= (k << 8) & MASK32
        k ^= k >> 9
        k ^= (k << 23) & MASK32
    return keys


def _reorder_word(b: bytes, sel: int) -> bytes:
    if sel == 2:
        return bytes((b[3], b[2], b[1], b[0]))
    if sel == 9:
        return bytes((b[1], b[0], b[3], b[2]))
    if sel == 13:
        return bytes((b[2], b[3], b[0], b[1]))
    return b


def _raw_encode(data: bytes, h2: int) -> bytes:
    padded = data + b"\0" * ((-len(data)) % 4)
    ndw = len(padded) // 4
    keys = _raw_keys(h2, ndw)
    out = bytearray()
    for i, k in enumerate(keys):
        word = padded[i * 4:(i + 1) * 4]
        transformed = _reorder_word(word, k & 0xF)
        out += (int.from_bytes(transformed, "little") ^ k).to_bytes(4, "little")
    return bytes(out)


def _deflate_raw(data: bytes) -> bytes:
    co = zlib.compressobj(9, zlib.DEFLATED, -15)
    return co.compress(data) + co.flush()


MASK64 = 0xFFFFFFFFFFFFFFFF


def _isaac_mix(v: list[int]) -> list[int]:
    a, b, c, d, e, f, g, h = v
    a = (a ^ ((b << 11) & MASK32)) & MASK32
    d = (d + a) & MASK32
    b = (b + c) & MASK32
    b = (b ^ (c >> 2)) & MASK32
    e = (e + b) & MASK32
    c = (c + d) & MASK32
    c = (c ^ ((d << 8) & MASK32)) & MASK32
    f = (f + c) & MASK32
    d = (d + e) & MASK32
    d = (d ^ (e >> 16)) & MASK32
    g = (g + d) & MASK32
    e = (e + f) & MASK32
    e = (e ^ ((f << 10) & MASK32)) & MASK32
    h = (h + e) & MASK32
    f = (f + g) & MASK32
    f = (f ^ (g >> 4)) & MASK32
    a = (a + f) & MASK32
    g = (g + h) & MASK32
    g = (g ^ ((h << 8) & MASK32)) & MASK32
    b = (b + g) & MASK32
    h = (h + a) & MASK32
    h = (h ^ (a >> 9)) & MASK32
    c = (c + h) & MASK32
    a = (a + b) & MASK32
    return [a, b, c, d, e, f, g, h]


class _IsaacKeystream:
    """Python port of the archive v2 ISAAC keystream (see android_achievements.c)."""

    def __init__(self, seed: int) -> None:
        seed &= MASK32
        low = ((((seed << 15) & MASK32) ^ seed) << 8) & MASK32
        low = (low ^ (seed >> 9) ^ seed) & MASK32
        state = ((seed << 32) | low) & MASK64
        rsl = [0] * 256
        for i in range(256):
            xs = ((state ^ (state >> 18)) >> 27) & MASK32
            rot = (state >> 59) & 31
            rsl[i] = ((xs >> rot) | ((xs << ((32 - rot) & 31)) & MASK32)) & MASK32
            state = (state * 0x5851F42D4C957F2D + 0x7F) & MASK64
        v = [0x9E3779B9] * 8
        for _ in range(4):
            v = _isaac_mix(v)
        mm = [0] * 256
        src = rsl
        for _pass in range(2):
            for i in range(0, 256, 8):
                for j in range(8):
                    v[j] = (v[j] + src[i + j]) & MASK32
                v = _isaac_mix(v)
                for j in range(8):
                    mm[i + j] = v[j]
            src = mm
        self.rsl = rsl
        self.mm = mm
        self.aa = 0
        self.bb = 0
        self.cc = 0
        self.idx = 0
        self._generate()

    def _generate(self) -> None:
        self.cc = (self.cc + 1) & MASK32
        self.bb = (self.bb + self.cc) & MASK32
        for i in range(256):
            x = self.mm[i]
            sel = i & 3
            if sel == 0:
                self.aa = (self.aa ^ ((self.aa << 13) & MASK32)) & MASK32
            elif sel == 1:
                self.aa = (self.aa ^ (self.aa >> 6)) & MASK32
            elif sel == 2:
                self.aa = (self.aa ^ ((self.aa << 2) & MASK32)) & MASK32
            else:
                self.aa = (self.aa ^ (self.aa >> 16)) & MASK32
            self.aa = (self.aa + self.mm[(i + 128) & 0xFF]) & MASK32
            y = (self.mm[(x >> 2) & 0xFF] + self.aa + self.bb) & MASK32
            self.mm[i] = y
            self.bb = (self.mm[(y >> 10) & 0xFF] + x) & MASK32
            self.rsl[i] = self.bb

    def apply(self, data: bytes) -> bytes:
        out = bytearray()
        i = 0
        n = len(data)
        while i < n:
            if self.idx > 0xFF:
                self._generate()
                self.idx = 0
            w = self.rsl[self.idx]
            for j in range(4):
                if i >= n:
                    break
                out.append(data[i] ^ ((w >> (8 * j)) & 0xFF))
                i += 1
            self.idx += 1
        return bytes(out)


def _v2_stored_entry_raw(data: bytes, h2: int) -> tuple[bytes, int]:
    """Build a v2 stored-keystream entry (first piece full non-final block)."""
    if len(data) <= ARCH_BLOCK:
        raise ValueError("stored v2 fixture requires more than one block")
    pieces = (len(data) + ARCH_BLOCK - 1) // ARCH_BLOCK
    ks = _IsaacKeystream(h2)
    raw = bytearray()
    for i in range(pieces):
        chunk = data[i * ARCH_BLOCK:(i + 1) * ARCH_BLOCK]
        enc = ks.apply(chunk)
        fin = 0x80000000 if i == pieces - 1 else 0
        raw += struct.pack("<I", len(enc) | fin)
        raw += enc
    return bytes(raw), len(data)


def _v1_lzw_entry_raw(data: bytes) -> tuple[bytes, int]:
    """Build a v1 LZW entry using literal codes (decoder-compatible bit packing).

    Mirrors the C decoder's width growth across pieces; literal codes stay
    valid while the decoder's dictionary fills in the background.
    """
    pieces = max(1, (len(data) + ARCH_BLOCK - 1) // ARCH_BLOCK)
    next_code = 0x100
    width = 8
    raw = bytearray()
    pos = 0
    for pi in range(pieces):
        chunk = data[pos:pos + ARCH_BLOCK]
        pos += len(chunk)
        out = bytearray()
        buf = 0
        nbits = 0

        def emit(code: int, w: int) -> None:
            nonlocal buf, nbits
            buf = (buf << w) | code
            nbits += w
            while nbits >= 8:
                nbits -= 8
                out.append((buf >> nbits) & 0xFF)

        if chunk:
            emit(chunk[0], width)
            for byte in chunk[1:]:
                if next_code + 1 > 0xFFF:
                    next_code = 0x100
                    width = 8
                    emit(byte, 8)
                    continue
                while (1 << width) <= next_code:
                    if width < 12:
                        width += 1
                    else:
                        break
                emit(byte, width)
                next_code += 1
        if nbits:
            out.append((buf << (8 - nbits)) & 0xFF)
        if len(out) > ARCH_PIECE_MAX:
            raise ValueError("synthetic LZW piece too large")
        fin = 0x80000000 if pi == pieces - 1 else 0
        raw += struct.pack("<I", len(out) | fin)
        raw += bytes(out)
    return bytes(raw), len(data)


def _v2_entry_raw(data: bytes, h2: int) -> tuple[bytes, int]:
    comp = _deflate_raw(data)
    pieces = max(1, (len(data) + ARCH_BLOCK - 1) // ARCH_BLOCK)
    base = len(comp) // pieces
    rem = len(comp) % pieces
    chunks: list[bytes] = []
    pos = 0
    for i in range(pieces):
        take = base + (1 if i < rem else 0)
        chunks.append(comp[pos:pos + take])
        pos += take
    raw = bytearray()
    for i, chunk in enumerate(chunks):
        if len(chunk) > ARCH_PIECE_MAX:
            raise ValueError("synthetic deflate piece too large")
        fin = 0x80000000 if i == pieces - 1 else 0
        raw += struct.pack("<I", len(chunk) | fin)
        raw += chunk
    return bytes(raw), len(data)


def build_archive(version: int, entries: dict[str, bytes], *,
                  stored: bool = False) -> bytes:
    """Build a minimal synthetic KAGE ARCH000 archive (v0/v1/v2)."""
    records = []
    blob = bytearray()
    pos = ARCH_HEADER_SIZE
    for path, data in entries.items():
        h1 = _djb2(path)
        h2 = _fnv1a(path)
        if version == 0:
            raw = _raw_encode(data, h2)
            size = len(data)
        elif version == 1:
            raw, size = _v1_lzw_entry_raw(data)
        elif version == 2:
            if stored:
                raw, size = _v2_stored_entry_raw(data, h2)
            else:
                raw, size = _v2_entry_raw(data, h2)
        else:
            raise ValueError("build_archive supports synthetic v0/v1/v2 only")
        records.append((h1, h2, pos, size))
        blob += raw
        pos += len(raw)
    table_offset = ARCH_HEADER_SIZE + len(blob)
    header = ARCH_MAGIC + bytes((version,)) + struct.pack("<I", table_offset)
    header += struct.pack("<H", len(records))
    table = b"".join(struct.pack("<IIIII", h1, h2, off, size, 0)
                     for h1, h2, off, size in records)
    return header + bytes(blob) + table


def _xml_attr(value: str) -> str:
    escaped = (value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;"))
    if '"' in value:
        escaped = escaped.replace("'", "&apos;")
        return "'" + escaped + "'"
    escaped = escaped.replace('"', "&quot;")
    return '"' + escaped + '"'


def make_achievements_xml(defs: list[dict[str, object]]) -> bytes:
    lines = ['<achievements gfxroot="gfx/ui/achievement/">']
    for d in defs:
        attrs = [f"id={_xml_attr(str(d['id']))}"]
        for key, xml_key in (("text", "text"), ("gfx", "gfx"),
                             ("steam_name", "steam_name"),
                             ("steam_description", "steam_description")):
            if key in d and d[key] is not None:
                attrs.append(f"{xml_key}={_xml_attr(str(d[key]))}")
        lines.append("  <achievement " + " ".join(attrs) + " />")
    lines.append("</achievements>")
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


def make_payload(root: Path, archives: dict[str, bytes]) -> Path:
    packed = root / "guest" / "resources" / "packed"
    packed.mkdir(parents=True, exist_ok=True)
    for name, data in archives.items():
        (packed / name).write_bytes(data)
    return root


def _pgd_table_entry(index: int) -> int:
    c = index & 0xFF
    c = ((c >> 1) ^ (0xEDB88320 if c & 1 else 0)) & MASK32
    for _ in range(7):
        poly = 0xEDB88320 if c & 1 else 0
        shifted = (c >> 1) | (0x80000000 if c & 0x80000000 else 0)
        c = (shifted ^ poly) & MASK32
    return c


def pgd_crc(data: bytes) -> int:
    reg = (~0xFEDCBA76) & MASK32
    for b in data[0x10:]:
        reg = ((reg >> 8) ^ _pgd_table_entry((reg ^ b) & 0xFF)) & MASK32
    return (~reg) & MASK32


def make_save(
    unlocked_ids: tuple[int, ...] = (),
    *,
    magic: bytes = SAVE_MAGIC,
    section_id: int = 1,
    count: int = SAVE_COUNT,
    cap: int = SAVE_COUNT,
    extra: bytes = b"",
    payload_bytes: bytes | None = None,
    crc_override: int | None = None,
) -> bytes:
    header = magic + b"\0" * 4 + struct.pack("<III", section_id, count, cap)
    if payload_bytes is None:
        payload = bytearray(SAVE_COUNT)
        for i in unlocked_ids:
            if not 0 <= i < SAVE_COUNT:
                raise ValueError(f"achievement id out of range: {i}")
            payload[i] = 1
        payload_bytes = bytes(payload)
    raw = header + payload_bytes + extra
    crc = pgd_crc(raw) if crc_override is None else crc_override
    return raw + struct.pack("<I", crc & MASK32)


DEFAULT_XML = make_achievements_xml([
    {"id": 1, "text": "empty name entry", "gfx": "a.png"},
    {"id": 41, "text": "Synthetic Lamb One", "gfx": "l1.png",
     "steam_name": "Synthetic Lamb One", "steam_description": "l1"},
    {"id": 221, "text": "Synthetic Lamb Two", "gfx": "l2.png",
     "steam_name": "Synthetic Lamb Two", "steam_description": "l2"},
    {"id": 239, "text": "Synthetic Lamb Three", "gfx": "l3.png",
     "steam_name": "Synthetic Lamb Three", "steam_description": "l3"},
    {"id": 348, "text": "Synthetic Lamb Four", "gfx": "l4.png",
     "steam_name": "Synthetic Lamb Four", "steam_description": "l4"},
    {"id": 484, "text": 'You unlocked "The Lost"', "gfx": "lost.png",
     "steam_name": "The Baleful", "steam_description": "???"},
])

NORMAL_PAYLOAD_ARCHIVES = {"afterbirthp.a": build_archive(2, {"resources/achievements.xml": DEFAULT_XML})}


HARNESS_C = r"""
#include "android_achievements.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static void log_cb(void *user, const char *line) {
    (void)user;
    printf("log\t%s\n", line);
}

static unsigned char *read_all(const char *path, size_t *len) {
    FILE *f = fopen(path, "rb");
    if (!f) return NULL;
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); return NULL; }
    long n = ftell(f);
    if (n < 0) { fclose(f); return NULL; }
    if (fseek(f, 0, SEEK_SET) != 0) { fclose(f); return NULL; }
    unsigned char *buf = (unsigned char *)malloc((size_t)n ? (size_t)n : 1u);
    if (!buf) { fclose(f); return NULL; }
    size_t got = fread(buf, 1, (size_t)n, f);
    fclose(f);
    *len = got;
    return buf;
}

static void print_status(void) {
    android_achievement_status st;
    if (android_achievements_status(&st) != AA_OK) return;
    printf("status\ttotal=%d\tpending=%d\tconfirmed=%d\tretrying=%d\t"
           "local_only=%d\tnetwork=%d\ttoken=%d\tverified=%d\tcorrupt=%d\t"
           "last_added=%d\tlast_skipped=%d\tlast_rejected=%d\tlast_error=%s\tlast_flush=%s\n",
           st.total, st.pending, st.confirmed, st.retrying, st.local_only,
           st.network_sync_enabled, st.token_present, st.transport_verified,
           st.state_corrupt_rejected, st.last_added, st.last_skipped_unknown,
           st.last_rejected_achievements, st.last_error_category,
           st.last_flush_status);
}

static void print_queue(void) {
    int n = android_achievements_queue_count();
    printf("queue_count=%d\n", n);
    for (int i = 0; i < n; ++i) {
        android_achievement_queue_entry e;
        if (android_achievements_queue_get(i, &e) != AA_OK) continue;
        printf("entry\t%s\t%s\t%d\t%lld\t%s\n", e.name,
               e.state == AA_QUEUE_CONFIRMED ? "confirmed" : "pending",
               e.attempts, (long long)e.next_retry_epoch, e.last_error);
    }
}

static int g_mock_mode = 0; /* 0 ok, 1 fail all, 2 unverified result, 3 fail named, 4 unverified after first */
static const char *g_mock_fail_name = NULL;
static int g_mock_calls = 0;

static int mock_publish(void *user, const char *steam_name, char *err, size_t errcap) {
    (void)user;
    int call_no = g_mock_calls++;
    printf("publish\t%s\n", steam_name);
    if (g_mock_mode == 1) {
        if (err && errcap) snprintf(err, errcap, "mock failure");
        return AA_PUBLISH_FAIL;
    }
    if (g_mock_mode == 2) {
        if (err && errcap) snprintf(err, errcap, "mock unverified");
        return AA_PUBLISH_UNVERIFIED;
    }
    if (g_mock_mode == 3 && g_mock_fail_name && !strcmp(steam_name, g_mock_fail_name)) {
        if (err && errcap) snprintf(err, errcap, "mock failure");
        return AA_PUBLISH_FAIL;
    }
    if (g_mock_mode == 4 && call_no >= 1) {
        if (err && errcap) snprintf(err, errcap, "mock unverified");
        return AA_PUBLISH_UNVERIFIED;
    }
    return AA_PUBLISH_OK;
}

static void install_mock_transport(const char *mode) {
    g_mock_calls = 0;
    if (!strcmp(mode, "none")) {
        android_achievements_set_transport(NULL);
        return;
    }
    android_achievement_transport tr;
    memset(&tr, 0, sizeof tr);
    if (!strcmp(mode, "null-publish")) {
        tr.id = "mock-null-publish";
        tr.verified = 1;
        android_achievements_set_transport(&tr);
        return;
    }
    if (!strcmp(mode, "fail")) {
        tr.id = "mock-fail";
        tr.verified = 1;
        g_mock_mode = 1;
    } else if (!strcmp(mode, "unverified-result")) {
        tr.id = "mock-unverified-result";
        tr.verified = 1;
        g_mock_mode = 2;
    } else if (!strcmp(mode, "unverified-transport")) {
        tr.id = "mock-unverified-transport";
        tr.verified = 0;
        g_mock_mode = 0;
    } else if (!strcmp(mode, "fail-one")) {
        tr.id = "mock-fail-one";
        tr.verified = 1;
        g_mock_mode = 3;
    } else if (!strcmp(mode, "unverified-second")) {
        tr.id = "mock-unverified-second";
        tr.verified = 1;
        g_mock_mode = 4;
    } else {
        tr.id = "mock-ok";
        tr.verified = 1;
        g_mock_mode = 0;
    }
    tr.publish = mock_publish;
    tr.user = NULL;
    android_achievements_set_transport(&tr);
}

static void print_init(int argc, char **argv) {
    char err[256] = "";
    int net = argc > 3 ? atoi(argv[3]) : 0;
    int tok = argc > 4 ? atoi(argv[4]) : 0;
    int rc = android_achievements_init_state(argv[2], net, tok, err, sizeof err);
    printf("init_rc=%d\n", rc);
    if (err[0]) printf("err=%s\n", err);
    print_status();
    print_queue();
}

int main(int argc, char **argv) {
    android_achievements_set_log(log_cb, NULL);
    if (argc < 2) return 2;
    const char *cmd = argv[1];
    if (!strcmp(cmd, "defs") && argc >= 3) {
        android_achievement_definitions defs;
        memset(&defs, 0xAA, sizeof defs);
        char err[256] = "";
        int rc = android_achievements_parse_definitions(argv[2], &defs, err, sizeof err);
        printf("rc=%d\n", rc);
        if (err[0]) printf("err=%s\n", err);
        if (rc == AA_OK) {
            printf("count=%d\nempty=%d\ndup=%d\ninvalid=%d\n", defs.count,
                   defs.rejected_empty_name, defs.rejected_duplicate_name,
                   defs.rejected_invalid);
            for (int i = 0; i < defs.count; ++i) {
                android_achievement_definition *d = &defs.items[i];
                printf("def\t%d\t%s\t%s\t%s\t%s\n", d->id, d->steam_name,
                       d->text, d->gfx, d->steam_description);
            }
        }
        android_achievements_definitions_free(&defs);
        return 0;
    }
    if (!strcmp(cmd, "save") && argc >= 3) {
        size_t len = 0;
        unsigned char *buf = read_all(argv[2], &len);
        if (!buf) { printf("rc=%d\nerr=read_failed\n", AA_ERR_IO); return 0; }
        android_achievement_save out;
        memset(&out, 0xAA, sizeof out);
        out.unlocked_count = -12345;
        char err[256] = "";
        int rc = android_achievements_parse_save(buf, len, &out, err, sizeof err);
        free(buf);
        printf("rc=%d\n", rc);
        if (err[0]) printf("err=%s\n", err);
        if (rc == AA_OK) {
            printf("unlocked=%d\nids=", out.unlocked_count);
            int first = 1;
            for (int i = 0; i < AA_SAVE_ACHIEVEMENT_COUNT; ++i) {
                if (!out.unlocked[i]) continue;
                printf("%s%d", first ? "" : ",", i);
                first = 0;
            }
            printf("\n");
        } else {
            printf("untouched=%d\n",
                   (out.unlocked_count == -12345 && out.unlocked[484] == 0xAA) ? 1 : 0);
        }
        return 0;
    }
    if (!strcmp(cmd, "map") && argc >= 4) {
        android_achievement_definitions defs;
        android_achievement_save save;
        android_achievement_names names;
        memset(&defs, 0xAA, sizeof defs);
        memset(&save, 0, sizeof save);
        memset(&names, 0xAA, sizeof names);
        char err[256] = "";
        int rc = android_achievements_parse_definitions(argv[2], &defs, err, sizeof err);
        printf("defs_rc=%d\n", rc);
        if (err[0]) printf("defs_err=%s\n", err);
        if (rc != AA_OK) return 0;
        size_t len = 0;
        unsigned char *buf = read_all(argv[3], &len);
        if (!buf) { printf("save_rc=%d\n", AA_ERR_IO); android_achievements_definitions_free(&defs); return 0; }
        rc = android_achievements_parse_save(buf, len, &save, err, sizeof err);
        free(buf);
        printf("save_rc=%d\n", rc);
        if (rc != AA_OK) { android_achievements_definitions_free(&defs); return 0; }
        rc = android_achievements_map_unlocked(&defs, &save, &names, err, sizeof err);
        printf("map_rc=%d\n", rc);
        if (err[0]) printf("map_err=%s\n", err);
        if (rc == AA_OK) {
            printf("names_count=%d\nskipped=%d\n", names.count, names.skipped_unknown);
            for (int i = 0; i < names.count; ++i) printf("name\t%s\n", names.names[i]);
            android_achievements_names_free(&names);
        }
        android_achievements_definitions_free(&defs);
        return 0;
    }
    if (!strcmp(cmd, "loaddefs") && argc >= 3) {
        char err[256] = "";
        int rc = android_achievements_load_definitions(argv[2], err, sizeof err);
        printf("rc=%d\n", rc);
        if (err[0]) printf("err=%s\n", err);
        return 0;
    }
    if (!strcmp(cmd, "init") && argc >= 5) {
        print_init(argc, argv);
        return 0;
    }
    if (!strcmp(cmd, "load") && argc >= 5) {
        print_init(argc, argv);
        return 0;
    }
    if (!strcmp(cmd, "backfill") && argc >= 7) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[5]),
                                                 atoi(argv[6]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_backfill(argv[3], argv[4], err, sizeof err);
            printf("backfill_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
        } else if (err[0]) {
            printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "capture") && argc >= 7) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[5]),
                                                 atoi(argv[6]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_load_definitions(argv[3], err, sizeof err);
            printf("defs_rc=%d\n", rc);
        }
        if (rc == AA_OK) {
            size_t len = 0;
            unsigned char *buf = read_all(argv[4], &len);
            if (!buf) {
                rc = AA_ERR_IO;
                printf("capture_rc=%d\nerr=read_failed\n", rc);
            } else {
                rc = android_achievements_capture_save(buf, len, err, sizeof err);
                free(buf);
                printf("capture_rc=%d\n", rc);
                if (err[0]) printf("err=%s\n", err);
            }
        } else if (err[0]) {
            printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "capture-saves") && argc >= 7) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[5]),
                                                 atoi(argv[6]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_load_definitions(argv[3], err, sizeof err);
            printf("defs_rc=%d\n", rc);
        }
        if (rc == AA_OK) {
            rc = android_achievements_capture_saves_dir(argv[4], err, sizeof err);
            printf("capture_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
        } else if (err[0]) {
            printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "diff") && argc >= 8) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[6]),
                                                 atoi(argv[7]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_load_definitions(argv[3], err, sizeof err);
            printf("defs_rc=%d\n", rc);
        }
        if (rc == AA_OK) {
            android_achievement_save before;
            android_achievement_save after;
            memset(&before, 0, sizeof before);
            memset(&after, 0, sizeof after);
            rc = android_achievements_read_save_file(argv[4], &before, err, sizeof err);
            if (rc == AA_OK)
                rc = android_achievements_read_save_file(argv[5], &after, err, sizeof err);
            printf("save_rc=%d\n", rc);
            if (rc == AA_OK) {
                rc = android_achievements_enqueue_save_diff(&before, &after, err, sizeof err);
                printf("diff_rc=%d\n", rc);
                if (err[0]) printf("err=%s\n", err);
            }
        } else if (err[0]) {
            printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "flush") && argc >= 6) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[4]),
                                                 atoi(argv[5]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_flush_request(strtoll(argv[3], NULL, 10),
                                                    err, sizeof err);
            printf("flush_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "flushm") && argc >= 7) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[4]),
                                                 atoi(argv[5]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            if (argc > 7) g_mock_fail_name = argv[7];
            install_mock_transport(argv[6]);
            rc = android_achievements_flush_request(strtoll(argv[3], NULL, 10),
                                                    err, sizeof err);
            printf("flush_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "due") && argc >= 4) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], 0, 0, err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            int64_t now = strtoll(argv[3], NULL, 10);
            int due = android_achievements_due_count(now);
            printf("due_count=%d\n", due);
            android_achievement_names names;
            memset(&names, 0xAA, sizeof names);
            rc = android_achievements_queue_due_names(now, &names);
            printf("due_names_rc=%d\n", rc);
            if (rc == AA_OK) {
                printf("due_names_count=%d\n", names.count);
                for (int i = 0; i < names.count; ++i)
                    printf("due_name\t%s\n", names.names[i]);
                android_achievements_names_free(&names);
            }
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "dueuninit")) {
        int due = android_achievements_due_count(0);
        printf("uninit_due=%d\n", due);
        android_achievement_names names;
        memset(&names, 0xAA, sizeof names);
        int rc = android_achievements_queue_due_names(0, &names);
        printf("uninit_names_rc=%d\n", rc);
        printf("uninit_zeroed=%d\n",
               (names.names == NULL && names.count == 0 &&
                names.skipped_unknown == 0) ? 1 : 0);
        rc = android_achievements_queue_due_names(0, NULL);
        printf("null_out_rc=%d\n", rc);
        char err[128] = "sentinel";
        rc = android_achievements_flush_request(0, err, sizeof err);
        printf("uninit_flush_rc=%d\n", rc);
        printf("uninit_flush_err=%s\n",
               strstr(err, "not initialized") ? "not_initialized" : err);
        return 0;
    }
    if (!strcmp(cmd, "restart") && argc >= 5) {
        char err[256] = "";
        int net = atoi(argv[3]);
        int tok = atoi(argv[4]);
        int rc = android_achievements_init_state(argv[2], net, tok, err, sizeof err);
        printf("init_rc=%d\n", rc);
        printf("first_count=%d\n", android_achievements_queue_count());
        android_achievements_shutdown();
        printf("after_shutdown_count=%d\n", android_achievements_queue_count());
        err[0] = 0;
        rc = android_achievements_init_state(argv[2], net, tok, err, sizeof err);
        printf("reload_rc=%d\n", rc);
        if (err[0]) printf("err=%s\n", err);
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "ack") && argc >= 4) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], 0, 0, err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_apply_ack(argv[3]);
            printf("ack_rc=%d\n", rc);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "fail") && argc >= 6) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], 0, 0, err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_apply_failure(argv[3], argv[4],
                                                    strtoll(argv[5], NULL, 10));
            printf("fail_rc=%d\n", rc);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "enqueue") && argc >= 4) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], 0, 0, err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            rc = android_achievements_enqueue(argv[3], err, sizeof err);
            printf("enqueue_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
        }
        print_status();
        print_queue();
        return 0;
    }
    if (!strcmp(cmd, "flushfail") && argc >= 6) {
        char err[256] = "";
        int rc = android_achievements_init_state(argv[2], atoi(argv[4]),
                                                 atoi(argv[5]), err, sizeof err);
        printf("init_rc=%d\n", rc);
        if (rc == AA_OK) {
            /* Replace the queue path with a directory so the atomic state
             * rename fails after the transport call returns. */
            char path[2048];
            snprintf(path, sizeof path, "%s/%s", argv[2], AA_QUEUE_FILENAME);
            (void)remove(path);
            if (mkdir(path, 0700) != 0) return 4;
            install_mock_transport(argc > 6 ? argv[6] : "ok");
            rc = android_achievements_flush_request(strtoll(argv[3], NULL, 10),
                                                    err, sizeof err);
            printf("flush_rc=%d\n", rc);
            if (err[0]) printf("err=%s\n", err);
            (void)rmdir(path);
        }
        print_status();
        print_queue();
        return 0;
    }
    return 3;
}
"""


def parse_output(text: str) -> dict[str, object]:
    info: dict[str, object] = {
        "logs": [], "entries": [], "defs": [], "names": [], "due_names": [],
        "publishes": [], "status": {}, "kv": {},
    }
    for line in text.splitlines():
        if not line:
            continue
        if line.startswith("log\t"):
            info["logs"].append(line.split("\t", 1)[1])
            continue
        parts = line.split("\t")
        if parts[0] == "publish" and len(parts) >= 2:
            info["publishes"].append(parts[1])
            continue
        if parts[0] == "entry" and len(parts) >= 6:
            info["entries"].append({
                "name": parts[1],
                "state": parts[2],
                "attempts": int(parts[3]),
                "next_retry": int(parts[4]),
                "last_error": parts[5],
            })
            continue
        if parts[0] == "def" and len(parts) >= 6:
            info["defs"].append({
                "id": int(parts[1]),
                "steam_name": parts[2],
                "text": parts[3],
                "gfx": parts[4],
                "steam_description": parts[5],
            })
            continue
        if parts[0] == "name" and len(parts) >= 2:
            info["names"].append(parts[1])
            continue
        if parts[0] == "due_name" and len(parts) >= 2:
            info["due_names"].append(parts[1])
            continue
        if parts[0] == "status":
            status = {}
            for item in parts[1:]:
                key, _, val = item.partition("=")
                status[key] = val
            info["status"] = status
            continue
        if "=" in line:
            key, _, val = line.partition("=")
            info["kv"][key] = val
    return info


class AchievementFixtureBuilder:
    """Small helpers shared by the tests."""

    @staticmethod
    def write_saves(saves_dir: Path, slots: dict[int, bytes]) -> Path:
        doc_dir = (saves_dir / "documents" / "my games" /
                   "binding of isaac repentance+")
        doc_dir.mkdir(parents=True, exist_ok=True)
        for slot, data in slots.items():
            (doc_dir / f"persistentgamedata{slot}.dat").write_bytes(data)
        return saves_dir


def _upstream_head_text(rel: str) -> str | None:
    """Return a tracked upstream file's pristine git-HEAD text if present.

    The gitignored clone under src/erofey88 may already have patches 0001-0003
    applied; reading HEAD keeps the patch context check independent of the
    working tree. Falls back to the on-disk file, or None when the upstream
    tree is absent (for example in CI).
    """
    upstream_root = REPO_ROOT / "src" / "erofey88"
    git = shutil.which("git")
    if git is not None:
        result = subprocess.run(
            [git, "-C", str(upstream_root), "show", f"HEAD:{rel}"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            check=False,
        )
        if result.returncode == 0:
            return result.stdout.decode("utf-8")
    path = upstream_root / rel
    if path.is_file():
        return path.read_text(encoding="utf-8")
    return None


class AchievementStaticTest(unittest.TestCase):
    def test_build_registration_includes_android_achievements(self) -> None:
        text = BUILD_PY.read_text(encoding="utf-8")
        self.assertIn('AND / "android_achievements.c"', text,
                      "android_achievements.c must be registered in build_android.py")
        self.assertTrue(ACH_C.is_file() and ACH_H.is_file(),
                        "achievement core files missing")

    def test_patch_has_provenance_and_upstream_headers(self) -> None:
        text = PATCH.read_text(encoding="utf-8")
        self.assertIn("Provenance:", text)
        self.assertIn(
            "diff --git a/sources/isaac-switch-native/host/native/native_main.c "
            "b/sources/isaac-switch-native/host/native/native_main.c", text)
        self.assertIn("--- a/sources/isaac-switch-native/host/native/native_main.c", text)
        self.assertIn("+++ b/sources/isaac-switch-native/host/native/native_main.c", text)
        self.assertIn("isaac_fs_set_persist_observer", text)
        self.assertIn("g_persist_observer", text)
        self.assertNotIn("/home/", text, "personal absolute path in patch")

    def test_patch_applies_cleanly_to_context_copy(self) -> None:
        git = shutil.which("git")
        if not git:
            self.skipTest("git not available for patch apply check")
        rel = "sources/isaac-switch-native/host/native/native_main.c"
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            target = root / rel
            target.parent.mkdir(parents=True)
            pristine = _upstream_head_text(rel)
            if pristine is not None:
                target.write_text(pristine, encoding="utf-8")
            else:
                lines = ["/* synthetic pinned-host context */"] * 490
                lines[433 - 1] = ""
                lines[434 - 1] = ("typedef int (*isaac_fs_persist_fn)(const char *key, "
                                  "const char *src, const uint8_t *data, uint32_t len);")
                lines[435 - 1] = "typedef int (*isaac_fs_unlink_fn)(const char *key, const char *src);"
                lines[436 - 1] = "void isaac_fs_set_persist_hooks(isaac_fs_persist_fn p, isaac_fs_unlink_fn u);"
                lines[437 - 1] = ""
                lines[438 - 1] = "static unsigned g_persisted, g_unlinked, g_restored;"
                lines[472 - 1] = "    if (ok) remove(path);                      /* the SD's rename does not replace a file */"
                lines[473 - 1] = "#endif"
                lines[474 - 1] = "    if (ok) ok = rename(tmp, path) == 0;        /* a crash never leaves half a save */"
                lines[475 - 1] = "    if (ok) ++g_persisted;"
                lines[476 - 1] = "    return ok;"
                lines[477 - 1] = "}"
                target.write_text("\n".join(lines) + "\n", encoding="utf-8")
            result = subprocess.run(
                [git, "apply", "--check", str(PATCH)],
                cwd=str(root), capture_output=True, text=True, check=False)
            self.assertEqual(result.returncode, 0,
                             result.stdout + result.stderr)

    def test_readme_runbook_applies_both_patches_in_order(self) -> None:
        text = (REPO_ROOT / "README.md").read_text(encoding="utf-8")
        cmd1 = "git -C src/erofey88 apply ../../patches/0001-native-steamcm-android-tls.patch"
        cmd2 = "git -C src/erofey88 apply ../../patches/0002-steam-achievements-android.patch"
        self.assertIn(cmd1, text)
        self.assertIn(cmd2, text)
        self.assertLess(text.index(cmd1), text.index(cmd2),
                        "patch 0001 must be applied before patch 0002")
        self.assertIn("0002-steam-achievements-android.patch", text)

    def test_jni_persist_observer_only_installed_after_init(self) -> None:
        text = JNI_C.read_text(encoding="utf-8")
        self.assertIn("int ach_ready = 0;", text)
        install = "if (ach_ready) isaac_fs_set_persist_observer(android_save_observer);"
        clear = "if (ach_ready) isaac_fs_set_persist_observer(NULL);"
        self.assertIn(install, text)
        self.assertIn(clear, text)
        self.assertIn("ach_ready = 1;", text)
        self.assertLess(text.index("ach_ready = 1;"), text.index(install),
                        "observer must be installed only after init_state succeeds")

    def test_header_documents_parser_output_contracts(self) -> None:
        text = ACH_H.read_text(encoding="utf-8")
        self.assertIn("zeroed on entry", text)
        self.assertIn("left untouched on failure", text)

    def test_header_declares_due_api_and_retry_policy(self) -> None:
        text = ACH_H.read_text(encoding="utf-8")
        self.assertIn("android_achievements_due_count(int64_t now_epoch)", text)
        self.assertIn("android_achievements_queue_due_names(int64_t now_epoch", text)
        self.assertIn("now_epoch >= next_retry_epoch", text)
        self.assertIn("Confirmed entries are never due", text)
        self.assertIn("Only an explicit transport acknowledgement", text)
        self.assertIn("60s .. 3600s", text)
        self.assertIn("void android_achievements_shutdown(void);", text)
        ach_c = ACH_C.read_text(encoding="utf-8")
        self.assertIn("void android_achievements_shutdown(void) {", ach_c)
        self.assertIn("void android_achievements_shutdown(void) {\n    queue_clear();",
                      ach_c)

    def test_jni_real_clock_and_shutdown_wiring(self) -> None:
        text = JNI_C.read_text(encoding="utf-8")
        self.assertIn("#include <time.h>", text)
        flush_call = "android_achievements_flush_request((int64_t)time(NULL)"
        self.assertEqual(text.count(flush_call), 2,
                         "startup and clean-quit flush must use real wall clock")
        self.assertNotIn("android_achievements_flush_request(0,", text)
        self.assertNotIn("android_achievements_flush_request(1,", text)
        first_flush = text.index(flush_call)
        last_flush = text.rindex(flush_call)
        backfill = text.index("android_achievements_backfill(root, saves")
        main_call = text.index("int rc = isaac_native_main(4, argv);")
        shutdown = text.index("android_achievements_shutdown();")
        push = text.index("steam_sync_run(1, internal_game, saves)")
        self.assertLess(backfill, first_flush,
                        "startup retry evaluation must run after backfill")
        self.assertLess(first_flush, main_call)
        self.assertLess(main_call, last_flush)
        self.assertLess(last_flush, shutdown,
                        "state must be freed after the clean-quit flush")
        self.assertLess(shutdown, push,
                        "achievement shutdown must run before the Cloud push")

    def test_jni_privacy_token_log_and_internal_path(self) -> None:
        text = JNI_C.read_text(encoding="utf-8")
        self.assertNotIn("account %llu", text,
                         "numeric account id log must be removed")
        self.assertIn(": token present", text,
                      "token logging must be presence-only")
        self.assertIn("steam_sync_run(0, internal_game, saves)", text)
        self.assertIn("steam_sync_run(1, internal_game, saves)", text)
        self.assertNotIn("steam_sync_run(0, root, saves)", text)
        self.assertIn('"%s/steam-token.txt", internal_game', text)
        self.assertIn("token_file_status", text)
        self.assertIn("isaac_fs_set_persist_observer(android_save_observer)", text)
        self.assertIn("isaac_fs_set_persist_observer(NULL)", text)
        self.assertIn("android_achievements_backfill(root, saves", text)
        self.assertIn("android_achievements_capture_saves_dir(saves", text)

    def test_no_hardcoded_unlock_names_or_counts(self) -> None:
        c_text = ACH_C.read_text(encoding="utf-8")
        h_text = ACH_H.read_text(encoding="utf-8")
        for text in (c_text, h_text):
            self.assertNotIn("The Baleful", text)
            self.assertNotIn("Lamb", text)
            self.assertNotIn("588", text)
        self.assertNotIn("webapi", c_text.lower())
        self.assertNotIn("getaddrinfo", c_text)
        self.assertNotIn("socket(", c_text)
        self.assertNotIn("https://", c_text.lower())

    def test_no_real_save_or_definition_artifacts_tracked(self) -> None:
        forbidden_ext = {".dat", ".a"}
        android_dir = REPO_ROOT / "android"
        for path in android_dir.rglob("*"):
            if not path.is_file() or path.suffix not in forbidden_ext:
                continue
            rel = path.relative_to(android_dir)
            if "vendor" in rel.parts:
                continue
            self.fail(f"unexpected game-derived artifact in android/: {rel.as_posix()}")

    def test_crc_table_matches_verified_evidence(self) -> None:
        self.assertEqual(_pgd_table_entry(1), 0x09073096,
                         "non-standard arithmetic-shift CRC table evidence")
        self.assertNotEqual(_pgd_table_entry(1), 0x77073096)

    def test_header_declares_transport_interface(self) -> None:
        text = ACH_H.read_text(encoding="utf-8")
        self.assertIn("typedef struct android_achievement_transport", text)
        self.assertIn("const char *id;", text)
        self.assertIn("int verified;", text)
        self.assertIn(
            "int (*publish)(void *user, const char *steam_name, char *err, "
            "size_t errcap);", text)
        self.assertIn("void android_achievements_set_transport(", text)
        self.assertIn("#define AA_PUBLISH_OK", text)
        self.assertIn("#define AA_PUBLISH_FAIL", text)
        self.assertIn("#define AA_PUBLISH_UNVERIFIED", text)
        self.assertIn("#define AA_FLUSH_OK", text)
        self.assertIn("#define AA_FLUSH_PARTIAL", text)
        self.assertIn("#define AA_FLUSH_FAILED", text)
        self.assertIn("default: none installed", text.lower())

    def test_flush_confirms_only_on_publish_ok(self) -> None:
        text = ACH_C.read_text(encoding="utf-8")
        self.assertIn("void android_achievements_set_transport(", text)
        self.assertIn("static int transport_usable(void)", text)
        self.assertIn("if (prc == AA_PUBLISH_OK)", text)
        ack_pos = text.index("android_achievements_apply_ack(due_names.names[i])")
        ok_pos = text.index("if (prc == AA_PUBLISH_OK)")
        self.assertLess(ok_pos, ack_pos,
                        "apply_ack must be reached only from the publish-ok branch")
        self.assertIn('android_achievements_apply_failure(due_names.names[i],\n'
                      '                                                   "publish_failed"', text)
        self.assertIn('"transport_unverified"', text)
        self.assertNotIn("webapi", text.lower())

    def test_jni_default_off_transport_wiring(self) -> None:
        text = JNI_C.read_text(encoding="utf-8")
        self.assertIn("android_achievements_set_transport(NULL);", text)
        self.assertNotIn("android_achievements_set_transport(&", text,
                         "Android must not install a verified transport by default")
        self.assertNotIn("verified = 1", text)
        self.assertIn("unverified", text)
        self.assertIn("achievements_log_flush(\"startup\"", text)
        self.assertIn("achievements_log_flush(\"clean-quit\"", text)
        self.assertIn("st.pending, st.confirmed", text)

    def test_docs_transport_and_deferred_probe(self) -> None:
        text = (REPO_ROOT / "docs" / "steam-achievements.md").read_text(encoding="utf-8")
        self.assertIn("android_achievement_transport", text)
        self.assertIn("android_achievements_set_transport", text)
        self.assertIn("AA_PUBLISH_OK", text)
        self.assertIn("publish_failed", text)
        self.assertIn("transport_unverified", text)
        self.assertIn("Task 4.2", text)
        self.assertIn("issue #8", text)
        self.assertIn("steam_name", text)
        self.assertNotIn("/home/", text, "personal absolute path in docs")
        self.assertIn("android_achievements.c", text)


class AchievementCoreCTest(unittest.TestCase):
    tmp_root: Path
    exe: str | None = None

    @classmethod
    def setUpClass(cls) -> None:
        cc = shutil.which("cc") or shutil.which("gcc") or shutil.which("clang")
        if not cc:
            cls.exe = None
            return
        base = Path("/tmp/opencode")
        try:
            base.mkdir(parents=True, exist_ok=True)
            cls.tmp_root = Path(tempfile.mkdtemp(prefix="isaac-ach-", dir=str(base)))
        except OSError:
            cls.tmp_root = Path(tempfile.mkdtemp(prefix="isaac-ach-"))
        harness = cls.tmp_root / "harness.c"
        harness.write_text(HARNESS_C, encoding="utf-8")
        exe = cls.tmp_root / "ach_harness"
        cmd = [cc, "-std=c11", "-Wall", "-Wextra", "-Werror", "-D_GNU_SOURCE",
               "-I", str(ANDROID_DIR), str(ACH_C), str(harness), "-lz", "-o", str(exe)]
        result = subprocess.run(cmd, capture_output=True, text=True, check=False)
        if result.returncode != 0:
            raise AssertionError(
                "C test harness build failed:\n" + result.stdout + result.stderr)
        cls.exe = str(exe)

    @classmethod
    def tearDownClass(cls) -> None:
        if hasattr(cls, "tmp_root") and cls.tmp_root.is_dir():
            shutil.rmtree(cls.tmp_root, ignore_errors=True)

    def setUp(self) -> None:
        if self.exe is None:
            self.skipTest("no host C compiler available; static checks only")
        self._case_dir = Path(tempfile.mkdtemp(prefix="case-", dir=str(self.tmp_root)))
        self.addCleanup(shutil.rmtree, self._case_dir, True)

    def run_tool(self, *args: object, env: dict[str, str] | None = None) -> tuple[str, dict[str, object]]:
        exe = self.exe
        if exe is None:
            self.skipTest("no host C compiler available; static checks only")
        run_env = os.environ.copy()
        run_env.pop("ISAAC_STEAM_SYNC", None)
        if env:
            run_env.update(env)
        result = subprocess.run(
            [exe, *[str(a) for a in args]],
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            env=run_env,
            check=False,
        )
        self.assertEqual(result.returncode, 0,
                         f"harness crashed: {' '.join(str(a) for a in args)}\n"
                         f"{result.stdout}\n{result.stderr}")
        combined = result.stdout + result.stderr
        info = parse_output(combined)
        info["raw"] = combined
        return combined, info

    def test_definition_parsing_and_archive_v2(self) -> None:
        xml = make_achievements_xml([
            {"id": 10, "text": 'A "quoted" text', "gfx": "ten.png",
             "steam_name": "Ten & More", "steam_description": "desc & <tag>"},
            {"id": 11, "text": "Single quote", "gfx": "eleven.png",
             "steam_name": "Eleven's Name", "steam_description": ""},
        ])
        payload = make_payload(self._case_dir / "payload",
                               {"afterbirthp.a": build_archive(2, {"resources/achievements.xml": xml})})
        _, info = self.run_tool("defs", payload)
        self.assertEqual(info["kv"]["rc"], "0")
        self.assertEqual(info["kv"]["count"], "2")
        defs = {d["id"]: d for d in info["defs"]}
        self.assertEqual(defs[10]["steam_name"], "Ten & More")
        self.assertEqual(defs[10]["text"], 'A "quoted" text')
        self.assertEqual(defs[10]["steam_description"], "desc & <tag>")
        self.assertEqual(defs[11]["steam_name"], "Eleven's Name")

    def test_definition_rejects_empty_duplicate_and_invalid(self) -> None:
        xml = make_achievements_xml([
            {"id": 10, "text": "ok", "gfx": "a.png", "steam_name": "Unique"},
            {"id": 11, "text": "dup", "gfx": "b.png", "steam_name": "Unique"},
            {"id": 12, "text": "no name", "gfx": "c.png"},
            {"id": 13, "text": "empty", "gfx": "d.png", "steam_name": ""},
            {"id": 0, "text": "bad id", "gfx": "e.png", "steam_name": "Bad"},
        ])
        payload = make_payload(self._case_dir / "payload",
                               {"afterbirthp.a": build_archive(0, {"resources/achievements.xml": xml})})
        _, info = self.run_tool("defs", payload)
        self.assertEqual(info["kv"]["rc"], "0")
        self.assertEqual(info["kv"]["count"], "1")
        self.assertEqual(info["kv"]["empty"], "2")
        self.assertEqual(info["kv"]["dup"], "1")
        self.assertEqual(info["kv"]["invalid"], "1")
        self.assertEqual([d["steam_name"] for d in info["defs"]], ["Unique"])

    def test_archive_precedence_and_fallback(self) -> None:
        xml_p = make_achievements_xml([
            {"id": 100, "text": "from afterbirthp", "gfx": "p.png",
             "steam_name": "AfterbirthP Name"}])
        xml_o = make_achievements_xml([
            {"id": 100, "text": "from afterbirth", "gfx": "o.png",
             "steam_name": "Afterbirth Name"},
            {"id": 200, "text": "only older", "gfx": "o2.png",
             "steam_name": "Older Only"}])
        payload = make_payload(self._case_dir / "payload1", {
            "afterbirthp.a": build_archive(2, {"resources/achievements.xml": xml_p}),
            "afterbirth.a": build_archive(0, {"resources/achievements.xml": xml_o}),
        })
        _, info = self.run_tool("defs", payload)
        self.assertEqual(info["kv"]["rc"], "0")
        self.assertEqual(info["kv"]["count"], "1")
        self.assertEqual(info["defs"][0]["steam_name"], "AfterbirthP Name")

        payload2 = make_payload(self._case_dir / "payload2", {
            "afterbirth.a": build_archive(0, {"resources/achievements.xml": xml_o}),
        })
        _, info2 = self.run_tool("defs", payload2)
        self.assertEqual(info2["kv"]["rc"], "0")
        self.assertEqual({d["steam_name"] for d in info2["defs"]},
                         {"Afterbirth Name", "Older Only"})

    def test_save_parsing_valid_and_checksum_scope(self) -> None:
        extra = b"\x02\x00\x00\x00" + bytes(range(32))
        save = make_save((41, 221, 348, 484), extra=extra)
        path = self._case_dir / "save.dat"
        path.write_bytes(save)
        _, info = self.run_tool("save", path)
        self.assertEqual(info["kv"]["rc"], "0")
        self.assertEqual(info["kv"]["unlocked"], "4")
        self.assertEqual(info["kv"]["ids"], "41,221,348,484")
        # CRC covers bytes [0x10, len-4), including the trailing sections.
        self.assertEqual(struct.unpack("<I", save[-4:])[0], pgd_crc(save[:-4]))

    def test_save_rejections_leave_no_partial_unlocks(self) -> None:
        base_ids = (41, 484)
        cases = {
            "bad magic": make_save(base_ids, magic=SAVE_MAGIC_OLD),
            "old version magic": make_save(base_ids, magic=b"ISAACNGSAVE09R  "),
            "wrong section id": make_save(base_ids, section_id=2),
            "wrong count": make_save(base_ids, count=641),
            "wrong cap": make_save(base_ids, cap=641),
            "truncated payload": make_save(base_ids, payload_bytes=bytes(100)),
            "truncated file": make_save(base_ids)[:-20],
            "bad crc": make_save(base_ids, crc_override=0xDEADBEEF),
        }
        for label, data in cases.items():
            with self.subTest(case=label):
                path = self._case_dir / (label.replace(" ", "_") + ".dat")
                path.write_bytes(data)
                _, info = self.run_tool("save", path)
                self.assertNotEqual(info["kv"]["rc"], "0", label)
                self.assertEqual(info["kv"].get("untouched"), "1",
                                 f"{label}: output modified on rejected save")

    def test_stable_mapping_spike_cases_and_unknown_skipped(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        save = make_save((1, 41, 221, 239, 348, 484, 640))
        path = self._case_dir / "save.dat"
        path.write_bytes(save)
        _, info = self.run_tool("map", payload, path)
        self.assertEqual(info["kv"]["defs_rc"], "0")
        self.assertEqual(info["kv"]["save_rc"], "0")
        self.assertEqual(info["kv"]["map_rc"], "0")
        self.assertEqual(info["kv"]["skipped"], "2")  # id 1 (no name) and unknown id 640
        self.assertEqual(info["names"], [
            "Synthetic Lamb One", "Synthetic Lamb Two", "Synthetic Lamb Three",
            "Synthetic Lamb Four", "The Baleful",
        ])

    def test_capture_unlock_events_and_backfill_idempotency(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((484,))})
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(info["kv"]["init_rc"], "0")
        self.assertEqual(info["kv"]["backfill_rc"], "0")
        self.assertEqual(info["kv"]["queue_count"], "1")
        self.assertEqual(info["entries"][0]["name"], "The Baleful")
        self.assertEqual(info["entries"][0]["state"], "pending")
        self.assertEqual(info["status"]["verified"], "0")
        self.assertEqual(info["status"]["last_flush"], "idle")

        # A second backfill is idempotent.
        _, info2 = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(info2["kv"]["queue_count"], "1")
        self.assertEqual(info2["status"]["last_added"], "0")

        # Confirm the backfilled entry; a later capture must not resurrect it.
        _, ack = self.run_tool("ack", state, "The Baleful")
        self.assertEqual(ack["kv"]["ack_rc"], "0")
        self.assertEqual(ack["entries"][0]["state"], "confirmed")
        self.assertEqual(ack["status"]["confirmed"], "1")

        # A synthetic Tainted Lost + The Lamb unlock set arrives in a later save.
        late_save = make_save((41, 221, 239, 348, 484, 640))
        late_path = self._case_dir / "late.dat"
        late_path.write_bytes(late_save)
        _, cap = self.run_tool("capture", state, payload, late_path, 1, 1)
        self.assertEqual(cap["kv"]["capture_rc"], "0")
        self.assertEqual(cap["kv"]["queue_count"], "5")
        by_name = {e["name"]: e for e in cap["entries"]}
        self.assertEqual(by_name["The Baleful"]["state"], "confirmed")
        for name in ("Synthetic Lamb One", "Synthetic Lamb Two",
                     "Synthetic Lamb Three", "Synthetic Lamb Four"):
            self.assertEqual(by_name[name]["state"], "pending")
        self.assertEqual(cap["status"]["last_added"], "4")
        self.assertEqual(cap["status"]["last_skipped"], "1")

        # Capture from a saves directory also sees unlocked bytes (clean quit).
        saves2 = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves2",
            {1: make_save((41, 221, 239, 348, 484)),
             2: make_save(()),
             3: make_save((41,), crc_override=0x12345678)})
        state2 = self._case_dir / "state2"
        state2.mkdir()
        _, cs = self.run_tool("capture-saves", state2, payload, saves2, 0, 0)
        self.assertEqual(cs["kv"]["capture_rc"], "0")
        self.assertEqual(cs["kv"]["queue_count"], "5")
        self.assertEqual(cs["status"]["local_only"], "1")

    def test_save_diff_enqueues_only_new_unlocks(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        before = self._case_dir / "before.dat"
        after = self._case_dir / "after.dat"
        before.write_bytes(make_save((484,)))
        after.write_bytes(make_save((41, 484, 640)))
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("diff", state, payload, before, after, 0, 0)
        self.assertEqual(info["kv"]["init_rc"], "0")
        self.assertEqual(info["kv"]["save_rc"], "0")
        self.assertEqual(info["kv"]["diff_rc"], "0")
        self.assertEqual(info["kv"]["queue_count"], "1")
        self.assertEqual([e["name"] for e in info["entries"]],
                         ["Synthetic Lamb One"])
        self.assertEqual(info["status"]["last_added"], "1")
        self.assertEqual(info["status"]["last_skipped"], "1")

    def test_backfill_absent_and_rejected_saves_fabricate_nothing(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        empty_saves = self._case_dir / "saves_empty"
        empty_saves.mkdir()
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("backfill", state, payload, empty_saves, 0, 0)
        self.assertEqual(info["kv"]["backfill_rc"], "0")
        self.assertEqual(info["kv"]["queue_count"], "0")
        self.assertEqual(info["status"]["total"], "0")

        bad_saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves_bad", {1: make_save((484,), crc_override=0)})
        state2 = self._case_dir / "state2"
        state2.mkdir()
        _, info2 = self.run_tool("backfill", state2, payload, bad_saves, 0, 0)
        self.assertEqual(info2["kv"]["backfill_rc"], "0")
        self.assertEqual(info2["kv"]["queue_count"], "0")
        self.assertEqual(info2["status"]["total"], "0")
        self.assertTrue(any("checksum" in line for line in info2["logs"]))

        # Version mismatch in definitions: unlocked ids without local names skip.
        xml = make_achievements_xml([
            {"id": 484, "text": "lost", "gfx": "l.png", "steam_name": "The Baleful"}])
        payload_small = make_payload(self._case_dir / "payload_small",
                                     {"afterbirthp.a": build_archive(2, {"resources/achievements.xml": xml})})
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves_small", {1: make_save((41, 484))})
        state3 = self._case_dir / "state3"
        state3.mkdir()
        _, info3 = self.run_tool("backfill", state3, payload_small, saves, 0, 0)
        self.assertEqual(info3["kv"]["queue_count"], "1")
        self.assertEqual([e["name"] for e in info3["entries"]], ["The Baleful"])

    def test_backfill_uses_only_local_unlock_bytes_and_never_fabricates(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        payload_bytes = bytearray(SAVE_COUNT)
        payload_bytes[41] = 1      # unlocked (1..0x7f)
        payload_bytes[221] = 0x7F  # signed-positive unlocked
        payload_bytes[348] = 2     # game reader treats >0 as unlocked
        payload_bytes[239] = 0x80  # signed-negative: locked
        payload_bytes[484] = 0xFF  # signed-negative: locked
        payload_bytes[466] = 1     # unlocked id with no local definition
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves",
            {1: make_save(payload_bytes=bytes(payload_bytes))})
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(info["kv"]["backfill_rc"], "0")
        self.assertEqual(info["kv"]["queue_count"], "3")
        self.assertEqual(
            [e["name"] for e in info["entries"]],
            ["Synthetic Lamb One", "Synthetic Lamb Two", "Synthetic Lamb Four"])
        names = {e["name"] for e in info["entries"]}
        self.assertNotIn("Synthetic Lamb Three", names)
        self.assertNotIn("The Baleful", names)
        self.assertEqual(info["status"]["last_skipped"], "1")
        self.assertEqual(info["status"]["verified"], "0")

        # A valid all-zero save still records zero unlocks, even though the
        # local definitions contain five named achievements.
        zero_saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves_zero", {1: make_save(())})
        state2 = self._case_dir / "state2"
        state2.mkdir()
        _, zero = self.run_tool("backfill", state2, payload, zero_saves, 1, 1)
        self.assertEqual(zero["kv"]["backfill_rc"], "0")
        self.assertEqual(zero["kv"]["queue_count"], "0")
        self.assertEqual(zero["status"]["total"], "0")
        self.assertEqual(zero["entries"], [])

        zero_path = self._case_dir / "zero.dat"
        zero_path.write_bytes(make_save(()))
        _, parsed = self.run_tool("save", zero_path)
        self.assertEqual(parsed["kv"]["rc"], "0")
        self.assertEqual(parsed["kv"]["unlocked"], "0")
        self.assertEqual(parsed["kv"]["ids"], "")

    def test_transport_ack_rolls_back_when_state_persist_fails(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((484,))})
        for mode, expected_rc in (("ok", "3"), ("fail", "3")):
            with self.subTest(mode=mode):
                state = self._case_dir / f"state_{mode}"
                state.mkdir()
                self.run_tool("backfill", state, payload, saves, 1, 1)
                _, info = self.run_tool("flushfail", state, 1000, 1, 1, mode)
                self.assertEqual(info["kv"]["init_rc"], "0")
                self.assertEqual(info["kv"]["flush_rc"], expected_rc)
                self.assertEqual(info["publishes"], ["The Baleful"])
                # Even though publish returned OK (or failed), the state write
                # failed, so nothing may be left confirmed or with drifted
                # retry fields in memory.
                entry = info["entries"][0]
                self.assertEqual(entry["name"], "The Baleful")
                self.assertEqual(entry["state"], "pending")
                self.assertEqual(entry["attempts"], 0)
                self.assertEqual(entry["next_retry"], 0)
                self.assertEqual(entry["last_error"], "none")
                self.assertEqual(info["status"]["confirmed"], "0")
                self.assertEqual(info["status"]["pending"], "1")
                self.assertEqual(info["status"]["last_flush"], "failed")
                self.assertEqual(info["status"]["last_error"], "state")

    def test_state_persistence_atomic_and_corrupt_recovery(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((41, 484))})
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("backfill", state, payload, saves, 0, 0)
        self.assertEqual(info["kv"]["queue_count"], "2")
        qfile = state / "isaac-achievements-queue-v1.txt"
        self.assertTrue(qfile.is_file())
        content = qfile.read_text(encoding="utf-8")
        self.assertTrue(content.startswith("ISAACACHQ1\n"))
        self.assertNotIn("steamid", content.lower())
        self.assertNotIn("token=", content.lower())
        leftovers = list(state.glob("*.tmp.*"))
        self.assertEqual(leftovers, [], "atomic temp file left behind")

        _, reloaded = self.run_tool("load", state, 0, 0)
        self.assertEqual(reloaded["kv"]["queue_count"], "2")
        self.assertEqual([e["name"] for e in reloaded["entries"]],
                         ["Synthetic Lamb One", "The Baleful"])

        # Corrupt/truncated state is rejected safe and rebuilt from local bytes.
        qfile.write_text("not a queue file\n", encoding="utf-8")
        _, corrupt = self.run_tool("load", state, 0, 0)
        self.assertEqual(corrupt["kv"]["queue_count"], "0")
        self.assertEqual(corrupt["status"]["corrupt"], "1")
        self.assertTrue(any("state: rejected" in line for line in corrupt["logs"]))
        qfile.write_text("ISAACACHQ1\npending\t0\t0\tnone\tThe Baleful",
                         encoding="utf-8")
        _, truncated = self.run_tool("load", state, 0, 0)
        self.assertEqual(truncated["kv"]["queue_count"], "0")
        self.assertEqual(truncated["status"]["corrupt"], "1")
        _, rebuilt = self.run_tool("backfill", state, payload, saves, 0, 0)
        self.assertEqual(rebuilt["kv"]["queue_count"], "2")
        self.assertEqual(rebuilt["status"]["corrupt"], "0")

    def test_queue_failure_backoff_bounded_and_ack_only_confirms(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((484,))})
        state = self._case_dir / "state"
        state.mkdir()
        self.run_tool("backfill", state, payload, saves, 1, 1)
        delays = []
        entry = {}
        now = 10000
        for _ in range(9):
            _, info = self.run_tool("fail", state, "The Baleful", "unverified", now)
            entry = info["entries"][0]
            self.assertEqual(entry["state"], "pending")
            delay = entry["next_retry"] - now
            self.assertGreaterEqual(delay, 60)
            self.assertLessEqual(delay, 3600)
            delays.append(delay)
            now += 100
        self.assertEqual(entry["last_error"], "unverified")
        self.assertEqual(delays[-1], 3600, "backoff must be bounded")
        self.assertGreater(entry["attempts"], 1)

        _, flush = self.run_tool("flush", state, 20000, 1, 1)
        self.assertEqual(flush["kv"]["flush_rc"], "1")
        self.assertEqual(flush["entries"][0]["state"], "pending",
                         "unverified flush must not confirm")
        self.assertEqual(flush["status"]["last_flush"], "deferred/unverified")
        self.assertEqual(flush["status"]["verified"], "0")

        _, ack = self.run_tool("ack", state, "The Baleful")
        self.assertEqual(ack["kv"]["ack_rc"], "0")
        self.assertEqual(ack["entries"][0]["state"], "confirmed")
        self.assertEqual(ack["status"]["confirmed"], "1")

        # Failure never demotes a confirmed entry.
        _, fail_confirmed = self.run_tool("fail", state, "The Baleful", "error", 30000)
        self.assertEqual(fail_confirmed["entries"][0]["state"], "confirmed")

        _, missing_ack = self.run_tool("ack", state, "Not In Queue")
        self.assertNotEqual(missing_ack["kv"]["ack_rc"], "0")

    def test_local_only_mode_and_no_secrets_in_logs_queue_status(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((484,))})
        state = self._case_dir / "state"
        state.mkdir()
        # Synthetic values assembled at runtime.
        secret_id = "-".join(("fixture", "steamid", "not", "real"))
        secret_token = "-".join(("fixture", "token", "not", "real"))
        (state / "steam-token.txt").write_text(
            f"steamid={secret_id}\ntoken={secret_token}\n", encoding="utf-8")
        combined, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(info["kv"]["queue_count"], "1")
        self.assertEqual(info["status"]["local_only"], "0")
        self.assertEqual(info["status"]["token"], "1")
        self.assertEqual(info["status"]["verified"], "0")
        self.assertNotIn(secret_id, combined)
        self.assertNotIn(secret_token, combined)
        qtext = (state / "isaac-achievements-queue-v1.txt").read_text(encoding="utf-8")
        self.assertNotIn(secret_id, qtext)
        self.assertNotIn(secret_token, qtext)

        # ISAAC_STEAM_SYNC=0 forces local-only even with network/token flags.
        _, off = self.run_tool("flush", state, 12345, 1, 1,
                               env={"ISAAC_STEAM_SYNC": "0"})
        self.assertEqual(off["kv"]["flush_rc"], "1")
        self.assertEqual(off["status"]["local_only"], "1")
        self.assertEqual(off["status"]["network"], "0")
        self.assertEqual(off["status"]["last_flush"], "local-only")

        # Missing token is local-only and never opens a network session.
        state2 = self._case_dir / "state2"
        state2.mkdir()
        _, missing = self.run_tool("backfill", state2, payload, saves, 1, 0)
        self.assertEqual(missing["status"]["local_only"], "1")
        self.assertEqual(missing["status"]["token"], "0")
        _, flush2 = self.run_tool("flush", state2, 12345, 1, 0)
        self.assertEqual(flush2["kv"]["flush_rc"], "1")
        self.assertEqual(flush2["status"]["local_only"], "1")
        self.assertEqual(flush2["status"]["last_flush"], "local-only")

    def test_definition_xml_utf8_verbatim_and_numeric_references(self) -> None:
        utf8_xml = make_achievements_xml([
            {"id": 70, "text": "Café — “curly” … naïve", "gfx": "é.png",
             "steam_name": "Café “The Lamb” — naïve", "steam_description": "déjà vu"},
        ])
        payload1 = make_payload(
            self._case_dir / "payload_utf8",
            {"afterbirthp.a": build_archive(2, {"resources/achievements.xml": utf8_xml})})
        _, info = self.run_tool("defs", payload1)
        self.assertEqual(info["kv"]["rc"], "0")
        self.assertEqual(info["kv"]["count"], "1")
        d = info["defs"][0]
        self.assertEqual(d["steam_name"], "Café “The Lamb” — naïve")
        self.assertEqual(d["text"], "Café — “curly” … naïve")
        self.assertEqual(d["gfx"], "é.png")
        self.assertEqual(d["steam_description"], "déjà vu")

        numeric_xml = (
            '<achievements>\r\n'
            '  <achievement id="71" text="caf&#233; &#x2019;q&#x2019; &#x2014;" '
            'gfx="x.png" steam_name="Caf&#233; Num&#xE9;rique" '
            'steam_description="&#x201C;ok&#x201D;" />\r\n'
            '</achievements>\r\n'
        ).encode("utf-8")
        payload2 = make_payload(
            self._case_dir / "payload_numeric",
            {"afterbirthp.a": build_archive(2, {"resources/achievements.xml": numeric_xml})})
        _, info2 = self.run_tool("defs", payload2)
        self.assertEqual(info2["kv"]["rc"], "0")
        d2 = info2["defs"][0]
        self.assertEqual(d2["steam_name"], "Café Numérique")
        self.assertEqual(d2["text"], "café ’q’ —")
        self.assertEqual(d2["steam_description"], "“ok”")

    def test_parse_definitions_uninitialized_out_and_malformed_xml_fail_closed(self) -> None:
        # The harness fills the output struct with 0xAA before the call; a
        # missing payload must fail without touching/freeing garbage.
        _, missing = self.run_tool("defs", self._case_dir / "does_not_exist")
        self.assertNotEqual(missing["kv"]["rc"], "0")
        self.assertEqual(missing["defs"], [])

        malformed_cases = {
            "truncated mid-tag": b'<achievements>\r\n  <achievement id="1" steam_name="Cut',
            "missing closing root": b'<achievements><achievement id="1" steam_name="Ok"/>',
            "unterminated comment": (
                b'<achievements><!-- open <achievement id="1" steam_name="Ok"/> '
                b'</achievements>'),
            "unterminated quote": (
                b'<achievements><achievement id="1" steam_name="Unterminated/>'
                b'</achievements>'),
            "empty document": b'',
        }
        for idx, (label, xml) in enumerate(malformed_cases.items()):
            with self.subTest(case=label):
                payload = make_payload(
                    self._case_dir / f"payload_bad_{idx}",
                    {"afterbirthp.a": build_archive(
                        2, {"resources/achievements.xml": xml})})
                _, info = self.run_tool("defs", payload)
                self.assertNotEqual(info["kv"]["rc"], "0", label)
                self.assertEqual(info["defs"], [], label)

    def test_archive_v1_lzw_and_v2_stored_and_multipiece_deflate(self) -> None:
        entries = [
            {"id": 100 + i,
             "text": f"Entry number {i} — variant {(i * 37) % 97}",
             "gfx": f"g{i}.png",
             "steam_name": f"Synthetic Name {i}",
             "steam_description": f"desc {i}"}
            for i in range(48)
        ]
        big_xml = make_achievements_xml(entries)
        self.assertGreater(len(big_xml), 2 * ARCH_BLOCK)

        cases = {
            "v1 LZW": build_archive(1, {"resources/achievements.xml": big_xml}),
            "v2 stored keystream": build_archive(
                2, {"resources/achievements.xml": big_xml}, stored=True),
            "v2 multi-piece deflate": build_archive(
                2, {"resources/achievements.xml": big_xml}),
        }
        for label, archive in cases.items():
            with self.subTest(case=label):
                payload = make_payload(
                    self._case_dir / ("payload_" + label.replace(" ", "_")),
                    {"afterbirthp.a": archive})
                _, info = self.run_tool("defs", payload)
                self.assertEqual(info["kv"]["rc"], "0", label)
                self.assertEqual(info["kv"]["count"], "48", label)
                self.assertEqual(info["defs"][0]["steam_name"], "Synthetic Name 0")
                self.assertEqual(info["defs"][-1]["steam_name"], "Synthetic Name 47")

    def test_enqueue_dedup_and_name_validation(self) -> None:
        state = self._case_dir / "state"
        state.mkdir()
        _, first = self.run_tool("enqueue", state, "Name With Spaces")
        self.assertEqual(first["kv"]["enqueue_rc"], "0")
        self.assertEqual(first["kv"]["queue_count"], "1")
        self.assertEqual(first["entries"][0]["name"], "Name With Spaces")
        _, again = self.run_tool("enqueue", state, "Name With Spaces")
        self.assertEqual(again["kv"]["queue_count"], "1")
        self.assertEqual(again["status"]["last_added"], "0")
        qtext = (state / "isaac-achievements-queue-v1.txt").read_text(encoding="utf-8")
        self.assertIn("Name%20With%20Spaces", qtext)
        _, reloaded = self.run_tool("load", state, 0, 0)
        self.assertEqual(reloaded["entries"][0]["name"], "Name With Spaces")
        _, bad = self.run_tool("enqueue", state, "")
        self.assertNotEqual(bad["kv"]["enqueue_rc"], "0")

    def test_queue_restart_persists_attempts_retry_and_confirmed(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((41, 484))})
        state = self._case_dir / "state"
        state.mkdir()
        _, info = self.run_tool("backfill", state, payload, saves, 0, 0)
        self.assertEqual(info["kv"]["queue_count"], "2")

        _, failed = self.run_tool("fail", state, "The Baleful",
                                  "transport_unverified", 5000)
        self.assertEqual(failed["entries"][1]["state"], "pending")
        self.assertEqual(failed["entries"][1]["attempts"], 1)
        self.assertEqual(failed["entries"][1]["next_retry"], 5060)
        self.assertEqual(failed["entries"][1]["last_error"], "transport_unverified")

        _, acked = self.run_tool("ack", state, "Synthetic Lamb One")
        self.assertEqual(acked["entries"][0]["state"], "confirmed")
        self.assertEqual(acked["entries"][0]["attempts"], 0)

        _, restarted = self.run_tool("restart", state, 0, 0)
        self.assertEqual(restarted["kv"]["first_count"], "2")
        self.assertEqual(restarted["kv"]["after_shutdown_count"], "0")
        self.assertEqual(restarted["kv"]["reload_rc"], "0")
        self.assertEqual(restarted["kv"]["queue_count"], "2")
        by_name = {e["name"]: e for e in restarted["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["The Baleful"]["state"], "pending")
        self.assertEqual(by_name["The Baleful"]["attempts"], 1)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 5060)
        self.assertEqual(by_name["The Baleful"]["last_error"],
                         "transport_unverified")
        self.assertEqual(restarted["status"]["pending"], "1")
        self.assertEqual(restarted["status"]["confirmed"], "1")
        self.assertEqual(restarted["status"]["retrying"], "1")

        # Idempotent backfill/capture/diff must not re-add confirmed names or
        # reset pending attempts/next_retry.
        _, again = self.run_tool("backfill", state, payload, saves, 0, 0)
        self.assertEqual(again["kv"]["queue_count"], "2")
        self.assertEqual(again["status"]["last_added"], "0")
        by_name = {e["name"]: e for e in again["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["The Baleful"]["attempts"], 1)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 5060)
        self.assertEqual(by_name["The Baleful"]["last_error"],
                         "transport_unverified")

        save_path = self._case_dir / "capture.dat"
        save_path.write_bytes(make_save((41, 484)))
        _, cap = self.run_tool("capture", state, payload, save_path, 0, 0)
        self.assertEqual(cap["kv"]["queue_count"], "2")
        self.assertEqual(cap["status"]["last_added"], "0")
        by_name = {e["name"]: e for e in cap["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["The Baleful"]["attempts"], 1)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 5060)

        before = self._case_dir / "before.dat"
        after = self._case_dir / "after.dat"
        before.write_bytes(make_save(()))
        after.write_bytes(make_save((41, 484)))
        _, diff = self.run_tool("diff", state, payload, before, after, 0, 0)
        self.assertEqual(diff["kv"]["queue_count"], "2")
        self.assertEqual(diff["status"]["last_added"], "0")
        by_name = {e["name"]: e for e in diff["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["The Baleful"]["attempts"], 1)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 5060)

        # Corrupt state is rejected and rebuilt from validated local save bytes;
        # with no validated local unlocks nothing is fabricated.
        qfile = state / "isaac-achievements-queue-v1.txt"
        qfile.write_text(
            "ISAACACHQ1\npending\t1\t999999\tnone\tThe Baleful\nBROKEN",
            encoding="utf-8")
        _, corrupt = self.run_tool("load", state, 0, 0)
        self.assertEqual(corrupt["kv"]["queue_count"], "0")
        self.assertEqual(corrupt["status"]["corrupt"], "1")
        empty_saves = self._case_dir / "saves_empty"
        empty_saves.mkdir()
        _, rebuilt_empty = self.run_tool("backfill", state, payload, empty_saves, 0, 0)
        self.assertEqual(rebuilt_empty["kv"]["queue_count"], "0")
        self.assertEqual(rebuilt_empty["status"]["corrupt"], "0")
        self.assertEqual(rebuilt_empty["status"]["total"], "0")

    def test_retry_due_gating_and_flush_never_confirms_or_clears(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((484,))})
        state = self._case_dir / "state"
        state.mkdir()
        self.run_tool("backfill", state, payload, saves, 1, 1)

        _, due0 = self.run_tool("due", state, 0)
        self.assertEqual(due0["kv"]["due_count"], "1")
        self.assertEqual(due0["kv"]["due_names_count"], "1")
        self.assertEqual(due0["due_names"], ["The Baleful"])

        _, failed = self.run_tool("fail", state, "The Baleful", "cm_timeout", 1000)
        entry = failed["entries"][0]
        self.assertEqual(entry["attempts"], 1)
        self.assertEqual(entry["next_retry"], 1060)

        _, not_due = self.run_tool("due", state, 1059)
        self.assertEqual(not_due["kv"]["due_count"], "0")
        self.assertEqual(not_due["kv"]["due_names_count"], "0")
        self.assertEqual(not_due["due_names"], [])

        _, boundary = self.run_tool("due", state, 1060)
        self.assertEqual(boundary["kv"]["due_count"], "1")
        self.assertEqual(boundary["due_names"], ["The Baleful"])

        _, wait_flush = self.run_tool("flush", state, 1059, 1, 1)
        self.assertEqual(wait_flush["kv"]["flush_rc"], "1")
        self.assertEqual(wait_flush["status"]["last_flush"], "deferred/unverified")
        self.assertTrue(any("due=0 waiting=1" in line
                            for line in wait_flush["logs"]))
        self.assertEqual(wait_flush["entries"][0]["state"], "pending")
        self.assertEqual(wait_flush["entries"][0]["attempts"], 1)
        self.assertEqual(wait_flush["entries"][0]["next_retry"], 1060)

        _, due_flush = self.run_tool("flush", state, 1060, 1, 1)
        self.assertEqual(due_flush["kv"]["flush_rc"], "1")
        self.assertEqual(due_flush["status"]["last_flush"], "deferred/unverified")
        self.assertTrue(any("due=1 waiting=0" in line
                            for line in due_flush["logs"]))
        self.assertEqual(due_flush["entries"][0]["state"], "pending")
        self.assertEqual(due_flush["entries"][0]["attempts"], 1)
        self.assertEqual(due_flush["entries"][0]["next_retry"], 1060)
        self.assertEqual(due_flush["status"]["verified"], "0")

        # Backoff doubles and stays bounded; attempts/next_retry survive restart.
        now = 1060
        for expected_delay in (120, 240, 480, 960, 1920, 3600, 3600):
            _, f = self.run_tool("fail", state, "The Baleful", "cm_error", now)
            entry = f["entries"][0]
            self.assertEqual(entry["next_retry"] - now, expected_delay)
            self.assertEqual(entry["state"], "pending")
            now = entry["next_retry"]

        _, restarted = self.run_tool("restart", state, 1, 1)
        self.assertEqual(restarted["kv"]["reload_rc"], "0")
        entry = restarted["entries"][0]
        self.assertEqual(entry["attempts"], 8)
        self.assertEqual(entry["next_retry"], now)
        self.assertEqual(entry["last_error"], "cm_error")
        self.assertEqual(entry["state"], "pending")

        # Ack is the only confirmation path; confirmed entries are never due.
        _, ack = self.run_tool("ack", state, "The Baleful")
        self.assertEqual(ack["entries"][0]["state"], "confirmed")
        _, due_after_ack = self.run_tool("due", state, 10**12)
        self.assertEqual(due_after_ack["kv"]["due_count"], "0")
        self.assertEqual(due_after_ack["due_names"], [])
        _, fail_confirmed = self.run_tool("fail", state, "The Baleful",
                                          "late_error", 10**12)
        self.assertEqual(fail_confirmed["entries"][0]["state"], "confirmed")
        self.assertEqual(fail_confirmed["entries"][0]["attempts"], 0)

    def test_due_api_fail_closed_and_persisted_boundary_rules(self) -> None:
        # Uninitialized state: due APIs fail closed, output is zeroed, and
        # flush reports AA_ERR_STATE ("not initialized") without touching files.
        _, uninit = self.run_tool("dueuninit")
        self.assertEqual(uninit["kv"]["uninit_due"], "-10")
        self.assertEqual(uninit["kv"]["uninit_names_rc"], "-10")
        self.assertEqual(uninit["kv"]["uninit_zeroed"], "1")
        self.assertEqual(uninit["kv"]["null_out_rc"], "-1")
        self.assertEqual(uninit["kv"]["uninit_flush_rc"], "-10")
        self.assertEqual(uninit["kv"]["uninit_flush_err"], "not_initialized")

        # Crafted persisted queue: pending retry boundary, pending from epoch 0,
        # and a confirmed entry (even with a stale nonzero retry field).
        state = self._case_dir / "state"
        state.mkdir()
        (state / "isaac-achievements-queue-v1.txt").write_text(
            "ISAACACHQ1\n"
            "pending\t2\t100\tcm_timeout\tAlpha\n"
            "pending\t0\t0\tnone\tBeta\n"
            "confirmed\t0\t999\tnone\tGamma\n", encoding="utf-8")

        _, neg = self.run_tool("due", state, -1)
        self.assertEqual(neg["kv"]["due_count"], "0")
        self.assertEqual(neg["kv"]["due_names_count"], "0")
        self.assertEqual(neg["due_names"], [])

        _, zero = self.run_tool("due", state, 0)
        self.assertEqual(zero["kv"]["due_count"], "1")
        self.assertEqual(zero["due_names"], ["Beta"])

        _, waiting = self.run_tool("due", state, 99)
        self.assertEqual(waiting["kv"]["due_count"], "1")
        self.assertEqual(waiting["due_names"], ["Beta"])

        _, boundary = self.run_tool("due", state, 100)
        self.assertEqual(boundary["kv"]["due_count"], "2")
        self.assertEqual(boundary["due_names"], ["Alpha", "Beta"])
        # Loaded persisted attempts/retry/state survive untouched.
        by_name = {e["name"]: e for e in boundary["entries"]}
        self.assertEqual(by_name["Alpha"]["state"], "pending")
        self.assertEqual(by_name["Alpha"]["attempts"], 2)
        self.assertEqual(by_name["Alpha"]["next_retry"], 100)
        self.assertEqual(by_name["Alpha"]["last_error"], "cm_timeout")
        self.assertEqual(by_name["Gamma"]["state"], "confirmed")

        _, maxed = self.run_tool("due", state, 2**63 - 1)
        self.assertEqual(maxed["kv"]["due_count"], "2")
        self.assertEqual(maxed["due_names"], ["Alpha", "Beta"])

        # Flush at a due epoch never confirms/clears persisted entries.
        _, flushed = self.run_tool("flush", state, 100, 1, 1)
        self.assertEqual(flushed["kv"]["flush_rc"], "1")
        self.assertTrue(any("due=2 waiting=0" in line for line in flushed["logs"]))
        by_name = {e["name"]: e for e in flushed["entries"]}
        self.assertEqual(by_name["Alpha"]["state"], "pending")
        self.assertEqual(by_name["Alpha"]["attempts"], 2)
        self.assertEqual(by_name["Alpha"]["next_retry"], 100)

        # Confirmed entries never count as waiting/due even with stale retry.
        self.run_tool("ack", state, "Alpha")
        self.run_tool("ack", state, "Beta")
        _, all_confirmed = self.run_tool("flush", state, 2**63 - 1, 1, 1)
        self.assertTrue(any("due=0 waiting=0" in line
                            for line in all_confirmed["logs"]))
        _, due_zero = self.run_tool("due", state, 2**63 - 1)
        self.assertEqual(due_zero["kv"]["due_count"], "0")
        self.assertEqual(due_zero["due_names"], [])

    def test_tainted_lost_lamb_backfill_restart_retry_ack(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves",
            {1: make_save((41, 221, 239, 348, 484))})
        state = self._case_dir / "state"
        state.mkdir()
        secret_id = "-".join(("fixture", "steamid", "not", "real"))
        secret_token = "-".join(("fixture", "token", "not", "real"))
        (state / "steam-token.txt").write_text(
            f"steamid={secret_id}\ntoken={secret_token}\n", encoding="utf-8")

        combined, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        expected = ["Synthetic Lamb One", "Synthetic Lamb Two",
                    "Synthetic Lamb Three", "Synthetic Lamb Four", "The Baleful"]
        self.assertEqual(info["kv"]["backfill_rc"], "0")
        self.assertEqual(info["kv"]["queue_count"], "5")
        self.assertEqual([e["name"] for e in info["entries"]], expected)
        self.assertTrue(all(e["state"] == "pending" for e in info["entries"]))

        _, restarted = self.run_tool("restart", state, 1, 1)
        self.assertEqual(restarted["kv"]["reload_rc"], "0")
        self.assertEqual([e["name"] for e in restarted["entries"]], expected)

        _, failed = self.run_tool("fail", state, "The Baleful", "unverified", 1000)
        self.assertEqual(failed["entries"][4]["attempts"], 1)
        self.assertEqual(failed["entries"][4]["next_retry"], 1060)
        _, failed2 = self.run_tool("fail", state, "Synthetic Lamb One",
                                   "cm_timeout", 1000)
        by_name = {e["name"]: e for e in failed2["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["next_retry"], 1060)

        _, due_mid = self.run_tool("due", state, 1059)
        self.assertEqual(due_mid["kv"]["due_count"], "3")
        self.assertEqual(set(due_mid["due_names"]),
                         {"Synthetic Lamb Two", "Synthetic Lamb Three",
                          "Synthetic Lamb Four"})
        _, due_all = self.run_tool("due", state, 1060)
        self.assertEqual(due_all["kv"]["due_count"], "5")

        # Ack Tainted Lost (The Baleful) and one Lamb achievement.
        _, ack = self.run_tool("ack", state, "The Baleful")
        self.assertEqual(ack["entries"][4]["state"], "confirmed")
        _, ack2 = self.run_tool("ack", state, "Synthetic Lamb Two")
        self.assertEqual(
            {e["name"]: e for e in ack2["entries"]}["Synthetic Lamb Two"]["state"],
            "confirmed")

        # Later backfill/capture must not re-send or re-add confirmed names or
        # reset pending attempts/next_retry.
        _, again = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(again["kv"]["queue_count"], "5")
        self.assertEqual(again["status"]["last_added"], "0")
        self.assertEqual(again["status"]["confirmed"], "2")
        by_name = {e["name"]: e for e in again["entries"]}
        self.assertEqual(by_name["The Baleful"]["state"], "confirmed")
        self.assertEqual(by_name["Synthetic Lamb One"]["attempts"], 1)
        self.assertEqual(by_name["Synthetic Lamb One"]["next_retry"], 1060)

        cap_path = self._case_dir / "late.dat"
        cap_path.write_bytes(make_save((41, 221, 239, 348, 484, 640)))
        _, cap = self.run_tool("capture", state, payload, cap_path, 1, 1)
        self.assertEqual(cap["kv"]["queue_count"], "5")
        self.assertEqual(cap["status"]["last_added"], "0")
        self.assertEqual(cap["status"]["last_skipped"], "1")
        by_name = {e["name"]: e for e in cap["entries"]}
        self.assertEqual(by_name["The Baleful"]["state"], "confirmed")
        self.assertEqual(by_name["Synthetic Lamb One"]["attempts"], 1)
        self.assertEqual(by_name["Synthetic Lamb One"]["next_retry"], 1060)

        # Privacy: no secret material in logs, queue file, status or output.
        combined_all = combined + again["raw"] + cap["raw"]
        self.assertNotIn(secret_id, combined_all)
        self.assertNotIn(secret_token, combined_all)
        qtext = (state / "isaac-achievements-queue-v1.txt").read_text(encoding="utf-8")
        self.assertNotIn(secret_id, qtext)
        self.assertNotIn(secret_token, qtext)
        self.assertNotIn("steamid", qtext.lower())
        self.assertNotIn("token=", qtext.lower())
        for line in again["logs"]:
            self.assertNotIn("The Baleful", line)
            self.assertNotIn("Synthetic Lamb", line)

    def test_mocked_transport_publish_success_drains_queue(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves",
            {1: make_save((41, 221, 239, 348, 484))})
        state = self._case_dir / "state"
        state.mkdir()
        expected = ["Synthetic Lamb One", "Synthetic Lamb Two",
                    "Synthetic Lamb Three", "Synthetic Lamb Four", "The Baleful"]
        _, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(info["kv"]["queue_count"], "5")
        self.assertEqual([e["name"] for e in info["entries"]], expected)

        combined, flushed = self.run_tool("flushm", state, 1000, 1, 1, "ok")
        self.assertEqual(flushed["kv"]["flush_rc"], "0")
        self.assertEqual(flushed["publishes"], expected,
                         "publish called once per due pending entry")
        self.assertEqual(flushed["status"]["verified"], "1")
        self.assertEqual(flushed["status"]["confirmed"], "5")
        self.assertEqual(flushed["status"]["pending"], "0")
        self.assertEqual(flushed["status"]["last_flush"], "published")
        for entry in flushed["entries"]:
            self.assertEqual(entry["state"], "confirmed")
            self.assertEqual(entry["attempts"], 0)
            self.assertEqual(entry["next_retry"], 0)
            self.assertEqual(entry["last_error"], "none")
        self.assertTrue(any("ok=5" in line and "confirmed=5" in line
                            for line in flushed["logs"]),
                        "flush must log counts only")
        for line in flushed["logs"]:
            self.assertNotIn("The Baleful", line)
            self.assertNotIn("Synthetic Lamb", line)
        self.assertNotIn("mock failure", combined)
        self.assertNotIn("mock unverified", combined)

        # A second flush has nothing due: no publish calls, no re-send.
        _, again = self.run_tool("flushm", state, 2000, 1, 1, "ok")
        self.assertEqual(again["kv"]["flush_rc"], "0")
        self.assertEqual(again["publishes"], [])
        self.assertEqual(again["status"]["last_flush"], "nothing-due")
        self.assertEqual(again["status"]["confirmed"], "5")

        # Restart keeps confirmed entries and never re-sends them.
        _, restarted = self.run_tool("restart", state, 1, 1)
        self.assertEqual(restarted["kv"]["reload_rc"], "0")
        self.assertEqual(restarted["status"]["confirmed"], "5")
        _, after_restart = self.run_tool("flushm", state, 3000, 1, 1, "ok")
        self.assertEqual(after_restart["publishes"], [])
        self.assertEqual(after_restart["status"]["confirmed"], "5")

        # Re-running backfill after transport confirmation proves confirmed
        # entries are neither re-added nor reset to pending.
        _, backfilled_again = self.run_tool("backfill", state, payload, saves, 1, 1)
        self.assertEqual(backfilled_again["kv"]["queue_count"], "5")
        self.assertEqual(backfilled_again["status"]["last_added"], "0")
        self.assertEqual(backfilled_again["status"]["confirmed"], "5")
        self.assertTrue(all(e["state"] == "confirmed"
                            for e in backfilled_again["entries"]))
        _, after_backfill = self.run_tool("flushm", state, 3500, 1, 1, "ok")
        self.assertEqual(after_backfill["publishes"], [])

        # A newly enqueued entry is the only thing published on the next flush.
        self.run_tool("enqueue", state, "Late Entry")
        _, late = self.run_tool("flushm", state, 4000, 1, 1, "ok")
        self.assertEqual(late["publishes"], ["Late Entry"])
        self.assertEqual(late["status"]["confirmed"], "6")
        self.assertEqual(late["status"]["pending"], "0")

    def test_mocked_transport_failure_queues_and_retries(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((41, 484))})
        state = self._case_dir / "state"
        state.mkdir()
        self.run_tool("backfill", state, payload, saves, 1, 1)

        _, failed = self.run_tool("flushm", state, 1000, 1, 1, "fail")
        self.assertEqual(failed["kv"]["flush_rc"], "3")
        self.assertEqual(failed["publishes"], ["Synthetic Lamb One", "The Baleful"])
        self.assertEqual(failed["status"]["confirmed"], "0")
        self.assertEqual(failed["status"]["pending"], "2")
        self.assertEqual(failed["status"]["last_flush"], "failed")
        for entry in failed["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 1)
            self.assertEqual(entry["next_retry"], 1060)
            self.assertEqual(entry["last_error"], "publish_failed")

        # Failure state survives a shutdown/reload cycle unchanged.
        _, restarted = self.run_tool("restart", state, 1, 1)
        self.assertEqual(restarted["kv"]["reload_rc"], "0")
        self.assertEqual(restarted["kv"]["first_count"], "2")
        self.assertEqual(restarted["status"]["confirmed"], "0")
        self.assertEqual(restarted["status"]["pending"], "2")
        for entry in restarted["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 1)
            self.assertEqual(entry["next_retry"], 1060)
            self.assertEqual(entry["last_error"], "publish_failed")

        # Before next_retry_epoch nothing is due and nothing is re-sent.
        _, waiting = self.run_tool("flushm", state, 1059, 1, 1, "fail")
        self.assertEqual(waiting["publishes"], [])
        self.assertEqual(waiting["status"]["last_flush"], "nothing-due")
        for entry in waiting["entries"]:
            self.assertEqual(entry["attempts"], 1)
            self.assertEqual(entry["next_retry"], 1060)

        # At the boundary the entries retry; backoff doubles and stays bounded.
        _, retried = self.run_tool("flushm", state, 1060, 1, 1, "fail")
        self.assertEqual(retried["publishes"], ["Synthetic Lamb One", "The Baleful"])
        for entry in retried["entries"]:
            self.assertEqual(entry["attempts"], 2)
            self.assertEqual(entry["next_retry"], 1180)
            self.assertEqual(entry["state"], "pending")

        # Success at the next due epoch confirms both and drains the queue.
        _, ok = self.run_tool("flushm", state, 1180, 1, 1, "ok")
        self.assertEqual(ok["kv"]["flush_rc"], "0")
        self.assertEqual(ok["publishes"], ["Synthetic Lamb One", "The Baleful"])
        self.assertEqual(ok["status"]["confirmed"], "2")
        self.assertEqual(ok["status"]["pending"], "0")
        self.assertEqual(ok["status"]["last_flush"], "published")
        _, no_resend = self.run_tool("flushm", state, 10**9, 1, 1, "ok")
        self.assertEqual(no_resend["publishes"], [])

    def test_mocked_transport_partial_and_unverified_paths(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves", {1: make_save((41, 484))})

        # Partial: one entry fails, the other is confirmed.
        state = self._case_dir / "state_partial"
        state.mkdir()
        self.run_tool("backfill", state, payload, saves, 1, 1)
        _, partial = self.run_tool("flushm", state, 1000, 1, 1, "fail-one",
                                   "The Baleful")
        self.assertEqual(partial["kv"]["flush_rc"], "2")
        self.assertEqual(partial["publishes"], ["Synthetic Lamb One", "The Baleful"])
        by_name = {e["name"]: e for e in partial["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["The Baleful"]["state"], "pending")
        self.assertEqual(by_name["The Baleful"]["attempts"], 1)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 1060)
        self.assertEqual(by_name["The Baleful"]["last_error"], "publish_failed")
        self.assertEqual(partial["status"]["last_flush"], "partial")
        self.assertEqual(partial["status"]["confirmed"], "1")
        self.assertEqual(partial["status"]["pending"], "1")
        self.assertEqual(partial["status"]["last_error"], "publish_failed")

        # Publish returns UNVERIFIED: entry stays pending, flush stops.
        state2 = self._case_dir / "state_unverified_result"
        state2.mkdir()
        self.run_tool("backfill", state2, payload, saves, 1, 1)
        _, unver = self.run_tool("flushm", state2, 1000, 1, 1,
                                 "unverified-result")
        self.assertEqual(unver["kv"]["flush_rc"], "1")
        self.assertEqual(unver["publishes"], ["Synthetic Lamb One"])
        by_name = {e["name"]: e for e in unver["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "pending")
        self.assertEqual(by_name["Synthetic Lamb One"]["attempts"], 1)
        self.assertEqual(by_name["Synthetic Lamb One"]["next_retry"], 1060)
        self.assertEqual(by_name["Synthetic Lamb One"]["last_error"],
                         "transport_unverified")
        self.assertEqual(by_name["The Baleful"]["state"], "pending")
        self.assertEqual(by_name["The Baleful"]["attempts"], 0)
        self.assertEqual(unver["status"]["confirmed"], "0")
        self.assertEqual(unver["status"]["last_flush"], "deferred/unverified")
        self.assertEqual(unver["status"]["last_error"], "transport_unverified")

        # Installed but unverified transport: publish is never called.
        state3 = self._case_dir / "state_unverified_transport"
        state3.mkdir()
        self.run_tool("backfill", state3, payload, saves, 1, 1)
        _, tr_unver = self.run_tool("flushm", state3, 1000, 1, 1,
                                    "unverified-transport")
        self.assertEqual(tr_unver["kv"]["flush_rc"], "1")
        self.assertEqual(tr_unver["publishes"], [])
        self.assertEqual(tr_unver["status"]["verified"], "0")
        self.assertEqual(tr_unver["status"]["last_flush"], "deferred/unverified")
        for entry in tr_unver["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 0)
            self.assertEqual(entry["next_retry"], 0)

        # No transport installed: same default-off deferred behavior.
        state4 = self._case_dir / "state_none"
        state4.mkdir()
        self.run_tool("backfill", state4, payload, saves, 1, 1)
        _, none = self.run_tool("flushm", state4, 1000, 1, 1, "none")
        self.assertEqual(none["kv"]["flush_rc"], "1")
        self.assertEqual(none["publishes"], [])
        self.assertEqual(none["status"]["verified"], "0")
        self.assertEqual(none["status"]["last_flush"], "deferred/unverified")
        for entry in none["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 0)

        # A transport with verified == 1 but a NULL publish callback is
        # treated exactly like no transport.
        state5 = self._case_dir / "state_null_publish"
        state5.mkdir()
        self.run_tool("backfill", state5, payload, saves, 1, 1)
        _, nullpub = self.run_tool("flushm", state5, 1000, 1, 1, "null-publish")
        self.assertEqual(nullpub["kv"]["flush_rc"], "1")
        self.assertEqual(nullpub["publishes"], [])
        self.assertEqual(nullpub["status"]["verified"], "0")
        self.assertEqual(nullpub["status"]["last_flush"], "deferred/unverified")
        self.assertEqual(nullpub["status"]["confirmed"], "0")
        for entry in nullpub["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 0)

        # A verified transport must not publish while local-only is forced.
        state6 = self._case_dir / "state_local_only_transport"
        state6.mkdir()
        self.run_tool("backfill", state6, payload, saves, 1, 1)
        _, local = self.run_tool("flushm", state6, 1000, 1, 1, "ok",
                                 env={"ISAAC_STEAM_SYNC": "0"})
        self.assertEqual(local["kv"]["flush_rc"], "1")
        self.assertEqual(local["publishes"], [])
        self.assertEqual(local["status"]["local_only"], "1")
        self.assertEqual(local["status"]["verified"], "1")
        self.assertEqual(local["status"]["last_flush"], "local-only")
        self.assertEqual(local["status"]["confirmed"], "0")
        for entry in local["entries"]:
            self.assertEqual(entry["state"], "pending")
            self.assertEqual(entry["attempts"], 0)

        # OK followed by UNVERIFIED is partial and stops before later entries.
        saves3 = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves3", {1: make_save((41, 221, 484))})
        state7 = self._case_dir / "state_mixed_unverified"
        state7.mkdir()
        self.run_tool("backfill", state7, payload, saves3, 1, 1)
        mixed_raw, mixed = self.run_tool("flushm", state7, 1000, 1, 1,
                                         "unverified-second")
        self.assertEqual(mixed["kv"]["flush_rc"], "2")
        self.assertEqual(mixed["publishes"],
                         ["Synthetic Lamb One", "Synthetic Lamb Two"])
        by_name = {e["name"]: e for e in mixed["entries"]}
        self.assertEqual(by_name["Synthetic Lamb One"]["state"], "confirmed")
        self.assertEqual(by_name["Synthetic Lamb One"]["attempts"], 0)
        self.assertEqual(by_name["Synthetic Lamb Two"]["state"], "pending")
        self.assertEqual(by_name["Synthetic Lamb Two"]["attempts"], 1)
        self.assertEqual(by_name["Synthetic Lamb Two"]["next_retry"], 1060)
        self.assertEqual(by_name["Synthetic Lamb Two"]["last_error"],
                         "transport_unverified")
        self.assertEqual(by_name["The Baleful"]["state"], "pending")
        self.assertEqual(by_name["The Baleful"]["attempts"], 0)
        self.assertEqual(by_name["The Baleful"]["next_retry"], 0)
        self.assertEqual(mixed["status"]["confirmed"], "1")
        self.assertEqual(mixed["status"]["pending"], "2")
        self.assertEqual(mixed["status"]["last_flush"], "partial")
        self.assertEqual(mixed["status"]["last_error"], "transport_unverified")
        self.assertNotIn("mock unverified", mixed_raw)

    def test_backfill_payload_and_no_secrets_with_transport(self) -> None:
        payload = make_payload(self._case_dir / "payload", NORMAL_PAYLOAD_ARCHIVES)
        saves = AchievementFixtureBuilder.write_saves(
            self._case_dir / "saves",
            {1: make_save((41, 221, 239, 348, 484)), 2: make_save(())})
        state = self._case_dir / "state"
        state.mkdir()
        secret_id = "-".join(("fixture", "steamid", "not", "real"))
        secret_token = "-".join(("fixture", "token", "not", "real"))
        (state / "steam-token.txt").write_text(
            f"steamid={secret_id}\ntoken={secret_token}\n", encoding="utf-8")

        backfill_raw, info = self.run_tool("backfill", state, payload, saves, 1, 1)
        expected = ["Synthetic Lamb One", "Synthetic Lamb Two",
                    "Synthetic Lamb Three", "Synthetic Lamb Four", "The Baleful"]
        self.assertEqual(info["kv"]["queue_count"], "5")
        self.assertEqual([e["name"] for e in info["entries"]], expected,
                         "backfill payload must use stable steam_name keys only")
        qtext = (state / "isaac-achievements-queue-v1.txt").read_text(encoding="utf-8")
        self.assertTrue(qtext.startswith("ISAACACHQ1\n"))
        stored_keys = []
        for line in qtext.splitlines()[1:]:
            fields = line.split("\t")
            self.assertEqual(len(fields), 5)
            self.assertIn(fields[0], ("pending", "confirmed"))
            stored_keys.append(urllib.parse.unquote(fields[4]))
        self.assertEqual(stored_keys, expected,
                         "queue key must be a stable steam_name, not a local id")

        flush_raw, flushed = self.run_tool("flushm", state, 5000, 1, 1, "ok")
        self.assertEqual(flushed["publishes"], expected)
        self.assertEqual(flushed["status"]["confirmed"], "5")

        combined = backfill_raw + flush_raw
        self.assertNotIn(secret_id, combined)
        self.assertNotIn(secret_token, combined)
        qtext2 = (state / "isaac-achievements-queue-v1.txt").read_text(encoding="utf-8")
        self.assertNotIn(secret_id, qtext2)
        self.assertNotIn(secret_token, qtext2)
        self.assertNotIn("steamid", qtext2.lower())
        self.assertNotIn("token=", qtext2.lower())
        for line in info["logs"] + flushed["logs"]:
            self.assertNotIn(secret_id, line)
            self.assertNotIn(secret_token, line)
            self.assertNotIn("The Baleful", line)
            self.assertNotIn("Synthetic Lamb", line)
            self.assertNotIn("steamid", line.lower())
            self.assertNotIn("token=", line.lower())
        status_text = " ".join(f"{k}={v}" for k, v in flushed["status"].items())
        self.assertNotIn(secret_id, status_text)
        self.assertNotIn(secret_token, status_text)


if __name__ == "__main__":
    unittest.main(verbosity=2)
