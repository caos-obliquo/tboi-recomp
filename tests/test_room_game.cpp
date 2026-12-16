// Room gameplay: tears, the enemy, contact damage, the pickup, death and
// restart (#194 phase B). The state machine is SDL-free, so every rule here is
// asserted with no window, no sound card and no install.
//
// The room geometry is built in memory (15x9 cells at 64 px, #194 D2), so no
// game bytes are involved and nothing depends on a particular patch level.

#include "isaec/engine/room_game.hpp"

#include <cmath>
#include <cstddef>
#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

bool approx(f32 a, f32 b) { return std::fabs(a - b) < 0.001f; }

// A 15x9 basement room at 64 px per cell: 960x576 px, player spawn (480, 288).
// No doors, so the whole border ring is wall and a tear cannot leave through an
// opening.
RoomGeometry basement_room() {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 64.0f;
    geometry.width = 15;
    geometry.height = 9;
    return geometry;
}

// A 20x30 room: 1280x1920 px, spawn (640, 960). Tall enough that a tear fired
// straight up runs out its 90-tick life before it reaches the top wall.
RoomGeometry tall_room() {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 64.0f;
    geometry.width = 20;
    geometry.height = 30;
    return geometry;
}

GameInput idle() { return GameInput{}; }

GameInput move_input(f32 x, f32 y) {
    GameInput input;
    input.move = SandboxMove{x, y};
    return input;
}

// A held trigger with no movement. Aiming is `game.facing`, which a moving
// player would also set; firing without walking keeps the tear's origin exactly
// at the player so the travel arithmetic is exact.
GameInput fire_input() {
    GameInput input;
    input.fire = true;
    return input;
}

// Exact field-by-field comparison: the state machine is deterministic, so two
// replays of the same input sequence must agree bit for bit, not approximately.
bool same_state(const RoomGame& a, const RoomGame& b) {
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

// B1: the spawn ruling. Player at the interior centre derived from the parsed
// dimensions; enemy 2 cells right of it; pickup 2 cells below it.
ISAEC_TEST(room_game_reset_places_player_enemy_and_pickup) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    CHECK(approx(game.spawn.x, 480.0f));
    CHECK(approx(game.spawn.y, 288.0f));
    CHECK(approx(game.player.x, 480.0f));
    CHECK(approx(game.player.y, 288.0f));
    CHECK(approx(game.enemy.x, 480.0f + kSpawnCellOffset * geometry.cell));
    CHECK(approx(game.enemy.y, 288.0f));
    CHECK(approx(game.pickup.x, 480.0f));
    CHECK(approx(game.pickup.y, 288.0f + kSpawnCellOffset * geometry.cell));

    CHECK(game.health == kPlayerHealth);
    CHECK(game.health == 6);  // six half-hearts, the #194 rule
    CHECK(game.facing == Facing::down);
    CHECK(game.phase == GamePhase::playing);
    CHECK(game.ticks == 0);
    CHECK(game.enemy.health == kEnemyHealth);
    CHECK(game.enemy.alive);
    CHECK(!game.pickup.taken);
    CHECK(game.tears.empty());
    CHECK(game.invulnerability == 0);
    CHECK(game.fire_cooldown == 0);
    CHECK(game.tears_fired == 0);
    CHECK(game.enemy_hits == 0);
    CHECK(game.pickups_collected == 0);
    CHECK(game.damage_taken == 0);
}

// B2: the constants are the whole rule set. Pin every one to the number in the
// issue, so a change to a rule is a test change and never a silent drift.
ISAEC_TEST(room_game_rule_constants_match_the_issue) {
    CHECK(kPlayerSize == 32.0f);
    CHECK(kPlayerSpeed == 240.0f);
    CHECK(kPlayerHealth == 6);
    CHECK(kEnemySize == 32.0f);
    CHECK(kEnemySpeed == 120.0f);
    CHECK(kEnemyHealth == 3);
    CHECK(kContactDamage == 1);
    CHECK(kInvulnerabilityTicks == 30);
    CHECK(kFireCooldownTicks == 15);
    CHECK(kTearSpeed == 300.0f);
    CHECK(kTearRadius == 6.0f);
    CHECK(kTearLifeTicks == 90);
    CHECK(kPickupRadius == 20.0f);
    CHECK(kSpawnCellOffset == 2.0f);
}

