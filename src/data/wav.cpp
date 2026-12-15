#include "isaec/data/wav.hpp"

#include <cstdio>
#include <cstring>
#include <string>

namespace isaec::data {
namespace {

u16 read_u16le(const u8* at) {
    return static_cast<u16>(static_cast<u16>(at[0]) | (static_cast<u16>(at[1]) << 8));
}

u32 read_u32le(const u8* at) {
    return static_cast<u32>(at[0]) | (static_cast<u32>(at[1]) << 8) |
           (static_cast<u32>(at[2]) << 16) | (static_cast<u32>(at[3]) << 24);
}

bool fourcc_is(const u8* at, const char* id) {
    return std::memcmp(at, id, 4) == 0;
}

// Chunk ids are four raw bytes; printable ones are quoted, the rest are shown
// as hex so an error names the chunk that actually went wrong.
std::string fourcc_label(const u8* at) {
    std::string label;
    label.reserve(9);
    label.push_back('\'');
    bool printable = true;
    for (int i = 0; i < 4; ++i) {
        if (at[i] < 0x20 || at[i] > 0x7E) printable = false;
    }
    if (printable) {
        label.append(reinterpret_cast<const char*>(at), 4);
    } else {
        char hex[12];
        std::snprintf(hex, sizeof hex, "0x%02x%02x%02x%02x", at[0], at[1], at[2], at[3]);
        label.append(hex);
    }
    label.push_back('\'');
    return label;
}

// 16-bit PCM only: 1 or 2 channels. Everything else is refused by name.
inline constexpr u16 kFormatPcm = 1;
inline constexpr u16 kBitsPcm16 = 16;

}  // namespace

bool decode_wav(const u8* data, usize size, WavClip& out, std::string& error) {
    out = WavClip{};
    error.clear();

    if (data == nullptr || size < 12) {
        error = "wav: shorter than a 12-byte RIFF header";
        return false;
    }
    if (!fourcc_is(data, "RIFF") || !fourcc_is(data + 8, "WAVE")) {
        error = "wav: not a RIFF/WAVE file";
        return false;
    }
    // The RIFF size field counts everything after itself, so the declared end is
    // 8 + size. A larger declaration means the file is truncated; reading past
    // it would turn a short file into undefined behaviour.
    const usize declared_end = 8 + static_cast<usize>(read_u32le(data + 4));
    if (declared_end > size) {
        error = "wav: RIFF declares " + std::to_string(declared_end) + " bytes but only " +
                std::to_string(size) + " are present";
        return false;
    }

    bool have_fmt = false;
    bool have_data = false;
    u16 format = 0;
    u16 channels = 0;
    u16 block_align = 0;
    u16 bits = 0;
    u32 sample_rate = 0;
    std::vector<u8> pcm;

    usize at = 12;
    while (at + 8 <= declared_end) {
        const u8* id = data + at;
        const u32 chunk_size = read_u32le(data + at + 4);
        const usize payload = at + 8;
        if (static_cast<usize>(chunk_size) > declared_end - payload) {
            error = "wav: chunk " + fourcc_label(id) + " declares " +
                    std::to_string(chunk_size) + " bytes with only " +
                    std::to_string(declared_end - payload) + " left";
            return false;
        }
        if (fourcc_is(id, "fmt ")) {
            if (chunk_size < 16) {
                error = "wav: fmt chunk is " + std::to_string(chunk_size) +
                        " bytes, need at least 16";
                return false;
            }
            format = read_u16le(data + payload);
            channels = read_u16le(data + payload + 2);
            sample_rate = read_u32le(data + payload + 4);
            block_align = read_u16le(data + payload + 12);
            bits = read_u16le(data + payload + 14);
            have_fmt = true;
        } else if (fourcc_is(id, "data")) {
            pcm.assign(data + payload, data + payload + chunk_size);
            have_data = true;
        }
        // RIFF chunks are word aligned: an odd payload is followed by one pad
        // byte that is not counted in the chunk size.
        at = payload + static_cast<usize>(chunk_size) + (chunk_size & 1u);
    }

    if (!have_fmt) {
        error = "wav: no fmt chunk";
        return false;
    }
    if (format != kFormatPcm) {
        error = "wav: format " + std::to_string(format) +
                " is not PCM (1); compressed and float samples are not supported";
        return false;
    }
    if (bits != kBitsPcm16) {
        error = "wav: " + std::to_string(bits) + "-bit samples are not supported, expected 16";
        return false;
    }
    if (channels != 1 && channels != 2) {
        error = "wav: " + std::to_string(channels) +
                " channels is not supported, expected mono or stereo";
        return false;
    }
    if (sample_rate == 0) {
        error = "wav: sample rate is zero";
        return false;
    }
    if (!have_data) {
        error = "wav: no data chunk";
        return false;
    }
    if (pcm.empty()) {
        error = "wav: data chunk is empty";
        return false;
    }
    const usize frame_bytes = static_cast<usize>(channels) * 2;
    if (block_align != frame_bytes) {
        error = "wav: block alignment " + std::to_string(block_align) +
                " does not match " + std::to_string(channels) + "-channel 16-bit frames (" +
                std::to_string(frame_bytes) + ")";
        return false;
    }
    if (pcm.size() % frame_bytes != 0) {
        error = "wav: data chunk of " + std::to_string(pcm.size()) +
                " bytes is not a whole number of frames";
        return false;
    }

    const usize sample_count = pcm.size() / 2;
    out.samples.resize(sample_count);
    for (usize i = 0; i < sample_count; ++i) {
        out.samples[i] = static_cast<i16>(read_u16le(pcm.data() + i * 2));
    }
    out.channels = channels;
    out.sample_rate = sample_rate;
    out.frames = out.samples.size() / channels;
    return true;
}

}  // namespace isaec::data
