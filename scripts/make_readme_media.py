#!/usr/bin/env python3
"""Generate README banner and animated gameplay preview from device screenshots.

Run from the repository root:
    python3 scripts/make_readme_media.py
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageEnhance, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
MEDIA = ROOT / "docs" / "media"
FONT_BOLD = "/usr/share/fonts/noto/NotoSans-Bold.ttf"
FONT_MONO = "/usr/share/fonts/liberation/LiberationMono-Bold.ttf"

INK = (0x1D, 0x15, 0x12)
CREAM = (0xD7, 0xC9, 0xA7)
RUST = (0xB0, 0x3A, 0x2E)
MUTED = (0x7D, 0x72, 0x63)


def font(path, size):
    try:
        return ImageFont.truetype(path, size)
    except OSError:
        return ImageFont.load_default()


def cover(image, size):
    """Resize and center-crop image to exactly fill size."""
    tw, th = size
    w, h = image.size
    scale = max(tw / w, th / h)
    nw, nh = max(tw, round(w * scale)), max(th, round(h * scale))
    resized = image.resize((nw, nh), Image.Resampling.LANCZOS)
    left = (nw - tw) // 2
    top = (nh - th) // 2
    return resized.crop((left, top, left + tw, top + th))


def make_banner():
    w, h = 1600, 440
    bg = Image.open(MEDIA / "screenshot-title.png").convert("RGB")
    bg = cover(bg, (w, h)).filter(ImageFilter.GaussianBlur(7))
    bg = ImageEnhance.Brightness(bg).enhance(0.32)
    bg = ImageEnhance.Color(bg).enhance(0.75)

    # Dark gradient overlay for legibility.
    overlay = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    od = ImageDraw.Draw(overlay)
    for x in range(w):
        alpha = int(105 + 120 * (x / w))
        od.line([(x, 0), (x, h)], fill=(INK[0], INK[1], INK[2], min(alpha, 230)))
    banner = Image.alpha_composite(bg.convert("RGBA"), overlay)

    draw = ImageDraw.Draw(banner)
    draw.rectangle([(0, 0), (w, 8)], fill=RUST)
    draw.rectangle([(0, h - 8), (w, h)], fill=RUST)

    icon = Image.open(MEDIA / "icon.png").convert("RGBA").resize((280, 280), Image.Resampling.LANCZOS)
    banner.alpha_composite(icon, (84, (h - 280) // 2))

    x = 420
    draw.text((x, 88), "TBOI RECOMP", font=font(FONT_BOLD, 104), fill=CREAM)
    draw.text((x + 4, 206), "Repentance+ recompiled for Android", font=font(FONT_BOLD, 38), fill=RUST)
    draw.text(
        (x + 4, 264),
        "Unofficial static-recomp port  ·  bring your own Steam copy  ·  arm64",
        font=font(FONT_MONO, 22),
        fill=MUTED,
    )

    chips = [("ANDROID ARM64", RUST), ("STEAM CLOUD SYNC", MUTED), ("GPL-3.0", MUTED)]
    cx = x + 4
    cy = 316
    for label, color in chips:
        f = font(FONT_MONO, 20)
        tw = draw.textbbox((0, 0), label, font=f)[2]
        draw.rounded_rectangle([(cx, cy), (cx + tw + 30, cy + 42)], radius=8, fill=color)
        draw.text((cx + 15, cy + 9), label, font=f, fill=CREAM)
        cx += tw + 44

    banner.convert("RGB").save(MEDIA / "banner.webp", "WEBP", quality=88, method=6)
    print("wrote", MEDIA / "banner.webp")


def make_gameplay():
    w, h = 1000, 455
    slides = [
        MEDIA / "screenshot-title.png",
        MEDIA / "screenshot-character.png",
        MEDIA / "screenshot-run.png",
    ]
    base = [cover(Image.open(p).convert("RGB"), (w, h)) for p in slides]

    frames = []
    per_slide = 10
    hold = 7  # frames per slide
    for idx, img in enumerate(base):
        # Gentle zoom-in for motion; keep integer sizes sane.
        for n in range(hold):
            zoom = 1.0 + 0.045 * (n / max(1, hold - 1))
            zw, zh = int(w * zoom), int(h * zoom)
            frame = img.resize((zw, zh), Image.Resampling.LANCZOS)
            left, top = (zw - w) // 2, (zh - h) // 2
            frames.append(frame.crop((left, top, left + w, top + h)))
        # Crossfade to the next slide.
        if idx + 1 < len(base):
            nxt = base[idx + 1]
            for n in range(1, 5):
                frames.append(Image.blend(img, nxt, n / 5.0))

    # Save animated WebP. A 100ms delay gives a ~5s loop.
    frames[0].save(
        MEDIA / "gameplay.webp",
        "WEBP",
        save_all=True,
        append_images=frames[1:],
        duration=100,
        loop=0,
        quality=78,
        method=5,
    )
    print("wrote", MEDIA / "gameplay.webp", f"({len(frames)} frames)")


if __name__ == "__main__":
    make_banner()
    make_gameplay()