// B1: the tick counter is the only clock, and a zero-input tick moves nothing
// the player owns.
ISAEC_TEST(room_game_tick_is_integer_and_idle_input_holds_the_player) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    for (int i = 0; i < 5; ++i) game.tick(idle(), geometry);
    CHECK(game.ticks == 5);
    CHECK(approx(game.player.x, 480.0f));
    CHECK(approx(game.player.y, 288.0f));
}

// B1/B2: the enemy chases through room_move at 120 px/s: 2 px per 60 Hz tick,
// and it stops at the wall ring exactly as the player does.
ISAEC_TEST(room_game_enemy_chases_at_120_px_per_sec) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    const f32 start = game.enemy.x;
    game.tick(idle(), geometry);
    CHECK(approx(game.enemy.x, start - kEnemySpeed * kGameDt));
    CHECK(approx(game.enemy.x, start - 2.0f));
    CHECK(approx(game.enemy.y, 288.0f));  // straight line: no vertical offset

    // A wall stops the chase instead of letting it tunnel: the left wall face
    // is at x = 64, and the enemy's box is 32 px, so its centre rests at 80.
    RoomGame corner;
    corner.reset(geometry);
    corner.player = RoomPoint{80.0f, 288.0f};
    corner.enemy.x = 200.0f;
    corner.enemy.y = 288.0f;
    for (int i = 0; i < 200; ++i) corner.tick(idle(), geometry);
    CHECK(corner.enemy.x >= 64.0f + kEnemySize * 0.5f - 0.001f);
}

// B2: tears fire on a 15-tick cooldown while the trigger is held.
ISAEC_TEST(room_game_tears_fire_on_a_15_tick_cooldown) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    game.facing = Facing::right;
    const GameInput fire = fire_input();
    for (int i = 0; i < kFireCooldownTicks; ++i) game.tick(fire, geometry);
    CHECK(game.ticks == 15);
    CHECK(game.tears_fired == 1);

    game.tick(fire, geometry);  // the 16th tick fires the second tear
    CHECK(game.ticks == 16);
    CHECK(game.tears_fired == 2);

    // And not on the tick after that.
    game.tick(fire, geometry);
    CHECK(game.tears_fired == 2);

    // Releasing the trigger stops new tears entirely.
    for (int i = 0; i < 40; ++i) game.tick(idle(), geometry);
    CHECK(game.tears_fired == 2);
}

// B2: a tear travels at 300 px/s (5 px per tick) along the facing vector, has
// no lateral drift, and is removed after its 90-tick life.
ISAEC_TEST(room_game_tear_speed_direction_and_life) {
    const RoomGeometry geometry = tall_room();
    RoomGame game;
    game.reset(geometry);
    const f32 spawn_y = game.player.y;
    game.facing = Facing::up;

    game.tick(fire_input(), geometry);
    REQUIRE(game.tears.size() == 1);
    CHECK(approx(game.tears[0].vx, 0.0f));
    CHECK(approx(game.tears[0].vy, -kTearSpeed * kGameDt));
    CHECK(approx(game.tears[0].vy, -5.0f));
    CHECK(approx(game.tears[0].x, 640.0f));
    CHECK(approx(game.tears[0].y, spawn_y - 5.0f));

    // 88 more ticks: still alive at tick 89, and it has travelled exactly
    // 5 px per tick in a straight line.
    for (int i = 1; i < kTearLifeTicks - 1; ++i) game.tick(idle(), geometry);
    REQUIRE(game.tears.size() == 1);
    CHECK(approx(game.tears[0].y, spawn_y - 5.0f * static_cast<f32>(kTearLifeTicks - 1)));
    CHECK(approx(game.tears[0].x, 640.0f));

    // Tick 90 runs the life out.
    game.tick(idle(), geometry);
    CHECK(game.tears.empty());
}

