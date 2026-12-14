#include "isaec/engine/asset_provider.hpp"

#include <algorithm>
#include <cstdio>
#include <optional>
#include <utility>

namespace isaec::engine {
namespace {

bool valid_archive_name(std::string_view name) {
    if (name.empty()) return false;
    if (name.find('/') != std::string_view::npos) return false;
    if (name.find('\\') != std::string_view::npos) return false;
    if (name.find("..") != std::string_view::npos) return false;
    return true;
}

std::string hex_hash(u32 value) {
    char text[11];
    std::snprintf(text, sizeof text, "0x%08x", value);
    return text;
}

// A sheet path is relative to the document that declares it, and the shipped
// document spells its sheets with a leading capital ("characters/..."), which
// resource_name_hash folds away. Candidates are ordered most specific first; the
// bare path is last so a caller that passes a full resource path still works.
std::vector<std::string> sheet_candidates(const std::string& document_dir,
                                          const std::string& path) {
    std::vector<std::string> candidates;
    const auto add = [&candidates](const std::string& candidate) {
        for (const std::string& existing : candidates) {
            if (existing == candidate) return;
        }
        candidates.push_back(candidate);
    };
    if (path.rfind("resources/", 0) == 0) {
        add(path);
        return candidates;
    }
    if (!document_dir.empty()) add(document_dir + "/" + path);
    add("resources/gfx/" + path);
    add("resources/" + path);
    add(path);
    return candidates;
}

std::optional<usize> find_entry(const data::Archive& archive,
                                const std::vector<std::string>& candidates) {
    const auto& entries = archive.entries();
    for (const std::string& candidate : candidates) {
        const u32 hash = data::resource_name_hash(candidate);
        for (usize i = 0; i < entries.size(); ++i) {
            if (entries[i].name_hash == hash) return i;
        }
    }
    return std::nullopt;
}

}  // namespace

const char* asset_error_name(AssetError error) noexcept {
    switch (error) {
        case AssetError::none: return "none";
        case AssetError::install_missing: return "install_missing";
        case AssetError::archive_missing: return "archive_missing";
        case AssetError::invalid_archive_name: return "invalid_archive_name";
        case AssetError::resource_missing: return "resource_missing";
        case AssetError::decode_failed: return "decode_failed";
        case AssetError::unsupported_mode: return "unsupported_mode";
        case AssetError::malformed_asset: return "malformed_asset";
    }
    return "unknown";
}

AssetProvider::AssetProvider(std::filesystem::path install_root)
    : install_root_(std::move(install_root)),
      packed_root_(install_root_ / "resources" / "packed") {}

bool AssetProvider::fail(AssetError error, std::string message) {
    error_ = error;
    message_ = std::move(message);
    return false;
}

bool AssetProvider::open() {
    if (opened_) return true;
    std::error_code ignored;
    if (!std::filesystem::is_directory(packed_root_, ignored)) {
        return fail(AssetError::install_missing,
                    "install missing: " + packed_root_.string() +
                        " is not a directory (expected <root>/resources/packed)");
    }
    opened_ = true;
    error_ = AssetError::none;
    message_.clear();
    return true;
}

void AssetProvider::close() {
    archives_.clear();
    opened_ = false;
}

data::Archive* AssetProvider::archive_for(std::string_view name) {
    const std::string key(name);
    if (!valid_archive_name(key)) {
        fail(AssetError::invalid_archive_name,
             "invalid archive name \"" + key + "\": expected a bare file name inside " +
                 packed_root_.string());
        return nullptr;
    }
    const auto cached = archives_.find(key);
    if (cached != archives_.end()) return cached->second.get();

    const std::filesystem::path path = packed_root_ / key;
    std::error_code ignored;
    if (!std::filesystem::is_regular_file(path, ignored)) {
        fail(AssetError::archive_missing,
             "archive missing: " + path.string() + " does not exist");
        return nullptr;
    }
    auto archive = std::make_unique<data::Archive>();
    if (!archive->open(path)) {
        fail(AssetError::archive_missing, "archive " + key + ": " + archive->error());
        return nullptr;
    }
    data::Archive* raw = archive.get();
    archives_.emplace(key, std::move(archive));
    return raw;
}

bool AssetProvider::read_entry(std::string_view archive_name, usize entry,
                               std::vector<u8>& out) {
    if (!open()) return false;
    data::Archive* archive = archive_for(archive_name);
    if (archive == nullptr) return false;
    if (entry >= archive->entries().size()) {
        return fail(AssetError::resource_missing,
                    "archive " + std::string(archive_name) + " has " +
                        std::to_string(archive->entries().size()) + " entries; index " +
                        std::to_string(entry) + " is out of range");
    }
    const u8 mode = archive->mode();
    if (mode != data::kModeAssets && mode != data::kModeLzw && mode != data::kModePrng) {
        return fail(AssetError::unsupported_mode,
                    "archive " + std::string(archive_name) + " uses unknown codec mode " +
                        std::to_string(static_cast<unsigned>(mode)));
    }
    out.clear();
    if (!archive->decode(entry, out)) {
        return fail(AssetError::decode_failed,
                    "archive " + std::string(archive_name) + " entry " +
                        std::to_string(entry) + ": " + archive->error());
    }
    error_ = AssetError::none;
    message_.clear();
    return true;
}

bool AssetProvider::read(std::string_view archive_name, std::string_view path,
                         std::vector<u8>& out) {
    if (!open()) return false;
    if (path.empty()) {
        return fail(AssetError::resource_missing, "empty resource path");
    }
    data::Archive* archive = archive_for(archive_name);
    if (archive == nullptr) return false;

    const u32 hash = data::resource_name_hash(std::string(path));
    std::optional<usize> found;
    const auto& entries = archive->entries();
    for (usize i = 0; i < entries.size(); ++i) {
        if (entries[i].name_hash == hash) {
            found = i;
            break;
        }
    }
    if (!found) {
        return fail(AssetError::resource_missing,
                    "resource missing: " + std::string(path) + " (" + hex_hash(hash) +
                        ") is not in " + std::string(archive_name) + " (" +
                        std::to_string(entries.size()) + " entries)");
    }
    return read_entry(archive_name, *found, out);
}

bool AssetProvider::read_image(std::string_view archive_name, std::string_view path,
                               data::Image& out) {
    std::vector<u8> bytes;
    if (!read(archive_name, path, bytes)) return false;
    const auto image = data::decode_png(bytes.data(), bytes.size());
    if (!image) {
        return fail(AssetError::decode_failed,
                    "decode failed: " + std::string(path) + " in " +
                        std::string(archive_name) + " is not a decodable PNG (" +
                        std::to_string(bytes.size()) + " bytes)");
    }
    out = *image;
    error_ = AssetError::none;
    message_.clear();
    return true;
}

bool AssetProvider::read_anm2(std::string_view archive_name, std::string_view path,
                              Anm2Asset& out,
                              const std::vector<std::string>& sheet_archives) {
    out = Anm2Asset{};
    std::vector<u8> document_bytes;
    if (!read(archive_name, path, document_bytes)) return false;

    std::string parse_error;
    if (!data::parse_anm2(document_bytes.data(), document_bytes.size(), out.document,
                          parse_error)) {
        return fail(AssetError::malformed_asset,
                    "malformed asset: " + std::string(path) + " in " +
                        std::string(archive_name) + " is not an ANM2 document: " + parse_error);
    }

    const std::string document(path);
    const std::size_t slash = document.find_last_of('/');
    const std::string document_dir =
        slash == std::string::npos ? std::string() : document.substr(0, slash);

    usize sheet_count = 0;
    for (const data::Anm2Spritesheet& sheet : out.document.spritesheets) {
        if (sheet.id < 0) {
            return fail(AssetError::malformed_asset,
                        "malformed asset: " + document + " declares negative spritesheet id " +
                            std::to_string(sheet.id));
        }
        sheet_count = std::max(sheet_count, static_cast<usize>(sheet.id) + 1);
    }
    out.sheets.resize(sheet_count);
    out.sheet_bytes.assign(sheet_count, 0);
    out.document_bytes = document_bytes.size();

    data::Archive* document_archive = archive_for(archive_name);
    if (document_archive == nullptr) return false;

    for (const data::Anm2Spritesheet& sheet : out.document.spritesheets) {
        const std::vector<std::string> candidates = sheet_candidates(document_dir, sheet.path);
        data::Archive* source = nullptr;
        std::optional<usize> entry;

        if (const auto found = find_entry(*document_archive, candidates)) {
            source = document_archive;
            entry = found;
        } else {
            for (const std::string& name : sheet_archives) {
                if (name == archive_name) continue;
                if (!valid_archive_name(name)) {
                    return fail(AssetError::invalid_archive_name,
                                "invalid archive name \"" + name +
                                    "\": expected a bare file name inside " +
                                    packed_root_.string());
                }
                // An archive that is simply not installed cannot be the sheet's
                // source; skipping it keeps the final error about the sheet
                // rather than about an optional archive nobody asked for.
                std::error_code ignored;
                if (archives_.find(name) == archives_.end() &&
                    !std::filesystem::is_regular_file(packed_root_ / name, ignored)) {
                    continue;
                }
                data::Archive* candidate_archive = archive_for(name);
                if (candidate_archive == nullptr) return false;
                if (const auto found = find_entry(*candidate_archive, candidates)) {
                    source = candidate_archive;
                    entry = found;
                    break;
                }
            }
        }

        if (source == nullptr || !entry) {
            std::string searched(archive_name);
            for (const std::string& name : sheet_archives) {
                if (name != archive_name) searched += ", " + name;
            }
            return fail(AssetError::resource_missing,
                        "resource missing: sheet id " + std::to_string(sheet.id) + " \"" +
                            sheet.path + "\" declared by " + document + " was not found in " +
                            searched);
        }

        std::vector<u8> sheet_bytes;
        if (!source->decode(*entry, sheet_bytes)) {
            return fail(AssetError::decode_failed,
                        "decode failed: sheet id " + std::to_string(sheet.id) + " \"" +
                            sheet.path + "\" entry " + std::to_string(*entry) + ": " +
                            source->error());
        }
        auto decoded = data::decode_png(sheet_bytes.data(), sheet_bytes.size());
        if (!decoded) {
            return fail(AssetError::decode_failed,
                        "decode failed: sheet id " + std::to_string(sheet.id) + " \"" +
                            sheet.path + "\" entry " + std::to_string(*entry) +
                            " is not a decodable PNG");
        }
        out.sheets[static_cast<usize>(sheet.id)] = std::move(*decoded);
        out.sheet_bytes[static_cast<usize>(sheet.id)] = sheet_bytes.size();
    }

    error_ = AssetError::none;
    message_.clear();
    return true;
}

bool AssetProvider::read_sound(std::string_view archive_name, std::string_view path,
                               data::WavClip& out) {
    std::vector<u8> bytes;
    if (!read(archive_name, path, bytes)) return false;
    std::string wav_error;
    if (!data::decode_wav(bytes.data(), bytes.size(), out, wav_error)) {
        return fail(AssetError::malformed_asset,
                    "malformed asset: " + std::string(path) + " in " +
                        std::string(archive_name) + ": " + wav_error);
    }
    error_ = AssetError::none;
    message_.clear();
    return true;
}

}  // namespace isaec::engine
