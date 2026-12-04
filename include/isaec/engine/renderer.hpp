// Abstract renderer.
//
// No graphics API type appears in this header. A platform backend implements
// Renderer; the engine core only ever calls through this interface. That is
// what keeps one source tree buildable for Android arm64 (Vulkan or GLES
// backend) and Linux x86_64 (Vulkan, GL, or a headless null) without
// conditional compilation leaking into the core.

#ifndef ISAEC_ENGINE_RENDERER_HPP
#define ISAEC_ENGINE_RENDERER_HPP

#include <string>
#include <string_view>

#include "isaec/platform/types.hpp"

namespace isaec::engine {

// A source rectangle, in texels.
struct Rect {
    i32 x = 0;
    i32 y = 0;
    i32 w = 0;
    i32 h = 0;
};

// How a source pixel combines with what is already in the destination.
//
// These are the three modes the engine needs to draw sprite layers, and each is
// defined so that the software compositor (engine::Framebuffer) and an SDL2
// backend can produce the same result. Every mode takes the per-pixel source
// value after the call's tint has been applied.
//
//   alpha     source-over:
//             out_c = (sc * sa + dc * da * (1 - sa)) / (sa + da * (1 - sa))
//             out_a = sa + da * (1 - sa)
//   additive  added light, clamped:
//             out_c = min(1, sc * sa + dc)
//             out_a = min(1, sa + da)
//   multiply  the destination is multiplied by the source:
//             out_c = sc * dc
//             out_a = da
//
// `multiply` deliberately ignores source alpha and the call's alpha, exactly as
// SDL_BLENDMODE_MOD and `glBlendFunc(GL_DST_COLOR, GL_ZERO)` do. It is a surface
// operation, not an alpha-weighted one; a caller that wants an alpha-weighted
// darkening must use `alpha` with a dark tint. Keeping the rule identical in
// both paths is more useful than inventing a blend the backends cannot express
// the same way.
enum class BlendMode : u8 {
    alpha = 0,
    additive = 1,
    multiply = 2,
};

// A draw request in logical pixels. Coordinates are top-left origin.
//
// x/y name the destination of the pivot, matching ANM2's Position semantics: a
// layer's pivot lands on x,y and the crop extends around it. With the default
// zero pivot that is the top-left corner, which is what an image blit wants.
// pivot_x/pivot_y are texels in `src`; rotation is degrees clockwise.
struct DrawCall {
    i32 texture = 0;      // renderer-assigned texture handle
    Rect src;             // source rect in the texture
    f32 x = 0.0f;         // destination of the pivot, logical px
    f32 y = 0.0f;
    f32 scale_x = 1.0f;
    f32 scale_y = 1.0f;
    f32 alpha = 1.0f;
    f32 rotation = 0.0f;  // degrees clockwise around the pivot
    f32 pivot_x = 0.0f;   // texels from the top-left of src
    f32 pivot_y = 0.0f;
    u8 red = 255;         // multiplicative tint; 255 leaves the texture unchanged
    u8 green = 255;
    u8 blue = 255;
    BlendMode blend = BlendMode::alpha;
};

class Renderer {
public:
    virtual ~Renderer() = default;

    // Name of the backend, for logs. Static, e.g. "null" or "vulkan".
    [[nodiscard]] virtual std::string_view backend_name() const noexcept = 0;

    // Bring up a drawing context. `width`/`height` are logical pixels.
    virtual bool initialize(i32 width, i32 height) = 0;
    virtual void shutdown() noexcept = 0;

    // Upload pixel data into a texture slot. Returns a handle, or a negative
    // value on failure.
    virtual i32 create_texture(i32 width, i32 height, const u8* rgba, usize byte_count) = 0;

    // Replace the pixels of an existing texture, keeping its handle valid so
    // queued draw calls and callers holding the handle do not change identity.
    // The size must match the texture the handle was created with. Returns
    // false for an invalid handle, a size mismatch, or a short buffer.
    virtual bool update_texture(i32 texture, i32 width, i32 height, const u8* rgba,
                                usize byte_count) = 0;

    virtual void destroy_texture(i32 texture) noexcept = 0;

    // Queue a draw. Order of calls is the submission order.
    virtual void submit(const DrawCall& call) = 0;

    // Present everything queued since the last present.
    virtual void present() = 0;

    [[nodiscard]] virtual i32 viewport_width() const noexcept = 0;
    [[nodiscard]] virtual i32 viewport_height() const noexcept = 0;

protected:
    Renderer() = default;
    // Non-copyable: a renderer owns device state.
    Renderer(const Renderer&) = delete;
    Renderer& operator=(const Renderer&) = delete;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_RENDERER_HPP
