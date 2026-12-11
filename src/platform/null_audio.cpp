#include "isaec/platform/null_audio.hpp"

#include "isaec/engine/audio_mixer.hpp"

#include <algorithm>

namespace isaec::platform {

bool NullAudio::initialize(i32 sample_rate, i32 channels) {
    if (sample_rate <= 0 || channels != 2) return false;
    if (initialized_) shutdown();

    sample_rate_ = sample_rate;
    channels_ = channels;
    initialized_ = true;
    return true;
}

void NullAudio::shutdown() noexcept {
    sounds_.clear();
    for (Channel& channel : slots_) channel = Channel{};
    next_handle_ = 1;
    sample_rate_ = 0;
    channels_ = 0;
    initialized_ = false;
    ++shutdowns_;

    // The shutdown count is the one counter that survives shutdown, because a
    // test asserting idempotence needs to see that both calls happened.
}

i32 NullAudio::create_sound(const engine::AudioClip& clip) {
    if (!initialized_) return -1;
    if (clip.samples == nullptr || clip.frames == 0) return -1;
    if (clip.channels != 1 && clip.channels != 2) return -1;
    if (clip.sample_rate <= 0) return -1;

    const i32 handle = next_handle_++;
    sounds_.push_back({handle, clip.frames, clip.channels, clip.sample_rate});
    ++sounds_created_;
    return handle;
}

void NullAudio::destroy_sound(i32 sound) noexcept {
    for (auto it = sounds_.begin(); it != sounds_.end(); ++it) {
        if (it->handle != sound) continue;
        sounds_.erase(it);
        ++sounds_destroyed_;
        for (Channel& channel : slots_) {
            if (channel.active && channel.sound == sound) {
                channel = Channel{};
                ++stops_;
            }
        }
        return;
    }
}

i32 NullAudio::play(i32 sound, f32 volume, bool loop) {
    if (!initialized_) {
        ++refused_plays_;
        return -1;
    }
    if (std::none_of(sounds_.begin(), sounds_.end(),
                     [sound](const Entry& entry) { return entry.handle == sound; })) {
        ++refused_plays_;
        return -1;
    }

    for (usize slot = 0; slot < slots_.size(); ++slot) {
        Channel& channel = slots_[slot];
        if (channel.active) continue;

        channel.sound = sound;
        channel.volume = engine::clamp_volume(volume);
        channel.loop = loop;
        channel.active = true;
        ++plays_;
        return static_cast<i32>(slot);
    }

    ++refused_plays_;
    return -1;
}

void NullAudio::stop(i32 channel) noexcept {
    if (channel < 0 || static_cast<usize>(channel) >= slots_.size()) return;
    Channel& slot = slots_[static_cast<usize>(channel)];
    if (!slot.active) return;
    slot = Channel{};
    ++stops_;
}

void NullAudio::stop_all() noexcept {
    for (Channel& channel : slots_) channel = Channel{};
    ++stop_alls_;
}

void NullAudio::set_master_volume(f32 volume) { master_ = engine::clamp_volume(volume); }

usize NullAudio::active_channels() const noexcept {
    return static_cast<usize>(
        std::count_if(slots_.begin(), slots_.end(), [](const Channel& c) { return c.active; }));
}

}  // namespace isaec::platform
