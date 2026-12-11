// A software RGBA8 composite target.
//
// This exists so the engine, rather than whichever graphics backend happens to
// be attached, decides what a frame contains. Before it, the ANM2 runner handed
// every layer to the backend and the final pixels were whatever the backend's
// source-over happened to produce, which no test could inspect. With this
// target the blend, order, tint, alpha, scale, pivot, rotation and clipping are
// defined here and can be asserted on.
//
// Coordinates are top-left origin, matching engine::DrawCall. Rotation is
// degrees clockwise around the destination of the pivot. Sampling is
// nearest-neighbour. Out-of-range writes are clipped, never wrapped.
//
// Deliberately not modelled: bilinear filtering, palette application, shaders,
// and the GPU's own rounding. This is one defined compositor, not a claim of
// pixel parity with the game's renderer (#139).

#ifndef ISAEC_ENGINE_FRAMEBUFFER_HPP
#define ISAEC_ENGINE_FRAMEBUFFER_HPP

#include <vector>

#include "isaec/engine/renderer.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// A borrowed RGBA8 image. The caller keeps the storage alive for the duration
// of a composite call; the framebuffer never retains the pointer.
struct RgbaView {
    const u8* pixels = nullptr;
    i32 width = 0;
    i32 height = 0;
};

class Framebuffer {
public:
    // Allocates a width x height target, initialised to transparent black.
    // False for a non-positive or overflowing size; on failure the previous
    // contents are left untouched.
    bool resize(i32 width, i32 height);
    void reset() noexcept;

    [[nodiscard]] i32 width() const noexcept { return width_; }
    [[nodiscard]] i32 height() const noexcept { return height_; }
    [[nodiscard]] usize byte_count() const noexcept { return pixels_.size(); }
    [[nodiscard]] const u8* data() const noexcept { return pixels_.data(); }
    [[nodiscard]] u8* data() noexcept { return pixels_.data(); }

    // Fills every pixel. Alpha defaults to opaque, matching the black clear the
    // SDL backend performs before its first draw of a frame.
    void clear(u8 red, u8 green, u8 blue, u8 alpha = 255) noexcept;

    // Composites one image using the transform, tint and blend mode in `call`.
    //
    // `call.texture` is ignored: the source is named directly by `source`, so
    // the framebuffer has no handle table and tests need no renderer. A source
    // rect with a non-positive width or height means the whole image. The rect
    // is clipped to the source first; the transformed result is clipped to the
    // target. Zero or non-finite scale, and non-finite position or rotation,
    // draw nothing. BlendMode::multiply ignores source alpha by definition, so
    // its call is never dropped for having no visible alpha.
    void composite(const RgbaView& source, const DrawCall& call) noexcept;

private:
    i32 width_ = 0;
    i32 height_ = 0;
    std::vector<u8> pixels_;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_FRAMEBUFFER_HPP
