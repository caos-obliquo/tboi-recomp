#!/usr/bin/env python3
"""Generate the TBOI Recomp project/app icon (higher-fidelity 64x64 pixel art).

Main reference: the Tainted Lost "existential dread" depressed grey face with
messy black emo hair. Combined with the emo-SpongeBob/grunge-album-cover brief:
black/red/white palette, dripping red TBOI title, red splatter, sad grey face
with emo hair, red tear and a black hoodie. "RECOMP" is written at the bottom so
it stays a TBOI Repentance+ Android recomp icon, not a generic character icon.

Outputs:
  docs/media/icon.svg, docs/media/icon.png (512px)
  android/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher.png (48..192px)

Run from anywhere: python3 scripts/make_icon.py
"""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent.parent
GRID = 64

# palette
BG = "#08070a"
BG1 = "#120f16"
BG2 = "#1b1520"
RED = "#e11d33"
RED_DK = "#8d0e1c"
RED_DEEP = "#4a0710"
OUT = "#28232d"
GREY = "#c9c7cc"
GREY_HI = "#efedf1"
GREY_MID = "#aeabb5"
GREY_SH = "#8c8994"
GREY_DK = "#5f5c67"
HAIR = "#08080b"
HAIR_MID = "#24212e"
HAIR_HI = "#484556"
CLOTH = "#101014"
CLOTH_HI = "#2b2836"
CLOTH_SH = "#050508"
WHITE = "#f4f0e7"
EYE = "#09090d"
BLUE_TEAR = "#c41e36"
TEETH = "#f3eee0"

pix = {}


def p(x, y, c):
    if 0 <= x < GRID and 0 <= y < GRID:
        pix[(x, y)] = c


def rect(x0, x1, y0, y1, c):
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            p(x, y, c)


def rows(rs, c):
    for y, x0, x1 in rs:
        rect(x0, x1, y, y, c)


def text(x0, y0, s, font, color, shadow=None):
    cx = x0
    for ch in s:
        g = font[ch]
        for gy, line in enumerate(g):
            for gx, bit in enumerate(line):
                if bit == "#":
                    if shadow:
                        p(cx + gx + 1, y0 + gy + 1, shadow)
                    p(cx + gx, y0 + gy, color)
        cx += len(g[0]) + 1


# ---------------------------------------------------------------- background
rect(0, 63, 0, 63, BG)
for bx, by, bw, bh, col in [
    (2, 12, 3, 1, BG1), (5, 28, 2, 2, BG1), (57, 12, 4, 2, BG1),
    (3, 50, 4, 2, BG1), (55, 57, 5, 2, BG1), (1, 36, 2, 3, BG1),
    (5, 61, 8, 1, BG1), (52, 60, 9, 1, BG2), (61, 48, 2, 1, BG2),
    (59, 29, 2, 4, BG2), (4, 58, 2, 2, BG2), (48, 13, 3, 1, BG2),
]:
    rect(bx, bx + bw - 1, by, by + bh - 1, col)

# red grunge splatter, heavier on the right like the album cover
for x0, x1, y0, y1, c in [
    (56, 63, 16, 18, RED_DEEP), (57, 63, 19, 23, RED_DK),
    (58, 63, 24, 25, RED_DEEP), (59, 62, 26, 30, RED_DK),
    (55, 61, 31, 33, RED_DEEP), (57, 63, 34, 37, RED_DK),
    (56, 60, 38, 40, RED_DEEP), (60, 63, 41, 44, RED_DK),
    (54, 58, 45, 47, RED_DEEP), (58, 62, 48, 50, RED_DEEP),
    (52, 55, 20, 21, RED_DEEP), (53, 56, 27, 28, RED_DK),
    (52, 55, 35, 37, RED_DEEP), (61, 62, 17, 17, RED),
    (60, 61, 25, 25, RED), (58, 59, 36, 36, RED),
    (57, 58, 43, 43, RED), (51, 53, 23, 23, RED_DK),
    (59, 60, 46, 46, RED), (62, 63, 21, 22, RED_DK),
]:
    rect(x0, x1, y0, y1, c)
for x, y in [(61, 14), (54, 19), (62, 28), (54, 36), (63, 40), (57, 49),
             (50, 17), (51, 22), (57, 46), (63, 32), (54, 52), (60, 53),
             (58, 30), (52, 42)]:
    p(x, y, RED if (x + y) % 3 == 0 else RED_DK)
