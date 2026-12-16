// The playable-room gameplay state machine: player, tears, one enemy, one
// pickup and restart (#194 phase B).
//
// This is the SDL-free half of the playable room. `tick()` advances the whole
// simulation by exactly one fixed game tick and never reads a clock, never
// sleeps and never draws a random number, so the same input sequence replayed
// from `reset()` produces exactly the same state after the same number of
// ticks. The walk route in `src/platform/sdl_main.cpp` feeds it the keyboard and
// pad state and draws what it reports; the tests drive it with no window at all.
//
// Rules (the constants below are the whole rule set, no more)
// -----------------------------------------------------------
// * Player: a 32 px box at `player`, moving at 240 px/s through `room_move`, so
//   the wall ring and the door openings block exactly as they do for walking.
// * Tear: fires while `fire` is held, on a 15-tick cooldown, at 300 px/s in the
//   facing direction, radius 6 px, life 90 ticks. A tear is removed when its
//   center enters a wall cell (`room_is_wall`) or when it hits the enemy.
// * Enemy: a 32 px box at `enemy`, 3 HP, chasing the player at 120 px/s through
//   `room_move`. A tear hit deals 1 damage; at 0 HP the enemy enters its death
//   state and stops moving and damaging. A tear can only hit it while it is
//   alive.
// * Contact: an overlapping enemy deals 1 damage and starts a 30-tick
//   invulnerability window; a second contact inside the window is ignored.
// * Pickup: disappears and increments `pickups_collected` when it is within
//   20 px of the player (center to center, squared distance).
// * Health is 6 half-hearts. Health 0 sets `GamePhase::dead`; `reset()` restores
//   the initial state in process, with no relaunch.
//
// What this is not
// ----------------
// Not real enemy AI, not the shipping game's collision shape, not an item
// system and not a parity claim. The enemy walks straight at the player and
// nothing else; the pickup does nothing but disappear. Placement of the enemy
// and the pickup is engine-chosen (#194 D6: rooms.a carries no player spawn and
// no per-cell collision layer), not data read from the install.
//
// Spawn ruling (D6)
// -----------------
// The player spawns at the interior centre derived from the parsed room
// dimensions. The enemy sits 2 cells right of that point and the pickup 2 cells
// below it. Both offsets are engine-chosen so the room is playable on every
// 15x9 basement room; they are not source data.

#ifndef ISAEC_ENGINE_ROOM_GAME_HPP
#define ISAEC_ENGINE_ROOM_GAME_HPP

#include <vector>

#include "isaec/engine/animation.hpp"
#include "isaec/engine/room_move.hpp"
#include "isaec/engine/sandbox.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// One of the four screen facings. The tear velocity is this vector, scaled by
// the tear speed; there is no aiming and no RNG.
enum class Facing : u8 {
    down = 0,
    left = 1,
    right = 2,
    up = 3,
};

// `playing` is the live room; `dead` freezes the simulation until `reset()`.
enum class GamePhase : u8 {
    playing = 0,
    dead = 1,
};

// Rule constants. These are the rule set; a test asserts each of them.
inline constexpr f32 kPlayerSize = 32.0f;            // white-box box, px
inline constexpr f32 kPlayerSpeed = 240.0f;          // px/s
inline constexpr i32 kPlayerHealth = 6;              // half-hearts
inline constexpr f32 kEnemySize = 32.0f;             // px
inline constexpr f32 kEnemySpeed = 120.0f;           // px/s
inline constexpr i32 kEnemyHealth = 3;               // tear hits
inline constexpr i32 kContactDamage = 1;             // half-hearts
inline constexpr i32 kInvulnerabilityTicks = 30;     // ticks after a hit
inline constexpr i32 kFireCooldownTicks = 15;        // ticks between tears
inline constexpr f32 kTearSpeed = 300.0f;            // px/s
inline constexpr f32 kTearRadius = 6.0f;             // px, a 12 px box
inline constexpr i32 kTearLifeTicks = 90;            // ticks before removal
inline constexpr f32 kPickupRadius = 20.0f;          // px, center to center
inline constexpr f32 kSpawnCellOffset = 2.0f;        // cells; engine-chosen (D6)