// B2: a tear that reaches a wall cell is removed there, before its life ends.
ISAEC_TEST(room_game_tear_is_removed_at_a_wall_cell) {
    const RoomGeometry geometry = basement_room();
    // The top border ring is wall for every interior column (no doors here).
    CHECK(room_is_wall(geometry, 7, 0));
    CHECK(!room_is_wall(geometry, 7, 1));

    RoomGame game;
    game.reset(geometry);
    game.facing = Facing::up;

    game.tick(fire_input(), geometry);  // y = 283 at tick 1
    REQUIRE(game.tears.size() == 1);

    // y = 288 - 5 * n; the wall cell starts at y = 64, so the tear enters it on
    // tick 45, well inside its 90-tick life.
    int removal_tick = -1;
    for (int tick = 2; tick <= kTearLifeTicks; ++tick) {
        game.tick(idle(), geometry);
        if (game.tears.empty()) {
            removal_tick = tick;
            break;
        }
    }
    CHECK(removal_tick == 45);

    // Positive control: the same room fired sideways keeps the tear alive at
    // the same tick, so the removal above is the wall and not a blanket rule.
    // The enemy is dead here so it cannot intercept the control tear.
    RoomGame control;
    control.reset(geometry);
    control.enemy.alive = false;
    control.facing = Facing::right;
    control.tick(fire_input(), geometry);
    for (int tick = 2; tick <= 45; ++tick) control.tick(idle(), geometry);
    CHECK(control.tears.size() == 1);
}

// B2: a tear hit deals 1 damage and consumes the tear.
ISAEC_TEST(room_game_tear_hit_deals_one_damage_and_consumes_the_tear) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);
    // Put the enemy in the line of fire, far enough that it cannot reach the
    // player before the tear reaches it, and fire exactly one tear.
    game.enemy.x = game.player.x + 200.0f;
    game.enemy.y = game.player.y;
    game.facing = Facing::right;

    game.tick(fire_input(), geometry);
    REQUIRE(game.tears.size() == 1);

    int hit_tick = -1;
    for (int tick = 2; tick <= 100; ++tick) {
        const GameEvents events = game.tick(idle(), geometry);
        if (events.enemy_hit) {
            hit_tick = tick;
            CHECK(events.enemy_died == false);
            break;
        }
    }
    REQUIRE(hit_tick > 0);
    CHECK(game.enemy.health == kEnemyHealth - 1);
    CHECK(game.enemy.alive);
    CHECK(game.enemy_hits == 1);
    CHECK(game.tears.empty());  // the tear that hit is consumed
    CHECK(game.health == kPlayerHealth);  // and the player was not touched
}

// B2: three hits kill the enemy; the death state stops it chasing and stops it
// dealing contact damage.
ISAEC_TEST(room_game_three_hits_kill_the_enemy) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);
    game.enemy.x = game.player.x + 200.0f;
    game.enemy.y = game.player.y;
    game.facing = Facing::right;

    bool died = false;
    for (int tick = 1; tick <= 200 && !died; ++tick) {
        const GameEvents events = game.tick(fire_input(), geometry);
        if (events.enemy_died) {
            died = true;
            CHECK(events.enemy_hit);
        }
    }
    REQUIRE(died);
    CHECK(game.enemy.health == 0);
    CHECK(!game.enemy.alive);
    CHECK(game.enemy_hits == 3);
    CHECK(game.health == kPlayerHealth);  // it died before it could touch us

    // Dead is dead: no chase, no contact damage.
    const f32 dead_x = game.enemy.x;
    const f32 dead_y = game.enemy.y;
    const i32 health = game.health;
    for (int i = 0; i < 60; ++i) game.tick(idle(), geometry);
    CHECK(game.enemy.x == dead_x);
    CHECK(game.enemy.y == dead_y);
    CHECK(game.health == health);
}