# bottom red smear
for x0, x1, y in [(6, 11, 59), (8, 9, 58), (46, 52, 59), (48, 49, 58), (34, 38, 60)]:
    rect(x0, x1, y, y, RED_DEEP)
# white grunge scratches
for x, y in [(4, 4), (5, 4), (58, 4), (59, 5), (3, 54), (4, 54), (58, 56), (59, 57)]:
    p(x, y, WHITE)

# ---------------------------------------------------------------- TBOI title
FONT5 = {
    "T": ["#####", "..#..", "..#..", "..#..", "..#..", "..#..", "..#.."],
    "B": ["####.", "#...#", "#...#", "####.", "#...#", "#...#", "####."],
    "O": [".###.", "#...#", "#...#", "#...#", "#...#", "#...#", ".###."],
    "I": ["###", ".#.", ".#.", ".#.", ".#.", ".#.", "###"],
}
title = "TBOI"
tw = sum(len(FONT5[c][0]) for c in title) + 3 * 2
tx, ty = (GRID - tw) // 2, 1
cx = tx
for ch in title:
    g = FONT5[ch]
    text(cx, ty, ch, FONT5, RED, shadow=RED_DEEP)
    cx += len(g[0]) + 2
# dripping red paint under the title
for x, y0, y1 in [(tx + 1, 9, 12), (tx + 5, 9, 10), (tx + 10, 9, 13),
                  (tx + 14, 9, 10), (tx + 18, 9, 12), (tx + 23, 9, 10)]:
    for y in range(y0, y1 + 1):
        p(x, y, RED if y < y1 else RED_DK)
    p(x + 1, y1, RED_DEEP)

# ---------------------------------------------------------------- body/hoodie
# small ghost/hoodie torso under the big head
hoodie = [
    (44, 22, 41), (45, 20, 43), (46, 18, 45), (47, 17, 46), (48, 16, 47),
    (49, 16, 47), (50, 15, 48), (51, 15, 48), (52, 15, 48), (53, 15, 48),
    (54, 15, 48), (55, 15, 48), (56, 16, 47), (57, 17, 46), (58, 18, 45),
    (59, 19, 44), (60, 20, 43),
]
rows(hoodie, OUT)
rows([(y, x0 + 1, x1 - 1) for y, x0, x1 in hoodie if 45 <= y <= 59], CLOTH)
for x, y in [(18, 50), (19, 51), (20, 52), (45, 50), (44, 51), (43, 53),
             (23, 56), (24, 57), (39, 56), (40, 57), (32, 58), (33, 59)]:
    p(x, y, CLOTH_HI)
rect(24, 39, 45, 47, CLOTH_SH)
# tiny chain + red heart on the hoodie
for x, y in [(26, 47), (27, 48), (28, 48), (29, 48), (34, 48), (35, 48),
             (36, 48), (37, 47)]:
    p(x, y, WHITE)
for x, y in [(30, 49), (31, 49), (33, 49), (34, 49), (29, 50), (30, 50),
             (31, 50), (32, 50), (33, 50), (34, 50), (35, 50), (30, 51),
             (31, 51), (32, 51), (33, 51), (34, 51), (31, 52), (32, 52),
             (33, 52), (32, 53)]:
    p(x, y, RED)
# little skull-and-crossbones belt
rect(16, 47, 54, 56, CLOTH_SH)
for sx in range(18, 45, 8):
    rect(sx, sx + 3, 54, 57, WHITE)
    p(sx + 1, 55, CLOTH_SH); p(sx + 2, 55, CLOTH_SH)
    p(sx + 1, 56, CLOTH_SH); p(sx + 2, 56, CLOTH_SH)
    p(sx - 1, 57, WHITE); p(sx + 4, 57, WHITE)

# ---------------------------------------------------------------- Tainted Lost head
head_rows = [
    (10, 25, 38), (11, 22, 41), (12, 20, 43), (13, 18, 45), (14, 17, 46),
    (15, 16, 47), (16, 16, 47), (17, 15, 48), (18, 15, 48),
]
for y in range(19, 39):
    x0 = 15 if y % 8 not in (1, 2) else 14
    x1 = 48 if y % 8 not in (5, 6) else 49
    head_rows.append((y, x0, x1))
