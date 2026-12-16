// SDL2 backend tests. These are the first tests that assert real pixels from a
// Renderer implementation, so "a backend renders a textured quad" is measured
// rather than inferred from a counter (#5).
//
// The dummy video driver keeps them headless: CI has no display, and on a
// developer machine they must not open a window. SDL's software renderer is the
// carrier, which is the same fallback a GPU-less host gets in production.

#include "isaec/platform/sdl_renderer.hpp"

#include <cmath>
#include <cstdlib>
#include <limits>
#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

void use_dummy_video_driver() {
#if !defined(_WIN32)
    setenv("SDL_VIDEODRIVER", "dummy", 1);
#endif
}

std::vector<u8> solid(i32 width, i32 height, u8 red, u8 green, u8 blue, u8 alpha = 255) {
    std::vector<u8> pixels(static_cast<usize>(width) * static_cast<usize>(height) * 4u);
    for (usize i = 0; i < pixels.size(); i += 4) {
        pixels[i + 0] = red;
        pixels[i + 1] = green;
        pixels[i + 2] = blue;
        pixels[i + 3] = alpha;
    }
    return pixels;
}

struct Frame {
    i32 width = 0;
    i32 height = 0;
    std::vector<u8> pixels;

    [[nodiscard]] const u8* at(i32 x, i32 y) const {
        return pixels.data() +
               (static_cast<usize>(y) * static_cast<usize>(width) + static_cast<usize>(x)) * 4u;
    }
};

Frame read(const platform::SdlRenderer& renderer) {
    Frame frame;
    frame.width = renderer.viewport_width();
    frame.height = renderer.viewport_height();
    REQUIRE(renderer.read_pixels(frame.pixels));
    REQUIRE(frame.pixels.size() ==
            static_cast<usize>(frame.width) * static_cast<usize>(frame.height) * 4u);
    return frame;
}

bool near(u8 actual, u8 expected) {
    return std::abs(static_cast<int>(actual) - static_cast<int>(expected)) <= 1;
}

bool is_color(const Frame& frame, i32 x, i32 y, u8 red, u8 green, u8 blue) {
    const u8* p = frame.at(x, y);
    return near(p[0], red) && near(p[1], green) && near(p[2], blue);
}

}  // namespace

ISAEC_TEST(sdl_renderer_draws_a_textured_quad) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 16, 16);
    REQUIRE(renderer.initialize(16, 16));

    const std::vector<u8> red = solid(2, 2, 255, 0, 0);
    const i32 texture = renderer.create_texture(2, 2, red.data(), red.size());
    REQUIRE(texture >= 0);

    DrawCall call;
    call.texture = texture;
    call.src = {0, 0, 2, 2};
    call.x = 4.0f;
    call.y = 4.0f;
    call.scale_x = 2.0f;
    call.scale_y = 2.0f;
    renderer.submit(call);
    CHECK(renderer.draw_calls() == 1);

    const Frame frame = read(renderer);
    CHECK(is_color(frame, 4, 4, 255, 0, 0));
    CHECK(is_color(frame, 7, 7, 255, 0, 0));
    CHECK(is_color(frame, 3, 3, 0, 0, 0));
    CHECK(is_color(frame, 8, 8, 0, 0, 0));

    renderer.present();
    CHECK(renderer.presented() == 1);
}

ISAEC_TEST(sdl_renderer_alpha_blends_over_the_cleared_target) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    const std::vector<u8> white = solid(1, 1, 255, 255, 255);
    const i32 texture = renderer.create_texture(1, 1, white.data(), white.size());
    REQUIRE(texture >= 0);

    DrawCall call;
    call.texture = texture;
    call.src = {0, 0, 1, 1};
    call.alpha = 0.5f;
    renderer.submit(call);

    const Frame frame = read(renderer);
    // Half of white over the backend's opaque black clear.
    CHECK(is_color(frame, 0, 0, 128, 128, 128));
}

