// Composition of the room scene into draw calls: the tiled floor and the
// player body + head.
//
// This is the SDL-free half of drawing a real room (#194). It turns a room's
// pixel geometry and the parsed ANM2 player document into a flat, ordered list
// of `engine::DrawCall`, which any backend -- the software compositor or the
// SDL2 window -- can submit unchanged. No clock, no SDL, no renderer instance
// is touched here, so the composition rules are covered by unit tests on every
// CI host.
//
// Conventions
// -----------
// Room space: +x right, +y down, the same as `room_move.hpp`. The room
// rectangle is `origin` plus `width` x `height` cells of `cell` pixels. The
// camera is the room-space top-left of the viewport; `compose_floor` subtracts
// it, and `compose_player` expects its caller to have done the same, so every
// emitted call is in view/screen coordinates.
//
// Appending: both functions append to `out` and never clear it. A caller that
// wants a fresh list passes an empty vector; a caller that composes several
// passes (floor, then walls, then player) can keep appending to one list and
// the submission order is the draw order.
//
// These are engine-defined rules, not a claim of pixel parity with the shipped
// game (#194, no parity claim anywhere).

#ifndef ISAEC_ENGINE_ROOM_SCENE_HPP
#define ISAEC_ENGINE_ROOM_SCENE_HPP

#include <vector>

#include "isaec/data/anm2.hpp"
#include "isaec/engine/animation.hpp"
#include "isaec/engine/renderer.hpp"
#include "isaec/engine/room_move.hpp"
#include "isaec/platform/types.hpp"

namespace isaec::engine {

// One floor texture and the source rectangle tiled over the room.
//
// The rect is in texels and is drawn at scale 1.0: the floor is never stretched
// (#194 D1 measured the backdrop atlas as a 2x3 packing of 234x156 pieces, of
// which the top-left piece's floor band is the 204x100 rect at (12,56)). A
// caller that wants a different region changes `src`; it does not change the
// scale.
struct FloorPlan {
    i32 texture = 0;      // renderer-assigned texture handle
    Rect src{0, 0, 0, 0};  // atlas rect, texels; non-positive w/h emits nothing
};

// The player as two sibling ANM2 animations over one document.
//
// The shipped player document has no `Idle*` animation and keeps the head on
// separate `Head*` tracks, so the body and the head are separate players over
// the same document (#194 D3). `head` may be left unset: a player with no
// document contributes nothing.
struct PlayerVisual {
    const data::Anm2* document = nullptr;  // must outlive the players
    AnimationPlayer walk{};                 // body animation, e.g. WalkDown
    AnimationPlayer head{};                 // sibling head animation, e.g. HeadDown
};

// The white-box entity box in pixels. The player's body crop is 32x32 texels
// and its white-box entity is 32 px, so the player draws at scale 1.0 (#194
// D5). `compose_player` scales by `entity_size / kPlayerEntitySize`, which is
// exactly 1.0 at the shipped size and keeps a larger entity box proportional.
inline constexpr f32 kPlayerEntitySize = 32.0f;

// Append the room's floor tiles to `out`.
//
// The plan's source rect is tiled at scale 1.0 from `geometry.origin`, left to
// right then top to bottom, for `ceil(room_w / src.w)` columns by
// `ceil(room_h / src.h)` rows. A 960x576 room with a 204x100 source is 5x6 =
// 30 tiles; the last column is clipped to the 144 px that remain in the room
// and the last row to the 76 px that remain, so no tile is ever drawn outside
// the room rectangle. Tiles that do not intersect the viewport
// `[camera.x, camera.x + view_w)` x `[camera.y, camera.y + view_h)` are
// culled, so the draw count follows the viewport fraction, not the room.
//
// Emitted calls carry `x/y` as the tile's world position minus the camera, a
// zero pivot, scale 1.0, full alpha, white tint and `BlendMode::alpha`.
// A degenerate geometry (zero cells, zero cell size), a non-positive source
// rect, or a non-positive/non-finite view emits nothing.
void compose_floor(const RoomGeometry& geometry, const FloorPlan& floor, RoomPoint camera,
                   f32 view_w, f32 view_h, std::vector<DrawCall>& out);

// Append one `DrawCall` per visible layer of the player to `out`.
//
// Layers are emitted body first, then head, each in document layer order, which
// is the draw order the shipped document expects. `(x, y)` is the entity
// center in view coordinates (the caller has already subtracted the camera);
// the pivot of every layer is anchored at the entity's feet point
// `(x, y + entity_size/2)`, and each layer's own ANM2 offset moves it from
// there, exactly as the ANM2 runner composes a layer around its root.
//
// `src` is the layer crop, `pivot` the layer pivot, `scale` the composed pose
// scale (percent / 100) times `entity_size / kPlayerEntitySize` -- so a layer
// declaring `XScale="-100"` (the shipped `WalkLeft`/`HeadLeft`) reaches the
// `DrawCall` as -1.0 and the backend is expected to mirror it, never to drop
// it. Tint, alpha and rotation pass through unchanged.
//
// `sheet_textures` maps `document->layers[i].spritesheet_id` to a renderer
// texture handle. A layer whose spritesheet id is out of range is skipped
// rather than drawn with a wrong texture. A null document, a document with no
// animation, or a layer with no frame in the animation contributes nothing.
// `PlayerVisual::document` is the shared document; a player that carries its
// own document is composed from that one instead, so passing no shared document
// is not by itself an empty scene.
void compose_player(const PlayerVisual& visual, const std::vector<i32>& sheet_textures, f32 x,
                    f32 y, f32 entity_size, std::vector<DrawCall>& out);

}  // namespace isaec::engine

#endif  // ISAEC_ENGINE_ROOM_SCENE_HPP
