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
#include <limits>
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

// Adversarial: the public contract says a finished run returns a default input
// and `after_tick` is ignored. A caller that keeps calling either after the end
// must not be able to advance a finished run or change its recorded result.
ISAEC_TEST(smoke_run_next_is_idempotent_and_idle_after_finish) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    SmokeRun run(game, geometry);
    REQUIRE(!run.finished());
    const GameInput first = run.next();
    const GameInput again = run.next();
    CHECK(first.move.axis_x == 1.0f);
    CHECK(first.move.axis_y == 0.0f);
    CHECK(first.fire == false);
    CHECK(again.move.axis_x == first.move.axis_x);
    CHECK(again.move.axis_y == first.move.axis_y);
    CHECK(again.fire == first.fire);

    drive(run, game, geometry);
    REQUIRE(run.finished());
    const SmokeResult snapshot = run.result();
    CHECK(snapshot.ok);
    REQUIRE(snapshot.checks.size() == 7);

    for (int i = 0; i < 3; ++i) {
        const GameInput after_end = run.next();
        CHECK(after_end.move.axis_x == 0.0f);
        CHECK(after_end.move.axis_y == 0.0f);
        CHECK(after_end.fire == false);
    }

    // Fabricated events delivered after the end must not append checks or move
    // the tick count: the finished guard has to run before any observation.
    GameEvents bogus;
    bogus.enemy_hit = true;
    bogus.enemy_died = true;
    bogus.pickup_collected = true;
    bogus.player_damaged = true;
    bogus.player_died = true;
    for (int i = 0; i < 3; ++i) run.after_tick(bogus);
    CHECK(run.finished());
    const SmokeResult& after = run.result();
    CHECK(after.ok == snapshot.ok);
    CHECK(after.ticks == snapshot.ticks);
    CHECK(after.failed == snapshot.failed);
    REQUIRE(after.checks.size() == snapshot.checks.size());
    CHECK(after.checks.back().name == "restart_clean");
}

// Adversarial boundary: `ticks == 1` is the smallest warm state, so it must be
// refused exactly like the 50-tick case. The refusal must not touch the game it
// was handed, must emit exactly one failed check, and must not contain any phase
// check that could be mistaken for a pass.
ISAEC_TEST(smoke_run_refuses_at_the_smallest_warm_boundary) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);
    game.tick(GameInput{}, geometry);
    REQUIRE(game.ticks == 1);
    const auto player_before = game.player;
    const i32 health_before = game.health;

    SmokeRun run(game, geometry);
    CHECK(run.finished());
    const GameInput input = run.next();
    CHECK(input.move.axis_x == 0.0f);
    CHECK(input.move.axis_y == 0.0f);
    CHECK(input.fire == false);

    run.after_tick(GameEvents{});
    CHECK(game.ticks == 1);
    CHECK(game.player.x == player_before.x);
    CHECK(game.player.y == player_before.y);
    CHECK(game.health == health_before);

    const SmokeResult& result = run.result();
    CHECK(!result.ok);
    CHECK(result.failed == "game_is_fresh");
    CHECK(result.ticks == 0);
    REQUIRE(result.checks.size() == 1);
    CHECK(result.checks[0].name == "game_is_fresh");
    CHECK(!result.checks[0].passed);
    CHECK(!result.checks[0].detail.empty());
    CHECK(find_check(result, "player_damaged") == nullptr);
    CHECK(find_check(result, "player_moved") == nullptr);

    // Oversized warm tick count: refusal still names the precondition and
    // formats the boundary value without overflowing or truncating it.
    RoomGame huge;
    huge.reset(geometry);
    huge.ticks = std::numeric_limits<u64>::max();
    SmokeRun huge_run(huge, geometry);
    CHECK(huge_run.finished());
    const SmokeResult& huge_result = huge_run.result();
    CHECK(!huge_result.ok);
    CHECK(huge_result.failed == "game_is_fresh");
    CHECK(huge_result.ticks == 0);
    REQUIRE(huge_result.checks.size() == 1);
    CHECK(huge_result.checks[0].detail.find("18446744073709551615") !=
          std::string::npos);
}

