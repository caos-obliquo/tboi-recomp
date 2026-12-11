// NullRenderer contract tests. The headless backend is what CI and the
// server-side binaries run on, so its failure modes matter even though it draws
// nothing: a handle it accepts must be a handle it can update and destroy, and
// destroying twice must not corrupt its table (#5).

#include "isaec/platform/null_renderer.hpp"

#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

std::vector<u8> solid(i32 width, i32 height) {
    return std::vector<u8>(static_cast<usize>(width) * static_cast<usize>(height) * 4u, 255);
}

}  // namespace

ISAEC_TEST(null_renderer_reports_its_name_and_viewport) {
    platform::NullRenderer renderer;
    CHECK(renderer.backend_name() == "null");
    CHECK(!renderer.initialize(0, 4));
    CHECK(!renderer.initialize(4, -1));
    REQUIRE(renderer.initialize(320, 240));
    CHECK(renderer.viewport_width() == 320);
    CHECK(renderer.viewport_height() == 240);
}

ISAEC_TEST(null_renderer_rejects_invalid_texture_uploads) {
    platform::NullRenderer renderer;
    std::vector<u8> pixels = solid(2, 2);

    // Nothing is accepted before initialize, and the buffer must be big enough.
    CHECK(renderer.create_texture(2, 2, pixels.data(), pixels.size()) < 0);
    REQUIRE(renderer.initialize(8, 8));
    CHECK(renderer.create_texture(0, 2, pixels.data(), pixels.size()) < 0);
    CHECK(renderer.create_texture(2, 2, nullptr, pixels.size()) < 0);
    CHECK(renderer.create_texture(2, 2, pixels.data(), 3) < 0);
    CHECK(renderer.live_textures() == 0);
}

ISAEC_TEST(null_renderer_texture_lifecycle_is_idempotent) {
    platform::NullRenderer renderer;
    REQUIRE(renderer.initialize(8, 8));
    std::vector<u8> pixels = solid(2, 2);

    const i32 texture = renderer.create_texture(2, 2, pixels.data(), pixels.size());
    REQUIRE(texture >= 0);
    CHECK(renderer.live_textures() == 1);

    CHECK(renderer.update_texture(texture, 2, 2, pixels.data(), pixels.size()));
    CHECK(!renderer.update_texture(texture, 3, 2, pixels.data(), pixels.size()));
    CHECK(!renderer.update_texture(texture + 100, 2, 2, pixels.data(), pixels.size()));
    CHECK(!renderer.update_texture(texture, 2, 2, pixels.data(), 3));

    // The already-destroyed handle and unknown handles are no-ops, not erases of
    // some other entry.
    const i32 other = renderer.create_texture(1, 1, pixels.data(), 4);
    REQUIRE(other >= 0);
    renderer.destroy_texture(texture);
    renderer.destroy_texture(texture);
    renderer.destroy_texture(-1);
    renderer.destroy_texture(9999);
    CHECK(renderer.live_textures() == 1);
    CHECK(renderer.update_texture(other, 1, 1, pixels.data(), 4));

    renderer.destroy_texture(other);
    CHECK(renderer.live_textures() == 0);
}

ISAEC_TEST(null_renderer_counts_draws_between_presents) {
    platform::NullRenderer renderer;
    REQUIRE(renderer.initialize(8, 8));

    DrawCall call;
    renderer.submit(call);
    renderer.submit(call);
    CHECK(renderer.draw_calls() == 2);
    CHECK(renderer.pending_draws() == 2);

    renderer.present();
    CHECK(renderer.presented() == 1);
    CHECK(renderer.pending_draws() == 0);
    CHECK(renderer.draw_calls() == 2);
}

ISAEC_TEST(null_renderer_shutdown_drops_textures_and_state) {
    platform::NullRenderer renderer;
    REQUIRE(renderer.initialize(8, 8));
    std::vector<u8> pixels = solid(1, 1);
    REQUIRE(renderer.create_texture(1, 1, pixels.data(), pixels.size()) >= 0);

    renderer.shutdown();
    CHECK(renderer.live_textures() == 0);
    // Uploads after shutdown are refused until initialize runs again.
    CHECK(renderer.create_texture(1, 1, pixels.data(), pixels.size()) < 0);

    REQUIRE(renderer.initialize(8, 8));
    CHECK(renderer.create_texture(1, 1, pixels.data(), pixels.size()) >= 0);
}