ISAEC_TEST(sdl_renderer_additive_mode_accumulates) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    const std::vector<u8> red = solid(1, 1, 255, 0, 0);
    const std::vector<u8> green = solid(1, 1, 0, 255, 0);
    const i32 red_texture = renderer.create_texture(1, 1, red.data(), red.size());
    const i32 green_texture = renderer.create_texture(1, 1, green.data(), green.size());
    REQUIRE(red_texture >= 0);
    REQUIRE(green_texture >= 0);

    DrawCall call;
    call.src = {0, 0, 1, 1};
    call.blend = BlendMode::additive;
    call.texture = red_texture;
    renderer.submit(call);
    call.texture = green_texture;
    renderer.submit(call);

    const Frame frame = read(renderer);
    CHECK(is_color(frame, 0, 0, 255, 255, 0));
}

ISAEC_TEST(sdl_renderer_multiply_mode_darkens_the_destination) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    // Paint an opaque base so multiply has something other than black to work
    // on, then multiply it by mid grey.
    const std::vector<u8> white = solid(1, 1, 255, 255, 255);
    const std::vector<u8> half = solid(1, 1, 128, 128, 128);
    const i32 white_texture = renderer.create_texture(1, 1, white.data(), white.size());
    const i32 half_texture = renderer.create_texture(1, 1, half.data(), half.size());
    REQUIRE(white_texture >= 0);
    REQUIRE(half_texture >= 0);

    DrawCall call;
    call.src = {0, 0, 1, 1};
    call.texture = white_texture;
    renderer.submit(call);
    call.texture = half_texture;
    call.blend = BlendMode::multiply;
    renderer.submit(call);

    const Frame frame = read(renderer);
    CHECK(is_color(frame, 0, 0, 128, 128, 128));
}

ISAEC_TEST(sdl_renderer_destroy_texture_is_idempotent_and_keeps_handles_stable) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    const std::vector<u8> red = solid(1, 1, 255, 0, 0);
    const i32 first = renderer.create_texture(1, 1, red.data(), red.size());
    REQUIRE(first >= 0);
    CHECK(renderer.live_textures() == 1);

    renderer.destroy_texture(first);
    CHECK(renderer.live_textures() == 0);
    // Destroying an already-destroyed handle (and an out-of-range one) must be
    // a no-op, not a double free and not a renumbering of other handles.
    renderer.destroy_texture(first);
    renderer.destroy_texture(-1);
    renderer.destroy_texture(9999);
    CHECK(renderer.live_textures() == 0);

    // A draw naming the dead slot is dropped before it reaches SDL.
    DrawCall dead;
    dead.texture = first;
    dead.src = {0, 0, 1, 1};
    renderer.submit(dead);
    CHECK(renderer.draw_calls() == 0);

    // Slots are not recycled, so a new upload cannot silently inherit a queued
    // draw that named the old handle.
    const i32 second = renderer.create_texture(1, 1, red.data(), red.size());
    REQUIRE(second >= 0);
    CHECK(second != first);
    CHECK(renderer.live_textures() == 1);
}

ISAEC_TEST(sdl_renderer_update_texture_keeps_the_handle_and_replaces_pixels) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    const std::vector<u8> red = solid(1, 1, 255, 0, 0);
    const std::vector<u8> green = solid(1, 1, 0, 255, 0);
    const i32 texture = renderer.create_texture(1, 1, red.data(), red.size());
    REQUIRE(texture >= 0);

    CHECK(renderer.update_texture(texture, 1, 1, green.data(), green.size()));
    // A size mismatch and a short buffer are refused rather than half-applied.
    CHECK(!renderer.update_texture(texture, 2, 1, green.data(), green.size()));
    CHECK(!renderer.update_texture(texture, 1, 1, green.data(), 3));

    DrawCall call;
    call.texture = texture;
    call.src = {0, 0, 1, 1};
    renderer.submit(call);

    const Frame frame = read(renderer);
    CHECK(is_color(frame, 0, 0, 0, 255, 0));
}

