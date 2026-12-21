#!/usr/bin/env python3
"""Generate the browsing-of-isaac-compatible touch HUD asset pack.

Reads only the user's own local game payload (default:
build/isaac-work/out/sd-card/ports/isaac-repentance, archives under
guest/resources/packed) and writes the generated pack to the ignored
android/build/hud-assets directory (both paths are configurable with --payload
and --out).

The generated files are game-derived art and must never be committed to this
repository or packaged into the APK. The Android HUD falls back to vector
controls when the pack is absent or cannot be decoded.

Adapted from the upstream reference implementation
(build/isaac-work/upstream/scripts/recomp/assets/page_assets.py build_hud and
archive.py, both gitignored). It is self-contained here so the script has no
dependency on the local upstream checkout.
"""
from __future__ import annotations

import argparse
import io
import json
import mmap
import re
import struct
import sys
import xml.etree.ElementTree as ET
import zlib
from pathlib import Path

try:
    from PIL import Image, ImageDraw
except ImportError as exc:  # pragma: no cover - environment dependent
    print("make_hud_assets: Pillow is required (install the pillow package): %s" % exc, file=sys.stderr)
    raise SystemExit(1)

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PAYLOAD = ROOT / "build" / "isaac-work" / "out" / "sd-card" / "ports" / "isaac-repentance"
DEFAULT_OUT = ROOT / "android" / "build" / "hud-assets"

# Archive mount order: the first archive containing a key wins.
HUD_ARCHIVES = ("afterbirthp.a", "afterbirth.a", "graphics.a", "config.a", "fonts.a", "animations.a")
HUD_FILES = {  # archive key -> output file name
    "resources/gfx/ui/ui_cardspills.png": "hud-pocket.png",
    "resources/gfx/ui/ui_chargebar.png": "hud-chargebar.png",
    "resources/font/pftempestasevencondensed.fnt": "hud-font.fnt",
    "resources/font/pftempestasevencondensed_0.png": "hud-font_0.png",
}
HUD_CELL = 32
PILL_COLOURS = tuple(range(1, 15)) + tuple(range(2049, 2063))

# The pause screen's paper buttons (pausescreen.png: KICK at 245,168 and INVITE
# at 245,103, 52x49 each) are the pause and twin marks: the same paper, outline
# and shading, with the word replaced by a glyph in the same ink.
PAPER_MARKS = {"pause": (245, 168, 52, 49), "twin": (245, 103, 52, 49)}
# backselectwidget.anm2's "Back" frame: a 96x96 crop at 0,0 of its sheet.
BACK_PAPER = (0, 0, 96, 96)
PAPER, PAPER_INK = (199, 178, 154), (54, 47, 45)


class HUDError(RuntimeError):
    """A payload/asset problem that should be reported without a traceback."""


# ---------------------------------------------------------------------------
# KAGE packed-archive ("ARCH000") reader (decode only)
# ---------------------------------------------------------------------------
MAGIC = b"ARCH000"
HEADER_SIZE = 14
TABLE_RECORD = struct.Struct("<IIIII")
MASK32 = 0xFFFFFFFF
RAW_XOR_CONST = 0xF9524287
PIECE_MAX = 0x7FF
BLOCK = 0x400
RESOURCE_PREFIX = "resources/"


class PieceError(ValueError):
    pass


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


def _key_of(path: str) -> tuple[int, int]:
    return _djb2(path), _fnv1a(path)


def _resource_key(rel: str) -> str:
    rel = rel.replace("\\", "/").lstrip("./")
    if rel.lower().startswith(RESOURCE_PREFIX):
        return rel
    return RESOURCE_PREFIX + rel


def _raw_keys(h2: int, ndw: int) -> list[int]:
    k = ((h2 ^ RAW_XOR_CONST) | 1) & MASK32
    keys = [0] * ndw
    for i in range(ndw):
        keys[i] = k
        k ^= (k << 8) & MASK32
        k ^= k >> 9
        k ^= (k << 23) & MASK32
    return keys


