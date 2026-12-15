// Runtime asset provider tests.
//
// Every fixture is synthetic and built at run time: a minimal ARCH000 container
// holding generated PNG bytes and a generated ANM2 document. That keeps the
// suite runnable on a machine with no game install, and makes a failure point at
// the provider rather than at 600 MB of shipped data.
//
// The real-install case at the bottom is opt-in through ISAEC_TBOI_INSTALL. It
// is silent when the variable is unset, and fails loudly when it is set to
// anything that is not a usable install: a green run must never be ambiguous
// about whether the real assets were checked.

#include "test_harness.hpp"

#include <zlib.h>

#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <initializer_list>
#include <string>
#include <system_error>
#include <utility>
#include <vector>

#include "isaec/data/archive.hpp"
#include "isaec/data/rooms.hpp"
#include "isaec/engine/asset_provider.hpp"
#include "isaec/platform/types.hpp"

using isaec::u8;
using isaec::u16;
using isaec::u32;
using isaec::usize;
using isaec::engine::Anm2Asset;
using isaec::engine::AssetError;
using isaec::engine::AssetProvider;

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

void put_u32be(std::vector<u8>& out, u32 value) {
    out.push_back(static_cast<u8>((value >> 24) & 0xFFu));
    out.push_back(static_cast<u8>((value >> 16) & 0xFFu));
    out.push_back(static_cast<u8>((value >> 8) & 0xFFu));
    out.push_back(static_cast<u8>(value & 0xFFu));
}

void put_id(std::vector<u8>& out, const char* id) {
    for (int i = 0; i < 4; ++i) out.push_back(static_cast<u8>(id[i]));
}

// ---- archive fixture ---------------------------------------------------------

struct Slot {
    std::vector<u8> payload;
    u32 name_hash = 0;
    u32 special = 0;
    u32 checksum = 0;
    usize gap = 0;
    usize asset_size = static_cast<usize>(-1);
};

const char kMagic[7] = {'A', 'R', 'C', 'H', '0', '0', '0'};

std::vector<u8> build_archive(u8 mode, const std::vector<Slot>& slots) {
    std::vector<u8> blob;
    for (char c : kMagic) blob.push_back(static_cast<u8>(c));
    blob.push_back(mode);
    put_u32le(blob, 0);  // index offset, patched below
    put_u16le(blob, static_cast<u16>(slots.size()));

    std::vector<u32> offsets;
    for (const Slot& slot : slots) {
        offsets.push_back(static_cast<u32>(blob.size()));
        blob.insert(blob.end(), slot.payload.begin(), slot.payload.end());
        for (usize i = 0; i < slot.gap; ++i) blob.push_back(0x5A);
    }
    const u32 index_offset = static_cast<u32>(blob.size());
    blob[8] = static_cast<u8>(index_offset & 0xFFu);
    blob[9] = static_cast<u8>((index_offset >> 8) & 0xFFu);
    blob[10] = static_cast<u8>((index_offset >> 16) & 0xFFu);
    blob[11] = static_cast<u8>((index_offset >> 24) & 0xFFu);

    for (usize i = 0; i < slots.size(); ++i) {
        put_u32le(blob, slots[i].name_hash);
        put_u32le(blob, slots[i].special);
        put_u32le(blob, offsets[i]);
        const usize asset = slots[i].asset_size == static_cast<usize>(-1)
                                ? slots[i].payload.size()
                                : slots[i].asset_size;
        put_u32le(blob, static_cast<u32>(asset));
        put_u32le(blob, slots[i].checksum);
    }
    return blob;
}

// Mode 0x02 wraps a plaintext payload in a nine-byte record header. The bytes
// after it are stored in the clear, which is the arm the shipped afterbirthp.a
// entries use, and the only container mode that returns a payload verbatim.
// Mode 0x00 is not usable for fixtures: every entry is run through bogocrypt1
// keyed by its `special` hash, so a plain payload would come back transformed.
std::vector<u8> stored_record(const std::vector<u8>& payload) {
    const u32 size = static_cast<u32>(payload.size());
    std::vector<u8> record;
    put_u16le(record, static_cast<u16>(size + 5));
    record.push_back(0x00);
    record.push_back(0x80);
    record.push_back(0x01);
    put_u16le(record, static_cast<u16>(size));
    record.push_back(static_cast<u8>((~size) & 0xFFu));
    record.push_back(0xFD);
    record.insert(record.end(), payload.begin(), payload.end());
    return record;
}

