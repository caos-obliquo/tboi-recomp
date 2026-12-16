// Windowed milestone demo.
//
// The headless binary (null_main.cpp) counts frames and draws nothing. This one
// opens a real window and draws an image. That is the whole point: it proves
// the Renderer abstraction in engine/renderer.hpp is satisfied by something
// other than the null backend, which is the condition for every later milestone
// to be visible at all.
//
// Source modes, picked by the first argument:
//
//   isaec_window <image.png> [frames] [width] [height]
//   isaec_window <archive.a> <entry-index> [frames] [width] [height]
//   isaec_window slice [width] [height] [frames]
//   isaec_window anm2 <archive.a> <anm2-entry> <png-entry> [animation|-] [frames] [width] [height]
//   isaec_window room <rooms.a> <entry> <room-index> [frames] [width] [height]
//   isaec_window walk <install-root> [room-index] [frames] [width] [height]
//   isaec_window smoke <install-root> <evidence-dir> [width] [height] [inject-failure]
//   isaec_window tone [seconds] [frequency]
//
// The archive form runs the whole pipeline inside the engine: read the ARCH000
// container, apply the entry's codec, hand the bytes to libpng, upload to the
// GPU. Nothing shells out to tools/ and nothing is pre-extracted.
//
// The anm2 form parses a shipped animation document, plays one of its
// animations, and draws every layer whose spritesheet matches the decoded PNG.
// Positions are the document's pivot positions, scaled 4x around the window
// centre; `-` selects the document's DefaultAnimation. A frames argument of 0
// runs until the window closes.
//
// The slice form is the playable white-box (the issue #79 playtesting box):
// an empty room (floor, four walls) with a controllable marker square — move
// it with arrows/WASD or the stick of XInput-shaped pad 0. Drawn with one
// procedural texture, paced to 60 Hz, Esc exits. It reads no game data and
// draws nothing Nicalis-derived. A frames argument of 0 runs until the
// window closes (the actual playtest mode); the default budget of 300 frames
// exists so headless smoke runs self-terminate.
//
// The walk form takes the game install root (the directory that contains
// resources/packed) and asks engine::AssetProvider for every M1 asset: the room
// list from rooms.a entry 1, the player ANM2 and its sheets, the basement
// backdrop and one tear sound. Missing or undecodable assets abort with a typed
// error naming the archive and resource. The drawn scene composes the real
// floor art and the player body+head at 1:1 through engine/room_scene.hpp
// (#194), and the gameplay layer -- tears, one enemy, one pickup and a health
// bar -- comes from the SDL-free engine/room_game.hpp state machine, whose
// tear-hit and pickup events play the parsed tear sound. The wall ring, the door
// openings and the spawn markers are still the #183 white box.
//
// The smoke form is that same scene driven by engine/smoke_run.hpp instead of by
// a person (#195). It forces SDL's dummy video driver before the renderer opens,
// so it needs no display; it opens no audio device; and it advances by fixed
// 60 Hz ticks with no clock, no sleep and no frame budget, so wall-clock and GPU
// speed cannot decide pass or fail. It writes <evidence-dir>/smoke.jsonl (one
// header line, one line per scripted check, one result line) and
// <evidence-dir>/smoke.bmp (the frame after the final tick), and exits 0 only
// when every check passed and both files were written, 1 otherwise. What that
// proves is the scripted rules and that the scene still draws: it is not a pixel
// or behavioural parity claim, and it does not exercise gamepad hardware. The
// optional sixth argument forces a named check to fail, so the exit-code path
// is provable rather than asserted.
//
// Argument handling mirrors null_main.cpp positionally rather than adding a
// parser, so the two binaries stay diffable.

#include "isaec/data/anm2.hpp"
#include "isaec/data/archive.hpp"
#include "isaec/data/image.hpp"
#include "isaec/data/rooms.hpp"
#include "isaec/engine/animation.hpp"
#include "isaec/engine/asset_provider.hpp"
#include "isaec/engine/framebuffer.hpp"
#include "isaec/engine/renderer.hpp"
#include "isaec/engine/room_game.hpp"
#include "isaec/engine/room_move.hpp"
#include "isaec/engine/room_scene.hpp"
#include "isaec/engine/sandbox.hpp"
#include "isaec/engine/smoke_run.hpp"
#include "isaec/platform/sdl_input.hpp"
#include "isaec/platform/sdl_renderer.hpp"
#include "isaec/platform/types.hpp"

#if ISAEC_AUDIO
#include "isaec/platform/sdl_audio.hpp"
#endif

#include <SDL_error.h>
#include <SDL_keyboard.h>
#include <SDL_surface.h>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <filesystem>
#include <cstdlib>
#include <optional>
#include <string>
#include <thread>
#include <vector>

namespace {

std::string next_arg(int argc, char** argv, int& index, const char* fallback) {
    if (index >= argc) return fallback;
    return argv[index++];
}

// Documents name spritesheets relative to `resources/gfx`, while the archive
// index keys on the full lowercased resource path. resource_name_hash already
// folds ASCII case, so hashing a candidate path resolves the sheet without
// trusting the name manifest (which does not resolve every archive).
std::optional<isaec::usize> find_path_entry(const isaec::data::Archive& archive,
                                            const std::string& path) {
    const isaec::u32 hash = isaec::data::resource_name_hash(path);
    const auto& entries = archive.entries();
    for (isaec::usize i = 0; i < entries.size(); ++i) {
        if (entries[i].name_hash == hash) return i;
    }
    return std::nullopt;
}

std::optional<isaec::usize> find_sheet_entry(const isaec::data::Archive& archive,
                                             const std::string& document_dir,
                                             const std::string& path) {
    // A sheet path is relative to the document that names it, so the document's
    // own directory is the first candidate. `resources/gfx` covers documents at
    // the graphics root; the bare path keeps the old behaviour for manifests
    // that already carry a full resource path.
    const std::string candidates[] = {path, document_dir + "/" + path,
                                      "resources/gfx/" + path,
                                      "resources/" + path};
    for (const std::string& candidate : candidates) {
        if (const auto found = find_path_entry(archive, candidate)) return found;
    }
    return std::nullopt;
}

bool ends_with(const std::string& text, const char* suffix) {
    const std::size_t n = std::char_traits<char>::length(suffix);
    return text.size() >= n && text.compare(text.size() - n, n, suffix) == 0;
}

bool read_file(const char* path, std::vector<isaec::u8>& out) {
    std::FILE* file = std::fopen(path, "rb");
    if (file == nullptr) {
        std::fprintf(stderr, "cannot open %s\n", path);
        return false;
    }
    std::fseek(file, 0, SEEK_END);
    const long size = std::ftell(file);
    std::fseek(file, 0, SEEK_SET);

    if (size <= 0) {
        std::fprintf(stderr, "%s is empty\n", path);
        std::fclose(file);
        return false;
    }

    out.resize(static_cast<isaec::usize>(size));
    const std::size_t read = std::fread(out.data(), 1, out.size(), file);
    std::fclose(file);

    if (read != out.size()) {
        std::fprintf(stderr, "short read on %s\n", path);
        return false;
    }
    return true;
}

// The optional check name the `smoke` route must force failed. It is set by the
// argument parser and read once by run_walk. It deliberately travels outside
// run_walk's arguments: the smoke route is one fixed room over one fixed script,
// and widening the signature for the one path that exists to prove exit code 1
// would affect every caller.
std::string g_smoke_inject_failure;

// JSON string escaping for the evidence log. The check details carry `->`,
// parentheses and digits, which are all safe in a JSON string, but they also
// carry names and numbers only because the script formats them; a quote, a
// backslash or a control character would produce a line a JSON reader rejects.
// Escaping is cheaper than proving those three can never appear.
std::string json_escape(const std::string& text) {
    std::string out;
    out.reserve(text.size() + 8);
    for (const char c : text) {
        switch (c) {
            case '"':
                out += "\\\"";
                break;
            case '\\':
                out += "\\\\";
                break;
            case '\n':
                out += "\\n";
                break;
            case '\r':
                out += "\\r";
                break;
            case '\t':
                out += "\\t";
                break;
            default:
                if (static_cast<unsigned char>(c) < 0x20) {
                    char escaped[8];
                    std::snprintf(escaped, sizeof escaped, "\\u%04x",
                                  static_cast<unsigned>(static_cast<unsigned char>(c)));
                    out += escaped;
                } else {
                    out += c;
                }
                break;
        }
    }
    return out;
}

bool write_text_file(const std::filesystem::path& path, const std::string& text) {
    std::FILE* file = std::fopen(path.string().c_str(), "wb");
    if (file == nullptr) {
        std::fprintf(stderr, "smoke: cannot open %s for writing\n", path.string().c_str());
        return false;
    }
    const std::size_t written = std::fwrite(text.data(), 1, text.size(), file);
    const int closed = std::fclose(file);
    if (written != text.size() || closed != 0) {
        std::fprintf(stderr, "smoke: short write on %s\n", path.string().c_str());
        return false;
    }
    return true;
}

// Writes one packed RGBA8 frame as a BMP. SdlRenderer::read_pixels hands back
// R,G,B,A byte order, so on a little-endian host the masks below name those
// bytes directly and the file holds the frame as read rather than a channel
// swap. SDL2 can write a BMP with no image library, which is why this format is
// the evidence and not a PNG.
bool write_bmp(const std::filesystem::path& path, const std::vector<isaec::u8>& rgba,
               isaec::i32 width, isaec::i32 height) {
    if (width <= 0 || height <= 0) return false;
    const isaec::usize needed =
        static_cast<isaec::usize>(width) * static_cast<isaec::usize>(height) * 4u;
    if (rgba.size() < needed) {
        std::fprintf(stderr, "smoke: frame is %zu bytes, %d x %d needs %zu\n", rgba.size(),
                     width, height, needed);
        return false;
    }

    SDL_Surface* surface = SDL_CreateRGBSurfaceFrom(
        const_cast<isaec::u8*>(rgba.data()), width, height, 32, width * 4, 0x000000ffu,
        0x0000ff00u, 0x00ff0000u, 0xff000000u);
    if (surface == nullptr) {
        std::fprintf(stderr, "smoke: CreateRGBSurfaceFrom %dx%d: %s\n", width, height,
                     SDL_GetError());
        return false;
    }
    const int saved = SDL_SaveBMP(surface, path.string().c_str());
    SDL_FreeSurface(surface);
    if (saved != 0) {
        std::fprintf(stderr, "smoke: SaveBMP %s: %s\n", path.string().c_str(),
                     SDL_GetError());
        return false;
    }
    return true;
}

}  // namespace

