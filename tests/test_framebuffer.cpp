// Framebuffer tests: clear, defined blend order, tint, alpha, nearest scale,
// pivot placement, clockwise rotation, clipping and rejection of corrupt
// transforms. Every source image is built in memory, so no game bytes and no
// graphics backend are involved (#139).

#include "isaec/engine/framebuffer.hpp"

#include <cmath>
#include <limits>
#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

struct Image {
    i32 width = 0;
    i32 height = 0;
    std::vector<u8> pixels;
};

Image solid(i32 width, i32 height, u8 red, u8 green, u8 blue, u8 alpha = 255) {
    Image image;
    image.width = width;
    image.height = height;
    image.pixels.resize(static_cast<usize>(width) * static_cast<usize>(height) * 4u);
    for (usize i = 0; i < image.pixels.size(); i += 4) {
        image.pixels[i + 0] = red;
        image.pixels[i + 1] = green;
        image.pixels[i + 2] = blue;
        image.pixels[i + 3] = alpha;
    }
    return image;
}

RgbaView view(const Image& image) {
    return {image.pixels.data(), image.width, image.height};
}

const u8* pixel(const Framebuffer& framebuffer, i32 x, i32 y) {
    return framebuffer.data() +
           (static_cast<usize>(y) * static_cast<usize>(framebuffer.width()) +
            static_cast<usize>(x)) * 4u;
}

bool near(u8 actual, u8 expected) {
    return std::abs(static_cast<int>(actual) - static_cast<int>(expected)) <= 1;
}

bool is_color(const Framebuffer& framebuffer, i32 x, i32 y, u8 red, u8 green, u8 blue,
              u8 alpha = 255) {
    const u8* p = pixel(framebuffer, x, y);
    return near(p[0], red) && near(p[1], green) && near(p[2], blue) && near(p[3], alpha);
}

bool is_black(const Framebuffer& framebuffer, i32 x, i32 y) {
    return is_color(framebuffer, x, y, 0, 0, 0, 255);
}

}  // namespace

ISAEC_TEST(framebuffer_clear_fills_every_pixel) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(3, 2));
    CHECK(framebuffer.width() == 3);
    CHECK(framebuffer.height() == 2);
    CHECK(framebuffer.byte_count() == 3u * 2u * 4u);

    framebuffer.clear(10, 20, 30, 40);
    for (i32 y = 0; y < 2; ++y) {
        for (i32 x = 0; x < 3; ++x) {
            CHECK(is_color(framebuffer, x, y, 10, 20, 30, 40));
        }
    }
}

ISAEC_TEST(framebuffer_resize_rejects_bad_sizes_and_reset_empties) {
    Framebuffer framebuffer;
    CHECK(!framebuffer.resize(0, 4));
    CHECK(!framebuffer.resize(4, 0));
    CHECK(!framebuffer.resize(-1, 4));
    CHECK(framebuffer.byte_count() == 0);

    REQUIRE(framebuffer.resize(2, 2));
    framebuffer.clear(1, 2, 3, 255);
    CHECK(!framebuffer.resize(0, 9));
    // A rejected resize leaves the existing target usable rather than partially
    // reallocating it.
    CHECK(framebuffer.width() == 2);
    CHECK(is_color(framebuffer, 1, 1, 1, 2, 3, 255));

    framebuffer.reset();
    CHECK(framebuffer.width() == 0);
    CHECK(framebuffer.height() == 0);
    CHECK(framebuffer.byte_count() == 0);
}

ISAEC_TEST(framebuffer_later_call_covers_earlier_call) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(2, 2));
    framebuffer.clear(0, 0, 0, 255);

    const Image red = solid(2, 2, 255, 0, 0);
    const Image blue = solid(2, 2, 0, 0, 255);
    DrawCall call;
    framebuffer.composite(view(red), call);
    framebuffer.composite(view(blue), call);

    CHECK(is_color(framebuffer, 0, 0, 0, 0, 255));
    CHECK(is_color(framebuffer, 1, 1, 0, 0, 255));
}

