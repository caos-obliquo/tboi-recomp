// Runtime asset provider: the one place that knows where the user's install is.
//
// Everything under src/ that wants game bytes asks this class by logical name.
// No SDL, no windowing, no platform header: the provider is a plain library
// object so the headless binary, the tests and a future Android frontend can all
// use the same code.
//
// Two rules shape the API:
//
//   1. An install root is configured once, and archives are addressed as bare
//      names inside `<root>/resources/packed` ("rooms.a", "graphics.a"). A name
//      with a separator, or with ".." in it, is rejected before any file is
//      touched, so a caller cannot be talked into reading outside the install.
//   2. Nothing is fabricated. A missing install, archive, resource, sheet or
//      codec mode is a typed error with a message naming what was wanted. There
//      is no silent placeholder PNG, no empty room and no zero-length sound.
//
// Resources are addressed by their full lowercased resource path
// ("resources/sfx/tear block.wav") and resolved through
// data::resource_name_hash over the archive's entry table. The shipped name
// manifest (tools/ResourceExtractor/filelist.txt) is NOT consulted: it only
// resolves 81.46% of entries, so using it would make the provider's answer
// depend on which names happen to be listed. The hash lookup needs no manifest.
//
// Archives are read eagerly and cached after the first successful open. That is
// deliberate: afterbirthp.a is 633 MB, and re-reading it per resource would cost
// more than holding it. `close()` releases the cache.

#ifndef ISAEC_ENGINE_ASSET_PROVIDER_HPP
#define ISAEC_ENGINE_ASSET_PROVIDER_HPP

#include <filesystem>
#include <memory>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

#include "isaec/data/anm2.hpp"
#include "isaec/data/archive.hpp"
#include "isaec/data/image.hpp"
#include "isaec/data/wav.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// One closed set of failure kinds, so a caller can branch on the cause without
// parsing text. `none` means the last call succeeded.
enum class AssetError {
    none,
    install_missing,      // <root>/resources/packed does not exist or is not a directory
    archive_missing,      // the named archive is absent or cannot be opened as an ARCH000 container
    invalid_archive_name, // empty, or contains '/', '\\' or ".."
    resource_missing,     // the archive holds no entry with that hash, or the index is out of range
    decode_failed,        // the container refused the entry, or the bytes are not a decodable PNG
    unsupported_mode,     // the archive's codec mode is not one this build decodes
    malformed_asset,      // decoded bytes are not a valid ANM2 document or WAV file
};

const char* asset_error_name(AssetError error) noexcept;

// A parsed ANM2 document plus the pixels for every sheet it declares. `sheets`
// is indexed by spritesheet id; an id that the document never declares stays
// empty, and every declared id is guaranteed to be present because a missing
// sheet is a hard error rather than a layer-skipping fallback.
struct Anm2Asset {
    data::Anm2 document;
    std::vector<data::Image> sheets;
    usize document_bytes = 0;              // encoded size of the ANM2 entry
    std::vector<usize> sheet_bytes;        // encoded size per spritesheet id
};

class AssetProvider {
public:
    explicit AssetProvider(std::filesystem::path install_root);

    AssetProvider(const AssetProvider&) = delete;
    AssetProvider& operator=(const AssetProvider&) = delete;

    // Validates <root>/resources/packed. Called implicitly by every read, so a
    // caller that wants the install checked before doing other work can call it
    // directly. Idempotent.
    bool open();

    // Drops every cached archive. The install root is kept.
    void close();

    const std::filesystem::path& install_root() const noexcept { return install_root_; }
    const std::filesystem::path& packed_root() const noexcept { return packed_root_; }

    AssetError error() const noexcept { return error_; }
    const std::string& message() const noexcept { return message_; }

    // One entry by index. Used for rooms.a, whose stage lists are addressed by
    // index because a room list is not a named resource.
    bool read_entry(std::string_view archive_name, usize entry, std::vector<u8>& out);

    // One named resource. `path` is the full resource path including extension.
    bool read(std::string_view archive_name, std::string_view path, std::vector<u8>& out);

    bool read_image(std::string_view archive_name, std::string_view path, data::Image& out);

    // Parses an ANM2 document and decodes every sheet it declares. Sheets are
    // searched for in the document's own archive first, then in each name in
    // `sheet_archives` (default: graphics.a, which is where the shipped player
    // document's sheets live). Sheet paths are relative to the document unless
    // they already carry a resources/ prefix.
    bool read_anm2(std::string_view archive_name, std::string_view path, Anm2Asset& out,
                   const std::vector<std::string>& sheet_archives = {"graphics.a"});

    bool read_sound(std::string_view archive_name, std::string_view path, data::WavClip& out);

private:
    // Returns a cached archive, opening it on first use. Sets the typed error on
    // any failure.
    data::Archive* archive_for(std::string_view name);

    bool fail(AssetError error, std::string message);

    std::filesystem::path install_root_;
    std::filesystem::path packed_root_;
    std::unordered_map<std::string, std::unique_ptr<data::Archive>> archives_;
    bool opened_ = false;
    AssetError error_ = AssetError::none;
    std::string message_;
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_ASSET_PROVIDER_HPP
