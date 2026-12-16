// The deterministic smoke script over the room state machine (#195): the full
// pass, a replay, the deliberately broken slice, a degenerate room and the
// warm-game refusal.
//
// Every case runs in memory with no SDL, no sound card, no install and no file
// I/O: the script's inputs are fixed and there is no clock or entropy source, so
// a green suite here is the install-free half of the #195 acceptance facts.
//
// The cases assert observable state and check behaviour, never the script's
// internal constants: a rule change should move the state, not the assertions.

#include "isaec/engine/smoke_run.hpp"

#include <cstddef>
#include <string>
#include <vector>

#include "isaec/engine/room_game.hpp"
#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

// The two fixed constants of the script, asserted where they are published: the
// seed is fixed because there is no RNG, and the cap is what turns a rule that
// never fires into a named failure instead of a loop with no end.
static_assert(kSmokeSeed == 0, "the smoke script must have no seed: there is no RNG");
static_assert(kSmokeTickCap == 1200, "the smoke script's tick cap is 1200");

// A caller loop that ignores `finished()` must fail the case, not hang the suite.
inline constexpr int kLoopGuard = 4 * static_cast<int>(kSmokeTickCap);

// A 15x9 basement room at 64 px per cell: 960x576 px, player spawn (480, 288).
// The same in-memory geometry `test_room_game.cpp` uses; no game bytes.
RoomGeometry basement_room() {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 64.0f;
    geometry.width = 15;
    geometry.height = 9;
    return geometry;
}

// Drive the script to completion exactly as the documented caller loop does.
void drive(SmokeRun& run, RoomGame& game, const RoomGeometry& geometry) {
    int guard = 0;
    while (!run.finished()) {
        const GameInput input = run.next();
        run.after_tick(game.tick(input, geometry));
        ++guard;
        REQUIRE(guard <= kLoopGuard);
    }
}

// The check emitted under this name, or nullptr when the run never got to that
// phase. Returning the check rather than a bool keeps "absent" and "failed"
// distinguishable, which is the whole point of the warm-game case.
const SmokeCheck* find_check(const SmokeResult& result, const std::string& name) {
    for (const SmokeCheck& check : result.checks) {
        if (check.name == name) return &check;
    }
    return nullptr;
}

// Exact, field-by-field comparison: the script has no clock and no RNG, so two
// runs of it must agree bit for bit, not approximately. Floats are compared with
// `==` exactly as `same_state()` in `test_room_game.cpp` does.
bool same_room(const RoomGame& a, const RoomGame& b) {
    if (a.spawn.x != b.spawn.x || a.spawn.y != b.spawn.y) return false;
    if (a.player.x != b.player.x || a.player.y != b.player.y) return false;
    if (a.facing != b.facing || a.health != b.health) return false;
    if (a.invulnerability != b.invulnerability) return false;
    if (a.fire_cooldown != b.fire_cooldown) return false;
    if (a.phase != b.phase || a.ticks != b.ticks) return false;
    if (a.tears_fired != b.tears_fired || a.enemy_hits != b.enemy_hits) return false;
    if (a.pickups_collected != b.pickups_collected) return false;
    if (a.damage_taken != b.damage_taken) return false;
    if (a.enemy.x != b.enemy.x || a.enemy.y != b.enemy.y) return false;
    if (a.enemy.health != b.enemy.health || a.enemy.alive != b.enemy.alive) return false;
    if (a.pickup.x != b.pickup.x || a.pickup.y != b.pickup.y) return false;
    if (a.pickup.taken != b.pickup.taken) return false;
    if (a.tears.size() != b.tears.size()) return false;
    for (std::size_t i = 0; i < a.tears.size(); ++i) {
        if (a.tears[i].x != b.tears[i].x || a.tears[i].y != b.tears[i].y) return false;
        if (a.tears[i].vx != b.tears[i].vx || a.tears[i].vy != b.tears[i].vy) return false;
        if (a.tears[i].life != b.tears[i].life) return false;
    }
    return true;
}

}  // namespace

// The happy path: a fresh room becomes a clean room, and every #195 rule is
// named, in phase order, on the way. The checks are asserted in order because
// the order is the contract: `failed` is the first failure, so a reordering
// would change which rule a broken slice is blamed on.
ISAEC_TEST(smoke_run_passes_every_rule) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    SmokeRun run(game, geometry);
    drive(run, game, geometry);

    REQUIRE(run.finished());
    const SmokeResult& result = run.result();
    REQUIRE(result.ok);
    CHECK(result.failed.empty());
    CHECK(result.ticks > 0);
    CHECK(result.ticks <= kSmokeTickCap);

    const std::vector<std::string> expected = {
        "player_moved",      "player_damaged", "enemy_died",      "tear_fired_and_removed",
        "pickup_collected",  "player_died",    "restart_clean",
    };
    REQUIRE(result.checks.size() == expected.size());
    for (std::size_t i = 0; i < expected.size(); ++i) {
        CHECK(result.checks[i].name == expected[i]);
        CHECK(result.checks[i].passed);
        CHECK(!result.checks[i].detail.empty());
    }

    // The final state is the clean restart the last check claims: the same room
    // a first launch would start from, with nothing left of the attempt.
    CHECK(game.phase == GamePhase::playing);
    CHECK(game.health == kPlayerHealth);
    CHECK(game.enemy.health == kEnemyHealth);
    CHECK(game.enemy.alive);
    CHECK(!game.pickup.taken);
    CHECK(game.tears.empty());
    CHECK(game.ticks == 0);
    CHECK(game.tears_fired == 0);
    CHECK(game.enemy_hits == 0);
    CHECK(game.pickups_collected == 0);
    CHECK(game.damage_taken == 0);
}

