// Minimal RIFF/WAVE decoder.
//
// The M1 slice plays exactly one shipped sound, and every shipped sfx.a entry
// inspected so far is plain 16-bit PCM: `resources/sfx/tear block.wav` is mono,
// 44.1 kHz, 7,196 frames. That is the whole requirement, so this decoder
// supports exactly that shape and refuses everything else by name instead of
// guessing. Sounds that need adpcm, float or another bit depth are a later
// issue, not a silently wrong buffer.
//
// Output is interleaved signed 16-bit host-order samples, which is what an
// audio backend wants to hand to a device without a conversion step.

#ifndef ISAEC_DATA_WAV_HPP
#define ISAEC_DATA_WAV_HPP

#include <string>
#include <vector>

#include "isaec/platform/types.hpp"

namespace isaec::data {

struct WavClip {
    std::vector<i16> samples;  // interleaved, channels samples per frame
    u32 channels = 0;
    u32 sample_rate = 0;
    usize frames = 0;          // samples.size() / channels
};

// Decodes the first `fmt ` and `data` chunks of a RIFF/WAVE file. Unknown
// chunks (LIST, fact, id3, ...) are skipped, including their pad byte.
//
// Returns false and fills `error` for: a short or non-RIFF/non-WAVE header, a
// declared size that runs past the buffer, a missing or short `fmt ` chunk, a
// format other than 1 (PCM), a bit depth other than 16, more than two channels,
// a zero sample rate, a missing or empty `data` chunk, a `data` chunk that is
// not a whole number of frames, or a `fmt ` chunk that disagrees with it.
//
// On failure `out` is left empty; on success `error` is cleared.
[[nodiscard]] bool decode_wav(const u8* data, usize size, WavClip& out, std::string& error);

}  // namespace isaec::data

#endif  // ISAEC_DATA_WAV_HPP
