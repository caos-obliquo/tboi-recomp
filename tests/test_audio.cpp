#include "test_harness.hpp"

#include "isaec/engine/audio_mixer.hpp"
#include "isaec/platform/null_audio.hpp"

#include <cmath>
#include <cstdint>
#include <limits>
#include <vector>

namespace isaec::test {

namespace {

constexpr i32 kRate = 48000;

std::vector<i16> constant_clip(usize frames, i32 channels, i16 value) {
    return std::vector<i16>(frames * static_cast<usize>(channels), value);
}

engine::AudioClip clip_of(const std::vector<i16>& pcm, usize frames, i32 channels) {
    engine::AudioClip clip;
    clip.samples = pcm.data();
    clip.frames = frames;
    clip.channels = channels;
    clip.sample_rate = kRate;
    return clip;
}

}  // namespace

ISAEC_TEST(audio_mixer_duplicates_a_mono_clip_to_both_channels) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(4, 1, 1000);
    CHECK(mixer.play(clip.data(), 4, 1, 1, 1.0f, false) == 0);

    std::vector<i16> out(8, 0);
    mixer.mix(out.data(), 4);

    for (usize frame = 0; frame < 4; ++frame) {
        CHECK(out[frame * 2] == 1000);
        CHECK(out[frame * 2 + 1] == 1000);
    }
    CHECK(mixer.active_channels() == 0);
}

ISAEC_TEST(audio_mixer_keeps_stereo_channels_separate) {
    engine::AudioMixer mixer;
    const std::vector<i16> clip = {100, 200, 300, 400};
    CHECK(mixer.play(clip.data(), 2, 2, 1, 1.0f, false) == 0);

    std::vector<i16> out(4, 0);
    mixer.mix(out.data(), 2);

    CHECK(out[0] == 100);
    CHECK(out[1] == 200);
    CHECK(out[2] == 300);
    CHECK(out[3] == 400);
}

ISAEC_TEST(audio_mixer_scales_by_voice_and_master_volume) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(1, 1, 1000);
    mixer.set_master_volume(0.5f);
    CHECK(mixer.play(clip.data(), 1, 1, 1, 0.5f, false) == 0);

    std::vector<i16> out(2, 0);
    mixer.mix(out.data(), 1);

    CHECK(out[0] == 250);
    CHECK(out[1] == 250);
}

ISAEC_TEST(audio_mixer_clamps_a_saturated_sum) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(1, 1, 30000);
    CHECK(mixer.play(clip.data(), 1, 1, 1, 1.0f, false) == 0);
    CHECK(mixer.play(clip.data(), 1, 1, 2, 1.0f, false) == 1);

    std::vector<i16> out(2, 0);
    mixer.mix(out.data(), 1);

    CHECK(out[0] == 32767);
    CHECK(out[1] == 32767);
}

ISAEC_TEST(audio_mixer_refuses_a_seventeenth_voice) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(1, 1, 1);
    for (usize i = 0; i < engine::AudioMixer::kMaxChannels; ++i) {
        CHECK(mixer.play(clip.data(), 1, 1, static_cast<i32>(i), 1.0f, false) >= 0);
    }
    CHECK(mixer.active_channels() == engine::AudioMixer::kMaxChannels);
    CHECK(mixer.play(clip.data(), 1, 1, 99, 1.0f, false) == -1);
    CHECK(mixer.active_channels() == engine::AudioMixer::kMaxChannels);
}

ISAEC_TEST(audio_mixer_reuses_a_channel_after_stop) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(2, 1, 1);
    const i32 first = mixer.play(clip.data(), 2, 1, 1, 1.0f, false);
    CHECK(first == 0);
    mixer.stop(first);
    CHECK(mixer.active_channels() == 0);
    CHECK(mixer.play(clip.data(), 2, 1, 2, 1.0f, false) == 0);
}

ISAEC_TEST(audio_mixer_stop_sound_leaves_other_voices_alone) {
    engine::AudioMixer mixer;
    const auto clip = constant_clip(2, 1, 1);
    CHECK(mixer.play(clip.data(), 2, 1, 7, 1.0f, false) == 0);
    CHECK(mixer.play(clip.data(), 2, 1, 8, 1.0f, false) == 1);

    mixer.stop_sound(7);

    CHECK(mixer.active_channels() == 1);
    CHECK(mixer.play(clip.data(), 2, 1, 9, 1.0f, false) == 0);
}

ISAEC_TEST(audio_mixer_loops_until_stopped) {
    engine::AudioMixer mixer;
    const std::vector<i16> clip = {1000, 2000};
    CHECK(mixer.play(clip.data(), 2, 1, 1, 1.0f, true) == 0);

    std::vector<i16> out(6, 0);
    mixer.mix(out.data(), 3);

    CHECK(out[0] == 1000);
    CHECK(out[2] == 2000);
    CHECK(out[4] == 1000);
    CHECK(mixer.active_channels() == 1);

    mixer.stop_all();
    CHECK(mixer.active_channels() == 0);
}

