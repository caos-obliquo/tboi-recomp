// Abstract audio.
//
// No audio API type appears in this header. A platform backend implements
// Audio; the engine core only ever calls through this interface. That is the
// same rule renderer.hpp documents, for the same reason: one source tree has to
// build for Android arm64 and Linux x86_64 without an audio API leaking into
// the core.

#ifndef ISAEC_ENGINE_AUDIO_HPP
#define ISAEC_ENGINE_AUDIO_HPP

#include <string_view>

#include "isaec/platform/types.hpp"

namespace isaec::engine {

// A block of linear PCM the caller owns.
//
// `frames` counts sample frames, not values: a 16-bit stereo clip of 480 frames
// holds 960 values. `samples` must remain valid only for the create_sound()
// call; a backend that plays the clip copies it. Signed 16-bit little-endian is
// the one format every backend accepts, because it is SDL's AUDIO_S16SYS on the
// two targets this project builds for.
struct AudioClip {
    const i16* samples = nullptr;
    usize frames = 0;
    i32 channels = 1;     // 1 (mono) or 2 (stereo)
    i32 sample_rate = 0;  // frames per second, e.g. 48000
};

// Abstract audio backend.
//
// Contract, deliberately stated here rather than left to each backend:
//
// * Output format is stereo signed 16-bit at initialize()'s `sample_rate`.
//   `channels` other than 2 is rejected, so no caller has to ask what a
//   backend would have done with a mono device.
// * `kMaxChannels` (16) voices play at once. The overflow policy is **refuse
//   the new voice**: play() returns a negative value and an already-playing
//   voice is never cut to make room. Refusing is observable and testable;
//   silent eviction of a sound the caller started is not.
// * `volume` is linear in [0, 1] and clamped; NaN is treated as 0. Master
//   volume multiplies every voice and is clamped the same way. There is no
//   equal-power curve here: that is a mixing decision for a later layer, and
//   pretending it exists would make the tests disagree with the samples.
// * Sound handles are never reused while the backend is alive, so a stale
//   handle is either invalid or names the same clip; channels are slots and a
//   slot is reused after stop(). create_sound() copies the clip, so the caller
//   may free `samples` immediately.
// * A looping voice repeats until stop()/stop_all()/shutdown(); a one-shot
//   voice frees its channel when the clip ends. destroy_sound() also stops any
//   voice playing that sound.
// * play() before initialize() is refused. shutdown() is idempotent and drops
//   every sound and voice.
class Audio {
public:
    static constexpr usize kMaxChannels = 16;

    virtual ~Audio() = default;

    // Name of the backend, for logs. Static, e.g. "null" or "sdl2".
    [[nodiscard]] virtual std::string_view backend_name() const noexcept = 0;

    // Open the device. `channels` must be 2. Re-initializing shuts the backend
    // down first, so a caller never holds a half-open device.
    virtual bool initialize(i32 sample_rate, i32 channels) = 0;
    virtual void shutdown() noexcept = 0;

    // Copy a clip into a sound slot. Returns a handle, or a negative value when
    // the clip is malformed, the backend is not initialized, or a backend
    // cannot play the clip's rate.
    virtual i32 create_sound(const AudioClip& clip) = 0;
    virtual void destroy_sound(i32 sound) noexcept = 0;

    // Start a voice. Returns a channel handle, or a negative value when the
    // sound is unknown, the backend is not initialized, or all 16 channels are
    // busy.
    virtual i32 play(i32 sound, f32 volume = 1.0f, bool loop = false) = 0;
    virtual void stop(i32 channel) noexcept = 0;
    virtual void stop_all() noexcept = 0;

    virtual void set_master_volume(f32 volume) = 0;
    [[nodiscard]] virtual f32 master_volume() const noexcept = 0;

    [[nodiscard]] virtual i32 output_sample_rate() const noexcept = 0;
    [[nodiscard]] virtual i32 output_channels() const noexcept = 0;
    [[nodiscard]] virtual usize active_channels() const noexcept = 0;
    [[nodiscard]] virtual usize live_sounds() const noexcept = 0;

protected:
    Audio() = default;
    Audio(const Audio&) = delete;
    Audio& operator=(const Audio&) = delete;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_AUDIO_HPP