def _raw_decode(raw: bytes, h2: int, size: int) -> bytes:
    if len(raw) % 4:
        raise PieceError("raw payload is not a multiple of 4 bytes")
    ndw = len(raw) // 4
    if ndw == 0:
        return b""
    keys = _raw_keys(h2, ndw)
    ks = struct.pack("<%dI" % ndw, *keys)
    out = bytearray(
        (int.from_bytes(raw, "little") ^ int.from_bytes(ks[:len(raw)], "little")).to_bytes(len(raw), "little")
    )
    for i, k in enumerate(keys):
        sel = k & 0xF
        o = i * 4
        if sel == 2:
            out[o:o + 4] = out[o:o + 4][::-1]
        elif sel == 9:
            b = out[o:o + 4]
            out[o:o + 4] = bytes((b[1], b[0], b[3], b[2]))
        elif sel == 13:
            b = out[o:o + 4]
            out[o:o + 4] = bytes((b[2], b[3], b[0], b[1]))
    return bytes(out[:size])


class _IsaacKeystream:
    """ISAAC keystream used by version-2 stored pieces."""

    MULT = 0x5851F42D4C957F2D
    INC = 0x7F

    def __init__(self, seed: int) -> None:
        seed &= MASK32
        low = ((((seed << 15) ^ seed) << 8) ^ (seed >> 9) ^ seed) & MASK32
        state = (seed << 32) | low
        rsl = [0] * 256
        for i in range(256):
            xs = ((state ^ (state >> 18)) >> 27) & MASK32
            rot = state >> 59
            rsl[i] = ((xs >> rot) | (xs << ((32 - rot) & 31))) & MASK32
            state = (state * self.MULT + self.INC) & 0xFFFFFFFFFFFFFFFF
        self.rsl = rsl
        self.mm = [0] * 256
        self.aa = self.bb = self.cc = 0
        self._randinit()
        self.idx = 0

    @staticmethod
    def _mix(v: list[int]) -> None:
        a, b, c, d, e, f, g, h = v
        a ^= (b << 11) & MASK32; d = (d + a) & MASK32; b = (b + c) & MASK32
        b ^= c >> 2;              e = (e + b) & MASK32; c = (c + d) & MASK32
        c ^= (d << 8) & MASK32;   f = (f + c) & MASK32; d = (d + e) & MASK32
        d ^= e >> 16;             g = (g + d) & MASK32; e = (e + f) & MASK32
        e ^= (f << 10) & MASK32;  h = (h + e) & MASK32; f = (f + g) & MASK32
        f ^= g >> 4;              a = (a + f) & MASK32; g = (g + h) & MASK32
        g ^= (h << 8) & MASK32;   b = (b + g) & MASK32; h = (h + a) & MASK32
        h ^= a >> 9;              c = (c + h) & MASK32; a = (a + b) & MASK32
        v[:] = [a, b, c, d, e, f, g, h]

    def _randinit(self) -> None:
        v = [0x9E3779B9] * 8
        for _ in range(4):
            self._mix(v)
        for src in (self.rsl, self.mm):
            for i in range(0, 256, 8):
                for j in range(8):
                    v[j] = (v[j] + src[i + j]) & MASK32
                self._mix(v)
                self.mm[i:i + 8] = v
        self.isaac()

    def isaac(self) -> None:
        mm, rsl = self.mm, self.rsl
        aa, bb = self.aa, self.bb
        self.cc = (self.cc + 1) & MASK32
        bb = (bb + self.cc) & MASK32
        for i in range(256):
            x = mm[i]
            s = i & 3
            if s == 0:
                aa ^= (aa << 13) & MASK32
            elif s == 1:
                aa ^= aa >> 6
            elif s == 2:
                aa ^= (aa << 2) & MASK32
            else:
                aa ^= aa >> 16
            aa = (aa + mm[(i + 128) & 0xFF]) & MASK32
            y = (mm[(x >> 2) & 0xFF] + aa + bb) & MASK32
            mm[i] = y
            bb = (mm[(y >> 10) & 0xFF] + x) & MASK32
            rsl[i] = bb
        self.aa, self.bb = aa, bb

    def apply(self, data: bytes) -> bytes:
        n = len(data)
        if n == 0:
            return b""
        words = []
        need = (n + 3) >> 2
        while need:
            take = min(need, 256 - self.idx)
            words.extend(self.rsl[self.idx:self.idx + take])
            self.idx += take
            need -= take
            if self.idx > 0xFF:
                self.isaac()
                self.idx = 0
        ks = struct.pack("<%dI" % len(words), *words)[:n]
        return (int.from_bytes(data, "little") ^ int.from_bytes(ks, "little")).to_bytes(n, "little")