ISAEC_TEST(audio_mixer_plays_silence_with_no_voice) {
    engine::AudioMixer mixer;
    std::vector<i16> out(4, 123);
    mixer.mix(out.data(), 2);
    for (i16 value : out) CHECK(value == 0);
}

ISAEC_TEST(audio_clamp_volume_maps_nan_and_out_of_range) {
    CHECK(engine::clamp_volume(std::numeric_limits<f32>::quiet_NaN()) == 0.0f);
    CHECK(engine::clamp_volume(-1.0f) == 0.0f);
    CHECK(engine::clamp_volume(0.25f) == 0.25f);
    CHECK(engine::clamp_volume(4.0f) == 1.0f);
}

ISAEC_TEST(null_audio_requires_a_stereo_output) {
    platform::NullAudio audio;
    CHECK(!audio.initialize(kRate, 1));
    CHECK(audio.output_sample_rate() == 0);
    CHECK(audio.initialize(kRate, 2));
    CHECK(audio.output_sample_rate() == kRate);
    CHECK(audio.output_channels() == 2);
}

ISAEC_TEST(null_audio_refuses_play_before_initialize) {
    platform::NullAudio audio;
    const auto clip = constant_clip(4, 1, 500);
    CHECK(audio.create_sound(clip_of(clip, 4, 1)) == -1);
    CHECK(audio.play(1) == -1);
    CHECK(audio.refused_plays() == 1);
}

ISAEC_TEST(null_audio_counts_sounds_and_plays) {
    platform::NullAudio audio;
    CHECK(audio.initialize(kRate, 2));

    const auto clip = constant_clip(8, 1, 500);
    const i32 sound = audio.create_sound(clip_of(clip, 8, 1));
    CHECK(sound == 1);
    CHECK(audio.sounds_created() == 1);
    CHECK(audio.live_sounds() == 1);

    CHECK(audio.play(sound) == 0);
    CHECK(audio.plays() == 1);
    CHECK(audio.active_channels() == 1);

    audio.stop(0);
    CHECK(audio.stops() == 1);
    CHECK(audio.active_channels() == 0);

    audio.stop_all();
    CHECK(audio.stop_alls() == 1);

    audio.destroy_sound(sound);
    CHECK(audio.sounds_destroyed() == 1);
    CHECK(audio.live_sounds() == 0);
}

ISAEC_TEST(null_audio_refuses_malformed_clips) {
    platform::NullAudio audio;
    CHECK(audio.initialize(kRate, 2));

    engine::AudioClip empty;
    CHECK(audio.create_sound(empty) == -1);

    const auto clip = constant_clip(4, 1, 1);
    engine::AudioClip no_rate = clip_of(clip, 4, 1);
    no_rate.sample_rate = 0;
    CHECK(audio.create_sound(no_rate) == -1);

    engine::AudioClip three_channels = clip_of(clip, 4, 1);
    three_channels.channels = 3;
    CHECK(audio.create_sound(three_channels) == -1);
}

ISAEC_TEST(null_audio_destroy_sound_stops_its_voices) {
    platform::NullAudio audio;
    CHECK(audio.initialize(kRate, 2));
    const auto clip = constant_clip(8, 1, 500);
    const i32 sound = audio.create_sound(clip_of(clip, 8, 1));
    CHECK(audio.play(sound, 1.0f, true) == 0);
    CHECK(audio.active_channels() == 1);

    audio.destroy_sound(sound);

    CHECK(audio.active_channels() == 0);
    CHECK(audio.play(sound) == -1);
}

ISAEC_TEST(null_audio_refuses_a_seventeenth_voice) {
    platform::NullAudio audio;
    CHECK(audio.initialize(kRate, 2));
    const auto clip = constant_clip(8, 1, 500);
    const i32 sound = audio.create_sound(clip_of(clip, 8, 1));

    for (usize i = 0; i < engine::Audio::kMaxChannels; ++i) {
        CHECK(audio.play(sound) >= 0);
    }
    CHECK(audio.play(sound) == -1);
    CHECK(audio.refused_plays() == 1);
}

ISAEC_TEST(null_audio_shutdown_is_idempotent_and_drops_state) {
    platform::NullAudio audio;
    CHECK(audio.initialize(kRate, 2));
    const auto clip = constant_clip(8, 1, 500);
    const i32 sound = audio.create_sound(clip_of(clip, 8, 1));
    CHECK(audio.play(sound) >= 0);

    audio.shutdown();
    CHECK(audio.shutdowns() == 1);
    CHECK(audio.live_sounds() == 0);
    CHECK(audio.active_channels() == 0);
    CHECK(audio.output_sample_rate() == 0);

    audio.shutdown();
    CHECK(audio.shutdowns() == 2);

    CHECK(audio.play(sound) == -1);
}

ISAEC_TEST(null_audio_clamps_master_volume) {
    platform::NullAudio audio;
    audio.set_master_volume(-3.0f);
    CHECK(audio.master_volume() == 0.0f);
    audio.set_master_volume(0.5f);
    CHECK(audio.master_volume() == 0.5f);
    audio.set_master_volume(9.0f);
    CHECK(audio.master_volume() == 1.0f);
}

}  // namespace isaec::test