// Seconds per tick: the engine's 60 Hz assumption, shared with the animation
// layer (`kGameTicksPerSecond`, #138), not a runtime-measured fact.
inline constexpr f32 kGameDt = 1.0f / static_cast<f32>(kGameTicksPerSecond);

// One tear in flight. `vx`/`vy` are already in pixels per tick, so a tick is an
// addition and no clock is consulted.
struct Tear {
    f32 x = 0.0f;
    f32 y = 0.0f;
    f32 vx = 0.0f;
    f32 vy = 0.0f;
    i32 life = 0;  // ticks remaining; the tear is removed at 0
};

// The one enemy. `health` counts tear hits; `alive` is false once it is dead.
struct Enemy {
    f32 x = 0.0f;
    f32 y = 0.0f;
    i32 health = kEnemyHealth;
    bool alive = true;
};

// The one pickup. `taken` is sticky: a collected pickup never comes back until
// `reset()`.
struct Pickup {
    f32 x = 0.0f;
    f32 y = 0.0f;
    bool taken = false;
};

// One tick of input. `move` is the already-combined keyboard/pad axis from
// `sandbox_axes`; `fire` is a held trigger, not an edge, because the cooldown
// is what paces the tears.
struct GameInput {
    SandboxMove move{};
    bool fire = false;
};

// What one tick did, for the caller's sound effects and logs. The state machine
// itself never plays audio, so it stays testable on a host with no sound card.
struct GameEvents {
    bool enemy_hit = false;         // a tear hit the enemy this tick
    bool enemy_died = false;        // that hit took the enemy to 0 HP
    bool pickup_collected = false;  // the pickup was taken this tick
    bool player_damaged = false;    // contact damage landed this tick
    bool player_died = false;       // that damage took health to 0
};

// The whole room simulation. Every field is plain state, so a test can compare
// two runs field by field and a caller can read what to draw without asking.
struct RoomGame {
    // Initial state, filled by `reset()`. `spawn` is the interior centre the
    // enemy and pickup offsets are measured from.
    RoomPoint spawn{};
    RoomPoint player{};
    Facing facing = Facing::down;
    i32 health = kPlayerHealth;
    i32 invulnerability = 0;  // ticks remaining in the current window
    i32 fire_cooldown = 0;    // ticks remaining before the next tear
    std::vector<Tear> tears;
    Enemy enemy{};
    Pickup pickup{};
    GamePhase phase = GamePhase::playing;
    u64 ticks = 0;               // ticks since reset(), integer only
    u32 tears_fired = 0;
    u32 enemy_hits = 0;
    u32 pickups_collected = 0;
    u32 damage_taken = 0;

    // Restore the initial state for `geometry` in process. No relaunch, no
    // reload: the same object, the same parsed room, a fresh attempt.
    //
    // Player spawn is the interior centre: `origin + cell * (width, height) /
    // 2`. A degenerate geometry (zero cells or non-positive cell size) spawns
    // everything at the origin, and `tick()` then does nothing.
    void reset(const RoomGeometry& geometry);

    // Advance exactly one fixed tick (1 / 60 s).
    //
    // A `dead` phase only advances `ticks`; nothing moves until `reset()` is
    // called. A degenerate geometry likewise only advances `ticks`.
    //
    // Returns what happened this tick. The return value is deliberately not
    // `[[nodiscard]]`: the caller that only draws the state (or a test that
    // asserts it) may ignore the events, and a cast-to-void at every call site
    // would be noise.
    GameEvents tick(const GameInput& input, const RoomGeometry& geometry);
};

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_ROOM_GAME_HPP