ISAEC_TEST(framebuffer_tint_multiplies_channels) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 0, 0, 255);

    const Image white = solid(1, 1, 255, 255, 255);
    DrawCall call;
    call.red = 128;
    call.green = 255;
    call.blue = 0;
    framebuffer.composite(view(white), call);

    CHECK(is_color(framebuffer, 0, 0, 128, 255, 0));
}

ISAEC_TEST(framebuffer_alpha_blends_source_over) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 0, 0, 255);

    const Image white = solid(1, 1, 255, 255, 255);
    DrawCall call;
    call.alpha = 0.5f;
    framebuffer.composite(view(white), call);

    // Half of white over opaque black is mid grey, still opaque.
    CHECK(is_color(framebuffer, 0, 0, 128, 128, 128, 255));
}

ISAEC_TEST(framebuffer_transparent_call_leaves_pixels_untouched) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 200, 0, 255);

    const Image white = solid(1, 1, 255, 255, 255);
    DrawCall call;
    call.alpha = 0.0f;
    framebuffer.composite(view(white), call);
    CHECK(is_color(framebuffer, 0, 0, 0, 200, 0, 255));

    const Image invisible = solid(1, 1, 255, 255, 255, 0);
    DrawCall opaque;
    framebuffer.composite(view(invisible), opaque);
    CHECK(is_color(framebuffer, 0, 0, 0, 200, 0, 255));
}

ISAEC_TEST(framebuffer_nearest_scale_expands_texels) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(5, 5));
    framebuffer.clear(0, 0, 0, 255);

    const Image red = solid(1, 1, 255, 0, 0);
    DrawCall call;
    call.x = 1.0f;
    call.y = 1.0f;
    call.scale_x = 2.0f;
    call.scale_y = 2.0f;
    framebuffer.composite(view(red), call);

    CHECK(is_color(framebuffer, 1, 1, 255, 0, 0));
    CHECK(is_color(framebuffer, 2, 1, 255, 0, 0));
    CHECK(is_color(framebuffer, 1, 2, 255, 0, 0));
    CHECK(is_color(framebuffer, 2, 2, 255, 0, 0));
    CHECK(is_black(framebuffer, 0, 0));
    CHECK(is_black(framebuffer, 3, 2));
}

ISAEC_TEST(framebuffer_pivot_lands_on_destination_point) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(6, 6));
    framebuffer.clear(0, 0, 0, 255);

    const Image green = solid(4, 4, 0, 255, 0);
    DrawCall call;
    call.x = 3.0f;
    call.y = 3.0f;
    call.pivot_x = 2.0f;
    call.pivot_y = 2.0f;
    framebuffer.composite(view(green), call);

    // A 2,2 pivot on a 4x4 image places the top-left at x-2,y-2; the pivot
    // texel itself lands at (3,3).
    CHECK(is_color(framebuffer, 1, 1, 0, 255, 0));
    CHECK(is_color(framebuffer, 3, 3, 0, 255, 0));
    CHECK(is_color(framebuffer, 4, 4, 0, 255, 0));
    CHECK(is_black(framebuffer, 0, 0));
    CHECK(is_black(framebuffer, 5, 5));
}

ISAEC_TEST(framebuffer_rotation_is_clockwise_around_the_pivot) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(12, 12));
    framebuffer.clear(0, 0, 0, 255);

    // Two texels side by side: red then blue. With the pivot on the right edge
    // and a 90 degree clockwise turn, red should end above blue.
    Image stripe = solid(2, 1, 255, 0, 0);
    stripe.pixels[4] = 0;
    stripe.pixels[5] = 0;
    stripe.pixels[6] = 255;
    DrawCall call;
    call.x = 10.0f;
    call.y = 10.0f;
    call.pivot_x = 1.0f;
    call.pivot_y = 0.0f;
    call.rotation = 90.0f;
    framebuffer.composite(view(stripe), call);

    CHECK(is_color(framebuffer, 9, 9, 255, 0, 0));
    CHECK(is_color(framebuffer, 9, 10, 0, 0, 255));
    CHECK(is_black(framebuffer, 10, 9));
    CHECK(is_black(framebuffer, 8, 9));
}

