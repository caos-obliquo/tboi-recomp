// Room movement and camera: pure geometry for walking a real `rooms.a` room
// (#183). Everything here is SDL-free, so it runs on every CI host.

#include "isaec/engine/room_move.hpp"

#include <cmath>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

bool approx(f32 a, f32 b) { return std::fabs(a - b) < 0.001f; }

// A 5x5-cell room at the origin: 100x100 px with cell 20. The interior runs
// from 20 to 80 on both axes, and the border ring is wall.
RoomGeometry small_room() {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 20.0f;
    geometry.width = 5;
    geometry.height = 5;
    return geometry;
}

SandboxMove move(f32 x, f32 y) { return SandboxMove{x, y}; }

}  // namespace

ISAEC_TEST(room_wall_ring_and_doors) {
    RoomGeometry geometry = small_room();
    CHECK(room_is_wall(geometry, 0, 0));
    CHECK(room_is_wall(geometry, 2, 0));
    CHECK(room_is_wall(geometry, 4, 2));
    CHECK(!room_is_wall(geometry, 2, 2));
    CHECK(!room_is_wall(geometry, -1, 2));
    CHECK(!room_is_wall(geometry, 5, 2));

    geometry.doors.push_back(RoomCell{0, 2});
    CHECK(!room_is_wall(geometry, 0, 2));
    CHECK(room_is_wall(geometry, 0, 1));
}

ISAEC_TEST(room_move_wall_stops_the_blocked_axis) {
    const RoomGeometry geometry = small_room();
    const RoomPoint start{30.0f, 50.0f};

    // Moving left into the border wall: the entity's left edge stops at the
    // wall face, so its center rests at 20 + 4 = 24, not at 20.
    const RoomPoint stopped = room_move(start, move(-1.0f, 0.0f), geometry, 8.0f,
                                        10.0f, 1.0f);
    CHECK(approx(stopped.x, 24.0f));
    CHECK(approx(stopped.y, 50.0f));

    // The same on the right, top and bottom.
    const RoomPoint right = room_move(RoomPoint{70.0f, 50.0f}, move(1.0f, 0.0f),
                                      geometry, 8.0f, 10.0f, 1.0f);
    CHECK(approx(right.x, 76.0f));
    const RoomPoint up = room_move(RoomPoint{50.0f, 30.0f}, move(0.0f, -1.0f),
                                   geometry, 8.0f, 10.0f, 1.0f);
    CHECK(approx(up.y, 24.0f));
    const RoomPoint down = room_move(RoomPoint{50.0f, 70.0f}, move(0.0f, 1.0f),
                                     geometry, 8.0f, 10.0f, 1.0f);
    CHECK(approx(down.y, 76.0f));
}

ISAEC_TEST(room_move_blocked_axis_slides_along_the_other) {
    const RoomGeometry geometry = small_room();

    // X is blocked, Y still moves.
    const RoomPoint slide_vertical =
        room_move(RoomPoint{30.0f, 50.0f}, move(-1.0f, 0.5f), geometry, 8.0f,
                  10.0f, 1.0f);
    CHECK(approx(slide_vertical.x, 24.0f));
    CHECK(approx(slide_vertical.y, 55.0f));

    // Y is blocked against the bottom wall, X still moves.
    const RoomPoint slide_horizontal =
        room_move(RoomPoint{30.0f, 70.0f}, move(0.5f, 1.0f), geometry, 8.0f,
                  10.0f, 1.0f);
    CHECK(approx(slide_horizontal.x, 35.0f));
    CHECK(approx(slide_horizontal.y, 76.0f));
}

ISAEC_TEST(room_move_corner_does_not_trap_the_entity) {
    const RoomGeometry geometry = small_room();
    const RoomPoint corner = room_move(RoomPoint{76.0f, 76.0f}, move(1.0f, 1.0f),
                                       geometry, 8.0f, 10.0f, 1.0f);
    CHECK(approx(corner.x, 76.0f));
    CHECK(approx(corner.y, 76.0f));

    // Pushing into the corner and then reversing must leave it.
    const RoomPoint escaped = room_move(corner, move(-1.0f, -1.0f), geometry, 8.0f,
                                        10.0f, 1.0f);
    CHECK(approx(escaped.x, 66.0f));
    CHECK(approx(escaped.y, 66.0f));
}

ISAEC_TEST(room_move_door_cell_is_passable_and_neighbour_is_not) {
    RoomGeometry geometry = small_room();
    geometry.doors.push_back(RoomCell{0, 2});

    // Cell (0,2) is the door, so the entity may cross into the border cell
    // until the room rectangle's outer edge.
    const RoomPoint through_door =
        room_move(RoomPoint{30.0f, 50.0f}, move(-1.0f, 0.0f), geometry, 8.0f,
                  20.0f, 1.0f);
    CHECK(approx(through_door.x, 10.0f));

    // The border cell one row up is still a wall.
    const RoomPoint against_wall =
        room_move(RoomPoint{30.0f, 30.0f}, move(-1.0f, 0.0f), geometry, 8.0f,
                  20.0f, 1.0f);
    CHECK(approx(against_wall.x, 24.0f));
}

