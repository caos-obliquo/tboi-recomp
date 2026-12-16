#include "isaec/engine/room_game.hpp"

#include <algorithm>
#include <cmath>
#include <cstddef>

namespace isaec::engine {

namespace {

// A room with no cells or no cell size has nothing to collide with and no
// centre to spawn at, so both `reset()` and `tick()` treat it as empty rather
// than dividing by zero.
[[nodiscard]] bool degenerate(const RoomGeometry& geometry) noexcept {
    return !(geometry.cell > 0.0f) || geometry.width == 0 || geometry.height == 0;
}

// The tear's unit velocity for a facing. The tear speed is applied on top.
[[nodiscard]] SandboxMove facing_axis(Facing facing) noexcept {
    switch (facing) {
        case Facing::down:
            return SandboxMove{0.0f, 1.0f};
        case Facing::left:
            return SandboxMove{-1.0f, 0.0f};
        case Facing::right:
            return SandboxMove{1.0f, 0.0f};
        case Facing::up:
            return SandboxMove{0.0f, -1.0f};
    }
    return SandboxMove{0.0f, 0.0f};
}

// Axis-aligned overlap of two square boxes given by centre and half side.
[[nodiscard]] bool boxes_overlap(f32 ax, f32 ay, f32 a_half, f32 bx, f32 by,
                                 f32 b_half) noexcept {
    return std::fabs(ax - bx) < a_half + b_half && std::fabs(ay - by) < a_half + b_half;
}

// The room-grid cell a room-space point falls in. Negative and out-of-range
// cells are not walls (`room_is_wall` says so), so a tear that leaves through a
// door opening is only bounded by its life.
[[nodiscard]] i32 cell_index(f32 world, f32 origin, f32 cell) noexcept {
    return static_cast<i32>(std::floor((world - origin) / cell));
}

}  // namespace

void RoomGame::reset(const RoomGeometry& geometry) {
    tears.clear();
    ticks = 0;
    tears_fired = 0;
    enemy_hits = 0;
    pickups_collected = 0;
    damage_taken = 0;
    facing = Facing::down;
    health = kPlayerHealth;
    invulnerability = 0;
    fire_cooldown = 0;
    phase = GamePhase::playing;

    // D6: the player spawns at the interior centre of the parsed dimensions;
    // the enemy and the pickup are engine-chosen offsets from that point, not
    // records read out of rooms.a.
    const f32 half_w = degenerate(geometry)
                           ? 0.0f
                           : geometry.cell * static_cast<f32>(geometry.width) * 0.5f;
    const f32 half_h = degenerate(geometry)
                           ? 0.0f
                           : geometry.cell * static_cast<f32>(geometry.height) * 0.5f;
    spawn = RoomPoint{geometry.origin.x + half_w, geometry.origin.y + half_h};
    player = spawn;

    enemy = Enemy{};
    enemy.x = spawn.x + kSpawnCellOffset * geometry.cell;
    enemy.y = spawn.y;
    enemy.health = kEnemyHealth;
    enemy.alive = true;

    pickup = Pickup{};
    pickup.x = spawn.x;
    pickup.y = spawn.y + kSpawnCellOffset * geometry.cell;
}

GameEvents RoomGame::tick(const GameInput& input, const RoomGeometry& geometry) {
    GameEvents events;
    ++ticks;

    // A dead room is frozen: nothing moves until reset(), and a degenerate room
    // has no walls to move through. Both still count the tick, because the tick
    // counter is the only clock this state machine has.
    if (degenerate(geometry) || phase == GamePhase::dead) return events;

    // Facing follows the dominant input axis, with ties to the vertical axis,
    // the same rule the walk scene uses to pick Walk<Dir>/Head<Dir>.
    const f32 axis_x = input.move.axis_x;
    const f32 axis_y = input.move.axis_y;
    if (axis_x != 0.0f || axis_y != 0.0f) {
        if (std::fabs(axis_y) >= std::fabs(axis_x)) {
            facing = axis_y < 0.0f ? Facing::up : Facing::down;
        } else {
            facing = axis_x < 0.0f ? Facing::left : Facing::right;
        }
    }

    player = room_move(player, input.move, geometry, kPlayerSize, kPlayerSpeed, kGameDt);

    // Tears: the cooldown is what paces them, so a held trigger fires every 15
    // ticks and nothing here needs an input edge.
    if (fire_cooldown > 0) --fire_cooldown;
    if (input.fire && fire_cooldown == 0) {
        const SandboxMove direction = facing_axis(facing);
        const f32 step = kTearSpeed * kGameDt;  // 5 px per tick at 300 px/s
        Tear tear;
        tear.x = player.x;
        tear.y = player.y;
        tear.vx = direction.axis_x * step;
        tear.vy = direction.axis_y * step;
        tear.life = kTearLifeTicks;
        tears.push_back(tear);
        fire_cooldown = kFireCooldownTicks;
        ++tears_fired;
    }

    for (Tear& tear : tears) {
        tear.x += tear.vx;
        tear.y += tear.vy;
        --tear.life;
    }

    // Removal on a wall cell or at the end of its life. A door cell is not a
    // wall, so a tear can leave through a door opening and is then only bounded
    // by its life; the outer rectangle is not a tear bound (#194 B2).
    tears.erase(std::remove_if(tears.begin(), tears.end(),
                               [&geometry](const Tear& tear) {
                                   if (tear.life <= 0) return true;
                                   const i32 cx = cell_index(tear.x, geometry.origin.x,
                                                             geometry.cell);
                                   const i32 cy = cell_index(tear.y, geometry.origin.y,
                                                             geometry.cell);
                                   return room_is_wall(geometry, cx, cy);
                               }),
                tears.end());

    // A tear that reaches the enemy deals 1 damage and is consumed. At 0 HP the
    // enemy enters its death state: it stops chasing and stops dealing contact
    // damage. One tear can hit at most one enemy, because there is only one.
    if (enemy.alive) {
        for (std::size_t i = 0; i < tears.size();) {
            const Tear& tear = tears[i];
            if (boxes_overlap(tear.x, tear.y, kTearRadius, enemy.x, enemy.y,
                              kEnemySize * 0.5f)) {
                --enemy.health;
                ++enemy_hits;
                events.enemy_hit = true;
                if (enemy.health <= 0) {
                    enemy.health = 0;
                    enemy.alive = false;
                    events.enemy_died = true;
                }
                tears.erase(tears.begin() + static_cast<std::ptrdiff_t>(i));
                continue;
            }
            ++i;
        }
    }

    // The chase is a straight line at 120 px/s through the same room_move the
    // player uses, so the wall ring stops it exactly as it stops the player.
    // This is not real enemy AI; it is the one behaviour #194 asks for.
    if (enemy.alive) {
        const f32 dx = player.x - enemy.x;
        const f32 dy = player.y - enemy.y;
        const f32 distance = std::sqrt(dx * dx + dy * dy);
        if (distance > 0.0f) {
            const SandboxMove chase{dx / distance, dy / distance};
            const RoomPoint moved = room_move(RoomPoint{enemy.x, enemy.y}, chase, geometry,
                                              kEnemySize, kEnemySpeed, kGameDt);
            enemy.x = moved.x;
            enemy.y = moved.y;
        }
    }

    // Contact damage: one half-heart, then a 30-tick window during which a
    // second contact is ignored. The window is decremented after the check, so
    // the next hit lands exactly 30 ticks after the previous one.
    if (enemy.alive && invulnerability == 0 &&
        boxes_overlap(player.x, player.y, kPlayerSize * 0.5f, enemy.x, enemy.y,
                      kEnemySize * 0.5f)) {
        health = std::max(0, health - kContactDamage);
        invulnerability = kInvulnerabilityTicks;
        ++damage_taken;
        events.player_damaged = true;
        if (health == 0) {
            phase = GamePhase::dead;
            events.player_died = true;
        }
    }
    if (invulnerability > 0) --invulnerability;

    // Pickup: 20 px center to center. Squared distance keeps the comparison
    // exact and free of a square root.
    if (!pickup.taken) {
        const f32 dx = pickup.x - player.x;
        const f32 dy = pickup.y - player.y;
        if (dx * dx + dy * dy <= kPickupRadius * kPickupRadius) {
            pickup.taken = true;
            ++pickups_collected;
            events.pickup_collected = true;
        }
    }

    return events;
}

}  // namespace isaec::engine
