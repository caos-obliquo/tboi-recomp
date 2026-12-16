#include "isaec/engine/framebuffer.hpp"

#include <algorithm>
#include <cmath>
#include <limits>
#include <utility>

namespace isaec::engine {

namespace {

// Same limit as SdlRenderer: zero or non-finite scale becomes "no draw" rather
// than an enormous destination rectangle, and the magnitude is clamped without
// dropping a negative scale's sign.
constexpr f32 kMaxScale = 64.0f;

u8 to_byte(double value) noexcept {
    if (!(value > 0.0)) return 0;
    if (value >= 1.0) return 255;
    return static_cast<u8>(std::lround(value * 255.0));
}

}  // namespace

bool Framebuffer::resize(i32 width, i32 height) {
    if (width <= 0 || height <= 0) return false;

    const u64 pixels = static_cast<u64>(width) * static_cast<u64>(height);
    const u64 bytes = pixels * 4u;
    if (bytes > static_cast<u64>(std::numeric_limits<usize>::max())) return false;

    std::vector<u8> replacement(static_cast<usize>(bytes), 0);
    pixels_ = std::move(replacement);
    width_ = width;
    height_ = height;
    return true;
}

void Framebuffer::reset() noexcept {
    width_ = 0;
    height_ = 0;
    pixels_.clear();
}

void Framebuffer::clear(u8 red, u8 green, u8 blue, u8 alpha) noexcept {
    for (usize i = 0; i + 3 < pixels_.size(); i += 4) {
        pixels_[i + 0] = red;
        pixels_[i + 1] = green;
        pixels_[i + 2] = blue;
        pixels_[i + 3] = alpha;
    }
}

void Framebuffer::composite(const RgbaView& source, const DrawCall& call) noexcept {
    if (source.pixels == nullptr || source.width <= 0 || source.height <= 0) return;
    if (width_ <= 0 || height_ <= 0 || pixels_.empty()) return;

    // Resolve the source rect. An empty rect means the whole image; otherwise
    // clip it to the image in i64 so a large negative origin cannot overflow.
    // The original origin is kept: the pivot is relative to the rect, so the
    // sampled texel is origin + pivot + local offset, not clipped_origin + that.
    i64 origin_x = call.src.x;
    i64 origin_y = call.src.y;
    i64 x0 = origin_x;
    i64 y0 = origin_y;
    i64 x1 = x0 + call.src.w;
    i64 y1 = y0 + call.src.h;
    if (call.src.w <= 0 || call.src.h <= 0) {
        origin_x = 0;
        origin_y = 0;
        x0 = 0;
        y0 = 0;
        x1 = source.width;
        y1 = source.height;
    }
    x0 = std::max<i64>(x0, 0);
    y0 = std::max<i64>(y0, 0);
    x1 = std::min<i64>(x1, source.width);
    y1 = std::min<i64>(y1, source.height);
    if (x1 <= x0 || y1 <= y0) return;

    // A negative scale mirrors the sprite about the pivot; zero or non-finite
    // still draws nothing. The magnitude is clamped while keeping the sign, so
    // the inverse map below (which divides by the signed scale) stays exact.
    f32 scale_x = call.scale_x;
    f32 scale_y = call.scale_y;
    if (!std::isfinite(scale_x) || !std::isfinite(scale_y) || scale_x == 0.0f ||
        scale_y == 0.0f) {
        return;
    }
    scale_x = std::copysign(std::min(std::fabs(scale_x), kMaxScale), scale_x);
    scale_y = std::copysign(std::min(std::fabs(scale_y), kMaxScale), scale_y);

    if (!std::isfinite(call.x) || !std::isfinite(call.y) ||
        !std::isfinite(call.pivot_x) || !std::isfinite(call.pivot_y) ||
        !std::isfinite(call.rotation)) {
        return;
    }

    f32 alpha = call.alpha;
    if (call.blend != BlendMode::multiply) {
        if (!(alpha > 0.0f)) return;
        alpha = std::min(alpha, 1.0f);
    }

    const double radians = static_cast<double>(call.rotation) * (PI / 180.0);
    const double cosine = std::cos(radians);
    const double sine = std::sin(radians);

    // Destination-space offsets of the visible source rect's corners from the
    // pivot, before rotation. The pivot is relative to the source rect, so the
    // local offsets are taken from its origin. The rotation is clockwise on
    // screen, which is this matrix in a y-down coordinate system.
    const double u0 =
        (static_cast<double>(x0 - origin_x) - call.pivot_x) * scale_x;
    const double u1 =
        (static_cast<double>(x1 - origin_x) - call.pivot_x) * scale_x;
    const double v0 =
        (static_cast<double>(y0 - origin_y) - call.pivot_y) * scale_y;
    const double v1 =
        (static_cast<double>(y1 - origin_y) - call.pivot_y) * scale_y;

    auto map_x = [&](double u, double v) {
        return static_cast<double>(call.x) + u * cosine - v * sine;
    };
    auto map_y = [&](double u, double v) {
        return static_cast<double>(call.y) + u * sine + v * cosine;
    };

    const double corner_x[4] = {map_x(u0, v0), map_x(u1, v0), map_x(u0, v1), map_x(u1, v1)};
    const double corner_y[4] = {map_y(u0, v0), map_y(u1, v0), map_y(u0, v1), map_y(u1, v1)};
    double min_x = corner_x[0];
    double max_x = corner_x[0];
    double min_y = corner_y[0];
    double max_y = corner_y[0];
    for (int i = 1; i < 4; ++i) {
        min_x = std::min(min_x, corner_x[i]);
        max_x = std::max(max_x, corner_x[i]);
        min_y = std::min(min_y, corner_y[i]);
        max_y = std::max(max_y, corner_y[i]);
    }

    // Reject before casting: a huge coordinate or a rotation that produced a
    // non-finite bound must not reach an integer conversion.
    if (!(max_x >= 0.0) || !(max_y >= 0.0) || !(min_x < width_) || !(min_y < height_)) return;

    const i32 first_x = static_cast<i32>(std::floor(std::max(min_x, 0.0)));
    const i32 last_x = static_cast<i32>(std::ceil(std::min(max_x, static_cast<double>(width_))));
    const i32 first_y = static_cast<i32>(std::floor(std::max(min_y, 0.0)));
    const i32 last_y = static_cast<i32>(std::ceil(std::min(max_y, static_cast<double>(height_))));

    for (i32 py = first_y; py < last_y; ++py) {
        for (i32 px = first_x; px < last_x; ++px) {
            // Inverse map the pixel centre. With a y-down axis, the inverse of
            // the clockwise matrix above is the transpose.
            const double dx = (static_cast<double>(px) + 0.5) - call.x;
            const double dy = (static_cast<double>(py) + 0.5) - call.y;
            const double u = dx * cosine + dy * sine;
            const double v = -dx * sine + dy * cosine;
            const double tx = static_cast<double>(origin_x) + call.pivot_x + u / scale_x;
            const double ty = static_cast<double>(origin_y) + call.pivot_y + v / scale_y;
            if (!(tx >= x0) || !(tx < x1) || !(ty >= y0) || !(ty < y1)) continue;

            const i32 ix = static_cast<i32>(std::floor(tx));
            const i32 iy = static_cast<i32>(std::floor(ty));
            const u8* source_pixel =
                source.pixels + (static_cast<usize>(iy) * static_cast<usize>(source.width) +
                                 static_cast<usize>(ix)) * 4u;

            const double source_alpha = static_cast<double>(alpha) * (source_pixel[3] / 255.0);

            u8* destination =
                pixels_.data() + (static_cast<usize>(py) * static_cast<usize>(width_) +
                                  static_cast<usize>(px)) * 4u;

            const double red = (source_pixel[0] / 255.0) * (call.red / 255.0);
            const double green = (source_pixel[1] / 255.0) * (call.green / 255.0);
            const double blue = (source_pixel[2] / 255.0) * (call.blue / 255.0);

            if (call.blend == BlendMode::multiply) {
                // Surface multiply, identical to SDL_BLENDMODE_MOD: source alpha
                // and the call's alpha are intentionally not consulted, and the
                // destination alpha is left as it was.
                destination[0] = to_byte(red * (destination[0] / 255.0));
                destination[1] = to_byte(green * (destination[1] / 255.0));
                destination[2] = to_byte(blue * (destination[2] / 255.0));
                continue;
            }

            if (!(source_alpha > 0.0)) continue;

            const double destination_alpha = destination[3] / 255.0;

            if (call.blend == BlendMode::additive) {
                // Added light, clamped; alpha accumulates the same way.
                destination[0] = to_byte(std::min(1.0, red * source_alpha + destination[0] / 255.0));
                destination[1] =
                    to_byte(std::min(1.0, green * source_alpha + destination[1] / 255.0));
                destination[2] =
                    to_byte(std::min(1.0, blue * source_alpha + destination[2] / 255.0));
                destination[3] = to_byte(std::min(1.0, source_alpha + destination_alpha));
                continue;
            }

            const double inverse_source_alpha = 1.0 - source_alpha;
            const double out_alpha = source_alpha + destination_alpha * inverse_source_alpha;
            if (!(out_alpha > 0.0)) continue;

            const double dest_weight = destination_alpha * inverse_source_alpha;

            destination[0] = to_byte((red * source_alpha + (destination[0] / 255.0) * dest_weight) /
                                     out_alpha);
            destination[1] = to_byte((green * source_alpha + (destination[1] / 255.0) * dest_weight) /
                                     out_alpha);
            destination[2] = to_byte((blue * source_alpha + (destination[2] / 255.0) * dest_weight) /
                                     out_alpha);
            destination[3] = to_byte(out_alpha);
        }
    }
}

}  // namespace isaec::engine