ISAEC_TEST(room_move_large_step_cannot_tunnel_through_a_wall) {
    const RoomGeometry geometry = small_room();
    // 30 px is larger than the 20 px cell, and 1000 px in one second crosses
    // the whole room. The wall face, not the sub-step, decides where it stops.
    const RoomPoint left = room_move(RoomPoint{50.0f, 50.0f}, move(-1.0f, 0.0f),
                                     geometry, 30.0f, 1000.0f, 1.0f);
    CHECK(approx(left.x, 35.0f));
    CHECK(left.x >= 0.0f);

    const RoomPoint right = room_move(RoomPoint{50.0f, 50.0f}, move(1.0f, 0.0f),
                                      geometry, 30.0f, 1000.0f, 1.0f);
    CHECK(approx(right.x, 65.0f));
    CHECK(right.x <= 100.0f);

    const RoomPoint down = room_move(RoomPoint{50.0f, 50.0f}, move(0.0f, 1.0f),
                                     geometry, 30.0f, 1000.0f, 1.0f);
    CHECK(approx(down.y, 65.0f));
}

ISAEC_TEST(room_move_zero_move_or_zero_elapsed_is_unchanged) {
    const RoomGeometry geometry = small_room();
    const RoomPoint start{30.0f, 50.0f};

    const RoomPoint idle = room_move(start, move(0.0f, 0.0f), geometry, 8.0f,
                                     100.0f, 1.0f);
    CHECK(approx(idle.x, start.x));
    CHECK(approx(idle.y, start.y));

    const RoomPoint zero_dt = room_move(start, move(1.0f, -1.0f), geometry, 8.0f,
                                        100.0f, 0.0f);
    CHECK(approx(zero_dt.x, start.x));
    CHECK(approx(zero_dt.y, start.y));

    const RoomPoint negative_dt = room_move(start, move(1.0f, -1.0f), geometry, 8.0f,
                                            100.0f, -1.0f);
    CHECK(approx(negative_dt.x, start.x));
    CHECK(approx(negative_dt.y, start.y));

    const RoomPoint zero_speed = room_move(start, move(1.0f, -1.0f), geometry, 8.0f,
                                           0.0f, 1.0f);
    CHECK(approx(zero_speed.x, start.x));
    CHECK(approx(zero_speed.y, start.y));
}

ISAEC_TEST(room_move_degenerate_geometry_is_unchanged) {
    const RoomPoint start{30.0f, 50.0f};
    RoomGeometry geometry = small_room();
    geometry.cell = 0.0f;
    const RoomPoint no_cell = room_move(start, move(1.0f, 1.0f), geometry, 8.0f,
                                        10.0f, 1.0f);
    CHECK(approx(no_cell.x, start.x));
    CHECK(approx(no_cell.y, start.y));

    geometry = small_room();
    geometry.width = 0;
    const RoomPoint no_room = room_move(start, move(1.0f, 1.0f), geometry, 8.0f,
                                        10.0f, 1.0f);
    CHECK(approx(no_room.x, start.x));
    CHECK(approx(no_room.y, start.y));
}

ISAEC_TEST(room_camera_follows_and_clamps_to_every_edge) {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 20.0f;
    geometry.width = 10;
    geometry.height = 8;
    // Room is 200x160 px; the viewport is 80x60.

    const RoomPoint centre = room_camera(RoomPoint{100.0f, 80.0f}, 80.0f, 60.0f, geometry);
    CHECK(approx(centre.x, 60.0f));
    CHECK(approx(centre.y, 50.0f));

    const RoomPoint top_left = room_camera(RoomPoint{0.0f, 0.0f}, 80.0f, 60.0f, geometry);
    CHECK(approx(top_left.x, 0.0f));
    CHECK(approx(top_left.y, 0.0f));

    const RoomPoint bottom_right =
        room_camera(RoomPoint{200.0f, 160.0f}, 80.0f, 60.0f, geometry);
    CHECK(approx(bottom_right.x, 120.0f));
    CHECK(approx(bottom_right.y, 100.0f));
}

ISAEC_TEST(room_camera_centres_an_axis_smaller_than_the_viewport) {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 20.0f;
    geometry.width = 10;
    geometry.height = 8;

    // Both axes larger than the room: centred, including a negative top-left.
    const RoomPoint both =
        room_camera(RoomPoint{100.0f, 80.0f}, 250.0f, 200.0f, geometry);
    CHECK(approx(both.x, -25.0f));
    CHECK(approx(both.y, -20.0f));

    // Only x is larger: x is centred, y still follows and clamps.
    const RoomPoint mixed =
        room_camera(RoomPoint{100.0f, 80.0f}, 300.0f, 60.0f, geometry);
    CHECK(approx(mixed.x, -50.0f));
    CHECK(approx(mixed.y, 50.0f));
}

ISAEC_TEST(room_camera_respects_a_non_zero_origin) {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{40.0f, 30.0f};
    geometry.cell = 10.0f;
    geometry.width = 20;
    geometry.height = 10;
    // Room is 200x100 px at (40, 30); viewport is 50x50.

    const RoomPoint camera =
        room_camera(RoomPoint{140.0f, 80.0f}, 50.0f, 50.0f, geometry);
    CHECK(approx(camera.x, 115.0f));
    CHECK(approx(camera.y, 55.0f));

    const RoomPoint edge = room_camera(RoomPoint{40.0f, 30.0f}, 50.0f, 50.0f, geometry);
    CHECK(approx(edge.x, 40.0f));
    CHECK(approx(edge.y, 30.0f));
}
