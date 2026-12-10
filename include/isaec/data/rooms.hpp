// Packed stage rooms (`rooms.a`).
//
// The shipped stage files are binary, not XML: one archive entry per stage,
// holding a list of room records. The layout below is the Rebirth/Repentance
// variant documented by Basement Renovator's room converter; it was confirmed
// by parsing twelve shipped entries end-to-end with no leftover bytes, and by
// the fact that a decoded 15x9 room carries exactly the four cardinal doors.
//
//   header: u32 room_count
//   room:   u32 type, u32 variant, u8 difficulty, u16 name_length,
//           name[name_length], f32 weight, u8 width-2, u8 height-2,
//           u8 door_count, u16 spawn_count,
//           door[door_count]    { s16 x-1, s16 y-1, u8 exists }
//           spawn[spawn_count]  { s16 x-1, s16 y-1, u8 entity_count,
//                                 entity[entity_count]
//                                   { u16 type, u16 variant, u16 subtype, f32 weight } }
//
// Coordinates written on disk are one less than the room-grid coordinates.

#ifndef ISAEC_DATA_ROOMS_HPP
#define ISAEC_DATA_ROOMS_HPP

#include <string>
#include <vector>

#include "isaec/platform/types.hpp"

namespace isaec::data {

struct RoomDoor {
    i16 x = 0;
    i16 y = 0;
    bool exists = false;
};

struct RoomEntity {
    u16 type = 0;
    u16 variant = 0;
    u16 subtype = 0;
    f32 weight = 0.0f;
};

struct RoomSpawn {
    i16 x = 0;
    i16 y = 0;
    std::vector<RoomEntity> entities;
};

struct Room {
    u32 type = 0;
    u32 variant = 0;
    u8 difficulty = 0;
    std::string name;
    f32 weight = 0.0f;
    u8 width = 0;
    u8 height = 0;
    std::vector<RoomDoor> doors;
    std::vector<RoomSpawn> spawns;
};

// Parses one packed stage entry. Returns false and fills `error` on a short or
// inconsistent record; `rooms` is left empty in that case.
bool parse_rooms(const u8* data, usize size, std::vector<Room>& rooms, std::string& error);

}  // namespace isaec::data

#endif