usize stored_slot(std::vector<Slot>& slots, const std::string& path,
                  const std::vector<u8>& payload) {
    Slot slot;
    slot.payload = stored_record(payload);
    slot.asset_size = payload.size();
    slot.name_hash = isaec::data::resource_name_hash(path);
    slots.push_back(slot);
    return slots.size() - 1;
}

// ---- install fixture ---------------------------------------------------------

std::filesystem::path make_install(const char* name) {
    const std::filesystem::path root =
        std::filesystem::temp_directory_path() / "isaec_asset_tests" / name;
    std::error_code ignored;
    std::filesystem::remove_all(root, ignored);
    std::filesystem::create_directories(root / "resources" / "packed", ignored);
    return root;
}

void write_archive(const std::filesystem::path& root, const char* archive_name,
                   const std::vector<u8>& blob) {
    const std::filesystem::path path = root / "resources" / "packed" / archive_name;
    std::ofstream out(path, std::ios::binary | std::ios::trunc);
    out.write(reinterpret_cast<const char*>(blob.data()),
              static_cast<std::streamsize>(blob.size()));
    out.close();
}

// ---- generated PNG -----------------------------------------------------------

void append_chunk(std::vector<u8>& png, const char* type, const std::vector<u8>& data) {
    put_u32be(png, static_cast<u32>(data.size()));
    const usize start = png.size();
    put_id(png, type);
    png.insert(png.end(), data.begin(), data.end());
    const uLong crc = crc32(0, png.data() + start, static_cast<uInt>(data.size() + 4));
    put_u32be(png, static_cast<u32>(crc));
}

// A real PNG, built rather than embedded: RGBA8, no interlacing.
std::vector<u8> make_png(u32 width, u32 height, const std::vector<u8>& rgba) {
    std::vector<u8> raw;
    raw.reserve(static_cast<usize>(height) * (1 + static_cast<usize>(width) * 4));
    for (u32 y = 0; y < height; ++y) {
        raw.push_back(0);  // filter type 0
        const usize row = static_cast<usize>(y) * width * 4;
        raw.insert(raw.end(), rgba.begin() + static_cast<std::ptrdiff_t>(row),
                   rgba.begin() + static_cast<std::ptrdiff_t>(row + width * 4));
    }
    uLongf bound = compressBound(static_cast<uLong>(raw.size()));
    std::vector<u8> deflated(bound);
    if (compress2(deflated.data(), &bound, raw.data(), static_cast<uLong>(raw.size()),
                  Z_BEST_SPEED) != Z_OK) {
        ::isaec::test::fail_now("compress2 failed while building a PNG fixture");
    }
    deflated.resize(bound);

    std::vector<u8> png = {0x89, 'P', 'N', 'G', 0x0D, 0x0A, 0x1A, 0x0A};
    std::vector<u8> ihdr;
    put_u32be(ihdr, width);
    put_u32be(ihdr, height);
    ihdr.push_back(8);   // bit depth
    ihdr.push_back(6);   // colour type RGBA
    ihdr.push_back(0);   // compression
    ihdr.push_back(0);   // filter
    ihdr.push_back(0);   // interlace
    append_chunk(png, "IHDR", ihdr);
    append_chunk(png, "IDAT", deflated);
    append_chunk(png, "IEND", {});
    return png;
}

std::vector<u8> one_pixel_png() {
    return make_png(1, 1, {255, 0, 0, 255});
}

// ---- generated ANM2 document -------------------------------------------------