// B2: contact damage is 1 half-heart with a 30-tick window; a second contact
// inside the window is ignored.
ISAEC_TEST(room_game_contact_damage_and_invulnerability_window) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);

    int first_hit = -1;
    for (int tick = 1; tick <= 200; ++tick) {
        const GameEvents events = game.tick(idle(), geometry);
        if (events.player_damaged) {
            first_hit = tick;
            CHECK(events.player_died == false);
            break;
        }
    }
    REQUIRE(first_hit > 0);
    CHECK(game.health == kPlayerHealth - kContactDamage);
    CHECK(game.health == 5);
    CHECK(game.damage_taken == 1);
    CHECK(game.invulnerability > 0);

    // The very next tick: still overlapping, still inside the window, ignored.
    game.tick(idle(), geometry);
    CHECK(game.health == 5);
    CHECK(game.damage_taken == 1);

    // Ticks 51..78 are all inside the window: the enemy keeps touching the
    // player and nothing lands.
    for (int tick = first_hit + 2; tick < first_hit + kInvulnerabilityTicks; ++tick) {
        const GameEvents events = game.tick(idle(), geometry);
        CHECK(!events.player_damaged);
        CHECK(game.health == 5);
    }

    // Exactly 30 ticks after the first hit, the window has expired.
    CHECK(game.ticks == static_cast<u64>(first_hit + kInvulnerabilityTicks - 1));
    const GameEvents second = game.tick(idle(), geometry);
    CHECK(second.player_damaged);
    CHECK(game.health == 4);
    CHECK(game.damage_taken == 2);
}

// B2: the pickup is collected within 20 px (center to center) and increments
// the counter exactly once.
ISAEC_TEST(room_game_pickup_within_20_px_is_collected) {
    const RoomGeometry geometry = basement_room();

    // The default pickup sits 128 px below the spawn: walking down at 4 px per
    // tick reaches the 20 px radius on tick 27.
    RoomGame game;
    game.reset(geometry);
    int collected_tick = -1;
    for (int tick = 1; tick <= 60; ++tick) {
        const GameEvents events = game.tick(move_input(0.0f, 1.0f), geometry);
        if (events.pickup_collected) {
            collected_tick = tick;
            break;
        }
    }
    CHECK(collected_tick == 27);
    CHECK(game.pickup.taken);
    CHECK(game.pickups_collected == 1);

    // Sticky: it never comes back and never counts twice.
    for (int i = 0; i < 60; ++i) game.tick(move_input(0.0f, 1.0f), geometry);
    CHECK(game.pickups_collected == 1);

    // The boundary itself: exactly 20 px is collected, 20.5 px is not.
    RoomGame inside;
    inside.reset(geometry);
    inside.pickup.x = inside.player.x + kPickupRadius;
    inside.pickup.y = inside.player.y;
    const GameEvents at_radius = inside.tick(idle(), geometry);
    CHECK(at_radius.pickup_collected);
    CHECK(inside.pickups_collected == 1);

    RoomGame outside;
    outside.reset(geometry);
    outside.pickup.x = outside.player.x + kPickupRadius + 0.5f;
    outside.pickup.y = outside.player.y;
    const GameEvents beyond_radius = outside.tick(idle(), geometry);
    CHECK(!beyond_radius.pickup_collected);
    CHECK(!outside.pickup.taken);
    CHECK(outside.pickups_collected == 0);
}

