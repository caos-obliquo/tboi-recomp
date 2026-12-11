// Engine lifecycle.
//
// Engine owns a Renderer and an Audio backend (both injected, never created
// here) and a data source. It knows nothing about Lua or graphics APIs; the
// binding layer attaches to it separately. This is the entry point a platform
// backend drives.

#ifndef ISAEC_ENGINE_ENGINE_HPP
#define ISAEC_ENGINE_ENGINE_HPP

#include <memory>
#include <string>
#include <string_view>

#include "isaec/data/source.hpp"
#include "isaec/engine/audio.hpp"
#include "isaec/engine/clock.hpp"
#include "isaec/engine/renderer.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

struct EngineConfig {
    i32 viewport_width = 1280;
    i32 viewport_height = 720;
    bool vsync = true;
    // Cap on frame time. A long stall (app backgrounded, breakpoint) is clamped
    // so physics does not fast-forward on resume.
    f64 max_frame_seconds = 1.0 / 15.0;
    // Output rate the audio backend opens at. The engine's output format is
    // stereo signed 16-bit; Audio::initialize rejects any other channel count.
    i32 audio_sample_rate = 48000;
};

class Engine {
public:
    // `renderer` and `audio` are borrowed, not owned: the platform backend keeps
    // them and outlives the Engine.
    Engine(Renderer& renderer, Audio& audio, const EngineConfig& config, Clock& clock);
    ~Engine();

    Engine(const Engine&) = delete;
    Engine& operator=(const Engine&) = delete;

    // Point the engine at the user's own game install. No data ships with this
    // repo; the path is supplied at runtime.
    bool mount(std::string game_root);

    // Bring up the renderer and the audio device. mount() must have succeeded
    // first. Failing to open audio does not fail start(): a build host and a
    // phone in silent mode both have to run, and a silent game is still a
    // running game. `audio_ready()` reports which happened.
    bool start();
    void stop() noexcept;
    [[nodiscard]] bool audio_ready() const noexcept { return audio_ready_; }
    [[nodiscard]] bool running() const noexcept { return running_; }

    // Advance one frame: update timing, run the binding layer's frame hook,
    // present the renderer.
    void tick();

    [[nodiscard]] Renderer& renderer() noexcept { return *renderer_; }
    [[nodiscard]] const Renderer& renderer() const noexcept { return *renderer_; }
    [[nodiscard]] Audio& audio() noexcept { return *audio_; }
    [[nodiscard]] const Audio& audio() const noexcept { return *audio_; }
    [[nodiscard]] const EngineConfig& config() const noexcept { return config_; }

    // Null until mount() succeeds.
    [[nodiscard]] const data::DataSource* data() const noexcept;

    [[nodiscard]] std::uint64_t frame_count() const noexcept { return frames_; }
    [[nodiscard]] const std::string& game_root() const noexcept { return game_root_; }

private:
    std::unique_ptr<data::DataSource> data_source_;

    Renderer* renderer_ = nullptr;
    Audio* audio_ = nullptr;
    Clock* clock_ = nullptr;
    EngineConfig config_;

    std::string game_root_;
    std::uint64_t frames_ = 0;
    f64 last_frame_ = 0.0;
    bool running_ = false;
    bool audio_ready_ = false;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_ENGINE_HPP