int run_slice(isaec::i32 width, isaec::i32 height, isaec::u64 frame_budget) {
    isaec::platform::SdlRenderer renderer("isaec-slice", width, height);
    if (!renderer.initialize(width, height)) return 1;

    // 64x64 white texture, scaled down by the renderer's 64x clamp means any
    // destination under 4096 logical px stays exactly integer-scaled.
    const std::vector<isaec::u8> white(64 * 64 * 4, 255);
    const isaec::i32 tex = renderer.create_texture(64, 64, white.data(), white.size());
    if (tex < 0) {
        renderer.shutdown();
        return 1;
    }

    const isaec::engine::Rect full{0, 0, 64, 64};
    const isaec::f32 room_x = width * 0.15f, room_y = height * 0.15f;
    const isaec::f32 room_w = width * 0.70f, room_h = height * 0.65f;
    const isaec::f32 wall = 16.0f, marker = 32.0f;
    // Playtest sandbox state: the entity is a square moved by keyboard or
    // the first XInput-shaped pad, constrained to the room's inner bounds.
    isaec::engine::SandboxPos entity{room_x + (room_w - marker) * 0.5f,
                                     room_y + (room_h - marker) * 0.5f};
    const isaec::engine::SandboxBounds bounds{room_x + wall, room_y + wall,
                                              room_w - 2.0f * wall, room_h - 2.0f * wall};
    constexpr isaec::f32 kSpeedPxPerSec = 240.0f;
    constexpr isaec::f32 kDt = 1.0f / 60.0f;  // fixed step; matches the 60 Hz pacing below
    isaec::platform::SdlGamepadSource pads;

    const isaec::engine::DrawCall floor_call{
        tex, full, room_x, room_y, room_w / 64.0f, room_h / 64.0f, 0.35f};
    const isaec::engine::DrawCall wall_left{tex, full, room_x, room_y, wall / 64.0f,
                                            room_h / 64.0f, 1.0f};
    const isaec::engine::DrawCall wall_right{tex, full, room_x + room_w - wall, room_y,
                                             wall / 64.0f, room_h / 64.0f, 1.0f};
    const isaec::engine::DrawCall wall_top{tex, full, room_x, room_y, room_w / 64.0f,
                                           wall / 64.0f, 1.0f};
    const isaec::engine::DrawCall wall_bottom{tex, full, room_x, room_y + room_h - wall,
                                              room_w / 64.0f, wall / 64.0f, 1.0f};
    isaec::engine::DrawCall marker_call{tex, full, entity.x, entity.y,
                                        marker / 64.0f, marker / 64.0f, 1.0f};

    std::printf("backend   %.*s\n", static_cast<int>(renderer.backend_name().size()),
                renderer.backend_name().data());
    std::printf("scene     white-box playtest room\n");
    std::printf("controls  arrows/WASD move; stick 0 moves (XInput); Space does nothing; Esc quits\n");
    std::printf("viewport  %d x %d\n", width, height);
    std::fflush(stdout);

    constexpr auto kFrameTime = std::chrono::microseconds(16666);
    const auto started = std::chrono::steady_clock::now();
    isaec::u64 frames = 0;
    double busy_ms = 0.0;

    while (frames < frame_budget && renderer.alive()) {
        const auto frame_started = std::chrono::steady_clock::now();

        // Sample input and advance the entity before drawing. The keyboard
        // state is edge-triggered by SDL's event pump in present() of the
        // previous frame (one frame of lag); arrows and WASD both work.
        const auto* keys = SDL_GetKeyboardState(nullptr);
        const bool kb_left = keys[SDL_SCANCODE_LEFT] != 0 || keys[SDL_SCANCODE_A] != 0;
        const bool kb_right = keys[SDL_SCANCODE_RIGHT] != 0 || keys[SDL_SCANCODE_D] != 0;
        const bool kb_up = keys[SDL_SCANCODE_UP] != 0 || keys[SDL_SCANCODE_W] != 0;
        const bool kb_down = keys[SDL_SCANCODE_DOWN] != 0 || keys[SDL_SCANCODE_S] != 0;
        pads.poll();
        const isaec::engine::GamepadState& pad = pads.states()[0];  // player 1
        const isaec::engine::SandboxMove move =
            isaec::engine::sandbox_axes(kb_left, kb_right, kb_up, kb_down, pad);
        entity = isaec::engine::sandbox_step(entity, move, bounds, marker,
                                             kSpeedPxPerSec, kDt);
        marker_call.x = entity.x;
        marker_call.y = entity.y;

        renderer.submit(floor_call);
        renderer.submit(wall_left);
        renderer.submit(wall_right);
        renderer.submit(wall_top);
        renderer.submit(wall_bottom);
        renderer.submit(marker_call);
        renderer.present();
        ++frames;

        const auto spent = std::chrono::steady_clock::now() - frame_started;
        busy_ms += std::chrono::duration<double, std::milli>(spent).count();
        if (spent < kFrameTime) std::this_thread::sleep_for(kFrameTime - spent);
    }

    const double elapsed =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();

    renderer.destroy_texture(tex);
    renderer.shutdown();

    std::printf("frames    %lld\n", static_cast<long long>(frames));
    std::printf("elapsed   %.3f s\n", elapsed);
    std::printf("pacing    avg=%.3f ms est=%.2f Hz\n", busy_ms / static_cast<double>(frames),
                static_cast<double>(frames) / elapsed);
    std::printf("draws     %lld\n", static_cast<long long>(renderer.draw_calls()));
    std::printf("presented %lld\n", static_cast<long long>(renderer.presented()));
    std::printf("textures  %lld live\n", static_cast<long long>(renderer.live_textures()));
    return 0;
}

// Draw one room parsed from the packed STB room list. This is the first route
// that renders real stage geometry: the layout, doors and spawn points come
// from rooms.a, not from a hand-built white box. Tiles, props and entities are
// not decoded yet, so the room is still a floor plan rather than a stage.
int run_room(const std::string& archive_path, isaec::usize entry, isaec::usize room_index,
             isaec::u64 frame_budget, isaec::i32 width, isaec::i32 height) {
    isaec::data::Archive archive;
    if (!archive.open(archive_path)) {
        std::fprintf(stderr, "%s\n", archive.error().c_str());
        return 1;
    }
    std::vector<isaec::u8> bytes;
    if (!archive.decode(entry, bytes)) {
        std::fprintf(stderr, "%s: entry %zu: %s\n", archive_path.c_str(), entry,
                     archive.error().c_str());
        return 1;
    }
    std::vector<isaec::data::Room> rooms;
    std::string error;
    if (!isaec::data::parse_rooms(bytes.data(), bytes.size(), rooms, error)) {
        std::fprintf(stderr, "entry %zu is not a room list: %s\n", entry, error.c_str());
        return 1;
    }
    if (room_index >= rooms.size()) {
        std::fprintf(stderr, "entry %zu has %zu rooms; index %zu is out of range\n", entry,
                     rooms.size(), room_index);
        return 1;
    }
    const isaec::data::Room& room = rooms[room_index];

    isaec::platform::SdlRenderer renderer("isaec-room", width, height);
    if (!renderer.initialize(width, height)) return 1;
    const std::vector<isaec::u8> white(64 * 64 * 4, 255);
    const isaec::i32 tex = renderer.create_texture(64, 64, white.data(), white.size());
    if (tex < 0) {
        renderer.shutdown();
        return 1;
    }
    const isaec::engine::Rect full{0, 0, 64, 64};

    const isaec::f32 cell = std::min(width * 0.80f / static_cast<isaec::f32>(room.width),
                                     height * 0.80f / static_cast<isaec::f32>(room.height));
    const isaec::f32 room_w = cell * static_cast<isaec::f32>(room.width);
    const isaec::f32 room_h = cell * static_cast<isaec::f32>(room.height);
    const isaec::f32 room_x = (static_cast<isaec::f32>(width) - room_w) * 0.5f;
    const isaec::f32 room_y = (static_cast<isaec::f32>(height) - room_h) * 0.5f;

    std::printf("backend   %.*s\n", static_cast<int>(renderer.backend_name().size()),
                renderer.backend_name().data());
    std::printf("rooms     entry %zu, %zu rooms, showing index %zu\n", entry, rooms.size(),
                room_index);
    std::printf("room      %s (type %u variant %u difficulty %u %ux%u)\n", room.name.c_str(),
                room.type, room.variant, room.difficulty, room.width, room.height);
    std::printf("doors     %zu, spawns %zu\n", room.doors.size(), room.spawns.size());
    std::printf("scene     real room floor plan from rooms.a (tiles/entities not decoded)\n");
    std::printf("viewport  %d x %d, cell %.2f px, Esc quits\n", width, height, cell);
    std::fflush(stdout);

    const auto draw_rect = [&](isaec::f32 x, isaec::f32 y, isaec::f32 w, isaec::f32 h,
                               isaec::u8 r, isaec::u8 g, isaec::u8 b, isaec::f32 a) {
        isaec::engine::DrawCall call{tex, full, x, y, w / 64.0f, h / 64.0f, a};
        call.red = r;
        call.green = g;
        call.blue = b;
        renderer.submit(call);
    };

    constexpr auto kFrameTime = std::chrono::microseconds(16666);
    const auto started = std::chrono::steady_clock::now();
    isaec::u64 frames = 0;
    double busy_ms = 0.0;

    while (frames < frame_budget && renderer.alive()) {
        const auto frame_started = std::chrono::steady_clock::now();
        draw_rect(room_x, room_y, room_w, room_h, 36, 36, 44, 1.0f);
        const isaec::f32 wall = cell;
        draw_rect(room_x, room_y, room_w, wall, 150, 150, 160, 1.0f);
        draw_rect(room_x, room_y + room_h - wall, room_w, wall, 150, 150, 160, 1.0f);
        draw_rect(room_x, room_y, wall, room_h, 150, 150, 160, 1.0f);
        draw_rect(room_x + room_w - wall, room_y, wall, room_h, 150, 150, 160, 1.0f);
        for (const isaec::data::RoomDoor& door : room.doors) {
            if (!door.exists) continue;
            const isaec::f32 dx = room_x + (static_cast<isaec::f32>(door.x) + 0.5f) * cell;
            const isaec::f32 dy = room_y + (static_cast<isaec::f32>(door.y) + 0.5f) * cell;
            draw_rect(dx - cell * 0.4f, dy - cell * 0.4f, cell * 0.8f, cell * 0.8f,
                      20, 20, 26, 1.0f);
        }
        for (const isaec::data::RoomSpawn& spawn : room.spawns) {
            const isaec::f32 sx = room_x + (static_cast<isaec::f32>(spawn.x) + 0.5f) * cell;
            const isaec::f32 sy = room_y + (static_cast<isaec::f32>(spawn.y) + 0.5f) * cell;
            draw_rect(sx - cell * 0.2f, sy - cell * 0.2f, cell * 0.4f, cell * 0.4f,
                      220, 80, 80, 1.0f);
        }
        renderer.present();
        ++frames;
        const auto spent = std::chrono::steady_clock::now() - frame_started;
        busy_ms += std::chrono::duration<double, std::milli>(spent).count();
        if (spent < kFrameTime) std::this_thread::sleep_for(kFrameTime - spent);
    }

    const double elapsed =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();
    renderer.destroy_texture(tex);
    renderer.shutdown();
    std::printf("frames    %lld\n", static_cast<long long>(frames));
    std::printf("elapsed   %.3f s\n", elapsed);
    std::printf("pacing    avg=%.3f ms est=%.2f Hz\n", busy_ms / static_cast<double>(frames),
                static_cast<double>(frames) / elapsed);
    std::printf("draws     %lld\n", static_cast<long long>(renderer.draw_calls()));
    std::printf("presented %lld\n", static_cast<long long>(renderer.presented()));
    std::printf("textures  %lld live\n", static_cast<long long>(renderer.live_textures()));
    return 0;
}

// Walk the M1 room straight out of the user's install (#193, #183).
//
// Every asset the slice needs now arrives through engine::AssetProvider: the
// room list from rooms.a entry 1 (the basement group), the player ANM2 from
// afterbirthp.a and both sheets it declares from graphics.a, the basement
// backdrop, and one tear sound. Any missing or undecodable asset aborts with a
// typed error naming the archive and resource; there is no placeholder.
//
// The floor and the player are composed from the shipped art (#194 phase A).
// Phase B adds the gameplay layer: engine::RoomGame owns the player position,
// the tears, one enemy, one pickup and the health, and this loop only feeds it
// input and draws what it reports. The wall ring, the door openings and the
// spawn markers are still white boxes.
//
// The smoke route below reuses every part of this scene -- assets, geometry,
// textures and the per-frame draw -- and only replaces the input source, the
// pacing and the summary. Keeping them in one function is what stops the two
// routes drifting apart in draw order or constants.
enum class WalkMode { interactive, smoke };

