// Windowed audio over SDL2.
//
// SDL is the same portability decision renderer.hpp explains: one source tree,
// Linux x86_64 and Android arm64. SDL's own types are held as opaque pointers
// here so that no SDL header escapes into a public include; the callback and
// the device are entirely inside sdl_audio.cpp.

#ifndef ISAEC_PLATFORM_SDL_AUDIO_HPP
#define ISAEC_PLATFORM_SDL_AUDIO_HPP

#include <memory>
#include <string_view>
#include <vector>

#include "isaec/engine/audio.hpp"
#include "isaec/engine/audio_mixer.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::platform {

class SdlAudio final : public engine::Audio {
public:
    // `open_device` exists so a test can exercise the whole mixing path with
    // `pull()` and no sound card. With a device, the same path runs from SDL's
    // audio callback; without one, nothing is opened and no audio subsystem is
    // touched.
    explicit SdlAudio(bool open_device = true);
    ~SdlAudio() override;

    SdlAudio(const SdlAudio&) = delete;
    SdlAudio& operator=(const SdlAudio&) = delete;

    std::string_view backend_name() const noexcept override { return "sdl2"; }

    bool initialize(i32 sample_rate, i32 channels) override;
    void shutdown() noexcept override;

    i32 create_sound(const engine::AudioClip& clip) override;
    void destroy_sound(i32 sound) noexcept override;

    i32 play(i32 sound, f32 volume = 1.0f, bool loop = false) override;
    void stop(i32 channel) noexcept override;
    void stop_all() noexcept override;

    void set_master_volume(f32 volume) override;
    [[nodiscard]] f32 master_volume() const noexcept override { return mixer_.master_volume(); }

    [[nodiscard]] i32 output_sample_rate() const noexcept override { return sample_rate_; }
    [[nodiscard]] i32 output_channels() const noexcept override { return channels_; }
    [[nodiscard]] usize active_channels() const noexcept override {
        return mixer_.active_channels();
    }
    [[nodiscard]] usize live_sounds() const noexcept override { return sounds_.size(); }

    // Fills `frames` interleaved stereo frames from the mixer. Valid whether or
    // not a device is open, which is what lets a test assert exact samples; the
    // device callback is a thin wrapper over this.
    void pull(i16* out, usize frames) noexcept;

    // True while a device is open and unpaused, i.e. sound is actually going
    // somewhere. False for the device-less test mode and after shutdown().
    [[nodiscard]] bool device_open() const noexcept { return device_ != nullptr; }

    // Frames handed to the device by the callback since initialize(). A
    // device-less instance keeps this at zero, since nobody is asking for
    // frames.
    [[nodiscard]] u64 callback_frames() const noexcept { return callback_frames_; }

private:
    struct Entry {
        i32 handle = 0;
        std::vector<i16> pcm;
        usize frames = 0;
        i32 channels = 1;
        i32 sample_rate = 0;
    };

    static void sdl_callback(void* userdata, u8* stream, int length) noexcept;

    Entry* find(i32 sound) noexcept;
    void lock() noexcept;
    void unlock() noexcept;
    void release_device() noexcept;
    void release_audio() noexcept;

    std::vector<std::unique_ptr<Entry>> sounds_;
    engine::AudioMixer mixer_;

    void* device_ = nullptr;  // SDL_AudioDeviceID
    bool want_device_ = true;
    bool owns_audio_init_ = false;
    i32 sample_rate_ = 0;
    i32 channels_ = 0;
    i32 next_handle_ = 1;
    u64 callback_frames_ = 0;
};

}  // namespace isaec::platform

#endif  // ISAEC_PLATFORM_SDL_AUDIO_HPP