def _iter_pieces(buf, offset: int, size: int):
    pos = offset
    n = (size + BLOCK - 1) // BLOCK
    for _ in range(n):
        if pos + 4 > len(buf):
            raise PieceError("piece header past end of archive")
        hdr, = struct.unpack_from("<I", buf, pos)
        ln = hdr & 0x7FFFFFFF
        fin = hdr >> 31
        if ln > PIECE_MAX:
            raise PieceError("piece length %d > 0x7ff" % ln)
        pos += 4
        yield buf[pos:pos + ln], fin, pos + ln
        pos += ln


def _miniz_decode(buf: bytes, offset: int, size: int, h2: int) -> tuple[bytes, int]:
    out = bytearray()
    d = zlib.decompressobj(-15)
    stored = False
    ks = None
    end = offset
    for payload, fin, end in _iter_pieces(buf, offset, size):
        if not stored:
            stored = (fin == 0 and len(payload) == BLOCK)
        if stored:
            if ks is None:
                ks = _IsaacKeystream(h2)
            out += ks.apply(payload)
        else:
            out += d.decompress(payload)
    if len(out) < size:
        raise PieceError("decoded %d bytes, table says %d" % (len(out), size))
    return bytes(out[:size]), end - offset


class _LzwState:
    """Version-1 LZW state (decode only)."""

    def __init__(self) -> None:
        self.prefix = [-1] * 0x1000
        self.byte = [i & 0xFF for i in range(0x1000)]
        self.next_code = 0x100
        self.width = 8

    def reset(self) -> None:
        self.next_code = 0x100
        self.width = 8

    def emit(self, code: int, out: bytearray) -> int:
        if code == -1:
            return -1
        chain = []
        c = code
        while c != -1:
            chain.append(self.byte[c])
            c = self.prefix[c]
        chain.reverse()
        out += bytes(chain)
        return chain[0]

    def decode_piece(self, data: bytes) -> bytes:
        pos = 0
        bitbuf = 0
        nbits = 0
        n = len(data)
        out = bytearray()

        def read(width: int) -> int:
            nonlocal pos, bitbuf, nbits
            while nbits < width:
                b = data[pos] if pos < n else 0
                pos += 1
                bitbuf = ((bitbuf << 8) | b) & MASK32
                nbits += 8
            nbits -= width
            return (bitbuf >> nbits) & ((1 << width) - 1)

        if n == 0:
            return b""
        prev = read(self.width)
        last = self.emit(prev, out)
        while True:
            if self.next_code + 1 > 0xFFF:
                self.reset()
                prev = read(8)
                last = self.emit(prev, out)
            if pos >= n:
                break
            while (1 << self.width) <= self.next_code:
                self.width += 1
            code = read(self.width)
            if code == self.next_code:
                if prev != -1 and self.next_code < 0x1000:
                    self.prefix[self.next_code] = prev
                    self.byte[self.next_code] = last & 0xFF
                    self.next_code += 1
                last = self.emit(code, out)
            else:
                if code > self.next_code:
                    raise PieceError("LZW: wrong code %u" % code)
                last = self.emit(code, out)
                if prev != -1 and self.next_code < 0x1000:
                    self.prefix[self.next_code] = prev
                    self.byte[self.next_code] = last & 0xFF
                    self.next_code += 1
            prev = code
            if pos >= n:
                break
        return bytes(out)


def _lzw_decode(buf: bytes, offset: int, size: int) -> tuple[bytes, int]:
    st = _LzwState()
    out = bytearray()
    end = offset
    for payload, _fin, end in _iter_pieces(buf, offset, size):
        out += st.decode_piece(payload)
    if len(out) < size:
        raise PieceError("LZW decoded %d bytes, table says %d" % (len(out), size))
    return bytes(out[:size]), end - offset


class _Entry:
    __slots__ = ("h1", "h2", "offset", "size")

    def __init__(self, h1: int, h2: int, offset: int, size: int) -> None:
        self.h1 = h1
        self.h2 = h2
        self.offset = offset
        self.size = size

    @property
    def key(self) -> tuple[int, int]:
        return self.h1, self.h2