ISAEC_TEST(framebuffer_clips_every_edge) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(4, 4));
    framebuffer.clear(0, 0, 0, 255);

    const Image magenta = solid(4, 4, 255, 0, 255);
    DrawCall top_left;
    top_left.x = -2.0f;
    top_left.y = -2.0f;
    framebuffer.composite(view(magenta), top_left);
    CHECK(is_color(framebuffer, 0, 0, 255, 0, 255));
    CHECK(is_color(framebuffer, 1, 1, 255, 0, 255));
    CHECK(is_black(framebuffer, 2, 0));

    framebuffer.clear(0, 0, 0, 255);
    DrawCall bottom_right;
    bottom_right.x = 3.0f;
    bottom_right.y = 3.0f;
    framebuffer.composite(view(magenta), bottom_right);
    CHECK(is_color(framebuffer, 3, 3, 255, 0, 255));
    CHECK(is_black(framebuffer, 2, 3));
}

ISAEC_TEST(framebuffer_source_rect_selects_texels) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 0, 0, 255);

    Image stripe = solid(2, 1, 255, 0, 0);
    stripe.pixels[4] = 0;
    stripe.pixels[5] = 0;
    stripe.pixels[6] = 255;
    DrawCall call;
    call.src = {1, 0, 1, 1};
    framebuffer.composite(view(stripe), call);

    CHECK(is_color(framebuffer, 0, 0, 0, 0, 255));
}

ISAEC_TEST(framebuffer_rejects_corrupt_transforms_without_writing) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(3, 3));
    framebuffer.clear(7, 7, 7, 255);

    const Image white = solid(3, 3, 255, 255, 255);
    for (int variant = 0; variant < 5; ++variant) {
        DrawCall call;
        if (variant == 0) call.scale_x = 0.0f;
        if (variant == 1) call.scale_y = std::nanf("");
        if (variant == 2) call.rotation = std::nanf("");
        if (variant == 3) call.x = std::nanf("");
        if (variant == 4) call.alpha = std::nanf("");
        framebuffer.composite(view(white), call);
        CHECK(is_color(framebuffer, 1, 1, 7, 7, 7, 255));
    }

    // A huge scale is clamped, not multiplied through: the draw stays bounded.
    DrawCall huge;
    huge.scale_x = 1.0e30f;
    huge.scale_y = 1.0e30f;
    framebuffer.composite(view(white), huge);
    CHECK(is_color(framebuffer, 0, 0, 255, 255, 255));
    CHECK(is_color(framebuffer, 2, 2, 255, 255, 255));
}

ISAEC_TEST(framebuffer_additive_accumulates_light_and_clamps) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 0, 255, 255);

    const Image red = solid(1, 1, 255, 0, 0);
    DrawCall call;
    call.blend = BlendMode::additive;
    framebuffer.composite(view(red), call);
    CHECK(is_color(framebuffer, 0, 0, 255, 0, 255));

    // A second additive pass would reach 510 red; it must clamp at 255.
    framebuffer.composite(view(red), call);
    CHECK(is_color(framebuffer, 0, 0, 255, 0, 255));
}

ISAEC_TEST(framebuffer_additive_scales_by_source_alpha) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(0, 0, 0, 255);

    const Image white = solid(1, 1, 255, 255, 255);
    DrawCall call;
    call.blend = BlendMode::additive;
    call.alpha = 0.5f;
    framebuffer.composite(view(white), call);

    CHECK(is_color(framebuffer, 0, 0, 128, 128, 128, 255));
}

