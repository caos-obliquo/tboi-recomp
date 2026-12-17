// Android entry point.
//
// SDLActivity loads libSDL2.so, then libmain.so, and calls the SDL_main symbol
// there. The desktop binary passes argv positionally, so this adapter resolves
// a user-supplied install root and presents the same argv shapes:
//
//   - install root absent: slice at 1280x720 with no frame budget, which reads
//     no game data and is the play-until-close mode.
//   - <root>/resources/packed is a directory and <root>/SMOKE exists: smoke
//     with evidence at <storage_base>/isaec-evidence, 1280x720.
//   - <root>/resources/packed is a directory without SMOKE: walk with room 0,
//     0 frames (play until close), 1280x720.
//   - <root>/resources/packed is present-but-invalid or cannot be classified:
//     walk, so run_walk fails with the typed asset error and exits 1. A SMOKE
//     marker is ignored unless resources/packed was confirmed to be a
//     directory, and slice is never a fallback for an existing install.
//
// Candidate roots are checked in order: app-specific external files dir
// (<ext>/isaec-install), then internal files dir (<internal>/isaec-install).
// The slice remains the only mode that needs no supplied game data (issue #66):
// there is no archive picker and no touch input yet, and game archives are
// never packaged into the APK.

#include "isaec/platform/types.hpp"

#include <SDL.h>
#include <SDL_log.h>
#include <SDL_main.h>
#include <SDL_system.h>

#include <filesystem>
#include <string>
#include <system_error>
#include <vector>

int isaec_window_main(int argc, char** argv);

#if ISAEC_ANDROID
namespace {

namespace fs = std::filesystem;

struct Candidate {
    fs::path root;
    fs::path evidence;
};

enum class InstallState { absent, valid, corrupt_present };

struct SelectedInstall {
    InstallState state = InstallState::absent;
    Candidate candidate;
};

std::vector<Candidate> candidate_roots() {
    std::vector<Candidate> candidates;
    const auto add = [&candidates](const char* base) {
        if (base == nullptr || *base == '\0') return;
        const fs::path base_path(base);
        candidates.push_back(Candidate{base_path / "isaec-install",
                                       base_path / "isaec-evidence"});
    };
    add(SDL_AndroidGetExternalStoragePath());
    add(SDL_AndroidGetInternalStoragePath());
    return candidates;
}

InstallState classify_candidate(const fs::path& root) {
    const fs::path packed = root / "resources" / "packed";
    std::error_code ec;
    const bool present = fs::exists(packed, ec);
    if (ec) return InstallState::corrupt_present;
    if (!present) return InstallState::absent;
    ec.clear();
    const bool directory = fs::is_directory(packed, ec);
    if (ec) return InstallState::corrupt_present;
    return directory ? InstallState::valid : InstallState::corrupt_present;
}

bool has_smoke_marker(const fs::path& root) {
    std::error_code ec;
    const bool present = fs::exists(root / "SMOKE", ec);
    return !ec && present;
}

SelectedInstall select_install(const std::vector<Candidate>& candidates) {
    for (const Candidate& candidate : candidates) {
        const InstallState state = classify_candidate(candidate.root);
        if (state == InstallState::absent) continue;
        SelectedInstall selected;
        selected.state = state;
        selected.candidate = candidate;
        return selected;
    }
    return SelectedInstall{};
}

}  // namespace
#endif

int SDL_main(int, char**) {
#if ISAEC_ANDROID
    static char arg0[] = "isaec_window";
    static char arg_slice[] = "slice";
    static char arg_smoke[] = "smoke";
    static char arg_walk[] = "walk";
    static char arg_zero[] = "0";
    static char arg_width[] = "1280";
    static char arg_height[] = "720";

    const std::vector<Candidate> candidates = candidate_roots();
    fs::path expected_packed = fs::path("isaec-install") / "resources" / "packed";
    if (!candidates.empty()) {
        expected_packed = candidates.front().root / "resources" / "packed";
    }

    const SelectedInstall selected = select_install(candidates);
    if (selected.state == InstallState::absent) {
        const std::string expected = expected_packed.string();
        SDL_Log("isaec: install root missing; expected %s; running slice fallback",
                expected.c_str());
        char* argv[] = {arg0, arg_slice, arg_width, arg_height, nullptr};
        return isaec_window_main(4, argv);
    }

    const std::string root = selected.candidate.root.string();
    if (selected.state == InstallState::valid &&
        has_smoke_marker(selected.candidate.root)) {
        const std::string evidence = selected.candidate.evidence.string();
        SDL_Log("isaec: SMOKE marker found; running smoke with evidence %s",
                evidence.c_str());
        char* argv[] = {arg0,
                        arg_smoke,
                        root.data(),
                        evidence.data(),
                        arg_width,
                        arg_height,
                        nullptr};
        return isaec_window_main(6, argv);
    }

    SDL_Log("isaec: install root %s found; running walk", root.c_str());
    char* argv[] = {arg0,
                    arg_walk,
                    root.data(),
                    arg_zero,
                    arg_zero,
                    arg_width,
                    arg_height,
                    nullptr};
    return isaec_window_main(7, argv);
#else
    static char arg0[] = "isaec_window";
    static char arg1[] = "slice";
    static char arg2[] = "1280";
    static char arg3[] = "720";
    char* argv[] = {arg0, arg1, arg2, arg3, nullptr};
    return isaec_window_main(4, argv);
#endif
}
