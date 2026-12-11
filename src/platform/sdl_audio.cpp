#include "isaec/platform/sdl_audio.hpp"

#include <SDL.h>

#include <algorithm>
#include <cstdint>

namespace isaec::platform {

namespace {

// 1024 frames at 48 kHz is ~21 ms: long enough that a scheduling hiccup does
// not underrun, short enough that a stop() is heard promptly.
constexpr int kDeviceSamples = 1024;

SDL_AudioDeviceID id_of(void* device) noexcept {
    return static_cast<SDL_AudioDeviceID>(reinterpret_cast<std::uintptr_t>(device));
}

}  // namespace

SdlAudio::SdlAudio(bool open_device) : want_device_(open_device) {}

SdlAudio::~SdlAudio() { release_device(); }

void SdlAudio::sdl_callback(void* userdata, u8* stream, int length) noexcept {
    auto* self = static_cast<SdlAudio*>(userdata);
    if (self == nullptr || stream == nullptr || length <= 0) return;

    const usize frames = static_cast<usize>(length) / (sizeof(i16) * 2u);
    self->pull(reinterpret_cast<i16*>(stream), frames);
    self->callback_frames_ += static_cast<u64>(frames);
}

void SdlAudio::pull(i16* out, usize frames) noexcept { mixer_.mix(out, frames); }

void SdlAudio::lock() noexcept {
    if (device_ != nullptr) SDL_LockAudioDevice(id_of(device_));
}

void SdlAudio::unlock() noexcept {
    if (device_ != nullptr) SDL_UnlockAudioDevice(id_of(device_));
}

void SdlAudio::release_device() noexcept {
    if (device_ == nullptr) return;
    const SDL_AudioDeviceID id = id_of(device_);
    device_ = nullptr;
    SDL_CloseAudioDevice(id);
}

void SdlAudio::release_audio() noexcept {
    if (owns_audio_init_) {
        SDL_QuitSubSystem(SDL_INIT_AUDIO);
        owns_audio_init_ = false;
    }
}

bool SdlAudio::initialize(i32 sample_rate, i32 channels) {
    if (sample_rate <= 0 || channels != 2) return false;
    shutdown();

    if (!want_device_) {
        // Device-less mode exists for tests: the mixing path is the real one,
        // only the callback that consumes it is absent.
        sample_rate_ = sample_rate;
        channels_ = channels;
        return true;
    }

    if ((SDL_WasInit(SDL_INIT_AUDIO) & SDL_INIT_AUDIO) == 0) {
        if (SDL_InitSubSystem(SDL_INIT_AUDIO) != 0) return false;
        owns_audio_init_ = true;
    }

    SDL_AudioSpec want{};
    want.freq = sample_rate;
    want.format = AUDIO_S16SYS;
    want.channels = static_cast<Uint8>(channels);
    want.samples = static_cast<Uint16>(kDeviceSamples);
    want.callback = &SdlAudio::sdl_callback;
    want.userdata = this;

    SDL_AudioSpec have{};
    const SDL_AudioDeviceID id = SDL_OpenAudioDevice(nullptr, 0, &want, &have, 0);
    if (id == 0) {
        release_audio();
        return false;
    }

    // The engine's output format is a contract, not a preference: if the device
    // would give a different rate or layout, refuse rather than play at the
    // wrong pitch. allowed_changes=0 should already fail this way; the check
    // keeps the contract true if SDL ever reports an adapted spec instead.
    if (have.format != AUDIO_S16SYS || have.channels != 2 || have.freq != sample_rate) {
        SDL_CloseAudioDevice(id);
        release_audio();
        return false;
    }

    device_ = reinterpret_cast<void*>(static_cast<std::uintptr_t>(id));
    sample_rate_ = sample_rate;
    channels_ = channels;
    SDL_PauseAudioDevice(id, 0);
    return true;
}

void SdlAudio::shutdown() noexcept {
    release_device();
    mixer_.stop_all();
    sounds_.clear();
    sample_rate_ = 0;
    channels_ = 0;
    next_handle_ = 1;
    release_audio();
}

SdlAudio::Entry* SdlAudio::find(i32 sound) noexcept {
    for (auto& entry : sounds_) {
        if (entry->handle == sound) return entry.get();
    }
    return nullptr;
}

i32 SdlAudio::create_sound(const engine::AudioClip& clip) {
    if (sample_rate_ == 0) return -1;
    if (clip.samples == nullptr || clip.frames == 0) return -1;
    if (clip.channels != 1 && clip.channels != 2) return -1;
    // No resampler yet, and pretending otherwise would play a clip at the wrong
    // pitch, which is worse than refusing it.
    if (clip.sample_rate != sample_rate_) return -1;

    auto entry = std::make_unique<Entry>();
    entry->handle = next_handle_++;
    entry->frames = clip.frames;
    entry->channels = clip.channels;
    entry->sample_rate = clip.sample_rate;
    const usize values = clip.frames * static_cast<usize>(clip.channels);
    entry->pcm.assign(clip.samples, clip.samples + values);

    const i32 handle = entry->handle;
    sounds_.push_back(std::move(entry));
    return handle;
}

void SdlAudio::destroy_sound(i32 sound) noexcept {
    lock();
    mixer_.stop_sound(sound);
    sounds_.erase(std::remove_if(sounds_.begin(), sounds_.end(),
                                 [sound](const std::unique_ptr<Entry>& entry) {
                                     return entry->handle == sound;
                                 }),
                  sounds_.end());
    unlock();
}

i32 SdlAudio::play(i32 sound, f32 volume, bool loop) {
    lock();
    Entry* entry = find(sound);
    if (entry == nullptr) {
        unlock();
        return -1;
    }
    const i32 channel = mixer_.play(entry->pcm.data(), entry->frames, entry->channels, sound,
                                    volume, loop);
    unlock();
    return channel;
}

void SdlAudio::stop(i32 channel) noexcept {
    lock();
    mixer_.stop(channel);
    unlock();
}

void SdlAudio::stop_all() noexcept {
    lock();
    mixer_.stop_all();
    unlock();
}

void SdlAudio::set_master_volume(f32 volume) {
    lock();
    mixer_.set_master_volume(volume);
    unlock();
}

}  // namespace isaec::platform
