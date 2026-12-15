// Room scene composition: the tiled floor and the player body + head (#194).
// The room geometry and the ANM2 document are built in memory, so no game bytes
// are involved and nothing here depends on a particular patch level.

#include "isaec/engine/room_scene.hpp"

#include <cmath>
#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::engine;

namespace {

bool approx(f32 a, f32 b) { return std::fabs(a - b) < 0.001f; }

bool same_rect(const Rect& rect, i32 x, i32 y, i32 w, i32 h) {
    return rect.x == x && rect.y == y && rect.w == w && rect.h == h;
}

// A real 15x9 room at 64 px per cell: 960x576 px (#194 D2).
RoomGeometry basement_room() {
    RoomGeometry geometry;
    geometry.origin = RoomPoint{0.0f, 0.0f};
    geometry.cell = 64.0f;
    geometry.width = 15;
    geometry.height = 9;
    return geometry;
}

// The measured floor rect of the backdrop atlas (#194 D1).
FloorPlan basement_floor() {
    FloorPlan plan;
    plan.texture = 7;
    plan.src = {12, 56, 204, 100};
    return plan;
}

// The player document's shape: body layer 0 on sheet 0, head layer 1 on sheet 1.
// Walk holds a 32x32 crop with pivot (16,25); Head holds its own 32x32 crop with
// pivot (16,28). WalkLeft/HeadLeft declare XScale -100, exactly as the shipped
// document does.
data::Anm2 make_player_document() {
    data::Anm2 doc;
    doc.fps = 30;
    doc.default_animation = "WalkDown";
    doc.layers.push_back({0, "body", 0});
    doc.layers.push_back({1, "head", 1});

    data::Anm2Animation down;
    down.name = "WalkDown";
    down.frame_num = 20;
    down.loop = true;
    data::Anm2LayerAnimation body;
    body.layer_id = 0;
    body.visible = true;
    data::Anm2Frame body_frame;
    body_frame.width = 32.0f;
    body_frame.height = 32.0f;
    body_frame.pivot_x = 16.0f;
    body_frame.pivot_y = 25.0f;
    body_frame.y = 2.0f;
    body.frames = {body_frame};
    down.layer_animations = {body};

    data::Anm2Animation left = down;
    left.name = "WalkLeft";
    left.layer_animations[0].frames[0].scale_x = -100.0f;

    data::Anm2Animation head;
    head.name = "HeadDown";
    head.frame_num = 4;
    head.loop = false;
    data::Anm2LayerAnimation head_layer;
    head_layer.layer_id = 1;
    head_layer.visible = true;
    data::Anm2Frame head_frame;
    head_frame.crop_x = 32.0f;
    head_frame.width = 32.0f;
    head_frame.height = 32.0f;
    head_frame.pivot_x = 16.0f;
    head_frame.pivot_y = 28.0f;
    head_frame.y = -5.0f;
    head_layer.frames = {head_frame};
    head.layer_animations = {head_layer};

    data::Anm2Animation head_left = head;
    head_left.name = "HeadLeft";
    head_left.layer_animations[0].frames[0].scale_x = -100.0f;

    doc.animations = {down, left, head, head_left};
    return doc;
}

}  // namespace

ISAEC_TEST(room_scene_floor_tiles_the_room_at_native_scale) {
    const RoomGeometry room = basement_room();
    const FloorPlan floor = basement_floor();
    std::vector<DrawCall> out;
    compose_floor(room, floor, RoomPoint{0.0f, 0.0f}, 1280.0f, 720.0f, out);

    // ceil(960/204) = 5 columns, ceil(576/100) = 6 rows.
    CHECK(out.size() == 30);

    // First tile: the room origin, the whole 204x100 source, scale 1.0.
    CHECK(approx(out[0].x, 0.0f));
    CHECK(approx(out[0].y, 0.0f));
    CHECK(same_rect(out[0].src, 12, 56, 204, 100));
    CHECK(out[0].texture == 7);
    CHECK(approx(out[0].pivot_x, 0.0f));
    CHECK(approx(out[0].pivot_y, 0.0f));
    CHECK(approx(out[0].scale_x, 1.0f));
    CHECK(approx(out[0].scale_y, 1.0f));
    CHECK(approx(out[0].alpha, 1.0f));
    CHECK(out[0].blend == BlendMode::alpha);

    // Row-major order: the second tile is one source width to the right.
    CHECK(approx(out[1].x, 204.0f));
    CHECK(approx(out[1].y, 0.0f));
    CHECK(approx(out[5].x, 0.0f));
    CHECK(approx(out[5].y, 100.0f));

    // Last tile: 960 - 4*204 = 144 px and 576 - 5*100 = 76 px remain, so the
    // source is clipped to the room rect rather than drawn past it.
    const DrawCall& last = out.back();
    CHECK(approx(last.x, 816.0f));
    CHECK(approx(last.y, 500.0f));
    CHECK(same_rect(last.src, 12, 56, 144, 76));
}