// Two runs from two fresh rooms are the same run: same tick count, same check
// names, same pass flags, byte-identical detail strings and the same final state.
// Nothing in the script reads a clock or an entropy source, so a divergence here
// is a real nondeterminism, not a timing difference.
ISAEC_TEST(smoke_run_is_replay_deterministic) {
    const RoomGeometry geometry = basement_room();
    RoomGame first;
    first.reset(geometry);
    RoomGame second;
    second.reset(geometry);

    SmokeRun first_run(first, geometry);
    drive(first_run, first, geometry);
    SmokeRun second_run(second, geometry);
    drive(second_run, second, geometry);

    const SmokeResult& a = first_run.result();
    const SmokeResult& b = second_run.result();
    REQUIRE(a.ok);
    REQUIRE(b.ok);
    CHECK(a.ticks == b.ticks);
    REQUIRE(a.checks.size() == b.checks.size());
    for (std::size_t i = 0; i < a.checks.size(); ++i) {
        CHECK(a.checks[i].name == b.checks[i].name);
        CHECK(a.checks[i].passed == b.checks[i].passed);
        CHECK(a.checks[i].detail == b.checks[i].detail);
    }
    CHECK(a.failed == b.failed);
    CHECK(same_room(first, second));
}

// The deliberately broken slice: a room that is already dead cannot move the
// player, so the run must stop at the cap and name `player_moved` -- the rule
// that actually failed, not the last phase it happened to reach.
ISAEC_TEST(smoke_run_names_player_moved_for_a_pre_broken_slice) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);
    game.phase = GamePhase::dead;  // still a fresh game: ticks == 0
    REQUIRE(game.ticks == 0);

    SmokeRun run(game, geometry);
    drive(run, game, geometry);

    REQUIRE(run.finished());
    const SmokeResult& result = run.result();
    CHECK(!result.ok);
    CHECK(result.failed == "player_moved");
    CHECK(result.ticks <= kSmokeTickCap);
    const SmokeCheck* moved = find_check(result, "player_moved");
    REQUIRE(moved != nullptr);
    CHECK(!moved->passed);
    // The run stopped on the first phase: a broken slice is not credited with
    // the rules it never exercised.
    CHECK(result.checks.size() == 1);
    // A dead room freezes the player, so the cap is what ends the run.
    CHECK(game.ticks <= kSmokeTickCap);
}

// A degenerate room (no cells) moves nothing either, so the run must terminate
// by the cap instead of looping forever. This is the no-infinite-loop proof: the
// phase can never complete, and the script says so within a bounded tick count.
ISAEC_TEST(smoke_run_terminates_on_a_degenerate_room) {
    const RoomGeometry geometry{};
    RoomGame game;
    game.reset(geometry);

    SmokeRun run(game, geometry);
    drive(run, game, geometry);

    REQUIRE(run.finished());
    const SmokeResult& result = run.result();
    CHECK(!result.ok);
    CHECK(result.failed == "player_moved");
    CHECK(result.ticks <= kSmokeTickCap);
    const SmokeCheck* moved = find_check(result, "player_moved");
    REQUIRE(moved != nullptr);
    CHECK(!moved->passed);
}

// The stale-state hole the wave-1 verifier measured. Fifty idle ticks leave one
// contact of damage behind; the script used to accept that inherited damage as
// its own and report `ok` on a slice it never drove from the start. The refusal
// must name the precondition, and no `player_damaged` pass may appear at all.
ISAEC_TEST(smoke_run_refuses_a_warmed_game) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    // Positive control for the premise: the warmup really did inherit damage,
    // which is the state that used to satisfy `player_damaged` for free.
    const GameInput idle{};
    for (int i = 0; i < 50; ++i) game.tick(idle, geometry);
    REQUIRE(game.ticks == 50);
    REQUIRE(game.damage_taken >= 1);

    SmokeRun run(game, geometry);
    // Refused before the first tick: the caller loop has nothing to do and the
    // script cannot advance the room it was handed.
    CHECK(run.finished());
    CHECK(game.ticks == 50);

    drive(run, game, geometry);
    const SmokeResult& result = run.result();
    CHECK(!result.ok);
    CHECK(result.failed == "game_is_fresh");
    CHECK(result.ticks == 0);
    REQUIRE(!result.checks.empty());
    CHECK(result.checks.front().name == "game_is_fresh");
    CHECK(!result.checks.front().passed);

    // The regression this case exists for: the warm run must not carry a passing
    // `player_damaged`, whether the check is absent or reported as failed.
    const SmokeCheck* damaged = find_check(result, "player_damaged");
    CHECK(damaged == nullptr || !damaged->passed);
}