std::string anm2_document(const std::vector<std::string>& sheet_paths) {
    std::string xml =
        "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
        "<AnimatedActor>\n"
        "  <Info CreatedBy=\"fixture\" Fps=\"30\" Version=\"2\" />\n"
        "  <Content>\n"
        "    <Spritesheets>\n";
    for (usize i = 0; i < sheet_paths.size(); ++i) {
        xml += "      <Spritesheet Id=\"" + std::to_string(i) + "\" Path=\"" +
               sheet_paths[i] + "\" />\n";
    }
    xml += "    </Spritesheets>\n    <Layers>\n";
    for (usize i = 0; i < sheet_paths.size(); ++i) {
        xml += "      <Layer Id=\"" + std::to_string(i) + "\" Name=\"layer" +
               std::to_string(i) + "\" SpritesheetId=\"" + std::to_string(i) + "\" />\n";
    }
    xml +=
        "    </Layers>\n"
        "    <Nulls>\n"
        "      <Null Id=\"0\" Name=\"root\" Show=\"true\" />\n"
        "    </Nulls>\n"
        "    <Events>\n"
        "      <Event Id=\"0\" Name=\"attack\" />\n"
        "    </Events>\n"
        "  </Content>\n"
        "  <Animations DefaultAnimation=\"Idle\">\n"
        "    <Animation Name=\"Idle\" FrameNum=\"1\" Loop=\"true\">\n"
        "      <RootAnimation>\n"
        "        <Frame XPosition=\"0\" YPosition=\"0\" Delay=\"1\" Visible=\"true\" />\n"
        "      </RootAnimation>\n"
        "      <LayerAnimations />\n"
        "      <NullAnimations />\n"
        "      <Triggers />\n"
        "    </Animation>\n"
        "  </Animations>\n"
        "</AnimatedActor>\n";
    return xml;
}

std::vector<u8> bytes_of(const std::string& text) {
    return std::vector<u8>(text.begin(), text.end());
}

}  // namespace

