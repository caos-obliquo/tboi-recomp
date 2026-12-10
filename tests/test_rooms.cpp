// Packed STB room-list tests. The records are built in memory so these tests
// do not need the game's archives (#156).

#include "isaec/data/rooms.hpp"

#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

#include "test_harness.hpp"

using namespace isaec;
using namespace isaec::data;

namespace {

void put_u16(std::vector<u8>& out, u16 value) {
    out.push_back(static_cast<u8>(value & 0xff));
    out.push_back(static_cast<u8>((value >> 8) & 0xff));
}

void put_u32(std::vector<u8>& out, u32 value) {
    for (int shift = 0; shift < 32; shift += 8) {
        out.push_back(static_cast<u8>((value >> shift) & 0xff));
    }
}

void put_i16(std::vector<u8>& out, i16 value) {
    put_u16(out, static_cast<u16>(value));
}

void put_f32(std::vector<u8>& out, f32 value) {
    u32 bits = 0;
    std::memcpy(&bits, &value, sizeof(bits));
    put_u32(out, bits);
}

std::vector<u8> one_room() {
    std::vector<u8> out;
    put_u32(out, 1);          // room count
    put_u32(out, 7);          // type
    put_u32(out, 3);          // variant
    out.push_back(5);         // difficulty
    put_u16(out, 4);          // name length
    out.insert(out.end(), {'T', 'e', 's', 't'});
    put_f32(out, 1.0f);       // weight
    out.push_back(3);         // width - 2
    out.push_back(2);         // height - 2
    out.push_back(2);         // door count
    put_u16(out, 1);          // spawn count
    put_i16(out, -2);         // door x - 1 -> -1
    put_i16(out, 0);          // door y - 1 -> 1
    out.push_back(1);         // exists
    put_i16(out, 2);          // door x - 1 -> 3
    put_i16(out, 1);          // door y - 1 -> 2
    out.push_back(0);         // absent
    put_i16(out, 1);          // spawn x - 1 -> 2
    put_i16(out, 1);          // spawn y - 1 -> 2
    out.push_back(1);         // one entity
    put_u16(out, 10);         // entity type
    put_u16(out, 20);         // entity variant
    put_u16(out, 30);         // entity subtype
    put_f32(out, 0.5f);       // entity weight
    return out;
}

}  // namespace

ISAEC_TEST(rooms_parse_one_room) {
    const std::vector<u8> bytes = one_room();
    std::vector<Room> rooms;
    std::string error;
    REQUIRE(parse_rooms(bytes.data(), bytes.size(), rooms, error));
    CHECK(error.empty());
    REQUIRE(rooms.size() == 1);
    const Room& room = rooms[0];
    CHECK(room.type == 7);
    CHECK(room.variant == 3);
    CHECK(room.difficulty == 5);
    CHECK(room.name == "Test");
    CHECK(room.weight == 1.0f);
    CHECK(room.width == 5);
    CHECK(room.height == 4);
    REQUIRE(room.doors.size() == 2);
    CHECK(room.doors[0].x == -1);
    CHECK(room.doors[0].y == 1);
    CHECK(room.doors[0].exists);
    CHECK(room.doors[1].x == 3);
    CHECK(room.doors[1].y == 2);
    CHECK(!room.doors[1].exists);
    REQUIRE(room.spawns.size() == 1);
    CHECK(room.spawns[0].x == 2);
    CHECK(room.spawns[0].y == 2);
    REQUIRE(room.spawns[0].entities.size() == 1);
    const RoomEntity& entity = room.spawns[0].entities[0];
    CHECK(entity.type == 10);
    CHECK(entity.variant == 20);
    CHECK(entity.subtype == 30);
    CHECK(entity.weight == 0.5f);
}

ISAEC_TEST(rooms_accept_empty_list) {
    std::vector<u8> bytes;
    put_u32(bytes, 0);
    std::vector<Room> rooms;
    std::string error;
    CHECK(parse_rooms(bytes.data(), bytes.size(), rooms, error));
    CHECK(rooms.empty());
}

ISAEC_TEST(rooms_reject_short_or_implausible_input) {
    std::vector<Room> rooms;
    std::string error;
    CHECK(!parse_rooms(nullptr, 0, rooms, error));
    const std::vector<u8> two_bytes{1, 0};
    CHECK(!parse_rooms(two_bytes.data(), two_bytes.size(), rooms, error));
    std::vector<u8> huge;
    put_u32(huge, 100001);
    CHECK(!parse_rooms(huge.data(), huge.size(), rooms, error));
    CHECK(rooms.empty());
}

ISAEC_TEST(rooms_reject_truncated_records) {
    const std::vector<u8> bytes = one_room();
    const usize cuts[] = {4, 8, 12, 16, 23, 26, 28, 30, 35, 40, bytes.size() - 1};
    for (const usize cut : cuts) {
        std::vector<Room> rooms;
        std::string error;
        const bool parsed = parse_rooms(bytes.data(), cut, rooms, error);
        CHECK(!parsed);
        CHECK(rooms.empty());
        CHECK(!error.empty());
    }
}

ISAEC_TEST(rooms_reject_name_past_entry) {
    std::vector<u8> bytes;
    put_u32(bytes, 1);
    put_u32(bytes, 1);
    put_u32(bytes, 0);
    bytes.push_back(1);
    put_u16(bytes, 200);  // name longer than the remaining bytes
    bytes.push_back('x');
    std::vector<Room> rooms;
    std::string error;
    CHECK(!parse_rooms(bytes.data(), bytes.size(), rooms, error));
    CHECK(rooms.empty());
}
