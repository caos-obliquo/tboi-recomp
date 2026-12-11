#include "isaec/engine/audio_mixer.hpp"

#include <algorithm>
#include <cmath>

namespace isaec::engine {

namespace {

i16 to_pcm(f32 value) noexcept {
    const f32 clamped = std::clamp(value, -32768.0f, 32767.0f);
    return static_cast<i16>(std::lround(clamped));
}

}  // namespace

f32 clamp_volume(f32 volume) noexcept {
    // NaN compares false against everything, so test it explicitly rather than
    // trusting std::clamp to order it.
    if (!(volume == volume)) return 0.0f;
    return std::clamp(volume, 0.0f, 1.0f);
}

i32 AudioMixer::play(const i16* samples, usize frames, i32 channels, i32 sound, f32 volume,
                     bool loop) noexcept {
    if (samples == nullptr || frames == 0) return -1;
    if (channels != 1 && channels != 2) return -1;

    for (usize slot = 0; slot < voices_.size(); ++slot) {
        Voice& voice = voices_[slot];
        if (voice.active) continue;

        voice.samples = samples;
        voice.frames = frames;
        voice.channels = channels;
        voice.sound = sound;
        voice.cursor = 0;
        voice.volume = clamp_volume(volume);
        voice.loop = loop;
        voice.active = true;
        return static_cast<i32>(slot);
    }

    // Refuse rather than evict: an existing voice belongs to a caller who asked
    // for it, and silently dropping it is impossible for that caller to see.
    return -1;
}

void AudioMixer::stop(i32 channel) noexcept {
    if (channel < 0 || static_cast<usize>(channel) >= voices_.size()) return;
    Voice& voice = voices_[static_cast<usize>(channel)];
    voice.active = false;
    voice.samples = nullptr;
    voice.cursor = 0;
}

void AudioMixer::stop_sound(i32 sound) noexcept {
    for (Voice& voice : voices_) {
        if (voice.active && voice.sound == sound) {
            voice.active = false;
            voice.samples = nullptr;
            voice.cursor = 0;
        }
    }
}

void AudioMixer::stop_all() noexcept {
    for (Voice& voice : voices_) {
        voice.active = false;
        voice.samples = nullptr;
        voice.cursor = 0;
    }
}

void AudioMixer::set_master_volume(f32 volume) noexcept { master_ = clamp_volume(volume); }

usize AudioMixer::active_channels() const noexcept {
    usize count = 0;
    for (const Voice& voice : voices_) {
        if (voice.active) ++count;
    }
    return count;
}

void AudioMixer::mix(i16* out, usize frames) noexcept {
    if (out == nullptr) return;

    for (usize frame = 0; frame < frames; ++frame) {
        f32 left = 0.0f;
        f32 right = 0.0f;

        for (Voice& voice : voices_) {
            if (!voice.active) continue;

            if (voice.cursor >= voice.frames) {
                // Only a looping voice can wrap: a one-shot is retired as soon
                // as its last frame is consumed, below.
                voice.cursor = 0;
            }

            const f32 gain = voice.volume * master_;
            const usize base = voice.cursor * static_cast<usize>(voice.channels);
            if (voice.channels == 1) {
                const f32 value = static_cast<f32>(voice.samples[base]) * gain;
                left += value;
                right += value;
            } else {
                left += static_cast<f32>(voice.samples[base]) * gain;
                right += static_cast<f32>(voice.samples[base + 1]) * gain;
            }

            ++voice.cursor;
            // Retire on the frame that finishes the clip, not one frame later:
            // otherwise a finished sound still counts as active, and a caller
            // that just consumed the whole buffer sees a voice it cannot hear.
            if (!voice.loop && voice.cursor >= voice.frames) {
                voice.active = false;
                voice.samples = nullptr;
                voice.cursor = 0;
            }
        }

        out[frame * 2] = to_pcm(left);
        out[frame * 2 + 1] = to_pcm(right);
    }
}

}  // namespace isaec::engine