head_rows += [
    (39, 15, 48), (40, 16, 47), (41, 16, 47), (42, 17, 46), (43, 18, 45),
    (44, 20, 43), (45, 22, 41), (46, 24, 39),
]
rows(head_rows, OUT)
rows([(y, x0 + 1, x1 - 1) for y, x0, x1 in head_rows if 11 <= y <= 45], GREY)
# head shading + highlights
rect(41, 47, 14, 39, GREY_SH)
rect(16, 47, 40, 44, GREY_SH)
rect(17, 20, 13, 36, GREY_HI)
rect(21, 44, 11, 12, GREY_HI)
rect(26, 37, 40, 42, GREY_MID)
# ghostly cheek shadows
for x, y in [(17, 33), (18, 34), (19, 35), (44, 34), (45, 35), (46, 36),
             (23, 38), (24, 39), (38, 39), (39, 38)]:
    p(x, y, GREY_MID)

# ---- eyes: two large hollow dark sockets with tiny white glints
rect(20, 28, 23, 32, EYE)
rect(36, 44, 23, 32, EYE)
# rounded socket corners
for x in (20, 28):
    p(x, 23, GREY); p(x, 32, GREY)
for x in (36, 44):
    p(x, 23, GREY); p(x, 32, GREY)
# white glints / pupils
rect(22, 24, 25, 27, WHITE)
rect(38, 40, 25, 27, WHITE)
p(23, 26, GREY_DK); p(39, 26, GREY_DK)
# heavy sad upper lids
rect(19, 29, 22, 22, OUT)
rect(35, 45, 22, 22, OUT)
# under-eye bags
for x, y in [(20, 34), (21, 35), (22, 35), (23, 35), (24, 35), (25, 35),
             (26, 34), (36, 34), (37, 35), (38, 35), (39, 35), (40, 35),
             (41, 35), (42, 34)]:
    p(x, y, GREY_DK)

# sad eyebrows (inner ends high, outer ends low)
for x, y in [(17, 20), (18, 20), (19, 19), (20, 19), (21, 18), (22, 18),
             (23, 17), (24, 17), (25, 17), (26, 17)]:
    p(x, y, HAIR)
for x, y in [(37, 17), (38, 17), (39, 17), (40, 17), (41, 18), (42, 18),
             (43, 19), (44, 19), (45, 20), (46, 20)]:
    p(x, y, HAIR)

# small sad wavy mouth
for x, y in [(26, 40), (27, 40), (28, 39), (29, 39), (30, 38), (31, 38),
             (32, 37), (33, 37), (34, 38), (35, 38), (36, 39), (37, 39),
             (38, 40), (39, 40)]:
    p(x, y, OUT)
p(32, 39, OUT); p(33, 39, OUT); p(32, 40, OUT); p(33, 40, OUT)
# a small red emo tear under the left eye (ties the red palette)
for x, y in [(23, 33), (23, 34), (23, 35), (24, 35), (23, 36)]:
    p(x, y, BLUE_TEAR if y > 33 else RED_DK)
p(23, 34, RED)

# ---------------------------------------------------------------- emo hair
# shaggy top cap
rows([
    (6, 24, 27), (6, 36, 39), (7, 19, 42), (8, 16, 46), (9, 14, 49),
    (10, 12, 51), (11, 11, 52), (12, 11, 52), (13, 10, 52), (14, 10, 52),
    (15, 10, 52), (16, 10, 52), (17, 10, 52),
], HAIR)
# top spikes
for x0, x1, y0, y1 in [(21, 24, 4, 6), (29, 32, 3, 6), (38, 41, 4, 6),
                       (16, 18, 6, 8), (47, 49, 6, 8)]:
    rect(x0, x1, y0, y1, HAIR)

# left long side lock (spiky, frames the face, clears the left eye)
rows([
    (13, 9, 13), (14, 9, 14), (15, 9, 14), (16, 9, 14), (17, 9, 14),
    (18, 9, 14), (19, 9, 14), (20, 10, 14), (21, 10, 14), (22, 10, 14),
    (23, 10, 14), (24, 10, 14), (25, 11, 14), (26, 11, 14), (27, 11, 14),
    (28, 11, 15), (29, 11, 15), (30, 12, 15), (31, 12, 15), (32, 12, 15),
    (33, 12, 15), (34, 13, 16), (35, 13, 16), (36, 13, 16), (37, 14, 17),
    (38, 14, 17), (39, 14, 17), (40, 15, 18), (41, 15, 18), (42, 16, 19),
    (43, 17, 20), (44, 18, 21),
], HAIR)

# big swept emo fringe over the forehead (covers the viewer-right eye top)
rows([
    (10, 27, 51), (11, 26, 51), (12, 25, 51), (13, 26, 51), (14, 28, 51),
    (15, 30, 51), (16, 32, 51), (17, 34, 51), (18, 36, 50), (19, 38, 50),
    (20, 40, 50), (21, 42, 50), (22, 44, 49), (23, 46, 49), (24, 47, 49),
    (25, 47, 48), (26, 48, 48), (27, 48, 48), (28, 48, 48),
], HAIR)

