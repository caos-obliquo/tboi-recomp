// The Lua support shared by the value classes. See include/isaec/api/lua_value.hpp.

#include "isaec/api/lua_value.hpp"

#include <cstring>

#if ISAEC_HAS_LUA
extern "C" {
#include <lauxlib.h>
#include <lua.h>
}
#endif

namespace isaec::api {
namespace {

// The registry key of the table that maps a class name to its metatable.
constexpr const char* kMetatablesKey = "__isaec_value_metatables";

#if ISAEC_HAS_LUA

lua_State* as_state(void* state) { return static_cast<lua_State*>(state); }

// The table that maps a class name to its metatable, created on first use.
void push_metatables_table(lua_State* L) {
    lua_getfield(L, LUA_REGISTRYINDEX, kMetatablesKey);
    if (lua_istable(L, -1)) return;
    lua_pop(L, 1);
    lua_newtable(L);
    lua_pushvalue(L, -1);
    lua_setfield(L, LUA_REGISTRYINDEX, kMetatablesKey);
}

// Class-table keys that describe the class rather than an operator. They must
// not be copied onto the instance metatable: __index and __newindex there are
// the dispatch functions, and __propget/__propset only make sense on the class
// table the dispatcher reads.
bool is_structural_key(const char* key) {
    static const char* const kStructural[] = {
        "__class", "__parent", "__index", "__newindex", "__propget",
        "__propset", "__const", "__type", "__name",
    };
    for (const char* structural : kStructural) {
        if (std::strcmp(structural, key) == 0) return true;
    }
    return false;
}

// True for a Lua metamethod key: `__`-prefixed and not one of the structural
// keys above. `__gc` is a metamethod like any other here; apply() is what keeps
// it a no-op on the class table, because the collector calls whatever the
// instance metatable holds.
bool is_metamethod_key(const char* key) {
    if (key == nullptr || key[0] != '_' || key[1] != '_') return false;
    return !is_structural_key(key);
}

// Copies the class table's metamethods onto the metatable on top of the stack.
// The class table is the binding core's `registry[class_name]`; the metatable
// being built is the one Lua dispatches from, so each function has to exist on
// both. Called only when the metatable is created, because
// set_value_metamethod keeps an existing one current.
void copy_class_metamethods(lua_State* L, const char* class_name) {
    const int target = lua_gettop(L);
    lua_getfield(L, LUA_REGISTRYINDEX, class_name);
    if (!lua_istable(L, -1)) {
        lua_pop(L, 1);
        return;
    }
    lua_pushnil(L);
    while (lua_next(L, -2) != 0) {
        // key at -2, value at -1, class table at -3.
        if (lua_type(L, -2) == LUA_TSTRING && lua_isfunction(L, -1) &&
            is_metamethod_key(lua_tostring(L, -2))) {
            lua_pushvalue(L, -2);  // the key
            lua_pushvalue(L, -2);  // the function
            lua_settable(L, target);
        }
        lua_pop(L, 1);  // the value; the key stays for lua_next
    }
    lua_pop(L, 1);  // the class table
}

// The metatable of `class_name`, created on first use. The metatable carries
// the type name, a no-op collector hook, the read and write dispatch, and any
// metamethod the class table already has.
void push_class_metatable(lua_State* L, const char* class_name) {
    push_metatables_table(L);
    lua_getfield(L, -1, class_name);
    if (lua_istable(L, -1)) {
        lua_remove(L, -2);  // the metatable table
        return;
    }
    lua_pop(L, 1);

    lua_createtable(L, 0, 8);
    lua_pushstring(L, class_name);  // NOLINT(google-runtime-printf)
    lua_setfield(L, -2, "__name");
    lua_pushcfunction(L, [](lua_State* /*state*/) -> int { return 0; });
    lua_setfield(L, -2, "__gc");
    copy_class_metamethods(L, class_name);

    // Remember it for the next instance: the metatables table is below the
    // metatable and the copy on the top of the stack.
    lua_pushvalue(L, -1);
    lua_setfield(L, -3, class_name);
    lua_remove(L, -2);  // the metatable table
}

// The class name of the instance at `index`, taken from its metatable. The
// name stays on the stack while the caller uses it.
void push_class_name(lua_State* L, int index) {
    if (lua_getmetatable(L, index) == 0) {
        lua_pushnil(L);
        return;
    }
    lua_getfield(L, -1, "__name");
    lua_remove(L, -2);  // the metatable
}

// __index(instance, name).
//
// A property wins over a method: a name in the class table's __propget table
// is a property and is read here, a name in its __index table is a method and
// is handed back so that Lua calls it with the instance as the first
// argument.
int value_index_dispatch(lua_State* L) {
    if (lua_type(L, 2) != LUA_TSTRING) {
        lua_pushnil(L);
        return 1;
    }

    push_class_name(L, 1);
    if (lua_type(L, -1) != LUA_TSTRING) {
        lua_pop(L, 1);
        lua_pushnil(L);
        return 1;
    }
    const char* class_name = lua_tostring(L, -1);  // NOLINT(google-runtime-printf)

    lua_getfield(L, LUA_REGISTRYINDEX, class_name);
    if (!lua_istable(L, -1)) {
        lua_pop(L, 2);
        lua_pushnil(L);
        return 1;
    }

    // A property getter: call it with the instance and return its result.
    lua_getfield(L, -1, "__propget");
    if (lua_istable(L, -1)) {
        lua_getfield(L, -1, lua_tostring(L, 2));  // NOLINT(google-runtime-printf)
        if (lua_isfunction(L, -1)) {
            lua_pushvalue(L, 1);
            lua_pushvalue(L, 2);  // the name of the property
            lua_call(L, 2, 1);
            return 1;
        }
        lua_pop(L, 1);
    }
    lua_pop(L, 1);

    // A method: hand the function back so Lua calls it with the instance.
    lua_getfield(L, -1, "__index");
    if (lua_istable(L, -1)) {
        lua_getfield(L, -1, lua_tostring(L, 2));  // NOLINT(google-runtime-printf)
        if (lua_isfunction(L, -1)) {
            return 1;
        }
        lua_pop(L, 1);
    }
    lua_pop(L, 1);

    lua_pop(L, 2);  // the class table and the class name
    lua_pushnil(L);
    return 1;
}

// __newindex(instance, name, value).
//
// Writes go through the class table's __propset table. A name without a
// setter is an error, which is what the original does for a read-only
// property.
int value_newindex_dispatch(lua_State* L) {
    if (lua_type(L, 2) != LUA_TSTRING) {
        return luaL_error(L, "isaec: property name must be a string");
    }

    push_class_name(L, 1);
    if (lua_type(L, -1) != LUA_TSTRING) {
        lua_pop(L, 1);
        return luaL_error(L, "isaec: cannot assign to a value without a class");
    }
    const char* class_name = lua_tostring(L, -1);  // NOLINT(google-runtime-printf)

    lua_getfield(L, LUA_REGISTRYINDEX, class_name);
    if (lua_istable(L, -1)) {
        lua_getfield(L, -1, "__propset");
        if (lua_istable(L, -1)) {
            lua_getfield(L, -1, lua_tostring(L, 2));  // NOLINT(google-runtime-printf)
            if (lua_isfunction(L, -1)) {
                lua_pushvalue(L, 1);  // the instance
                lua_pushvalue(L, 3);  // the value
                lua_pushvalue(L, 2);  // the name of the property
                lua_call(L, 3, 0);
                return 0;
            }
        }
    }
    return luaL_error(L, "isaec: %s:%s cannot be assigned", class_name,
                       lua_tostring(L, 2));  // NOLINT(google-runtime-printf)
}

#endif  // ISAEC_HAS_LUA

}  // namespace

#if ISAEC_HAS_LUA
namespace {

// Pushes the metatables table and the class's metatable. Returns true with both
// on the stack, false with nothing left when the class has no value metatable
// yet — which only means the class is not installed as a value class, or that
// install() has not run and will copy the class table on creation.
bool push_existing_value_metatable(lua_State* L, const char* class_name) {
    push_metatables_table(L);
    lua_getfield(L, -1, class_name);
    if (lua_istable(L, -1)) return true;
    lua_pop(L, 2);
    return false;
}

}  // namespace
#endif

bool set_value_metamethod(void* state, const char* class_name, const char* key, void* fn) {
#if ISAEC_HAS_LUA
    if (state == nullptr || class_name == nullptr || key == nullptr || fn == nullptr) {
        return false;
    }
    if (!is_metamethod_key(key)) return false;
    auto* L = as_state(state);
    if (!push_existing_value_metatable(L, class_name)) return false;
    lua_pushcfunction(L, reinterpret_cast<lua_CFunction>(fn));
    lua_setfield(L, -2, key);
    lua_pop(L, 2);
    return true;
#else
    (void)state;
    (void)class_name;
    (void)key;
    (void)fn;
    return false;
#endif
}

bool set_value_metamethod_from_stack(void* state, const char* class_name, const char* key,
                                     int index) {
#if ISAEC_HAS_LUA
    if (state == nullptr || class_name == nullptr || key == nullptr) return false;
    if (!is_metamethod_key(key)) return false;
    auto* L = as_state(state);
    // Resolve a relative index before anything is pushed, so the caller can
    // keep using the value's original position.
    if (index < 0 && index > LUA_REGISTRYINDEX) index = lua_gettop(L) + index + 1;
    if (!push_existing_value_metatable(L, class_name)) return false;
    lua_pushvalue(L, index);
    lua_setfield(L, -2, key);
    lua_pop(L, 2);
    return true;
#else
    (void)state;
    (void)class_name;
    (void)key;
    (void)index;
    return false;
#endif
}

void ValueClass::install(void* state, const char* class_name) {
#if ISAEC_HAS_LUA
    auto* L = as_state(state);

    push_class_metatable(L, class_name);
    if (lua_istable(L, -1)) {
        lua_pushcfunction(L, value_index_dispatch);
        lua_setfield(L, -2, "__index");
        lua_pushcfunction(L, value_newindex_dispatch);
        lua_setfield(L, -2, "__newindex");
    }
    lua_pop(L, 1);
#else
    (void)state;
    (void)class_name;
#endif
}

void ValueClass::push_metatable(void* state, const char* class_name) {
#if ISAEC_HAS_LUA
    auto* L = as_state(state);
    push_class_metatable(L, class_name);
#else
    (void)state;
    (void)class_name;
#endif
}

void* ValueClass::check(void* state, int index, const char* class_name) {
#if ISAEC_HAS_LUA
    auto* L = as_state(state);
    void* payload = lua_touserdata(L, index);
    if (payload == nullptr) {
        luaL_error(L, "isaec: %s expected at argument %d", class_name, index);
        return nullptr;
    }
    if (lua_getmetatable(L, index) == 0) {
        luaL_error(L, "isaec: %s expected at argument %d", class_name, index);
        return nullptr;
    }
    // The metatable has to be the one registered for this class, so that a
    // value of another class is refused even if it carries the same name.
    push_class_metatable(L, class_name);
    const bool same = lua_rawequal(L, -1, -2) != 0;
    lua_pop(L, 2);
    if (!same) {
        luaL_error(L, "isaec: %s expected at argument %d", class_name, index);
        return nullptr;
    }
    return payload;
#else
    (void)state;
    (void)index;
    (void)class_name;
    return nullptr;
#endif
}

void* ValueClass::push(void* state, const char* class_name, std::size_t bytes) {
#if ISAEC_HAS_LUA
    auto* L = as_state(state);
    void* payload = lua_newuserdata(L, bytes);
    // The payload is the object's bytes; Lua does not clear them, and the
    // port's fields have to start empty.
    if (payload != nullptr && bytes > 0) {
        std::memset(payload, 0, bytes);
    }
    // The userdata goes on the stack first and the metatable second, so that
    // lua_setmetatable(L, -2) sets the metatable of the instance.
    push_class_metatable(L, class_name);
    lua_setmetatable(L, -2);
    return payload;
#else
    (void)state;
    (void)class_name;
    (void)bytes;
    return nullptr;
#endif
}

}  // namespace isaec::api