ISAEC_TEST(room_scene_floor_culls_tiles_outside_the_view) {
    const RoomGeometry room = basement_room();
    const FloorPlan floor = basement_floor();

    // A 1280x720 view panned to (700,400) covers room x 700..1980 and y
    // 400..1120, so columns 3-4 and rows 4-5 intersect it: 2x2 = 4 tiles.
    std::vector<DrawCall> panned;
    compose_floor(room, floor, RoomPoint{700.0f, 400.0f}, 1280.0f, 720.0f, panned);
    CHECK(panned.size() == 4);
    CHECK(approx(panned[0].x, 612.0f - 700.0f));
    CHECK(approx(panned[0].y, 400.0f - 400.0f));
    CHECK(same_rect(panned[0].src, 12, 56, 204, 100));
    CHECK(approx(panned.back().x, 816.0f - 700.0f));
    CHECK(approx(panned.back().y, 500.0f - 400.0f));
    CHECK(same_rect(panned.back().src, 12, 56, 144, 76));

    // Panned to the far corner, only the clipped last tile remains. The tile
    // that ends exactly at the view's left/top edge is culled, not half-drawn.
    std::vector<DrawCall> corner;
    compose_floor(room, floor, RoomPoint{816.0f, 500.0f}, 1280.0f, 720.0f, corner);
    CHECK(corner.size() == 1);
    CHECK(approx(corner[0].x, 0.0f));
    CHECK(approx(corner[0].y, 0.0f));
    CHECK(same_rect(corner[0].src, 12, 56, 144, 76));

    // A degenerate view and an empty source rect emit nothing.
    std::vector<DrawCall> none;
    compose_floor(room, floor, RoomPoint{0.0f, 0.0f}, 0.0f, 720.0f, none);
    CHECK(none.empty());
    FloorPlan empty_plan;
    empty_plan.texture = 7;
    compose_floor(room, empty_plan, RoomPoint{0.0f, 0.0f}, 1280.0f, 720.0f, none);
    CHECK(none.empty());
}

ISAEC_TEST(room_scene_floor_appends_and_respects_the_room_rect) {
    RoomGeometry room = basement_room();
    room.origin = RoomPoint{32.0f, 48.0f};

    std::vector<DrawCall> out;
    DrawCall sentinel;
    sentinel.texture = 99;
    sentinel.x = -1.0f;
    out.push_back(sentinel);
    compose_floor(room, basement_floor(), RoomPoint{32.0f, 48.0f}, 1280.0f, 720.0f, out);

    // Appends, never clears: the caller's earlier call survives at index 0.
    CHECK(out.size() == 31);
    CHECK(out[0].texture == 99);
    CHECK(approx(out[0].x, -1.0f));
    // Tiling starts at the room origin, not at 0,0.
    CHECK(approx(out[1].x, 0.0f));
    CHECK(approx(out[1].y, 0.0f));
    CHECK(same_rect(out.back().src, 12, 56, 144, 76));
}

ISAEC_TEST(room_scene_player_negative_scale_reaches_the_draw_call) {
    const data::Anm2 doc = make_player_document();
    PlayerVisual visual;
    visual.document = &doc;
    visual.walk.set_document(&doc);
    CHECK(visual.walk.play("WalkLeft"));
    visual.head.set_document(&doc);
    CHECK(visual.head.play("HeadLeft"));
    const std::vector<i32> sheets{3, 5};

    std::vector<DrawCall> out;
    compose_player(visual, sheets, 100.0f, 200.0f, 32.0f, out);

    REQUIRE(out.size() == 2);
    // The -100 percent pose scale is a mirror, not a zero: the backend must
    // keep the sign (#194 D7).
    CHECK(approx(out[0].scale_x, -1.0f));
    CHECK(approx(out[0].scale_y, 1.0f));
    CHECK(approx(out[1].scale_x, -1.0f));
    CHECK(approx(out[1].scale_y, 1.0f));

    // A right-facing walk keeps the positive scale.
    std::vector<DrawCall> right;
    CHECK(!visual.walk.play("WalkRight"));
    CHECK(visual.walk.play("WalkDown"));
    compose_player(visual, sheets, 100.0f, 200.0f, 32.0f, right);
    REQUIRE(right.size() == 2);
    CHECK(approx(right[0].scale_x, 1.0f));
}

