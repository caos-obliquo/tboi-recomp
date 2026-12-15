// RIFF/WAVE decoder tests.
//
// Fixtures are assembled in memory from a tiny chunk writer rather than checked
// in as binary blobs: the M1 requirement is "one shipped 16-bit PCM sound", so
// the cases that matter are the shape of the container (chunk order, odd-size
// padding, truncation) and the bit depths the decoder must refuse. No game bytes
// are involved, and a failure points at the decoder instead of at a fixture.

#include "test_harness.hpp"

#include <cstdint>
#include <string>
#include <utility>
#include <vector>

#include "isaec/data/wav.hpp"
#include "isaec/platform/types.hpp"

using isaec::i16;
using isaec::u8;
using isaec::u16;
using isaec::u32;
using isaec::usize;
using isaec::data::decode_wav;
using isaec::data::WavClip;

namespace {

void put_u16le(std::vector<u8>& out, u16 value) {
    out.push_back(static_cast<u8>(value & 0xFFu));
    out.push_back(static_cast<u8>((value >> 8) & 0xFFu));
}

void put_u32le(std::vector<u8>& out, u32 value) {
    out.push_back(static_cast<u8>(value & 0xFFu));
    out.push_back(static_cast<u8>((value >> 8) & 0xFFu));
    out.push_back(static_cast<u8>((value >> 16) & 0xFFu));
    out.push_back(static_cast<u8>((value >> 24) & 0xFFu));
}

void put_id(std::vector<u8>& out, const char* id) {
    for (int i = 0; i < 4; ++i) out.push_back(static_cast<u8>(id[i]));
}

void put_chunk(std::vector<u8>& out, const char* id, const std::vector<u8>& payload) {
    put_id(out, id);
    put_u32le(out, static_cast<u32>(payload.size()));
    out.insert(out.end(), payload.begin(), payload.end());
    // RIFF pads odd chunks with one byte that the size field does not count.
    if ((payload.size() & 1u) != 0) out.push_back(0x00);
}

std::vector<u8> pcm16(std::initializer_list<i16> samples) {
    std::vector<u8> bytes;
    bytes.reserve(samples.size() * 2);
    for (i16 sample : samples) put_u16le(bytes, static_cast<u16>(sample));
    return bytes;
}

struct WavOptions {
    u16 format = 1;
    u16 channels = 1;
    u32 rate = 44100;
    u16 bits = 16;
    u16 block_align = 0;  // 0 derives channels * 2
    bool include_fmt = true;
    bool include_data = true;
    std::vector<u8> pcm;
    std::vector<std::pair<std::string, std::vector<u8>>> before_fmt;
    std::vector<std::pair<std::string, std::vector<u8>>> before_data;
};

std::vector<u8> build(const WavOptions& options) {
    std::vector<u8> body;
    for (const auto& chunk : options.before_fmt) {
        put_chunk(body, chunk.first.c_str(), chunk.second);
    }
    if (options.include_fmt) {
        std::vector<u8> fmt;
        put_u16le(fmt, options.format);
        put_u16le(fmt, options.channels);
        put_u32le(fmt, options.rate);
        put_u32le(fmt, options.rate * options.channels * 2u);
        put_u16le(fmt, options.block_align != 0 ? options.block_align
                                                : static_cast<u16>(options.channels * 2));
        put_u16le(fmt, options.bits);
        put_chunk(body, "fmt ", fmt);
    }
    for (const auto& chunk : options.before_data) {
        put_chunk(body, chunk.first.c_str(), chunk.second);
    }
    if (options.include_data) put_chunk(body, "data", options.pcm);

    std::vector<u8> file;
    put_id(file, "RIFF");
    put_u32le(file, static_cast<u32>(body.size() + 4));
    put_id(file, "WAVE");
    file.insert(file.end(), body.begin(), body.end());
    return file;
}

bool decode(const std::vector<u8>& file, WavClip& out, std::string& error) {
    return decode_wav(file.data(), file.size(), out, error);
}

}  // namespace

ISAEC_TEST(wav_decodes_mono_16_bit_pcm) {
    WavOptions options;
    options.pcm = pcm16({1, -2, 32767, -32768});
    const std::vector<u8> file = build(options);

    WavClip clip;
    std::string error;
    REQUIRE(decode(file, clip, error));
    CHECK(error.empty());
    CHECK(clip.channels == 1);
    CHECK(clip.sample_rate == 44100);
    CHECK(clip.frames == 4);
    REQUIRE(clip.samples.size() == 4);
    CHECK(clip.samples[0] == 1);
    CHECK(clip.samples[1] == -2);
    CHECK(clip.samples[2] == 32767);
    CHECK(clip.samples[3] == -32768);
}

ISAEC_TEST(wav_decodes_stereo_16_bit_pcm_and_counts_frames) {
    WavOptions options;
    options.channels = 2;
    options.rate = 22050;
    options.pcm = pcm16({10, 11, 20, 21, 30, 31});

    WavClip clip;
    std::string error;
    REQUIRE(decode(build(options), clip, error));
    CHECK(clip.channels == 2);
    CHECK(clip.sample_rate == 22050);
    CHECK(clip.frames == 3);
    REQUIRE(clip.samples.size() == 6);
    CHECK(clip.samples[0] == 10);
    CHECK(clip.samples[5] == 31);
}

