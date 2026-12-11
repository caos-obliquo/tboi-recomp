#include "test_harness.hpp"

#include "isaec/platform/sdl_audio.hpp"

#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <thread>
#include <vector>

namespace isaec::test {

namespace {

constexpr i32 kRate = 48000;
constexpr f64 kTwoPi = 6.28318530717958647692;

// A generated tone, never a game asset: the project ships no Nicalis audio and
// the tests must not need an install.
std::vector<i16> sine_stereo(usize frames, f64 frequency, i16 amplitude) {
    std::vector<i16> pcm(frames * 2, 0);
    for (usize frame = 0; frame < frames; ++frame) {
        const f64 t = static_cast<f64>(frame) / static_cast<f64>(kRate);
        const auto value = static_cast<i16>(std::lround(std::sin(kTwoPi * frequency * t) *
                                                        static_cast<f64>(amplitude)));
        pcm[frame * 2] = value;
        pcm[frame * 2 + 1] = value;
    }
    return pcm;
}

engine::AudioClip clip_of(const std::vector<i16>& pcm, usize frames) {
    engine::AudioClip clip;
    clip.samples = pcm.data();
    clip.frames = frames;
    clip.channels = 2;
    clip.sample_rate = kRate;
    return clip;
}

}  // namespace

ISAEC_TEST(sdl_audio_reports_its_backend_and_output_format) {
    platform::SdlAudio audio(false);
    CHECK(audio.backend_name() == "sdl2");
    CHECK(!audio.device_open());
    CHECK(audio.initialize(kRate, 2));
    CHECK(audio.output_sample_rate() == kRate);
    CHECK(audio.output_channels() == 2);
    CHECK(!audio.device_open());
    CHECK(audio.callback_frames() == 0);
}

ISAEC_TEST(sdl_audio_rejects_a_mono_output) {
    platform::SdlAudio audio(false);
    CHECK(!audio.initialize(kRate, 1));
    CHECK(audio.output_sample_rate() == 0);
}

ISAEC_TEST(sdl_audio_pulls_the_expected_generated_tone) {
    platform::SdlAudio audio(false);
    CHECK(audio.initialize(kRate, 2));

    const usize frames = 480;
    const auto pcm = sine_stereo(frames, 440.0, 12000);
    const i32 sound = audio.create_sound(clip_of(pcm, frames));
    CHECK(sound == 1);
    CHECK(audio.live_sounds() == 1);
    CHECK(audio.play(sound) == 0);
    CHECK(audio.active_channels() == 1);

    std::vector<i16> out(frames * 2, 0);
    audio.pull(out.data(), frames);

    CHECK(out == pcm);
    CHECK(out[0] == out[1]);

    i16 peak = 0;
    for (i16 value : out) {
        const i16 magnitude = static_cast<i16>(value < 0 ? -value : value);
        if (magnitude > peak) peak = magnitude;
    }
    CHECK(peak == 11999 || peak == 12000);
    CHECK(audio.active_channels() == 0);
}

ISAEC_TEST(sdl_audio_refuses_a_clip_at_a_different_rate) {
    platform::SdlAudio audio(false);
    CHECK(audio.initialize(kRate, 2));
    const auto pcm = sine_stereo(8, 440.0, 1000);
    engine::AudioClip clip = clip_of(pcm, 8);
    clip.sample_rate = 44100;
    CHECK(audio.create_sound(clip) == -1);
}

ISAEC_TEST(sdl_audio_refuses_a_seventeenth_voice) {
    platform::SdlAudio audio(false);
    CHECK(audio.initialize(kRate, 2));
    const auto pcm = sine_stereo(480, 440.0, 1000);
    const i32 sound = audio.create_sound(clip_of(pcm, 480));

    for (usize i = 0; i < engine::Audio::kMaxChannels; ++i) {
        CHECK(audio.play(sound) >= 0);
    }
    CHECK(audio.play(sound) == -1);
    CHECK(audio.active_channels() == engine::Audio::kMaxChannels);
}

ISAEC_TEST(sdl_audio_destroy_sound_stops_its_voices) {
    platform::SdlAudio audio(false);
    CHECK(audio.initialize(kRate, 2));
    const auto pcm = sine_stereo(480, 440.0, 1000);
    const i32 sound = audio.create_sound(clip_of(pcm, 480));
    CHECK(audio.play(sound, 1.0f, true) == 0);

    audio.destroy_sound(sound);

    CHECK(audio.live_sounds() == 0);
    CHECK(audio.active_channels() == 0);
    CHECK(audio.play(sound) == -1);
}

ISAEC_TEST(sdl_audio_shutdown_is_idempotent) {
    platform::SdlAudio audio(false);
    CHECK(audio.initialize(kRate, 2));
    const auto pcm = sine_stereo(480, 440.0, 1000);
    const i32 sound = audio.create_sound(clip_of(pcm, 480));
    CHECK(audio.play(sound) >= 0);

    audio.shutdown();
    CHECK(audio.live_sounds() == 0);
    CHECK(audio.active_channels() == 0);
    CHECK(audio.output_sample_rate() == 0);

    audio.shutdown();
    CHECK(audio.live_sounds() == 0);
}

ISAEC_TEST(sdl_audio_runs_the_callback_through_the_dummy_driver) {
    // The dummy driver is a real SDL audio device with no hardware behind it, so
    // this asserts the callback wiring, not a speaker. It is set before SDL's
    // audio subsystem is opened, and SDL caches the driver per process.
    setenv("SDL_AUDIODRIVER", "dummy", 1);

    platform::SdlAudio audio;
    CHECK(audio.initialize(kRate, 2));
    CHECK(audio.device_open());

    const usize frames = 4800;
    const auto pcm = sine_stereo(frames, 440.0, 8000);
    const i32 sound = audio.create_sound(clip_of(pcm, frames));
    CHECK(sound == 1);
    CHECK(audio.play(sound, 1.0f, true) >= 0);

    // 100 ms is five 1024-frame callbacks at 48 kHz: enough that a silent
    // callback would be visible, short enough not to slow the suite.
    std::this_thread::sleep_for(std::chrono::milliseconds(100));

    CHECK(audio.callback_frames() > 0);
    CHECK(audio.device_open());
    audio.shutdown();
    CHECK(!audio.device_open());
}

}  // namespace isaec::test