ISAEC_TEST(asset_provider_reads_an_entry_and_a_named_resource) {
    const std::filesystem::path root = make_install("success");
    std::vector<Slot> slots;
    const std::vector<u8> room_list = {0x01, 0x00, 0x00, 0x00, 0xAA, 0xBB};
    stored_slot(slots, "resources/test/room.lst", room_list);
    const std::vector<u8> sound = {0x52, 0x49, 0x46, 0x46};
    stored_slot(slots, "resources/sfx/tear block.wav", sound);
    write_archive(root, "rooms.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    REQUIRE(provider.open());
    CHECK(provider.error() == AssetError::none);

    std::vector<u8> entry;
    REQUIRE(provider.read_entry("rooms.a", 0, entry));
    CHECK(entry == room_list);

    std::vector<u8> resource;
    // The lookup folds case, exactly as the archive's own hash does.
    REQUIRE(provider.read("rooms.a", "Resources/SFX/Tear Block.WAV", resource));
    CHECK(resource == sound);
    CHECK(provider.error() == AssetError::none);
}

ISAEC_TEST(asset_provider_reports_a_missing_install) {
    const std::filesystem::path root =
        std::filesystem::temp_directory_path() / "isaec_asset_tests" / "absent_install";
    std::error_code ignored;
    std::filesystem::remove_all(root, ignored);

    AssetProvider provider(root);
    CHECK(!provider.open());
    CHECK(provider.error() == AssetError::install_missing);
    CHECK(provider.message().find("resources/packed") != std::string::npos);
    // A read must not get further than the install check.
    std::vector<u8> out;
    CHECK(!provider.read_entry("rooms.a", 0, out));
    CHECK(provider.error() == AssetError::install_missing);
}

ISAEC_TEST(asset_provider_reports_a_missing_archive) {
    const std::filesystem::path root = make_install("missing_archive");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/test/a.png", {0x01});
    write_archive(root, "graphics.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    std::vector<u8> out;
    CHECK(!provider.read("sfx.a", "resources/sfx/tear block.wav", out));
    CHECK(provider.error() == AssetError::archive_missing);
    CHECK(provider.message().find("sfx.a") != std::string::npos);
}

ISAEC_TEST(asset_provider_reports_a_missing_resource) {
    const std::filesystem::path root = make_install("missing_resource");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/test/a.png", {0x01});
    write_archive(root, "graphics.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    std::vector<u8> out;
    CHECK(!provider.read("graphics.a", "resources/gfx/backdrop/01_basement.png", out));
    CHECK(provider.error() == AssetError::resource_missing);
    CHECK(provider.message().find("01_basement.png") != std::string::npos);

    // An index outside the table is the same class of failure, and says so.
    CHECK(!provider.read_entry("graphics.a", 7, out));
    CHECK(provider.error() == AssetError::resource_missing);
    CHECK(provider.message().find("out of range") != std::string::npos);
}

ISAEC_TEST(asset_provider_rejects_archive_names_that_escape_the_install) {
    const std::filesystem::path root = make_install("bad_names");
    AssetProvider provider(root);

    const char* const bad[] = {"", "../rooms.a", "sub/rooms.a", "sub\\rooms.a", "..", "a..b"};
    for (const char* name : bad) {
        std::vector<u8> out;
        if (provider.read_entry(name, 0, out)) {
            ::isaec::test::fail_now(std::string("provider accepted archive name \"") + name +
                                    "\"");
        }
        CHECK(provider.error() == AssetError::invalid_archive_name);
    }
}

ISAEC_TEST(asset_provider_reports_an_unknown_codec_mode) {
    const std::filesystem::path root = make_install("unknown_mode");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/test/a.bin", {0x01, 0x02});
    write_archive(root, "weird.a", build_archive(0x03, slots));

    AssetProvider provider(root);
    std::vector<u8> out;
    CHECK(!provider.read_entry("weird.a", 0, out));
    CHECK(provider.error() == AssetError::unsupported_mode);
    CHECK(provider.message().find("mode 3") != std::string::npos);
}

ISAEC_TEST(asset_provider_reports_an_undecodable_mode_0x02_entry) {
    const std::filesystem::path root = make_install("undecodable");
    std::vector<Slot> slots(1);
    // Same shape the container test uses: a chunk stream whose DEFLATE payload is
    // not a stream. Stored entries decode verbatim; this one is not stored.
    slots[0].payload = {0x01, 0x08, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF};
    slots[0].asset_size = 4;
    write_archive(root, "afterbirthp.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    std::vector<u8> out;
    CHECK(!provider.read_entry("afterbirthp.a", 0, out));
    CHECK(provider.error() == AssetError::decode_failed);
    CHECK(provider.message().find("0x02") != std::string::npos);
}

ISAEC_TEST(asset_provider_decodes_a_png_resource) {
    const std::filesystem::path root = make_install("png_ok");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/gfx/backdrop/01_basement.png", one_pixel_png());
    write_archive(root, "graphics.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    isaec::data::Image image;
    REQUIRE(provider.read_image("graphics.a", "resources/gfx/backdrop/01_basement.png",
                                image));
    CHECK(image.width == 1);
    CHECK(image.height == 1);
    REQUIRE(image.rgba.size() == 4);
    CHECK(image.rgba[0] == 255);
    CHECK(image.rgba[1] == 0);
}

ISAEC_TEST(asset_provider_reports_a_resource_that_is_not_a_png) {
    const std::filesystem::path root = make_install("png_bad");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/gfx/broken.png", {0x89, 0x50, 0x4E, 0x47, 0x00});
    write_archive(root, "graphics.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    isaec::data::Image image;
    CHECK(!provider.read_image("graphics.a", "resources/gfx/broken.png", image));
    CHECK(provider.error() == AssetError::decode_failed);
    CHECK(provider.message().find("PNG") != std::string::npos);
    CHECK(image.empty());
}

ISAEC_TEST(asset_provider_resolves_an_anm2_document_and_its_sheets) {
    const std::filesystem::path root = make_install("anm2_ok");
    const std::vector<u8> body_png = make_png(2, 1, {1, 2, 3, 4, 5, 6, 7, 8});
    const std::vector<u8> head_png = make_png(1, 2, {9, 10, 11, 12, 13, 14, 15, 16});
    std::vector<Slot> slots;
    stored_slot(slots, "resources/gfx/player.anm2",
                  bytes_of(anm2_document({"body.png", "head.png"})));
    stored_slot(slots, "resources/gfx/body.png", body_png);
    stored_slot(slots, "resources/gfx/head.png", head_png);
    write_archive(root, "afterbirthp.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    Anm2Asset asset;
    // The document is stored verbatim inside a mode 0x02 container, so this also
    // exercises the "stored entry decodes as-is" arm of the container.
    REQUIRE(provider.read_anm2("afterbirthp.a", "resources/gfx/player.anm2", asset));
    CHECK(asset.document.spritesheets.size() == 2);
    CHECK(asset.document.animations.size() == 1);
    CHECK(asset.document_bytes == anm2_document({"body.png", "head.png"}).size());
    REQUIRE(asset.sheets.size() == 2);
    CHECK(asset.sheets[0].width == 2);
    CHECK(asset.sheets[0].height == 1);
    CHECK(asset.sheets[1].width == 1);
    CHECK(asset.sheets[1].height == 2);
    CHECK(asset.sheet_bytes[0] == body_png.size());
    CHECK(asset.sheet_bytes[1] == head_png.size());
}

ISAEC_TEST(asset_provider_fails_hard_when_a_declared_sheet_is_missing) {
    const std::filesystem::path root = make_install("anm2_missing_sheet");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/gfx/player.anm2",
                  bytes_of(anm2_document({"body.png", "absent.png"})));
    stored_slot(slots, "resources/gfx/body.png", one_pixel_png());
    write_archive(root, "afterbirthp.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    Anm2Asset asset;
    CHECK(!provider.read_anm2("afterbirthp.a", "resources/gfx/player.anm2", asset));
    CHECK(provider.error() == AssetError::resource_missing);
    CHECK(provider.message().find("absent.png") != std::string::npos);
    CHECK(provider.message().find("sheet id 1") != std::string::npos);
}

ISAEC_TEST(asset_provider_searches_the_sheet_archive_list) {
    const std::filesystem::path root = make_install("anm2_sheet_archive");
    std::vector<Slot> document_slots;
    stored_slot(document_slots, "resources/gfx/player.anm2",
                  bytes_of(anm2_document({"body.png"})));
    write_archive(root, "afterbirthp.a", build_archive(0x02, document_slots));

    std::vector<Slot> graphics_slots;
    stored_slot(graphics_slots, "resources/gfx/body.png", one_pixel_png());
    write_archive(root, "graphics.a", build_archive(0x02, graphics_slots));

    AssetProvider provider(root);
    Anm2Asset asset;
    // The default sheet archive is graphics.a, which is where the shipped player
    // document's sheets live.
    REQUIRE(provider.read_anm2("afterbirthp.a", "resources/gfx/player.anm2", asset));
    REQUIRE(asset.sheets.size() == 1);
    CHECK(asset.sheets[0].width == 1);
    CHECK(asset.sheets[0].height == 1);
}

ISAEC_TEST(asset_provider_reports_a_document_that_is_not_anm2) {
    const std::filesystem::path root = make_install("anm2_bad");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/gfx/player.anm2", bytes_of("<not-an-actor/>"));
    write_archive(root, "afterbirthp.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    Anm2Asset asset;
    CHECK(!provider.read_anm2("afterbirthp.a", "resources/gfx/player.anm2", asset));
    CHECK(provider.error() == AssetError::malformed_asset);
    CHECK(provider.message().find("ANM2") != std::string::npos);
}

ISAEC_TEST(asset_provider_reports_a_malformed_sound) {
    const std::filesystem::path root = make_install("wav_bad");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/sfx/tear block.wav", {0x4E, 0x4F, 0x54, 0x57});
    write_archive(root, "sfx.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    isaec::data::WavClip clip;
    CHECK(!provider.read_sound("sfx.a", "resources/sfx/tear block.wav", clip));
    CHECK(provider.error() == AssetError::malformed_asset);
    CHECK(provider.message().find("wav:") != std::string::npos);
    CHECK(clip.samples.empty());
}

ISAEC_TEST(asset_provider_caches_an_archive_after_the_first_open) {
    const std::filesystem::path root = make_install("cached");
    std::vector<Slot> slots;
    stored_slot(slots, "resources/test/a.bin", {0x11, 0x22});
    write_archive(root, "rooms.a", build_archive(0x02, slots));

    AssetProvider provider(root);
    std::vector<u8> first;
    REQUIRE(provider.read_entry("rooms.a", 0, first));

    // Removing the file proves the second read is served from the cache instead
    // of reopening the container. After close() the same read must fail, which is
    // the positive control that the deletion was real.
    std::error_code removed;
    std::filesystem::remove(root / "resources" / "packed" / "rooms.a", removed);
    CHECK(!removed);

    std::vector<u8> second;
    REQUIRE(provider.read_entry("rooms.a", 0, second));
    CHECK(second == first);

    provider.close();
    std::vector<u8> third;
    CHECK(!provider.read_entry("rooms.a", 0, third));
    CHECK(provider.error() == AssetError::archive_missing);
}

// Opt-in check against a real install. Silent when ISAEC_TBOI_INSTALL is unset;
// loud when it is set to something unusable, so a CI run that claims to have
// checked the real assets cannot pass without them.
//
//   ISAEC_TBOI_INSTALL="$HOME/.local/share/Steam/steamapps/common/The Binding of Isaac Rebirth" \
//       ./build/tests/isaec_tests
ISAEC_TEST(asset_provider_loads_the_m1_assets_from_a_real_install) {
    const char* root = std::getenv("ISAEC_TBOI_INSTALL");
    if (root == nullptr || *root == '\0') return;

    AssetProvider provider(root);
    if (!provider.open()) {
        ::isaec::test::fail_now(std::string("ISAEC_TBOI_INSTALL: ") + provider.message());
    }

    std::vector<u8> room_bytes;
    if (!provider.read_entry("rooms.a", 1, room_bytes)) {
        ::isaec::test::fail_now(provider.message());
    }
    std::vector<isaec::data::Room> rooms;
    std::string error;
    if (!isaec::data::parse_rooms(room_bytes.data(), room_bytes.size(), rooms, error)) {
        ::isaec::test::fail_now("rooms.a entry 1: " + error);
    }
    if (rooms.empty()) ::isaec::test::fail_now("rooms.a entry 1 held no rooms");

    Anm2Asset player;
    if (!provider.read_anm2("afterbirthp.a", "resources/gfx/001.000_player.anm2", player)) {
        ::isaec::test::fail_now(provider.message());
    }
    for (const isaec::data::Image& sheet : player.sheets) {
        if (sheet.empty()) ::isaec::test::fail_now("player ANM2 resolved an empty sheet");
    }

    isaec::data::Image backdrop;
    if (!provider.read_image("graphics.a", "resources/gfx/backdrop/01_basement.png",
                             backdrop)) {
        ::isaec::test::fail_now(provider.message());
    }

    isaec::data::WavClip tear;
    if (!provider.read_sound("sfx.a", "resources/sfx/tear block.wav", tear)) {
        ::isaec::test::fail_now(provider.message());
    }

    std::printf("real install: rooms.a entry 1 %zu rooms; player %zu bytes, %zu sheets; "
                "floor %dx%d; sfx %u Hz %u ch %zu frames\n",
                rooms.size(), player.document_bytes, player.sheets.size(), backdrop.width,
                backdrop.height, tear.sample_rate, tear.channels, tear.frames);

    if (player.sheets.size() != 2) {
        ::isaec::test::fail_now("player ANM2 declares " +
                                std::to_string(player.sheets.size()) +
                                " sheets, the reference install declares 2");
    }
    if (tear.frames == 0 || tear.channels == 0) {
        ::isaec::test::fail_now("tear sound decoded to an empty clip");
    }
}