# right long side lock, jagged down past the shoulder
rows([
    (13, 50, 54), (14, 50, 54), (15, 50, 55), (16, 50, 55), (17, 50, 55),
    (18, 49, 55), (19, 49, 55), (20, 49, 56), (21, 49, 56), (22, 48, 56),
    (23, 48, 56), (24, 48, 56), (25, 48, 55), (26, 48, 55), (27, 47, 55),
    (28, 47, 55), (29, 47, 54), (30, 47, 54), (31, 46, 54), (32, 46, 54),
    (33, 46, 53), (34, 46, 53), (35, 45, 53), (36, 45, 52), (37, 45, 52),
    (38, 45, 51), (39, 45, 51), (40, 45, 50), (41, 45, 50), (42, 45, 49),
    (43, 46, 48), (44, 47, 47),
], HAIR)

# thin emo strand across the left temple
rows([(18, 18, 20), (19, 20, 22), (20, 22, 23), (21, 23, 24), (22, 24, 24)], HAIR)

# hair highlights (cool streaks with a hint of blue)
for x, y in [(14, 8), (15, 9), (16, 10), (20, 7), (21, 8), (30, 5), (31, 6),
             (39, 6), (40, 7), (48, 9), (49, 11), (50, 14), (51, 17),
             (51, 21), (50, 25), (49, 29), (48, 33), (47, 37), (46, 41),
             (45, 44), (32, 10), (33, 12), (34, 14), (35, 16), (37, 18),
             (39, 20), (41, 22), (43, 24), (45, 27), (46, 30), (11, 20),
             (11, 25), (12, 30), (13, 35), (14, 39), (16, 42)]:
    p(x, y, HAIR_MID)
for x, y in [(15, 9), (21, 8), (31, 6), (40, 7), (49, 12), (50, 16),
             (51, 22), (49, 30), (47, 38), (45, 43), (33, 12), (35, 16),
             (39, 21), (43, 25), (11, 21), (12, 31), (14, 40)]:
    p(x, y, HAIR_HI)
# hair outline spikes
for x, y in [(23, 4), (32, 3), (41, 4), (51, 10), (53, 15), (56, 20),
             (57, 23), (56, 28), (55, 33), (53, 38), (51, 43), (48, 46),
             (10, 12), (8, 16), (9, 22), (10, 28), (11, 33)]:
    p(x, y, HAIR)

# ---------------------------------------------------------------- RECOMP text
FONT3 = {
    "R": ["##.", "#.#", "##.", "#.#", "#.#"],
    "E": ["###", "#..", "##.", "#..", "###"],
    "C": [".##", "#..", "#..", "#..", ".##"],
    "O": ["###", "#.#", "#.#", "#.#", "###"],
    "M": ["#.#", "###", "###", "#.#", "#.#"],
    "P": ["##.", "#.#", "##.", "#..", "#.."],
}
s = "RECOMP"
tw3 = sum(len(FONT3[c][0]) for c in s) + (len(s) - 1)
text((GRID - tw3) // 2, 58, s, FONT3, WHITE, shadow=RED_DEEP)

# ---------------------------------------------------------------- svg output
body = "".join(
    f'<rect x="{x}" y="{y}" width="1" height="1" fill="{c}"/>'
    for (x, y), c in sorted(pix.items())
)
svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 64 64" shape-rendering="crispEdges">
  {body}
</svg>
'''

docs_media = ROOT / "docs" / "media"
docs_media.mkdir(parents=True, exist_ok=True)
svg_path = docs_media / "icon.svg"
svg_path.write_text(svg, encoding="utf-8")

targets = [(docs_media / "icon.png", 512)]
for bucket, size in [("mdpi", 48), ("hdpi", 72), ("xhdpi", 96),
                     ("xxhdpi", 144), ("xxxhdpi", 192)]:
    d = ROOT / "android" / "res" / f"mipmap-{bucket}"
    d.mkdir(parents=True, exist_ok=True)
    targets.append((d / "ic_launcher.png", size))

for out, size in targets:
    subprocess.run(["rsvg-convert", "-w", str(size), "-h", str(size),
                    str(svg_path), "-o", str(out)], check=True)
    print(f"{out.relative_to(ROOT)}: {out.stat().st_size} bytes ({size}px)")