// B2: health 0 sets the dead phase, and reset() restores the initial state in
// process: full health, a live enemy, an uncollected pickup.
ISAEC_TEST(room_game_death_then_restart_restores_the_room) {
    const RoomGeometry geometry = basement_room();
    RoomGame game;
    game.reset(geometry);
    game.health = 1;  // one contact away from death

    bool died = false;
    for (int tick = 1; tick <= 200 && !died; ++tick) {
        const GameEvents events = game.tick(idle(), geometry);
        if (events.player_died) {
            died = true;
            CHECK(events.player_damaged);
        }
    }
    REQUIRE(died);
    CHECK(game.health == 0);
    CHECK(game.phase == GamePhase::dead);

    // Dead freezes the simulation: the tick counter still advances, nothing
    // else does.
    const RoomPoint frozen_player = game.player;
    const f32 frozen_enemy_x = game.enemy.x;
    const u64 ticks_at_death = game.ticks;
    for (int i = 0; i < 30; ++i) game.tick(idle(), geometry);
    CHECK(game.ticks == ticks_at_death + 30);
    CHECK(game.phase == GamePhase::dead);
    CHECK(game.player.x == frozen_player.x && game.player.y == frozen_player.y);
    CHECK(game.enemy.x == frozen_enemy_x);

    // Restart in process: no relaunch, the same object, the initial state.
    game.reset(geometry);
    CHECK(game.phase == GamePhase::playing);
    CHECK(game.health == kPlayerHealth);
    CHECK(game.invulnerability == 0);
    CHECK(game.damage_taken == 0);
    CHECK(game.ticks == 0);
    CHECK(approx(game.player.x, 480.0f));
    CHECK(approx(game.player.y, 288.0f));
    CHECK(game.enemy.alive);
    CHECK(game.enemy.health == kEnemyHealth);
    CHECK(approx(game.enemy.x, 480.0f + kSpawnCellOffset * geometry.cell));
    CHECK(approx(game.enemy.y, 288.0f));
    CHECK(!game.pickup.taken);
    CHECK(approx(game.pickup.x, 480.0f));
    CHECK(approx(game.pickup.y, 288.0f + kSpawnCellOffset * geometry.cell));
    CHECK(game.tears.empty());
}

// B1: the same input sequence replayed twice from reset() yields identical
// state after N ticks. This is the acceptance line for the deterministic state
// machine: no clock, no wall time, no RNG.
ISAEC_TEST(room_game_replay_is_deterministic) {
    const RoomGeometry geometry = basement_room();
    const auto input_for = [](int tick) {
        GameInput input;
        if (tick < 40) {
            input.move = SandboxMove{1.0f, 0.0f};
            input.fire = true;
        } else if (tick < 80) {
            input.move = SandboxMove{0.0f, -1.0f};
            input.fire = (tick % 2) == 0;
        } else {
            input.move = SandboxMove{-0.5f, 0.5f};
            input.fire = false;
        }
        return input;
    };

    RoomGame first;
    first.reset(geometry);
    RoomGame second;
    second.reset(geometry);
    for (int tick = 0; tick < 120; ++tick) {
        first.tick(input_for(tick), geometry);
        second.tick(input_for(tick), geometry);
    }

    CHECK(first.ticks == 120);
    CHECK(first.ticks == second.ticks);
    CHECK(same_state(first, second));

    // A third replay after a restart agrees with the first, so reset() leaves
    // nothing behind.
    second.reset(geometry);
    for (int tick = 0; tick < 120; ++tick) second.tick(input_for(tick), geometry);
    CHECK(same_state(first, second));
}

// B2: the fixed step. 120 ticks with a held input equal two 60-tick runs of the
// same input, and each tick moves exactly speed / 60 px: no wall clock is
// consulted anywhere.
ISAEC_TEST(room_game_fixed_step_120_ticks_equals_two_60_tick_runs) {
    const RoomGeometry geometry = tall_room();  // 1280x1920, spawn (640, 960)
    const GameInput right = move_input(1.0f, 0.0f);

    RoomGame one_run;
    one_run.reset(geometry);
    CHECK(approx(one_run.player.x, 640.0f));
    one_run.tick(right, geometry);
    CHECK(approx(one_run.player.x, 640.0f + kPlayerSpeed * kGameDt));
    CHECK(approx(one_run.player.x, 644.0f));
    for (int tick = 1; tick < 120; ++tick) one_run.tick(right, geometry);
    CHECK(one_run.ticks == 120);

    RoomGame two_runs;
    two_runs.reset(geometry);
    for (int tick = 0; tick < 60; ++tick) two_runs.tick(right, geometry);
    const f32 halfway = two_runs.player.x;
    CHECK(two_runs.ticks == 60);
    for (int tick = 0; tick < 60; ++tick) two_runs.tick(right, geometry);
    CHECK(two_runs.ticks == 120);

    CHECK(two_runs.player.x == one_run.player.x);
    CHECK(approx(one_run.player.x, 640.0f + 4.0f * 120.0f));
    CHECK(approx(halfway, 640.0f + 4.0f * 60.0f));
    CHECK(same_state(one_run, two_runs));
}