class _Archive:
    """One packed archive, decoded lazily on entry access."""

    def __init__(self, path: str) -> None:
        self.path = path
        self._fh = open(path, "rb")
        try:
            self.buf = mmap.mmap(self._fh.fileno(), 0, access=mmap.ACCESS_READ)
        except Exception:
            self.buf = self._fh.read()
        hdr = self.buf[:HEADER_SIZE]
        if len(hdr) < HEADER_SIZE or hdr[:7] != MAGIC:
            self.close()
            raise ValueError("%s: not an ARCH000 archive" % path)
        self.version = hdr[7]
        table_offset, = struct.unpack_from("<I", hdr, 8)
        count, = struct.unpack_from("<H", hdr, 12)
        self.by_key: dict[tuple[int, int], _Entry] = {}
        for i in range(count):
            h1, h2, off, size, _x = TABLE_RECORD.unpack_from(self.buf, table_offset + TABLE_RECORD.size * i)
            e = _Entry(h1, h2, off, size)
            self.by_key[e.key] = e

    def close(self) -> None:
        try:
            self.buf.close()
        except Exception:
            pass
        self._fh.close()

    def raw_extent(self, e: _Entry) -> tuple[int, int]:
        if self.version == 0:
            return e.offset, e.size + ((-e.size) % 4)
        if self.version in (1, 2):
            end = e.offset
            for _payload, _fin, end in _iter_pieces(self.buf, e.offset, e.size):
                pass
            return e.offset, end - e.offset
        raise PieceError("archive version %d is not supported" % self.version)

    def decode(self, e: _Entry) -> bytes:
        if self.version == 0:
            off, ln = self.raw_extent(e)
            return _raw_decode(bytes(self.buf[off:off + ln]), e.h2, e.size)
        if self.version == 1:
            return _lzw_decode(self.buf, e.offset, e.size)[0]
        if self.version == 2:
            return _miniz_decode(self.buf, e.offset, e.size, e.h2)[0]
        raise PieceError("archive version %d is not supported" % self.version)


def _packed_dir(payload: Path) -> Path:
    if not payload.exists():
        raise HUDError(
            "payload directory not found: %s (run the M2 build first, or pass --payload DIR)" % payload
        )
    if not payload.is_dir():
        raise HUDError("payload is not a directory: %s" % payload)
    for candidate in (payload / "guest" / "resources" / "packed", payload / "resources" / "packed", payload):
        if candidate.is_dir() and any((candidate / name).is_file() for name in HUD_ARCHIVES):
            return candidate
    raise HUDError(
        "no game payload archives (%s) found under %s (expected guest/resources/packed; "
        "run the M2 build first or pass --payload DIR)"
        % (", ".join(HUD_ARCHIVES), payload)
    )


def _hud_reader(packed_dir: Path):
    opened: list[_Archive] = []
    for name in HUD_ARCHIVES:
        path = packed_dir / name
        if not path.is_file():
            continue
        try:
            opened.append(_Archive(str(path)))
        except (OSError, ValueError, PieceError) as exc:
            for ar in opened:
                ar.close()
            raise HUDError("unreadable game archive %s: %s" % (path, exc)) from exc
    if not opened:
        raise HUDError("no readable game archives in %s" % packed_dir)

    def read(rel: str) -> bytes | None:
        key = _key_of(_resource_key(rel.replace("\\", "/")))
        for ar in opened:
            e = ar.by_key.get(key)
            if e is not None:
                try:
                    return ar.decode(e)
                except (PieceError, ValueError, zlib.error, struct.error, OSError) as exc:
                    raise HUDError("cannot decode %s from %s: %s" % (rel, ar.path, exc)) from exc
        return None

    return read, opened


def _require(read, rel: str, what: str) -> bytes:
    data = read(rel)
    if data is None:
        raise HUDError("missing required HUD resource: %s (%s)" % (rel, what))
    return data


def _parse_xml(data: bytes, what: str):
    try:
        return ET.fromstring(data)
    except ET.ParseError as exc:
        raise HUDError("cannot parse %s: %s" % (what, exc)) from exc


def _open_image(data: bytes, what: str):
    try:
        im = Image.open(io.BytesIO(data))
        im.load()
        return im.convert("RGBA")
    except Exception as exc:  # Pillow raises several decoder-specific errors
        raise HUDError("cannot decode image %s: %s" % (what, exc)) from exc