int run_walk(const std::string& install_root, isaec::usize room_index,
             isaec::u64 frame_budget, isaec::i32 width, isaec::i32 height,
             WalkMode mode = WalkMode::interactive, const std::string& evidence_dir = {}) {
    // SDL reads the video driver when the video subsystem initialises, which
    // SdlRenderer::initialize does below. The override therefore has to be in
    // place here, before construction, and it is forced rather than defaulted:
    // a smoke run must behave the same on a headless CI box as on a desktop
    // with a display, and it must not open a real window just because the
    // caller forgot to export the variable. `walk` keeps whatever driver the
    // caller chose.
    if (mode == WalkMode::smoke) {
        SDL_setenv("SDL_VIDEODRIVER", "dummy", 1);
    }

    // The evidence paths are resolved before a single asset is read, so a bad
    // destination fails the run immediately instead of after a full tick
    // sequence that has nowhere to write its result.
    std::filesystem::path evidence_log;
    std::filesystem::path evidence_bmp;
    if (mode == WalkMode::smoke) {
        if (evidence_dir.empty()) {
            std::fprintf(stderr, "smoke: an evidence directory is required\n");
            return 2;
        }
        std::error_code ec;
        if (!std::filesystem::is_directory(evidence_dir, ec)) {
            if (std::filesystem::exists(evidence_dir, ec)) {
                std::fprintf(stderr, "smoke: evidence path %s exists and is not a directory\n",
                             evidence_dir.c_str());
                return 1;
            }
            std::filesystem::create_directories(evidence_dir, ec);
            if (ec) {
                std::fprintf(stderr, "smoke: cannot create evidence directory %s: %s\n",
                             evidence_dir.c_str(), ec.message().c_str());
                return 1;
            }
        }
        evidence_log = std::filesystem::path(evidence_dir) / "smoke.jsonl";
        evidence_bmp = std::filesystem::path(evidence_dir) / "smoke.bmp";
    }

    isaec::engine::AssetProvider provider(install_root);
    if (!provider.open()) {
        std::fprintf(stderr, "%s: %s\n",
                     isaec::engine::asset_error_name(provider.error()),
                     provider.message().c_str());
        return 1;
    }

    // rooms.a entry 1 is the basement room group: 572 rooms on the reference
    // install. A room list has no resource name, so it is addressed by index.
    std::vector<isaec::u8> room_bytes;
    if (!provider.read_entry("rooms.a", 1, room_bytes)) {
        std::fprintf(stderr, "%s: %s\n",
                     isaec::engine::asset_error_name(provider.error()),
                     provider.message().c_str());
        return 1;
    }
    std::vector<isaec::data::Room> rooms;
    std::string error;
    if (!isaec::data::parse_rooms(room_bytes.data(), room_bytes.size(), rooms, error)) {
        std::fprintf(stderr, "rooms.a entry 1 is not a room list: %s\n", error.c_str());
        return 1;
    }
    if (room_index >= rooms.size()) {
        std::fprintf(stderr, "rooms.a entry 1 has %zu rooms; index %zu is out of range\n",
                     rooms.size(), room_index);
        return 1;
    }
    const isaec::data::Room& room = rooms[room_index];

    isaec::engine::Anm2Asset player;
    if (!provider.read_anm2("afterbirthp.a", "resources/gfx/001.000_player.anm2", player)) {
        std::fprintf(stderr, "%s: %s\n",
                     isaec::engine::asset_error_name(provider.error()),
                     provider.message().c_str());
        return 1;
    }

    isaec::data::Image backdrop;
    if (!provider.read_image("graphics.a", "resources/gfx/backdrop/01_basement.png",
                             backdrop)) {
        std::fprintf(stderr, "%s: %s\n",
                     isaec::engine::asset_error_name(provider.error()),
                     provider.message().c_str());
        return 1;
    }

    isaec::data::WavClip tear;
    if (!provider.read_sound("sfx.a", "resources/sfx/tear block.wav", tear)) {
        std::fprintf(stderr, "%s: %s\n",
                     isaec::engine::asset_error_name(provider.error()),
                     provider.message().c_str());
        return 1;
    }

    isaec::engine::RoomGeometry geometry;
    geometry.origin = isaec::engine::RoomPoint{0.0f, 0.0f};
    // White-box cell size. The floor art is tiled at its own 1:1 texel scale
    // over this grid; the wall ring and the door openings are still drawn as
    // white boxes on it (#194 D1/D2).
    geometry.cell = 64.0f;
    geometry.width = room.width;
    geometry.height = room.height;
    for (const isaec::data::RoomDoor& door : room.doors) {
        if (door.exists) geometry.doors.push_back(isaec::engine::RoomCell{door.x, door.y});
    }

    isaec::platform::SdlRenderer renderer("isaec-walk", width, height);
    if (!renderer.initialize(width, height)) return 1;
    const std::vector<isaec::u8> white(64 * 64 * 4, 255);
    const isaec::i32 tex = renderer.create_texture(64, 64, white.data(), white.size());
    if (tex < 0) {
        renderer.shutdown();
        return 1;
    }
    const isaec::engine::Rect full{0, 0, 64, 64};

    // The three game-data textures this route draws with (#194 A3): the backdrop
    // atlas the floor is tiled from, and one per player spritesheet. They stay
    // live until the run ends, which is what the `textures 3 live` summary
    // counts once the white-box fill has been released.
    const isaec::i32 backdrop_texture = renderer.create_texture(
        backdrop.width, backdrop.height, backdrop.rgba.data(), backdrop.byte_count());
    if (backdrop_texture < 0) {
        std::fprintf(stderr, "backdrop texture upload failed (%d x %d)\n", backdrop.width,
                     backdrop.height);
        renderer.destroy_texture(tex);
        renderer.shutdown();
        return 1;
    }

    // Sheet handles are indexed by spritesheet id, the same index
    // room_scene::compose_player uses to pick a layer's texture.
    std::vector<isaec::i32> sheet_textures(player.sheets.size(), -1);
    for (isaec::usize i = 0; i < player.sheets.size(); ++i) {
        const isaec::data::Image& sheet = player.sheets[i];
        if (sheet.empty()) continue;
        sheet_textures[i] = renderer.create_texture(sheet.width, sheet.height, sheet.rgba.data(),
                                                    sheet.byte_count());
        if (sheet_textures[i] < 0) {
            std::fprintf(stderr, "player sheet %zu upload failed (%d x %d)\n", i, sheet.width,
                         sheet.height);
            renderer.destroy_texture(tex);
            renderer.destroy_texture(backdrop_texture);
            for (const isaec::i32 handle : sheet_textures) renderer.destroy_texture(handle);
            renderer.shutdown();
            return 1;
        }
    }

    const isaec::f32 room_w = geometry.cell * static_cast<isaec::f32>(geometry.width);
    const isaec::f32 room_h = geometry.cell * static_cast<isaec::f32>(geometry.height);
    constexpr isaec::f32 kEntitySize = 32.0f;

    // The gameplay state machine (#194 B1/B2). The player spawns at the
    // interior centre derived from the parsed dimensions; the enemy and the
    // pickup are engine-chosen cell offsets from it (D6), not rooms.a records.
    // The loop feeds it input and draws what it reports; it never reads a clock.
    isaec::engine::RoomGame game;
    game.reset(geometry);
    isaec::platform::SdlGamepadSource pads;

#if ISAEC_AUDIO
    // ISAEC_AUDIO is the compile definition for CMake's ISAEC_AUDIO_FOUND. The
    // device opens at the clip's own rate -- 44100 on the reference install --
    // because SdlAudio refuses a clip whose rate differs from the device rate
    // and there is no resampler (#194 B3). A refused device is a logged no-op,
    // never a crash: the run continues silently.
    //
    // The smoke route opens no device at all: it must not depend on a sound card
    // to pass, and its evidence must not imply audio was exercised. The tear
    // clip is still read above, so a missing sfx.a fails the smoke run exactly
    // the way it fails `walk`; only playback is absent.
    std::optional<isaec::platform::SdlAudio> audio;
    isaec::i32 sfx_sound = -1;
    if (mode == WalkMode::interactive && tear.sample_rate > 0 && tear.channels >= 1 &&
        tear.channels <= 2) {
        audio.emplace();
        if (!audio->initialize(static_cast<isaec::i32>(tear.sample_rate), 2)) {
            std::printf("audio     device init failed at %u Hz; running silent\n",
                        tear.sample_rate);
            audio.reset();
        } else {
            isaec::engine::AudioClip clip;
            clip.samples = tear.samples.data();
            clip.frames = tear.frames;
            clip.channels = static_cast<isaec::i32>(tear.channels);
            clip.sample_rate = static_cast<isaec::i32>(tear.sample_rate);
            sfx_sound = audio->create_sound(clip);
            if (sfx_sound < 0) {
                std::printf("audio     clip rejected by the backend; running silent\n");
            }
        }
    }
#endif

    // The floor is the top-left piece's floor band of the backdrop atlas,
    // measured at (12,56) 204x100 texels, tiled at scale 1.0 and never
    // stretched (#194 D1). 960x576 / 204x100 is 5x6 tiles, the last column and
    // row clipped to the room rect by compose_floor.
    constexpr isaec::f32 kFloorScale = 1.0f;
    const isaec::engine::FloorPlan floor_plan{backdrop_texture,
                                              isaec::engine::Rect{12, 56, 204, 100}};
    const isaec::i32 floor_tx = static_cast<isaec::i32>(
        std::ceil(room_w / static_cast<isaec::f32>(floor_plan.src.w)));
    const isaec::i32 floor_ty = static_cast<isaec::i32>(
        std::ceil(room_h / static_cast<isaec::f32>(floor_plan.src.h)));

    // Body and head are sibling animations over the same document, and the
    // document has no Idle* animation, so idle holds frame 0 of the current
    // direction (#194 D3). One frame per game tick; the tick rate is the
    // engine's 60 Hz assumption, not a runtime-measured fact (#138).
    isaec::engine::PlayerVisual visual;
    visual.document = &player.document;
    visual.walk.set_document(&player.document);
    visual.head.set_document(&player.document);
    if (!visual.walk.play("WalkDown") || !visual.head.play("HeadDown")) {
        std::fprintf(stderr, "player document is missing WalkDown/HeadDown\n");
        renderer.destroy_texture(tex);
        renderer.destroy_texture(backdrop_texture);
        for (const isaec::i32 handle : sheet_textures) renderer.destroy_texture(handle);
        renderer.shutdown();
        return 1;
    }
    std::string direction = "Down";  // initial facing: idle WalkDown frame 0

    // Switch the body and head tracks to another facing. A document without the
    // sibling head track still draws its body, so a failed head play is not
    // fatal.
    const auto face = [&](const std::string& next) {
        if (next == direction) return;
        if (!visual.walk.play("Walk" + next)) return;
        direction = next;
        if (!visual.head.play("Head" + next)) visual.head.set_document(&player.document);
        // The interactive route traces every facing change it makes; the smoke
        // route's stdout is its check list, so it stays silent here.
        if (mode == WalkMode::interactive) {
            std::printf("direction  %s/%s\n", visual.walk.animation()->name.c_str(),
                        visual.head.animation() == nullptr
                            ? "-"
                            : visual.head.animation()->name.c_str());
            std::fflush(stdout);
        }
    };

    // The interactive route prints the install report a person needs to read
    // before playing. The smoke route prints only its check list, evidence
    // paths and result, because that is the contract a CI consumer parses and
    // because an `audio ...` or `controls ...` line there would describe a
    // mode that neither opened a device nor read a key.
    if (mode == WalkMode::interactive) {
        std::printf("backend   %.*s\n", static_cast<int>(renderer.backend_name().size()),
                    renderer.backend_name().data());
        std::printf("install   %s\n", provider.packed_root().string().c_str());
        std::printf("rooms     rooms.a entry 1: %zu rooms (basement group), showing index %zu\n",
                    rooms.size(), room_index);
        std::printf("player    afterbirthp.a resources/gfx/001.000_player.anm2: %zu bytes, "
                    "%zu sheets",
                    player.document_bytes, player.sheets.size());
        for (isaec::usize i = 0; i < player.sheets.size(); ++i) {
            std::printf("%s%dx%d", i == 0 ? " (" : ", ", player.sheets[i].width,
                        player.sheets[i].height);
        }
        std::printf("), %zu animations\n", player.document.animations.size());
        std::printf("floor     graphics.a resources/gfx/backdrop/01_basement.png: %d x %d\n",
                    backdrop.width, backdrop.height);
        std::printf("floor src %dx%d tx %d ty %d scale %.2f\n", floor_plan.src.w, floor_plan.src.h,
                    floor_tx, floor_ty, static_cast<double>(kFloorScale));
        std::printf("player scale %.2f anim %s/%s frames %d/%d fps %d sim %d\n",
                    static_cast<double>(kEntitySize / isaec::engine::kPlayerEntitySize),
                    visual.walk.animation()->name.c_str(), visual.head.animation()->name.c_str(),
                    visual.walk.animation()->frame_num, visual.head.animation()->frame_num,
                    player.document.fps, isaec::engine::kGameTicksPerSecond);

        // #194 D7: WalkLeft/HeadLeft declare XScale="-100" and both backends used to
        // drop a non-positive scale, so walking left drew nothing. Compose each
        // sideways facing once and report the horizontal scale the renderer
        // receives: the mirrored one must be -1.00, not 0.
        for (const char* sideways : {"Left", "Right"}) {
            isaec::engine::PlayerVisual probe;
            probe.document = &player.document;
            probe.walk.set_document(&player.document);
            probe.head.set_document(&player.document);
            if (!probe.walk.play(std::string("Walk") + sideways)) continue;
            probe.head.play(std::string("Head") + sideways);
            std::vector<isaec::engine::DrawCall> composed;
            isaec::engine::compose_player(probe, sheet_textures, 0.0f, 0.0f, kEntitySize, composed);
            if (composed.empty()) continue;
            const isaec::f32 body = composed.front().scale_x;
            const isaec::f32 head = composed.size() > 1 ? composed[1].scale_x : body;
            std::printf("mirror    Walk%s body xscale %.2f head xscale %.2f\n", sideways,
                        static_cast<double>(body), static_cast<double>(head));
        }
        std::printf("sfx       sfx.a resources/sfx/tear block.wav: %u Hz, %s, 16-bit, "
                    "%zu frames (%.3f s)\n",
                    tear.sample_rate, tear.channels == 1 ? "mono" : "stereo", tear.frames,
                    static_cast<double>(tear.frames) / static_cast<double>(tear.sample_rate));
#if ISAEC_AUDIO
        if (audio && sfx_sound >= 0) {
            std::printf("audio     sdl2 %d Hz stereo, 1 sound (tear block.wav); plays on enemy "
                        "hit and pickup\n",
                        audio->output_sample_rate());
        } else {
            std::printf("audio     silent (no audio device or clip rejected)\n");
        }
#else
        std::printf("audio     not built (ISAEC_WITH_AUDIO=OFF); running silent\n");
#endif
        std::printf("room      %s (type %u variant %u difficulty %u %ux%u cells, %.1f x %.1f px)\n",
                    room.name.c_str(), room.type, room.variant, room.difficulty, room.width,
                    room.height, room_w, room_h);
        std::printf("doors     %zu, spawns %zu\n", room.doors.size(), room.spawns.size());
        std::printf("gameplay  player %.1f half-hearts at (%.1f, %.1f); enemy hp %d %.0f px at "
                    "(%.1f, %.1f) chasing %.0f px/s; pickup at (%.1f, %.1f) (#194 D6 offsets)\n",
                    static_cast<double>(game.health), static_cast<double>(game.player.x),
                    static_cast<double>(game.player.y), game.enemy.health,
                    static_cast<double>(isaec::engine::kEnemySize),
                    static_cast<double>(game.enemy.x), static_cast<double>(game.enemy.y),
                    static_cast<double>(isaec::engine::kEnemySpeed),
                    static_cast<double>(game.pickup.x), static_cast<double>(game.pickup.y));
        std::printf("tears     %d-tick cooldown, %.0f px/s, radius %.0f px, life %d ticks; removed "
                    "on a wall cell or on an enemy hit\n",
                    isaec::engine::kFireCooldownTicks,
                    static_cast<double>(isaec::engine::kTearSpeed),
                    static_cast<double>(isaec::engine::kTearRadius),
                    isaec::engine::kTearLifeTicks);
        std::printf("scene     drawn from game data: floor tiled from 01_basement (204x100 src, 1:1) "
                    "and player body+head from 001.000_player (1:1); white-box quads: wall ring, "
                    "door openings, spawn markers, enemy box, pickup, tears, health bar (#194)\n");
        std::printf("geometry  cell %.2f px, entity %.1f px, corridor walls from rooms.a\n",
                    geometry.cell, kEntitySize);
        std::printf("controls  arrows/WASD move; space/Z or pad A fire; R or pad Start restarts "
                    "after death; stick 0 moves; Esc quits\n");
        std::printf("viewport  %d x %d\n", width, height);
        std::fflush(stdout);
    }

    const auto draw_rect = [&](isaec::f32 x, isaec::f32 y, isaec::f32 w, isaec::f32 h,
                               isaec::u8 r, isaec::u8 g, isaec::u8 b, isaec::f32 a) {
        isaec::engine::DrawCall call{tex, full, x, y, w / 64.0f, h / 64.0f, a};
        call.red = r;
        call.green = g;
        call.blue = b;
        renderer.submit(call);
    };

    isaec::engine::RoomPoint camera{};
    std::vector<isaec::engine::DrawCall> calls;
    bool was_moving = false;

    // One frame of the walk scene, in the #194 draw order. Both routes submit
    // through this lambda: `walk` right after its keyboard/pad tick and `smoke`
    // right after its scripted tick, so the two cannot drift apart in draw
    // order, constants or coverage. `camera` is the captured one both loops
    // assign before calling.
    const auto draw_walk_frame = [&]() {
        // Draw order (#194 A3): floor tiles, wall cells, door openings, spawn
        // markers, player body, player head. compose_floor and compose_player
        // append in that order and never clear, so one submission pass per
        // group keeps the order explicit.
        calls.clear();
        isaec::engine::compose_floor(geometry, floor_plan, camera,
                                     static_cast<isaec::f32>(width),
                                     static_cast<isaec::f32>(height), calls);
        for (const isaec::engine::DrawCall& call : calls) renderer.submit(call);

        for (isaec::u32 cy = 0; cy < geometry.height; ++cy) {
            for (isaec::u32 cx = 0; cx < geometry.width; ++cx) {
                if (!isaec::engine::room_is_wall(geometry, static_cast<isaec::i32>(cx),
                                                 static_cast<isaec::i32>(cy))) {
                    continue;
                }
                const isaec::f32 wx = geometry.origin.x +
                                      geometry.cell * static_cast<isaec::f32>(cx) -
                                      camera.x;
                const isaec::f32 wy = geometry.origin.y +
                                      geometry.cell * static_cast<isaec::f32>(cy) -
                                      camera.y;
                draw_rect(wx, wy, geometry.cell, geometry.cell, 150, 150, 160, 1.0f);
            }
        }
        for (const isaec::engine::RoomCell& door : geometry.doors) {
            const isaec::f32 dx = geometry.origin.x +
                                  (static_cast<isaec::f32>(door.x) + 0.5f) * geometry.cell -
                                  camera.x;
            const isaec::f32 dy = geometry.origin.y +
                                  (static_cast<isaec::f32>(door.y) + 0.5f) * geometry.cell -
                                  camera.y;
            draw_rect(dx - geometry.cell * 0.4f, dy - geometry.cell * 0.4f,
                      geometry.cell * 0.8f, geometry.cell * 0.8f, 20, 20, 26, 1.0f);
        }
        for (const isaec::data::RoomSpawn& spawn : room.spawns) {
            const isaec::f32 sx = geometry.origin.x +
                                  (static_cast<isaec::f32>(spawn.x) + 0.5f) * geometry.cell -
                                  camera.x;
            const isaec::f32 sy = geometry.origin.y +
                                  (static_cast<isaec::f32>(spawn.y) + 0.5f) * geometry.cell -
                                  camera.y;
            draw_rect(sx - geometry.cell * 0.2f, sy - geometry.cell * 0.2f,
                      geometry.cell * 0.4f, geometry.cell * 0.4f, 220, 80, 80, 1.0f);
        }

        // Gameplay layer (#194 B4): one white-box quad per entity on the same
        // white texture. The enemy and pickup positions are the state machine's
        // D6 engine-chosen offsets, not rooms.a spawn records.
        if (game.enemy.alive) {
            draw_rect(game.enemy.x - camera.x - isaec::engine::kEnemySize * 0.5f,
                      game.enemy.y - camera.y - isaec::engine::kEnemySize * 0.5f,
                      isaec::engine::kEnemySize, isaec::engine::kEnemySize, 200, 60, 60,
                      1.0f);
        } else {
            // Death state: a dark husk in place, so a kill is visible.
            draw_rect(game.enemy.x - camera.x - isaec::engine::kEnemySize * 0.5f,
                      game.enemy.y - camera.y - isaec::engine::kEnemySize * 0.5f,
                      isaec::engine::kEnemySize, isaec::engine::kEnemySize, 60, 30, 30,
                      0.8f);
        }
        if (!game.pickup.taken) {
            draw_rect(game.pickup.x - camera.x - 8.0f, game.pickup.y - camera.y - 8.0f,
                      16.0f, 16.0f, 240, 210, 90, 1.0f);
        }
        for (const isaec::engine::Tear& tear : game.tears) {
            draw_rect(tear.x - camera.x - isaec::engine::kTearRadius,
                      tear.y - camera.y - isaec::engine::kTearRadius,
                      isaec::engine::kTearRadius * 2.0f,
                      isaec::engine::kTearRadius * 2.0f, 150, 220, 255, 1.0f);
        }

        // Body first, then head, both anchored at the entity's feet point and
        // scaled entity_size / 32 = 1.0 at the white-box entity size (#194 D5).
        calls.clear();
        isaec::engine::compose_player(visual, sheet_textures, game.player.x - camera.x,
                                      game.player.y - camera.y, kEntitySize, calls);
        for (const isaec::engine::DrawCall& call : calls) renderer.submit(call);

        // Health bar: six half-heart slots in the top-left, in screen space. A
        // filled slot is one remaining half-heart (#194 B4).
        for (isaec::i32 slot = 0; slot < isaec::engine::kPlayerHealth; ++slot) {
            const isaec::f32 hx = 12.0f + static_cast<isaec::f32>(slot) * 18.0f;
            if (slot < game.health) {
                draw_rect(hx, 12.0f, 14.0f, 14.0f, 220, 70, 70, 1.0f);
            } else {
                draw_rect(hx, 12.0f, 14.0f, 14.0f, 60, 30, 30, 1.0f);
            }
        }
    };

    // Advance the facing and the walk animation from one tick's movement axis.
    // Shared for the same reason as the draw: the two routes must not disagree
    // about which way the sprite looks while the state machine moves the player.
    const auto advance_visual = [&](const isaec::engine::SandboxMove& move) {
        // Facing follows the input axis; idle keeps the last facing at frame 0.
        const bool moving = move.axis_x != 0.0f || move.axis_y != 0.0f;
        if (moving) {
            if (std::fabs(move.axis_y) >= std::fabs(move.axis_x)) {
                face(move.axis_y < 0.0f ? "Up" : "Down");
            } else {
                face(move.axis_x < 0.0f ? "Left" : "Right");
            }
        }
        if (moving) {
            // One frame per 60 Hz tick (#194 D3): 2x the authored 30 fps rate,
            // documented, not a parity claim.
            visual.walk.update_ticks(1);
            visual.head.update_ticks(1);
        } else if (was_moving) {
            // The document has no Idle* animation: hold frame 0.
            visual.walk.reset();
            visual.head.reset();
        }
        was_moving = moving;
    };

    if (mode == WalkMode::smoke) {
        // The script drives the same state machine the interactive route feeds
        // from the keyboard, so a pass here is a statement about those rules and
        // about this scene drawing them -- nothing about a person's input, a
        // sound card or the shipping game's pixels.
        isaec::engine::SmokeRun run(game, geometry);
        std::vector<isaec::u8> pixels;
        bool screenshot_written = false;
        bool capture_done = false;
        isaec::u64 ticks = 0;

        // Fixed 60 ticks per second with no pacing at all: one scripted tick,
        // draw it, repeat. No clock, no sleep and no frame budget here, so a slow
        // host changes how long the run takes and never what it decides.
        while (!capture_done) {
            const isaec::engine::GameInput input = run.next();
            const isaec::engine::GameEvents events = game.tick(input, geometry);
            run.after_tick(events);

            camera = isaec::engine::room_camera(game.player, static_cast<isaec::f32>(width),
                                               static_cast<isaec::f32>(height), geometry);
            advance_visual(input.move);
            draw_walk_frame();

            // The last tick is the one that finished the script, or the one that
            // reached its own cap. The readback belongs between the last draw
            // and the present that discards the back buffer, so the screenshot
            // is captured here rather than after the loop.
            capture_done = run.finished() || ticks + 1 >= isaec::engine::kSmokeTickCap;
            if (capture_done) {
                if (!renderer.read_pixels(pixels)) {
                    std::fprintf(stderr, "smoke: pixel readback failed\n");
                } else {
                    screenshot_written = write_bmp(evidence_bmp, pixels, width, height);
                }
            }
            renderer.present();
            ++ticks;
        }

        // The script's result is copied so the optional failure injection can
        // mark a check failed without touching what the engine reported.
        isaec::engine::SmokeResult result = run.result();
        if (!g_smoke_inject_failure.empty()) {
            bool replaced = false;
            for (isaec::engine::SmokeCheck& check : result.checks) {
                if (check.name != g_smoke_inject_failure) continue;
                check.passed = false;
                check.detail = "injected failure";
                replaced = true;
            }
            if (!replaced) {
                result.checks.push_back(isaec::engine::SmokeCheck{
                    g_smoke_inject_failure, false, "injected failure"});
            }
            result.ok = false;
            result.failed = g_smoke_inject_failure;
            // The forced name also goes to stderr, so a caller that captures only
            // stderr still sees which check was made to fail.
            std::fprintf(stderr, "smoke: FAIL %s: injected failure\n",
                         g_smoke_inject_failure.c_str());
        }

        for (const isaec::engine::SmokeCheck& check : result.checks) {
            std::printf("smoke     %s %s: %s\n", check.passed ? "PASS" : "FAIL",
                        check.name.c_str(), check.detail.c_str());
        }

        // Header, one line per check, result. The dimensions are the simulated
        // room's cells, not the window size: the log describes the run, and the
        // window is only where the one frame was drawn.
        std::string log;
        log += "{\"event\":\"smoke_run\",\"seed\":" +
               std::to_string(isaec::engine::kSmokeSeed) + ",\"tick_rate\":" +
               std::to_string(isaec::engine::kGameTicksPerSecond) + ",\"width\":" +
               std::to_string(geometry.width) + ",\"height\":" +
               std::to_string(geometry.height) + "}\n";
        for (const isaec::engine::SmokeCheck& check : result.checks) {
            log += "{\"event\":\"smoke_check\",\"name\":\"" + json_escape(check.name) +
                   "\",\"passed\":" + (check.passed ? "true" : "false") + ",\"detail\":\"" +
                   json_escape(check.detail) + "\"}\n";
        }
        log += "{\"event\":\"smoke_result\",\"passed\":" +
               std::string(result.ok ? "true" : "false") + ",\"failed\":\"" +
               json_escape(result.failed) + "\",\"ticks\":" +
               std::to_string(result.ticks) + "}\n";
        const bool log_written = write_text_file(evidence_log, log);

        std::printf("evidence  log %s, screenshot %s\n", evidence_log.string().c_str(),
                    evidence_bmp.string().c_str());
        // Exit 0 means every scripted check passed AND both files were written: a
        // green run with no evidence is not a green run, and a log that failed to
        // write must not report success.
        const bool passed = result.ok && log_written && screenshot_written;
        std::printf("result    smoke %s ticks %llu\n", passed ? "passed" : "failed",
                    static_cast<unsigned long long>(result.ticks));
        std::fflush(stdout);

        for (const isaec::i32 handle : sheet_textures) renderer.destroy_texture(handle);
        renderer.destroy_texture(backdrop_texture);
        renderer.destroy_texture(tex);
        renderer.shutdown();
        return passed ? 0 : 1;
    }

    constexpr auto kFrameTime = std::chrono::microseconds(16666);
    const auto started = std::chrono::steady_clock::now();
    isaec::u64 frames = 0;
    double busy_ms = 0.0;

    while (frames < frame_budget && renderer.alive()) {
        const auto frame_started = std::chrono::steady_clock::now();

        const auto* keys = SDL_GetKeyboardState(nullptr);
        const bool kb_left = keys[SDL_SCANCODE_LEFT] != 0 || keys[SDL_SCANCODE_A] != 0;
        const bool kb_right = keys[SDL_SCANCODE_RIGHT] != 0 || keys[SDL_SCANCODE_D] != 0;
        const bool kb_up = keys[SDL_SCANCODE_UP] != 0 || keys[SDL_SCANCODE_W] != 0;
        const bool kb_down = keys[SDL_SCANCODE_DOWN] != 0 || keys[SDL_SCANCODE_S] != 0;
        pads.poll();
        const isaec::engine::GamepadState& pad = pads.states()[0];  // player 1
        const isaec::engine::SandboxMove move =
            isaec::engine::sandbox_axes(kb_left, kb_right, kb_up, kb_down, pad);

        // One fixed game tick per frame. Fire is a held trigger because the
        // 15-tick cooldown paces the tears; the state machine reads no clock.
        isaec::engine::GameInput input;
        input.move = move;
        input.fire = keys[SDL_SCANCODE_SPACE] != 0 || keys[SDL_SCANCODE_Z] != 0 ||
                     (pad.w_buttons & isaec::engine::GamepadButton::kA) != 0;
        [[maybe_unused]] const isaec::engine::GameEvents events =
            game.tick(input, geometry);

#if ISAEC_AUDIO
        // The parsed tear clip plays on a tear->enemy hit and on the pickup
        // (#194 B3). A refused device left `audio` empty, so this is a no-op.
        if (audio && sfx_sound >= 0) {
            if (events.enemy_hit) {
                audio->play(sfx_sound);
                std::printf("sfx       play enemy hit\n");
                std::fflush(stdout);
            }
            if (events.pickup_collected) {
                audio->play(sfx_sound);
                std::printf("sfx       play pickup\n");
                std::fflush(stdout);
            }
        }
#endif

        // Death restarts in process: the same parsed room and the same objects,
        // no relaunch (#194 B2).
        if (game.phase == isaec::engine::GamePhase::dead &&
            (keys[SDL_SCANCODE_R] != 0 ||
             (pad.w_buttons & isaec::engine::GamepadButton::kStart) != 0)) {
            game.reset(geometry);
            std::printf("restart   health %d, enemy hp %d, pickup restored\n", game.health,
                        game.enemy.health);
            std::fflush(stdout);
        }

        camera = isaec::engine::room_camera(game.player, static_cast<isaec::f32>(width),
                                            static_cast<isaec::f32>(height), geometry);

        // The same facing/animation step and the same draw the smoke route uses;
        // only the input source and the pacing above differ.
        advance_visual(move);
        draw_walk_frame();

        renderer.present();
        ++frames;
        const auto spent = std::chrono::steady_clock::now() - frame_started;
        busy_ms += std::chrono::duration<double, std::milli>(spent).count();
        if (spent < kFrameTime) std::this_thread::sleep_for(kFrameTime - spent);
    }

    const double elapsed =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();
    // The white-box fill is released first, so the live count below is exactly
    // the game textures this route uploaded: backdrop + one per player sheet.
    renderer.destroy_texture(tex);
    std::printf("frames    %lld\n", static_cast<long long>(frames));
    std::printf("elapsed   %.3f s\n", elapsed);
    if (frames > 0) {
        std::printf("pacing    avg=%.3f ms est=%.2f Hz\n",
                    busy_ms / static_cast<double>(frames),
                    static_cast<double>(frames) / elapsed);
    }
    std::printf("draws     %lld\n", static_cast<long long>(renderer.draw_calls()));
    std::printf("presented %lld\n", static_cast<long long>(renderer.presented()));
    std::printf("textures %lld live\n", static_cast<long long>(renderer.live_textures()));
    std::printf("position  x=%.2f y=%.2f (room px)\n", game.player.x, game.player.y);
    std::printf("camera    x=%.2f y=%.2f (room px)\n", camera.x, camera.y);
    std::printf("result    ticks %llu phase %s health %d/%d enemy hp %d alive %d pickups %u "
                "tears fired %u hits %u damage %u\n",
                static_cast<unsigned long long>(game.ticks),
                game.phase == isaec::engine::GamePhase::dead ? "dead" : "playing",
                game.health, isaec::engine::kPlayerHealth, game.enemy.health,
                game.enemy.alive ? 1 : 0, game.pickups_collected, game.tears_fired,
                game.enemy_hits, game.damage_taken);
    for (const isaec::i32 handle : sheet_textures) renderer.destroy_texture(handle);
    renderer.destroy_texture(backdrop_texture);
    renderer.shutdown();
    return 0;
}

