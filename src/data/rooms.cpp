#include "isaec/data/rooms.hpp"

#include <cstring>
#include <limits>
#include <utility>

namespace isaec::data {
namespace {

class Reader {
public:
    Reader(const u8* data, usize size) : data_(data), size_(size) {}

    bool u8_value(u8& value) {
        if (offset_ + 1 > size_) return false;
        value = data_[offset_++];
        return true;
    }

    bool u16_value(u16& value) {
        if (offset_ + 2 > size_) return false;
        value = static_cast<u16>(data_[offset_]) |
                static_cast<u16>(static_cast<u16>(data_[offset_ + 1]) << 8);
        offset_ += 2;
        return true;
    }

    bool u32_value(u32& value) {
        if (offset_ + 4 > size_) return false;
        value = static_cast<u32>(data_[offset_]) |
                (static_cast<u32>(data_[offset_ + 1]) << 8) |
                (static_cast<u32>(data_[offset_ + 2]) << 16) |
                (static_cast<u32>(data_[offset_ + 3]) << 24);
        offset_ += 4;
        return true;
    }

    bool i16_value(i16& value) {
        u16 raw = 0;
        if (!u16_value(raw)) return false;
        value = static_cast<i16>(raw);
        return true;
    }

    bool f32_value(f32& value) {
        u32 bits = 0;
        if (!u32_value(bits)) return false;
        std::memcpy(&value, &bits, sizeof(value));
        return true;
    }

    bool skip(usize count) {
        if (count > size_ - offset_) return false;
        offset_ += count;
        return true;
    }

    const u8* cursor() const { return data_ + offset_; }
    usize remaining() const { return size_ - offset_; }

private:
    const u8* data_ = nullptr;
    usize size_ = 0;
    usize offset_ = 0;
};

constexpr u32 kMaxRooms = 100000;

bool read_room(Reader& reader, Room& room, std::string& error) {
    if (!reader.u32_value(room.type) || !reader.u32_value(room.variant) ||
        !reader.u8_value(room.difficulty)) {
        error = "room header is truncated";
        return false;
    }
    u16 name_length = 0;
    if (!reader.u16_value(name_length)) {
        error = "room name length is truncated";
        return false;
    }
    if (name_length > reader.remaining()) {
        error = "room name runs past the entry";
        return false;
    }
    room.name.assign(reinterpret_cast<const char*>(reader.cursor()), name_length);
    if (!reader.skip(name_length)) return false;

    u8 stored_width = 0;
    u8 stored_height = 0;
    if (!reader.f32_value(room.weight) || !reader.u8_value(stored_width) ||
        !reader.u8_value(stored_height)) {
        error = "room dimensions are truncated";
        return false;
    }
    room.width = static_cast<u8>(stored_width + 2);
    room.height = static_cast<u8>(stored_height + 2);

    u8 door_count = 0;
    u16 spawn_count = 0;
    if (!reader.u8_value(door_count) || !reader.u16_value(spawn_count)) {
        error = "room door counts are truncated";
        return false;
    }
    if (door_count > reader.remaining() / 5 || spawn_count > reader.remaining() / 5) {
        error = "room door or spawn count runs past the entry";
        return false;
    }

    room.doors.resize(door_count);
    for (RoomDoor& door : room.doors) {
        i16 x = 0;
        i16 y = 0;
        u8 exists = 0;
        if (!reader.i16_value(x) || !reader.i16_value(y) || !reader.u8_value(exists)) {
            error = "door record is truncated";
            return false;
        }
        door.x = static_cast<i16>(x + 1);
        door.y = static_cast<i16>(y + 1);
        door.exists = exists != 0;
    }

    room.spawns.resize(spawn_count);
    for (RoomSpawn& spawn : room.spawns) {
        i16 x = 0;
        i16 y = 0;
        u8 entity_count = 0;
        if (!reader.i16_value(x) || !reader.i16_value(y) || !reader.u8_value(entity_count)) {
            error = "spawn record is truncated";
            return false;
        }
        if (entity_count > reader.remaining() / 10) {
            error = "entity count runs past the entry";
            return false;
        }
        spawn.x = static_cast<i16>(x + 1);
        spawn.y = static_cast<i16>(y + 1);
        spawn.entities.resize(entity_count);
        for (RoomEntity& entity : spawn.entities) {
            if (!reader.u16_value(entity.type) || !reader.u16_value(entity.variant) ||
                !reader.u16_value(entity.subtype) || !reader.f32_value(entity.weight)) {
                error = "entity record is truncated";
                return false;
            }
        }
    }
    return true;
}

}  // namespace

bool parse_rooms(const u8* data, usize size, std::vector<Room>& rooms, std::string& error) {
    rooms.clear();
    error.clear();
    if (data == nullptr || size < 4) {
        error = "room entry is shorter than its header";
        return false;
    }

    Reader reader(data, size);
    u32 room_count = 0;
    if (!reader.u32_value(room_count)) return false;
    if (room_count > kMaxRooms) {
        error = "room count is implausible";
        return false;
    }
    if (room_count > reader.remaining() / 15) {
        error = "room count runs past the entry";
        return false;
    }

    rooms.reserve(room_count);
    for (u32 i = 0; i < room_count; ++i) {
        Room room;
        if (!read_room(reader, room, error)) {
            error = "room " + std::to_string(i) + ": " + error;
            rooms.clear();
            return false;
        }
        rooms.push_back(std::move(room));
    }
    return true;
}

}  // namespace isaec::data
