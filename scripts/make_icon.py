#!/usr/bin/env python3
"""Build the TBOI Recomp app/repo icon.

The icon uses the exact Tainted Lost sprite from the user's reference
screenshot (logs/ref-tlost.png, saved as scripts/icon_assets/ref-tlost.png)
over the same brown-room pixels, with the emo SpongeBob hair silhouette cut
from the emo reference and cleaned of its face outlines. A bottom band
carries the project name.

Inputs are stored under scripts/icon_assets/ so the icon is reproducible:
  ref-tlost.png      exact 3 px/texel reference screenshot (637x358)
  tlost-char.png     exact 30x33 Tainted Lost sprite extracted from it
  emo-hair-mask.png  emo-sponge hair silhouette (alpha) cut from reference

Outputs:
  docs/media/icon.png (512x512)
  docs/media/icon.svg (SVG wrapper embedding the 512px PNG)
  android/res/mipmap-{m,h,xh,xxh,xxxh}dpi/ic_launcher.png
"""
from __future__ import annotations

import base64
import io
import os
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "scripts" / "icon_assets"

# The screenshot is a 3x-scaled game frame; rebuild its texel grid.
shot = Image.open(ASSETS / "ref-tlost.png").convert("RGB")
W, H = shot.size
gw, gh = W // 3, H // 3
grid = Image.new("RGB", (gw, gh))
for gy in range(gh):
    for gx in range(gw):
        grid.putpixel((gx, gy), shot.getpixel((gx * 3 + 1, gy * 3 + 1)))

char = Image.open(ASSETS / "tlost-char.png").convert("RGBA")
hair_raw = Image.open(ASSETS / "emo-hair-mask.png").convert("RGBA")
hair_raw = hair_raw.crop(hair_raw.getbbox())

# Morphological opening strips the thin SpongeBob face-outline strokes that are
# connected to the hair mask, leaving the solid emo hair silhouette.
_alpha = (
    hair_raw.getchannel("A")
    .filter(ImageFilter.MinFilter(7))
    .filter(ImageFilter.MaxFilter(7))
)
hair = Image.new("RGBA", hair_raw.size, (0, 0, 0, 255))
hair.putalpha(_alpha)

S = 512
CROP = 40
CX, CY = 86 + char.width // 2, 43 + char.height // 2
X0, Y0 = CX - CROP // 2, CY - CROP // 2
BG = grid.crop((X0, Y0, X0 + CROP, Y0 + CROP)).resize((S, S), Image.Resampling.NEAREST)

FONT_CANDIDATES = (
    "/usr/share/fonts/noto/NotoSans-Bold.ttf",
    "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Bold.ttf",
    "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
)


def _font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    for path in FONT_CANDIDATES:
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def build() -> Image.Image:
    im = BG.copy().convert("RGBA")
    cell = S / CROP

    # Exact Tainted Lost sprite at its original grid position, nearest-neighbor.
    cpos = ((86 - X0) * cell, (43 - Y0) * cell)
    cw, ch = char.width * cell, char.height * cell
    cimg = char.resize((round(cw), round(ch)), Image.Resampling.NEAREST)
    im.alpha_composite(cimg, (round(cpos[0]), round(cpos[1])))

    # Emo hair: width 36 grid cells, top 8 cells above the sprite top.
    # Tuned down from 45/13 so the hair frames the face without dominating it.
    hair_w_cells = 36
    hair_top_cells = 8
    hw = hair_w_cells * cell
    hh = hw * hair.height / hair.width
    himg = hair.resize((round(hw), round(hh)), Image.Resampling.LANCZOS)
    hx = round(cpos[0] + (char.width * cell - hw) / 2)
    hy = round(cpos[1] - hair_top_cells * cell)
    im.alpha_composite(himg, (hx, hy))

    # Bottom label band.
    d = ImageDraw.Draw(im)
    d.rectangle((0, S - 84, S, S), fill=(8, 6, 8, 240))
    d.rectangle((0, S - 90, S, S - 84), fill=(170, 22, 22, 255))
    font = _font(44)
    txt = "TBOI RECOMP"
    bb = d.textbbox((0, 0), txt, font=font)
    tw = bb[2] - bb[0]
    d.text(((S - tw) / 2 - bb[0] + 3, S - 68 + 3 - bb[1]), txt, font=font, fill=(0, 0, 0, 255))
    d.text(((S - tw) / 2 - bb[0], S - 68 - bb[1]), txt, font=font, fill=(255, 255, 255, 255))
    return im.convert("RGB")


def main() -> None:
    icon = build()

    docs_media = ROOT / "docs" / "media"
    docs_media.mkdir(parents=True, exist_ok=True)
    png_path = docs_media / "icon.png"
    icon.save(png_path, "PNG", optimize=True)

    buf = io.BytesIO()
    icon.save(buf, format="PNG", optimize=True)
    b64 = base64.b64encode(buf.getvalue()).decode("ascii")
    (docs_media / "icon.svg").write_text(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{S}" height="{S}" viewBox="0 0 {S} {S}">\n'
        f'  <image width="{S}" height="{S}" href="data:image/png;base64,{b64}"/>\n'
        "</svg>\n",
        encoding="ascii",
    )

    sizes = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
    for density, size in sizes.items():
        out = ROOT / "android" / "res" / f"mipmap-{density}" / "ic_launcher.png"
        out.parent.mkdir(parents=True, exist_ok=True)
        icon.resize((size, size), Image.Resampling.LANCZOS).save(out, "PNG", optimize=True)

    print(f"wrote {png_path} ({icon.width}x{icon.height}), icon.svg, and mipmaps")


if __name__ == "__main__":
    main()
