// Deterministic stereo mixer.
//
// The mixer is deliberately platform-free and device-free: it turns a set of
// voices into interleaved stereo i16 frames with no clock, no thread and no
// API call. A backend feeds it from an audio callback; a test feeds it by hand
// and compares exact samples. That split is what makes "the SDL backend plays
// sound" checkable without a speaker.

#ifndef ISAEC_ENGINE_AUDIO_MIXER_HPP
#define ISAEC_ENGINE_AUDIO_MIXER_HPP

#include <array>

#include "isaec/engine/audio.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

class AudioMixer {
public:
    static constexpr usize kMaxChannels = Audio::kMaxChannels;
    static constexpr i32 kOutputChannels = 2;

    // Start a voice from PCM the caller owns. The mixer does not copy: the
    // samples must outlive stop()/the natural end of the clip, which the
    // backend guarantees by stopping voices before it releases a sound.
    // Returns the channel slot, or -1 when the clip is malformed or every slot
    // is busy.
    i32 play(const i16* samples, usize frames, i32 channels, i32 sound, f32 volume,
             bool loop) noexcept;

    void stop(i32 channel) noexcept;
    void stop_sound(i32 sound) noexcept;
    void stop_all() noexcept;

    void set_master_volume(f32 volume) noexcept;
    [[nodiscard]] f32 master_volume() const noexcept { return master_; }

    [[nodiscard]] usize active_channels() const noexcept;

    // Writes `frames` interleaved stereo frames to `out` and advances every
    // voice. Silence is written when no voice is active.
    void mix(i16* out, usize frames) noexcept;

private:
    struct Voice {
        const i16* samples = nullptr;
        usize frames = 0;
        i32 channels = 1;
        i32 sound = -1;
        usize cursor = 0;
        f32 volume = 1.0f;
        bool loop = false;
        bool active = false;
    };

    std::array<Voice, kMaxChannels> voices_{};
    f32 master_ = 1.0f;
};

// Clamps a volume to [0, 1], mapping NaN to 0. Shared by backends so the
// documented rule has one implementation.
[[nodiscard]] f32 clamp_volume(f32 volume) noexcept;

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_AUDIO_MIXER_HPP