int run_anm2(const std::string& archive_path, isaec::usize anm2_entry, isaec::usize png_entry,
             const std::string& requested, isaec::u64 frame_budget, isaec::i32 width,
             isaec::i32 height, const std::string& sheet_archive_path,
             bool controllable = false) {
    isaec::data::Archive archive;
    if (!archive.open(archive_path)) {
        std::fprintf(stderr, "%s\n", archive.error().c_str());
        return 1;
    }

    const std::filesystem::path manifest =
        std::filesystem::path(archive_path).parent_path().parent_path().parent_path() /
        "tools" / "ResourceExtractor" / "filelist.txt";
    const bool named = archive.load_names(manifest);

    std::vector<isaec::u8> document_bytes;
    if (!archive.decode(anm2_entry, document_bytes)) {
        std::fprintf(stderr, "%s: entry %zu: %s\n", archive_path.c_str(), anm2_entry,
                     archive.error().c_str());
        return 1;
    }
    isaec::data::Anm2 document;
    std::string parse_error;
    if (!isaec::data::parse_anm2(document_bytes.data(), document_bytes.size(), document,
                                 parse_error)) {
        std::fprintf(stderr, "entry %zu is not ANM2: %s\n", anm2_entry, parse_error.c_str());
        return 1;
    }

    isaec::data::Archive sheet_archive;
    isaec::data::Archive* png_source = &archive;
    if (!sheet_archive_path.empty()) {
        if (!sheet_archive.open(sheet_archive_path)) {
            std::fprintf(stderr, "%s\n", sheet_archive.error().c_str());
            return 1;
        }
        sheet_archive.load_names(
            std::filesystem::path(sheet_archive_path).parent_path().parent_path().parent_path() /
            "tools" / "ResourceExtractor" / "filelist.txt");
        png_source = &sheet_archive;
    }
    std::vector<isaec::u8> png_bytes;
    if (!png_source->decode(png_entry, png_bytes)) {
        std::fprintf(stderr, "%s: entry %zu: %s\n", sheet_archive_path.empty()
                     ? archive_path.c_str() : sheet_archive_path.c_str(), png_entry,
                     png_source->error().c_str());
        return 1;
    }
    const auto fallback_image = isaec::data::decode_png(png_bytes.data(), png_bytes.size());
    if (!fallback_image) {
        std::fprintf(stderr, "entry %zu is not a decodable PNG\n", png_entry);
        return 1;
    }

    // Every document sheet is resolved and decoded independently: a multi-sheet
    // document must not bind one sheet's pixels to another sheet's layers.
    const std::string document_name = archive.name(anm2_entry);
    const std::size_t document_slash = document_name.find_last_of('/');
    const std::string document_dir = document_slash == std::string::npos
                                         ? std::string("resources/gfx")
                                         : document_name.substr(0, document_slash);
    std::vector<isaec::data::Image> sheet_images(document.spritesheets.size());
    std::vector<bool> sheet_resolved(document.spritesheets.size(), false);
    for (const isaec::data::Anm2Spritesheet& sheet : document.spritesheets) {
        isaec::data::Archive* source = nullptr;
        isaec::usize entry = 0;
        if (const auto found = find_sheet_entry(*png_source, document_dir, sheet.path)) {
            source = png_source;
            entry = *found;
        } else if (png_source != &archive) {
            if (const auto found = find_sheet_entry(archive, document_dir, sheet.path)) {
                source = &archive;
                entry = *found;
            }
        }
        if (source == nullptr) continue;

        std::vector<isaec::u8> sheet_bytes;
        if (!source->decode(entry, sheet_bytes)) {
            std::fprintf(stderr, "sheet id %d entry %zu: %s\n", sheet.id, entry,
                         source->error().c_str());
            continue;
        }
        auto decoded = isaec::data::decode_png(sheet_bytes.data(), sheet_bytes.size());
        if (!decoded) {
            std::fprintf(stderr, "sheet id %d entry %zu is not a decodable PNG\n", sheet.id,
                         entry);
            continue;
        }
        if (sheet.id >= 0 && static_cast<isaec::usize>(sheet.id) < sheet_images.size()) {
            sheet_images[static_cast<isaec::usize>(sheet.id)] = std::move(*decoded);
            sheet_resolved[static_cast<isaec::usize>(sheet.id)] = true;
        }
    }

    isaec::platform::SdlRenderer renderer("isaec-anm2", width, height);
    if (!renderer.initialize(width, height)) {
        std::fprintf(stderr, "renderer initialize failed\n");
        return 1;
    }
    // The decoded sheet is the composite source; nothing is uploaded directly
    // from it. One full-viewport texture is uploaded once per frame, so the
    // handle stays stable and the backend never sees a layer draw.
    isaec::engine::Framebuffer framebuffer;
    if (!framebuffer.resize(width, height)) {
        std::fprintf(stderr, "framebuffer %dx%d allocation failed\n", width, height);
        return 1;
    }
    framebuffer.clear(0, 0, 0, 255);
    const isaec::i32 view_texture = renderer.create_texture(
        width, height, framebuffer.data(), framebuffer.byte_count());
    if (view_texture < 0) {
        std::fprintf(stderr, "texture upload failed\n");
        renderer.shutdown();
        return 1;
    }

    isaec::engine::AnimationPlayer player;
    player.set_document(&document);
    const bool played = requested.empty() ? player.play_default() : player.play(requested);
    if (!played) {
        std::fprintf(stderr, "no animation named \"%s\"; document has:",
                     requested.c_str());
        for (isaec::usize i = 0; i < document.animations.size() && i < 20; ++i) {
            std::fprintf(stderr, " %s%s", document.animations[i].name.c_str(),
                         document.animations[i].name.empty() ? "(blank)" : "");
        }
        std::fprintf(stderr, "\n");
        renderer.destroy_texture(view_texture);
        renderer.shutdown();
        return 1;
    }

    // The shipped player document splits one pose across two animations:
    // WalkDown supplies the body frames, HeadDown supplies the head frames for
    // the same layers. Play the sibling head track for a requested walk so the
    // runner draws a whole character instead of a headless body. Documents
    // without a Head* sibling simply have no second track.
    isaec::engine::AnimationPlayer head_player;
    std::string head_name;
    if (requested.rfind("Walk", 0) == 0) {
        const std::string candidate = "Head" + requested.substr(4);
        for (const isaec::data::Anm2Animation& anim : document.animations) {
            if (anim.name == candidate) {
                head_name = candidate;
                break;
            }
        }
        if (!head_name.empty()) {
            head_player.set_document(&document);
            if (!head_player.play(head_name)) head_name.clear();
        }
    }

    if (png_source != &archive) {
        std::printf("sheet src  %s, %zu/%zu named\n", sheet_archive_path.c_str(),
                    png_source->named_count(), png_source->entries().size());
    }

    const isaec::data::Anm2Animation* animation = player.animation();
    std::printf("backend    %.*s\n", static_cast<int>(renderer.backend_name().size()),
                renderer.backend_name().data());
    std::printf("document   entry %zu fps %d layers %zu nulls %zu animations %zu\n",
                anm2_entry, document.fps, document.layers.size(), document.nulls.size(),
                document.animations.size());
    if (named) {
        std::printf("named      %zu/%zu entries resolved\n", archive.named_count(),
                    archive.entries().size());
    }
    std::printf("animation  %s (FrameNum %d, %s)\n", animation->name.c_str(),
                animation->frame_num, animation->loop ? "loop" : "once");
    if (!head_name.empty()) {
        std::printf("head       %s (second layer track)\n", head_name.c_str());
    }
    if (controllable) {
        std::printf("mode       playable: arrows/WASD move, Esc quits, fixed 60 Hz\n");
    }
    for (const isaec::data::Anm2Spritesheet& sheet : document.spritesheets) {
        const bool ok = sheet.id >= 0 &&
                        static_cast<isaec::usize>(sheet.id) < sheet_images.size() &&
                        sheet_resolved[static_cast<isaec::usize>(sheet.id)];
        if (ok) {
            const isaec::data::Image& image =
                sheet_images[static_cast<isaec::usize>(sheet.id)];
            std::printf("sheet      id %d %d x %d %s\n", sheet.id, image.width, image.height,
                        sheet.path.c_str());
        } else {
            std::printf("sheet      id %d unresolved %s\n", sheet.id, sheet.path.c_str());
        }
    }
    std::printf("viewport   %d x %d, pivot at centre, zoom 4x\n", width, height);
    std::printf("framebuffer %d x %d, RGBA8 source-over\n", width, height);
    std::fflush(stdout);

    constexpr isaec::f32 kZoom = 4.0f;
    const isaec::f32 origin_x = static_cast<isaec::f32>(width) * 0.5f;
    const isaec::f32 origin_y = static_cast<isaec::f32>(height) * 0.5f;
    isaec::f32 pan_x = 0.0f;
    isaec::f32 pan_y = 0.0f;

    // The playable route gets a plain room: the same geometry as the white-box
    // slice, drawn behind the real sprite. The sprite centre is clamped to the
    // interior so it stops at each wall instead of leaving the viewport.
    isaec::f32 room_x = 0.0f;
    isaec::f32 room_y = 0.0f;
    isaec::f32 room_w = 0.0f;
    isaec::f32 room_h = 0.0f;
    constexpr isaec::f32 kWall = 16.0f;
    constexpr isaec::f32 kPlayerMargin = 72.0f;
    if (controllable) {
        room_w = static_cast<isaec::f32>(width) * 0.70f;
        room_h = static_cast<isaec::f32>(height) * 0.65f;
        room_x = (static_cast<isaec::f32>(width) - room_w) * 0.5f;
        room_y = (static_cast<isaec::f32>(height) - room_h) * 0.5f;
        std::printf("room       %d x %d at %d, %d, wall 16\n",
                    static_cast<int>(room_w), static_cast<int>(room_h),
                    static_cast<int>(room_x), static_cast<int>(room_y));
    }
    std::string direction = "Down";
    if (requested.size() >= 5 && requested.compare(requested.size() - 5, 5, "Right") == 0) {
        direction = "Right";
    } else if (requested.size() >= 4 && requested.compare(requested.size() - 4, 4, "Left") == 0) {
        direction = "Left";
    } else if (requested.size() >= 4 && requested.compare(requested.size() - 4, 4, "Down") == 0) {
        direction = "Down";
    } else if (requested.size() >= 2 && requested.compare(requested.size() - 2, 2, "Up") == 0) {
        direction = "Up";
    }
    bool walking = requested.rfind("Walk", 0) == 0;
    bool idle_fallback = false;

    auto switch_direction = [&](const std::string& next, bool moving) {
        if (next == direction && (moving == walking || (!moving && idle_fallback))) return;
        bool now_walking = moving;
        const std::string name = std::string(moving ? "Walk" : "Idle") + next;
        if (!player.play(name)) {
            // Not every document has idle poses; keep the walk pose instead of
            // freezing the character.
            if (moving || !player.play("Walk" + next)) return;
            now_walking = true;
            idle_fallback = true;
        } else {
            idle_fallback = false;
        }
        direction = next;
        walking = now_walking;
        std::printf("direction  %s\n", player.animation()->name.c_str());
        std::fflush(stdout);
        head_name.clear();
        const std::string head = "Head" + next;
        for (const isaec::data::Anm2Animation& anim : document.animations) {
            if (anim.name == head) {
                head_name = head;
                break;
            }
        }
        if (!head_name.empty()) {
            head_player.set_document(&document);
            if (!head_player.play(head_name)) head_name.clear();
        }
    };

    constexpr auto kFrameTime = std::chrono::microseconds(16666);

    const auto started = std::chrono::steady_clock::now();
    auto previous = started;
    isaec::u64 frames = 0;
    isaec::u64 triggers = 0;
    isaec::u64 composited = 0;

    while (frames < frame_budget && renderer.alive()) {
        const auto frame_started = std::chrono::steady_clock::now();
        isaec::f32 dt = std::chrono::duration<isaec::f32>(frame_started - previous).count();
        previous = frame_started;
        if (dt > 0.25f) dt = 0.25f;  // a paused debugger must not skip seconds of animation
        player.update(dt);
        std::vector<int> fired;
        player.take_triggers(fired);
        triggers += fired.size();
        if (!head_name.empty()) {
            head_player.update(dt);
            std::vector<int> ignored;
            head_player.take_triggers(ignored);
        }
        if (controllable) {
            const auto* keys = SDL_GetKeyboardState(nullptr);
            const bool left = keys[SDL_SCANCODE_A] || keys[SDL_SCANCODE_LEFT];
            const bool right = keys[SDL_SCANCODE_D] || keys[SDL_SCANCODE_RIGHT];
            const bool up = keys[SDL_SCANCODE_W] || keys[SDL_SCANCODE_UP];
            const bool down = keys[SDL_SCANCODE_S] || keys[SDL_SCANCODE_DOWN];
            const isaec::f32 dx = static_cast<isaec::f32>((right ? 1 : 0) - (left ? 1 : 0));
            const isaec::f32 dy = static_cast<isaec::f32>((down ? 1 : 0) - (up ? 1 : 0));
            std::string next;
            if (dy < 0.0f) {
                next = "Up";
            } else if (dy > 0.0f) {
                next = "Down";
            } else if (dx < 0.0f) {
                next = "Left";
            } else if (dx > 0.0f) {
                next = "Right";
            }
            if (!next.empty()) {
                switch_direction(next, true);
                const isaec::f32 length = std::sqrt(dx * dx + dy * dy);
                constexpr isaec::f32 kSpeed = 220.0f;
                pan_x += dx / length * kSpeed * dt;
                pan_y += dy / length * kSpeed * dt;
                const isaec::f32 min_x = room_x + kWall + kPlayerMargin - origin_x;
                const isaec::f32 max_x = room_x + room_w - kWall - kPlayerMargin - origin_x;
                const isaec::f32 min_y = room_y + kWall + kPlayerMargin - origin_y;
                const isaec::f32 max_y = room_y + room_h - kWall - kPlayerMargin - origin_y;
                if (pan_x < min_x) pan_x = min_x;
                if (pan_x > max_x) pan_x = max_x;
                if (pan_y < min_y) pan_y = min_y;
                if (pan_y > max_y) pan_y = max_y;
            } else {
                switch_direction(direction, false);
            }
        }

        framebuffer.clear(0, 0, 0, 255);
        if (controllable) {
            // A 64x64 white tile is the source for every fill; the compositor
            // clamps scale to 64, so a 1x1 pixel could not cover the room.
            static const std::vector<isaec::u8> kWhiteTile(64 * 64 * 4, 255);
            const isaec::engine::RgbaView tile{kWhiteTile.data(), 64, 64};
            const auto fill = [&](isaec::f32 x, isaec::f32 y, isaec::f32 w, isaec::f32 h,
                                  isaec::u8 r, isaec::u8 g, isaec::u8 b) {
                isaec::engine::DrawCall call;
                call.src = {0, 0, 64, 64};
                call.x = x;
                call.y = y;
                call.scale_x = w / 64.0f;
                call.scale_y = h / 64.0f;
                call.red = r;
                call.green = g;
                call.blue = b;
                framebuffer.composite(tile, call);
            };
            fill(room_x, room_y, room_w, room_h, 36, 36, 44);
            fill(room_x, room_y, room_w, kWall, 150, 150, 160);
            fill(room_x, room_y + room_h - kWall, room_w, kWall, 150, 150, 160);
            fill(room_x, room_y, kWall, room_h, 150, 150, 160);
            fill(room_x + room_w - kWall, room_y, kWall, room_h, 150, 150, 160);
        }
        for (isaec::usize i = 0; i < document.layers.size(); ++i) {
            isaec::engine::LayerPose pose;
            const bool body_ready = player.layer_pose(i, pose) && pose.visible &&
                                    pose.crop_w > 0.0f && pose.crop_h > 0.0f;
            bool ready = body_ready;
            if (!ready && !head_name.empty()) {
                // This layer has no frame in the body animation; the sibling
                // head track owns it (the player document works this way).
                isaec::engine::LayerPose head_pose;
                if (head_player.layer_pose(i, head_pose) && head_pose.visible &&
                    head_pose.crop_w > 0.0f && head_pose.crop_h > 0.0f) {
                    pose = head_pose;
                    ready = true;
                }
            }
            if (!ready) continue;

            const int sheet_id = document.layers[i].spritesheet_id;
            const isaec::data::Image* sheet = &*fallback_image;
            if (sheet_id >= 0 && static_cast<isaec::usize>(sheet_id) < sheet_images.size() &&
                !sheet_images[static_cast<isaec::usize>(sheet_id)].empty()) {
                sheet = &sheet_images[static_cast<isaec::usize>(sheet_id)];
            }
            const isaec::engine::RgbaView sheet_view{sheet->rgba.data(), sheet->width,
                                                     sheet->height};

            isaec::engine::DrawCall call;
            call.src = {static_cast<isaec::i32>(std::lround(pose.crop_x)),
                        static_cast<isaec::i32>(std::lround(pose.crop_y)),
                        static_cast<isaec::i32>(std::lround(pose.crop_w)),
                        static_cast<isaec::i32>(std::lround(pose.crop_h))};
            call.x = origin_x + pan_x + pose.x * kZoom;
            call.y = origin_y + pan_y + pose.y * kZoom;
            call.scale_x = kZoom * pose.scale_x / 100.0f;
            call.scale_y = kZoom * pose.scale_y / 100.0f;
            call.alpha = static_cast<isaec::f32>(pose.alpha) / 255.0f;
            call.rotation = pose.rotation;
            call.pivot_x = pose.pivot_x;
            call.pivot_y = pose.pivot_y;
            call.red = pose.red;
            call.green = pose.green;
            call.blue = pose.blue;
            framebuffer.composite(sheet_view, call);
            ++composited;
        }

        if (!renderer.update_texture(view_texture, width, height, framebuffer.data(),
                                    framebuffer.byte_count())) {
            std::fprintf(stderr, "framebuffer upload failed\n");
            break;
        }
        isaec::engine::DrawCall present_call;
        present_call.texture = view_texture;
        present_call.src = {0, 0, width, height};
        present_call.x = 0.0f;
        present_call.y = 0.0f;
        renderer.submit(present_call);

        renderer.present();
        ++frames;

        const auto spent = std::chrono::steady_clock::now() - frame_started;
        if (spent < kFrameTime) std::this_thread::sleep_for(kFrameTime - spent);
    }

    const double elapsed =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();

    renderer.destroy_texture(view_texture);
    renderer.shutdown();

    std::printf("frames     %lld\n", static_cast<long long>(frames));
    std::printf("playing    %s\n", player.animation()->name.c_str());
    if (controllable) {
        std::printf("position   %d, %d (room px)\n",
                    static_cast<int>(origin_x + pan_x - room_x),
                    static_cast<int>(origin_y + pan_y - room_y));
    }
    std::printf("elapsed    %.3f s\n", elapsed);
    std::printf("animation  frame %d%s\n", player.frame_index(),
                player.finished() ? " (finished)" : "");
    std::printf("triggers   %lld\n", static_cast<long long>(triggers));
    std::printf("composited %lld\n", static_cast<long long>(composited));
    std::printf("draws      %lld\n", static_cast<long long>(renderer.draw_calls()));
    std::printf("presented  %lld\n", static_cast<long long>(renderer.presented()));
    std::printf("textures   %lld live\n", static_cast<long long>(renderer.live_textures()));
    return 0;
}

