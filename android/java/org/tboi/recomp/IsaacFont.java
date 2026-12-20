package org.tboi.recomp;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * The game's own menu pixel font (Team Meat Font 16 Bold, BMFont v3 binary)
 * packaged under assets/teammeatfont16bold.{fnt,_0.png}.  Used for the
 * bottom-left port credit so it matches the menu text, the same way
 * the-browsing-of-isaac draws its own credit.
 */
final class IsaacFont {
    private static final String FNT = "teammeatfont16bold.fnt";
    private static final String PNG = "teammeatfont16bold_0.png";

    private static final class Glyph {
        int x, y, w, h;
        int xo, yo, xa;
    }

    private final Map<Integer, Glyph> glyphs = new HashMap<Integer, Glyph>();
    private final Map<Long, Integer> kern = new HashMap<Long, Integer>();
    private final Bitmap atlas;
    private final int lineHeight;
    private final Paint paint = new Paint();
    private final Rect src = new Rect();
    private final RectF dst = new RectF();

    private IsaacFont(Bitmap atlas, int lineHeight) {
        this.atlas = atlas;
        this.lineHeight = lineHeight;
        paint.setAntiAlias(false);
        paint.setFilterBitmap(false);
        paint.setDither(false);
    }

    static IsaacFont load(Context context) {
        try {
            byte[] fnt;
            InputStream in = context.getAssets().open(FNT);
            try {
                ByteArrayOutputStream bo = new ByteArrayOutputStream();
                byte[] buf = new byte[4096];
                int n;
                while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
                fnt = bo.toByteArray();
            } finally {
                in.close();
            }
            InputStream pi = context.getAssets().open(PNG);
            Bitmap atlas;
            try {
                atlas = BitmapFactory.decodeStream(pi);
            } finally {
                pi.close();
            }
            if (atlas == null) return null;

            IsaacFont font = new IsaacFont(atlas, 16);
            if (!font.parse(fnt)) return null;
            return font;
        } catch (Exception e) {
            return null;
        }
    }

    private static int u8(byte[] b, int p) { return b[p] & 0xff; }
    private static int u16(byte[] b, int p) {
        return (b[p] & 0xff) | ((b[p + 1] & 0xff) << 8);
    }
    private static int s16(byte[] b, int p) {
        return (short) u16(b, p);
    }
    private static long u32(byte[] b, int p) {
        return (long) (b[p] & 0xff)
                | ((long) (b[p + 1] & 0xff) << 8)
                | ((long) (b[p + 2] & 0xff) << 16)
                | ((long) (b[p + 3] & 0xff) << 24);
    }

    private boolean parse(byte[] b) {
        if (b.length < 4 || b[0] != 'B' || b[1] != 'M' || b[2] != 'F' || b[3] != 3) return false;
        int p = 4;
        int lh = 16;
        while (p + 5 <= b.length) {
            int type = u8(b, p);
            int size = (int) u32(b, p + 1);
            p += 5;
            if (size < 0 || p + size > b.length) return false;
            if (type == 2 && size >= 6) {
                lh = u16(b, p);
            } else if (type == 4) {
                int n = size / 20;
                for (int k = 0; k < n; k++) {
                    int q = p + k * 20;
                    Glyph g = new Glyph();
                    int id = (int) u32(b, q);
                    int x = u16(b, q + 4);
                    int y = u16(b, q + 6);
                    int w = u16(b, q + 8);
                    int h = u16(b, q + 10);
                    int xo = s16(b, q + 12);
                    int yo = s16(b, q + 14);
                    int xa = s16(b, q + 16);
                    g.x = x; g.y = y; g.w = w; g.h = h;
                    g.xo = xo; g.yo = yo; g.xa = xa;
                    glyphs.put(id, g);
                }
            } else if (type == 5) {
                int n = size / 10;
                for (int k = 0; k < n; k++) {
                    int q = p + k * 10;
                    long a = u32(b, q);
                    long c = u32(b, q + 4);
                    int amount = s16(b, q + 8);
                    kern.put((a << 32) | c, amount);
                }
            }
            p += size;
        }
        return !glyphs.isEmpty();
    }

    int lineHeight() { return lineHeight; }

    /** Width in font pixels (multiply by the caller's scale for screen px). */
    float measure(String text) {
        float w = 0f;
        int prev = -1;
        for (int i = 0; i < text.length(); i++) {
            int cp = text.charAt(i);
            Glyph g = glyphs.get(cp);
            if (g == null) { w += 6f; prev = -1; continue; }
            if (prev >= 0) {
                Integer k = kern.get(((long) prev << 32) | (long) cp);
                if (k != null) w += k;
            }
            w += g.xa;
            prev = cp;
        }
        return w;
    }

    /** Draw `text` with its top-left at (x, y) screen pixels, scaled by `scale`. */
    void draw(Canvas c, String text, float x, float y, float scale, int color) {
        paint.setColorFilter(new PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN));
        float cx = 0f;
        int prev = -1;
        for (int i = 0; i < text.length(); i++) {
            int cp = text.charAt(i);
            Glyph g = glyphs.get(cp);
            if (g == null) { cx += 6f; prev = -1; continue; }
            if (prev >= 0) {
                Integer k = kern.get(((long) prev << 32) | (long) cp);
                if (k != null) cx += k;
            }
            if (g.w > 0 && g.h > 0) {
                src.set(g.x, g.y, g.x + g.w, g.y + g.h);
                dst.set(x + (cx + g.xo) * scale,
                        y + g.yo * scale,
                        x + (cx + g.xo + g.w) * scale,
                        y + (g.yo + g.h) * scale);
                c.drawBitmap(atlas, src, dst, paint);
            }
            cx += g.xa;
            prev = cp;
        }
    }
}
