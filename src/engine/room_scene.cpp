#include "isaec/engine/room_scene.hpp"

#include <algorithm>
#include <cmath>

namespace isaec::engine {
namespace {

// One layer of one player, appended when it has a visible frame and a texture.
// Returns true when a call was appended.
bool append_layer(const AnimationPlayer& player, const data::Anm2& document,
                  const std::vector<i32>& sheet_textures, f32 anchor_x, f32 anchor_y,
                  f32 entity_scale, usize layer_index, std::vector<DrawCall>& out) {
    LayerPose pose;
    if (!player.layer_pose(layer_index, pose)) return false;
    if (!pose.visible || !(pose.crop_w > 0.0f) || !(pose.crop_h > 0.0f)) return false;

    const i32 sheet_id = document.layers[layer_index].spritesheet_id;
    if (sheet_id < 0 || static_cast<usize>(sheet_id) >= sheet_textures.size()) return false;

    DrawCall call;
    call.texture = sheet_textures[static_cast<usize>(sheet_id)];
    call.src = {static_cast<i32>(std::lround(pose.crop_x)),
                static_cast<i32>(std::lround(pose.crop_y)),
                static_cast<i32>(std::lround(pose.crop_w)),
                static_cast<i32>(std::lround(pose.crop_h))};
    // The pivot lands on the feet point; the layer's own ANM2 offset moves it
    // from there, so body and head share one anchor and the document decides
    // the head's -5 px offset.
    call.x = anchor_x + pose.x * entity_scale;
    call.y = anchor_y + pose.y * entity_scale;
    call.pivot_x = pose.pivot_x;
    call.pivot_y = pose.pivot_y;
    // Percent to factor. A negative value is mirrored by the backend and is
    // deliberately not clamped away: WalkLeft/HeadLeft declare -100 (#194 D7).
    call.scale_x = pose.scale_x / 100.0f * entity_scale;
    call.scale_y = pose.scale_y / 100.0f * entity_scale;
    call.rotation = pose.rotation;
    call.alpha = static_cast<f32>(pose.alpha) / 255.0f;
    call.red = pose.red;
    call.green = pose.green;
    call.blue = pose.blue;
    call.blend = BlendMode::alpha;
    out.push_back(call);
    return true;
}

void compose_player_pass(const AnimationPlayer& player, const data::Anm2* fallback_document,
                         const std::vector<i32>& sheet_textures, f32 anchor_x, f32 anchor_y,
                         f32 entity_scale, std::vector<DrawCall>& out) {
    const data::Anm2* document = player.document() != nullptr ? player.document() : fallback_document;
    if (document == nullptr) return;
    const usize layers = std::min(player.layer_count(), document->layers.size());
    for (usize i = 0; i < layers; ++i) {
        append_layer(player, *document, sheet_textures, anchor_x, anchor_y, entity_scale, i, out);
    }
}

}  // namespace

void compose_floor(const RoomGeometry& geometry, const FloorPlan& floor, RoomPoint camera,
                   f32 view_w, f32 view_h, std::vector<DrawCall>& out) {
    const i32 src_w = floor.src.w;
    const i32 src_h = floor.src.h;
    if (src_w <= 0 || src_h <= 0) return;
    if (!(view_w > 0.0f) || !(view_h > 0.0f)) return;  // also rejects NaN
    if (geometry.width == 0 || geometry.height == 0) return;
    if (!(geometry.cell > 0.0f) || !std::isfinite(geometry.cell)) return;
    if (!std::isfinite(geometry.origin.x) || !std::isfinite(geometry.origin.y)) return;
    if (!std::isfinite(camera.x) || !std::isfinite(camera.y)) return;

    const f32 room_w = static_cast<f32>(geometry.width) * geometry.cell;
    const f32 room_h = static_cast<f32>(geometry.height) * geometry.cell;
    if (!(room_w > 0.0f) || !(room_h > 0.0f)) return;

    const f32 view_left = camera.x;
    const f32 view_top = camera.y;
    const f32 view_right = camera.x + view_w;
    const f32 view_bottom = camera.y + view_h;

    const i32 columns = static_cast<i32>(std::ceil(room_w / static_cast<f32>(src_w)));
    const i32 rows = static_cast<i32>(std::ceil(room_h / static_cast<f32>(src_h)));

    for (i32 row = 0; row < rows; ++row) {
        const f32 tile_y = geometry.origin.y + static_cast<f32>(row) * static_cast<f32>(src_h);
        const f32 available_h = geometry.origin.y + room_h - tile_y;
        if (!(available_h > 0.0f)) break;
        // Clipped to the room rect and floored to whole texels, so a tile never
        // draws past the room's edge. 960x576 with a 204x100 source leaves 144
        // px in the last column and 76 px in the last row.
        const i32 clip_h = available_h >= static_cast<f32>(src_h)
                               ? src_h
                               : static_cast<i32>(std::floor(available_h));
        if (clip_h <= 0) break;
        if (tile_y + static_cast<f32>(clip_h) <= view_top || tile_y >= view_bottom) continue;

        for (i32 column = 0; column < columns; ++column) {
            const f32 tile_x =
                geometry.origin.x + static_cast<f32>(column) * static_cast<f32>(src_w);
            const f32 available_w = geometry.origin.x + room_w - tile_x;
            if (!(available_w > 0.0f)) break;
            const i32 clip_w = available_w >= static_cast<f32>(src_w)
                                   ? src_w
                                   : static_cast<i32>(std::floor(available_w));
            if (clip_w <= 0) break;
            if (tile_x + static_cast<f32>(clip_w) <= view_left || tile_x >= view_right) continue;

            DrawCall call;
            call.texture = floor.texture;
            call.src = {floor.src.x, floor.src.y, clip_w, clip_h};
            call.x = tile_x - camera.x;
            call.y = tile_y - camera.y;
            call.pivot_x = 0.0f;
            call.pivot_y = 0.0f;
            call.scale_x = 1.0f;
            call.scale_y = 1.0f;
            call.alpha = 1.0f;
            call.blend = BlendMode::alpha;
            out.push_back(call);
        }
    }
}

void compose_player(const PlayerVisual& visual, const std::vector<i32>& sheet_textures, f32 x,
                    f32 y, f32 entity_size, std::vector<DrawCall>& out) {
    // A null `PlayerVisual::document` alone is not "nothing to draw": each
    // player may carry its own document, so only the all-null case is empty.
    if (visual.document == nullptr && visual.walk.document() == nullptr &&
        visual.head.document() == nullptr) {
        return;
    }
    if (!std::isfinite(x) || !std::isfinite(y)) return;

    const bool sized = std::isfinite(entity_size) && entity_size > 0.0f;
    const f32 entity_scale = sized ? entity_size / kPlayerEntitySize : 1.0f;
    // (x, y) is the entity center; the pivot sits at the feet point.
    const f32 anchor_y = sized ? y + entity_size * 0.5f : y;

    // Body first, then head: that is the order the shipped document draws in.
    compose_player_pass(visual.walk, visual.document, sheet_textures, x, anchor_y, entity_scale,
                        out);
    compose_player_pass(visual.head, visual.document, sheet_textures, x, anchor_y, entity_scale,
                        out);
}

}  // namespace isaec::engine