// Adversarial boundary: the cap is the no-infinite-loop guarantee, so it must
// fire on exactly `kSmokeTickCap` ticks for every geometry that cannot finish a
// phase -- a dead room, a zero-cell room and a non-positive cell size.
ISAEC_TEST(smoke_run_cap_fires_exactly_at_the_boundary) {
    const RoomGeometry geometry = basement_room();

    RoomGame dead_game;
    dead_game.reset(geometry);
    dead_game.phase = GamePhase::dead;
    REQUIRE(dead_game.ticks == 0);
    SmokeRun dead_run(dead_game, geometry);
    drive(dead_run, dead_game, geometry);
    const SmokeResult& dead_result = dead_run.result();
    CHECK(!dead_result.ok);
    CHECK(dead_result.failed == "player_moved");
    CHECK(dead_result.ticks == kSmokeTickCap);
    CHECK(dead_game.ticks == kSmokeTickCap);
    REQUIRE(dead_result.checks.size() == 1);
    CHECK(dead_result.checks[0].name == "player_moved");
    CHECK(!dead_result.checks[0].passed);

    RoomGeometry zero_width;
    zero_width.origin = RoomPoint{0.0f, 0.0f};
    zero_width.cell = 64.0f;
    zero_width.width = 0;
    zero_width.height = 9;
    RoomGame zero_width_game;
    zero_width_game.reset(zero_width);
    SmokeRun zero_width_run(zero_width_game, zero_width);
    drive(zero_width_run, zero_width_game, zero_width);
    const SmokeResult& zero_width_result = zero_width_run.result();
    CHECK(!zero_width_result.ok);
    CHECK(zero_width_result.failed == "player_moved");
    CHECK(zero_width_result.ticks == kSmokeTickCap);
    CHECK(zero_width_game.ticks == kSmokeTickCap);
    REQUIRE(zero_width_result.checks.size() == 1);
    CHECK(zero_width_result.checks[0].name == "player_moved");
    CHECK(!zero_width_result.checks[0].passed);

    RoomGeometry negative_cell;
    negative_cell.origin = RoomPoint{0.0f, 0.0f};
    negative_cell.cell = -64.0f;
    negative_cell.width = 15;
    negative_cell.height = 9;
    RoomGame negative_game;
    negative_game.reset(negative_cell);
    SmokeRun negative_run(negative_game, negative_cell);
    drive(negative_run, negative_game, negative_cell);
    const SmokeResult& negative_result = negative_run.result();
    CHECK(!negative_result.ok);
    CHECK(negative_result.failed == "player_moved");
    CHECK(negative_result.ticks == kSmokeTickCap);
    CHECK(negative_game.ticks == kSmokeTickCap);
    REQUIRE(negative_result.checks.size() == 1);
    CHECK(!negative_result.checks[0].passed);
}

// Adversarial concurrency/shared-state probe: two runs advanced tick by tick in
// lockstep must still agree bit for bit, which rules out state hidden in a
// static or shared between instances of the script.
ISAEC_TEST(smoke_run_interleaved_runs_are_identical) {
    const RoomGeometry geometry = basement_room();
    RoomGame first;
    first.reset(geometry);
    RoomGame second;
    second.reset(geometry);
    SmokeRun first_run(first, geometry);
    SmokeRun second_run(second, geometry);

    int guard = 0;
    while (!first_run.finished() || !second_run.finished()) {
        if (!first_run.finished()) {
            const GameInput input = first_run.next();
            first_run.after_tick(first.tick(input, geometry));
        }
        if (!second_run.finished()) {
            const GameInput input = second_run.next();
            second_run.after_tick(second.tick(input, geometry));
        }
        ++guard;
        REQUIRE(guard <= kLoopGuard);
    }

    const SmokeResult& a = first_run.result();
    const SmokeResult& b = second_run.result();
    REQUIRE(a.ok);
    REQUIRE(b.ok);
    REQUIRE(a.ticks == b.ticks);
    CHECK(a.failed == "");
    CHECK(b.failed == "");
    REQUIRE(a.checks.size() == 7);
    REQUIRE(b.checks.size() == a.checks.size());
    for (std::size_t i = 0; i < a.checks.size(); ++i) {
        CHECK(a.checks[i].name == b.checks[i].name);
        CHECK(a.checks[i].passed == b.checks[i].passed);
        CHECK(a.checks[i].detail == b.checks[i].detail);
    }
    CHECK(same_room(first, second));
}

// Adversarial idempotency probe: a completed run ends on a clean restart, so the
// same RoomGame object can immediately drive a second script and must produce
// the identical result and final state -- the script leaves nothing behind.
ISAEC_TEST(smoke_run_is_idempotent_over_a_completed_room) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    SmokeRun first_run(game, geometry);
    drive(first_run, game, geometry);
    const SmokeResult& a = first_run.result();
    REQUIRE(a.ok);
    REQUIRE(game.ticks == 0);
    REQUIRE(a.checks.size() == 7);

    SmokeRun second_run(game, geometry);
    drive(second_run, game, geometry);
    const SmokeResult& b = second_run.result();
    CHECK(b.ok);
    CHECK(b.ticks == a.ticks);
    CHECK(b.failed == "");
    REQUIRE(b.checks.size() == a.checks.size());
    for (std::size_t i = 0; i < a.checks.size(); ++i) {
        CHECK(b.checks[i].name == a.checks[i].name);
        CHECK(b.checks[i].passed == a.checks[i].passed);
        CHECK(b.checks[i].detail == a.checks[i].detail);
    }

    RoomGame fresh;
    fresh.reset(geometry);
    CHECK(same_room(game, fresh));
}