ISAEC_TEST(sdl_renderer_without_initialize_reads_nothing) {
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    std::vector<u8> pixels;
    CHECK(!renderer.read_pixels(pixels));
    CHECK(pixels.empty());

    // Calls on a shut-down renderer are inert rather than fatal.
    const std::vector<u8> red = solid(1, 1, 255, 0, 0);
    CHECK(renderer.create_texture(1, 1, red.data(), red.size()) < 0);
    DrawCall call;
    renderer.submit(call);
    renderer.present();
    CHECK(renderer.draw_calls() == 0);
}

ISAEC_TEST(sdl_renderer_negative_scale_mirrors_about_pivot) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    // Asymmetric 2x2 sprite: red green / blue white.
    std::vector<u8> sprite = solid(2, 2, 255, 0, 0);
    sprite[4] = 0;
    sprite[5] = 255;
    sprite[6] = 0;
    sprite[8] = 0;
    sprite[9] = 0;
    sprite[10] = 255;
    sprite[12] = 255;
    sprite[13] = 255;
    sprite[14] = 255;
    const i32 texture = renderer.create_texture(2, 2, sprite.data(), sprite.size());
    REQUIRE(texture >= 0);

    DrawCall call;
    call.texture = texture;
    call.src = {0, 0, 2, 2};
    call.x = 4.0f;
    call.y = 4.0f;
    call.pivot_x = 1.0f;
    call.pivot_y = 0.0f;
    renderer.submit(call);
    CHECK(renderer.draw_calls() == 1);

    const Frame unflipped = read(renderer);
    // Unflipped: dest left = x - pivot_x = 3, top = 4.
    CHECK(is_color(unflipped, 3, 4, 255, 0, 0));
    CHECK(is_color(unflipped, 4, 4, 0, 255, 0));
    CHECK(is_color(unflipped, 3, 5, 0, 0, 255));
    CHECK(is_color(unflipped, 4, 5, 255, 255, 255));
    renderer.present();

    call.scale_x = -1.0f;
    renderer.submit(call);
    CHECK(renderer.draw_calls() == 2);

    const Frame flipped = read(renderer);
    // The mirrored draw keeps the same destination rect about the pivot and
    // swaps the columns: the exact horizontal mirror of the +1 draw.
    CHECK(is_color(flipped, 3, 4, 0, 255, 0));
    CHECK(is_color(flipped, 4, 4, 255, 0, 0));
    CHECK(is_color(flipped, 3, 5, 255, 255, 255));
    CHECK(is_color(flipped, 4, 5, 0, 0, 255));
    CHECK(is_color(flipped, 2, 4, 0, 0, 0));
    CHECK(is_color(flipped, 5, 4, 0, 0, 0));
}

ISAEC_TEST(sdl_renderer_rejects_zero_and_nonfinite_scale) {
    use_dummy_video_driver();
    platform::SdlRenderer renderer("isaec-test", 8, 8);
    REQUIRE(renderer.initialize(8, 8));

    const std::vector<u8> red = solid(2, 2, 255, 0, 0);
    const i32 texture = renderer.create_texture(2, 2, red.data(), red.size());
    REQUIRE(texture >= 0);

    for (int variant = 0; variant < 5; ++variant) {
        DrawCall call;
        call.texture = texture;
        call.src = {0, 0, 2, 2};
        if (variant == 0) call.scale_x = 0.0f;
        if (variant == 1) call.scale_y = 0.0f;
        if (variant == 2) call.scale_x = std::nanf("");
        if (variant == 3) call.scale_x = std::numeric_limits<f32>::infinity();
        if (variant == 4) call.scale_y = -std::numeric_limits<f32>::infinity();
        renderer.submit(call);
        CHECK(renderer.draw_calls() == 0);
        const Frame frame = read(renderer);
        CHECK(is_color(frame, 0, 0, 0, 0, 0));
    }
}