// The tone route is the only place this binary makes a sound. It plays a sine
// the code generates, never a game asset, so "the SDL backend reaches a device"
// is checkable on any machine with a sound card and on CI's dummy driver with
// none.
#if ISAEC_AUDIO
int run_tone(double seconds, double frequency) {
    if (!(seconds > 0.0) || !(frequency > 0.0)) {
        std::fprintf(stderr, "seconds and frequency must be positive\n");
        return 2;
    }

    constexpr isaec::i32 kRate = 48000;
    isaec::platform::SdlAudio audio;
    if (!audio.initialize(kRate, 2)) {
        std::fprintf(stderr, "audio initialize failed\n");
        return 1;
    }

    const auto frames = static_cast<isaec::usize>(seconds * static_cast<double>(kRate));
    std::vector<isaec::i16> pcm(frames * 2, 0);
    for (isaec::usize frame = 0; frame < frames; ++frame) {
        const double t = static_cast<double>(frame) / static_cast<double>(kRate);
        const auto value = static_cast<isaec::i16>(
            std::lround(std::sin(2.0 * 3.14159265358979323846 * frequency * t) * 12000.0));
        pcm[frame * 2] = value;
        pcm[frame * 2 + 1] = value;
    }

    isaec::engine::AudioClip clip;
    clip.samples = pcm.data();
    clip.frames = frames;
    clip.channels = 2;
    clip.sample_rate = kRate;

    const isaec::i32 sound = audio.create_sound(clip);
    const isaec::i32 channel = audio.play(sound, 1.0f, false);
    if (sound < 0 || channel < 0) {
        std::fprintf(stderr, "audio play failed\n");
        return 1;
    }

    std::this_thread::sleep_for(std::chrono::duration<double>(seconds));

    std::printf("audio     %.*s %d Hz %d ch\n", static_cast<int>(audio.backend_name().size()),
                audio.backend_name().data(), audio.output_sample_rate(),
                audio.output_channels());
    std::printf("sound     %lld, channel %lld, %zu active\n", static_cast<long long>(sound),
                static_cast<long long>(channel), audio.active_channels());
    std::printf("callback  %lld frames\n", static_cast<long long>(audio.callback_frames()));
    audio.shutdown();
    return 0;
}
#endif

