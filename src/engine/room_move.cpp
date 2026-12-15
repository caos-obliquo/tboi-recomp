#include "isaec/engine/room_move.hpp"

#include <algorithm>

namespace isaec::engine {

namespace {

[[nodiscard]] bool spans_overlap(f32 min_a, f32 max_a, f32 min_b, f32 max_b) noexcept {
    return min_a < max_b && min_b < max_a;
}

}  // namespace

bool room_is_wall(const RoomGeometry& geometry, i32 cell_x, i32 cell_y) noexcept {
    if (geometry.width == 0 || geometry.height == 0) return false;
    const i32 width = static_cast<i32>(geometry.width);
    const i32 height = static_cast<i32>(geometry.height);
    if (cell_x < 0 || cell_y < 0 || cell_x >= width || cell_y >= height) return false;

    const bool border = cell_x == 0 || cell_y == 0 || cell_x == width - 1 ||
                        cell_y == height - 1;
    if (!border) return false;

    for (const RoomCell& door : geometry.doors) {
        if (door.x == cell_x && door.y == cell_y) return false;
    }
    return true;
}

RoomPoint room_move(RoomPoint pos, const SandboxMove& move,
                    const RoomGeometry& geometry, f32 entity_size,
                    f32 speed_px_per_sec, f32 dt_seconds) noexcept {
    if (!(geometry.cell > 0.0f) || geometry.width == 0 || geometry.height == 0) {
        return pos;
    }
    if (move.axis_x == 0.0f && move.axis_y == 0.0f) return pos;

    const f32 step = speed_px_per_sec * (dt_seconds > 0.0f ? dt_seconds : 0.0f);
    if (!(step > 0.0f)) return pos;

    const f32 half = std::max(entity_size, 0.0f) * 0.5f;
    const f32 room_left = geometry.origin.x;
    const f32 room_top = geometry.origin.y;
    const f32 room_right =
        room_left + geometry.cell * static_cast<f32>(geometry.width);
    const f32 room_bottom =
        room_top + geometry.cell * static_cast<f32>(geometry.height);

    const f32 min_center_x = room_left + half;
    const f32 max_center_x = room_right - half;
    const f32 min_center_y = room_top + half;
    const f32 max_center_y = room_bottom - half;

    RoomPoint next = pos;

    // X first. Walls whose vertical span does not overlap the entity's square
    // cannot block this axis, and a door cell is not a wall. The entity stops
    // at the nearest wall face in the direction of travel, which is exact for
    // any step size: there is no sub-step to tunnel through.
    const f32 dx = move.axis_x * step;
    if (dx != 0.0f) {
        f32 candidate = pos.x + dx;
        if (min_center_x > max_center_x) {
            candidate = (room_left + room_right) * 0.5f;
        } else if (dx > 0.0f) {
            f32 limit = max_center_x;
            for (i32 cy = 0; cy < static_cast<i32>(geometry.height); ++cy) {
                for (i32 cx = 0; cx < static_cast<i32>(geometry.width); ++cx) {
                    if (!room_is_wall(geometry, cx, cy)) continue;
                    const f32 wall_top =
                        room_top + geometry.cell * static_cast<f32>(cy);
                    if (!spans_overlap(pos.y - half, pos.y + half, wall_top,
                                       wall_top + geometry.cell)) {
                        continue;
                    }
                    const f32 wall_left =
                        room_left + geometry.cell * static_cast<f32>(cx);
                    if (wall_left >= pos.x + half) {
                        limit = std::min(limit, wall_left - half);
                    }
                }
            }
            candidate = std::min(candidate, limit);
            candidate = std::max(candidate, pos.x);
        } else {
            f32 limit = min_center_x;
            for (i32 cy = 0; cy < static_cast<i32>(geometry.height); ++cy) {
                for (i32 cx = 0; cx < static_cast<i32>(geometry.width); ++cx) {
                    if (!room_is_wall(geometry, cx, cy)) continue;
                    const f32 wall_top =
                        room_top + geometry.cell * static_cast<f32>(cy);
                    if (!spans_overlap(pos.y - half, pos.y + half, wall_top,
                                       wall_top + geometry.cell)) {
                        continue;
                    }
                    const f32 wall_right =
                        room_left + geometry.cell * static_cast<f32>(cx + 1);
                    if (wall_right <= pos.x - half) {
                        limit = std::max(limit, wall_right + half);
                    }
                }
            }
            candidate = std::max(candidate, limit);
            candidate = std::min(candidate, pos.x);
        }
        next.x = candidate;
    }

    // Y second, against the x position that just landed, so a blocked x axis
    // still lets the entity slide along the wall.
    const f32 dy = move.axis_y * step;
    if (dy != 0.0f) {
        f32 candidate = pos.y + dy;
        if (min_center_y > max_center_y) {
            candidate = (room_top + room_bottom) * 0.5f;
        } else if (dy > 0.0f) {
            f32 limit = max_center_y;
            for (i32 cy = 0; cy < static_cast<i32>(geometry.height); ++cy) {
                for (i32 cx = 0; cx < static_cast<i32>(geometry.width); ++cx) {
                    if (!room_is_wall(geometry, cx, cy)) continue;
                    const f32 wall_left =
                        room_left + geometry.cell * static_cast<f32>(cx);
                    if (!spans_overlap(next.x - half, next.x + half, wall_left,
                                       wall_left + geometry.cell)) {
                        continue;
                    }
                    const f32 wall_top =
                        room_top + geometry.cell * static_cast<f32>(cy);
                    if (wall_top >= pos.y + half) {
                        limit = std::min(limit, wall_top - half);
                    }
                }
            }
            candidate = std::min(candidate, limit);
            candidate = std::max(candidate, pos.y);
        } else {
            f32 limit = min_center_y;
            for (i32 cy = 0; cy < static_cast<i32>(geometry.height); ++cy) {
                for (i32 cx = 0; cx < static_cast<i32>(geometry.width); ++cx) {
                    if (!room_is_wall(geometry, cx, cy)) continue;
                    const f32 wall_left =
                        room_left + geometry.cell * static_cast<f32>(cx);
                    if (!spans_overlap(next.x - half, next.x + half, wall_left,
                                       wall_left + geometry.cell)) {
                        continue;
                    }
                    const f32 wall_bottom =
                        room_top + geometry.cell * static_cast<f32>(cy + 1);
                    if (wall_bottom <= pos.y - half) {
                        limit = std::max(limit, wall_bottom + half);
                    }
                }
            }
            candidate = std::max(candidate, limit);
            candidate = std::min(candidate, pos.y);
        }
        next.y = candidate;
    }

    return next;
}

RoomPoint room_camera(RoomPoint target, f32 view_width, f32 view_height,
                      const RoomGeometry& geometry) noexcept {
    const f32 room_width = geometry.cell * static_cast<f32>(geometry.width);
    const f32 room_height = geometry.cell * static_cast<f32>(geometry.height);

    RoomPoint camera{};
    if (!(room_width > view_width)) {
        camera.x = geometry.origin.x + (room_width - view_width) * 0.5f;
    } else {
        camera.x = std::clamp(target.x - view_width * 0.5f, geometry.origin.x,
                              geometry.origin.x + room_width - view_width);
    }
    if (!(room_height > view_height)) {
        camera.y = geometry.origin.y + (room_height - view_height) * 0.5f;
    } else {
        camera.y = std::clamp(target.y - view_height * 0.5f, geometry.origin.y,
                              geometry.origin.y + room_height - view_height);
    }
    return camera;
}

}  // namespace isaec::engine
