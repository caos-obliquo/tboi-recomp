// Room geometry, per-axis movement and a clamped camera.
//
// This is the SDL-free half of walking a real `rooms.a` room (#183). The
// geometry is in room pixels: `origin` is the top-left corner of the room,
// `cell` is the pixel size of one room-grid cell, and the room is `width` x
// `height` cells. It knows nothing about SDL, the window, or the renderer, so
// the movement and camera rules are covered by unit tests on every CI run.
//
// Conventions
// -----------
// Screen coordinates: +x right, +y down. The entity is a square whose position
// is its center, and `entity_size` is its full side length. The room border is
// a one-cell ring of wall cells, except where a door exists: a door cell is
// passable. The outer room rectangle is still a hard bound, because leaving
// through a door is a room transition and transitions are not modelled here.
//
// Movement is per axis: x first, then y. A blocked axis stops at the wall face
// rather than at an arbitrary sub-step, so a large `dt * speed` cannot tunnel
// through a one-cell wall. The other axis still moves, which is what sliding
// along a wall means. This is an explicit white-box model, not a claim about
// the shipping game's own collision rules.

#ifndef ISAEC_ENGINE_ROOM_MOVE_HPP
#define ISAEC_ENGINE_ROOM_MOVE_HPP

#include <vector>

#include "isaec/engine/sandbox.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// One point in room-pixel space (also used for the camera's top-left).
struct RoomPoint {
    f32 x = 0.0f;
    f32 y = 0.0f;
};

// One room-grid cell coordinate.
struct RoomCell {
    i16 x = 0;
    i16 y = 0;
};

// The room rectangle plus the door cells that break the wall ring.
struct RoomGeometry {
    RoomPoint origin{};
    f32 cell = 0.0f;
    u32 width = 0;
    u32 height = 0;
    std::vector<RoomCell> doors{};
};

// True when the cell is on the room border, inside the grid, and is not a
// door. Cells outside the grid are not walls; the outer rectangle is handled
// by `room_move` itself.
[[nodiscard]] bool room_is_wall(const RoomGeometry& geometry, i32 cell_x,
                                i32 cell_y) noexcept;

// Advance `pos` by `move * speed * dt` inside `geometry`.
//
// The x component is applied first and the entity stops at the first wall
// face its square would cross, then y is applied with the new x. A zero move,
// a non-positive dt or speed, or an empty/degenerate geometry returns `pos`
// unchanged.
[[nodiscard]] RoomPoint room_move(RoomPoint pos, const SandboxMove& move,
                                  const RoomGeometry& geometry, f32 entity_size,
                                  f32 speed_px_per_sec, f32 dt_seconds) noexcept;

// Top-left of a viewport that follows `target` (an entity center) and stays
// inside the room rectangle. An axis whose room is smaller than the viewport
// is centred on that axis instead of clamped.
[[nodiscard]] RoomPoint room_camera(RoomPoint target, f32 view_width,
                                    f32 view_height,
                                    const RoomGeometry& geometry) noexcept;

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_ROOM_MOVE_HPP
