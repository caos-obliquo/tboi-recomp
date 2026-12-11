// Headless audio. Plays nothing; counts everything.
//
// This exists so the engine and the test suite can run with no sound device and
// no SDL, and so a platform backend has a concrete example of the smallest
// thing that satisfies Audio. It mirrors NullRenderer deliberately: the two
// null backends are the CI contract.

#ifndef ISAEC_PLATFORM_NULL_AUDIO_HPP
#define ISAEC_PLATFORM_NULL_AUDIO_HPP

#include <string_view>
#include <vector>

#include "isaec/engine/audio.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::platform {

class NullAudio final : public engine::Audio {
public:
    std::string_view backend_name() const noexcept override { return "null"; }

    bool initialize(i32 sample_rate, i32 channels) override;
    void shutdown() noexcept override;

    i32 create_sound(const engine::AudioClip& clip) override;
    void destroy_sound(i32 sound) noexcept override;

    i32 play(i32 sound, f32 volume = 1.0f, bool loop = false) override;
    void stop(i32 channel) noexcept override;
    void stop_all() noexcept override;

    void set_master_volume(f32 volume) override;
    [[nodiscard]] f32 master_volume() const noexcept override { return master_; }

    [[nodiscard]] i32 output_sample_rate() const noexcept override { return sample_rate_; }
    [[nodiscard]] i32 output_channels() const noexcept override { return channels_; }
    [[nodiscard]] usize active_channels() const noexcept override;
    [[nodiscard]] usize live_sounds() const noexcept override { return sounds_.size(); }

    [[nodiscard]] u64 sounds_created() const noexcept { return sounds_created_; }
    [[nodiscard]] u64 sounds_destroyed() const noexcept { return sounds_destroyed_; }
    [[nodiscard]] u64 plays() const noexcept { return plays_; }
    [[nodiscard]] u64 refused_plays() const noexcept { return refused_plays_; }
    [[nodiscard]] u64 stops() const noexcept { return stops_; }
    [[nodiscard]] u64 stop_alls() const noexcept { return stop_alls_; }
    [[nodiscard]] u64 shutdowns() const noexcept { return shutdowns_; }

private:
    struct Entry {
        i32 handle = 0;
        usize frames = 0;
        i32 channels = 1;
        i32 sample_rate = 0;
    };

    struct Channel {
        i32 sound = -1;
        f32 volume = 1.0f;
        bool loop = false;
        bool active = false;
    };

    i32 sample_rate_ = 0;
    i32 channels_ = 0;
    i32 next_handle_ = 1;
    bool initialized_ = false;
    f32 master_ = 1.0f;

    std::vector<Entry> sounds_;
    std::vector<Channel> slots_{kMaxChannels};

    u64 sounds_created_ = 0;
    u64 sounds_destroyed_ = 0;
    u64 plays_ = 0;
    u64 refused_plays_ = 0;
    u64 stops_ = 0;
    u64 stop_alls_ = 0;
    u64 shutdowns_ = 0;
};

}  // namespace isaec::platform

#endif  // ISAEC_PLATFORM_NULL_AUDIO_HPP
