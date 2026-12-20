#!/usr/bin/env python3
"""Generate the emo-hair Isaac project/app icon (pixel art) at every size.

Source of truth is the 32x32 pixel grid below, rendered to SVG and rasterised
with rsvg-convert to:
  docs/media/icon.svg, docs/media/icon.png (512px)
  android/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher.png (48..192px)

Run from anywhere: python3 scripts/make_icon.py
"""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent.parent
S = 16  # SVG units per pixel -> 512x512 viewBox


def run(pixels, color):
    """pixels: list of (x0, x1, y); inclusive horizontal runs."""
    return [(x0, x1, y, color) for x0, x1, y in pixels]


# Palette
BG0 = "#120e18"
BG1 = "#2a1d38"
HAIR = "#15111b"
HAIR_HI = "#31263d"
HAIR_EDGE = "#0a0810"
FACE = "#e8d9cf"
FACE_HI = "#f6ece3"
FACE_SH = "#cbb6aa"
FACE_EDGE = "#43303b"
EYE = "#110d15"
EYE_HI = "#f4f4f4"
MOUTH = "#3b2936"
BLUSH = "#d9a7a7"
TEAR = "#c54b5c"
TEAR_DK = "#9b2f40"
SPARK = "#6d5a86"
SPARK_DK = "#3b2c4e"

rects = []

# background + halo + sparkles
rects += [
    (0, 31, 0, 31, "url(#bg)"),
    (3, 5, 4, 5, SPARK_DK), (27, 28, 6, 7, SPARK_DK), (2, 4, 25, 26, SPARK_DK),
    (26, 28, 24, 25, SPARK_DK), (14, 17, 1, 2, SPARK_DK),
    (5, 5, 6, 6, SPARK), (27, 27, 8, 8, SPARK), (4, 4, 26, 26, SPARK),
    (27, 27, 26, 26, SPARK),
]

# hair silhouette (behind the face)
for y0, y1, x0, x1 in [
    (4, 4, 12, 19), (5, 5, 10, 21), (6, 6, 8, 23), (7, 7, 7, 24),
    (8, 8, 6, 25), (9, 9, 5, 26), (10, 15, 4, 27),
]:
    rects.append((x0, x1, y0, y1, HAIR))
# side locks
for x0, x1, y0, y1 in [(4, 6, 16, 16), (25, 27, 16, 16), (4, 5, 17, 20),
                        (26, 27, 17, 20), (5, 5, 21, 22), (26, 26, 21, 22)]:
    rects.append((x0, x1, y0, y1, HAIR))

# face oval (over the hair mass)
for y0, x0, x1 in [
    (11, 13, 18), (12, 10, 21), (13, 9, 22), (14, 8, 23), (15, 8, 23),
    (16, 7, 24), (17, 7, 24), (18, 7, 24), (19, 7, 24), (20, 8, 23),
    (21, 8, 23), (22, 9, 22), (23, 10, 21),
]:
    rects.append((x0, x1, y0, y0, FACE))
# chin outline + shadow side
rects += [
    (11, 20, 24, 24, FACE_EDGE), (13, 18, 25, 25, FACE_EDGE),
    (22, 22, 17, 21, FACE_SH), (23, 24, 16, 19, FACE_SH), (21, 23, 22, 22, FACE_SH),
    (10, 12, 23, 23, FACE_SH),
]
# top-left highlight
rects += [(8, 11, 14, 15, FACE_HI), (8, 9, 16, 16, FACE_HI), (12, 15, 13, 13, FACE_HI)]

# emo fringe over forehead (asymmetric sweep, covers the left eye top)
for y0, x0, x1 in [
    (11, 8, 24), (12, 8, 14), (12, 17, 25), (13, 8, 13), (13, 19, 25),
    (14, 9, 12), (14, 21, 24), (15, 10, 11), (15, 22, 23),
    (16, 10, 11), (17, 10, 10), (18, 9, 9),
]:
    rects.append((x0, x1, y0, y0, HAIR))
# hair edge + highlight strands
rects += [
    (8, 9, 11, 11, HAIR_HI), (10, 11, 10, 10, HAIR_HI), (8, 8, 9, 9, HAIR_HI),
    (10, 11, 13, 13, HAIR_HI), (20, 21, 12, 12, HAIR_HI), (23, 24, 13, 13, HAIR_HI),
    (18, 21, 13, 13, HAIR_EDGE),
]

# eyes (right eye clear, left eye partly under the fringe)
rects += [
    (19, 21, 16, 18, EYE), (19, 19, 16, 16, EYE_HI),
    (10, 12, 17, 18, EYE), (11, 12, 16, 16, EYE), (11, 11, 17, 17, EYE_HI),
    # eyeliner lashes
    (18, 22, 15, 15, HAIR), (9, 9, 16, 17, HAIR), (13, 13, 16, 17, HAIR),
]
# blush + tear + mouth (small sad frown)
rects += [
    (8, 9, 19, 19, BLUSH), (21, 22, 19, 19, BLUSH),
    (11, 11, 19, 19, TEAR), (11, 11, 20, 20, TEAR_DK),
    (15, 16, 20, 20, MOUTH), (14, 14, 21, 21, MOUTH), (17, 17, 21, 21, MOUTH),
]

# SVG
body = "".join(
    f'<rect x="{x0}" y="{y0}" width="{x1-x0+1}" height="{y1-y0+1}" fill="{c}"/>'
    for x0, x1, y0, y1, c in rects
)
svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 32 32" shape-rendering="crispEdges">
  <defs>
    <radialGradient id="bg" cx="50%" cy="44%" r="70%">
      <stop offset="0%" stop-color="{BG1}"/>
      <stop offset="100%" stop-color="{BG0}"/>
    </radialGradient>
  </defs>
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