def _anm2_frame(anm2: bytes, anim_name: str, sheet_suffix: str | None = None):
    """First visible frame of anim_name on the first layer drawing sheet_suffix.

    Returns ([x, y, w, h, pivot_x, pivot_y], sheet path as written) or (None, None).
    """
    root = _parse_xml(anm2, "anm2")
    sheets = {s.get("Id"): (s.get("Path") or "").replace("\\", "/") for s in root.iter("Spritesheet")}
    layers = {l.get("Id"): sheets.get(l.get("SpritesheetId"), "") for l in root.iter("Layer")}
    for anim in root.iter("Animation"):
        if anim.get("Name") != anim_name:
            continue
        las = anim.find("LayerAnimations")
        for la in (list(las) if las is not None else []):
            sheet = layers.get(la.get("LayerId"), "")
            if sheet_suffix is not None and not sheet.lower().endswith(sheet_suffix):
                continue
            for f in la.iter("Frame"):
                if f.get("Visible", "true") != "true":
                    continue
                try:
                    frame = [int(float(f.get(k, "0"))) for k in
                             ("XCrop", "YCrop", "Width", "Height", "XPivot", "YPivot")]
                except (TypeError, ValueError) as exc:
                    raise HUDError("invalid frame in animation %s: %s" % (anim_name, exc)) from exc
                return frame, sheet
    return None, None


def _anm2_hud_frame(anm2: bytes, sheet_suffix: str = "ui_cardspills.png") -> list[int] | None:
    return _anm2_frame(anm2, "HUD", sheet_suffix)[0]