ISAEC_TEST(wav_skips_unknown_chunks_and_odd_size_padding) {
    WavOptions options;
    options.rate = 44100;
    options.pcm = pcm16({7, 8, 9});
    // An odd payload forces the pad byte; a decoder that ignores word alignment
    // then reads "fmt " from the middle of the next chunk id.
    options.before_fmt.push_back({"LIST", {0x49, 0x4E, 0x46, 0x4F, 0x00}});
    options.before_data.push_back({"fact", {0x03, 0x00, 0x00, 0x00}});
    options.before_data.push_back({"id3 ", {0x41}});

    WavClip clip;
    std::string error;
    REQUIRE(decode(build(options), clip, error));
    CHECK(clip.frames == 3);
    REQUIRE(clip.samples.size() == 3);
    CHECK(clip.samples[0] == 7);
    CHECK(clip.samples[2] == 9);
}

ISAEC_TEST(wav_rejects_8_bit_samples) {
    WavOptions options;
    options.bits = 8;
    options.channels = 1;
    options.block_align = 1;
    options.pcm = {0x80, 0x81, 0x82};

    WavClip clip;
    std::string error;
    CHECK(!decode(build(options), clip, error));
    CHECK(error.find("8-bit") != std::string::npos);
    CHECK(clip.samples.empty());
}

ISAEC_TEST(wav_rejects_24_and_32_bit_samples) {
    for (u16 bits : {static_cast<u16>(24), static_cast<u16>(32)}) {
        WavOptions options;
        options.bits = bits;
        options.pcm = std::vector<u8>(12, 0x00);

        WavClip clip;
        std::string error;
        if (decode(build(options), clip, error)) {
            ::isaec::test::fail_now("decode accepted " + std::to_string(bits) + "-bit PCM");
        }
        CHECK(error.find(std::to_string(bits) + "-bit") != std::string::npos);
    }
}

ISAEC_TEST(wav_rejects_float_and_compressed_formats) {
    // 3 is IEEE float, 0x11 is IMA ADPCM: both are WAVE, neither is 16-bit PCM.
    for (u16 format : {static_cast<u16>(3), static_cast<u16>(0x11)}) {
        WavOptions options;
        options.format = format;
        options.bits = 32;
        options.pcm = std::vector<u8>(16, 0x00);

        WavClip clip;
        std::string error;
        if (decode(build(options), clip, error)) {
            ::isaec::test::fail_now("decode accepted WAVE format " +
                                    std::to_string(format));
        }
        CHECK(error.find("format " + std::to_string(format)) != std::string::npos);
        CHECK(error.find("PCM") != std::string::npos);
    }
}

ISAEC_TEST(wav_rejects_a_truncated_file) {
    WavOptions options;
    options.pcm = pcm16({1, 2, 3, 4});
    std::vector<u8> file = build(options);
    file.resize(file.size() - 3);

    WavClip clip;
    std::string error;
    CHECK(!decode(file, clip, error));
    CHECK(error.find("truncated") == std::string::npos);  // it is a size overrun
    CHECK(error.find("RIFF declares") != std::string::npos);
}

ISAEC_TEST(wav_rejects_an_empty_data_chunk) {
    WavOptions options;
    options.pcm.clear();

    WavClip clip;
    std::string error;
    CHECK(!decode(build(options), clip, error));
    CHECK(error.find("empty") != std::string::npos);
}

ISAEC_TEST(wav_rejects_a_missing_fmt_or_data_chunk) {
    WavOptions no_fmt;
    no_fmt.include_fmt = false;
    no_fmt.pcm = pcm16({1});
    WavClip clip;
    std::string error;
    CHECK(!decode(build(no_fmt), clip, error));
    CHECK(error.find("fmt") != std::string::npos);

    WavOptions no_data;
    no_data.include_data = false;
    CHECK(!decode(build(no_data), clip, error));
    CHECK(error.find("data") != std::string::npos);
}

ISAEC_TEST(wav_rejects_a_data_chunk_that_is_not_whole_frames) {
    WavOptions options;
    options.pcm = {0x01, 0x02, 0x03};  // three bytes cannot hold a 16-bit sample
    WavClip clip;
    std::string error;
    CHECK(!decode(build(options), clip, error));
    CHECK(error.find("frames") != std::string::npos);
}

ISAEC_TEST(wav_rejects_a_block_align_that_disagrees_with_the_format) {
    WavOptions options;
    options.channels = 2;
    options.block_align = 2;  // stereo 16-bit frames are 4 bytes
    options.pcm = pcm16({1, 2});
    WavClip clip;
    std::string error;
    CHECK(!decode(build(options), clip, error));
    CHECK(error.find("block alignment") != std::string::npos);
}

ISAEC_TEST(wav_rejects_a_non_riff_input) {
    const std::vector<u8> not_riff = {'P', 'K', 0x03, 0x04, 0, 0, 0, 0, 0, 0, 0, 0};
    WavClip clip;
    std::string error;
    CHECK(!decode(not_riff, clip, error));
    CHECK(error.find("RIFF") != std::string::npos);

    CHECK(!decode_wav(nullptr, 0, clip, error));
    CHECK(!error.empty());
    const std::vector<u8> short_file = {'R', 'I', 'F', 'F'};
    CHECK(!decode(short_file, clip, error));
}