ISAEC_TEST(framebuffer_multiply_darkens_and_keeps_destination_alpha) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(200, 100, 50, 255);

    const Image half = solid(1, 1, 128, 128, 128);
    DrawCall call;
    call.blend = BlendMode::multiply;
    framebuffer.composite(view(half), call);

    // 200 * 128 / 255 = 100.4, 100 -> 50.2, 50 -> 25.1; alpha untouched.
    CHECK(is_color(framebuffer, 0, 0, 100, 50, 25, 255));
}

ISAEC_TEST(framebuffer_multiply_ignores_source_and_call_alpha) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(1, 1));
    framebuffer.clear(200, 100, 50, 200);

    // A fully transparent texel and a zero call alpha still multiply: this is
    // SDL_BLENDMODE_MOD semantics, not alpha-weighted darkening, and pinning it
    // keeps the backend and this compositor from drifting apart.
    const Image invisible_half = solid(1, 1, 128, 128, 128, 0);
    DrawCall call;
    call.blend = BlendMode::multiply;
    call.alpha = 0.0f;
    framebuffer.composite(view(invisible_half), call);

    CHECK(is_color(framebuffer, 0, 0, 100, 50, 25, 200));
}

ISAEC_TEST(framebuffer_negative_scale_mirrors_about_pivot) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(6, 4));
    framebuffer.clear(0, 0, 0, 255);

    // Asymmetric 2x2 sprite: red green / blue white. A unique colour at each
    // corner makes every flip detectable.
    Image sprite = solid(2, 2, 255, 0, 0);
    sprite.pixels[4] = 0;
    sprite.pixels[5] = 255;
    sprite.pixels[6] = 0;
    sprite.pixels[8] = 0;
    sprite.pixels[9] = 0;
    sprite.pixels[10] = 255;
    sprite.pixels[12] = 255;
    sprite.pixels[13] = 255;
    sprite.pixels[14] = 255;

    DrawCall call;
    call.x = 4.0f;
    call.y = 2.0f;
    call.pivot_x = 1.0f;
    call.pivot_y = 0.0f;
    framebuffer.composite(view(sprite), call);

    // Unflipped: dest left = x - pivot_x = 3, top = 2.
    CHECK(is_color(framebuffer, 3, 2, 255, 0, 0));
    CHECK(is_color(framebuffer, 4, 2, 0, 255, 0));
    CHECK(is_color(framebuffer, 3, 3, 0, 0, 255));
    CHECK(is_color(framebuffer, 4, 3, 255, 255, 255));

    framebuffer.clear(0, 0, 0, 255);
    call.scale_x = -1.0f;
    framebuffer.composite(view(sprite), call);

    // The mirrored draw stays at the same destination rect around the pivot
    // and swaps the columns, which is the exact horizontal mirror of +1.
    CHECK(is_color(framebuffer, 3, 2, 0, 255, 0));
    CHECK(is_color(framebuffer, 4, 2, 255, 0, 0));
    CHECK(is_color(framebuffer, 3, 3, 255, 255, 255));
    CHECK(is_color(framebuffer, 4, 3, 0, 0, 255));
    CHECK(is_black(framebuffer, 2, 2));
    CHECK(is_black(framebuffer, 5, 2));
}

ISAEC_TEST(framebuffer_rejects_zero_and_nonfinite_scale) {
    Framebuffer framebuffer;
    REQUIRE(framebuffer.resize(3, 3));
    framebuffer.clear(7, 7, 7, 255);

    const Image white = solid(3, 3, 255, 255, 255);
    for (int variant = 0; variant < 6; ++variant) {
        DrawCall call;
        if (variant == 0) call.scale_x = 0.0f;
        if (variant == 1) call.scale_y = 0.0f;
        if (variant == 2) call.scale_x = std::nanf("");
        if (variant == 3) call.scale_y = std::nanf("");
        if (variant == 4) call.scale_x = std::numeric_limits<f32>::infinity();
        if (variant == 5) call.scale_y = -std::numeric_limits<f32>::infinity();
        framebuffer.composite(view(white), call);
        CHECK(is_color(framebuffer, 1, 1, 7, 7, 7, 255));
    }
}