def _paper_mark(sheet, box, glyph: str):
    x, y, w, h = box
    mark = sheet.crop((x, y, x + w, y + h)).convert("RGBA")
    px = mark.load()
    if px[w // 2, h // 3][:3] != PAPER:
        return None
    for j in range(4, 40):
        for i in range(5, w - 5):
            r, g, b, alpha = px[i, j]
            if alpha == 255 and (r, g, b) != (0, 0, 0):
                px[i, j] = PAPER + (255,)
    draw = ImageDraw.Draw(mark)
    cx, cy = 25, 20
    if glyph == "pause":
        draw.rectangle((cx - 9, cy - 9, cx - 4, cy + 9), fill=PAPER_INK)
        draw.rectangle((cx + 3, cy - 9, cx + 8, cy + 9), fill=PAPER_INK)
    else:
        draw.ellipse((cx - 13, cy - 6, cx - 1, cy + 6), fill=PAPER_INK)
        draw.ellipse((cx + 1, cy - 6, cx + 13, cy + 6), fill=PAPER_INK)
    return mark


def _card_fronts(anm2: bytes, pockets_root) -> tuple[dict[str, list[int]], dict[str, list[int]], list[str], list[str]]:
    """Map card ids to their face crop in ui_cardfronts.png.

    Returns (card id -> crop, face key -> crop, face animation names,
    cards/runes without a face animation). Every face animation in the payload
    must map to at least one card, otherwise this raises HUDError.
    """
    root = _parse_xml(anm2, "gfx/ui/ui_cardfronts.anm2")
    faces: dict[str, list[int]] = {}
    face_keys: list[str] = []
    face_names: list[str] = []
    for anim in root.iter("Animation"):
        name = anim.get("Name") or ""
        frame = anim.find("LayerAnimations/LayerAnimation/Frame")
        if frame is None or not re.match(r"^\d+_", name):
            continue
        key = re.sub(r"^the", "", re.sub(r"^\d+_", "", name).lower())
        try:
            faces[key] = [int(frame.get(k)) for k in ("XCrop", "YCrop", "Width", "Height")]
        except (TypeError, ValueError) as exc:
            raise HUDError("invalid frame crop for card front animation %s: %s" % (name, exc)) from exc
        face_keys.append(key)
        face_names.append(name)
    if not faces:
        raise HUDError("gfx/ui/ui_cardfronts.anm2 contains no numbered card front animations")

    aliases = {"qcard": "mysterycard"}  # the "?" card

    def key_of(string_key: str) -> str:
        k = string_key.lstrip("#").lower()
        k = re.sub(r"_name$", "", k)
        k = re.sub(r"_r$", "", k)  # reversed: the upright face
        k = re.sub(r"^(the|a)_", "", k).replace("_", "")
        return aliases.get(k, k)

    def match_face(k: str) -> str | None:
        if k in faces:
            return k
        return next((f for f in faces if len(f) >= 6 and (k.startswith(f) or f.startswith(k))), None)

    out: dict[str, list[int]] = {}
    matched: set[str] = set()
    without_front: list[str] = []
    for e in pockets_root:
        if e.tag not in ("card", "rune"):
            continue
        card_id = e.get("id")
        if not card_id:
            continue
        k = key_of(e.get("name") or "")
        fk = match_face(k)
        if fk is None:
            without_front.append("%s:%s" % (card_id, e.get("name") or "?"))
            continue
        out[card_id] = faces[fk]
        matched.add(fk)
    uncovered = sorted(set(name for name, key in zip(face_names, face_keys) if key not in matched))
    if uncovered:
        raise HUDError(
            "card front animations in ui_cardfronts.anm2 were not matched to a pocketitems.xml card: %s"
            % ", ".join(uncovered)
        )
    if not out:
        raise HUDError("no card fronts matched any pocketitems.xml card")
    return out, faces, face_names, without_front


def _back_mark(png: bytes, what: str):
    x, y, w, h = BACK_PAPER
    back = _open_image(png, what).crop((x, y, x + w, y + h))
    box = back.getbbox()
    if box is None:
        return None
    return back.crop(box)


def build_hud(payload: Path, out_dir: Path, quiet: bool = False) -> dict:
    packed_dir = _packed_dir(payload)
    read, opened = _hud_reader(packed_dir)
    try:
        items_xml = _require(read, "items.xml", "active item definitions")
        pockets_xml = _require(read, "pocketitems.xml", "pocket card/pill definitions")
        entities_xml = _require(read, "entities2.xml", "pickup entities")
        items_root = _parse_xml(items_xml, "items.xml")
        pockets_root = _parse_xml(pockets_xml, "pocketitems.xml")
        ents_root = _parse_xml(entities_xml, "entities2.xml")

        written: dict[str, bytes] = {}
        for key, name in HUD_FILES.items():
            data = _require(read, key, "HUD sheet or font")
            if name.endswith(".png"):
                _open_image(data, key)
            elif not data:
                raise HUDError("empty HUD font file: %s" % key)
            written[name] = data

        # Active items: one 32x32 cell each, in items.xml order. Every active
        # icon is required; a missing icon is a build error.
        gfx_root = (items_root.get("gfxroot") or "gfx/items/").rstrip("/") + "/collectibles/"
        actives = [e for e in items_root if e.tag == "active"]
        if not actives:
            raise HUDError("items.xml contains no <active> entries")
        for e in actives:
            if not e.get("id") or not e.get("gfx"):
                raise HUDError("items.xml <active> entry is missing id or gfx: %r" % ET.tostring(e, encoding="unicode")[:160])
        cols = 16
        atlas = Image.new("RGBA", (cols * HUD_CELL, -(-len(actives) // cols) * HUD_CELL), (0, 0, 0, 0))
        cells: dict[str, list[int]] = {}
        active_max: dict[str, int] = {}
        for e in actives:
            item_id = e.get("id")
            if item_id in cells:
                raise HUDError("duplicate active item id %s in items.xml" % item_id)
            icon_path = gfx_root + e.get("gfx").replace("\\", "/")
            png = read(icon_path)
            if png is None:
                raise HUDError("missing active item icon %s for item id %s" % (icon_path, item_id))
            icon = _open_image(png, icon_path)
            if icon.size != (HUD_CELL, HUD_CELL):
                icon = icon.crop((0, 0, HUD_CELL, HUD_CELL))
            n = len(cells)
            x, y = (n % cols) * HUD_CELL, (n // cols) * HUD_CELL
            atlas.alpha_composite(icon, (x, y))
            cells[item_id] = [x, y]
            try:
                active_max[item_id] = int(e.get("maxcharges") or 0)
            except ValueError as exc:
                raise HUDError("invalid maxcharges %r for active item id %s" % (e.get("maxcharges"), item_id)) from exc
        out = io.BytesIO()
        atlas.save(out, format="PNG", optimize=True)
        written["hud-actives.png"] = out.getvalue()

        # Pocket pickups: entity 5.<variant>.<subtype> -> its anm2's HUD frame.
        anm2_root = (ents_root.get("anm2root") or "gfx/").rstrip("/") + "/"
        sprite: dict[tuple[str, str], str] = {}
        for e in ents_root:
            if e.get("id") == "5" and e.get("variant") in ("70", "300") and e.get("anm2path"):
                sprite[(e.get("variant"), e.get("subtype") or "0")] = anm2_root + e.get("anm2path")
        frames: dict[str, list[int] | None] = {}

        def hud_frame(variant: str, subtype: str) -> list[int] | None:
            path = sprite.get((variant, subtype))
            if not path:
                return None
            if path not in frames:
                data = read(path)
                frames[path] = _anm2_hud_frame(data) if data else None
            return frames[path]

        cards: dict[str, list[int]] = {}
        for e in pockets_root:
            if e.tag not in ("card", "rune"):
                continue
            card_id = e.get("id")
            pickup = e.get("pickup")
            if not card_id or not pickup:
                continue
            frame = hud_frame("300", pickup)
            if not frame:
                raise HUDError("missing HUD pickup frame for %s id %s (pickup %s)" % (e.tag, card_id, pickup))
            cards[card_id] = frame

        pills: dict[str, list[int]] = {}
        missing_pills: list[str] = []
        for colour in PILL_COLOURS:
            frame = hud_frame("70", str(colour))
            if not frame:
                missing_pills.append(str(colour))
            else:
                pills[str(colour)] = frame
        if missing_pills:
            raise HUDError("missing pill HUD frames for palette colours: %s" % ", ".join(missing_pills))

        # Held-card faces: required, and every face animation in the payload
        # must map to a card (a missing card front is a build error).
        fronts_anm2 = _require(read, "gfx/ui/ui_cardfronts.anm2", "card front animations")
        fronts_png = _require(read, "gfx/ui/ui_cardfronts.png", "card front sheet")
        _open_image(fronts_png, "gfx/ui/ui_cardfronts.png")
        fronts, _faces, face_names, without_front = _card_fronts(fronts_anm2, pockets_root)
        written["hud-cardfronts.png"] = fronts_png

        # Bomb pickups: bomb 5.40.1 and golden bomb 5.40.4, Idle frame, top-left 32x32.
        bombs = Image.new("RGBA", (2 * HUD_CELL, HUD_CELL), (0, 0, 0, 0))
        bomb_cells: dict[str, list[int]] = {}
        bomb_anm2s = {(e.get("variant"), e.get("subtype")): anm2_root + e.get("anm2path")
                      for e in ents_root if e.get("id") == "5" and e.get("variant") == "40" and e.get("anm2path")}
        for n, (name, subtype) in enumerate((("bomb", "1"), ("goldenBomb", "4"))):
            anm2_path = bomb_anm2s.get(("40", subtype))
            if not anm2_path:
                raise HUDError("entities2.xml has no entity 5.40.%s for %s" % (subtype, name))
            data = read(anm2_path)
            if data is None:
                raise HUDError("missing bomb animation %s for %s" % (anm2_path, name))
            frame, sheet = _anm2_frame(data, "Idle")
            if frame is None or not sheet:
                raise HUDError("%s has no visible Idle frame for %s" % (anm2_path, name))
            sheet_path = anm2_root + sheet
            png = read(sheet_path)
            if png is None:
                raise HUDError("missing bomb sheet %s for %s" % (sheet_path, name))
            fx, fy, fw, fh, _pvx, _pvy = frame
            if fw <= 0 or fh <= 0:
                raise HUDError("invalid Idle frame size for %s: %rx%r" % (name, fw, fh))
            cell = _open_image(png, sheet_path).crop((fx, fy, fx + fw, fy + fh))
            bombs.alpha_composite(cell.crop((0, 0, HUD_CELL, HUD_CELL)), (n * HUD_CELL, 0))
            bomb_cells[name] = [n * HUD_CELL, 0, min(fw, HUD_CELL), min(fh, HUD_CELL)]
        out = io.BytesIO()
        bombs.save(out, format="PNG", optimize=True)
        written["hud-bombs.png"] = out.getvalue()

        # Pause and twin paper marks, cut from the pause screen's own buttons.
        marks_png = _require(read, "gfx/ui/pausescreen.png", "pause/twin paper marks")
        paper = _open_image(marks_png, "gfx/ui/pausescreen.png")
        marks = Image.new("RGBA", (2 * 56 + BACK_PAPER[2], max(52, BACK_PAPER[3])), (0, 0, 0, 0))
        mark_cells: dict[str, list[int]] = {}
        for n, (name, box) in enumerate(PAPER_MARKS.items()):
            mark = _paper_mark(paper, box, name)
            if mark is None:
                raise HUDError(
                    "gfx/ui/pausescreen.png does not match the measured paper mark layout at crop %r (%s)"
                    % (box, name)
                )
            marks.alpha_composite(mark, (n * 56, 0))
            mark_cells[name] = [n * 56, 0, box[2], box[3]]

        # The menus' BACK sticker, trimmed to the paper.
        back_png = _require(read, "gfx/ui/backselectwidget.png", "BACK sticker")
        back = _back_mark(back_png, "gfx/ui/backselectwidget.png")
        if back is None:
            raise HUDError("gfx/ui/backselectwidget.png BACK crop is empty")
        marks.alpha_composite(back, (2 * 56, 0))
        mark_cells["back"] = [2 * 56, 0, back.width, back.height]
        out = io.BytesIO()
        marks.save(out, format="PNG", optimize=True)
        written["hud-marks.png"] = out.getvalue()

        hud = {
            "format": "isaac-touch-hud-2",
            "actives": {
                "sheet": "hud-actives.png",
                "cell": HUD_CELL,
                "items": {
                    item_id: {"at": at, "max": active_max[item_id]}
                    for item_id, at in cells.items()
                },
            },
            "pocket": {
                "sheet": "hud-pocket.png",
                "cards": cards,
                "pills": pills,
                "fronts": {"sheet": "hud-cardfronts.png", "cards": fronts},
            },
            "bombs": {"sheet": "hud-bombs.png", **bomb_cells},
            "marks": {"sheet": "hud-marks.png", **mark_cells},
            "chargebar": {
                "sheet": "hud-chargebar.png",
                "size": [16, 32],
                "pivot": [8, 16],
                "empty": [0, 0],
                "full": [16, 0],
                "overlay": {
                    "1": [48, 32], "2": [32, 32], "3": [16, 32], "4": [0, 32],
                    "5": [64, 0], "6": [48, 0], "8": [64, 32], "12": [32, 0],
                },
            },
            "font": {"fnt": "hud-font.fnt", "png": "hud-font_0.png"},
        }
        written["hud.json"] = (json.dumps(hud, indent=1, sort_keys=True) + "\n").encode()

        try:
            out_dir.mkdir(parents=True, exist_ok=True)
            for name, data in written.items():
                (out_dir / name).write_bytes(data)
        except OSError as exc:
            raise HUDError("cannot write output directory %s: %s" % (out_dir, exc)) from exc

        summary = {
            "out_dir": str(out_dir),
            "files": sorted(written),
            "actives": len(cells),
            "cards": len(cards),
            "pills": len(pills),
            "fronts": len(fronts),
            "face_animations": len(face_names),
            "without_front": without_front,
        }
        if not quiet:
            print("make_hud_assets: wrote %d files to %s" % (len(written), out_dir))
            print("  actives: %d icons; pocket: %d cards/runes, %d pills; card fronts: %d "
                  "(from %d face animations)" % (summary["actives"], summary["cards"],
                                                 summary["pills"], summary["fronts"],
                                                 summary["face_animations"]))
            print("  bombs: bomb + goldenBomb; marks: pause/twin/back; chargebar + font included")
            if without_front:
                print("  cards/runes without a front animation (reported, kept as backs): %s"
                      % ", ".join(without_front))
            print("  note: game-derived art; never commit android/build/hud-assets or pack it into the APK")
        return summary
    finally:
        for ar in opened:
            ar.close()


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Generate the touch HUD asset pack from the user's local game payload."
    )
    parser.add_argument(
        "--payload",
        type=Path,
        default=DEFAULT_PAYLOAD,
        help="game payload directory (default: %(default)s; archives are read from guest/resources/packed)",
    )
    parser.add_argument(
        "--out",
        type=Path,
        default=DEFAULT_OUT,
        help="output directory (default: %(default)s; android/build/ is gitignored)",
    )
    parser.add_argument("--quiet", action="store_true", help="suppress the build summary")
    args = parser.parse_args(argv)
    try:
        build_hud(args.payload, args.out, quiet=args.quiet)
    except HUDError as exc:
        print("make_hud_assets: %s" % exc, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