ISAEC_TEST(room_scene_player_anchors_the_pivot_at_the_feet) {
    const data::Anm2 doc = make_player_document();
    PlayerVisual visual;
    visual.document = &doc;
    visual.walk.set_document(&doc);
    CHECK(visual.walk.play("WalkDown"));
    visual.head.set_document(&doc);
    CHECK(visual.head.play("HeadDown"));
    const std::vector<i32> sheets{3, 5};

    std::vector<DrawCall> out;
    compose_player(visual, sheets, 100.0f, 200.0f, 32.0f, out);
    REQUIRE(out.size() == 2);

    // Feet point: (100, 200 + 32/2) = (100, 216). The body's own y offset is 2,
    // the head's is -5, and both are anchored at the same feet point.
    const DrawCall& body = out[0];
    CHECK(approx(body.x, 100.0f));
    CHECK(approx(body.y, 218.0f));
    CHECK(approx(body.pivot_x, 16.0f));
    CHECK(approx(body.pivot_y, 25.0f));
    CHECK(approx(body.scale_x, 1.0f));
    CHECK(approx(body.scale_y, 1.0f));
    CHECK(same_rect(body.src, 0, 0, 32, 32));
    CHECK(body.texture == 3);

    // Head after body, on its own spritesheet, at the same anchor.
    const DrawCall& head = out[1];
    CHECK(approx(head.x, 100.0f));
    CHECK(approx(head.y, 211.0f));
    CHECK(approx(head.pivot_x, 16.0f));
    CHECK(approx(head.pivot_y, 28.0f));
    CHECK(same_rect(head.src, 32, 0, 32, 32));
    CHECK(head.texture == 5);
}

ISAEC_TEST(room_scene_player_passes_tint_alpha_and_skips_invisible_layers) {
    data::Anm2 doc = make_player_document();
    auto& frames = doc.animations[0].layer_animations[0].frames;
    frames[0].red = 100;
    frames[0].green = 150;
    frames[0].blue = 200;
    frames[0].alpha = 128;
    frames[0].rotation = 45.0f;

    // A third layer with no frame in the walk animation, and a fourth that is
    // explicitly hidden, must both stay out of the draw list.
    doc.layers.push_back({2, "ghost", 0});
    doc.layers.push_back({3, "hidden", 0});
    data::Anm2LayerAnimation ghost;
    ghost.layer_id = 2;
    ghost.visible = false;
    ghost.frames = {data::Anm2Frame{}};
    data::Anm2LayerAnimation hidden;
    hidden.layer_id = 3;
    hidden.visible = true;
    hidden.frames = {data::Anm2Frame{}};
    doc.animations[0].layer_animations.push_back(ghost);
    doc.animations[0].layer_animations.push_back(hidden);

    PlayerVisual visual;
    visual.document = &doc;
    visual.walk.set_document(&doc);
    CHECK(visual.walk.play("WalkDown"));
    // No head player at all: the body still composes.
    const std::vector<i32> sheets{3, 5};

    std::vector<DrawCall> out;
    compose_player(visual, sheets, 0.0f, 0.0f, 32.0f, out);
    REQUIRE(out.size() == 1);
    CHECK(out[0].red == 100);
    CHECK(out[0].green == 150);
    CHECK(out[0].blue == 200);
    CHECK(approx(out[0].alpha, 128.0f / 255.0f));
    CHECK(approx(out[0].rotation, 45.0f));
}

ISAEC_TEST(room_scene_player_guards_null_document_and_sheet_range) {
    // Nothing set at all: no crash, no calls.
    std::vector<DrawCall> out;
    compose_player(PlayerVisual{}, {}, 10.0f, 20.0f, 32.0f, out);
    CHECK(out.empty());

    const data::Anm2 doc = make_player_document();
    PlayerVisual visual;
    visual.document = &doc;
    visual.walk.set_document(&doc);
    CHECK(visual.walk.play("WalkDown"));

    // The body layer wants spritesheet 0 and the head wants 1; an empty map
    // draws neither and does not read past the end.
    compose_player(visual, {}, 10.0f, 20.0f, 32.0f, out);
    CHECK(out.empty());

    // One handle only covers the body layer, so only the body is emitted.
    visual.head.set_document(&doc);
    CHECK(visual.head.play("HeadDown"));
    compose_player(visual, {9}, 10.0f, 20.0f, 32.0f, out);
    REQUIRE(out.size() == 1);
    CHECK(out[0].texture == 9);
    CHECK(same_rect(out[0].src, 0, 0, 32, 32));
}