int isaec_window_main(int argc, char** argv) {
    int cursor = 1;
    const std::string source = next_arg(argc, argv, cursor, "");
    if (source.empty()) {
        std::fprintf(stderr,
                     "usage: isaec_window <image.png|archive.a> [entry-index] "
                     "[frames] [width] [height]  |  isaec_window slice "
                     "[width] [height] [frames]  |  isaec_window anm2 <archive.a> "
                     "<anm2-entry> <png-entry> [animation|-] [frames] [width] [height]"
                     "  |  isaec_window play <archive.a> <anm2-entry> <png-entry> "
                     "[animation] [frames] [width] [height] [sheet-archive.a]"
                     "  |  isaec_window room <rooms.a> <entry> <room-index> "
                     "[frames] [width] [height]"
                     "  |  isaec_window walk <install-root> [room-index] "
                     "[frames] [width] [height]"
                     "  |  isaec_window smoke <install-root> <evidence-dir> "
                     "[width] [height] [inject-failure]"
                     "  |  isaec_window tone [seconds] [frequency]"
                     "  (frames 0 = play until Esc)\n");
        return 2;
    }

#if ISAEC_AUDIO
    if (source == "tone") {
        const double tone_seconds =
            std::strtod(next_arg(argc, argv, cursor, "1.0").c_str(), nullptr);
        const double tone_frequency =
            std::strtod(next_arg(argc, argv, cursor, "440").c_str(), nullptr);
        return run_tone(tone_seconds, tone_frequency);
    }
#endif

    if (source == "anm2") {
        const std::string archive_path = next_arg(argc, argv, cursor, "");
        const std::string anm2_arg = next_arg(argc, argv, cursor, "");
        const std::string png_arg = next_arg(argc, argv, cursor, "");
        if (archive_path.empty() || anm2_arg.empty() || png_arg.empty()) {
            std::fprintf(stderr,
                         "usage: isaec_window anm2 <archive.a> <anm2-entry> <png-entry> "
                         "[animation|-] [frames] [width] [height] [sheet-archive.a]\n");
            return 2;
        }
        std::string animation_arg = next_arg(argc, argv, cursor, "-");
        if (animation_arg == "-") animation_arg.clear();
        isaec::u64 anm2_frames = static_cast<isaec::u64>(
            std::strtoull(next_arg(argc, argv, cursor, "600").c_str(), nullptr, 10));
        if (anm2_frames == 0) anm2_frames = ~isaec::u64{0};
        const isaec::i32 anm2_width = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 anm2_height = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        const std::string sheet_archive = next_arg(argc, argv, cursor, "");
        return run_anm2(archive_path,
                        static_cast<isaec::usize>(std::strtoull(anm2_arg.c_str(), nullptr, 10)),
                        static_cast<isaec::usize>(std::strtoull(png_arg.c_str(), nullptr, 10)),
                        animation_arg, anm2_frames, anm2_width, anm2_height,
                        sheet_archive);
    }

    if (source == "play") {
        // Same asset arguments as `anm2`, but the character is driven by the
        // keyboard and the default run continues until Esc/close.
        const std::string archive_path = next_arg(argc, argv, cursor, "");
        const std::string anm2_arg = next_arg(argc, argv, cursor, "");
        const std::string png_arg = next_arg(argc, argv, cursor, "");
        if (archive_path.empty() || anm2_arg.empty() || png_arg.empty()) {
            std::fprintf(stderr,
                         "usage: isaec_window play <archive.a> <anm2-entry> <png-entry> "
                         "[animation] [frames] [width] [height] [sheet-archive.a]\n");
            return 2;
        }
        std::string animation_arg = next_arg(argc, argv, cursor, "WalkDown");
        if (animation_arg == "-") animation_arg = "WalkDown";
        isaec::u64 play_frames = static_cast<isaec::u64>(
            std::strtoull(next_arg(argc, argv, cursor, "0").c_str(), nullptr, 10));
        if (play_frames == 0) play_frames = ~isaec::u64{0};
        const isaec::i32 play_width = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 play_height = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        const std::string sheet_archive = next_arg(argc, argv, cursor, "");
        return run_anm2(archive_path,
                        static_cast<isaec::usize>(std::strtoull(anm2_arg.c_str(), nullptr, 10)),
                        static_cast<isaec::usize>(std::strtoull(png_arg.c_str(), nullptr, 10)),
                        animation_arg, play_frames, play_width, play_height,
                        sheet_archive, true);
    }

    if (source == "room") {
        const std::string archive_path = next_arg(argc, argv, cursor, "");
        const std::string entry_arg = next_arg(argc, argv, cursor, "");
        const std::string room_arg = next_arg(argc, argv, cursor, "");
        if (archive_path.empty() || entry_arg.empty() || room_arg.empty()) {
            std::fprintf(stderr,
                         "usage: isaec_window room <rooms.a> <entry> <room-index> "
                         "[frames] [width] [height]\n");
            return 2;
        }
        isaec::u64 room_frames = static_cast<isaec::u64>(
            std::strtoull(next_arg(argc, argv, cursor, "300").c_str(), nullptr, 10));
        if (room_frames == 0) room_frames = ~isaec::u64{0};
        const isaec::i32 room_width = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 room_height = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        return run_room(archive_path,
                        static_cast<isaec::usize>(std::strtoull(entry_arg.c_str(), nullptr, 10)),
                        static_cast<isaec::usize>(std::strtoull(room_arg.c_str(), nullptr, 10)),
                        room_frames, room_width, room_height);
    }

    if (source == "walk") {
        const std::string install_root = next_arg(argc, argv, cursor, "");
        if (install_root.empty()) {
            std::fprintf(stderr,
                         "usage: isaec_window walk <install-root> [room-index] "
                         "[frames] [width] [height]\n");
            return 2;
        }
        const isaec::usize walk_room = static_cast<isaec::usize>(
            std::strtoull(next_arg(argc, argv, cursor, "0").c_str(), nullptr, 10));
        isaec::u64 walk_frames = static_cast<isaec::u64>(
            std::strtoull(next_arg(argc, argv, cursor, "300").c_str(), nullptr, 10));
        if (walk_frames == 0) walk_frames = ~isaec::u64{0};
        const isaec::i32 walk_width = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 walk_height = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        return run_walk(install_root, walk_room, walk_frames, walk_width, walk_height);
    }

    if (source == "smoke") {
        // The headless acceptance route (#195): same install and same scene as
        // `walk`, but driven by the scripted smoke run, with no display, no
        // audio and no clock. The frame budget argument is not a budget here --
        // the script's own kSmokeTickCap ends the run -- so run_walk receives 0
        // and never consults it in this mode.
        const std::string install_root = next_arg(argc, argv, cursor, "");
        const std::string evidence_dir = next_arg(argc, argv, cursor, "");
        if (install_root.empty() || evidence_dir.empty()) {
            std::fprintf(stderr,
                         "usage: isaec_window smoke <install-root> <evidence-dir> "
                         "[width] [height] [inject-failure]\n");
            return 2;
        }
        const isaec::i32 smoke_width = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 smoke_height = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        g_smoke_inject_failure = next_arg(argc, argv, cursor, "");
        return run_walk(install_root, 0, 0, smoke_width, smoke_height, WalkMode::smoke,
                        evidence_dir);
    }

    if (source == "slice") {
        const isaec::i32 sw = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "1280").c_str(), nullptr, 10));
        const isaec::i32 sh = static_cast<isaec::i32>(
            std::strtol(next_arg(argc, argv, cursor, "720").c_str(), nullptr, 10));
        isaec::u64 slice_frames = static_cast<isaec::u64>(
            std::strtoull(next_arg(argc, argv, cursor, "300").c_str(), nullptr, 10));
        // A zero frame budget means "play until Esc/close" — the playtesting
        // mode. A default budget keeps headless smoke runs self-terminating.
        if (slice_frames == 0) slice_frames = ~isaec::u64{0};
        return run_slice(sw, sh, slice_frames);
    }

    const bool from_archive = ends_with(source, ".a");

    std::string index_arg;
    std::string frames_arg;
    std::string width_arg;
    std::string height_arg;
    if (from_archive) {
        index_arg = next_arg(argc, argv, cursor, "0");
        frames_arg = next_arg(argc, argv, cursor, "600");
    } else {
        frames_arg = next_arg(argc, argv, cursor, "600");
    }
    width_arg = next_arg(argc, argv, cursor, "1280");
    height_arg = next_arg(argc, argv, cursor, "720");

    isaec::i32 width = static_cast<isaec::i32>(std::strtol(width_arg.c_str(), nullptr, 10));
    isaec::i32 height = static_cast<isaec::i32>(std::strtol(height_arg.c_str(), nullptr, 10));
    const auto frame_budget =
        static_cast<isaec::u64>(std::strtoull(frames_arg.c_str(), nullptr, 10));
    if (frame_budget == 0) {
        std::fprintf(stderr, "frame budget must be positive\n");
        return 2;
    }

    // From here on the source is the only thing that differs: both modes hand
    // back encoded image bytes plus a label for them.
    std::vector<isaec::u8> encoded;
    std::string label = source;
    std::string origin;

    if (from_archive) {
        const auto entry_index =
            static_cast<isaec::usize>(std::strtoull(index_arg.c_str(), nullptr, 10));
        isaec::data::Archive archive;
        if (!archive.open(source)) {
            std::fprintf(stderr, "%s\n", archive.error().c_str());
            return 1;
        }
        if (!archive.decode(entry_index, encoded)) {
            std::fprintf(stderr, "%s: %s\n", source.c_str(), archive.error().c_str());
            return 1;
        }
        const isaec::data::ArchiveEntry& entry = archive.entries()[entry_index];

        // The official modding ResourceExtractor ships the resource manifest at
        // <install>/tools/ResourceExtractor/filelist.txt and the archives sit at
        // <install>/resources/packed/*.a, so three parent_path() hops reach the
        // install root. Missing manifest is not an error: names are a nicety.
        std::filesystem::path manifest =
            std::filesystem::path(source).parent_path().parent_path().parent_path() /
            "tools" / "ResourceExtractor" / "filelist.txt";
        const bool named = archive.load_names(manifest);
        if (named) {
            origin = std::string(archive.describe()) + "  " +
                     std::to_string(archive.named_count()) + "/" +
                     std::to_string(archive.entries().size()) + " named";
        } else {
            origin = archive.describe();
        }
        if (archive.is_stored(entry_index)) origin += " stored";
        origin += "  hash=" + [&] {
            char hash[16];
            std::snprintf(hash, sizeof hash, "0x%08x", entry.name_hash);
            return std::string(hash);
        }();

        const std::string resource = named ? archive.name(entry_index) : std::string{};
        label = resource.empty() ? std::string("entry ") + std::to_string(entry_index)
                                 : "entry " + std::to_string(entry_index) + " " + resource;
        if (!resource.empty()) origin += "  " + resource;
    } else if (!read_file(source.c_str(), encoded)) {
        return 1;
    }

    const auto decoded = isaec::data::decode_png(encoded.data(), encoded.size());
    if (!decoded) {
        std::fprintf(stderr, "not a decodable PNG: %s\n", label.c_str());
        return 1;
    }

    isaec::platform::SdlRenderer renderer("isaec", width, height);
    if (!renderer.initialize(width, height)) {
        std::fprintf(stderr, "renderer initialize failed\n");
        return 1;
    }

    const isaec::i32 texture =
        renderer.create_texture(decoded->width, decoded->height, decoded->rgba.data(),
                                decoded->rgba.size());
    if (texture < 0) {
        std::fprintf(stderr, "texture upload failed\n");
        renderer.shutdown();
        return 1;
    }

    std::printf("backend   %.*s\n", static_cast<int>(renderer.backend_name().size()),
                renderer.backend_name().data());
    if (!origin.empty()) std::printf("archive   %s\n", origin.c_str());
    std::printf("image     %s %d x %d\n", label.c_str(), decoded->width, decoded->height);
    std::printf("viewport  %d x %d\n", width, height);
    std::fflush(stdout);

    const isaec::engine::DrawCall call{
        texture,
        {0, 0, decoded->width, decoded->height},
        static_cast<isaec::f32>((width - decoded->width) / 2),
        static_cast<isaec::f32>((height - decoded->height) / 2),
        1.0f,
        1.0f,
        1.0f,
    };

    // A fixed frame budget rather than an event loop: this binary has to be
    // runnable unattended as a check, so it terminates on its own.
    constexpr auto kFrameTime = std::chrono::microseconds(16666);
    const auto started = std::chrono::steady_clock::now();
    isaec::u64 frames = 0;

    while (frames < frame_budget && renderer.alive()) {
        const auto frame_started = std::chrono::steady_clock::now();

        renderer.submit(call);
        renderer.present();
        ++frames;

        const auto spent = std::chrono::steady_clock::now() - frame_started;
        if (spent < kFrameTime) std::this_thread::sleep_for(kFrameTime - spent);
    }

    const double elapsed =
        std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();

    renderer.destroy_texture(texture);
    renderer.shutdown();

    std::printf("frames    %lld\n", static_cast<long long>(frames));
    std::printf("elapsed   %.3f s\n", elapsed);
    std::printf("draws     %lld\n", static_cast<long long>(renderer.draw_calls()));
    std::printf("presented %lld\n", static_cast<long long>(renderer.presented()));
    std::printf("textures  %lld live\n", static_cast<long long>(renderer.live_textures()));
    return 0;
}
// The desktop binary keeps the ordinary entry point. Android's SDLActivity
// looks for SDL_main in libmain.so instead, so the shared build leaves main()
// out and android_main.cpp supplies the adapter.
#ifndef ISAEC_ANDROID
int main(int argc, char** argv) { return isaec_window_main(argc, argv); }
#endif
